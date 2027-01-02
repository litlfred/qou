import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chirality-self-pairing-values",
  title: "Values of the braid self-pairing on the trefoil and the figure-eight",
  tags: ["chirality", "self-pairing", "hecke-algebra", "markov-trace", "amphichiral"],
  lean: {
    ref: "qou:QOU.BraidKnot.ChiralitySelfPairing.chirality_self_pairing_values",
    validation: "leanok",
  },
  uses: ["def:frobenius-self-pairing-chirality"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Replaces conj:chirality-from-frobenius-self-pairing and conj:chirality-chiral-and-borromean (owner card 2026-12-24 00:40Z, verbatim \"Replace all three\"; bean qou-kmnk). The exact values show the self-pairing does not separate a knot from its mirror as conjectured, under any of the three readings of the star." },
    { kind: "note", date: "2026-12-24", body: "The hypotheses hold for every Markov trace family on the Hecke tower (`tracedHecke3_of_family`). The Lean file also evaluates the Borromean braid (σ₁σ₂⁻¹)³ (`borromean_mirror`, `borromean_reverse`)." },
  ],
});
