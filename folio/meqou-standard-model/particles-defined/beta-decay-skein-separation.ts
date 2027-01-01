import { remark } from "../../schema/builders";

export default remark({
  label: "rem:beta-decay-skein-separation",
  title: "Beta decay: the weak vertex is not a nucleon word",
  interprets: "def:beta-decay-skein",
  uses: ["def:beta-decay-skein", "meqou-empirics:prop:gamma-gamma-generates-particles"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Split from def:beta-decay-skein (bean cldt, clarity-defn-tight, set 3): the moved text is unchanged apart from a one-line lead-in; the definition keeps its defining content and points here." },
  ],
});
