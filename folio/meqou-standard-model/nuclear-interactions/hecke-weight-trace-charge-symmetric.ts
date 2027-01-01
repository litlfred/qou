import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-weight-trace-charge-symmetric",
  title: "Weight-space traces of the Hecke algebra are charge symmetric",
  lean: { ref: "qou:QOU.Nuclear.HeckeWeightTraceMirror.jimbo_weight_trace_mirror_q" },
  uses: [],
  tags: ["nuclear-binding", "isospin", "hecke-algebra"],
  proofs: ["prf:hecke-weight-trace-charge-symmetric"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Owner card 2026-12-15 18:11Z \"Add a proved block (Rec.)\": a proved block beside `conj:strong-charge-symmetric`, whose text is unchanged. Lean: `trace_weight_mirror` (ring-only, any algebra with a cyclic functional) in [`HeckeWeightTraceMirror.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/HeckeWeightTraceMirror.lean); `jimbo_weight_trace_mirror_q`, `jimboHecke_of` over `Module.End R ((Fin A → Bool) → R)` with `LinearMap.trace` in [`HeckeWeightTraceMirrorJimbo.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/HeckeWeightTraceMirrorJimbo.lean), no sorry, axioms propext, Classical.choice, Quot.sound. Probes: `computations/probes/charge_symmetry_hecke_mirror` (exact check, A = 2..6) and `computations/probes/strong_count_complement_invariance` (the production cell counts are complement invariant; the placement is not). Issue #14960, PR #14961." },
    { kind: "note", date: "2026-12-15", body: "Overlap: `LoweringBijectiveEveryN.weightTrace_rev_adjoin` (bean qou-i9et) proves the same identity for generic q through the lowering intertwiner. This block's proof works for every unit q of any commutative ring, including roots of unity, and needs no semisimplicity." },
  ],
});
