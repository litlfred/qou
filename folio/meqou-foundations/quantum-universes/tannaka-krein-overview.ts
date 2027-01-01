import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:quantum-universe",
  label: "rem:tannaka-krein-overview",
  cites: [
    "deligne1990",
    "doplicher-roberts1990",
    "jimbo1986",
    "tannaka1939",
    "ulbrich1990",
    "woronowicz1988",
  ],
  title: "Tannaka–Krein duality and the fibre functor",
  uses: ["def:quantum-universe", "def:quantum-universe-model", "prop:transcription-naturality-tannakian-comparison"],
  tags: ["tannaka-krein", "reconstruction"],
});
