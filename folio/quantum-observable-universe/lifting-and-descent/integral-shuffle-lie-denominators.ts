import { remark } from "../../schema/builders";

export default remark({
  label: "rem:integral-shuffle-lie-denominators",
  title: "Exponentials of Lie series have denominators",
  interprets: "prop:integral-shuffle-character-trivial",
  uses: ["prop:integral-shuffle-character-trivial", "prop:exponential-of-lie-series", "prop:lie-series-and-shuffles"],
  tags: ["shuffle-algebra", "lie-series", "integrality"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Moved here from the closing sentence of prop:integral-shuffle-character-trivial, which stated it with no proof, Lean or citation (re-review 2026-12-26, owner standing rule 2026-12-11 case 3). The step from part 3 is proved in the text; the input, Ree's theorem (R. Ree, Lie elements and an algebra associated with shuffles, Ann. of Math. 68 (1958)), is named but not yet in the bibliography: its locator was not checked (no access from the authoring container). Tracking: qou-7rq3." },
    { kind: "note", date: "2026-12-26", body: "Added ree1958 to the bibliography (metadata and DOI 10.2307/1970243 verified 2026-12-26 via OpenAlex and doi.org) and to cites[]; this closes the citation half of qou-7rq3. The Lean-formalisation half of qou-7rq3 stays open." },
    { kind: "note", date: "2026-12-27", body: "The Lean half of qou-7rq3 is done: the claim is now prop:exponential-of-lie-series, and Ree's theorem is prop:lie-series-and-shuffles, which carries the citation." },
  ],
});
