import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fibre-source-unconstrained",
  title: "A source fixed only on the fibre direction solves every field equation",
  proofs: ["prf:fibre-source-unconstrained"],
  lean: { ref: "qou:QOU.GravitySpacetime.FreeFibreSource.exists_source" },
  uses: [],
  tags: ["gravity", "field-equation", "source"],
});
