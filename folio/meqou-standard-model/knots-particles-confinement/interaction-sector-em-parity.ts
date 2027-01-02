import { remark } from "../../schema/builders";

export default remark({
  label: "rem:interaction-sector-em-parity",
  title: "The electromagnetic sector admits no pure bar parity",
  interprets: "def:interaction-sector-taxonomy",
  uses: ["def:interaction-sector-taxonomy"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Split from def:interaction-sector-taxonomy (bean cldt, clarity-defn-tight, set 3): the moved text is unchanged apart from a one-line lead-in; the definition keeps its defining content and points here." },
  ],
});
