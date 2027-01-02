import { remark } from "../../schema/builders";

export default remark({
  label: "rem:qz-bicompletion-properties",
  interprets: "def:qz-bicompletion",
  title:
    "Cyclotomic apex, conjectural mass element, and open questions for the $(q,z)$-bicompletion",
  tags: [
    "habiro-ring",
    "bicompletion",
    "cyclotomic-completion",
    "brane-tower",
    "colored-jones",
    "open-construction",
  ],
  uses: [
    "def:qz-bicompletion",
    "meqou-geometry-and-mass:def:habiro-ring",
    "def:z-habiro-ring",
    "def:hecke-mass-element",
    "prop:quantum-dilogarithm-not-z-habiro",
    "meqou-foundations:def:motivic-base-ring",
  ],
});
