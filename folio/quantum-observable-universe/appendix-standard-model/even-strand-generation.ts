import { proposition } from "../../schema/builders";

/**
 * Consolidates the matter-content inputs: with five odd strands, the even
 * exterior part is 1 + 10 + 5bar and the odd part is its conjugate. One Z/2
 * sign (which part is matter) replaces Fermi exchange, the 5bar:10 ratio,
 * anomaly cancellation and the vector-like exclusion.
 */
export default proposition({
  label: "prop:even-strand-generation",
  title: "One generation is the even part of five odd strands",
  uses: ["prop:fermi-pair-wedge", "prop:hecke-sign-channel-is-fermi"],
  cites: ["baez-huerta2010"],
  lean: {
    ref: "qou:QOU.StandardModel.OddExterior.evenExterior_cubic",
  },
  tags: ["appendix", "standard-model", "hypercharge", "fermi-statistics", "anomaly", "key-result"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/eightfold_truncation_t5_excitation_probe.py",
    witness:
      "computations/eightfold_way/eightfold-truncation-t5-excitation.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-25",
      body: "Owner card 2026-12-25 21:45Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM2L4nAZWKi7n9aV9s3QK1m4), verbatim option \"Majorana: dualise the weights\": the antiparticle dualises (T3, B, Y) and keeps the strand label, so the complement S -> S^c is not the antiparticle map and the weight-zero singlet nu^c is Majorana. The sentence 'The odd part is its charge conjugate' now reads 'carries the opposite charges', and the antiparticle reading sits in the Scope paragraph as a labelled input (independent review 2026-12-25). Ruling row carried by the lepton-number thread.",
    },
    {
      kind: "status",
      date: "2026-11-27",
      body:
        "Sorry-free (`OddExteriorAnomalyFreedom.lean`, even-part section). Input " +
        "left: the Z/2 sign choosing the even part as matter (chirality). That " +
        "strands are odd follows from chirality (prop:odd-strands-force-chirality). " +
        "Owner: try to derive the sign from upstream. Bean qou-h0zz.",
    },
  ],
});
