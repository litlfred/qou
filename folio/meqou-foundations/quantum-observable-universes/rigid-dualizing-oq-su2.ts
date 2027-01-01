import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body:
        "The Lean theorem states items 1 to 5 over any commutative ring and for any unit $q$. In item 4 it gives the surjection from $N$ " +
        "and its kernel. The groups $\\mathrm{Ext}^i$ are Mathlib's `CategoryTheory.Abelian.Ext`. The general steps, for any Hopf algebra " +
        "with a basis, a bijective antipode and a regular sequence of three elements that commute up to $q$, are in " +
        "`MathlibExt/QuantumKoszul/`; the data of $\\mathcal{O}_q(\\mathrm{SU}(2))$ are in `CompactQuantumMetrics/OqSU2Hopf.lean`, " +
        "`OqSU2Regular.lean` and `OqSU2Dualizing.lean`.",
    },
    {
      kind: "caveat",
      date: "2026-12-23",
      body:
        "Two short steps are in the text only: a complex with cohomology in one degree is determined by it in the derived category, " +
        "which turns item 5 into the displayed isomorphism of complexes, and over a field projective dimension at most $3$ of all modules " +
        "gives injective dimension at most $3$. Uniqueness of rigid dualizing complexes, and condition 3 of the definition, are not claimed.",
    },
  ],
  label: "thm:rigid-dualizing-oq-su2",
  title: "The rigid dualizing complex of $\\mathcal{O}_q(\\mathrm{SU}(2))$",
  proofs: ["prf:rigid-dualizing-oq-su2"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.rigid_dualizing_oqSU2",
    validation: "not_checked",
  },
  uses: ["def:quantum-gauge-group", "def:rigid-dualizing-complex"],
  cites: ["brown-zhang-2008"],
  tags: ["dualizing-complex", "quantum-group", "hochschild", "nakayama-automorphism"],
});
