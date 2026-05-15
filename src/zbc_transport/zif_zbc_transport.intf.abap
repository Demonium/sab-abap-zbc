*"* ZBC — Transport requests (TR_*) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zbc_transport PUBLIC.

  "! Wraps TR_REQUEST_CHOICE.
  METHODS tr_request_choice
    IMPORTING
      !it_e071 TYPE TR_OBJECTS OPTIONAL
      !it_e071k TYPE TR_KEYS OPTIONAL
      !it_e071k_str TYPE E071K_STRTYP OPTIONAL
      !it_obj_entries TYPE CTS_OBJ_ENTRIES OPTIONAL
      !iv_cli_dep TYPE TRPARFLAG OPTIONAL
      !iv_foreign_request TYPE C OPTIONAL
      !iv_lock_objects TYPE TRPARFLAG OPTIONAL
      !iv_no_owner_check TYPE C OPTIONAL
      !iv_request TYPE TRKORR OPTIONAL
      !iv_request_types TYPE C OPTIONAL
      !iv_start_column TYPE SYST-CUCOL OPTIONAL
      !iv_start_row TYPE SYST-CUROW OPTIONAL
      !iv_suppress_dialog TYPE TRPARFLAG OPTIONAL
      !iv_title TYPE C OPTIONAL
      !iv_with_error_log TYPE C OPTIONAL
    EXPORTING
      !es_request TYPE TRWBO_REQUEST_HEADER
    RAISING zcx_zbc_error.

  "! Wraps TRINT_ORDER_CHOICE.
  METHODS trint_order_choice
    IMPORTING
      !iv_current_project TYPE TRKORR_P OPTIONAL
      !iv_project_check TYPE TRPARI-S_CHECKED OPTIONAL
      !iv_tarsystem TYPE E070-TARSYSTEM OPTIONAL
      !iv_warn_nostand_tar TYPE TRPARI-S_CHECKED OPTIONAL
      !wi_append_to_fo TYPE TRPARI-S_CHECKED OPTIONAL
      !wi_append_to_order TYPE TRPARI-S_CHECKED OPTIONAL
      !wi_category TYPE E070-KORRDEV OPTIONAL
      !wi_client TYPE E070C-CLIENT OPTIONAL
      !wi_cli_dep TYPE TRPARI-W_CLI_DEP OPTIONAL
      !wi_display_button TYPE TRPARI-S_CHECKED OPTIONAL
      !wi_e070 TYPE E070 OPTIONAL
      !wi_order TYPE TRKORR OPTIONAL
      !wi_order_type TYPE TRFUNCTION OPTIONAL
      !wi_remove_locks TYPE TRPARI-S_CHECKED OPTIONAL
      !wi_simulation TYPE TRPARI-W_SIMULAT OPTIONAL
      !wi_suppress_dialog TYPE KO008-DIAL_FLAG OPTIONAL
      !wi_task_type TYPE TRFUNCTION OPTIONAL
    EXPORTING
      !we_order TYPE TRKORR
      !we_task TYPE TRKORR
    CHANGING
      !wt_e071 TYPE zif_zbc_types=>tt_e071
      !wt_e071k TYPE zif_zbc_types=>tt_e071k
    RAISING zcx_zbc_error.

  "! Wraps TR_INSERT_NEW_COMM.
  METHODS tr_insert_new_comm
    IMPORTING
      !iv_devclass TYPE E070M-DEVCLASS OPTIONAL
      !iv_simulation TYPE TRPARI-W_SIMULAT OPTIONAL
      !iv_tardevcl TYPE E070M-TARDEVCL OPTIONAL
      !iv_tarlayer TYPE E070M-TARLAYER OPTIONAL
      !iv_tarsystem TYPE E070-TARSYSTEM OPTIONAL
      !wi_category TYPE E070-KORRDEV OPTIONAL
      !wi_client TYPE E070C-CLIENT OPTIONAL
      !wi_kurztext TYPE E07T-AS4TEXT
      !wi_protect TYPE TRPARI-S_LOCKFLAG OPTIONAL
      !wi_strkorr TYPE E070-STRKORR OPTIONAL
      !wi_target_client TYPE E070C-TARCLIENT OPTIONAL
      !wi_trfunction TYPE E070-TRFUNCTION
    EXPORTING
      !es_e070m TYPE E070M
      !we_e070 TYPE E070
      !we_e070c TYPE E070C
      !we_e07t TYPE E07T
      !we_trkorr TYPE E070-TRKORR
    RAISING zcx_zbc_error.

  "! Wraps TR_RELEASE_REQUEST.
  METHODS tr_release_request
    IMPORTING
      !iv_as_background_job TYPE TRBOOLEAN
      !iv_dialog TYPE TRBOOLEAN
      !iv_display_export_log TYPE TRBOOLEAN
      !iv_simulation TYPE TRBOOLEAN OPTIONAL
      !iv_success_message TYPE TRBOOLEAN
      !iv_trkorr TYPE E070-TRKORR
      !iv_without_locking TYPE TRBOOLEAN OPTIONAL
    EXPORTING
      !es_request TYPE TRWBO_REQUEST
      !et_deleted_tasks TYPE TRWBO_T_E070
    RAISING zcx_zbc_error.

ENDINTERFACE.
