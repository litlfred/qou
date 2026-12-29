import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-word-length-functional",
  title: "Proof of the word-length functional under reduction",
  of: "prop:hecke-word-length-functional",
  uses: [
    "prop:hecke-word-length-functional",
    "def:hecke-normal-form",
    "prop:nuclear-groebner-reduction",
    "unital-groebner-bases:thm:ugb-main",
  ],
  cites: ["bergman1978"],
  lean: { ref: "qou:QOU.MassTheory.Archimedean.energyPathChange_completePath" },
});
