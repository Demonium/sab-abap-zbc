*"* ZBC — OData V2 Model Provider (extension). Generated (phase 2).
*"* EntityTypes <- read FMs, FunctionImports <- write FMs.
CLASS zcl_zgw_bc_mpc_ext DEFINITION
  PUBLIC INHERITING FROM /iwbep/cl_mgw_push_abs_model CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS define REDEFINITION.
ENDCLASS.

CLASS zcl_zgw_bc_mpc_ext IMPLEMENTATION.
  METHOD define.
    DATA lo_entity TYPE REF TO /iwbep/if_mgw_odata_entity_typ.
    DATA lo_prop   TYPE REF TO /iwbep/if_mgw_odata_property.
    DATA lo_action TYPE REF TO /iwbep/if_mgw_odata_action.

    " --- EntityType User ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'User' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PersNo' iv_abap_fieldname = 'PERS_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AddrNo' iv_abap_fieldname = 'ADDR_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TitleP' iv_abap_fieldname = 'TITLE_P' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Firstname' iv_abap_fieldname = 'FIRSTNAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Lastname' iv_abap_fieldname = 'LASTNAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BirthName' iv_abap_fieldname = 'BIRTH_NAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Middlename' iv_abap_fieldname = 'MIDDLENAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Secondname' iv_abap_fieldname = 'SECONDNAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Fullname' iv_abap_fieldname = 'FULLNAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'FullnameX' iv_abap_fieldname = 'FULLNAME_X' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TitleAca1' iv_abap_fieldname = 'TITLE_ACA1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TitleAca2' iv_abap_fieldname = 'TITLE_ACA2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Prefix1' iv_abap_fieldname = 'PREFIX1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Prefix2' iv_abap_fieldname = 'PREFIX2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TitleSppl' iv_abap_fieldname = 'TITLE_SPPL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Nickname' iv_abap_fieldname = 'NICKNAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Initials' iv_abap_fieldname = 'INITIALS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Nameformat' iv_abap_fieldname = 'NAMEFORMAT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Namcountry' iv_abap_fieldname = 'NAMCOUNTRY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LanguP' iv_abap_fieldname = 'LANGU_P' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LangupIso' iv_abap_fieldname = 'LANGUP_ISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sort1P' iv_abap_fieldname = 'SORT1_P' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sort2P' iv_abap_fieldname = 'SORT2_P' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Department' iv_abap_fieldname = 'DEPARTMENT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Function' iv_abap_fieldname = 'FUNCTION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BuildingP' iv_abap_fieldname = 'BUILDING_P' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'FloorP' iv_abap_fieldname = 'FLOOR_P' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RoomNoP' iv_abap_fieldname = 'ROOM_NO_P' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'InitsSig' iv_abap_fieldname = 'INITS_SIG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'InhouseMl' iv_abap_fieldname = 'INHOUSE_ML' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CommType' iv_abap_fieldname = 'COMM_TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Title' iv_abap_fieldname = 'TITLE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Name' iv_abap_fieldname = 'NAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Name2' iv_abap_fieldname = 'NAME_2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Name3' iv_abap_fieldname = 'NAME_3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Name4' iv_abap_fieldname = 'NAME_4' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'COName' iv_abap_fieldname = 'C_O_NAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'City' iv_abap_fieldname = 'CITY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'District' iv_abap_fieldname = 'DISTRICT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CityNo' iv_abap_fieldname = 'CITY_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DistrctNo' iv_abap_fieldname = 'DISTRCT_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Chckstatus' iv_abap_fieldname = 'CHCKSTATUS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PostlCod1' iv_abap_fieldname = 'POSTL_COD1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PostlCod2' iv_abap_fieldname = 'POSTL_COD2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PostlCod3' iv_abap_fieldname = 'POSTL_COD3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PoBox' iv_abap_fieldname = 'PO_BOX' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PoBoxCit' iv_abap_fieldname = 'PO_BOX_CIT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PboxcitNo' iv_abap_fieldname = 'PBOXCIT_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DelivDis' iv_abap_fieldname = 'DELIV_DIS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Transpzone' iv_abap_fieldname = 'TRANSPZONE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Street' iv_abap_fieldname = 'STREET' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'StreetNo' iv_abap_fieldname = 'STREET_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'StrAbbr' iv_abap_fieldname = 'STR_ABBR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'HouseNo' iv_abap_fieldname = 'HOUSE_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'HouseNo2' iv_abap_fieldname = 'HOUSE_NO2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'StrSuppl1' iv_abap_fieldname = 'STR_SUPPL1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'StrSuppl2' iv_abap_fieldname = 'STR_SUPPL2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'StrSuppl3' iv_abap_fieldname = 'STR_SUPPL3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Location' iv_abap_fieldname = 'LOCATION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Building' iv_abap_fieldname = 'BUILDING' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Floor' iv_abap_fieldname = 'FLOOR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RoomNo' iv_abap_fieldname = 'ROOM_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Country' iv_abap_fieldname = 'COUNTRY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Countryiso' iv_abap_fieldname = 'COUNTRYISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Langu' iv_abap_fieldname = 'LANGU' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LanguIso' iv_abap_fieldname = 'LANGU_ISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Region' iv_abap_fieldname = 'REGION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sort1' iv_abap_fieldname = 'SORT1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sort2' iv_abap_fieldname = 'SORT2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TimeZone' iv_abap_fieldname = 'TIME_ZONE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Taxjurcode' iv_abap_fieldname = 'TAXJURCODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AdrNotes' iv_abap_fieldname = 'ADR_NOTES' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tel1Numbr' iv_abap_fieldname = 'TEL1_NUMBR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tel1Ext' iv_abap_fieldname = 'TEL1_EXT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'FaxNumber' iv_abap_fieldname = 'FAX_NUMBER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'FaxExtens' iv_abap_fieldname = 'FAX_EXTENS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'EMail' iv_abap_fieldname = 'E_MAIL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BuildLong' iv_abap_fieldname = 'BUILD_LONG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Regiogroup' iv_abap_fieldname = 'REGIOGROUP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'HomeCity' iv_abap_fieldname = 'HOME_CITY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Homecityno' iv_abap_fieldname = 'HOMECITYNO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Pcode1Ext' iv_abap_fieldname = 'PCODE1_EXT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Pcode2Ext' iv_abap_fieldname = 'PCODE2_EXT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Pcode3Ext' iv_abap_fieldname = 'PCODE3_EXT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PoWONo' iv_abap_fieldname = 'PO_W_O_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PoBoxReg' iv_abap_fieldname = 'PO_BOX_REG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PoboxCtry' iv_abap_fieldname = 'POBOX_CTRY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PoCtryiso' iv_abap_fieldname = 'PO_CTRYISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DontUseS' iv_abap_fieldname = 'DONT_USE_S' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DontUseP' iv_abap_fieldname = 'DONT_USE_P' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'HouseNo3' iv_abap_fieldname = 'HOUSE_NO3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LanguCrP' iv_abap_fieldname = 'LANGU_CR_P' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Langucpiso' iv_abap_fieldname = 'LANGUCPISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PoBoxLobby' iv_abap_fieldname = 'PO_BOX_LOBBY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DeliServType' iv_abap_fieldname = 'DELI_SERV_TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DeliServNumber' iv_abap_fieldname = 'DELI_SERV_NUMBER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CountyCode' iv_abap_fieldname = 'COUNTY_CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'County' iv_abap_fieldname = 'COUNTY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TownshipCode' iv_abap_fieldname = 'TOWNSHIP_CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Township' iv_abap_fieldname = 'TOWNSHIP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Xpcpt' iv_abap_fieldname = 'XPCPT' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'UserSet' iv_entity_type_name = 'User' ).

    " --- EntityType TransportRequest ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'TransportRequest' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'E071' iv_abap_fieldname = 'E071' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Trkorr' iv_abap_fieldname = 'TRKORR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'As4pos' iv_abap_fieldname = 'AS4POS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Pgmid' iv_abap_fieldname = 'PGMID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Object' iv_abap_fieldname = 'OBJECT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ObjName' iv_abap_fieldname = 'OBJ_NAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Objfunc' iv_abap_fieldname = 'OBJFUNC' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Lockflag' iv_abap_fieldname = 'LOCKFLAG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Gennum' iv_abap_fieldname = 'GENNUM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Lang' iv_abap_fieldname = 'LANG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Activity' iv_abap_fieldname = 'ACTIVITY' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'TransportRequestSet' iv_entity_type_name = 'TransportRequest' ).

    " --- EntityType ApplicationLog ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'ApplicationLog' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Back' iv_abap_fieldname = 'BACK' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Exit' iv_abap_fieldname = 'EXIT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Cancel' iv_abap_fieldname = 'CANCEL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Continue' iv_abap_fieldname = 'CONTINUE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'External' iv_abap_fieldname = 'EXTERNAL' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'ApplicationLogSet' iv_entity_type_name = 'ApplicationLog' ).

    " --- FunctionImport UserCreate (BAPI_USER_CREATE1) ---
    lo_action = model->create_action( iv_action_name = 'UserCreate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Address' iv_abap_fieldname = 'ADDRESS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Alias' iv_abap_fieldname = 'ALIAS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Company' iv_abap_fieldname = 'COMPANY' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Defaults' iv_abap_fieldname = 'DEFAULTS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Description' iv_abap_fieldname = 'DESCRIPTION' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ExAddress' iv_abap_fieldname = 'EX_ADDRESS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ForceSystemAssignment' iv_abap_fieldname = 'FORCE_SYSTEM_ASSIGNMENT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'GeneratePwd' iv_abap_fieldname = 'GENERATE_PWD' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'LockLocally' iv_abap_fieldname = 'LOCK_LOCALLY' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Logondata' iv_abap_fieldname = 'LOGONDATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'NameIn' iv_abap_fieldname = 'NAME_IN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Password' iv_abap_fieldname = 'PASSWORD' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'RefUser' iv_abap_fieldname = 'REF_USER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'SelfRegister' iv_abap_fieldname = 'SELF_REGISTER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Snc' iv_abap_fieldname = 'SNC' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'TechUser' iv_abap_fieldname = 'TECH_USER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Uclass' iv_abap_fieldname = 'UCLASS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Username' iv_abap_fieldname = 'USERNAME' )->set_type_edm_string( ).

    " --- FunctionImport UserChange (BAPI_USER_CHANGE) ---
    lo_action = model->create_action( iv_action_name = 'UserChange' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Addcomx' iv_abap_fieldname = 'ADDCOMX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Address' iv_abap_fieldname = 'ADDRESS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Addressx' iv_abap_fieldname = 'ADDRESSX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Alias' iv_abap_fieldname = 'ALIAS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Aliasx' iv_abap_fieldname = 'ALIASX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'BackDistribution' iv_abap_fieldname = 'BACK_DISTRIBUTION' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Company' iv_abap_fieldname = 'COMPANY' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Companyx' iv_abap_fieldname = 'COMPANYX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Defaults' iv_abap_fieldname = 'DEFAULTS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Defaultsx' iv_abap_fieldname = 'DEFAULTSX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Description' iv_abap_fieldname = 'DESCRIPTION' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Descriptionx' iv_abap_fieldname = 'DESCRIPTIONX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Extidsx' iv_abap_fieldname = 'EXTIDSX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'GeneratePwd' iv_abap_fieldname = 'GENERATE_PWD' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Groupsx' iv_abap_fieldname = 'GROUPSX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Logondata' iv_abap_fieldname = 'LOGONDATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Logondatax' iv_abap_fieldname = 'LOGONDATAX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Parameterx' iv_abap_fieldname = 'PARAMETERX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Password' iv_abap_fieldname = 'PASSWORD' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Passwordx' iv_abap_fieldname = 'PASSWORDX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ProductivePwd' iv_abap_fieldname = 'PRODUCTIVE_PWD' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'RefUser' iv_abap_fieldname = 'REF_USER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'RefUserx' iv_abap_fieldname = 'REF_USERX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Snc' iv_abap_fieldname = 'SNC' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Sncx' iv_abap_fieldname = 'SNCX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Uclass' iv_abap_fieldname = 'UCLASS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Uclassx' iv_abap_fieldname = 'UCLASSX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Username' iv_abap_fieldname = 'USERNAME' )->set_type_edm_string( ).

    " --- FunctionImport UserDelete (BAPI_USER_DELETE) ---
    lo_action = model->create_action( iv_action_name = 'UserDelete' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Username' iv_abap_fieldname = 'USERNAME' )->set_type_edm_string( ).

    " --- FunctionImport UserLock (BAPI_USER_LOCK) ---
    lo_action = model->create_action( iv_action_name = 'UserLock' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Username' iv_abap_fieldname = 'USERNAME' )->set_type_edm_string( ).

    " --- FunctionImport UserUnlock (BAPI_USER_UNLOCK) ---
    lo_action = model->create_action( iv_action_name = 'UserUnlock' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Username' iv_abap_fieldname = 'USERNAME' )->set_type_edm_string( ).

    " --- FunctionImport UserProfilesAssign (BAPI_USER_PROFILES_ASSIGN) ---
    lo_action = model->create_action( iv_action_name = 'UserProfilesAssign' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Username' iv_abap_fieldname = 'USERNAME' )->set_type_edm_string( ).

    " --- FunctionImport UserRolesAssign (BAPI_USER_LOCACTGROUPS_ASSIGN) ---
    lo_action = model->create_action( iv_action_name = 'UserRolesAssign' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'DistributeChangeOnly' iv_abap_fieldname = 'DISTRIBUTE_CHANGE_ONLY' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'InclHrAssign' iv_abap_fieldname = 'INCL_HR_ASSIGN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'NoDbUpdate' iv_abap_fieldname = 'NO_DB_UPDATE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Username' iv_abap_fieldname = 'USERNAME' )->set_type_edm_string( ).

    " --- FunctionImport UserRolesDelete (BAPI_USER_LOCACTGROUPS_DELETE) ---
    lo_action = model->create_action( iv_action_name = 'UserRolesDelete' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Distribute' iv_abap_fieldname = 'DISTRIBUTE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Username' iv_abap_fieldname = 'USERNAME' )->set_type_edm_string( ).

    " --- FunctionImport TransportInsertObject (TR_INSERT_NEW_COMM) ---
    lo_action = model->create_action( iv_action_name = 'TransportInsertObject' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'IvDevclass' iv_abap_fieldname = 'IV_DEVCLASS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'IvSimulation' iv_abap_fieldname = 'IV_SIMULATION' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'IvTardevcl' iv_abap_fieldname = 'IV_TARDEVCL' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'IvTarlayer' iv_abap_fieldname = 'IV_TARLAYER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'IvTarsystem' iv_abap_fieldname = 'IV_TARSYSTEM' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'WiCategory' iv_abap_fieldname = 'WI_CATEGORY' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'WiClient' iv_abap_fieldname = 'WI_CLIENT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'WiKurztext' iv_abap_fieldname = 'WI_KURZTEXT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'WiProtect' iv_abap_fieldname = 'WI_PROTECT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'WiStrkorr' iv_abap_fieldname = 'WI_STRKORR' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'WiTargetClient' iv_abap_fieldname = 'WI_TARGET_CLIENT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'WiTrfunction' iv_abap_fieldname = 'WI_TRFUNCTION' )->set_type_edm_string( ).

    " --- FunctionImport TransportRelease (TR_RELEASE_REQUEST) ---
    lo_action = model->create_action( iv_action_name = 'TransportRelease' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'IvAsBackgroundJob' iv_abap_fieldname = 'IV_AS_BACKGROUND_JOB' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'IvDialog' iv_abap_fieldname = 'IV_DIALOG' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'IvDisplayExportLog' iv_abap_fieldname = 'IV_DISPLAY_EXPORT_LOG' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'IvSimulation' iv_abap_fieldname = 'IV_SIMULATION' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'IvSuccessMessage' iv_abap_fieldname = 'IV_SUCCESS_MESSAGE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'IvTrkorr' iv_abap_fieldname = 'IV_TRKORR' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'IvWithoutLocking' iv_abap_fieldname = 'IV_WITHOUT_LOCKING' )->set_type_edm_string( ).

    " --- FunctionImport LogCreate (BAL_LOG_CREATE) ---
    lo_action = model->create_action( iv_action_name = 'LogCreate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'ISLog' iv_abap_fieldname = 'I_S_LOG' )->set_type_edm_string( ).

    " --- FunctionImport LogMsgAdd (BAL_LOG_MSG_ADD) ---
    lo_action = model->create_action( iv_action_name = 'LogMsgAdd' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'ILogHandle' iv_abap_fieldname = 'I_LOG_HANDLE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ISMsg' iv_abap_fieldname = 'I_S_MSG' )->set_type_edm_string( ).

    " --- FunctionImport LogSave (BAL_DB_SAVE) ---
    lo_action = model->create_action( iv_action_name = 'LogSave' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'I2thConnection' iv_abap_fieldname = 'I_2TH_CONNECTION' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'I2thConnectCommit' iv_abap_fieldname = 'I_2TH_CONNECT_COMMIT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'IClient' iv_abap_fieldname = 'I_CLIENT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'IInUpdateTask' iv_abap_fieldname = 'I_IN_UPDATE_TASK' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ILink2job' iv_abap_fieldname = 'I_LINK2JOB' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ISaveAll' iv_abap_fieldname = 'I_SAVE_ALL' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ITLogHandle' iv_abap_fieldname = 'I_T_LOG_HANDLE' )->set_type_edm_string( ).

    " --- FunctionImport LogWrite (APPL_LOG_WRITE_LOG_PARAMETERS) ---
    lo_action = model->create_action( iv_action_name = 'LogWrite' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'LogHandle' iv_abap_fieldname = 'LOG_HANDLE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Object' iv_abap_fieldname = 'OBJECT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Subobject' iv_abap_fieldname = 'SUBOBJECT' )->set_type_edm_string( ).

  ENDMETHOD.
ENDCLASS.
