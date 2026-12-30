import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:charm-lock-coefficient-from-bar-even-mass",
  lean: {
    ref: "qou:QOU.StandardModel.BarEvenVertexConjugateMass.charm_lock_every_item",
    validation: "not_checked",
  },
  title:
    "Under premise B the charm-lock coefficient is $c_{10} = [3]_q^2$, and the charm lock is the lepton-square lock",
  uses: [
    "conj:bar-even-vertex-conjugate-mass",
    "meqou-foundations:def:bar-involution",
    "prop:heavy-quark-pendleton-ross-georgi-jarlskog",
  ],
  cites: ["georgi-jarlskog1979"],
  proofs: ["prf:charm-lock-coefficient-from-bar-even-mass"],
  tags: [
    "appendix",
    "standard-model",
    "quarks",
    "yukawa-couplings",
    "georgi-jarlskog",
    "conditional",
    "bar-involution",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.StandardModel.BarEvenVertexConjugateMass.charm_lock_every_item (QOU/StandardModel/CharmLockEveryItem.lean); before, it named charm_lock_norm_iff_lepton_square_lock only. Premise B is written out as hypotheses of item 2. Axioms propext, Classical.choice, Quot.sound at most. Issue #21324." },
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Conditional on premise B (conj:bar-even-vertex-conjugate-mass), adopted by the owner on card cmsg_01CLiYvjTLE97k3bqmy2GDQMYC4wdzs8kvnK8yzyuSXFK2 (15:43Z 2026-12-18). Lean in `QOU/StandardModel/BarEvenVertexConjugateMass.lean`: item 1 `bar_gjVertex`, `gj_norm`, `bar_three_sq`, `gj_sq_bar_defect`; item 2 `conj_coupling_eq_bar`, `c10_eq_three_sq`; item 3 `charm_lock_norm_iff_lepton_square_lock`, `norm_forms_of_blocks`. `[CommRing R]`, `0` sorry, `0` field, proofs by `ring` / `linear_combination` with certificates checked in sympy (`gj_norm`: g ḡ − [3]² = [3]²(q³q⁻³ + q²q⁻² + q q⁻¹ + 1)(q q⁻¹ − 1)). Validation `not_checked`: no Lean toolchain in the authoring container. Retires named factor F11. Source computation: D3-balance report of the quark-mass conditionals attack (2026-12-18).",
    },
  ],
});
