import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-levi-scaled-flip-not-hecke",
  of: "prop:colour-levi-scaled-flip-not-hecke",
  title: "Proof of the aether's braiding does not make the Levi object a Hecke strand unless q squared is 1",
  lean: { ref: "qou:QOU.StandardModel.ColourLeviA2.not_leviColourGl3Braiding_of_symmetric_offBlock" },
  uses: ["prop:colour-levi-scaled-flip-not-hecke"],
});
