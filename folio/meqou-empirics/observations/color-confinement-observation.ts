import { remark } from "../../schema/builders";

export default remark({
  label: "rem:color-confinement-observation",
  title:
    "Color confinement as $q$-chromaticity: the Feynman negativity constraint",
  interprets: "meqou-standard-model:rem:q-chromaticity",
  tags: [
    "color",
    "confinement",
    "chromaticity",
    "observation",
    "QCD",
    "skein",
    "negativity",
  ],
  uses: ["meqou-standard-model:rem:q-chromaticity", "meqou-standard-model:prop:em-coupling-projection"],
  cites: ["feynman1963"],
});
