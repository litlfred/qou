import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:koide-fibre-generation-weight",
  label: "rem:koide-fibre-generation-weight-layers",
  title: "Layer-assignment reading of the Koide fibre weight",
  uses: ["prop:koide-fibre-generation-weight"],
});
