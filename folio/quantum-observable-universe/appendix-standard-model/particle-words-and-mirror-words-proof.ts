import { proof } from "../../schema/builders";

export default proof({
  label: "prf:particle-words-and-mirror-words",
  of: "prop:particle-words-and-mirror-words",
  title: "Proof of on the two-dimensional Hecke block the electron word equals its mirror word, while the muon and tau words are not conjugate to theirs",
  lean: { ref: "qou:QOU.StandardModel.ParticleSelfDuality.electron_eq_mirror" },
  uses: ["prop:particle-words-and-mirror-words"],
});
