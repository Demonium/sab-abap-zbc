*"* ZBC — Transport requests (TR_*) adapter. Generated (phase 2).
*"* Optional zif_zbc_transport_exit runs before/after each FM call.
CLASS zcl_zbc_transport DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zbc_transport.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zbc_transport_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zbc_transport_exit.
ENDCLASS.

CLASS zcl_zbc_transport IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zbc_transport~tr_request_choice.
    DATA l_it_e071 TYPE TR_OBJECTS.
    DATA l_it_e071k TYPE TR_KEYS.
    DATA l_it_e071k_str TYPE E071K_STRTYP.
    DATA l_it_obj_entries TYPE CTS_OBJ_ENTRIES.
    DATA l_iv_cli_dep TYPE TRPARFLAG.
    DATA l_iv_foreign_request TYPE C.
    DATA l_iv_lock_objects TYPE TRPARFLAG.
    DATA l_iv_no_owner_check TYPE C.
    DATA l_iv_request TYPE TRKORR.
    DATA l_iv_request_types TYPE C.
    DATA l_iv_start_column TYPE SYST-CUCOL.
    DATA l_iv_start_row TYPE SYST-CUROW.
    DATA l_iv_suppress_dialog TYPE TRPARFLAG.
    DATA l_iv_title TYPE C.
    DATA l_iv_with_error_log TYPE C.
    DATA l_es_request TYPE TRWBO_REQUEST_HEADER.
    l_it_e071 = it_e071.
    l_it_e071k = it_e071k.
    l_it_e071k_str = it_e071k_str.
    l_it_obj_entries = it_obj_entries.
    l_iv_cli_dep = iv_cli_dep.
    l_iv_foreign_request = iv_foreign_request.
    l_iv_lock_objects = iv_lock_objects.
    l_iv_no_owner_check = iv_no_owner_check.
    l_iv_request = iv_request.
    l_iv_request_types = iv_request_types.
    l_iv_start_column = iv_start_column.
    l_iv_start_row = iv_start_row.
    l_iv_suppress_dialog = iv_suppress_dialog.
    l_iv_title = iv_title.
    l_iv_with_error_log = iv_with_error_log.

    IF mo_exit IS BOUND.
      mo_exit->before_tr_request_choice( CHANGING
        it_e071 = l_it_e071
        it_e071k = l_it_e071k
        it_e071k_str = l_it_e071k_str
        it_obj_entries = l_it_obj_entries
        iv_cli_dep = l_iv_cli_dep
        iv_foreign_request = l_iv_foreign_request
        iv_lock_objects = l_iv_lock_objects
        iv_no_owner_check = l_iv_no_owner_check
        iv_request = l_iv_request
        iv_request_types = l_iv_request_types
        iv_start_column = l_iv_start_column
        iv_start_row = l_iv_start_row
        iv_suppress_dialog = l_iv_suppress_dialog
        iv_title = l_iv_title
        iv_with_error_log = l_iv_with_error_log
        es_request = l_es_request ).
    ENDIF.

    CALL FUNCTION 'TR_REQUEST_CHOICE'
      EXPORTING
        IT_E071            = l_it_e071
        IT_E071K           = l_it_e071k
        IT_E071K_STR       = l_it_e071k_str
        IT_OBJ_ENTRIES     = l_it_obj_entries
        IV_CLI_DEP         = l_iv_cli_dep
        IV_FOREIGN_REQUEST = l_iv_foreign_request
        IV_LOCK_OBJECTS    = l_iv_lock_objects
        IV_NO_OWNER_CHECK  = l_iv_no_owner_check
        IV_REQUEST         = l_iv_request
        IV_REQUEST_TYPES   = l_iv_request_types
        IV_START_COLUMN    = l_iv_start_column
        IV_START_ROW       = l_iv_start_row
        IV_SUPPRESS_DIALOG = l_iv_suppress_dialog
        IV_TITLE           = l_iv_title
        IV_WITH_ERROR_LOG  = l_iv_with_error_log
      IMPORTING
        ES_REQUEST = l_es_request
      EXCEPTIONS
        CANCELLED_BY_USER    = 1
        ENQUEUE_ERROR        = 2
        INVALID_REQUEST      = 3
        INVALID_REQUEST_TYPE = 4
        NO_OBJECTS_APPENDED  = 5
        RECURSIVE_CALL       = 6
        USER_NOT_OWNER       = 7
        OTHERS               = 8.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zbc_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_tr_request_choice( CHANGING
        it_e071 = l_it_e071
        it_e071k = l_it_e071k
        it_e071k_str = l_it_e071k_str
        it_obj_entries = l_it_obj_entries
        iv_cli_dep = l_iv_cli_dep
        iv_foreign_request = l_iv_foreign_request
        iv_lock_objects = l_iv_lock_objects
        iv_no_owner_check = l_iv_no_owner_check
        iv_request = l_iv_request
        iv_request_types = l_iv_request_types
        iv_start_column = l_iv_start_column
        iv_start_row = l_iv_start_row
        iv_suppress_dialog = l_iv_suppress_dialog
        iv_title = l_iv_title
        iv_with_error_log = l_iv_with_error_log
        es_request = l_es_request ).
    ENDIF.

    es_request = l_es_request.
  ENDMETHOD.

  METHOD zif_zbc_transport~trint_order_choice.
    DATA l_iv_current_project TYPE TRKORR_P.
    DATA l_iv_project_check TYPE TRPARI-S_CHECKED.
    DATA l_iv_tarsystem TYPE E070-TARSYSTEM.
    DATA l_iv_warn_nostand_tar TYPE TRPARI-S_CHECKED.
    DATA l_wi_append_to_fo TYPE TRPARI-S_CHECKED.
    DATA l_wi_append_to_order TYPE TRPARI-S_CHECKED.
    DATA l_wi_category TYPE E070-KORRDEV.
    DATA l_wi_client TYPE E070C-CLIENT.
    DATA l_wi_cli_dep TYPE TRPARI-W_CLI_DEP.
    DATA l_wi_display_button TYPE TRPARI-S_CHECKED.
    DATA l_wi_e070 TYPE E070.
    DATA l_wi_order TYPE TRKORR.
    DATA l_wi_order_type TYPE TRFUNCTION.
    DATA l_wi_remove_locks TYPE TRPARI-S_CHECKED.
    DATA l_wi_simulation TYPE TRPARI-W_SIMULAT.
    DATA l_wi_suppress_dialog TYPE KO008-DIAL_FLAG.
    DATA l_wi_task_type TYPE TRFUNCTION.
    DATA l_we_order TYPE TRKORR.
    DATA l_we_task TYPE TRKORR.
    DATA l_wt_e071 TYPE zif_zbc_types=>tt_e071.
    DATA l_wt_e071k TYPE zif_zbc_types=>tt_e071k.
    l_iv_current_project = iv_current_project.
    l_iv_project_check = iv_project_check.
    l_iv_tarsystem = iv_tarsystem.
    l_iv_warn_nostand_tar = iv_warn_nostand_tar.
    l_wi_append_to_fo = wi_append_to_fo.
    l_wi_append_to_order = wi_append_to_order.
    l_wi_category = wi_category.
    l_wi_client = wi_client.
    l_wi_cli_dep = wi_cli_dep.
    l_wi_display_button = wi_display_button.
    l_wi_e070 = wi_e070.
    l_wi_order = wi_order.
    l_wi_order_type = wi_order_type.
    l_wi_remove_locks = wi_remove_locks.
    l_wi_simulation = wi_simulation.
    l_wi_suppress_dialog = wi_suppress_dialog.
    l_wi_task_type = wi_task_type.
    l_wt_e071 = wt_e071.
    l_wt_e071k = wt_e071k.

    IF mo_exit IS BOUND.
      mo_exit->before_trint_order_choice( CHANGING
        iv_current_project = l_iv_current_project
        iv_project_check = l_iv_project_check
        iv_tarsystem = l_iv_tarsystem
        iv_warn_nostand_tar = l_iv_warn_nostand_tar
        wi_append_to_fo = l_wi_append_to_fo
        wi_append_to_order = l_wi_append_to_order
        wi_category = l_wi_category
        wi_client = l_wi_client
        wi_cli_dep = l_wi_cli_dep
        wi_display_button = l_wi_display_button
        wi_e070 = l_wi_e070
        wi_order = l_wi_order
        wi_order_type = l_wi_order_type
        wi_remove_locks = l_wi_remove_locks
        wi_simulation = l_wi_simulation
        wi_suppress_dialog = l_wi_suppress_dialog
        wi_task_type = l_wi_task_type
        we_order = l_we_order
        we_task = l_we_task
        wt_e071 = l_wt_e071
        wt_e071k = l_wt_e071k ).
    ENDIF.

    CALL FUNCTION 'TRINT_ORDER_CHOICE'
      EXPORTING
        IV_CURRENT_PROJECT  = l_iv_current_project
        IV_PROJECT_CHECK    = l_iv_project_check
        IV_TARSYSTEM        = l_iv_tarsystem
        IV_WARN_NOSTAND_TAR = l_iv_warn_nostand_tar
        WI_APPEND_TO_FO     = l_wi_append_to_fo
        WI_APPEND_TO_ORDER  = l_wi_append_to_order
        WI_CATEGORY         = l_wi_category
        WI_CLIENT           = l_wi_client
        WI_CLI_DEP          = l_wi_cli_dep
        WI_DISPLAY_BUTTON   = l_wi_display_button
        WI_E070             = l_wi_e070
        WI_ORDER            = l_wi_order
        WI_ORDER_TYPE       = l_wi_order_type
        WI_REMOVE_LOCKS     = l_wi_remove_locks
        WI_SIMULATION       = l_wi_simulation
        WI_SUPPRESS_DIALOG  = l_wi_suppress_dialog
        WI_TASK_TYPE        = l_wi_task_type
      IMPORTING
        WE_ORDER = l_we_order
        WE_TASK  = l_we_task
      TABLES
        WT_E071  = l_wt_e071
        WT_E071K = l_wt_e071k
      EXCEPTIONS
        DISPLAY_MODE           = 1
        NO_CORRECTION_SELECTED = 2
        OBJECT_APPEND_ERROR    = 3
        RECURSIVE_CALL         = 4
        WRONG_ORDER_TYPE       = 5
        OTHERS                 = 6.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zbc_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_trint_order_choice( CHANGING
        iv_current_project = l_iv_current_project
        iv_project_check = l_iv_project_check
        iv_tarsystem = l_iv_tarsystem
        iv_warn_nostand_tar = l_iv_warn_nostand_tar
        wi_append_to_fo = l_wi_append_to_fo
        wi_append_to_order = l_wi_append_to_order
        wi_category = l_wi_category
        wi_client = l_wi_client
        wi_cli_dep = l_wi_cli_dep
        wi_display_button = l_wi_display_button
        wi_e070 = l_wi_e070
        wi_order = l_wi_order
        wi_order_type = l_wi_order_type
        wi_remove_locks = l_wi_remove_locks
        wi_simulation = l_wi_simulation
        wi_suppress_dialog = l_wi_suppress_dialog
        wi_task_type = l_wi_task_type
        we_order = l_we_order
        we_task = l_we_task
        wt_e071 = l_wt_e071
        wt_e071k = l_wt_e071k ).
    ENDIF.

    we_order = l_we_order.
    we_task = l_we_task.
    wt_e071 = l_wt_e071.
    wt_e071k = l_wt_e071k.
  ENDMETHOD.

  METHOD zif_zbc_transport~tr_insert_new_comm.
    DATA l_iv_devclass TYPE E070M-DEVCLASS.
    DATA l_iv_simulation TYPE TRPARI-W_SIMULAT.
    DATA l_iv_tardevcl TYPE E070M-TARDEVCL.
    DATA l_iv_tarlayer TYPE E070M-TARLAYER.
    DATA l_iv_tarsystem TYPE E070-TARSYSTEM.
    DATA l_wi_category TYPE E070-KORRDEV.
    DATA l_wi_client TYPE E070C-CLIENT.
    DATA l_wi_kurztext TYPE E07T-AS4TEXT.
    DATA l_wi_protect TYPE TRPARI-S_LOCKFLAG.
    DATA l_wi_strkorr TYPE E070-STRKORR.
    DATA l_wi_target_client TYPE E070C-TARCLIENT.
    DATA l_wi_trfunction TYPE E070-TRFUNCTION.
    DATA l_es_e070m TYPE E070M.
    DATA l_we_e070 TYPE E070.
    DATA l_we_e070c TYPE E070C.
    DATA l_we_e07t TYPE E07T.
    DATA l_we_trkorr TYPE E070-TRKORR.
    l_iv_devclass = iv_devclass.
    l_iv_simulation = iv_simulation.
    l_iv_tardevcl = iv_tardevcl.
    l_iv_tarlayer = iv_tarlayer.
    l_iv_tarsystem = iv_tarsystem.
    l_wi_category = wi_category.
    l_wi_client = wi_client.
    l_wi_kurztext = wi_kurztext.
    l_wi_protect = wi_protect.
    l_wi_strkorr = wi_strkorr.
    l_wi_target_client = wi_target_client.
    l_wi_trfunction = wi_trfunction.

    IF mo_exit IS BOUND.
      mo_exit->before_tr_insert_new_comm( CHANGING
        iv_devclass = l_iv_devclass
        iv_simulation = l_iv_simulation
        iv_tardevcl = l_iv_tardevcl
        iv_tarlayer = l_iv_tarlayer
        iv_tarsystem = l_iv_tarsystem
        wi_category = l_wi_category
        wi_client = l_wi_client
        wi_kurztext = l_wi_kurztext
        wi_protect = l_wi_protect
        wi_strkorr = l_wi_strkorr
        wi_target_client = l_wi_target_client
        wi_trfunction = l_wi_trfunction
        es_e070m = l_es_e070m
        we_e070 = l_we_e070
        we_e070c = l_we_e070c
        we_e07t = l_we_e07t
        we_trkorr = l_we_trkorr ).
    ENDIF.

    CALL FUNCTION 'TR_INSERT_NEW_COMM'
      EXPORTING
        IV_DEVCLASS      = l_iv_devclass
        IV_SIMULATION    = l_iv_simulation
        IV_TARDEVCL      = l_iv_tardevcl
        IV_TARLAYER      = l_iv_tarlayer
        IV_TARSYSTEM     = l_iv_tarsystem
        WI_CATEGORY      = l_wi_category
        WI_CLIENT        = l_wi_client
        WI_KURZTEXT      = l_wi_kurztext
        WI_PROTECT       = l_wi_protect
        WI_STRKORR       = l_wi_strkorr
        WI_TARGET_CLIENT = l_wi_target_client
        WI_TRFUNCTION    = l_wi_trfunction
      IMPORTING
        ES_E070M  = l_es_e070m
        WE_E070   = l_we_e070
        WE_E070C  = l_we_e070c
        WE_E07T   = l_we_e07t
        WE_TRKORR = l_we_trkorr
      EXCEPTIONS
        CLIENT_RANGE_FULL       = 1
        E070C_INSERT_ERROR      = 2
        E070L_INSERT_ERROR      = 3
        E070L_UPDATE_ERROR      = 4
        E070M_INSERT_ERROR      = 5
        E070_INSERT_ERROR       = 6
        E07T_INSERT_ERROR       = 7
        FILE_ACCESS_ERROR       = 8
        INTERNAL_ERROR          = 9
        INVALID_DEVCLASS        = 10
        INVALID_STATUS          = 11
        INVALID_TARGETSYSTEM    = 12
        INVALID_TARGET_DEVCLASS = 13
        INVALID_TARGET_LAYER    = 14
        NOT_AN_ORDER            = 15
        NO_AUTHORIZATION        = 16
        NO_SYSTEMNAME           = 17
        NO_SYSTEMTYPE           = 18
        ORDER_LOCK_FAILED       = 19
        ORDER_NOT_FOUND         = 20
        SAP_RANGE_FULL          = 21
        UNALLOWED_TRFUNCTION    = 22
        UNALLOWED_USER          = 23
        WRONG_CATEGORY          = 24
        WRONG_CLIENT            = 25
        OTHERS                  = 26.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zbc_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_tr_insert_new_comm( CHANGING
        iv_devclass = l_iv_devclass
        iv_simulation = l_iv_simulation
        iv_tardevcl = l_iv_tardevcl
        iv_tarlayer = l_iv_tarlayer
        iv_tarsystem = l_iv_tarsystem
        wi_category = l_wi_category
        wi_client = l_wi_client
        wi_kurztext = l_wi_kurztext
        wi_protect = l_wi_protect
        wi_strkorr = l_wi_strkorr
        wi_target_client = l_wi_target_client
        wi_trfunction = l_wi_trfunction
        es_e070m = l_es_e070m
        we_e070 = l_we_e070
        we_e070c = l_we_e070c
        we_e07t = l_we_e07t
        we_trkorr = l_we_trkorr ).
    ENDIF.

    es_e070m = l_es_e070m.
    we_e070 = l_we_e070.
    we_e070c = l_we_e070c.
    we_e07t = l_we_e07t.
    we_trkorr = l_we_trkorr.
  ENDMETHOD.

  METHOD zif_zbc_transport~tr_release_request.
    DATA l_iv_as_background_job TYPE TRBOOLEAN.
    DATA l_iv_dialog TYPE TRBOOLEAN.
    DATA l_iv_display_export_log TYPE TRBOOLEAN.
    DATA l_iv_simulation TYPE TRBOOLEAN.
    DATA l_iv_success_message TYPE TRBOOLEAN.
    DATA l_iv_trkorr TYPE E070-TRKORR.
    DATA l_iv_without_locking TYPE TRBOOLEAN.
    DATA l_es_request TYPE TRWBO_REQUEST.
    DATA l_et_deleted_tasks TYPE TRWBO_T_E070.
    l_iv_as_background_job = iv_as_background_job.
    l_iv_dialog = iv_dialog.
    l_iv_display_export_log = iv_display_export_log.
    l_iv_simulation = iv_simulation.
    l_iv_success_message = iv_success_message.
    l_iv_trkorr = iv_trkorr.
    l_iv_without_locking = iv_without_locking.

    IF mo_exit IS BOUND.
      mo_exit->before_tr_release_request( CHANGING
        iv_as_background_job = l_iv_as_background_job
        iv_dialog = l_iv_dialog
        iv_display_export_log = l_iv_display_export_log
        iv_simulation = l_iv_simulation
        iv_success_message = l_iv_success_message
        iv_trkorr = l_iv_trkorr
        iv_without_locking = l_iv_without_locking
        es_request = l_es_request
        et_deleted_tasks = l_et_deleted_tasks ).
    ENDIF.

    CALL FUNCTION 'TR_RELEASE_REQUEST'
      EXPORTING
        IV_AS_BACKGROUND_JOB  = l_iv_as_background_job
        IV_DIALOG             = l_iv_dialog
        IV_DISPLAY_EXPORT_LOG = l_iv_display_export_log
        IV_SIMULATION         = l_iv_simulation
        IV_SUCCESS_MESSAGE    = l_iv_success_message
        IV_TRKORR             = l_iv_trkorr
        IV_WITHOUT_LOCKING    = l_iv_without_locking
      IMPORTING
        ES_REQUEST       = l_es_request
        ET_DELETED_TASKS = l_et_deleted_tasks
      EXCEPTIONS
        ACTION_ABORTED_BY_USER     = 1
        CTS_INITIALIZATION_FAILURE = 2
        DB_ACCESS_ERROR            = 3
        DOCU_MISSING               = 4
        ENQUEUE_FAILED             = 5
        ERROR_IN_EXPORT_METHODS    = 6
        EXPORT_FAILED              = 7
        INVALID_REQUEST            = 8
        NO_AUTHORIZATION           = 9
        OBJECT_CHECK_ERROR         = 10
        REPEAT_TOO_EARLY           = 11
        REQUEST_ALREADY_RELEASED   = 12
        OTHERS                     = 13.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zbc_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_tr_release_request( CHANGING
        iv_as_background_job = l_iv_as_background_job
        iv_dialog = l_iv_dialog
        iv_display_export_log = l_iv_display_export_log
        iv_simulation = l_iv_simulation
        iv_success_message = l_iv_success_message
        iv_trkorr = l_iv_trkorr
        iv_without_locking = l_iv_without_locking
        es_request = l_es_request
        et_deleted_tasks = l_et_deleted_tasks ).
    ENDIF.

    es_request = l_es_request.
    et_deleted_tasks = l_et_deleted_tasks.
  ENDMETHOD.

ENDCLASS.
