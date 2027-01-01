import { remark } from "../../schema/builders";

export default remark({
  label: "rem:strand-twist-datum-remark",
  title: "Properties of the per-strand framing datum and the hypercharge candidate",
  interprets: "def:strand-twist-datum",
  tags: ["framing", "hypercharge"],
  uses: [
    "meqou-foundations:rem:per-strand-framing-datum-properties",
    "meqou-foundations:def:writhe-character",
    "def:strand-twist-datum",
    "meqou-foundations:def:gauge-action-groupoid",
    "meqou-standard-model:def:coulomb-charge",
    "conj:sm-hypercharge-invariant",
  ],
  cites: ["habiro2000", "bilson-thompson2005", "bilsonthompson2007", "baez-huerta2010"],
});
