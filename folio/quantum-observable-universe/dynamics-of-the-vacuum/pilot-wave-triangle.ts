import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pilot-wave-triangle",
  title: "The wave and its conjugate are two sides of one pair",
  tags: ["category-theory", "ribbon", "pilot-wave", "cup", "cap"],
  lean: { ref: "qou:MathlibExt.PilotWave.triangle_statement", validation: "not_checked" },
  uses: ["def:pilot-wave", "def:categorical-time"],
  proofs: ["prf:pilot-wave-triangle"],
});
