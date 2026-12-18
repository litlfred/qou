import { remark } from "../../schema/builders";

export default remark({
  label: "rem:atom-word-remark",
  title: "The atom word is an algebraic object; its branch links are topological",
  interprets: "def:atom-word",
  tags: ["atom", "knot"],
  uses: [
    "def:atom-word",
  ],
});
