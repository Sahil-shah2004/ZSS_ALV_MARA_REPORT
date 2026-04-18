# ZSS_ALV_MARA_REPORT — Custom ABAP ALV Report

## About
A Custom ALV (ABAP List Viewer) Report built for the KIIT SAP Training Capstone Project.
Reads and displays Material Master data from the SAP MARA table in an interactive grid.

**Author:** Sahil Shah | Roll No: 23052418 | SAP Training, KIIT

## Features
- Selection screen with Material Number, Type, and Group filters
- Fetches data from SAP MARA table
- Displays data in interactive ALV Grid
- Supports Excel export, sorting, and filtering
- Zebra-striped rows for readability
- Error handling for no-data scenarios

## How to Run
1. Open SAP GUI and go to transaction SE38
2. Create program: ZSS_ALV_MARA_REPORT (Executable Program)
3. Copy-paste the code from ZSS_ALV_MARA_REPORT.abap
4. Activate (Ctrl+F3) and Execute (F8)

## Tech Stack
- Language: ABAP
- SAP Table: MARA (Material Master)
- Framework: REUSE_ALV_GRID_DISPLAY (SLIS)
- Tool: SE38 ABAP Editor

## File Structure
```
ZSS_ALV_MARA_REPORT/
  ZSS_ALV_MARA_REPORT.abap   → Main ABAP source code
  README.md                   → This file
```

## License
Educational purposes only — KIIT SAP Training Program, 2026.
