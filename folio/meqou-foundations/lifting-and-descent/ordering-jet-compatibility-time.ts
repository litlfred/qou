import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ordering-jet-compatibility-time",
  title: "The temporal ordering through the jet tower",
  interprets: "prop:ordering-jet-compatibility",
  tags: ["time", "physical-interpretation"],
  uses: ["prop:ordering-jet-compatibility", "def:categorical-time"],
});
