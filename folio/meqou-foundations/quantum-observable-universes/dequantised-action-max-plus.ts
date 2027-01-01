import { remark } from "../../schema/builders";

export default remark({
  label: "rem:dequantised-action-max-plus",
  title: "The dequantised action is a max-plus quantity",
  interprets: "def:dequantised-action",
  cites: ["lawvere1973", "viro2001", "baez-fong2018"],
  uses: ["def:dequantised-action", "lem:degree-max-plus-homomorphism"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Split from def:dequantised-action (bean cldt, clarity-defn-tight): the clearing-denominators argument, the closed-path reading, the Lawvere/Viro/Baez-Fong context and the positivity caveat, unchanged." },
  ],
});
