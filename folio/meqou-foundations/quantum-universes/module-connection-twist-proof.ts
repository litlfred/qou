import { proof } from "../../schema/builders";

export default proof({
  of: "prop:module-connection-twist",
  label: "prf:module-connection-twist",
  lean: {
    ref: "qou:MathlibExt.ModuleConnection.module_connection_twist",
    validation: "leanok",
  },
  uses: [
    "prop:module-connection-twist",
    "def:categorical-module-connection",
    "def:categorical-connection",
  ],
});
