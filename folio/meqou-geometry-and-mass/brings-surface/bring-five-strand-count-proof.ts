import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-five-strand-count",
  of: "prop:bring-five-strand-count",
  title: "Proof: Five strands from Bring's S₅ symmetry",
  uses: ["prop:bring-five-strand-count"],
  lean: {
    ref: "qou:QOU.StandardModel.StrandCount.strandCount_eq_five",
  },
});
