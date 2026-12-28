import { remark } from "../../schema/builders";

export default remark({
  label: "rem:breit-wheeler-positron-amplitude",
  title: "Breit--Wheeler: the positron word reads what the electron word reads",
  interprets: "def:breit-wheeler-pair-production",
  cites: ["kazhdan-lusztig1979"],
  uses: ["def:breit-wheeler-pair-production", "prop:electron-reads-photon-pair", "prop:pair-total-charge"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Split from def:breit-wheeler-pair-production (bean cldt, clarity-defn-tight, set 3): the moved text is unchanged apart from a one-line lead-in; the definition keeps its defining content and points here." },
  ],
});
