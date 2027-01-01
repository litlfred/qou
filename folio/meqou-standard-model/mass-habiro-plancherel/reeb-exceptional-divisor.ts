import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:exceptional-divisor",
  label: "rem:reeb-exceptional-divisor",
  title: "Reeb vector field on the exceptional divisor",
  uses: [
    "meqou-foundations:def:reeb-time-loop",
    "meqou-foundations:def:categorical-time",
    "meqou-foundations:ex:q-reeb-flow",
    "meqou-geometry-and-mass:rem:brings-smoothness",
    "meqou-foundations:rem:heisenberg-commutator",
    "meqou-foundations:conj:vertex-is-exceptional-divisor",
  ],
});
