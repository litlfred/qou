import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-langlands-dual",
  renamedFrom: ["conj:quantum-langlands-dual"],
  proofs: ["prf:quantum-langlands-dual"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Item 3 is now proved at the level of algebras: `QOU.Audit.HeckeLanglandsDual.heckeDual` defines the unequal-parameter Hecke algebra by its presentation over a commutative ring and gives the isomorphism H(Aᵀ; swapped lengths; q_S, q_L) ≃ H(A; q_L, q_S), T_s ↦ T_s (`heckeDual_gen`); `symmetriser_dual` and `long_short_dual` prove that the dual exchanges long and short roots. The Coxeter number is read from a_st a_ts for finite type only." },
    { kind: "status", date: "2027-01-02", body: "Was conj:quantum-langlands-dual. All three items are proved, so it is a proposition (owner card 2027-01-02 10:33Z, \"PR: dual proved, divisor a reading\"; audit docs/audits/2027-01-02-six-speculative-conjectures.md). Lean: item 1 `QOU.Conjectures.quantumLanglandsDualItem1Statement_holds` with the isomorphisms `QOU.Hecke.IwahoriHecke.rescaleEquiv`, `inverseEquiv`, `theta`; item 2 `QOU.Audit.QuantumLanglandsDual.inv_small_iff_large`, `inv_unit_circle`; item 3 `coxeter_dual`, `parameters_dual`. Item 3 agrees with the 2026-11-28 audit (docs/audits/2026-11-28-conjecture-audit-S.md): on finite Hecke algebras the duality only exchanges the parameters. Old wording: Recycle Bin, retired-blocks/six-conjectures-2027-01-02." },
  ],
  title:
    "Quantum Langlands duality on Hecke algebras: $H_n(q)$ ↔ $H_n(q^{-1})$ and the exchange of root lengths",
  lean: {
    ref: "qou:QOU.Conjectures.quantumLanglandsDualItem1Statement_holds",
    validation: "not_checked",
  },
  uses: [
    "meqou-foundations:prop:coxeter-diagram-involution-fixed-subgroup",
    "meqou-geometry-and-mass:prop:reverse-crystal-bar-image",
  ],
  cites: [
    "macdonald1971",
    "lusztig1989",
    "frenkel-reshetikhin1998",
  ],
  tags: [
    "langlands-dual",
    "duality-d19",
    "quantum-langlands",
    "cartan-folding",
    "research-grade",
  ],
});
