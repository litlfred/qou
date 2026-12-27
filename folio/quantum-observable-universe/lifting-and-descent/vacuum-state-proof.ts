import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vacuum-state",
  title: "Proof of Existence and Uniqueness of the Vacuum State",
  uses: ["prop:vacuum-state", "lem:descent", "def:direct-limit-algebra", "def:quantum-gauge-group"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "The uniqueness step now cites level 0 as given; its Lean form is `QOU.Torsion.compatible_ext`, without `hspan` (owner card 2026-12-27)." },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration `QOU.Torsion.vacuum_functional_unique` proves the uniqueness step for any tower of modules with retractions $\\mathfrak{d}_{n+1} \\circ \\ell_{n+1} = \\mathrm{id}$ from hypothesis `hspan` (level $0$ spanned by the identity, turned into proportionality by `schur_of_spanned_by`) and `invariant_functional_unique`; existence and invariance are not formalised." },
  ],
});
