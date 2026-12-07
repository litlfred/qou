import { remark } from "../../schema/builders";

export default remark({
  label: "rem:descent-cocycle-deviation-computation",
  title: "When the cocycle deviation recursion holds",
  uses: ["rem:descent-cocycle-deviation", "prop:descent-condition"],
});
