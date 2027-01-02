import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:prop:wenzl-markov-trace-weights",
  label: "rem:y-lambda-closed-form-agreement",
  title: "Agreement of the two closed forms for $y_\\lambda$",
  uses: ["meqou-foundations:prop:wenzl-markov-trace-weights"],
});
