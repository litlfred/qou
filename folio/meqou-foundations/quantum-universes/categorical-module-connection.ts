import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-module-connection",
  defines: ["categorical-module-connection"],
  title: "Categorical module connection and its twist",
  lean: {
    ref: "qou:MathlibExt.ModuleConnection.IsModuleConnection",
    validation: "leanok",
  },
  uses: ["def:categorical-connection", "def:higher-forms"],
  examples: ["ex:connection-su2"],
  tags: ["connection", "module", "twist", "gauge", "ring-level"],
  cites: ["connes1994"],
});
