import { remark } from "../../schema/builders";

export default remark({
  label: "rem:tetrahedral-electrical-stokes-binding-benchmark",
  interprets: "meqou-standard-model:prop:tetrahedral-simplicial-network-saturation",
  lean: {
    ref: "qou:QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation.oneDimSortedChain_linear_deficit",
  },
  title:
    "Simplicial $\\mathrm{FCC}$ electrical--Stokes functional and empirical comparison across $A = 2 \\dots 270$",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-standard-model:prop:tetrahedral-simplicial-network-saturation",
    "meqou-foundations:prop:electrical-collision-rewrite-bridge",
    "meqou-foundations:prop:spectral-loop-current-scale-bridge",
  ],
  cites: ["wigner1937", "gamow1928", "kenyon2002", "turaev-viro1992"],
  tags: [
    "nuclear-binding",
    "simplicial-complex",
    "fcc-lattice",
    "ame2020-comparison",
    "alpha-decay",
    "fusion",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Certified 85-dps `mpmath` evaluation (`computations/probes/tetrahedral_3d_electrical_stokes_binding_table_probe.py` -> `computations/probes/tetrahedral-3d-electrical-stokes-binding-table-probe.witness.json`, `free_parameters = 0`, `7/7` structural assertions passed). Conditional on the 3-strand vertex port-sharing rule `cap_v = min(1, 3/deg(v))` and the linear spectral measure `q_0 * M_1(q_0^{-1})` from `prop:spectral-loop-current-scale-bridge`.",
    },
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-21 General Tower Pillar T20 integration (PR #22155, GeneralTowerNuclearLiquidDropFissilityAndBetaValleyBridge; top-down d = 1..6 scaling + downstream macroscopic consistency F29/F49, 120/100/85-dps dual-engine witness, 4.47e-84 parity, fake_retirements = 0): proves linear Z^2/A fissility iff d = 3 uniquely, higher-d beta-valley dilution (Z_*(208): 80.22 -> 99.04), and zero-fit d = 3 Bohr-Wheeler (Z^2/A)_crit = 48.5046 (x(238U) = 0.7332, x(298Fl) = 0.8991).",
    },
  ],
});
