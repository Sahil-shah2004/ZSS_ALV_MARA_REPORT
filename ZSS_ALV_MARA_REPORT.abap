*&---------------------------------------------------------------------*
*& Report  : ZSS_ALV_MARA_REPORT                                      *
*& Author  : Sahil Shah | Roll No: 23052418 | SAP Training            *
*& Purpose : Custom ALV Report for Material Master Data (MARA)        *
*& Date    : April 2026                                               *
*&---------------------------------------------------------------------*
REPORT ZSS_ALV_MARA_REPORT.

*-- Include for ALV type definitions
TYPE-POOLS: SLIS.

*-----------------------------------------------------------------------
*-- Custom Structure for Output
*-----------------------------------------------------------------------
TYPES: BEGIN OF TY_MARA,
         MATNR TYPE MARA-MATNR,   " Material Number
         MTART TYPE MARA-MTART,   " Material Type
         MATKL TYPE MARA-MATKL,   " Material Group
         MEINS TYPE MARA-MEINS,   " Base Unit of Measure
         MBRSH TYPE MARA-MBRSH,   " Industry Sector
         ERSDA TYPE MARA-ERSDA,   " Created On
       END OF TY_MARA.

*-----------------------------------------------------------------------
*-- Internal Table & Work Area
*-----------------------------------------------------------------------
DATA: IT_MARA    TYPE STANDARD TABLE OF TY_MARA,
      WA_MARA    TYPE TY_MARA,
      IT_FCAT    TYPE SLIS_T_FIELDCAT_ALV,
      WA_FCAT    TYPE SLIS_FIELDCAT_ALV,
      WA_LAYOUT  TYPE SLIS_LAYOUT_ALV,
      WA_HEADER  TYPE SLIS_LISTHEADER,
      IT_HEADER  TYPE SLIS_T_LISTHEADER.

*-----------------------------------------------------------------------
*-- Selection Screen
*-----------------------------------------------------------------------
SELECTION-SCREEN BEGIN OF BLOCK B1 WITH FRAME TITLE TEXT-001.
  SELECT-OPTIONS: S_MATNR FOR MARA-MATNR,   " Material Number
                  S_MTART FOR MARA-MTART,   " Material Type
                  S_MATKL FOR MARA-MATKL.   " Material Group
SELECTION-SCREEN END OF BLOCK B1.

*-----------------------------------------------------------------------
*-- START-OF-SELECTION
*-----------------------------------------------------------------------
START-OF-SELECTION.

  PERFORM FETCH_DATA.
  PERFORM BUILD_FIELDCAT.
  PERFORM SET_LAYOUT.
  PERFORM DISPLAY_ALV.

*-----------------------------------------------------------------------
*-- FORM: FETCH_DATA
*-----------------------------------------------------------------------
FORM FETCH_DATA.
  SELECT MATNR MTART MATKL MEINS MBRSH ERSDA
    FROM MARA
    INTO TABLE IT_MARA
    WHERE MATNR IN S_MATNR
      AND MTART IN S_MTART
      AND MATKL IN S_MATKL.

  IF IT_MARA IS INITIAL.
    MESSAGE 'No records found for the given selection.' TYPE 'I'.
    LEAVE LIST-PROCESSING.
  ENDIF.
ENDFORM.

*-----------------------------------------------------------------------
*-- FORM: BUILD_FIELDCAT
*-----------------------------------------------------------------------
FORM BUILD_FIELDCAT.
  CLEAR WA_FCAT.
  WA_FCAT-FIELDNAME    = 'MATNR'.
  WA_FCAT-SELTEXT_M    = 'Material No'.
  WA_FCAT-COL_POS      = 1.
  WA_FCAT-OUTPUTLEN    = 18.
  APPEND WA_FCAT TO IT_FCAT. CLEAR WA_FCAT.

  WA_FCAT-FIELDNAME    = 'MTART'.
  WA_FCAT-SELTEXT_M    = 'Mat. Type'.
  WA_FCAT-COL_POS      = 2.
  WA_FCAT-OUTPUTLEN    = 10.
  APPEND WA_FCAT TO IT_FCAT. CLEAR WA_FCAT.

  WA_FCAT-FIELDNAME    = 'MATKL'.
  WA_FCAT-SELTEXT_M    = 'Mat. Group'.
  WA_FCAT-COL_POS      = 3.
  WA_FCAT-OUTPUTLEN    = 12.
  APPEND WA_FCAT TO IT_FCAT. CLEAR WA_FCAT.

  WA_FCAT-FIELDNAME    = 'MEINS'.
  WA_FCAT-SELTEXT_M    = 'Base UoM'.
  WA_FCAT-COL_POS      = 4.
  WA_FCAT-OUTPUTLEN    = 8.
  APPEND WA_FCAT TO IT_FCAT. CLEAR WA_FCAT.

  WA_FCAT-FIELDNAME    = 'MBRSH'.
  WA_FCAT-SELTEXT_M    = 'Industry'.
  WA_FCAT-COL_POS      = 5.
  WA_FCAT-OUTPUTLEN    = 10.
  APPEND WA_FCAT TO IT_FCAT. CLEAR WA_FCAT.

  WA_FCAT-FIELDNAME    = 'ERSDA'.
  WA_FCAT-SELTEXT_M    = 'Created On'.
  WA_FCAT-COL_POS      = 6.
  WA_FCAT-OUTPUTLEN    = 12.
  APPEND WA_FCAT TO IT_FCAT. CLEAR WA_FCAT.
ENDFORM.

*-----------------------------------------------------------------------
*-- FORM: SET_LAYOUT
*-----------------------------------------------------------------------
FORM SET_LAYOUT.
  WA_LAYOUT-ZEBRA             = 'X'.  " Alternating row colors
  WA_LAYOUT-COLWIDTH_OPTIMIZE = 'X'.  " Auto column width
  WA_LAYOUT-WINDOW_TITLEBAR   = 'Material Master ALV Report'.
  WA_LAYOUT-SEL_MODE          = 'A'.  " Single row selection
ENDFORM.

*-----------------------------------------------------------------------
*-- FORM: DISPLAY_ALV
*-----------------------------------------------------------------------
FORM DISPLAY_ALV.
  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      I_CALLBACK_PROGRAM = SY-REPID
      IS_LAYOUT          = WA_LAYOUT
      IT_FIELDCAT        = IT_FCAT
      I_GRID_TITLE       = 'Material Master Report | Author: Sahil Shah'
    TABLES
      T_OUTTAB           = IT_MARA
    EXCEPTIONS
      PROGRAM_ERROR      = 1
      OTHERS             = 2.

  IF SY-SUBRC <> 0.
    MESSAGE 'Error displaying ALV report.' TYPE 'E'.
  ENDIF.
ENDFORM.
