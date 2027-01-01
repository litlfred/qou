import { remark } from "../../schema/builders";

export default remark({
  label: "rem:calculus-up-to-epsilon",
  title:
    "Calculus survives up to $\\varepsilon$: derivatives, integrals, limits",
  tags: [
    "surreal-numbers",
    "calculus",
    "jackson-derivative",
    "standard-part",
    "nonstandard-analysis",
    "infinitesimal",
  ],
  interprets: "meqou-foundations:def:classical-limit-functor",
  uses: ["meqou-foundations:def:q-step", "meqou-foundations:def:classical-limit-functor", "meqou-foundations:def:aether-parameter"],
  cites: [
    "berarducci-mantova2018",
    "kuhlmann-matusinski-2012",
    "robinson1966",
    "alling1987",
  ],
});
