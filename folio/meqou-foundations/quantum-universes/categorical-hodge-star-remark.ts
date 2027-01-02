import { remark } from "../../schema/builders";

export default remark({
  label: "rem:categorical-hodge-star-remark",
  title: "The square of the categorical Hodge star",
  interprets: "def:categorical-hodge-star",
  uses: ["def:categorical-hodge-star", "prop:quantum-hodge-square"],
  tags: ["hodge-star"],
});
