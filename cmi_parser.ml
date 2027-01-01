let rec decompose ty =
  match Types.get_desc ty with
  | Types.Tarrow (_, arg, ret, _) ->
      let (args, result) = decompose ret in
      (arg :: args, result)
  | _ -> ([], ty)


let parse_file (file : string) : Ir.binding =
    let cmi = Cmi_format.read_cmi file in
        List.iter(
            fun item ->
                match item with
                | Types.Sig_value (id, desc, _) -> 
                    Format.printf "%s : %a@."
                        (Ident.name id)
                        Printtyp.type_expr
                        desc.val_type 
                | _ -> ()
        ) cmi.cmi_sign


let parse_files (files : string list) : Ir.binding list =
    List.iter(
        fun file ->
            parse_file file
    ) files


let () =
    parse_files ["verified.cmi"]
