import { definition } from "../../schema/builders";

export default definition({
  label: "def:nuclear-isospin",
  title: "Flavour weight and nuclear isospin",
  tags: ["quark", "isospin", "flavour", "named-choice"],
  defines: ["flavour-weight", "nuclear-isospin"],
  lean: { ref: "qou:QOU.StandardModel.Particles.NuclearIsospin.LightQuark", validation: "not_checked" },
  uses: ["meqou-foundations:def:coherent-strands", "meqou-foundations:prop:transcription-fibre-rank-two", "meqou-foundations:sec:introduction-named-choices"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "\"How F crosses\": the reason for N71 now says for which pairs it holds once a spin label is added, and that no symmetric braided exchange other than a scalar gives one factor to all of them (Lean QOU.Nuclear.OneFactorExchange.only_scalar; audit docs/audits/2027-01-02-one-factor-exchange.md). Owner card tap by Carl 2027-01-02 19:00:56Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMY3nYPmg7XZWifF3DSDodMh), option \"PR plus corrected reason on page\". Old wording in fsh-guts retired-blocks/n71-reason-2027-01-02." },
    { kind: "status", date: "2027-01-01", body: "Paragraph \"How F crosses\" added; the sentence that left the direction of F open is gone. N71 takes F to be coherent with W. Owner card tap by Carl 2027-01-01 21:58:55Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMH8qZg5sPqmdCJJ4a5SBvsu), option \"Yes, both in one PR\" on \"Use coherence to shrink N71 and drop the roots of q from matter?\"." },
    { kind: "status", date: "2027-01-01", body: "\"What is chosen\" now says what axiom S1 supplies. Approved by the owner on a card in the swarm manager's session, 2027-01-01 (relayed), verbatim option \"A Approve all (Recommended)\". Bean qou-flv1. Lean for the operators: MathlibExt.Flip, MathlibExt.FillEmpty." },
    { kind: "status", date: "2026-12-29", body: "Owner card tap 14:48:12Z 2026-12-29 (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMLAHZ34crQpKMjpEsfWHfLe), verbatim \"N32, N71 and the stale text\": the weight clause leaves N71, since f = Q - B/2 with Q = T3 + Y fixes it within a generation. That F is separate and of rank two stays chosen. Record: docs/audits/2026-12-29-antiparticle-is-the-dual.md." },
    { kind: "status", date: "2026-12-27", body: "All six quarks carry F: owner card tap 2026-12-27 17:57Z, option \"Same label for all six\". Only the first generation calls the weight nuclear isospin; the strange quark has I3 = 0, as in the eightfold way." },
    { kind: "status", date: "2026-12-27", body: "Chosen, not derived (named choice N71). Owner ruling 2026-12-27 16:36Z, verbatim: \"should be different in model\"; definition approved on a card at 16:46Z, option \"Yes, open a draft PR\". The Lean checks that Q = I3 + B/2 equals T3 + Y for both handednesses and that the weak step moves I3 by one." },
    { kind: "caveat", date: "2026-12-27", body: "The labelled mass reads one word in colour and in F, which takes F to cross as V does; with the other direction, words not conjugate to their mirror, such as the meson word, could change. Not computed." },
  ],
});
