import { remark } from "../../schema/builders";

export default remark({
  label: "rem:neutrino-neutrality",
  title: "Why the neutrino is neutral",
  interprets: "def:neutrino-knot",
  uses: ["def:neutrino-knot", "meqou-annexes:prop:neutral-lepton-fixes-charges"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Split from def:neutrino-knot (bean cldt, clarity-defn-tight, set 3): the moved text is unchanged apart from a one-line lead-in; the definition keeps its defining content and points here." },
  ],
});
