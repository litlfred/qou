import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:infinitesimal-observability",
  title:
    "Infinitesimal observability: $\\mathrm{Hom}(\\mathbf{1}, \\mathrm{Ad}(A)) \\leq \\varepsilon$",
  lean: { ref: "qou:QOU.AppendixSurreals.InfinitesimalObservability", validation: "stub" },
  tags: [
    "tier:P",
    "surreal-numbers",
    "observability",
    "adjoint-cohomology",
    "infinitesimal",
    "axiom-relaxation",
    "open-problem",
  ],
  foreshadows: ["def:standard-part-functor"],
  uses: ["conj:archimedean-stpart"],
  cites: ["robinson1966"],
  authorNotes: [
    {
      kind: "deprecated",
      date: "2026-11-28",
      body:
        "**Audit 2026-11-28 (chunk S): false as stated.** A natural-number dimension with $\\dim \\le \\varepsilon < 1$ is $0$, so the relaxed axiom equals the strict one (Lean `QOU.ConjectureAudit.ChunkS.natCast_le_infinitesimal_eq_zero`). Under the norm reading, a non-zero $\\mathbf{No}$-subspace containing $\\xi$ contains $\\omega\\xi$, of norm $1$. Kept as a record; see docs/audits/2026-11-28-conjecture-audit-S.md.",
    },
    {
      kind: "status",
      body: "**Open** — the same construction-vs-tautology question as for\n[infinitesimal Frobenius](#conj:infinitesimal-frobenius). A\nworked example would resolve it; a Hochschild-cohomology\nobstruction theorem would refute it.",
    },
  ],
});
