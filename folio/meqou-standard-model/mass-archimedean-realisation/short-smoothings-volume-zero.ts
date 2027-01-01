import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:short-smoothings-volume-zero",
  renamedFrom: ["rem:phi-q-tower-jsj-bridge"],
  title: "The first terms of the mass tower are not volumes",
  lean: {
    ref: "qou:QOU.Transcendental.MassTheory.TowerTermsNotVolumes.tower_terms_not_volumes",
  },
  uses: [
    "meqou-geometry-and-mass:thm:closed-braid-simplicial-volume",
    "ident:mass-endomorphism-tower",
    "meqou-geometry-and-mass:def:quantum-dilogarithm-disambiguation",
    "rem:phi-q-tower-algebraic-stratification",
  ],
  proofs: ["prf:short-smoothings-volume-zero"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Proved in Lean with standard axioms (bean qou-qz4w). Part 1 over any commutative ring is `MathlibExt.CrossingChains.smul_vol_runs_mem`, and `QOU.LinkCarrier.volume_runs` is its form for the norm; part 3 is `NegLi2qPositive.neg_Li2q_neg_pos`. Replaces the conjecture that each tower term is the volume of the smoothed link times $1/\\hbar_q^2$, which this proposition refutes. Lean numbers the strands from zero, so its `m` is $n - 1$.",
    },
  ],
  tags: ["simplicial-volume", "closed-braid", "q-dilogarithm", "mass-tower"],
});
