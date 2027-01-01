import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:hadron",
  label: "rem:knot-factorization",
  title: "Knot factorization through tensor powers of $V$",
  uses: [
    "def:hadron",
    "meqou-foundations:prop:pawlowski-leitner-basis",
  ],
  tags: ["knot", "factorization", "vector", "tensor-generation"],
});
