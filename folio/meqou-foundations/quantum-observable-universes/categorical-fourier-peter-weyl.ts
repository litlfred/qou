import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-fourier-peter-weyl",
  lean: {
    ref: "qou:QOU.Foundations.Vol0ReebFourierGermCurvatureAndFibreGrowthClosureBridge.pwFourier_class_of_central_idempotents",
    validation: "not_checked",
  },
  title: "Peter–Weyl description of the categorical Fourier transform",
  tracking: ["qou-1zh7"],
  uses: ["prop:quantum-integer-peter-weyl", "def:categorical-fourier", "prop:categorical-fourier-exists", "def:quantum-observable-universe"],
  cites: ["woronowicz1987"],
  tags: ["fourier", "peter-weyl", "conditional"],
  authorNotes: [
    { kind: "refined-framing", date: "2027-01-01", body: "Hypothesis corrected from the odd quantum integers to all of them (bean qou-1zh7). Lean: QOU.AlgebraicSubstrate.OqSU2.HaarUnit.one_add_sq_mul_integral (every commutative ring and every unit q) and HaarForcesQuantumTwo.no_integral_zmod_two. The declaration in lean.ref covers finite truncations with given central idempotents, not the full decomposition, so it is not marked as proving the statement." },
    { kind: "status", date: "2026-12-31", body: "Constructive Stage-T2 proof over [Ring A] / [CommRing R] (`QOU.Foundations.Vol0ReebFourierGermCurvatureAndFibreGrowthClosureBridge.pwFourier_class_of_central_idempotents`, `pwFourier_reconstruct`, `pwFourier_haar_conv_intertwine`, `peter_weyl_odd_dim_not_unit_int`) discharges `CategoricalFourierPeterWeylClass` on every finite truncation with central idempotents and proves that inverting `[2k+1]_q` is algebraically necessary over Z[q, q^-1]; full infinite-rank Peter-Weyl from bare (W0, W1) remains open." },
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.CategoricalFourierPeterWeylClass`, `0` global instances, `fake_retirements = 0`) with proved consequence `fourier_forces_conv_assoc`." },
  ],
});
