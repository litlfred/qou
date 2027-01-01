import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-geometry-and-mass:def:boltzmann-constant",
  label: "rem:gas-constant-derivation",
  title: "Gas constant from $q$ and the Borromean volume",
  tags: [
    "gas-constant",
    "avogadro",
    "borromean-volume",
    "carbon-12",
    "fundamental-constants",
  ],
  uses: ["meqou-geometry-and-mass:def:boltzmann-constant"],
});
