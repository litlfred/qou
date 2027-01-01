import { prose } from "../../schema/builders";

export default prose({
  label: "sec:q-gl-intro-prose",
  title: "Introduction to $q$-Geometric Langlands",
  uses: [
    "meqou-foundations:prop:categorical-dq-squared",
    "meqou-foundations:rem:kummer-filtration-obstruction",
    "meqou-foundations:rem:fibre-functor-rigidity",
  ],
  cites: ["arinkin-gaitsgory2015", "gaitsgory-raskin2024-glc1", "frenkel2007", "aganagic2018", "leitner2026"],
});
