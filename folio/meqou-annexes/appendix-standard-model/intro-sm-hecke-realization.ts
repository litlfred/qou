import { prose } from "../../schema/builders";

export default prose({
  label: "prose:intro-sm-hecke-realization",
  uses: [
    "meqou-foundations:prop:levi-grading-fermat-cubic",
    "meqou-foundations:conj:groupoid-hecke-realization",
    "meqou-foundations:prop:hecke-braid-three-faithful",
    "meqou-foundations:rem:hecke-image-of-braid-words-scope",
    "meqou-foundations:prop:plaquette-tiling-area-law-creutz-ratio",
  ],
});
