import { remark } from "../../schema/builders";

export default remark({
  label: "rem:surreal-rate-calculus-setup",
  title:
    "Surreal rate calculus — infinitesimal setup and classical-limit rate table",
  interprets: "meqou-geometry-and-mass:prop:surreal-asymptotic-rate-calculus",
  uses: [
    "meqou-geometry-and-mass:prop:surreal-asymptotic-rate-calculus",
    "meqou-foundations:def:reeb-epsilon",
    "meqou-foundations:def:q-from-epsilon",
    "meqou-foundations:thm:quantum-gap-collapse",
  ],
  tags: [
    "surreal",
    "reeb-infinitesimal",
    "rate-table",
    "classical-limit",
    "appendix",
  ],
});
