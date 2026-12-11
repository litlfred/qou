import { definition } from "../../schema/builders";

export default definition({
  label: "def:aether-parameter",
  defines: ["aether-parameter"],
  renamedFrom: ["def:substrate-parameter"],
  cites: ["lusztig1993"],
  title: "Aether deformation parameter",
  tags: ["substrate", "deformation", "fibre-coordinate"],
  lean: { ref: "qou:QOU.AetherParameterRing.aether_parameter_ring",
    validation: "leanok",
  },
  uses: ["def:rigid-monoidal-category"],
  examples: ["ex:aether-parameter-su2"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-10",
      body:
        "Re-based at ring level (owner card 2026-12-10, \"Follow-up PR now (Recommended)\" on re-basing def:aether-parameter as a unit q with any vertical splitting). The contact projection of the Reeb generator and the archimedean value q0 are realisations, in rem:aether-parameter-limits-and-lusztig. Ring-level Lean: QOU/Core/AetherParameterRing.lean (aether_parameter_ring, reusing QOU.QExtDeriv.dq_universal). Cone before 14 (through thm:su2-emergence), after 3.",
    },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation reachability audit (`qou-x60n`): `2026-09-05-two-of-the-four-junk-points-are-unreachable-probe.lean` proves `ArchimedeanAetherField.field_ge_one` (`1 ≤ q`) excludes `q = 0` and `q = 1/2` while admitting the classical boundary `q = 1`.",
      see: "docs/audits/2026-09-05-two-of-the-four-junk-points-are-unreachable-probe.lean",
    },
    {
      kind: "note",
      body:
        "Lean sibling is the AGENTS.md §7c exemplar: the categorical indeterminate lives in `R_q` (generic base ring), and the **archimedean** predicates (`0 < q`, `q ≥ 1`, \"not a root of unity\") live on a separate `ArchimedeanAetherField M` with `field : M → ℝ`, reached through the specialisation `ι : R_q → ℝ, q ↦ q₀`. The `Mathlib.Data.Real.Basic` import and `ℝ` usage are confined to that archimedean field on the far side of the substrate→archimedean wall — not a gratuitous specialisation of the categorical content.",
    },
  ],
});
