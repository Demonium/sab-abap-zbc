*"* ZBC — Application Log (BAL) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zbc_bal constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zbc_bal_exit PUBLIC.

  METHODS before_bal_dsp_log_display
    CHANGING
      !i_amodal TYPE BOOLEAN
      !i_msg_context_filter_operator TYPE C
      !i_srt_by_timstmp TYPE BOOLEAN
      !i_s_display_profile TYPE BAL_S_PROF
      !i_s_log_filter TYPE BAL_S_LFIL
      !i_s_msg_filter TYPE BAL_S_MFIL
      !i_t_log_context_filter TYPE BAL_T_CFIL
      !i_t_log_handle TYPE BAL_T_LOGH
      !i_t_msg_context_filter TYPE BAL_T_CFIL
      !i_t_msg_handle TYPE BAL_T_MSGH
      !e_s_exit_command TYPE BAL_S_EXCM.
  METHODS after_bal_dsp_log_display
    CHANGING
      !i_amodal TYPE BOOLEAN
      !i_msg_context_filter_operator TYPE C
      !i_srt_by_timstmp TYPE BOOLEAN
      !i_s_display_profile TYPE BAL_S_PROF
      !i_s_log_filter TYPE BAL_S_LFIL
      !i_s_msg_filter TYPE BAL_S_MFIL
      !i_t_log_context_filter TYPE BAL_T_CFIL
      !i_t_log_handle TYPE BAL_T_LOGH
      !i_t_msg_context_filter TYPE BAL_T_CFIL
      !i_t_msg_handle TYPE BAL_T_MSGH
      !e_s_exit_command TYPE BAL_S_EXCM.

  METHODS before_bal_db_search
    CHANGING
      !i_client TYPE SYST-MANDT
      !i_s_log_filter TYPE BAL_S_LFIL
      !i_tzone TYPE SYST-TZONE
      !i_t_sel_field TYPE BAL_T_FLD
      !e_t_log_header TYPE BALHDR_T.
  METHODS after_bal_db_search
    CHANGING
      !i_client TYPE SYST-MANDT
      !i_s_log_filter TYPE BAL_S_LFIL
      !i_tzone TYPE SYST-TZONE
      !i_t_sel_field TYPE BAL_T_FLD
      !e_t_log_header TYPE BALHDR_T.

  METHODS before_bal_db_load
    CHANGING
      !i_client TYPE SYST-MANDT
      !i_do_not_load_messages TYPE BOOLEAN
      !i_exception_if_already_loaded TYPE BOOLEAN
      !i_lock_handling TYPE I
      !i_t_lognumber TYPE BAL_T_LOGN
      !i_t_log_handle TYPE BAL_T_LOGH
      !i_t_log_header TYPE BALHDR_T
      !e_t_locked TYPE BALHDR_T
      !e_t_log_handle TYPE BAL_T_LOGH
      !e_t_msg_handle TYPE BAL_T_MSGH.
  METHODS after_bal_db_load
    CHANGING
      !i_client TYPE SYST-MANDT
      !i_do_not_load_messages TYPE BOOLEAN
      !i_exception_if_already_loaded TYPE BOOLEAN
      !i_lock_handling TYPE I
      !i_t_lognumber TYPE BAL_T_LOGN
      !i_t_log_handle TYPE BAL_T_LOGH
      !i_t_log_header TYPE BALHDR_T
      !e_t_locked TYPE BALHDR_T
      !e_t_log_handle TYPE BAL_T_LOGH
      !e_t_msg_handle TYPE BAL_T_MSGH.

  METHODS before_bal_log_create
    CHANGING
      !i_s_log TYPE BAL_S_LOG
      !e_log_handle TYPE BALLOGHNDL.
  METHODS after_bal_log_create
    CHANGING
      !i_s_log TYPE BAL_S_LOG
      !e_log_handle TYPE BALLOGHNDL.

  METHODS before_bal_log_msg_add
    CHANGING
      !i_log_handle TYPE BALLOGHNDL
      !i_s_msg TYPE BAL_S_MSG
      !e_msg_was_displayed TYPE BOOLEAN
      !e_msg_was_logged TYPE BOOLEAN
      !e_s_msg_handle TYPE BALMSGHNDL.
  METHODS after_bal_log_msg_add
    CHANGING
      !i_log_handle TYPE BALLOGHNDL
      !i_s_msg TYPE BAL_S_MSG
      !e_msg_was_displayed TYPE BOOLEAN
      !e_msg_was_logged TYPE BOOLEAN
      !e_s_msg_handle TYPE BALMSGHNDL.

  METHODS before_bal_db_save
    CHANGING
      !i_2th_connection TYPE BOOLEAN
      !i_2th_connect_commit TYPE BOOLEAN
      !i_client TYPE SYST-MANDT
      !i_in_update_task TYPE BOOLEAN
      !i_link2job TYPE BOOLEAN
      !i_save_all TYPE BOOLEAN
      !i_t_log_handle TYPE BAL_T_LOGH
      !e_new_lognumbers TYPE BAL_T_LGNM
      !e_second_connection TYPE DBCON_NAME.
  METHODS after_bal_db_save
    CHANGING
      !i_2th_connection TYPE BOOLEAN
      !i_2th_connect_commit TYPE BOOLEAN
      !i_client TYPE SYST-MANDT
      !i_in_update_task TYPE BOOLEAN
      !i_link2job TYPE BOOLEAN
      !i_save_all TYPE BOOLEAN
      !i_t_log_handle TYPE BAL_T_LOGH
      !e_new_lognumbers TYPE BAL_T_LGNM
      !e_second_connection TYPE DBCON_NAME.

  METHODS before_appl_log_write_log_parameters
    CHANGING
      !log_handle TYPE BALHDR-LOG_HANDLE
      !object TYPE BALHDR-OBJECT
      !subobject TYPE BALHDR-SUBOBJECT
      !parameters TYPE zif_zbc_types=>tt_spar.
  METHODS after_appl_log_write_log_parameters
    CHANGING
      !log_handle TYPE BALHDR-LOG_HANDLE
      !object TYPE BALHDR-OBJECT
      !subobject TYPE BALHDR-SUBOBJECT
      !parameters TYPE zif_zbc_types=>tt_spar.

ENDINTERFACE.
