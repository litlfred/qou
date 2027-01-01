import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Lean `QOU.MassTheory.Backing.InterfaceKnotMarkovZ.interface_knot_markov_z` proves the identity for the chain word itself on every braided Markov tower: each interface letter contributes $z$ or $z-h$ by the Markov axiom, and each next block factors off by the disjoint-block law. It replaces the earlier recursion `interfaceTrace`, which defined the product rather than computing $\\mathrm{tr}_M$." },
  ],
  label: "prop:interface-knot-markov-z",
  title:
    "Interface-knot contribution to canonical-atom Markov trace equals the Markov parameter z exactly",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.InterfaceKnotMarkovZ.interface_knot_markov_z",
  },
  uses: [
    // broken-ref removed (Phase 7): def:ew-interface-knot
    "meqou-foundations:thm:markov-trace-ring-level",
  ],
  cites: ["jones1987", "markov1936"],
  computation: {
    engine: "python",
    script:
      "computations/delta_lambda_fr_identity_phase5c.py",
    witness:
      "computations/delta-lambda-fr-identity-phase5c.witness.json",
    status: "verified",
  },
  tags: [
    "markov-trace",
    "markov-axiom",
    "interface-knot",
    "atomic-braid",
    "canonical-derivation",
    "z-parameter",
  ],
});
