import { definition } from "../../schema/builders";

export default definition({
  label: "def:chern-character",
  title: "The Chern character of a quantum universe",
  lean: { ref: "qou:QOU.GrothendieckChern.chernCharacter", validation: "not_checked" },
  uses: ["def:quantum-universe-model", "def:grothendieck-group-of-a-qou", "def:hochschild-homology", "def:rigid-monoidal-category"],
  defines: ["chern-character"],
  foreshadows: ["ex:su2-characters-and-quantum-dimension"],
  cites: ["bghl-2017", "loday-1998"],
  tags: ["chern-character", "hochschild-homology", "grothendieck-group", "quantum-dimension", "trace"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Introduced by the 2026-09-15 explicit-layer selection (owner option B) and updated under Owner Ruling 2026-11-19 (`qou-ig2d`): this is the `K_0 → HH_0 → R` layer through which `dim_q` factors. In `lean/QOU/Core/GrothendieckChern.lean`, `QOU.GrothendieckChern.chernCharacter`, `evDimQ`, and `dimQK0_eq_evDimQ_chernCharacter` prove `dim_q = ev ∘ ch` sorry-free over any `[CommRing R]` for any `W : SemisimpleBlockData U`.",
    },
  ],
});
