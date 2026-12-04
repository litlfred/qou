import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:root-of-unity-mtc-truncation",
  title:
    "At $q = e^{2\\pi i / k}$, the KLR algebra truncates to a Modular Tensor Category of non-abelian anyons",
  lean: { ref: "qou:QOU.BraidsAndKnots.RootOfUnityMTCTruncation", validation: "stub" },
  uses: [
    "conj:hecke-anyonic-aether",
    "conj:crystal-graph-realization",
  ],
  cites: [
    "kitaev2006",
    "nayak2008",
    "bakalovkirillov2001",
    "khovanovlauda2009",
    "kashiwara1991",
  ],
  tags: [
    "tier:S",
    "anyon",
    "modular-tensor-category",
    "non-abelian-anyon",
    "root-of-unity",
    "klr",
    "crystal-truncation",
  ],
  authorNotes: [
    { kind: "deprecated", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: FALSE (as stated). Simple H_n(q)-modules at q of order e are labelled by e-restricted partitions (Dipper–James), not by partitions with at most k−1 columns: n = 4, k = 2 gives 2 simples ((1⁴), (2,1,1)) against 1 partition. Module categories of cyclotomic KLR algebras are not modular tensor categories; Bakalov–Kirillov's MTCs come from quantum-group tilting modules modulo negligibles.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
  ],
});
