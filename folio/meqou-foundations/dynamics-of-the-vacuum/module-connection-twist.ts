import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:module-connection-twist",
  title: "Twists live on modules, not on the algebra",
  lean: {
    ref: "qou:MathlibExt.ModuleConnection.module_connection_twist",
    validation: "leanok",
  },
  uses: [
    "def:categorical-connection",
    "def:categorical-module-connection",
    "def:categorical-dirac-operator",
  ],
  proofs: ["prf:module-connection-twist"],
  tags: ["connection", "module", "twist", "gauge", "dirac", "ring-level"],
  cites: ["connes1994"],
});
