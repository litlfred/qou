import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bsd-surreal-bound",
  title: "Surreal $\\omega$-order heuristic for Birch and Swinnerton-Dyer, and why it is not a proof",
  interprets: "conj:q-birch-swinnerton-dyer",
  uses: [
    "conj:q-birch-swinnerton-dyer",
    "rem:rh-surreal-bound",
    "meqou-foundations:def:reeb-epsilon",
    "meqou-foundations:def:q-from-epsilon",
    "meqou-geometry-and-mass:prop:surreal-asymptotic-rate-calculus",
    "meqou-geometry-and-mass:lem:nonarchimedean-reeb-squeeze",
    "meqou-annexes:rem:conway-normal-form",
    "meqou-annexes:rem:calculus-up-to-epsilon",
    "meqou-foundations:rem:adelic-tate-squeeze",
  ],
  cites: ["conway1976", "tate1974"],
  tags: ["surreal", "birch-swinnerton-dyer", "heuristic"],
});
