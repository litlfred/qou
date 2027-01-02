import { conjecture } from "../../schema/builders";

/**
 * Stated 2026-12-22 on the owner's card tap ("Do all three", thread "Prove the 3D binding
 * network conjectures"): the algebra was already proved on main in
 * `QOU/Observations/SubstrateParameterLocality.lean`, but no block stated the conjecture.
 */
export default conjecture({
  label: "conj:substrate-parameter-locality",
  title: "The aether deformation parameter is a local value, and the constants it fixes drift together",
  tags: ["varying-constants", "substrate-parameter", "observations"],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "Lean for the proved parts: `kappaMu_eq_neg_two_cq`, `linear_response_covariation_eliminates_dq`, `covariation_ratio_alpha3`, `covariation_ratio_alpha2` and `covariation_ratio_alpha2_pos_of_gt_one` in [`SubstrateParameterLocality.lean`](../../quantum-observable-universe/lean/QOU/Observations/SubstrateParameterLocality.lean). The conjecture itself (that q₀ is a local value) has no Lean form: it is a statement about the world, not about the algebra." },
    { kind: "status", date: "2026-12-22", body: "Tracked by work item qou-1u7x: what proves, refutes or supersedes this conjecture." },
  ],
});
