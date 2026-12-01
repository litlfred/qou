import { remark } from "../../schema/builders";

export default remark({
  label: "rem:gluon-model-comparison",
  title: "Gluon models: $B_3$ encodes Hopf links",
  tags: [
    "archimedean-bridge","gluon", "hopf-link", "borromean", "nucleon-nf", "appendix"],
  uses: ["rem:hecke-operations", "sec:introduction-named-choices"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Colour-block paragraph added per owner ruling 2026-12-01, verbatim \"Adopt (3,1) (Rec.)\" (principle: the octet is visible to the mass trace; named choice N28). Evidence: PR #10772, docs/audits/2026-12-01-gluon-psi-breaker.md; Lean computations/probes/mtower/gluon_psi_breaker.lean (S_kills_antisym, psiS_kills_sym); exact block images at q = 2 in gluon_psi_breaker_probe.out.txt. That the ≥3-row blocks lie in the ideal of the antisymmetriser is cited, not Lean." },
  ],
  interprets: "conj:borromean-quark",
});
