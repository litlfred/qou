import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:ns-obstruction",
  label: "rem:ns-obstruction-spectral-gap",
  title: "Algebraic reading: Hecke spectral-gap closure",
  uses: ["def:ns-obstruction", "meqou-standard-model:def:crossing-energy"],
});
