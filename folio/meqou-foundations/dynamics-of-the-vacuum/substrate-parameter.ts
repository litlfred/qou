import { definition } from "../../schema/builders";

export default definition({
  label: "def:aether-parameter",
  defines: ["aether-parameter", "aether-ring", "aether-algebra"],
  renamedFrom: ["def:substrate-parameter"],
  cites: ["lusztig1993", "turaev1994"],
  title: "The aether ring, the aether deformation parameter, and aether algebras",
  tags: ["substrate", "vacuum-ring", "aether-ring", "deformation", "chirality"],
  lean: {
    ref: "qou:QOU.StandardModel.HeckeRelationsFromBraiding.QuadExt",
    validation: "leanok",
  },
  uses: [
    "cor:vacuum-ring",
    "def:categorical-trace",
    "ex:universal-temperley-lieb-vacuum-ring",
    "def:rigid-monoidal-category",
    "meqou-annexes:rem:glossary-braided-monoidal-category",
    "def:fundamental-object",
  ],
  examples: ["ex:aether-parameter-su2"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Moved to the new chapter Dynamics of the Vacuum, before observability (owner taps 2026-12-18, \"go. implement\" on the Vol I vacuum plan; this supersedes the Dec 16 placement right after SU(2) emergence, Chapter I.1 stays q-free). The SU(2)-emergence citation is now a forward pointer in the text, not a use: the definition needs only (k, delta).",
    },
    {
      kind: "note",
      date: "2026-12-16",
      body:
        "Owner Q1 Option 2 on the Foundational Aether-Parameter Decision Card (#15279): moved def:aether-parameter into Chapter I.2 immediately after categorical SU(2) emergence (keeping Chapter I.1 completely q-free) and anchored it on the quadratic extension k_q = k[x]/(x^2 - \\delta x + 1) of the vacuum ring k = End(1) over the loop scalar \\delta \\in k (`QOU.StandardModel.HeckeRelationsFromBraiding.QuadExt` / `qRoot`). The horizontal-vertical first-order operator deformation d_q = q^{-1} d + (1 - q^{-1}) \\pi_V \\circ d is stated immediately afterward in prop:aether-horizontal-vertical-operator (`QOU.AetherParameterRing.aether_parameter_ring`).",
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
        "Lean sibling is the AGENTS.md §7c exemplar: the categorical indeterminate lives in `QuadExt \\delta` / `R_q` (generic base ring), and the **archimedean** predicates (`0 < q`, `q ≥ 1`, \"not a root of unity\") live on a separate `ArchimedeanAetherField M` with `field : M → ℝ`, reached through the specialisation `ι : R_q → ℝ, q ↦ q₀`.",
    },
  ],
});
