*"* ZBC — SU01 Users port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zbc_users PUBLIC.

  "! Wraps BAPI_USER_GET_DETAIL.
  METHODS user_get_detail
    IMPORTING
      !cache_results TYPE FLAG_X OPTIONAL
      !username TYPE BAPIBNAME-BAPIBNAME
    EXPORTING
      !address TYPE BAPIADDR3
      !admindata TYPE BAPIUSERADMIN
      !alias TYPE BAPIALIAS
      !company TYPE BAPIUSCOMP
      !defaults TYPE BAPIDEFAUL
      !description TYPE BAPIUSDESC
      !identity TYPE BAPIIDENTITY
      !islocked TYPE BAPISLOCKD
      !lastmodified TYPE BAPIMODDAT
      !logondata TYPE BAPILOGOND
      !ref_user TYPE BAPIREFUS
      !snc TYPE BAPISNCU
      !uclass TYPE BAPIUCLASS
    CHANGING
      !activitygroups TYPE zif_zbc_types=>tt_bapiagr
      !addcomrem TYPE zif_zbc_types=>tt_bapicomrem
      !addfax TYPE zif_zbc_types=>tt_bapiadfax
      !addpag TYPE zif_zbc_types=>tt_bapiadpag
      !addprt TYPE zif_zbc_types=>tt_bapiadprt
      !addrfc TYPE zif_zbc_types=>tt_bapiadrfc
      !addrml TYPE zif_zbc_types=>tt_bapiadrml
      !addsmtp TYPE zif_zbc_types=>tt_bapiadsmtp
      !addssf TYPE zif_zbc_types=>tt_bapiadssf
      !addtel TYPE zif_zbc_types=>tt_bapiadtel
      !addtlx TYPE zif_zbc_types=>tt_bapiadtlx
      !addttx TYPE zif_zbc_types=>tt_bapiadttx
      !adduri TYPE zif_zbc_types=>tt_bapiaduri
      !addx400 TYPE zif_zbc_types=>tt_bapiadx400
      !extidhead TYPE zif_zbc_types=>tt_bapiusextidhead
      !extidpart TYPE zif_zbc_types=>tt_bapiusextidpart
      !groups TYPE zif_zbc_types=>tt_bapigroups
      !parameter TYPE zif_zbc_types=>tt_bapiparam
      !parameter1 TYPE zif_zbc_types=>tt_bapiparam1
      !profiles TYPE zif_zbc_types=>tt_bapiprof
      !return TYPE zif_zbc_types=>tt_bapiret2
      !systems TYPE zif_zbc_types=>tt_bapircvsys
      !uclasssys TYPE zif_zbc_types=>tt_bapiuclasssys
    RAISING zcx_zbc_error.

  "! Wraps BAPI_USER_GETLIST.
  METHODS user_getlist
    IMPORTING
      !max_rows TYPE BAPIUSMISC-BAPIMAXROW OPTIONAL
      !with_username TYPE BAPIUSMISC-WITH_NAME OPTIONAL
    EXPORTING
      !rows TYPE BAPIUSMISC-BAPIROWS
    CHANGING
      !return TYPE zif_zbc_types=>tt_bapiret2
      !selection_exp TYPE zif_zbc_types=>tt_bapiussexp
      !selection_range TYPE zif_zbc_types=>tt_bapiussrge
      !userlist TYPE zif_zbc_types=>tt_bapiusname
    RAISING zcx_zbc_error.

  "! Wraps BAPI_USER_EXISTENCE_CHECK.
  METHODS user_existence_check
    IMPORTING
      !username TYPE BAPIBNAME-BAPIBNAME
    EXPORTING
      !return TYPE BAPIRET2
    RAISING zcx_zbc_error.

  "! Wraps BAPI_USER_CREATE1.
  METHODS user_create1
    IMPORTING
      !address TYPE BAPIADDR3
      !alias TYPE BAPIALIAS OPTIONAL
      !company TYPE BAPIUSCOMP OPTIONAL
      !defaults TYPE BAPIDEFAUL OPTIONAL
      !description TYPE BAPIUSDESC OPTIONAL
      !ex_address TYPE BAPIADDR3-PERS_NO OPTIONAL
      !force_system_assignment TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !generate_pwd TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !lock_locally TYPE BAPIUSLOCKX-BAPIUSLOCK OPTIONAL
      !logondata TYPE BAPILOGOND
      !name_in TYPE BAPIBNAME OPTIONAL
      !password TYPE BAPIPWD
      !ref_user TYPE BAPIREFUS OPTIONAL
      !self_register TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !snc TYPE BAPISNCU OPTIONAL
      !tech_user TYPE BAPITECHUSER OPTIONAL
      !uclass TYPE BAPIUCLASS OPTIONAL
      !username TYPE BAPIBNAME-BAPIBNAME
    EXPORTING
      !generated_password TYPE BAPIPWD
    CHANGING
      !addcomrem TYPE zif_zbc_types=>tt_bapicomrem
      !addfax TYPE zif_zbc_types=>tt_bapiadfax
      !addpag TYPE zif_zbc_types=>tt_bapiadpag
      !addprt TYPE zif_zbc_types=>tt_bapiadprt
      !addrfc TYPE zif_zbc_types=>tt_bapiadrfc
      !addrml TYPE zif_zbc_types=>tt_bapiadrml
      !addsmtp TYPE zif_zbc_types=>tt_bapiadsmtp
      !addssf TYPE zif_zbc_types=>tt_bapiadssf
      !addtel TYPE zif_zbc_types=>tt_bapiadtel
      !addtlx TYPE zif_zbc_types=>tt_bapiadtlx
      !addttx TYPE zif_zbc_types=>tt_bapiadttx
      !adduri TYPE zif_zbc_types=>tt_bapiaduri
      !addx400 TYPE zif_zbc_types=>tt_bapiadx400
      !extidhead TYPE zif_zbc_types=>tt_bapiusextidhead
      !extidpart TYPE zif_zbc_types=>tt_bapiusextidpart
      !groups TYPE zif_zbc_types=>tt_bapigroups
      !parameter TYPE zif_zbc_types=>tt_bapiparam
      !parameter1 TYPE zif_zbc_types=>tt_bapiparam1
      !return TYPE zif_zbc_types=>tt_bapiret2
    RAISING zcx_zbc_error.

  "! Wraps BAPI_USER_CHANGE.
  METHODS user_change
    IMPORTING
      !addcomx TYPE BAPIADCOMX OPTIONAL
      !address TYPE BAPIADDR3 OPTIONAL
      !addressx TYPE BAPIADDR3X OPTIONAL
      !alias TYPE BAPIALIAS OPTIONAL
      !aliasx TYPE BAPIALIASX OPTIONAL
      !back_distribution TYPE BAPIFLAG OPTIONAL
      !company TYPE BAPIUSCOMP OPTIONAL
      !companyx TYPE BAPIUSCOMX OPTIONAL
      !defaults TYPE BAPIDEFAUL OPTIONAL
      !defaultsx TYPE BAPIDEFAX OPTIONAL
      !description TYPE BAPIUSDESC OPTIONAL
      !descriptionx TYPE BAPIUSDESCX OPTIONAL
      !extidsx TYPE BAPIUSEXTIDX OPTIONAL
      !generate_pwd TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !groupsx TYPE BAPIGROUPX OPTIONAL
      !logondata TYPE BAPILOGOND OPTIONAL
      !logondatax TYPE BAPILOGONX OPTIONAL
      !parameterx TYPE BAPIPARAMX OPTIONAL
      !password TYPE BAPIPWD OPTIONAL
      !passwordx TYPE BAPIPWDX OPTIONAL
      !productive_pwd TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !ref_user TYPE BAPIREFUS OPTIONAL
      !ref_userx TYPE BAPIREFUSX OPTIONAL
      !snc TYPE BAPISNCU OPTIONAL
      !sncx TYPE BAPISNCUX OPTIONAL
      !uclass TYPE BAPIUCLASS OPTIONAL
      !uclassx TYPE BAPIUCLASSX OPTIONAL
      !username TYPE BAPIBNAME-BAPIBNAME
    EXPORTING
      !generated_password TYPE BAPIPWD
    CHANGING
      !addcomrem TYPE zif_zbc_types=>tt_bapicomrem
      !addfax TYPE zif_zbc_types=>tt_bapiadfax
      !addpag TYPE zif_zbc_types=>tt_bapiadpag
      !addprt TYPE zif_zbc_types=>tt_bapiadprt
      !addrfc TYPE zif_zbc_types=>tt_bapiadrfc
      !addrml TYPE zif_zbc_types=>tt_bapiadrml
      !addsmtp TYPE zif_zbc_types=>tt_bapiadsmtp
      !addssf TYPE zif_zbc_types=>tt_bapiadssf
      !addtel TYPE zif_zbc_types=>tt_bapiadtel
      !addtlx TYPE zif_zbc_types=>tt_bapiadtlx
      !addttx TYPE zif_zbc_types=>tt_bapiadttx
      !adduri TYPE zif_zbc_types=>tt_bapiaduri
      !addx400 TYPE zif_zbc_types=>tt_bapiadx400
      !extidhead TYPE zif_zbc_types=>tt_bapiusextidhead
      !extidpart TYPE zif_zbc_types=>tt_bapiusextidpart
      !groups TYPE zif_zbc_types=>tt_bapigroups
      !parameter TYPE zif_zbc_types=>tt_bapiparam
      !parameter1 TYPE zif_zbc_types=>tt_bapiparam1
      !return TYPE zif_zbc_types=>tt_bapiret2
      !uclasssys TYPE zif_zbc_types=>tt_bapiuclasssys
    RAISING zcx_zbc_error.

  "! Wraps BAPI_USER_DELETE.
  METHODS user_delete
    IMPORTING
      !username TYPE BAPIBNAME-BAPIBNAME
    CHANGING
      !return TYPE zif_zbc_types=>tt_bapiret2
    RAISING zcx_zbc_error.

  "! Wraps BAPI_USER_LOCK.
  METHODS user_lock
    IMPORTING
      !username TYPE BAPIBNAME-BAPIBNAME
    CHANGING
      !return TYPE zif_zbc_types=>tt_bapiret2
    RAISING zcx_zbc_error.

  "! Wraps BAPI_USER_UNLOCK.
  METHODS user_unlock
    IMPORTING
      !username TYPE BAPIBNAME-BAPIBNAME
    CHANGING
      !return TYPE zif_zbc_types=>tt_bapiret2
    RAISING zcx_zbc_error.

  "! Wraps BAPI_USER_PROFILES_ASSIGN.
  METHODS user_profiles_assign
    IMPORTING
      !username TYPE BAPIBNAME-BAPIBNAME
    CHANGING
      !profiles TYPE zif_zbc_types=>tt_bapiprof
      !return TYPE zif_zbc_types=>tt_bapiret2
    RAISING zcx_zbc_error.

  "! Wraps BAPI_USER_LOCACTGROUPS_ASSIGN.
  METHODS user_locactgroups_assign
    IMPORTING
      !distribute_change_only TYPE CHAR01 OPTIONAL
      !incl_hr_assign TYPE CHAR01 OPTIONAL
      !no_db_update TYPE BAPI_NCOMT OPTIONAL
      !username TYPE BAPIBNAME-BAPIBNAME
    CHANGING
      !activitygroups TYPE zif_zbc_types=>tt_bapilocagr
      !return TYPE zif_zbc_types=>tt_bapiret2
    RAISING zcx_zbc_error.

  "! Wraps BAPI_USER_LOCACTGROUPS_DELETE.
  METHODS user_locactgroups_delete
    IMPORTING
      !distribute TYPE CHAR01 OPTIONAL
      !username TYPE BAPIBNAME-BAPIBNAME
    CHANGING
      !return TYPE zif_zbc_types=>tt_bapiret2
    RAISING zcx_zbc_error.

ENDINTERFACE.
