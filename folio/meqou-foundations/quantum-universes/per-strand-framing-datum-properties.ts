import { remark } from "../../schema/builders";

export default remark({
  label: "rem:per-strand-framing-datum-properties",
  renamedFrom: ["rem:strand-twist-datum-remark"],
  title: "Horizontal orbit invariance, bar parity, and total-twist factorization of the framing datum",
  interprets: "def:per-strand-framing-datum",
  uses: [
    "def:per-strand-framing-datum",
    "def:gauge-action-groupoid",
    "def:writhe-character",
    "prop:framed-braid-levi-grading-invariant",
  ],
  cites: ["habiro2000", "bilson-thompson2005", "bilsonthompson2007", "baez-huerta2010"],
  tags: ["framing", "writhe-character", "levi-grading"],
});
