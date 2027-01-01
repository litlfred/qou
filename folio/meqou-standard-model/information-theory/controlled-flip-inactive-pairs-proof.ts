import { proof } from "../../schema/builders";

export default proof({
  label: "prf:controlled-flip-inactive-pairs",
  of: "prop:controlled-flip-inactive-pairs",
  title: "Proof that inactive pairs do not give a controlled flip",
  uses: ["prop:controlled-flip-inactive-pairs", "prop:flip-amplitude-and-part"],
  lean: { ref: "qou:QOU.InformationTheory.ExtraStrands.no_controlled_flip_inactive" },
});
