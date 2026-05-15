*"* ZBC — Application Log (BAL) adapter. Generated (phase 2).
*"* Optional zif_zbc_bal_exit runs before/after each FM call.
CLASS zcl_zbc_bal DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zbc_bal.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zbc_bal_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zbc_bal_exit.
ENDCLASS.

CLASS zcl_zbc_bal IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zbc_bal~bal_dsp_log_display.
    DATA l_i_amodal TYPE BOOLEAN.
    DATA l_i_msg_context_filter_operator TYPE C.
    DATA l_i_srt_by_timstmp TYPE BOOLEAN.
    DATA l_i_s_display_profile TYPE BAL_S_PROF.
    DATA l_i_s_log_filter TYPE BAL_S_LFIL.
    DATA l_i_s_msg_filter TYPE BAL_S_MFIL.
    DATA l_i_t_log_context_filter TYPE BAL_T_CFIL.
    DATA l_i_t_log_handle TYPE BAL_T_LOGH.
    DATA l_i_t_msg_context_filter TYPE BAL_T_CFIL.
    DATA l_i_t_msg_handle TYPE BAL_T_MSGH.
    DATA l_e_s_exit_command TYPE BAL_S_EXCM.
    l_i_amodal = i_amodal.
    l_i_msg_context_filter_operator = i_msg_context_filter_operator.
    l_i_srt_by_timstmp = i_srt_by_timstmp.
    l_i_s_display_profile = i_s_display_profile.
    l_i_s_log_filter = i_s_log_filter.
    l_i_s_msg_filter = i_s_msg_filter.
    l_i_t_log_context_filter = i_t_log_context_filter.
    l_i_t_log_handle = i_t_log_handle.
    l_i_t_msg_context_filter = i_t_msg_context_filter.
    l_i_t_msg_handle = i_t_msg_handle.

    IF mo_exit IS BOUND.
      mo_exit->before_bal_dsp_log_display( CHANGING
        i_amodal = l_i_amodal
        i_msg_context_filter_operator = l_i_msg_context_filter_operator
        i_srt_by_timstmp = l_i_srt_by_timstmp
        i_s_display_profile = l_i_s_display_profile
        i_s_log_filter = l_i_s_log_filter
        i_s_msg_filter = l_i_s_msg_filter
        i_t_log_context_filter = l_i_t_log_context_filter
        i_t_log_handle = l_i_t_log_handle
        i_t_msg_context_filter = l_i_t_msg_context_filter
        i_t_msg_handle = l_i_t_msg_handle
        e_s_exit_command = l_e_s_exit_command ).
    ENDIF.

    CALL FUNCTION 'BAL_DSP_LOG_DISPLAY'
      EXPORTING
        I_AMODAL                      = l_i_amodal
        I_MSG_CONTEXT_FILTER_OPERATOR = l_i_msg_context_filter_operator
        I_SRT_BY_TIMSTMP              = l_i_srt_by_timstmp
        I_S_DISPLAY_PROFILE           = l_i_s_display_profile
        I_S_LOG_FILTER                = l_i_s_log_filter
        I_S_MSG_FILTER                = l_i_s_msg_filter
        I_T_LOG_CONTEXT_FILTER        = l_i_t_log_context_filter
        I_T_LOG_HANDLE                = l_i_t_log_handle
        I_T_MSG_CONTEXT_FILTER        = l_i_t_msg_context_filter
        I_T_MSG_HANDLE                = l_i_t_msg_handle
      IMPORTING
        E_S_EXIT_COMMAND = l_e_s_exit_command
      EXCEPTIONS
        INTERNAL_ERROR       = 1
        NO_AUTHORITY         = 2
        NO_DATA_AVAILABLE    = 3
        PROFILE_INCONSISTENT = 4
        OTHERS               = 5.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zbc_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_bal_dsp_log_display( CHANGING
        i_amodal = l_i_amodal
        i_msg_context_filter_operator = l_i_msg_context_filter_operator
        i_srt_by_timstmp = l_i_srt_by_timstmp
        i_s_display_profile = l_i_s_display_profile
        i_s_log_filter = l_i_s_log_filter
        i_s_msg_filter = l_i_s_msg_filter
        i_t_log_context_filter = l_i_t_log_context_filter
        i_t_log_handle = l_i_t_log_handle
        i_t_msg_context_filter = l_i_t_msg_context_filter
        i_t_msg_handle = l_i_t_msg_handle
        e_s_exit_command = l_e_s_exit_command ).
    ENDIF.

    e_s_exit_command = l_e_s_exit_command.
  ENDMETHOD.

  METHOD zif_zbc_bal~bal_db_search.
    DATA l_i_client TYPE SYST-MANDT.
    DATA l_i_s_log_filter TYPE BAL_S_LFIL.
    DATA l_i_tzone TYPE SYST-TZONE.
    DATA l_i_t_sel_field TYPE BAL_T_FLD.
    DATA l_e_t_log_header TYPE BALHDR_T.
    l_i_client = i_client.
    l_i_s_log_filter = i_s_log_filter.
    l_i_tzone = i_tzone.
    l_i_t_sel_field = i_t_sel_field.

    IF mo_exit IS BOUND.
      mo_exit->before_bal_db_search( CHANGING
        i_client = l_i_client
        i_s_log_filter = l_i_s_log_filter
        i_tzone = l_i_tzone
        i_t_sel_field = l_i_t_sel_field
        e_t_log_header = l_e_t_log_header ).
    ENDIF.

    CALL FUNCTION 'BAL_DB_SEARCH'
      EXPORTING
        I_CLIENT       = l_i_client
        I_S_LOG_FILTER = l_i_s_log_filter
        I_TZONE        = l_i_tzone
        I_T_SEL_FIELD  = l_i_t_sel_field
      IMPORTING
        E_T_LOG_HEADER = l_e_t_log_header
      EXCEPTIONS
        LOG_NOT_FOUND      = 1
        NO_FILTER_CRITERIA = 2
        OTHERS             = 3.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zbc_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_bal_db_search( CHANGING
        i_client = l_i_client
        i_s_log_filter = l_i_s_log_filter
        i_tzone = l_i_tzone
        i_t_sel_field = l_i_t_sel_field
        e_t_log_header = l_e_t_log_header ).
    ENDIF.

    e_t_log_header = l_e_t_log_header.
  ENDMETHOD.

  METHOD zif_zbc_bal~bal_db_load.
    DATA l_i_client TYPE SYST-MANDT.
    DATA l_i_do_not_load_messages TYPE BOOLEAN.
    DATA l_i_exception_if_already_loaded TYPE BOOLEAN.
    DATA l_i_lock_handling TYPE I.
    DATA l_i_t_lognumber TYPE BAL_T_LOGN.
    DATA l_i_t_log_handle TYPE BAL_T_LOGH.
    DATA l_i_t_log_header TYPE BALHDR_T.
    DATA l_e_t_locked TYPE BALHDR_T.
    DATA l_e_t_log_handle TYPE BAL_T_LOGH.
    DATA l_e_t_msg_handle TYPE BAL_T_MSGH.
    l_i_client = i_client.
    l_i_do_not_load_messages = i_do_not_load_messages.
    l_i_exception_if_already_loaded = i_exception_if_already_loaded.
    l_i_lock_handling = i_lock_handling.
    l_i_t_lognumber = i_t_lognumber.
    l_i_t_log_handle = i_t_log_handle.
    l_i_t_log_header = i_t_log_header.

    IF mo_exit IS BOUND.
      mo_exit->before_bal_db_load( CHANGING
        i_client = l_i_client
        i_do_not_load_messages = l_i_do_not_load_messages
        i_exception_if_already_loaded = l_i_exception_if_already_loaded
        i_lock_handling = l_i_lock_handling
        i_t_lognumber = l_i_t_lognumber
        i_t_log_handle = l_i_t_log_handle
        i_t_log_header = l_i_t_log_header
        e_t_locked = l_e_t_locked
        e_t_log_handle = l_e_t_log_handle
        e_t_msg_handle = l_e_t_msg_handle ).
    ENDIF.

    CALL FUNCTION 'BAL_DB_LOAD'
      EXPORTING
        I_CLIENT                      = l_i_client
        I_DO_NOT_LOAD_MESSAGES        = l_i_do_not_load_messages
        I_EXCEPTION_IF_ALREADY_LOADED = l_i_exception_if_already_loaded
        I_LOCK_HANDLING               = l_i_lock_handling
        I_T_LOGNUMBER                 = l_i_t_lognumber
        I_T_LOG_HANDLE                = l_i_t_log_handle
        I_T_LOG_HEADER                = l_i_t_log_header
      IMPORTING
        E_T_LOCKED     = l_e_t_locked
        E_T_LOG_HANDLE = l_e_t_log_handle
        E_T_MSG_HANDLE = l_e_t_msg_handle
      EXCEPTIONS
        LOG_ALREADY_LOADED = 1
        LOG_NOT_FOUND      = 2
        NO_LOGS_SPECIFIED  = 3
        OTHERS             = 4.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zbc_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_bal_db_load( CHANGING
        i_client = l_i_client
        i_do_not_load_messages = l_i_do_not_load_messages
        i_exception_if_already_loaded = l_i_exception_if_already_loaded
        i_lock_handling = l_i_lock_handling
        i_t_lognumber = l_i_t_lognumber
        i_t_log_handle = l_i_t_log_handle
        i_t_log_header = l_i_t_log_header
        e_t_locked = l_e_t_locked
        e_t_log_handle = l_e_t_log_handle
        e_t_msg_handle = l_e_t_msg_handle ).
    ENDIF.

    e_t_locked = l_e_t_locked.
    e_t_log_handle = l_e_t_log_handle.
    e_t_msg_handle = l_e_t_msg_handle.
  ENDMETHOD.

  METHOD zif_zbc_bal~bal_log_create.
    DATA l_i_s_log TYPE BAL_S_LOG.
    DATA l_e_log_handle TYPE BALLOGHNDL.
    l_i_s_log = i_s_log.

    IF mo_exit IS BOUND.
      mo_exit->before_bal_log_create( CHANGING
        i_s_log = l_i_s_log
        e_log_handle = l_e_log_handle ).
    ENDIF.

    CALL FUNCTION 'BAL_LOG_CREATE'
      EXPORTING
        I_S_LOG = l_i_s_log
      IMPORTING
        E_LOG_HANDLE = l_e_log_handle
      EXCEPTIONS
        LOG_HEADER_INCONSISTENT = 1
        OTHERS                  = 2.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zbc_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_bal_log_create( CHANGING
        i_s_log = l_i_s_log
        e_log_handle = l_e_log_handle ).
    ENDIF.

    e_log_handle = l_e_log_handle.
  ENDMETHOD.

  METHOD zif_zbc_bal~bal_log_msg_add.
    DATA l_i_log_handle TYPE BALLOGHNDL.
    DATA l_i_s_msg TYPE BAL_S_MSG.
    DATA l_e_msg_was_displayed TYPE BOOLEAN.
    DATA l_e_msg_was_logged TYPE BOOLEAN.
    DATA l_e_s_msg_handle TYPE BALMSGHNDL.
    l_i_log_handle = i_log_handle.
    l_i_s_msg = i_s_msg.

    IF mo_exit IS BOUND.
      mo_exit->before_bal_log_msg_add( CHANGING
        i_log_handle = l_i_log_handle
        i_s_msg = l_i_s_msg
        e_msg_was_displayed = l_e_msg_was_displayed
        e_msg_was_logged = l_e_msg_was_logged
        e_s_msg_handle = l_e_s_msg_handle ).
    ENDIF.

    CALL FUNCTION 'BAL_LOG_MSG_ADD'
      EXPORTING
        I_LOG_HANDLE = l_i_log_handle
        I_S_MSG      = l_i_s_msg
      IMPORTING
        E_MSG_WAS_DISPLAYED = l_e_msg_was_displayed
        E_MSG_WAS_LOGGED    = l_e_msg_was_logged
        E_S_MSG_HANDLE      = l_e_s_msg_handle
      EXCEPTIONS
        LOG_IS_FULL      = 1
        LOG_NOT_FOUND    = 2
        MSG_INCONSISTENT = 3
        OTHERS           = 4.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zbc_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_bal_log_msg_add( CHANGING
        i_log_handle = l_i_log_handle
        i_s_msg = l_i_s_msg
        e_msg_was_displayed = l_e_msg_was_displayed
        e_msg_was_logged = l_e_msg_was_logged
        e_s_msg_handle = l_e_s_msg_handle ).
    ENDIF.

    e_msg_was_displayed = l_e_msg_was_displayed.
    e_msg_was_logged = l_e_msg_was_logged.
    e_s_msg_handle = l_e_s_msg_handle.
  ENDMETHOD.

  METHOD zif_zbc_bal~bal_db_save.
    DATA l_i_2th_connection TYPE BOOLEAN.
    DATA l_i_2th_connect_commit TYPE BOOLEAN.
    DATA l_i_client TYPE SYST-MANDT.
    DATA l_i_in_update_task TYPE BOOLEAN.
    DATA l_i_link2job TYPE BOOLEAN.
    DATA l_i_save_all TYPE BOOLEAN.
    DATA l_i_t_log_handle TYPE BAL_T_LOGH.
    DATA l_e_new_lognumbers TYPE BAL_T_LGNM.
    DATA l_e_second_connection TYPE DBCON_NAME.
    l_i_2th_connection = i_2th_connection.
    l_i_2th_connect_commit = i_2th_connect_commit.
    l_i_client = i_client.
    l_i_in_update_task = i_in_update_task.
    l_i_link2job = i_link2job.
    l_i_save_all = i_save_all.
    l_i_t_log_handle = i_t_log_handle.

    IF mo_exit IS BOUND.
      mo_exit->before_bal_db_save( CHANGING
        i_2th_connection = l_i_2th_connection
        i_2th_connect_commit = l_i_2th_connect_commit
        i_client = l_i_client
        i_in_update_task = l_i_in_update_task
        i_link2job = l_i_link2job
        i_save_all = l_i_save_all
        i_t_log_handle = l_i_t_log_handle
        e_new_lognumbers = l_e_new_lognumbers
        e_second_connection = l_e_second_connection ).
    ENDIF.

    CALL FUNCTION 'BAL_DB_SAVE'
      EXPORTING
        I_2TH_CONNECTION     = l_i_2th_connection
        I_2TH_CONNECT_COMMIT = l_i_2th_connect_commit
        I_CLIENT             = l_i_client
        I_IN_UPDATE_TASK     = l_i_in_update_task
        I_LINK2JOB           = l_i_link2job
        I_SAVE_ALL           = l_i_save_all
        I_T_LOG_HANDLE       = l_i_t_log_handle
      IMPORTING
        E_NEW_LOGNUMBERS    = l_e_new_lognumbers
        E_SECOND_CONNECTION = l_e_second_connection
      EXCEPTIONS
        LOG_NOT_FOUND    = 1
        NUMBERING_ERROR  = 2
        SAVE_NOT_ALLOWED = 3
        OTHERS           = 4.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zbc_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_bal_db_save( CHANGING
        i_2th_connection = l_i_2th_connection
        i_2th_connect_commit = l_i_2th_connect_commit
        i_client = l_i_client
        i_in_update_task = l_i_in_update_task
        i_link2job = l_i_link2job
        i_save_all = l_i_save_all
        i_t_log_handle = l_i_t_log_handle
        e_new_lognumbers = l_e_new_lognumbers
        e_second_connection = l_e_second_connection ).
    ENDIF.

    e_new_lognumbers = l_e_new_lognumbers.
    e_second_connection = l_e_second_connection.
  ENDMETHOD.

  METHOD zif_zbc_bal~appl_log_write_log_parameters.
    DATA l_log_handle TYPE BALHDR-LOG_HANDLE.
    DATA l_object TYPE BALHDR-OBJECT.
    DATA l_subobject TYPE BALHDR-SUBOBJECT.
    DATA l_parameters TYPE zif_zbc_types=>tt_spar.
    l_log_handle = log_handle.
    l_object = object.
    l_subobject = subobject.
    l_parameters = parameters.

    IF mo_exit IS BOUND.
      mo_exit->before_appl_log_write_log_parameters( CHANGING
        log_handle = l_log_handle
        object = l_object
        subobject = l_subobject
        parameters = l_parameters ).
    ENDIF.

    CALL FUNCTION 'APPL_LOG_WRITE_LOG_PARAMETERS'
      EXPORTING
        LOG_HANDLE = l_log_handle
        OBJECT     = l_object
        SUBOBJECT  = l_subobject
      TABLES
        PARAMETERS = l_parameters
      EXCEPTIONS
        NO_HEADER                = 1
        NO_TEXT_AND_NO_USER_EXIT = 2
        OBJECT_NOT_FOUND         = 3
        SUBOBJECT_NOT_FOUND      = 4
        OTHERS                   = 5.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zbc_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_appl_log_write_log_parameters( CHANGING
        log_handle = l_log_handle
        object = l_object
        subobject = l_subobject
        parameters = l_parameters ).
    ENDIF.

    parameters = l_parameters.
  ENDMETHOD.

ENDCLASS.
