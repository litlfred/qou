import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:particle-words-and-mirror-words",
  title: "On the two-dimensional Hecke block the electron word equals its mirror word, while the muon and tau words are not conjugate to theirs",
  lean: { ref: "qou:QOU.StandardModel.ParticleSelfDuality.muon_tau_not_conj" },
  uses: ["def:mass-identity"],
  tags: ["antiparticles", "mirror", "hecke-algebra", "leptons"],
  proofs: ["prf:particle-words-and-mirror-words"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers ParticleSelfDuality. Commutative ring for parts 1, 2 and 4; strictly ordered commutative ring for part 3. The assignment of words to particles is a corpus ansatz. Sorry-free, no measured value." },
  ],
});
