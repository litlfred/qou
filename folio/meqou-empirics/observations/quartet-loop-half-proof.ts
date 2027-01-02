import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quartet-loop-half",
  title: "Proof that the closed-loop increment is at most one half",
  uses: ["prop:quartet-loop-half"],
  lean: { ref: "qou:QOU.Nuclear.QuartetLoopHalf.loop_increment_le_half" },
});
