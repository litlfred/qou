import { remark } from "../../schema/builders";
export default remark({
  label: "rem:volume-perturbation-formula",
  title: "Volume perturbation: $\\delta\\Phi_k = z^2 \\cdot \\mathrm{Vol}(4_1) \\cdot [k{-}3]_q$",
  lean: { ref: "qou:QOU.BraidKnot.volume_perturbation", validation: "not_checked" },
  uses: ["rem:hecke-convergence-bound"],
  tags: ["volume-perturbation", "figure-eight", "markov-parameter", "jet-level"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Reclassified from a proposition to a remark: its only support is a fit or a comparison with measured data, so it is not proved (owner card 2026-12-07, thread \"Write mass-theory narrative proofs\")." },
    { kind: "status", date: "2026-12-22", body: "Lean `QOU.BraidKnot.volume_perturbation` (lean/QOU/BraidsAndKnots/volume_perturbation.lean) is sorry-free over any commutative ring, with the square root a symbol `t`, `t² = q`. It composes two fields of `VolumePerturbationContext` that are assumed, not derived: `markov_peel_factor` (δΦ_k = z²·strandAmplitude_k for k ≥ 4) and `strand_amplitude_eq` (strandAmplitude_k = Vol(4₁)·[k−3]_q). Deriving either is the open content (bean qou-brt1). The lean.ref namespace was corrected from QOU.BraidsAndKnots to QOU.BraidKnot. The 2026-08-07 note about Real.sqrt no longer applied and is in fsh-guts." },
    { kind: "status", date: "2026-12-26", body: "Neither assumed field of `VolumePerturbationContext` can be derived from the other data, proved in the same Lean file. `reductions_independent`: each field can hold while the formula fails. `volume_mul_eq_zero_of_independent_of_q`: if δΦ₄ does not depend on q, as for a difference of volumes, the formula at two values of q that are neither equal nor inverse forces Vol(4₁) = 0 (over a field). `volume_mem_of_mem`: if q, q⁻¹ and δΦ₄ lie in a subring, so does Vol(4₁); for rational values this is the open rationality question of `conj:single-volume-irrationality`. To go further, δΦ_k needs a definition; the corpus has none (bean qou-brt1)." },
  ],
});
