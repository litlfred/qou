import { remark } from "../../schema/builders";

export default remark({
  label: "rem:integral-shuffle-lie-denominators",
  title: "Exponentials of Lie series have denominators",
  interprets: "prop:integral-shuffle-character-trivial",
  uses: ["prop:integral-shuffle-character-trivial"],
  tags: ["shuffle-algebra", "lie-series", "integrality"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Moved here from the closing sentence of prop:integral-shuffle-character-trivial, which stated it with no proof, Lean or citation (re-review 2026-12-26, owner standing rule 2026-12-11 case 3). The step from part 3 is proved in the text; the input, Ree's theorem (R. Ree, Lie elements and an algebra associated with shuffles, Ann. of Math. 68 (1958)), is named but not yet in the bibliography: its locator was not checked (no access from the authoring container). Tracking: qou-7rq3." },
  ],
});
