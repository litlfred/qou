import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-lagrangian",
  defines: ["categorical-lagrangian"],
  title: "Categorical Lagrangian",
  tags: ["lagrangian", "dirac", "endomorphism"],
  lean: { ref: "qou:QOU.CategoricalLagrangian",
    validation: "not_checked",
  },
  uses: ["def:quantum-universe", "def:categorical-dirac-operator"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean structure is over a Frobenius object (FrobeniusHopfData); the page is over a Hopf object. The same formulas for a Hopf object are QOU.HopfLagrangian.dirac and QOU.HopfLagrangian.adjointSection, with the Lagrangian in QOU.HopfLagrangian.exists_lagrangian." },
  ],
});
