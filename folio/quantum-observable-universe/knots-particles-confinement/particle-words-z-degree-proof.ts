import { proof } from "../../schema/builders";

export default proof({
  label: "prf:particle-words-z-degree",
  of: "prop:particle-words-z-degree",
  title: "Proof of on the meson, lepton, electron and Borromean words the HOMFLY z-degree count equals the number of crossings, and it drops below it on non-homogeneous words",
  lean: { ref: "qou:QOU.StandardModel.CrossingEnergyTraceDegree.nonhomogeneous" },
  uses: ["prop:particle-words-z-degree"],
});
