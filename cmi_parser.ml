let rec decompose (ty : Types.type_expr) : Types.type_expr list * Types.type_expr =
    match Types.get_desc ty with
    | Types.Tarrow (_, arg, ret, _) ->
        let (args, result) = decompose ret in
        (arg :: args, result)
    | _ -> ([], ty)


let convert_type (ty : Types.type_expr) : Ir.ffi_type =
	match Types.get_desc ty with
	| Types.Tconstr (path, _, _) ->
		match Path.name path with
		| "bool" -> Ir.Bool
		| "int" -> Ir.Int
		| _ -> failwith "Unsupported Type"
	| _ -> failwith "Unsupported Type"


(* let convert_types (types : Types.type_expr list) : Ir.ffi_type list =
	List.concat_map convert_type types *)


let parse_file (file : string) : Ir.binding list =
    let cmi = Cmi_format.read_cmi file in
    List.filter_map (
        fun item ->
            match item with
            | Types.Sig_value (id, desc, _) ->
                let (args, ret) = decompose desc.val_type in
                Some {
                    Ir.module_name = cmi.cmi_name;
                    name = Ident.name id;
                    args = List.map convert_type args;
                    ret = convert_type ret;
                }
            | _ -> None
    ) cmi.cmi_sign


let parse_files (files : string list) : Ir.binding list =
    List.concat_map parse_file files


let () =
    let bindings = parse_files ["verified.cmi"] in
    List.iter (
        fun (binding : Ir.binding) ->
            Printf.printf "%s.%s\n"
                binding.module_name
                binding.name
    ) bindings