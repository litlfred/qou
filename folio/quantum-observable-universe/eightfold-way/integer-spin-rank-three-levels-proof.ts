import { proof } from "../../schema/builders";

export default proof({
  label: "prf:integer-spin-rank-three-levels",
  title: "Proof: integer-spin parts of rank three: levels four and five",
  uses: ["prop:truncated-category-every-root", "prop:integer-spin-rank-three-levels"],
});
