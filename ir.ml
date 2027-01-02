type ffi_type =
	| Bool
	| Int
	| String
	| Unit
	| Float
	| List of ffi_type
	| Tuple of ffi_type list


type binding = {
    module_name : string; 
    name : string;
    args : ffi_type list;
    ret : ffi_type;
}
