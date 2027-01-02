import { proof } from "../../schema/builders";

export default proof({
  label: "prf:polar-bound-not-fixed",
  of: "prop:polar-bound-not-fixed",
  title: "Proof: No distance bound of the polar placement is singled out",
  uses: ["prop:polar-bound-not-fixed", "prop:polar-placement-needs-bound"],
  lean: { ref: "qou:QOU.Nuclear.PolarBoundFree.exists_bound_with_other_placement" },
});
