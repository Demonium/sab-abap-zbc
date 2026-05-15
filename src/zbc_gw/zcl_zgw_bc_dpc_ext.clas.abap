*"* ZBC — OData V2 Data Provider (extension). Generated (phase 2).
*"* Generic dispatch: GET_ENTITYSET over read entities, EXECUTE_ACTION
*"* over write actions. Each branch instantiates the assistance class
*"* (adapter zcl_zbc_<area>) and calls its port method.
CLASS zcl_zgw_bc_dpc_ext DEFINITION
  PUBLIC INHERITING FROM /iwbep/cl_mgw_push_abs_data CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS /iwbep/if_mgw_appl_srv_runtime~get_entityset  REDEFINITION.
    METHODS /iwbep/if_mgw_appl_srv_runtime~execute_action REDEFINITION.
ENDCLASS.

CLASS zcl_zgw_bc_dpc_ext IMPLEMENTATION.

  METHOD /iwbep/if_mgw_appl_srv_runtime~get_entityset.
    DATA lo_bal TYPE REF TO zcl_zbc_bal.
    DATA lo_transport TYPE REF TO zcl_zbc_transport.
    DATA lo_users TYPE REF TO zcl_zbc_users.
    CASE iv_entity_set_name.
      WHEN 'UserSet'.
        CREATE OBJECT lo_users.
        " assistance class: zcl_zbc_users ; read FM: BAPI_USER_GET_DETAIL
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_users->zif_zbc_users~user_get_detail( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'TransportRequestSet'.
        CREATE OBJECT lo_transport.
        " assistance class: zcl_zbc_transport ; read FM: TR_REQUEST_CHOICE
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_transport->zif_zbc_transport~tr_request_choice( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'ApplicationLogSet'.
        CREATE OBJECT lo_bal.
        " assistance class: zcl_zbc_bal ; read FM: BAL_DSP_LOG_DISPLAY
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_bal->zif_zbc_bal~bal_dsp_log_display( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
    ENDCASE.
  ENDMETHOD.

  METHOD /iwbep/if_mgw_appl_srv_runtime~execute_action.
    DATA lo_bal TYPE REF TO zcl_zbc_bal.
    DATA lo_transport TYPE REF TO zcl_zbc_transport.
    DATA lo_users TYPE REF TO zcl_zbc_users.
    CASE iv_action_name.
      WHEN 'UserCreate'.
        CREATE OBJECT lo_users.
        " assistance class: zcl_zbc_users ; write FM: BAPI_USER_CREATE1
        " TODO bind it_parameter -> adapter params
        " lo_users->zif_zbc_users~user_create1( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'UserChange'.
        CREATE OBJECT lo_users.
        " assistance class: zcl_zbc_users ; write FM: BAPI_USER_CHANGE
        " TODO bind it_parameter -> adapter params
        " lo_users->zif_zbc_users~user_change( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'UserDelete'.
        CREATE OBJECT lo_users.
        " assistance class: zcl_zbc_users ; write FM: BAPI_USER_DELETE
        " TODO bind it_parameter -> adapter params
        " lo_users->zif_zbc_users~user_delete( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'UserLock'.
        CREATE OBJECT lo_users.
        " assistance class: zcl_zbc_users ; write FM: BAPI_USER_LOCK
        " TODO bind it_parameter -> adapter params
        " lo_users->zif_zbc_users~user_lock( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'UserUnlock'.
        CREATE OBJECT lo_users.
        " assistance class: zcl_zbc_users ; write FM: BAPI_USER_UNLOCK
        " TODO bind it_parameter -> adapter params
        " lo_users->zif_zbc_users~user_unlock( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'UserProfilesAssign'.
        CREATE OBJECT lo_users.
        " assistance class: zcl_zbc_users ; write FM: BAPI_USER_PROFILES_ASSIGN
        " TODO bind it_parameter -> adapter params
        " lo_users->zif_zbc_users~user_profiles_assign( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'UserRolesAssign'.
        CREATE OBJECT lo_users.
        " assistance class: zcl_zbc_users ; write FM: BAPI_USER_LOCACTGROUPS_ASSIGN
        " TODO bind it_parameter -> adapter params
        " lo_users->zif_zbc_users~user_locactgroups_assign( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'UserRolesDelete'.
        CREATE OBJECT lo_users.
        " assistance class: zcl_zbc_users ; write FM: BAPI_USER_LOCACTGROUPS_DELETE
        " TODO bind it_parameter -> adapter params
        " lo_users->zif_zbc_users~user_locactgroups_delete( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'TransportInsertObject'.
        CREATE OBJECT lo_transport.
        " assistance class: zcl_zbc_transport ; write FM: TR_INSERT_NEW_COMM
        " TODO bind it_parameter -> adapter params
        " lo_transport->zif_zbc_transport~tr_insert_new_comm( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'TransportRelease'.
        CREATE OBJECT lo_transport.
        " assistance class: zcl_zbc_transport ; write FM: TR_RELEASE_REQUEST
        " TODO bind it_parameter -> adapter params
        " lo_transport->zif_zbc_transport~tr_release_request( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'LogCreate'.
        CREATE OBJECT lo_bal.
        " assistance class: zcl_zbc_bal ; write FM: BAL_LOG_CREATE
        " TODO bind it_parameter -> adapter params
        " lo_bal->zif_zbc_bal~bal_log_create( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'LogMsgAdd'.
        CREATE OBJECT lo_bal.
        " assistance class: zcl_zbc_bal ; write FM: BAL_LOG_MSG_ADD
        " TODO bind it_parameter -> adapter params
        " lo_bal->zif_zbc_bal~bal_log_msg_add( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'LogSave'.
        CREATE OBJECT lo_bal.
        " assistance class: zcl_zbc_bal ; write FM: BAL_DB_SAVE
        " TODO bind it_parameter -> adapter params
        " lo_bal->zif_zbc_bal~bal_db_save( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'LogWrite'.
        CREATE OBJECT lo_bal.
        " assistance class: zcl_zbc_bal ; write FM: APPL_LOG_WRITE_LOG_PARAMETERS
        " TODO bind it_parameter -> adapter params
        " lo_bal->zif_zbc_bal~appl_log_write_log_parameters( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
    ENDCASE.
  ENDMETHOD.

ENDCLASS.
