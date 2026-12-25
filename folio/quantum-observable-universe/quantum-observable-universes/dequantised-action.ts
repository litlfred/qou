import { definition } from "../../schema/builders";

export default definition({
  label: "def:dequantised-action",
  title: "Dequantised action",
  uses: ["def:categorical-action"],
  defines: ["dequantised-action"],
  tags: ["least-action", "categorical-action", "tropical", "dequantisation", "enriched-category"],
});
