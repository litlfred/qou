import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hook-block-of-three-strands",
  of: "prop:hook-block-of-three-strands",
  title: "Proof that the (2,1) block is the algebra of all 2 × 2 matrices",
  uses: ["prop:hook-block-of-three-strands"],
  lean: { ref: "qou:QOU.EightfoldWay.HookBlock.hook_block_of_three_strands" },
});
