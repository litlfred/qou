import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-singlet-framing-phase",
  of: "prop:colour-singlet-framing-phase",
  title: "Proof of on three colour strands the singlet framing phase is exactly 1, while the octet and decuplet phases are not CP-even",
  lean: { ref: "qou:QOU.StandardModel.ColourSingletFraming.framing_phases" },
  uses: ["prop:colour-singlet-framing-phase"],
});
