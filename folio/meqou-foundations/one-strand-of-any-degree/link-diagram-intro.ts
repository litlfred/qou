import { prose } from "../../schema/builders";

export default prose({
  label: "prose:link-diagram-intro",
  title: "From a link diagram to Nahm's equation",
  uses: ["thm:crossing-is-a-phase-times-five-tiles", "prop:one-quantum-gives-five-tiles", "thm:region-equations-of-a-link-diagram", "thm:links-from-braid-words"],
  cites: ["nahm2007", "calegari-garoufalidis-zagier2017"],
});
