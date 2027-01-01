import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:sm-truncation",
  uses: [
    "meqou-foundations:prop:levi-grading-fermat-cubic",
    "meqou-foundations:prop:exclusion-channel-exterior-square",
    "meqou-foundations:prop:odd-rank-exterior-chirality",
    "meqou-geometry-and-mass:prop:bring-five-strand-count",
    "meqou-geometry-and-mass:prop:bring-orientation-twist-flips-levi-grading",
    "meqou-geometry-and-mass:prop:s5-unit-characters-factor-through-sign",
    "meqou-geometry-and-mass:prop:levi-grading-sign-is-bring-orientation",
  ],
  meta: { position: "opening" },
});
