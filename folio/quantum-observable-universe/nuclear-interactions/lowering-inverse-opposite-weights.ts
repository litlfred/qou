import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lowering-inverse-opposite-weights",
  title: "An explicit inverse of the lowering operator between opposite weights",
  lean: { ref: "qou:QOU.Nuclear.LoweringBijective.lowering_every_item" },
  proofs: ["prf:lowering-inverse-opposite-weights"],
  uses: ["prop:casimir-polynomial-n-strands", "prop:jucys-murphy-sum-is-casimir", "prop:hecke-weight-trace-charge-symmetric"],
  tags: ["isospin", "charge-symmetry", "casimir", "quantum-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.LoweringBijective.lowering_every_item (BraidKnotOctonion/LoweringEveryItem.lean); before, it named the left inverse only, for operators in place of vectors. New: the statement is for vectors, in any module over the operators on n strands, so V^{(x) n} is one case; (a) holds for every weight j; (b) is stated as a bijection of the two weight spaces with the inverse raiseBack, which is Phi_m written out. Axioms propext, Classical.choice, Quot.sound at most. Issue #21304." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, n-strand Casimir cluster). Lean, sorry-free: `LoweringBijective.Phi_F` (left inverse, for any representation with the nilpotency and the Casimir equation, which `tower_E_nil` and `tower_cas_nodal` supply on n strands), `F_Phi` (right inverse), `K_Phi` and `F_pow_weight` (weights), `EkFk_weight` (a), `weightTrace_rev` (c). In Lean a vector is an element w of the operator algebra with K w = q^m w; a vector v of the module is the case of the operators with image spanned by v." },
  ],
});
