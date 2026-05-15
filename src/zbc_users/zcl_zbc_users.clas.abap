*"* ZBC — SU01 Users adapter. Generated (phase 2).
*"* Optional zif_zbc_users_exit runs before/after each FM call.
CLASS zcl_zbc_users DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zbc_users.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zbc_users_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zbc_users_exit.
ENDCLASS.

CLASS zcl_zbc_users IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zbc_users~user_get_detail.
    DATA l_cache_results TYPE FLAG_X.
    DATA l_username TYPE BAPIBNAME-BAPIBNAME.
    DATA l_address TYPE BAPIADDR3.
    DATA l_admindata TYPE BAPIUSERADMIN.
    DATA l_alias TYPE BAPIALIAS.
    DATA l_company TYPE BAPIUSCOMP.
    DATA l_defaults TYPE BAPIDEFAUL.
    DATA l_description TYPE BAPIUSDESC.
    DATA l_identity TYPE BAPIIDENTITY.
    DATA l_islocked TYPE BAPISLOCKD.
    DATA l_lastmodified TYPE BAPIMODDAT.
    DATA l_logondata TYPE BAPILOGOND.
    DATA l_ref_user TYPE BAPIREFUS.
    DATA l_snc TYPE BAPISNCU.
    DATA l_uclass TYPE BAPIUCLASS.
    DATA l_activitygroups TYPE zif_zbc_types=>tt_bapiagr.
    DATA l_addcomrem TYPE zif_zbc_types=>tt_bapicomrem.
    DATA l_addfax TYPE zif_zbc_types=>tt_bapiadfax.
    DATA l_addpag TYPE zif_zbc_types=>tt_bapiadpag.
    DATA l_addprt TYPE zif_zbc_types=>tt_bapiadprt.
    DATA l_addrfc TYPE zif_zbc_types=>tt_bapiadrfc.
    DATA l_addrml TYPE zif_zbc_types=>tt_bapiadrml.
    DATA l_addsmtp TYPE zif_zbc_types=>tt_bapiadsmtp.
    DATA l_addssf TYPE zif_zbc_types=>tt_bapiadssf.
    DATA l_addtel TYPE zif_zbc_types=>tt_bapiadtel.
    DATA l_addtlx TYPE zif_zbc_types=>tt_bapiadtlx.
    DATA l_addttx TYPE zif_zbc_types=>tt_bapiadttx.
    DATA l_adduri TYPE zif_zbc_types=>tt_bapiaduri.
    DATA l_addx400 TYPE zif_zbc_types=>tt_bapiadx400.
    DATA l_extidhead TYPE zif_zbc_types=>tt_bapiusextidhead.
    DATA l_extidpart TYPE zif_zbc_types=>tt_bapiusextidpart.
    DATA l_groups TYPE zif_zbc_types=>tt_bapigroups.
    DATA l_parameter TYPE zif_zbc_types=>tt_bapiparam.
    DATA l_parameter1 TYPE zif_zbc_types=>tt_bapiparam1.
    DATA l_profiles TYPE zif_zbc_types=>tt_bapiprof.
    DATA l_return TYPE zif_zbc_types=>tt_bapiret2.
    DATA l_systems TYPE zif_zbc_types=>tt_bapircvsys.
    DATA l_uclasssys TYPE zif_zbc_types=>tt_bapiuclasssys.
    l_cache_results = cache_results.
    l_username = username.
    l_activitygroups = activitygroups.
    l_addcomrem = addcomrem.
    l_addfax = addfax.
    l_addpag = addpag.
    l_addprt = addprt.
    l_addrfc = addrfc.
    l_addrml = addrml.
    l_addsmtp = addsmtp.
    l_addssf = addssf.
    l_addtel = addtel.
    l_addtlx = addtlx.
    l_addttx = addttx.
    l_adduri = adduri.
    l_addx400 = addx400.
    l_extidhead = extidhead.
    l_extidpart = extidpart.
    l_groups = groups.
    l_parameter = parameter.
    l_parameter1 = parameter1.
    l_profiles = profiles.
    l_return = return.
    l_systems = systems.
    l_uclasssys = uclasssys.

    IF mo_exit IS BOUND.
      mo_exit->before_user_get_detail( CHANGING
        cache_results = l_cache_results
        username = l_username
        address = l_address
        admindata = l_admindata
        alias = l_alias
        company = l_company
        defaults = l_defaults
        description = l_description
        identity = l_identity
        islocked = l_islocked
        lastmodified = l_lastmodified
        logondata = l_logondata
        ref_user = l_ref_user
        snc = l_snc
        uclass = l_uclass
        activitygroups = l_activitygroups
        addcomrem = l_addcomrem
        addfax = l_addfax
        addpag = l_addpag
        addprt = l_addprt
        addrfc = l_addrfc
        addrml = l_addrml
        addsmtp = l_addsmtp
        addssf = l_addssf
        addtel = l_addtel
        addtlx = l_addtlx
        addttx = l_addttx
        adduri = l_adduri
        addx400 = l_addx400
        extidhead = l_extidhead
        extidpart = l_extidpart
        groups = l_groups
        parameter = l_parameter
        parameter1 = l_parameter1
        profiles = l_profiles
        return = l_return
        systems = l_systems
        uclasssys = l_uclasssys ).
    ENDIF.

    CALL FUNCTION 'BAPI_USER_GET_DETAIL'
      EXPORTING
        CACHE_RESULTS = l_cache_results
        USERNAME      = l_username
      IMPORTING
        ADDRESS      = l_address
        ADMINDATA    = l_admindata
        ALIAS        = l_alias
        COMPANY      = l_company
        DEFAULTS     = l_defaults
        DESCRIPTION  = l_description
        IDENTITY     = l_identity
        ISLOCKED     = l_islocked
        LASTMODIFIED = l_lastmodified
        LOGONDATA    = l_logondata
        REF_USER     = l_ref_user
        SNC          = l_snc
        UCLASS       = l_uclass
      TABLES
        ACTIVITYGROUPS = l_activitygroups
        ADDCOMREM      = l_addcomrem
        ADDFAX         = l_addfax
        ADDPAG         = l_addpag
        ADDPRT         = l_addprt
        ADDRFC         = l_addrfc
        ADDRML         = l_addrml
        ADDSMTP        = l_addsmtp
        ADDSSF         = l_addssf
        ADDTEL         = l_addtel
        ADDTLX         = l_addtlx
        ADDTTX         = l_addttx
        ADDURI         = l_adduri
        ADDX400        = l_addx400
        EXTIDHEAD      = l_extidhead
        EXTIDPART      = l_extidpart
        GROUPS         = l_groups
        PARAMETER      = l_parameter
        PARAMETER1     = l_parameter1
        PROFILES       = l_profiles
        RETURN         = l_return
        SYSTEMS        = l_systems
        UCLASSSYS      = l_uclasssys.

    IF mo_exit IS BOUND.
      mo_exit->after_user_get_detail( CHANGING
        cache_results = l_cache_results
        username = l_username
        address = l_address
        admindata = l_admindata
        alias = l_alias
        company = l_company
        defaults = l_defaults
        description = l_description
        identity = l_identity
        islocked = l_islocked
        lastmodified = l_lastmodified
        logondata = l_logondata
        ref_user = l_ref_user
        snc = l_snc
        uclass = l_uclass
        activitygroups = l_activitygroups
        addcomrem = l_addcomrem
        addfax = l_addfax
        addpag = l_addpag
        addprt = l_addprt
        addrfc = l_addrfc
        addrml = l_addrml
        addsmtp = l_addsmtp
        addssf = l_addssf
        addtel = l_addtel
        addtlx = l_addtlx
        addttx = l_addttx
        adduri = l_adduri
        addx400 = l_addx400
        extidhead = l_extidhead
        extidpart = l_extidpart
        groups = l_groups
        parameter = l_parameter
        parameter1 = l_parameter1
        profiles = l_profiles
        return = l_return
        systems = l_systems
        uclasssys = l_uclasssys ).
    ENDIF.

    address = l_address.
    admindata = l_admindata.
    alias = l_alias.
    company = l_company.
    defaults = l_defaults.
    description = l_description.
    identity = l_identity.
    islocked = l_islocked.
    lastmodified = l_lastmodified.
    logondata = l_logondata.
    ref_user = l_ref_user.
    snc = l_snc.
    uclass = l_uclass.
    activitygroups = l_activitygroups.
    addcomrem = l_addcomrem.
    addfax = l_addfax.
    addpag = l_addpag.
    addprt = l_addprt.
    addrfc = l_addrfc.
    addrml = l_addrml.
    addsmtp = l_addsmtp.
    addssf = l_addssf.
    addtel = l_addtel.
    addtlx = l_addtlx.
    addttx = l_addttx.
    adduri = l_adduri.
    addx400 = l_addx400.
    extidhead = l_extidhead.
    extidpart = l_extidpart.
    groups = l_groups.
    parameter = l_parameter.
    parameter1 = l_parameter1.
    profiles = l_profiles.
    return = l_return.
    systems = l_systems.
    uclasssys = l_uclasssys.
  ENDMETHOD.

  METHOD zif_zbc_users~user_getlist.
    DATA l_max_rows TYPE BAPIUSMISC-BAPIMAXROW.
    DATA l_with_username TYPE BAPIUSMISC-WITH_NAME.
    DATA l_rows TYPE BAPIUSMISC-BAPIROWS.
    DATA l_return TYPE zif_zbc_types=>tt_bapiret2.
    DATA l_selection_exp TYPE zif_zbc_types=>tt_bapiussexp.
    DATA l_selection_range TYPE zif_zbc_types=>tt_bapiussrge.
    DATA l_userlist TYPE zif_zbc_types=>tt_bapiusname.
    l_max_rows = max_rows.
    l_with_username = with_username.
    l_return = return.
    l_selection_exp = selection_exp.
    l_selection_range = selection_range.
    l_userlist = userlist.

    IF mo_exit IS BOUND.
      mo_exit->before_user_getlist( CHANGING
        max_rows = l_max_rows
        with_username = l_with_username
        rows = l_rows
        return = l_return
        selection_exp = l_selection_exp
        selection_range = l_selection_range
        userlist = l_userlist ).
    ENDIF.

    CALL FUNCTION 'BAPI_USER_GETLIST'
      EXPORTING
        MAX_ROWS      = l_max_rows
        WITH_USERNAME = l_with_username
      IMPORTING
        ROWS = l_rows
      TABLES
        RETURN          = l_return
        SELECTION_EXP   = l_selection_exp
        SELECTION_RANGE = l_selection_range
        USERLIST        = l_userlist.

    IF mo_exit IS BOUND.
      mo_exit->after_user_getlist( CHANGING
        max_rows = l_max_rows
        with_username = l_with_username
        rows = l_rows
        return = l_return
        selection_exp = l_selection_exp
        selection_range = l_selection_range
        userlist = l_userlist ).
    ENDIF.

    rows = l_rows.
    return = l_return.
    selection_exp = l_selection_exp.
    selection_range = l_selection_range.
    userlist = l_userlist.
  ENDMETHOD.

  METHOD zif_zbc_users~user_existence_check.
    DATA l_username TYPE BAPIBNAME-BAPIBNAME.
    DATA l_return TYPE BAPIRET2.
    l_username = username.

    IF mo_exit IS BOUND.
      mo_exit->before_user_existence_check( CHANGING
        username = l_username
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_USER_EXISTENCE_CHECK'
      EXPORTING
        USERNAME = l_username
      IMPORTING
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_user_existence_check( CHANGING
        username = l_username
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

  METHOD zif_zbc_users~user_create1.
    DATA l_address TYPE BAPIADDR3.
    DATA l_alias TYPE BAPIALIAS.
    DATA l_company TYPE BAPIUSCOMP.
    DATA l_defaults TYPE BAPIDEFAUL.
    DATA l_description TYPE BAPIUSDESC.
    DATA l_ex_address TYPE BAPIADDR3-PERS_NO.
    DATA l_force_system_assignment TYPE BAPIFLAG-BAPIFLAG.
    DATA l_generate_pwd TYPE BAPIFLAG-BAPIFLAG.
    DATA l_lock_locally TYPE BAPIUSLOCKX-BAPIUSLOCK.
    DATA l_logondata TYPE BAPILOGOND.
    DATA l_name_in TYPE BAPIBNAME.
    DATA l_password TYPE BAPIPWD.
    DATA l_ref_user TYPE BAPIREFUS.
    DATA l_self_register TYPE BAPIFLAG-BAPIFLAG.
    DATA l_snc TYPE BAPISNCU.
    DATA l_tech_user TYPE BAPITECHUSER.
    DATA l_uclass TYPE BAPIUCLASS.
    DATA l_username TYPE BAPIBNAME-BAPIBNAME.
    DATA l_generated_password TYPE BAPIPWD.
    DATA l_addcomrem TYPE zif_zbc_types=>tt_bapicomrem.
    DATA l_addfax TYPE zif_zbc_types=>tt_bapiadfax.
    DATA l_addpag TYPE zif_zbc_types=>tt_bapiadpag.
    DATA l_addprt TYPE zif_zbc_types=>tt_bapiadprt.
    DATA l_addrfc TYPE zif_zbc_types=>tt_bapiadrfc.
    DATA l_addrml TYPE zif_zbc_types=>tt_bapiadrml.
    DATA l_addsmtp TYPE zif_zbc_types=>tt_bapiadsmtp.
    DATA l_addssf TYPE zif_zbc_types=>tt_bapiadssf.
    DATA l_addtel TYPE zif_zbc_types=>tt_bapiadtel.
    DATA l_addtlx TYPE zif_zbc_types=>tt_bapiadtlx.
    DATA l_addttx TYPE zif_zbc_types=>tt_bapiadttx.
    DATA l_adduri TYPE zif_zbc_types=>tt_bapiaduri.
    DATA l_addx400 TYPE zif_zbc_types=>tt_bapiadx400.
    DATA l_extidhead TYPE zif_zbc_types=>tt_bapiusextidhead.
    DATA l_extidpart TYPE zif_zbc_types=>tt_bapiusextidpart.
    DATA l_groups TYPE zif_zbc_types=>tt_bapigroups.
    DATA l_parameter TYPE zif_zbc_types=>tt_bapiparam.
    DATA l_parameter1 TYPE zif_zbc_types=>tt_bapiparam1.
    DATA l_return TYPE zif_zbc_types=>tt_bapiret2.
    l_address = address.
    l_alias = alias.
    l_company = company.
    l_defaults = defaults.
    l_description = description.
    l_ex_address = ex_address.
    l_force_system_assignment = force_system_assignment.
    l_generate_pwd = generate_pwd.
    l_lock_locally = lock_locally.
    l_logondata = logondata.
    l_name_in = name_in.
    l_password = password.
    l_ref_user = ref_user.
    l_self_register = self_register.
    l_snc = snc.
    l_tech_user = tech_user.
    l_uclass = uclass.
    l_username = username.
    l_addcomrem = addcomrem.
    l_addfax = addfax.
    l_addpag = addpag.
    l_addprt = addprt.
    l_addrfc = addrfc.
    l_addrml = addrml.
    l_addsmtp = addsmtp.
    l_addssf = addssf.
    l_addtel = addtel.
    l_addtlx = addtlx.
    l_addttx = addttx.
    l_adduri = adduri.
    l_addx400 = addx400.
    l_extidhead = extidhead.
    l_extidpart = extidpart.
    l_groups = groups.
    l_parameter = parameter.
    l_parameter1 = parameter1.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_user_create1( CHANGING
        address = l_address
        alias = l_alias
        company = l_company
        defaults = l_defaults
        description = l_description
        ex_address = l_ex_address
        force_system_assignment = l_force_system_assignment
        generate_pwd = l_generate_pwd
        lock_locally = l_lock_locally
        logondata = l_logondata
        name_in = l_name_in
        password = l_password
        ref_user = l_ref_user
        self_register = l_self_register
        snc = l_snc
        tech_user = l_tech_user
        uclass = l_uclass
        username = l_username
        generated_password = l_generated_password
        addcomrem = l_addcomrem
        addfax = l_addfax
        addpag = l_addpag
        addprt = l_addprt
        addrfc = l_addrfc
        addrml = l_addrml
        addsmtp = l_addsmtp
        addssf = l_addssf
        addtel = l_addtel
        addtlx = l_addtlx
        addttx = l_addttx
        adduri = l_adduri
        addx400 = l_addx400
        extidhead = l_extidhead
        extidpart = l_extidpart
        groups = l_groups
        parameter = l_parameter
        parameter1 = l_parameter1
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_USER_CREATE1'
      EXPORTING
        ADDRESS                 = l_address
        ALIAS                   = l_alias
        COMPANY                 = l_company
        DEFAULTS                = l_defaults
        DESCRIPTION             = l_description
        EX_ADDRESS              = l_ex_address
        FORCE_SYSTEM_ASSIGNMENT = l_force_system_assignment
        GENERATE_PWD            = l_generate_pwd
        LOCK_LOCALLY            = l_lock_locally
        LOGONDATA               = l_logondata
        NAME_IN                 = l_name_in
        PASSWORD                = l_password
        REF_USER                = l_ref_user
        SELF_REGISTER           = l_self_register
        SNC                     = l_snc
        TECH_USER               = l_tech_user
        UCLASS                  = l_uclass
        USERNAME                = l_username
      IMPORTING
        GENERATED_PASSWORD = l_generated_password
      TABLES
        ADDCOMREM  = l_addcomrem
        ADDFAX     = l_addfax
        ADDPAG     = l_addpag
        ADDPRT     = l_addprt
        ADDRFC     = l_addrfc
        ADDRML     = l_addrml
        ADDSMTP    = l_addsmtp
        ADDSSF     = l_addssf
        ADDTEL     = l_addtel
        ADDTLX     = l_addtlx
        ADDTTX     = l_addttx
        ADDURI     = l_adduri
        ADDX400    = l_addx400
        EXTIDHEAD  = l_extidhead
        EXTIDPART  = l_extidpart
        GROUPS     = l_groups
        PARAMETER  = l_parameter
        PARAMETER1 = l_parameter1
        RETURN     = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_user_create1( CHANGING
        address = l_address
        alias = l_alias
        company = l_company
        defaults = l_defaults
        description = l_description
        ex_address = l_ex_address
        force_system_assignment = l_force_system_assignment
        generate_pwd = l_generate_pwd
        lock_locally = l_lock_locally
        logondata = l_logondata
        name_in = l_name_in
        password = l_password
        ref_user = l_ref_user
        self_register = l_self_register
        snc = l_snc
        tech_user = l_tech_user
        uclass = l_uclass
        username = l_username
        generated_password = l_generated_password
        addcomrem = l_addcomrem
        addfax = l_addfax
        addpag = l_addpag
        addprt = l_addprt
        addrfc = l_addrfc
        addrml = l_addrml
        addsmtp = l_addsmtp
        addssf = l_addssf
        addtel = l_addtel
        addtlx = l_addtlx
        addttx = l_addttx
        adduri = l_adduri
        addx400 = l_addx400
        extidhead = l_extidhead
        extidpart = l_extidpart
        groups = l_groups
        parameter = l_parameter
        parameter1 = l_parameter1
        return = l_return ).
    ENDIF.

    generated_password = l_generated_password.
    addcomrem = l_addcomrem.
    addfax = l_addfax.
    addpag = l_addpag.
    addprt = l_addprt.
    addrfc = l_addrfc.
    addrml = l_addrml.
    addsmtp = l_addsmtp.
    addssf = l_addssf.
    addtel = l_addtel.
    addtlx = l_addtlx.
    addttx = l_addttx.
    adduri = l_adduri.
    addx400 = l_addx400.
    extidhead = l_extidhead.
    extidpart = l_extidpart.
    groups = l_groups.
    parameter = l_parameter.
    parameter1 = l_parameter1.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zbc_users~user_change.
    DATA l_addcomx TYPE BAPIADCOMX.
    DATA l_address TYPE BAPIADDR3.
    DATA l_addressx TYPE BAPIADDR3X.
    DATA l_alias TYPE BAPIALIAS.
    DATA l_aliasx TYPE BAPIALIASX.
    DATA l_back_distribution TYPE BAPIFLAG.
    DATA l_company TYPE BAPIUSCOMP.
    DATA l_companyx TYPE BAPIUSCOMX.
    DATA l_defaults TYPE BAPIDEFAUL.
    DATA l_defaultsx TYPE BAPIDEFAX.
    DATA l_description TYPE BAPIUSDESC.
    DATA l_descriptionx TYPE BAPIUSDESCX.
    DATA l_extidsx TYPE BAPIUSEXTIDX.
    DATA l_generate_pwd TYPE BAPIFLAG-BAPIFLAG.
    DATA l_groupsx TYPE BAPIGROUPX.
    DATA l_logondata TYPE BAPILOGOND.
    DATA l_logondatax TYPE BAPILOGONX.
    DATA l_parameterx TYPE BAPIPARAMX.
    DATA l_password TYPE BAPIPWD.
    DATA l_passwordx TYPE BAPIPWDX.
    DATA l_productive_pwd TYPE BAPIFLAG-BAPIFLAG.
    DATA l_ref_user TYPE BAPIREFUS.
    DATA l_ref_userx TYPE BAPIREFUSX.
    DATA l_snc TYPE BAPISNCU.
    DATA l_sncx TYPE BAPISNCUX.
    DATA l_uclass TYPE BAPIUCLASS.
    DATA l_uclassx TYPE BAPIUCLASSX.
    DATA l_username TYPE BAPIBNAME-BAPIBNAME.
    DATA l_generated_password TYPE BAPIPWD.
    DATA l_addcomrem TYPE zif_zbc_types=>tt_bapicomrem.
    DATA l_addfax TYPE zif_zbc_types=>tt_bapiadfax.
    DATA l_addpag TYPE zif_zbc_types=>tt_bapiadpag.
    DATA l_addprt TYPE zif_zbc_types=>tt_bapiadprt.
    DATA l_addrfc TYPE zif_zbc_types=>tt_bapiadrfc.
    DATA l_addrml TYPE zif_zbc_types=>tt_bapiadrml.
    DATA l_addsmtp TYPE zif_zbc_types=>tt_bapiadsmtp.
    DATA l_addssf TYPE zif_zbc_types=>tt_bapiadssf.
    DATA l_addtel TYPE zif_zbc_types=>tt_bapiadtel.
    DATA l_addtlx TYPE zif_zbc_types=>tt_bapiadtlx.
    DATA l_addttx TYPE zif_zbc_types=>tt_bapiadttx.
    DATA l_adduri TYPE zif_zbc_types=>tt_bapiaduri.
    DATA l_addx400 TYPE zif_zbc_types=>tt_bapiadx400.
    DATA l_extidhead TYPE zif_zbc_types=>tt_bapiusextidhead.
    DATA l_extidpart TYPE zif_zbc_types=>tt_bapiusextidpart.
    DATA l_groups TYPE zif_zbc_types=>tt_bapigroups.
    DATA l_parameter TYPE zif_zbc_types=>tt_bapiparam.
    DATA l_parameter1 TYPE zif_zbc_types=>tt_bapiparam1.
    DATA l_return TYPE zif_zbc_types=>tt_bapiret2.
    DATA l_uclasssys TYPE zif_zbc_types=>tt_bapiuclasssys.
    l_addcomx = addcomx.
    l_address = address.
    l_addressx = addressx.
    l_alias = alias.
    l_aliasx = aliasx.
    l_back_distribution = back_distribution.
    l_company = company.
    l_companyx = companyx.
    l_defaults = defaults.
    l_defaultsx = defaultsx.
    l_description = description.
    l_descriptionx = descriptionx.
    l_extidsx = extidsx.
    l_generate_pwd = generate_pwd.
    l_groupsx = groupsx.
    l_logondata = logondata.
    l_logondatax = logondatax.
    l_parameterx = parameterx.
    l_password = password.
    l_passwordx = passwordx.
    l_productive_pwd = productive_pwd.
    l_ref_user = ref_user.
    l_ref_userx = ref_userx.
    l_snc = snc.
    l_sncx = sncx.
    l_uclass = uclass.
    l_uclassx = uclassx.
    l_username = username.
    l_addcomrem = addcomrem.
    l_addfax = addfax.
    l_addpag = addpag.
    l_addprt = addprt.
    l_addrfc = addrfc.
    l_addrml = addrml.
    l_addsmtp = addsmtp.
    l_addssf = addssf.
    l_addtel = addtel.
    l_addtlx = addtlx.
    l_addttx = addttx.
    l_adduri = adduri.
    l_addx400 = addx400.
    l_extidhead = extidhead.
    l_extidpart = extidpart.
    l_groups = groups.
    l_parameter = parameter.
    l_parameter1 = parameter1.
    l_return = return.
    l_uclasssys = uclasssys.

    IF mo_exit IS BOUND.
      mo_exit->before_user_change( CHANGING
        addcomx = l_addcomx
        address = l_address
        addressx = l_addressx
        alias = l_alias
        aliasx = l_aliasx
        back_distribution = l_back_distribution
        company = l_company
        companyx = l_companyx
        defaults = l_defaults
        defaultsx = l_defaultsx
        description = l_description
        descriptionx = l_descriptionx
        extidsx = l_extidsx
        generate_pwd = l_generate_pwd
        groupsx = l_groupsx
        logondata = l_logondata
        logondatax = l_logondatax
        parameterx = l_parameterx
        password = l_password
        passwordx = l_passwordx
        productive_pwd = l_productive_pwd
        ref_user = l_ref_user
        ref_userx = l_ref_userx
        snc = l_snc
        sncx = l_sncx
        uclass = l_uclass
        uclassx = l_uclassx
        username = l_username
        generated_password = l_generated_password
        addcomrem = l_addcomrem
        addfax = l_addfax
        addpag = l_addpag
        addprt = l_addprt
        addrfc = l_addrfc
        addrml = l_addrml
        addsmtp = l_addsmtp
        addssf = l_addssf
        addtel = l_addtel
        addtlx = l_addtlx
        addttx = l_addttx
        adduri = l_adduri
        addx400 = l_addx400
        extidhead = l_extidhead
        extidpart = l_extidpart
        groups = l_groups
        parameter = l_parameter
        parameter1 = l_parameter1
        return = l_return
        uclasssys = l_uclasssys ).
    ENDIF.

    CALL FUNCTION 'BAPI_USER_CHANGE'
      EXPORTING
        ADDCOMX           = l_addcomx
        ADDRESS           = l_address
        ADDRESSX          = l_addressx
        ALIAS             = l_alias
        ALIASX            = l_aliasx
        BACK_DISTRIBUTION = l_back_distribution
        COMPANY           = l_company
        COMPANYX          = l_companyx
        DEFAULTS          = l_defaults
        DEFAULTSX         = l_defaultsx
        DESCRIPTION       = l_description
        DESCRIPTIONX      = l_descriptionx
        EXTIDSX           = l_extidsx
        GENERATE_PWD      = l_generate_pwd
        GROUPSX           = l_groupsx
        LOGONDATA         = l_logondata
        LOGONDATAX        = l_logondatax
        PARAMETERX        = l_parameterx
        PASSWORD          = l_password
        PASSWORDX         = l_passwordx
        PRODUCTIVE_PWD    = l_productive_pwd
        REF_USER          = l_ref_user
        REF_USERX         = l_ref_userx
        SNC               = l_snc
        SNCX              = l_sncx
        UCLASS            = l_uclass
        UCLASSX           = l_uclassx
        USERNAME          = l_username
      IMPORTING
        GENERATED_PASSWORD = l_generated_password
      TABLES
        ADDCOMREM  = l_addcomrem
        ADDFAX     = l_addfax
        ADDPAG     = l_addpag
        ADDPRT     = l_addprt
        ADDRFC     = l_addrfc
        ADDRML     = l_addrml
        ADDSMTP    = l_addsmtp
        ADDSSF     = l_addssf
        ADDTEL     = l_addtel
        ADDTLX     = l_addtlx
        ADDTTX     = l_addttx
        ADDURI     = l_adduri
        ADDX400    = l_addx400
        EXTIDHEAD  = l_extidhead
        EXTIDPART  = l_extidpart
        GROUPS     = l_groups
        PARAMETER  = l_parameter
        PARAMETER1 = l_parameter1
        RETURN     = l_return
        UCLASSSYS  = l_uclasssys.

    IF mo_exit IS BOUND.
      mo_exit->after_user_change( CHANGING
        addcomx = l_addcomx
        address = l_address
        addressx = l_addressx
        alias = l_alias
        aliasx = l_aliasx
        back_distribution = l_back_distribution
        company = l_company
        companyx = l_companyx
        defaults = l_defaults
        defaultsx = l_defaultsx
        description = l_description
        descriptionx = l_descriptionx
        extidsx = l_extidsx
        generate_pwd = l_generate_pwd
        groupsx = l_groupsx
        logondata = l_logondata
        logondatax = l_logondatax
        parameterx = l_parameterx
        password = l_password
        passwordx = l_passwordx
        productive_pwd = l_productive_pwd
        ref_user = l_ref_user
        ref_userx = l_ref_userx
        snc = l_snc
        sncx = l_sncx
        uclass = l_uclass
        uclassx = l_uclassx
        username = l_username
        generated_password = l_generated_password
        addcomrem = l_addcomrem
        addfax = l_addfax
        addpag = l_addpag
        addprt = l_addprt
        addrfc = l_addrfc
        addrml = l_addrml
        addsmtp = l_addsmtp
        addssf = l_addssf
        addtel = l_addtel
        addtlx = l_addtlx
        addttx = l_addttx
        adduri = l_adduri
        addx400 = l_addx400
        extidhead = l_extidhead
        extidpart = l_extidpart
        groups = l_groups
        parameter = l_parameter
        parameter1 = l_parameter1
        return = l_return
        uclasssys = l_uclasssys ).
    ENDIF.

    generated_password = l_generated_password.
    addcomrem = l_addcomrem.
    addfax = l_addfax.
    addpag = l_addpag.
    addprt = l_addprt.
    addrfc = l_addrfc.
    addrml = l_addrml.
    addsmtp = l_addsmtp.
    addssf = l_addssf.
    addtel = l_addtel.
    addtlx = l_addtlx.
    addttx = l_addttx.
    adduri = l_adduri.
    addx400 = l_addx400.
    extidhead = l_extidhead.
    extidpart = l_extidpart.
    groups = l_groups.
    parameter = l_parameter.
    parameter1 = l_parameter1.
    return = l_return.
    uclasssys = l_uclasssys.
  ENDMETHOD.

  METHOD zif_zbc_users~user_delete.
    DATA l_username TYPE BAPIBNAME-BAPIBNAME.
    DATA l_return TYPE zif_zbc_types=>tt_bapiret2.
    l_username = username.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_user_delete( CHANGING
        username = l_username
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_USER_DELETE'
      EXPORTING
        USERNAME = l_username
      TABLES
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_user_delete( CHANGING
        username = l_username
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

  METHOD zif_zbc_users~user_lock.
    DATA l_username TYPE BAPIBNAME-BAPIBNAME.
    DATA l_return TYPE zif_zbc_types=>tt_bapiret2.
    l_username = username.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_user_lock( CHANGING
        username = l_username
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_USER_LOCK'
      EXPORTING
        USERNAME = l_username
      TABLES
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_user_lock( CHANGING
        username = l_username
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

  METHOD zif_zbc_users~user_unlock.
    DATA l_username TYPE BAPIBNAME-BAPIBNAME.
    DATA l_return TYPE zif_zbc_types=>tt_bapiret2.
    l_username = username.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_user_unlock( CHANGING
        username = l_username
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_USER_UNLOCK'
      EXPORTING
        USERNAME = l_username
      TABLES
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_user_unlock( CHANGING
        username = l_username
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

  METHOD zif_zbc_users~user_profiles_assign.
    DATA l_username TYPE BAPIBNAME-BAPIBNAME.
    DATA l_profiles TYPE zif_zbc_types=>tt_bapiprof.
    DATA l_return TYPE zif_zbc_types=>tt_bapiret2.
    l_username = username.
    l_profiles = profiles.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_user_profiles_assign( CHANGING
        username = l_username
        profiles = l_profiles
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_USER_PROFILES_ASSIGN'
      EXPORTING
        USERNAME = l_username
      TABLES
        PROFILES = l_profiles
        RETURN   = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_user_profiles_assign( CHANGING
        username = l_username
        profiles = l_profiles
        return = l_return ).
    ENDIF.

    profiles = l_profiles.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zbc_users~user_locactgroups_assign.
    DATA l_distribute_change_only TYPE CHAR01.
    DATA l_incl_hr_assign TYPE CHAR01.
    DATA l_no_db_update TYPE BAPI_NCOMT.
    DATA l_username TYPE BAPIBNAME-BAPIBNAME.
    DATA l_activitygroups TYPE zif_zbc_types=>tt_bapilocagr.
    DATA l_return TYPE zif_zbc_types=>tt_bapiret2.
    l_distribute_change_only = distribute_change_only.
    l_incl_hr_assign = incl_hr_assign.
    l_no_db_update = no_db_update.
    l_username = username.
    l_activitygroups = activitygroups.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_user_locactgroups_assign( CHANGING
        distribute_change_only = l_distribute_change_only
        incl_hr_assign = l_incl_hr_assign
        no_db_update = l_no_db_update
        username = l_username
        activitygroups = l_activitygroups
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_USER_LOCACTGROUPS_ASSIGN'
      EXPORTING
        DISTRIBUTE_CHANGE_ONLY = l_distribute_change_only
        INCL_HR_ASSIGN         = l_incl_hr_assign
        NO_DB_UPDATE           = l_no_db_update
        USERNAME               = l_username
      TABLES
        ACTIVITYGROUPS = l_activitygroups
        RETURN         = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_user_locactgroups_assign( CHANGING
        distribute_change_only = l_distribute_change_only
        incl_hr_assign = l_incl_hr_assign
        no_db_update = l_no_db_update
        username = l_username
        activitygroups = l_activitygroups
        return = l_return ).
    ENDIF.

    activitygroups = l_activitygroups.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zbc_users~user_locactgroups_delete.
    DATA l_distribute TYPE CHAR01.
    DATA l_username TYPE BAPIBNAME-BAPIBNAME.
    DATA l_return TYPE zif_zbc_types=>tt_bapiret2.
    l_distribute = distribute.
    l_username = username.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_user_locactgroups_delete( CHANGING
        distribute = l_distribute
        username = l_username
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_USER_LOCACTGROUPS_DELETE'
      EXPORTING
        DISTRIBUTE = l_distribute
        USERNAME   = l_username
      TABLES
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_user_locactgroups_delete( CHANGING
        distribute = l_distribute
        username = l_username
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

ENDCLASS.
