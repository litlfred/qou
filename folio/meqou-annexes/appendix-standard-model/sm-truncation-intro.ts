import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:sm-truncation",
  uses: [
    "meqou-foundations:prop:levi-grading-fermat-cubic",
    "meqou-foundations:prop:exclusion-channel-exterior-square",
    "meqou-foundations:prop:odd-rank-exterior-chirality",
    "meqou-foundations:prop:skew-primitive-coproduct-braid-commutation",
    "meqou-foundations:prop:rank-three-octonion-and-jimbo-three-strand-commutation",
    "meqou-foundations:prop:three-strand-sl3-schur-weyl-commutant",
    "meqou-foundations:prop:ocneanu-trace-level-three-row-cap",
    "meqou-foundations:prop:product-of-hecke-crossings-is-cubic",
    "meqou-foundations:prop:hecke-algebra-of-complete-flags",
    "meqou-foundations:prop:three-strand-hecke-at-two-fano-flags",
    "meqou-foundations:prop:two-strand-hecke-exclusion-and-symmetric-channels",
    "meqou-foundations:prop:two-row-markov-trace-weights-both-channels",
    "meqou-geometry-and-mass:prop:bring-five-strand-count",
    "meqou-geometry-and-mass:prop:bring-orientation-twist-flips-levi-grading",
    "meqou-geometry-and-mass:prop:s5-unit-characters-factor-through-sign",
    "meqou-geometry-and-mass:prop:levi-grading-sign-is-bring-orientation",
  ],
  meta: { position: "opening" },
});
