*"* ZBC — Application Log (BAL) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zbc_bal PUBLIC.

  "! Wraps BAL_DSP_LOG_DISPLAY.
  METHODS bal_dsp_log_display
    IMPORTING
      !i_amodal TYPE BOOLEAN OPTIONAL
      !i_msg_context_filter_operator TYPE C OPTIONAL
      !i_srt_by_timstmp TYPE BOOLEAN OPTIONAL
      !i_s_display_profile TYPE BAL_S_PROF OPTIONAL
      !i_s_log_filter TYPE BAL_S_LFIL OPTIONAL
      !i_s_msg_filter TYPE BAL_S_MFIL OPTIONAL
      !i_t_log_context_filter TYPE BAL_T_CFIL OPTIONAL
      !i_t_log_handle TYPE BAL_T_LOGH OPTIONAL
      !i_t_msg_context_filter TYPE BAL_T_CFIL OPTIONAL
      !i_t_msg_handle TYPE BAL_T_MSGH OPTIONAL
    EXPORTING
      !e_s_exit_command TYPE BAL_S_EXCM
    RAISING zcx_zbc_error.

  "! Wraps BAL_DB_SEARCH.
  METHODS bal_db_search
    IMPORTING
      !i_client TYPE SYST-MANDT OPTIONAL
      !i_s_log_filter TYPE BAL_S_LFIL
      !i_tzone TYPE SYST-TZONE OPTIONAL
      !i_t_sel_field TYPE BAL_T_FLD OPTIONAL
    EXPORTING
      !e_t_log_header TYPE BALHDR_T
    RAISING zcx_zbc_error.

  "! Wraps BAL_DB_LOAD.
  METHODS bal_db_load
    IMPORTING
      !i_client TYPE SYST-MANDT OPTIONAL
      !i_do_not_load_messages TYPE BOOLEAN OPTIONAL
      !i_exception_if_already_loaded TYPE BOOLEAN OPTIONAL
      !i_lock_handling TYPE I OPTIONAL
      !i_t_lognumber TYPE BAL_T_LOGN OPTIONAL
      !i_t_log_handle TYPE BAL_T_LOGH OPTIONAL
      !i_t_log_header TYPE BALHDR_T OPTIONAL
    EXPORTING
      !e_t_locked TYPE BALHDR_T
      !e_t_log_handle TYPE BAL_T_LOGH
      !e_t_msg_handle TYPE BAL_T_MSGH
    RAISING zcx_zbc_error.

  "! Wraps BAL_LOG_CREATE.
  METHODS bal_log_create
    IMPORTING
      !i_s_log TYPE BAL_S_LOG
    EXPORTING
      !e_log_handle TYPE BALLOGHNDL
    RAISING zcx_zbc_error.

  "! Wraps BAL_LOG_MSG_ADD.
  METHODS bal_log_msg_add
    IMPORTING
      !i_log_handle TYPE BALLOGHNDL OPTIONAL
      !i_s_msg TYPE BAL_S_MSG
    EXPORTING
      !e_msg_was_displayed TYPE BOOLEAN
      !e_msg_was_logged TYPE BOOLEAN
      !e_s_msg_handle TYPE BALMSGHNDL
    RAISING zcx_zbc_error.

  "! Wraps BAL_DB_SAVE.
  METHODS bal_db_save
    IMPORTING
      !i_2th_connection TYPE BOOLEAN OPTIONAL
      !i_2th_connect_commit TYPE BOOLEAN OPTIONAL
      !i_client TYPE SYST-MANDT OPTIONAL
      !i_in_update_task TYPE BOOLEAN OPTIONAL
      !i_link2job TYPE BOOLEAN OPTIONAL
      !i_save_all TYPE BOOLEAN OPTIONAL
      !i_t_log_handle TYPE BAL_T_LOGH OPTIONAL
    EXPORTING
      !e_new_lognumbers TYPE BAL_T_LGNM
      !e_second_connection TYPE DBCON_NAME
    RAISING zcx_zbc_error.

  "! Wraps APPL_LOG_WRITE_LOG_PARAMETERS.
  METHODS appl_log_write_log_parameters
    IMPORTING
      !log_handle TYPE BALHDR-LOG_HANDLE OPTIONAL
      !object TYPE BALHDR-OBJECT OPTIONAL
      !subobject TYPE BALHDR-SUBOBJECT OPTIONAL
    CHANGING
      !parameters TYPE zif_zbc_types=>tt_spar
    RAISING zcx_zbc_error.

ENDINTERFACE.
