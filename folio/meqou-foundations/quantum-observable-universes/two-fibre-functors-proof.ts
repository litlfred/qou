import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-fibre-functors",
  of: "prop:two-fibre-functors",
  title: "Proof of Two fibre functors on a symmetric category",
  cites: ["kuratowski1922"],
  uses: ["prop:two-fibre-functors"],
  lean: { ref: "qou:MathlibExt.FibreIsom.two_fibre_functors" },
});
