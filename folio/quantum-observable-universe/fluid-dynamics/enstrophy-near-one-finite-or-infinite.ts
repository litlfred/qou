import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:enstrophy-near-one-finite-or-infinite",
  title: "When the enstrophy is finite at a parameter infinitely close to 1",
  lean: { ref: "qou:QOU.FluidDynamics.gevrey_grade_zero" },
  proofs: ["prf:enstrophy-near-one-finite-or-infinite"],
  uses: ["prop:enstrophy-band-and-tail", "conj:regularity-breakdown"],
  tags: ["enstrophy", "infinitesimal", "q-integers", "spectral-decay"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `surreal_enstrophy_finite_modes` (`enstrophy_perturbation_infinitesimal`, `enstrophyN_ge_classical`, `superclassical_infinite_of_classical_unbounded`, `deep_cascade_not_grade_one`, `closure_excludes_deep_cascade`, `surreal_finite_of_classical_bounded_subclassical`, `sum_sq_half_pow_le`, `gevrey_grade_zero`, `grade_trichotomy`)." },
  ],
});
