import { remark } from "../../schema/builders";

export default remark({
  label: "rem:two-filtration-bridge-small-cases",
  renamedFrom: ["prop:two-filtration-bridge-small-cases"],
  title:
    "Two-filtration bridge map compared with knot periods at small partitions ($n \\leq 4$)",
  lean: {
    ref: "qou:QOU.AlgebraicSubstrate.TwoFiltrationBridgeSmallCases.bridge_small_cases",
    validation: "leanok",
  },
  uses: ["meqou-annexes:prop:b1-torus-knot-rows-theorem", "meqou-annexes:prop:figure-eight-chern-simons-zero", "meqou-annexes:thm:complex-volume-finite-volume"],
  cites: ["thurston1978"],
  computation: {
    engine: "python",
    script: "computations/two_filtration_bridge_small_cases.py",
    witness: "computations/two-filtration-bridge-small-cases.witness.json",
    status: "verified",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Chern--Simons moved from depth 3 to depth 2 (owner card 2026-12-22, \"Correct it everywhere\"; bean qou-k63a). The producer script now gives both invariants depth 2 and reports the trefoil row as having no witness (bean qou-tfb3); it used to assign Chern--Simons depth 3 by hand." },
  ],
  tags: [
    "two-filtration-bridge",
    "bridge-verification",
    "small-partitions",
    "figure-8-knot",
    "trefoil",
    "self-conjugate-cells",
    "graded-mikusinski",
  ],
});
