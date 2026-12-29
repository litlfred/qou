import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:q-gl-betti-torus",
  proofs: ["prf:q-gl-betti-torus"],
  title: "The topological correspondence for a torus on a curve of any genus",
  lean: {
    ref: "qou:MathlibExt.BettiTorus.betti_correspondence",
    validation: "leanok",
  },
  uses: ["prop:q-gl-rank-one"],
  cites: ["benzvi-nadler2016-betti"],
  tags: ["geometric-langlands", "quantum-torus", "betti", "classical-limit"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean cj1f2. Lean: `lean/MathlibExt/QuantumLanglands/BettiTorus.lean`. Items 1, 2 and 3 are `betti_correspondence`; the Hecke statement in item 1 is `spectral_shift`; change of ring is `mapRing`; the commutator for a surface of genus g is `surfaceCocycle_commutator`. Lean starts from the group E and the weight condition; that these describe local systems on the determinant-type line bundle is topology and is explained in the text, not in Lean. Ordinary categories, not derived ones: the exterior-algebra factor of Ben-Zvi and Nadler (local systems on BT, derived structure on Loc) is left out on both sides." },
  ],
});
