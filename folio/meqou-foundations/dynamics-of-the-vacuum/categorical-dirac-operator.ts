import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-dirac-operator",
  title: "Categorical Dirac operator",
  tags: ["dirac", "connection", "q-deformed"],
  lean: { ref: "qou:QOU.CategoricalDiracOperatorWithContraction",
    validation: "not_checked",
  },
  uses: [
    "def:aether-parameter",
    "def:categorical-connection",
    "def:odd-dirac-operator",
    "def:categorical-module-connection",
    "prop:module-connection-twist",
  ],
  defines: ["categorical-dirac-operator"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean structure is over a Frobenius object (FrobeniusHopfData); the page is over a Hopf object. The same formulas for a Hopf object are QOU.HopfLagrangian.dirac and QOU.HopfLagrangian.adjointSection, with the Lagrangian in QOU.HopfLagrangian.exists_lagrangian." },
    {
      kind: "note",
      date: "2026-12-10",
      body:
        "Re-based at ring level (owner ruling 2026-12-10, \"fix categorical durac issues\"): the Reeb term is the even Laplacian of the odd pair (∇, μ∘(1⊗ι)) for an arbitrary interior product ι, and q is a unit of R. The aether deformation parameter and the Reeb contraction ι_ξ are the transcribed choice, recorded in rem:categorical-dirac-operator-remark. Cone before: 18 units through thm:su2-emergence; after: def:categorical-connection + def:odd-dirac-operator.",
    },
  ],
});
