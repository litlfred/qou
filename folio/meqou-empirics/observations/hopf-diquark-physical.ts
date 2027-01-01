import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hopf-diquark-physical",
  title: "Borromean contrast and the CFL flavor-antisymmetric channel",
  interprets: "meqou-standard-model:def:hopf-diquark",
  tags: [
    "diquark",
    "hopf",
    "cooper-pair",
    "color-superconductivity",
    "borromean",
  ],
  uses: ["meqou-standard-model:def:hopf-diquark", "meqou-standard-model:def:borromean-quark"],
});
