import { definition } from "../../schema/builders";

export default definition({
  label: "def:derived-mass-formula-light-isotopes",
  renamedFrom: ["prop:derived-mass-formula-light-isotopes"],
  title: "Derived-only mass formula for the light isotopes",
  lean: {
    ref: "qou:QOU.WedderburnMass.derivedLightIsotopeFormula",
    validation: "not_checked",
  },
  uses: [
    "prop:frobenius-s-classification",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration derivedLightIsotopeFormula is a definition of the formula as a real-valued function of supplied parameters and functionals; the provenance of each term is not formalised." },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module `mass-archimedean-realisation/derived-mass-formula-light-isotopes.lean` " +
        "carries the physical masses `m_e`, `m_p`, `m_n` and the coupling `α` as measured (CODATA-tier) quantities. " +
        "The `ℝ` is therefore forced by the statement itself rather than " +
        "chosen, so the block sits on the archimedean side of the §7c wall " +
        "by construction.",
    },
  ],

});
