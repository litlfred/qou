import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jackson-depth-baer-star",
  renamedFrom: ["conj:graded-baer-star-Hq"],
  title:
    "Baer-* at every Jackson depth, with only the trivial projections",
  lean: { ref: "qou:QOU.StochasticMechanics.JacksonDepthBaerStar.jackson_depth_baer_star" },
  cites: ["bloch2000", "kontsevich1995"],
  tags: [
    "tier:S",
    "graded-baer-star",
    "graded-mikusinski",
    "depth-filtration",
    "explicit-witnesses",
    "bar-involution",
  ],
  uses: [
    "def:jackson-depth-filtration",
    "meqou-foundations:def:frobenius-hopf-aether",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StochasticMechanics.JacksonDepthBaerStar.jackson_depth_baer_star. Axioms propext, Classical.choice, Quot.sound at most. Issue #21134." },
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (issue #17303). Former wording: **What the Lean covers.** `QOU.StochasticMechanics.JacksonDepthBaerStar` proves, for any ring without zero divisors, the two annihilator cases (`rightAnn_eq_zero`, `rightAnn_eq_univ`), that an idempotent is $0$ or $1$ (`projection_eq_zero_or_one`) and that two non-zero projections are not orthogonal (`no_two_orthogonal_projections`). That $K[[z]]$ has no zero divisors, that $G^{(0)} = K$, that the bar involution is a ring involution, and that the two annihilators are $0 \\cdot A$ and $1 \\cdot A$ with $0$ and $1$ self-adjoint projections are argued in the prose only; the Lean carries no $*$-structure." },
    { kind: "status", date: "2026-12-15", body: "Restated on the Jackson depth filtration by owner card tap 17:28:06Z 2026-12-15, option \"Jackson-integral depth, depths 0-2\" (thread \"Define and report the T3 braid conjectures\", issue #14939). In this model Baer-* holds at every depth because the ring has no zero divisors, and the depth-indexed projection system cannot exist, which matches the 2026-11-28 audit. The three consequences of the old statement depended on that system and went to fsh-guts with the old text (retired-blocks/t3-braid-pullback-2026-12-15). The old Lean ref qou:BraidKnotOctonion.GradedBaerStarHq was a stub." },
    {
      kind: "deprecated",
      date: "2026-11-28",
      body:
        "**Audit 2026-11-28 (chunk S): the projection system is inconsistent.** With $G^{(0)} \\subseteq G^{(1)}$, $\\sum_i p_0^{(i)} = \\mathrm{id}$ on $G^{(0)}$, $\\sum_j p_1^{(j)} = \\mathrm{id}$ on $G^{(1)}$ and $p_0^{(i)}p_1^{(j)} = 0$, every $x \\in G^{(0)}$ is $0$ (Lean `QOU.ConjectureAudit.ChunkS.orthogonal_projection_systems_degenerate`); the block says $G^{(0)}$ is a field. The per-piece Baer-* claim can be kept separately. See docs/audits/2026-11-28-conjecture-audit-S.md.",
    },
  ],
});
