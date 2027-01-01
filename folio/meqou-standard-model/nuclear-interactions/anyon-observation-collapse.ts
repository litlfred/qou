import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:prop:hecke-one-dimensional-exchange-channels",
  label: "rem:anyon-observation-collapse",
  title:
    "Anyon ladder: generic $q$ ↔ root-of-unity ↔ $q \\to 1$",
  uses: [
    "conj:root-of-unity-mtc-truncation",
    "meqou-foundations:prop:hecke-one-dimensional-exchange-channels",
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
