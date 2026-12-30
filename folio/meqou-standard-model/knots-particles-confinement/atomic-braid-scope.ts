import { remark } from "../../schema/builders";

export default remark({
  label: "rem:atomic-braid-scope",
  title: "Atomic braid: cost of the ground-state ordering, and the nuclear core",
  interprets: "def:atomic-braid",
  uses: ["def:atomic-braid", "meqou-annexes:prose:notation-collisions"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Split from def:atomic-braid (bean cldt, clarity-defn-tight, set 3): the moved text is unchanged apart from a one-line lead-in; the definition keeps its defining content and points here." },
  ],
});
