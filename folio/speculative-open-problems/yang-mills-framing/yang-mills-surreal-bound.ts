import { remark } from "../../schema/builders";

export default remark({
  label: "rem:yang-mills-surreal-bound",
  title: "Surreal-order relabelling of the crossing-energy gap, and why it does not prove a Yang--Mills mass gap",
  interprets: "conj:yang-mills-mass-gap",
  uses: [
    "conj:yang-mills-mass-gap",
    "meqou-foundations:def:reeb-epsilon",
    "meqou-foundations:def:q-from-epsilon",
    "meqou-foundations:thm:quantum-gap-collapse",
    "meqou-geometry-and-mass:prop:surreal-asymptotic-rate-calculus",
    "meqou-geometry-and-mass:lem:nonarchimedean-reeb-squeeze",
    "meqou-annexes:rem:conway-normal-form",
    "meqou-annexes:rem:calculus-up-to-epsilon",
  ],
  cites: ["conway1976", "jaffe2006"],
  tags: ["surreal", "yang-mills", "mass-gap", "heuristic"],
});
