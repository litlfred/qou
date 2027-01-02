import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (standing rule 2026-12-11, item 2): the module hypothesis used by the proof (each Gamma(U, A_k) an O(U)-module, Gamma(U, A_0) a submodule) is now in the statement, and the consequence is stated as lambda h = h plus unchanged zero locus. Lean ref moved from QOU.horizon_conformal_invariance (which only restated the degree-zero vanishing field of JetHorizon) to the new QOU.horizon_conformal_invariance_statement (HorizonConformalInvarianceStatement.lean), which proves lambda N = N for a unit lambda and the additive subgroup N of degree-0 sections (only the action of the unit group on sections is used, so the module hypothesis suffices), equality of the quotients, unit-invariance of membership, and that a unit multiple of a function vanishes exactly where the function does." },
  ],
  label: "prop:horizon-conformal-invariance",
  title: "Conformal invariance at the jet horizon",
  tags: [
    "jet-horizon", "conformal-invariance", "aeon",
    "observability", "degree-zero",
  ],
  lean: { ref: "qou:QOU.horizon_conformal_invariance_statement" },
  uses: [
    "def:aeon",
    "meqou-foundations:def:observation",
  ],
  cites: ["penrose2010"],
});
