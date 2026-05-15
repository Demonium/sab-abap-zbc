*"* ZBC — SU01 Users BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zbc_users constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zbc_users_exit PUBLIC.

  METHODS before_user_get_detail
    CHANGING
      !cache_results TYPE FLAG_X
      !username TYPE BAPIBNAME-BAPIBNAME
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
      !uclasssys TYPE zif_zbc_types=>tt_bapiuclasssys.
  METHODS after_user_get_detail
    CHANGING
      !cache_results TYPE FLAG_X
      !username TYPE BAPIBNAME-BAPIBNAME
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
      !uclasssys TYPE zif_zbc_types=>tt_bapiuclasssys.

  METHODS before_user_getlist
    CHANGING
      !max_rows TYPE BAPIUSMISC-BAPIMAXROW
      !with_username TYPE BAPIUSMISC-WITH_NAME
      !rows TYPE BAPIUSMISC-BAPIROWS
      !return TYPE zif_zbc_types=>tt_bapiret2
      !selection_exp TYPE zif_zbc_types=>tt_bapiussexp
      !selection_range TYPE zif_zbc_types=>tt_bapiussrge
      !userlist TYPE zif_zbc_types=>tt_bapiusname.
  METHODS after_user_getlist
    CHANGING
      !max_rows TYPE BAPIUSMISC-BAPIMAXROW
      !with_username TYPE BAPIUSMISC-WITH_NAME
      !rows TYPE BAPIUSMISC-BAPIROWS
      !return TYPE zif_zbc_types=>tt_bapiret2
      !selection_exp TYPE zif_zbc_types=>tt_bapiussexp
      !selection_range TYPE zif_zbc_types=>tt_bapiussrge
      !userlist TYPE zif_zbc_types=>tt_bapiusname.

  METHODS before_user_existence_check
    CHANGING
      !username TYPE BAPIBNAME-BAPIBNAME
      !return TYPE BAPIRET2.
  METHODS after_user_existence_check
    CHANGING
      !username TYPE BAPIBNAME-BAPIBNAME
      !return TYPE BAPIRET2.

  METHODS before_user_create1
    CHANGING
      !address TYPE BAPIADDR3
      !alias TYPE BAPIALIAS
      !company TYPE BAPIUSCOMP
      !defaults TYPE BAPIDEFAUL
      !description TYPE BAPIUSDESC
      !ex_address TYPE BAPIADDR3-PERS_NO
      !force_system_assignment TYPE BAPIFLAG-BAPIFLAG
      !generate_pwd TYPE BAPIFLAG-BAPIFLAG
      !lock_locally TYPE BAPIUSLOCKX-BAPIUSLOCK
      !logondata TYPE BAPILOGOND
      !name_in TYPE BAPIBNAME
      !password TYPE BAPIPWD
      !ref_user TYPE BAPIREFUS
      !self_register TYPE BAPIFLAG-BAPIFLAG
      !snc TYPE BAPISNCU
      !tech_user TYPE BAPITECHUSER
      !uclass TYPE BAPIUCLASS
      !username TYPE BAPIBNAME-BAPIBNAME
      !generated_password TYPE BAPIPWD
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
      !return TYPE zif_zbc_types=>tt_bapiret2.
  METHODS after_user_create1
    CHANGING
      !address TYPE BAPIADDR3
      !alias TYPE BAPIALIAS
      !company TYPE BAPIUSCOMP
      !defaults TYPE BAPIDEFAUL
      !description TYPE BAPIUSDESC
      !ex_address TYPE BAPIADDR3-PERS_NO
      !force_system_assignment TYPE BAPIFLAG-BAPIFLAG
      !generate_pwd TYPE BAPIFLAG-BAPIFLAG
      !lock_locally TYPE BAPIUSLOCKX-BAPIUSLOCK
      !logondata TYPE BAPILOGOND
      !name_in TYPE BAPIBNAME
      !password TYPE BAPIPWD
      !ref_user TYPE BAPIREFUS
      !self_register TYPE BAPIFLAG-BAPIFLAG
      !snc TYPE BAPISNCU
      !tech_user TYPE BAPITECHUSER
      !uclass TYPE BAPIUCLASS
      !username TYPE BAPIBNAME-BAPIBNAME
      !generated_password TYPE BAPIPWD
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
      !return TYPE zif_zbc_types=>tt_bapiret2.

  METHODS before_user_change
    CHANGING
      !addcomx TYPE BAPIADCOMX
      !address TYPE BAPIADDR3
      !addressx TYPE BAPIADDR3X
      !alias TYPE BAPIALIAS
      !aliasx TYPE BAPIALIASX
      !back_distribution TYPE BAPIFLAG
      !company TYPE BAPIUSCOMP
      !companyx TYPE BAPIUSCOMX
      !defaults TYPE BAPIDEFAUL
      !defaultsx TYPE BAPIDEFAX
      !description TYPE BAPIUSDESC
      !descriptionx TYPE BAPIUSDESCX
      !extidsx TYPE BAPIUSEXTIDX
      !generate_pwd TYPE BAPIFLAG-BAPIFLAG
      !groupsx TYPE BAPIGROUPX
      !logondata TYPE BAPILOGOND
      !logondatax TYPE BAPILOGONX
      !parameterx TYPE BAPIPARAMX
      !password TYPE BAPIPWD
      !passwordx TYPE BAPIPWDX
      !productive_pwd TYPE BAPIFLAG-BAPIFLAG
      !ref_user TYPE BAPIREFUS
      !ref_userx TYPE BAPIREFUSX
      !snc TYPE BAPISNCU
      !sncx TYPE BAPISNCUX
      !uclass TYPE BAPIUCLASS
      !uclassx TYPE BAPIUCLASSX
      !username TYPE BAPIBNAME-BAPIBNAME
      !generated_password TYPE BAPIPWD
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
      !uclasssys TYPE zif_zbc_types=>tt_bapiuclasssys.
  METHODS after_user_change
    CHANGING
      !addcomx TYPE BAPIADCOMX
      !address TYPE BAPIADDR3
      !addressx TYPE BAPIADDR3X
      !alias TYPE BAPIALIAS
      !aliasx TYPE BAPIALIASX
      !back_distribution TYPE BAPIFLAG
      !company TYPE BAPIUSCOMP
      !companyx TYPE BAPIUSCOMX
      !defaults TYPE BAPIDEFAUL
      !defaultsx TYPE BAPIDEFAX
      !description TYPE BAPIUSDESC
      !descriptionx TYPE BAPIUSDESCX
      !extidsx TYPE BAPIUSEXTIDX
      !generate_pwd TYPE BAPIFLAG-BAPIFLAG
      !groupsx TYPE BAPIGROUPX
      !logondata TYPE BAPILOGOND
      !logondatax TYPE BAPILOGONX
      !parameterx TYPE BAPIPARAMX
      !password TYPE BAPIPWD
      !passwordx TYPE BAPIPWDX
      !productive_pwd TYPE BAPIFLAG-BAPIFLAG
      !ref_user TYPE BAPIREFUS
      !ref_userx TYPE BAPIREFUSX
      !snc TYPE BAPISNCU
      !sncx TYPE BAPISNCUX
      !uclass TYPE BAPIUCLASS
      !uclassx TYPE BAPIUCLASSX
      !username TYPE BAPIBNAME-BAPIBNAME
      !generated_password TYPE BAPIPWD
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
      !uclasssys TYPE zif_zbc_types=>tt_bapiuclasssys.

  METHODS before_user_delete
    CHANGING
      !username TYPE BAPIBNAME-BAPIBNAME
      !return TYPE zif_zbc_types=>tt_bapiret2.
  METHODS after_user_delete
    CHANGING
      !username TYPE BAPIBNAME-BAPIBNAME
      !return TYPE zif_zbc_types=>tt_bapiret2.

  METHODS before_user_lock
    CHANGING
      !username TYPE BAPIBNAME-BAPIBNAME
      !return TYPE zif_zbc_types=>tt_bapiret2.
  METHODS after_user_lock
    CHANGING
      !username TYPE BAPIBNAME-BAPIBNAME
      !return TYPE zif_zbc_types=>tt_bapiret2.

  METHODS before_user_unlock
    CHANGING
      !username TYPE BAPIBNAME-BAPIBNAME
      !return TYPE zif_zbc_types=>tt_bapiret2.
  METHODS after_user_unlock
    CHANGING
      !username TYPE BAPIBNAME-BAPIBNAME
      !return TYPE zif_zbc_types=>tt_bapiret2.

  METHODS before_user_profiles_assign
    CHANGING
      !username TYPE BAPIBNAME-BAPIBNAME
      !profiles TYPE zif_zbc_types=>tt_bapiprof
      !return TYPE zif_zbc_types=>tt_bapiret2.
  METHODS after_user_profiles_assign
    CHANGING
      !username TYPE BAPIBNAME-BAPIBNAME
      !profiles TYPE zif_zbc_types=>tt_bapiprof
      !return TYPE zif_zbc_types=>tt_bapiret2.

  METHODS before_user_locactgroups_assign
    CHANGING
      !distribute_change_only TYPE CHAR01
      !incl_hr_assign TYPE CHAR01
      !no_db_update TYPE BAPI_NCOMT
      !username TYPE BAPIBNAME-BAPIBNAME
      !activitygroups TYPE zif_zbc_types=>tt_bapilocagr
      !return TYPE zif_zbc_types=>tt_bapiret2.
  METHODS after_user_locactgroups_assign
    CHANGING
      !distribute_change_only TYPE CHAR01
      !incl_hr_assign TYPE CHAR01
      !no_db_update TYPE BAPI_NCOMT
      !username TYPE BAPIBNAME-BAPIBNAME
      !activitygroups TYPE zif_zbc_types=>tt_bapilocagr
      !return TYPE zif_zbc_types=>tt_bapiret2.

  METHODS before_user_locactgroups_delete
    CHANGING
      !distribute TYPE CHAR01
      !username TYPE BAPIBNAME-BAPIBNAME
      !return TYPE zif_zbc_types=>tt_bapiret2.
  METHODS after_user_locactgroups_delete
    CHANGING
      !distribute TYPE CHAR01
      !username TYPE BAPIBNAME-BAPIBNAME
      !return TYPE zif_zbc_types=>tt_bapiret2.

ENDINTERFACE.
