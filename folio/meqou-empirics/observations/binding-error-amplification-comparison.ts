import { remark } from "../../schema/builders";

export default remark({
  label: "rem:binding-error-amplification-comparison",
  interprets: "meqou-standard-model:prop:binding-error-amplification",
  title: "Comparison of the binding error amplification with measurement",
  uses: ["meqou-standard-model:prop:binding-error-amplification"],
});
