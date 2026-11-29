import { remark } from "../../schema/builders";

export default remark({
  label: "rem:binding-error-amplification-comparison",
  interprets: "prop:binding-error-amplification",
  title: "Comparison of the binding error amplification with measurement",
  uses: ["prop:binding-error-amplification"],
});
