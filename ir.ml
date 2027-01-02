type ffi_type =
    | Bool
    | Int
    | Unit
    | Char
    | String
    | Float
    | List of ffi_type
    | Option of ffi_type
    | Tuple of ffi_type list


type binding = {
    module_name : string; 
    name : string;
    args : ffi_type list;
    ret : ffi_type;
}
