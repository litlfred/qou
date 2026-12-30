import { proof } from "../../schema/builders";

export default proof({
  label: "prf:topological-mass-formula-algebraic",
  title: "Proof of Topological mass formula (algebraic, $\\mathbb{Q}(q)$-side)",
  uses: ["prop:topological-mass-formula-algebraic", "prop:full-pole-structure-mass-trace"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"The formal check is `QOU.Torsion.markovTrace_mem_preTau`. Its input is `markovTrace_mem_zSpan`, item 1 …\" and \"The containment of the subring is `QOU.Torsion.preTau_mem` with $u = q^2+1$\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal-check names: \"Both items are bundled in `QOU.Torsion.topological_mass_formula_algebraic`.\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal-check names: \"(`QOU.Torsion.algebraicMass_unique`)\"" },
  ],
});
