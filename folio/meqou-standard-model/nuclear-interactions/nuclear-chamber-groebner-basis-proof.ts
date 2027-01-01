import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:nuclear-chamber-groebner-basis",
  title:
    "Facet implication over ordered groups, standard monomials of the eleven rules, and shell confluence",
  of: "prop:nuclear-chamber-groebner-basis",
  lean: {
    ref: "qou:QOU.MathlibInfra.nuclear_chamber_groebner_basis_full_statement",
    validation: "not_checked",
  },
  uses: ["prop:nuclear-chamber-groebner-basis"],
  cites: ["sturmfels-thomas1997"],
  tags: ["nuclear-binding", "toric-ideal", "groebner-fan"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: The Lean proof stops at the fiber form: it proves the statements about standard monomials, fiber minima and leading monomials on exponent vectors, and this last passage" },
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the QA sketch-candidate flag was checked; any deferred step is written out here, or the flagged wording is commentary outside the proof." },
  ],
});
