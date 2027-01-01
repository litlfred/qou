import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:prop:integer-stability",
  label: "rem:q-stability-ranges",
  title:
    "Stability of $n_{\\mathrm{pred}}$ under local variations in $q$",
  tags: [
    "stability",
    "substrate-parameter",
    "robustness",
    "light-nuclei",
  ],
  uses: ["meqou-standard-model:prop:integer-stability"],
});
