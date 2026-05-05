#!/usr/bin/env python3
"""
post_process_docx.py — Apply Air Liquide table theme to a pandoc-generated docx.

Pandoc applies the Word table style name but does not override individual cell
colors; this script replaces the header row fill with the AL brand blue and
ensures consistent borders across all tables.

Usage:
    python scripts/post_process_docx.py INPUT.docx [OUTPUT.docx]
    (OUTPUT defaults to INPUT if omitted, i.e. in-place)

Environment variables:
    TABLE_STYLE   Word table style name to apply  (default: GridTable4-Accent1)
    HEADER_COLOR  Header background hex color      (default: 004A96  — AL blue)
    HEADER_TEXT   Header text hex color            (default: FFFFFF)
    BAND_COLOR    Odd data-row band hex color      (default: DCE6F1)
    BORDER_COLOR  Border hex color                 (default: 95B3D7)
"""

import os
import sys
from copy import deepcopy
from docx import Document
from docx.oxml.ns import qn
from docx.oxml import OxmlElement
from lxml import etree


# ── Config ────────────────────────────────────────────────────────────────────

TABLE_STYLE  = os.environ.get("TABLE_STYLE",   "GridTable4-Accent1")
HEADER_COLOR = os.environ.get("HEADER_COLOR",  "004A96")
HEADER_TEXT  = os.environ.get("HEADER_TEXT",   "FFFFFF")
BAND_COLOR   = os.environ.get("BAND_COLOR",    "DCE6F1")
BORDER_COLOR = os.environ.get("BORDER_COLOR",  "95B3D7")


# ── XML helpers ───────────────────────────────────────────────────────────────

def set_cell_shading(tc, fill: str, color: str = "auto"):
    """Set background fill on a table cell <w:tc>."""
    shd = tc.find(qn("w:tcPr") + "/" + qn("w:shd"))
    tcPr = tc.find(qn("w:tcPr"))
    if tcPr is None:
        tcPr = OxmlElement("w:tcPr")
        tc.insert(0, tcPr)
    if shd is None:
        shd = OxmlElement("w:shd")
        tcPr.append(shd)
    shd.set(qn("w:val"),   "clear")
    shd.set(qn("w:color"), color)
    shd.set(qn("w:fill"),  fill)


def set_run_color(run_elem, hex_color: str):
    """Set font color on a <w:r> run element."""
    rPr = run_elem.find(qn("w:rPr"))
    if rPr is None:
        rPr = OxmlElement("w:rPr")
        run_elem.insert(0, rPr)
    color_elem = rPr.find(qn("w:color"))
    if color_elem is None:
        color_elem = OxmlElement("w:color")
        rPr.append(color_elem)
    color_elem.set(qn("w:val"), hex_color)


def set_run_bold(run_elem, bold: bool = True):
    rPr = run_elem.find(qn("w:rPr"))
    if rPr is None:
        rPr = OxmlElement("w:rPr")
        run_elem.insert(0, rPr)
    b = rPr.find(qn("w:b"))
    if bold and b is None:
        rPr.append(OxmlElement("w:b"))
    elif not bold and b is not None:
        rPr.remove(b)


def make_border_elem(tag: str, color: str, size: int = 4) -> etree._Element:
    el = OxmlElement(tag)
    el.set(qn("w:val"),   "single")
    el.set(qn("w:sz"),    str(size))
    el.set(qn("w:space"), "0")
    el.set(qn("w:color"), color)
    return el


def set_cell_borders(tc, color: str):
    """Apply uniform border to a table cell."""
    tcPr = tc.find(qn("w:tcPr"))
    if tcPr is None:
        tcPr = OxmlElement("w:tcPr")
        tc.insert(0, tcPr)
    tcBorders = tcPr.find(qn("w:tcBorders"))
    if tcBorders is None:
        tcBorders = OxmlElement("w:tcBorders")
        tcPr.append(tcBorders)
    for side in ("top", "left", "bottom", "right", "insideH", "insideV"):
        existing = tcBorders.find(qn(f"w:{side}"))
        if existing is not None:
            tcBorders.remove(existing)
        tcBorders.append(make_border_elem(f"w:{side}", color))


def apply_table_style(table, style_name: str):
    """Set the Word table style by name (must exist in the reference-doc template)."""
    tblPr = table._tbl.find(qn("w:tblPr"))
    if tblPr is None:
        tblPr = OxmlElement("w:tblPr")
        table._tbl.insert(0, tblPr)
    tblStyle = tblPr.find(qn("w:tblStyle"))
    if tblStyle is None:
        tblStyle = OxmlElement("w:tblStyle")
        tblPr.insert(0, tblStyle)
    tblStyle.set(qn("w:val"), style_name)


# ── Main logic ────────────────────────────────────────────────────────────────

def process_table(table, row_index_offset: int = 0):
    """Apply AL theme to a single table."""
    apply_table_style(table, TABLE_STYLE)

    for i, row in enumerate(table.rows):
        actual_index = i + row_index_offset
        is_header = (actual_index == 0)
        is_band   = (actual_index % 2 == 1) and not is_header

        for cell in row.cells:
            tc = cell._tc

            if is_header:
                set_cell_shading(tc, HEADER_COLOR)
                set_cell_borders(tc, HEADER_COLOR)
                for run in tc.iter(qn("w:r")):
                    set_run_color(run, HEADER_TEXT)
                    set_run_bold(run, True)
            elif is_band:
                set_cell_shading(tc, BAND_COLOR)
                set_cell_borders(tc, BORDER_COLOR)
            else:
                set_cell_shading(tc, "FFFFFF")
                set_cell_borders(tc, BORDER_COLOR)


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)

    input_path  = sys.argv[1]
    output_path = sys.argv[2] if len(sys.argv) > 2 else input_path

    doc = Document(input_path)

    count = 0
    for table in doc.tables:
        process_table(table)
        count += 1

    doc.save(output_path)
    print(f"[post_process] Applied theme to {count} table(s) → {output_path}")


if __name__ == "__main__":
    main()
