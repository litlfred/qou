import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:exchange-statistics-at-one",
  label: "rem:anyon-observation-collapse",
  title:
    "Anyon ladder: generic $q$ ↔ root-of-unity ↔ $q \\to 1$",
  uses: [
    "conj:root-of-unity-mtc-truncation",
    "prop:exchange-statistics-at-one",
  ],
  tags: [
    "anyon",
    "ladder",
    "modular-tensor-category",
    "classical-limit",
    "observation-frame",
    "synthesis",
  ],
});
