import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-haar-degree-three",
  of: "prop:colour-haar-degree-three",
  title: "Proof of the degree-three Haar projector of O_q(SL₃) from the three-strand q-antisymmetriser",
  lean: { ref: "qou:QOU.StandardModel.ColourHaarDegreeThree.balanced_trace_haarProj" },
  uses: ["prop:colour-haar-degree-three"],
});
