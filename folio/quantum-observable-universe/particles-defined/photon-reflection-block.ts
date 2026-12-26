import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-reflection-block",
  title: "A two-dimensional reflection block of H3 makes the vertex powers independent and forces the Borromean photon weights",
  lean: { ref: "qou:QOU.PhotonAssertions.borromean_weights_forced_of_rep" },
  uses: ["def:photon", "prop:photon-response-determines-q", "prop:two-photon-exponent-three"],
  tags: ["photon", "markov-trace", "representation", "borromean"],
  proofs: ["prf:photon-reflection-block"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster B). Covers PhotonAssertions. Matrices over a commutative ring with q a unit; this older module predates the no-Matrix rule. Sorry-free." },
  ],
});
