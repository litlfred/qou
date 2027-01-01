import { conjecture } from "../../schema/builders";

/**
 * Preregistered on the owner card of 2026-12-27, "Preregister the CVC reading" (bean qou-cds1).
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:qbeta-cvc-ward-reading",
  title: "CVC Ward reading of the nucleon mass split",
  lean: { ref: "qou:QOU.Nuclear.CVCWard.CVCWardReading" },
  tags: ["beta-decay"],
  uses: ["conj:decay-energy-scale"],
  cites: ["gonzalez-alonso-martin-camalich2014", "kaiser2001", "gasser-rusetsky-scimemi2003", "ward1950", "takahashi1957"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Owner card 2026-12-27 \"Preregister the CVC reading\", after both papers were ingested and read (library/arxiv-1309.4434v1, library/arxiv-nucl-th-0105043v1). Audit docs/audits/2026-12-27-cds1-literature-pass-2.md. Lean: QOU/Nuclear/CVCWardReading.lean (class CVCWardReading; split_eq_of_cvcWardReading, qbeta_eq_of_cvcWardReading)." },
    { kind: "status", date: "2026-12-27", body: "Tracked by bean qou-cds1: what proves, refutes or supersedes this conjecture." },
  ],
});
