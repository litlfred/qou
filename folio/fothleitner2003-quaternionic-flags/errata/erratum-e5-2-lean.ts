import { remark } from "../../schema/builders";

export default remark({
  label: "rem:erratum-e5-2-lean",
  title: "Erratum E5.2, formalised",
  interprets: "rem:fl-embeddings-respect-withdrawn",
  uses: ["rem:fl-embeddings-respect-withdrawn"],
  lean: { ref: "fothleitner2003:FothLeitner2003.BruhatQuatrisson.lemma_5_5_false", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Lean-direct exit 0 with `-DautoImplicit=false -s 65536`; `#print axioms` shows only propext, Classical.choice, Quot.sound for `lemma_5_5_false`; the as-printed statement adds sorryAx, as the erratum pair requires." },
  ],
  tags: ["erratum", "lean"],
  cites: ["fothleitner2003"],
});
