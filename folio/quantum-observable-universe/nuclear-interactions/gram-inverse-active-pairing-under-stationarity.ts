import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gram-inverse-active-pairing-under-stationarity",
  title: "Under stationarity, the primal pairing is the Gram-inverse pairing of the active shadow prices",
  uses: ["prop:confinement-operator-selection"],
  proofs: ["prf:gram-inverse-active-pairing-under-stationarity"],
  lean: { ref: "qou:QOU.ParticleInteractions.confinement_frobenius_reciprocity" },
  cites: ["bertsimas1997"],
  tags: ["frobenius-pairing", "gram-matrix", "lp-duality", "shadow-price", "stationarity"],
  authorNotes: [
    { kind: "status", date: "2026-12-16", body: "The algebra of ident:confinement-frobenius-reciprocity, split out as a proposition (owner card tap 2026-12-16T11:03Z, \"Yes, one draft math PR\" on \"Start the math PR that splits the 3 mixed identification blocks?\", thread \"Add an Identification block kind\"). Lean: lean/QOU/Confinement/confinement_frobenius_reciprocity.lean, sorry-free, with stationarity, support and symmetry as hypotheses. Stationarity is a hypothesis here, not a claim: an optimum of the operator-selection linear program need not satisfy it (2026-11-28 conjecture audit)." },
    { kind: "note", date: "2026-12-16", body: "§7c base-ring note: the statement is over ℝ because the active set is cut out by the order (u_i > 0); the pairing identity itself is ring algebra." },
  ],
});
