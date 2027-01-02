import { remark } from "../../schema/builders";

/**
 * Preregistered as a conjecture on the owner card of 2026-12-27, "Preregister the CVC reading"
 * (bean qou-cds1). A reading since the owner card of 2027-01-02, "Both pages, one PR".
 */
export default remark({
  label: "rem:qbeta-cvc-ward-reading",
  renamedFrom: ["conj:qbeta-cvc-ward-reading"],
  title: "CVC Ward reading of the nucleon mass split",
  interprets: "def:decay-energy-scale",
  lean: { ref: "qou:QOU.Nuclear.CVCWard.exists_cvcWardReading_iff" },
  tags: ["beta-decay"],
  uses: ["def:decay-energy-scale"],
  cites: ["gonzalez-alonso-martin-camalich2014", "kaiser2001", "gasser-rusetsky-scimemi2003", "ward1950", "takahashi1957"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Was conj:qbeta-cvc-ward-reading. With both factors free, the existence statement is equivalent to the split being positive (`exists_cvcWardReading_iff`, `exists_cvcWardReading` in QOU/Nuclear/CVCWardReading.lean), so it is a reading, not a conjecture (one-rule ruling of 2027-01-01). Owner card 2027-01-02, \"Both pages, one PR\". Old text in fsh-guts retired-blocks/one-rule-2027-01-02-nuclear-interactions. Audit docs/audits/2027-01-02-nuclear-open-conjectures.md. No number changed." },
    { kind: "note", date: "2026-12-27", body: "Owner card 2026-12-27 \"Preregister the CVC reading\", after both papers were ingested and read (library/arxiv-1309.4434v1, library/arxiv-nucl-th-0105043v1). Audit docs/audits/2026-12-27-cds1-literature-pass-2.md. Lean: QOU/Nuclear/CVCWardReading.lean (class CVCWardReading; split_eq_of_cvcWardReading, qbeta_eq_of_cvcWardReading)." },
  ],
});
