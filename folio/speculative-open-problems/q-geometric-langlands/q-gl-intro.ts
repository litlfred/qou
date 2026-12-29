import { prose } from "../../schema/builders";

export default prose({
  label: "sec:q-gl-intro-prose",
  title: "Introduction to $q$-Geometric Langlands",
  uses: [
    "quantum-observable-universe:prop:categorical-dq-squared",
    "quantum-observable-universe:rem:kummer-filtration-obstruction",
    "quantum-observable-universe:rem:fibre-functor-rigidity",
  ],
  cites: ["arinkin-gaitsgory2015", "gaitsgory-raskin2024-glc1", "frenkel2007", "aganagic2018", "leitner2026"],
});
