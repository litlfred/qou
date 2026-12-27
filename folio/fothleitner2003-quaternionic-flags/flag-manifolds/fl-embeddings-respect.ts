import { remark } from "../../schema/builders";

export default remark({
  label: "rem:fl-embeddings-respect-withdrawn",
  title: "Lemma 5.5 (withdrawn)",
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "False for n >= 3 (erratum E5.2, accepted by the author 2026-12-18). Counterexample in Lean, for every n >= 3 and every pair of rows: `lemma_5_5_false`; see `rem:erratum-e5-2-lean`." },
  ],
  lean: { ref: "fothleitner2003:FothLeitner2003.BruhatQuatrisson.lemma_5_5_false", validation: "leanok" },
  uses: ["fl-embeddings", "fl-hp1-kappa", "fl-flag-lambda"],
  cites: ["fothleitner2003"],
});
