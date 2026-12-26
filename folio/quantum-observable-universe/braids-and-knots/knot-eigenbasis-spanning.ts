import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:knot-eigenbasis-spanning",
  renamedFrom: ["conj:knot-eigenbasis-spanning"],
  proofs: ["prf:knot-eigenbasis-spanning"],
  title: "The tensor-tower summands span the physical state space",
  lean: { ref: "qou:QOU.SchurWeyl.TensorTower.tensor_tower_spans", validation: "leanok" },
  cites: [],
  uses: ["prop:knot-eigenbasis-complete", "prop:quantum-schur-weyl-duality"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Restated from a field to a commutative ring in which $q$ and $q^{2k} - 1$, $k \\ge 1$, are units. Lean: `SeparatedRing.block`, `sum_block`, `block_eq_range` (the block is $M_\\lambda \\otimes S_\\lambda$), `block_eq_bot` (more than $d$ rows) in `BraidKnotOctonion/SchurWeylSeparatedRing.lean`, on the splitting `SemisimpleCriterion.heckeSplitting`; `TensorTower.units_of_notRootOfUnity` gives the hypothesis over a field.",
    },
    {
      kind: "status",
      date: "2026-12-22",
      body: "Was a conjecture; proved in Lean as `QOU.SchurWeyl.TensorTower.tensor_tower_spans` (`BraidKnotOctonion/TensorTowerLimit.lean`), over any field, for every nonzero $q$ that is not a root of unity. The intertwining step `rhoGL_heckeIncl_append` holds over any commutative ring with $q$ a unit. Lean numbers the levels by $m = n - 1$, so the limit starts at $V^{\\otimes 1}$. The failure of equivariance is proved for the Cartan element, which is enough. Bean qou-lxvm.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split from prop:knot-eigenbasis-complete on owner card 2026-12-11, verbatim: \"Cite item 1, conj 2–3 (Recommended)\". Tracking bean qou-lxvm.",
    },
  ],
  tags: ["hecke-algebra", "schur-weyl", "tensor-tower"],
});
