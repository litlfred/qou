import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:collision-fusion-bond-gaps",
  title: "Compound formation thresholds, mirror branching equality, and proper three-edge-colouring stability gaps",
  lean: { ref: "qou:QOU.Confinement.collision_fusion_bond_gaps" },
  uses: [
    "def:collision-transition",
    "prop:collision-gap-threshold",
    "def:confined-particle",
  ],
  proofs: ["prf:collision-fusion-bond-gaps"],
  computation: {
    engine: "python+mpmath",
    script: "computations/probes/electrical_collision_network_probe.py",
    witness: [
      "computations/probes/electrical-collision-network-probe.witness.json",
    ],
    status: "verified",
  },
  tags: [
    "confinement",
    "collision",
    "fusion",
    "bond-graph",
    "tait-colouring",
    "stability-gap",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Lean statement QOU.Confinement.collision_fusion_bond_gaps strengthened: it now also states the general open-chain balance $Q = |\\mathrm{reac}| - |\\mathrm{prod}|$ (chainQ_eq), the binomial form of $n_{\\mathrm{Tait}}$ and the table for $A = 1, \\dots, 12$. Sorry-free; axioms propext, Classical.choice, Quot.sound." },
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free over `ℕ` and `ℤ`: `ToricConicOpt/FusionResonance.lean` (`allowed_self`, `gap_formation_eq`, `allowed_map`, `branch_symm`, `gap_branch_symm`, `chainQ_eq`, `chainQ_two_two`, `nTait_values`, `tait_five_gap`, `tait_eight_gap`, `tait_six`, `tait_twelve`, `taitQ_table`). Uniform-bond limitation on 3+3 -> 4+1+1 and A=12 documented explicitly.",
    },
  ],
});
