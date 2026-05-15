*"* ZBC — Transport requests (TR_*) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zbc_transport constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zbc_transport_exit PUBLIC.

  METHODS before_tr_request_choice
    CHANGING
      !it_e071 TYPE TR_OBJECTS
      !it_e071k TYPE TR_KEYS
      !it_e071k_str TYPE E071K_STRTYP
      !it_obj_entries TYPE CTS_OBJ_ENTRIES
      !iv_cli_dep TYPE TRPARFLAG
      !iv_foreign_request TYPE C
      !iv_lock_objects TYPE TRPARFLAG
      !iv_no_owner_check TYPE C
      !iv_request TYPE TRKORR
      !iv_request_types TYPE C
      !iv_start_column TYPE SYST-CUCOL
      !iv_start_row TYPE SYST-CUROW
      !iv_suppress_dialog TYPE TRPARFLAG
      !iv_title TYPE C
      !iv_with_error_log TYPE C
      !es_request TYPE TRWBO_REQUEST_HEADER.
  METHODS after_tr_request_choice
    CHANGING
      !it_e071 TYPE TR_OBJECTS
      !it_e071k TYPE TR_KEYS
      !it_e071k_str TYPE E071K_STRTYP
      !it_obj_entries TYPE CTS_OBJ_ENTRIES
      !iv_cli_dep TYPE TRPARFLAG
      !iv_foreign_request TYPE C
      !iv_lock_objects TYPE TRPARFLAG
      !iv_no_owner_check TYPE C
      !iv_request TYPE TRKORR
      !iv_request_types TYPE C
      !iv_start_column TYPE SYST-CUCOL
      !iv_start_row TYPE SYST-CUROW
      !iv_suppress_dialog TYPE TRPARFLAG
      !iv_title TYPE C
      !iv_with_error_log TYPE C
      !es_request TYPE TRWBO_REQUEST_HEADER.

  METHODS before_trint_order_choice
    CHANGING
      !iv_current_project TYPE TRKORR_P
      !iv_project_check TYPE TRPARI-S_CHECKED
      !iv_tarsystem TYPE E070-TARSYSTEM
      !iv_warn_nostand_tar TYPE TRPARI-S_CHECKED
      !wi_append_to_fo TYPE TRPARI-S_CHECKED
      !wi_append_to_order TYPE TRPARI-S_CHECKED
      !wi_category TYPE E070-KORRDEV
      !wi_client TYPE E070C-CLIENT
      !wi_cli_dep TYPE TRPARI-W_CLI_DEP
      !wi_display_button TYPE TRPARI-S_CHECKED
      !wi_e070 TYPE E070
      !wi_order TYPE TRKORR
      !wi_order_type TYPE TRFUNCTION
      !wi_remove_locks TYPE TRPARI-S_CHECKED
      !wi_simulation TYPE TRPARI-W_SIMULAT
      !wi_suppress_dialog TYPE KO008-DIAL_FLAG
      !wi_task_type TYPE TRFUNCTION
      !we_order TYPE TRKORR
      !we_task TYPE TRKORR
      !wt_e071 TYPE zif_zbc_types=>tt_e071
      !wt_e071k TYPE zif_zbc_types=>tt_e071k.
  METHODS after_trint_order_choice
    CHANGING
      !iv_current_project TYPE TRKORR_P
      !iv_project_check TYPE TRPARI-S_CHECKED
      !iv_tarsystem TYPE E070-TARSYSTEM
      !iv_warn_nostand_tar TYPE TRPARI-S_CHECKED
      !wi_append_to_fo TYPE TRPARI-S_CHECKED
      !wi_append_to_order TYPE TRPARI-S_CHECKED
      !wi_category TYPE E070-KORRDEV
      !wi_client TYPE E070C-CLIENT
      !wi_cli_dep TYPE TRPARI-W_CLI_DEP
      !wi_display_button TYPE TRPARI-S_CHECKED
      !wi_e070 TYPE E070
      !wi_order TYPE TRKORR
      !wi_order_type TYPE TRFUNCTION
      !wi_remove_locks TYPE TRPARI-S_CHECKED
      !wi_simulation TYPE TRPARI-W_SIMULAT
      !wi_suppress_dialog TYPE KO008-DIAL_FLAG
      !wi_task_type TYPE TRFUNCTION
      !we_order TYPE TRKORR
      !we_task TYPE TRKORR
      !wt_e071 TYPE zif_zbc_types=>tt_e071
      !wt_e071k TYPE zif_zbc_types=>tt_e071k.

  METHODS before_tr_insert_new_comm
    CHANGING
      !iv_devclass TYPE E070M-DEVCLASS
      !iv_simulation TYPE TRPARI-W_SIMULAT
      !iv_tardevcl TYPE E070M-TARDEVCL
      !iv_tarlayer TYPE E070M-TARLAYER
      !iv_tarsystem TYPE E070-TARSYSTEM
      !wi_category TYPE E070-KORRDEV
      !wi_client TYPE E070C-CLIENT
      !wi_kurztext TYPE E07T-AS4TEXT
      !wi_protect TYPE TRPARI-S_LOCKFLAG
      !wi_strkorr TYPE E070-STRKORR
      !wi_target_client TYPE E070C-TARCLIENT
      !wi_trfunction TYPE E070-TRFUNCTION
      !es_e070m TYPE E070M
      !we_e070 TYPE E070
      !we_e070c TYPE E070C
      !we_e07t TYPE E07T
      !we_trkorr TYPE E070-TRKORR.
  METHODS after_tr_insert_new_comm
    CHANGING
      !iv_devclass TYPE E070M-DEVCLASS
      !iv_simulation TYPE TRPARI-W_SIMULAT
      !iv_tardevcl TYPE E070M-TARDEVCL
      !iv_tarlayer TYPE E070M-TARLAYER
      !iv_tarsystem TYPE E070-TARSYSTEM
      !wi_category TYPE E070-KORRDEV
      !wi_client TYPE E070C-CLIENT
      !wi_kurztext TYPE E07T-AS4TEXT
      !wi_protect TYPE TRPARI-S_LOCKFLAG
      !wi_strkorr TYPE E070-STRKORR
      !wi_target_client TYPE E070C-TARCLIENT
      !wi_trfunction TYPE E070-TRFUNCTION
      !es_e070m TYPE E070M
      !we_e070 TYPE E070
      !we_e070c TYPE E070C
      !we_e07t TYPE E07T
      !we_trkorr TYPE E070-TRKORR.

  METHODS before_tr_release_request
    CHANGING
      !iv_as_background_job TYPE TRBOOLEAN
      !iv_dialog TYPE TRBOOLEAN
      !iv_display_export_log TYPE TRBOOLEAN
      !iv_simulation TYPE TRBOOLEAN
      !iv_success_message TYPE TRBOOLEAN
      !iv_trkorr TYPE E070-TRKORR
      !iv_without_locking TYPE TRBOOLEAN
      !es_request TYPE TRWBO_REQUEST
      !et_deleted_tasks TYPE TRWBO_T_E070.
  METHODS after_tr_release_request
    CHANGING
      !iv_as_background_job TYPE TRBOOLEAN
      !iv_dialog TYPE TRBOOLEAN
      !iv_display_export_log TYPE TRBOOLEAN
      !iv_simulation TYPE TRBOOLEAN
      !iv_success_message TYPE TRBOOLEAN
      !iv_trkorr TYPE E070-TRKORR
      !iv_without_locking TYPE TRBOOLEAN
      !es_request TYPE TRWBO_REQUEST
      !et_deleted_tasks TYPE TRWBO_T_E070.

ENDINTERFACE.
