import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body:
        "In Lean the derived functors are Mathlib's `Functor.leftDerived` and the groups $\\mathrm{Ext}^i$ are " +
        "`CategoryTheory.Abelian.Ext`. The formal step holds in any abelian category with enough projectives, for any object $M$ and " +
        "any $d$ with $\\mathrm{Ext}^i(M, P) = 0$ for $i < d$ and $P$ projective, and $\\mathrm{Ext}^{d+1}(M, -) = 0$ " +
        "(`MathlibExt/QuantumKoszul/DerivedShift.lean`).",
    },
    {
      kind: "caveat",
      date: "2026-12-23",
      body:
        "The paragraph on Hochschild homology is a remark. It uses that an exact equivalence of categories commutes with left derived " +
        "functors, which is not in the Lean statement.",
    },
  ],
  label: "thm:van-den-bergh-duality-oq-su2",
  title: "Van den Bergh duality for $\\mathcal{O}_q(\\mathrm{SU}(2))$",
  proofs: ["prf:van-den-bergh-duality-oq-su2"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.vanDenBergh_oqSU2",
    validation: "not_checked",
  },
  uses: ["def:quantum-gauge-group", "thm:rigid-dualizing-oq-su2"],
  cites: ["brown-zhang-2008"],
  tags: ["duality", "quantum-group", "hochschild", "nakayama-automorphism"],
});
