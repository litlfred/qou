import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:thm:gauge-conformal-invariance",
  label: "rem:gauge-conformal-invariance-interpretation",
  title: "Observational signature of the conformal emission shift",
  uses: ["meqou-standard-model:thm:gauge-conformal-invariance"],
  cites: ["penrose2010", "matthee2024", "greene2024"],
  tags: ["conformal-shift", "emission-gaps", "jwst", "little-red-dots"],
});
