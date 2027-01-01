type ffi_type =
| Bool
| Int

type binding = {
  name : string;
  args : ffi_type list;
  ret : ffi_type;
}
