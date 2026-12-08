import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:photon-stopping-depth",
  lean: { ref: "qou:QOU.StandardModel.PhotonStoppingDepthConjecture.PhotonStoppingDepthConj" },
  title: "The photon stopping depth is $\\lfloor n^2/4 \\rfloor$",
  uses: ["prop:photon-filtration-depth-bounds"],
  tags: ["photon", "hecke-algebra", "filtration", "open-problem", "conjectural-framing"],
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Open conjecture; tracked by bean qou-80x0 (exact L(n) beyond n = 6, Lean lower bound)." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: OK (reasonable), UNFORMALIZED. Both proved bounds are n²/4 + O(n), gap ≈ n/4; computed equality n = 3..6; n = 2 holds (F₁ = H₂). L(n) is independent of the Hecke normalisation (F₁ is scale invariant). Now stated as `QOU.StandardModel.PhotonStoppingDepthConjecture.PhotonStoppingDepthConj` (named Prop over the qou Hecke algebra, no instance); the .md carries the matching \"Lean statement.\" paragraph.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "status",
      date: "2026-11-25",
      body: "Evidence: exact modular rank in $H_n(q)$ for $n = 3, 4, 5, 6$ gives $L(n) = 2, 4, 6, 9 = \\lfloor n^2/4 \\rfloor$ (two primes, random $q$; full rank certified, non-fullness one step earlier probabilistic). $L(3) = 2$ is proved in Lean. Pre-registered as P14/P15 in the audit §12.0 before computing.",
    },
  ],
});
