import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:graded-baer-star-Hq",
  title:
    "Graded Baer-* on $\\mathcal{H}_q$ across the depth filtration",
  lean: { ref: "qou:BraidKnotOctonion.GradedBaerStarHq", validation: "stub" },
  cites: ["bloch2000", "kontsevich1995"],
  tags: [
    "tier:S",
    "graded-baer-star",
    "graded-mikusinski",
    "depth-filtration",
    "explicit-witnesses",
    "bar-involution",
    "open-problem",
  ],
  uses: [
    "def:frobenius-hopf-aether",
    "conj:gb-depth-period-correspondence",
    "prop:hecke-baer-star-generic",
  ],
  authorNotes: [
    {
      kind: "deprecated",
      date: "2026-11-28",
      body:
        "**Audit 2026-11-28 (chunk S): the projection system is inconsistent.** With $G^{(0)} \\subseteq G^{(1)}$, $\\sum_i p_0^{(i)} = \\mathrm{id}$ on $G^{(0)}$, $\\sum_j p_1^{(j)} = \\mathrm{id}$ on $G^{(1)}$ and $p_0^{(i)}p_1^{(j)} = 0$, every $x \\in G^{(0)}$ is $0$ (Lean `QOU.ConjectureAudit.ChunkS.orthogonal_projection_systems_degenerate`); the block says $G^{(0)}$ is a field. The per-piece Baer-* claim can be kept separately. See docs/audits/2026-11-28-conjecture-audit-S.md.",
    },
    {
      kind: "status",
      body: "**Open at depth $\\geq 3$**, conditional on\n[`conj:gb-depth-period-correspondence`](#conj:gb-depth-period-correspondence).\nThe depth-2 case follows from\n[`prop:hecke-baer-star-generic`](#prop:hecke-baer-star-generic)\nand the Schur–Weyl identification of $\\mathrm{Li}_2^q$ values\nwith Markov-trace cell pairings.\n\n**Discharge target.** Construct an explicit projection-generation\nalgorithm at depth 3 using $\\mathrm{Li}_3^q$-Hodge theory\n(Beilinson–Levin polylogs, motivic complexes). The\nGaroufalidis–Lê 3D-index machinery is a candidate technical input.",
    },
  ],
});
