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
      date: "2026-12-26",
      body: "Owner card tap 12:55Z 2026-12-26 (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMCUXbUVn6bx3DFJ48KLiWLL), verbatim \"PR and reword the scope paragraph\" on \"Open a math PR deriving the Majorana reading from the N34 volume form?\": the Scope no longer lists the antiparticle as a third input; Majorana follows from N34's joint volume form plus the premise that only gradings of the strand category restrict mass terms (the card said 'every conserved charge is a grading', which B - L contradicts if 'conserved' means preserved by the couplings; corrected after the independent review of PR 19898). Lean QOU.StandardModel.MajoranaPairDeterminant (conserved_iff, majorana_iff_det, majorana_of_volume_form, dirac_not_excluded, strandCharge_compl). Audit docs/audits/2026-12-26-majorana-determinant.md. Old wording: The antiparticle is a third input, not proved here. Under the adopted reading (owner ruling 2026-12-25), the antiparticle dualises the weights $(T_3, B, Y)$ and keeps the strand label, so the complement $S \\mapsto S^c$, which also negates the charges, is not the antiparticle map. On that reading the singlet $\\Lambda^0$, the right-handed neutrino $\\nu^c$, has all weights zero and is its own antiparticle (Majorana).",
    },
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
