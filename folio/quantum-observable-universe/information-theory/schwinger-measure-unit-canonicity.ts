import { remark } from "../../schema/builders";

export default remark({
  label: "rem:schwinger-measure-unit-canonicity",
  title: "Schwinger measure unit: conjectural backing of the canonical unit",
  interprets: "def:schwinger-measure-unit",
  uses: ["def:schwinger-measure-unit", "conj:schwinger-measure-computational-time"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Split from def:schwinger-measure-unit (bean cldt, clarity-defn-tight, set 3): the moved text is unchanged apart from a one-line lead-in; the definition keeps its defining content and points here." },
  ],
});
