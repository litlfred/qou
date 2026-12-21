import { definition } from "../../schema/builders";

export default definition({
  label: "def:dequantised-action",
  title: "Dequantised action",
  uses: ["def:categorical-action", "lem:degree-max-plus-homomorphism"],
  defines: ["dequantised-action"],
  cites: ["lawvere1973", "viro2001", "baez-fong2018"],
  tags: ["least-action", "categorical-action", "tropical", "dequantisation", "enriched-category"],
});
