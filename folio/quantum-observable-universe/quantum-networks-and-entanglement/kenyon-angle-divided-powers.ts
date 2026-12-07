import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kenyon-angle-divided-powers",
  lean: { ref: "qou:QOU.MTower.KenyonLambdaDividedPower.lamInt_balanced" },
  title: "The Kenyon angle of a braid letter in divided powers",
  uses: ["def:electrical-network", "prop:q-step-identities", "rem:base-ring-normalisation-constraint"],
  proofs: ["prf:kenyon-angle-divided-powers"],
  tags: ["kenyon", "isoradial", "divided-powers", "electrical-network", "ground-ring"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-30",
      body:
        "Front F8 (epic qou-mfx2; owner 2026-11-30: \"restate like w/ q-dividied powers\", \"categoical R is not real #'s ... just comm ring\"). Lean, sorry-free, standard axioms: `QOU/MassTheory/MTower/KenyonLambdaDividedPower.lean` (`trace_phi12`, `lam_sq`, `lam_mul_mu`, `hlam_sq`, `lamInt_spec`, `lamInt_balanced`, `lamInt_two`, `cayley_cleared`; L6, owner \"work Remaining cost ... inverting Φ₁₂(q)\": `trace_eq_three_sub_sq`, `Vmat_cayley`, `V_sq_neg_one_iff`, `zmod13_phi12`, `phi12_char_three`, `phi12_char_two`, `phi12_pos`). 2026-12-07: the rational model itself, `sig1_mul_sig2inv` (`V = σ₁σ₂⁻¹`), `sig2_mul_sig2inv`, `Vmat_trace` (`tr V = −q⁻²Φ₁₂(q)`), `Vmat_det` (`det V = 1`), same file, standard axioms. No corpus statement divides by Φ₁₂(q) or by tr V, so nothing forces inverting Φ₁₂; that stays an owner choice. Not yet included: F3c's arctan in `HurwitzSeries ℤ` and the non-integrality of `Ti₂` (PR #10530, `QOU/MassTheory/MTower/KenyonDividedPower.lean`). Add them to this block when that PR lands.",
    },
  ],
});
