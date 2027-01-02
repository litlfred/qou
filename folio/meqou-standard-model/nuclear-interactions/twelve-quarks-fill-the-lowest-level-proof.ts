import { proof } from "../../schema/builders";

export default proof({
  label: "prf:twelve-quarks-fill-the-lowest-level",
  of: "prop:twelve-quarks-fill-the-lowest-level",
  title: "Proof: Twelve quarks fill the lowest level, as four nucleons do",
  uses: ["prop:twelve-quarks-fill-the-lowest-level"],
  lean: { ref: "qou:QOU.Nuclear.TwelveQuarkWignerPauliBinding.su4WeylDim_light_nuclei_and_shell_closure" },
});
