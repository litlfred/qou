import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:confinement-local-constancy",
  title: "Local constancy of confinement level off $\\mathcal{B}$",
  lean: { ref: "qou:QOU.BraidKnot.ConfinementLocalConstancy",
    validation: "not_checked",
  },
  uses: ["def:local-shadow-ordering", "prop:phase-boundary-variety", "def:confinement-level", "prop:shadow-price-continuity"],
  proofs: ["prf:confinement-local-constancy"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "New hypothesis added (owner card, group B statement fixes): the level is locally constant off B union Z_K, where Z_K is the set of isolated q at which a block component e_lambda(q) T_w that is not identically zero vanishes (there the level can drop although q is not in B); the setting is the real realisation on an open Q where H_n(q) is semisimple and e_lambda(q) and the shadow prices have no poles. The phrase 'correspond exactly' is replaced by 'the points of B are the categorical phase boundaries' (the converse is not proved). Lean `ConfinementLocalConstancy` assumes local constancy off B as a hypothesis and has no Z_K." },
  ],
  tags: [
    "confinement-level",
    "local-constancy",
    "phase-boundary",
  ],
});
