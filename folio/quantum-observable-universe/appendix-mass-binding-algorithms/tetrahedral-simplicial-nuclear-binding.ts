import { algorithm } from "../../schema/builders";

export default algorithm({
  label: "alg:tetrahedral-simplicial-nuclear-binding",
  title:
    "Three-Dimensional $\\Lambda_{\\mathrm{FCC}}$ $q$-Tetrahedral Simplicial Binding and Composite Rest-Mass Evaluation ($\\mathcal{L}_2$)",
  uses: [
    "def:three-calibration-discipline",
    "prop:tetrahedral-simplicial-network-saturation",
    "prop:spectral-loop-current-scale-bridge",
    "prop:recursive-atom-knot-atlas",
    "alg:confinement-tower-chamber-gs",
    "alg:aether-period-mass-resolvent",
  ],
  cites: [
    "wigner1937",
    "kenyon2002",
    "turaev-viro1992",
    "codata2022",
    "ame2020",
  ],
  lean: {
    ref: "qou:QOU.QuantumNetworks.tetrahedral_simplicial_network_saturation",
    validation: "not_checked",
  },
  computation: {
    engine: "mpmath",
    script: "computations/mass_table_comprehensive.py",
    witness: [
      "computations/mass-table-comprehensive.witness.json",
      "computations/probes/tetrahedral-3d-electrical-stokes-binding-table-probe.witness.json",
    ],
    status: "verified",
  },
  tags: [
    "mba",
    "nuclear-binding",
    "simplicial-complex",
    "fcc-lattice",
    "turaev-viro",
    "wigner-su4",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body:
        "Production 85-dps `mpmath` migration (`computations/tetrahedral_3d_simplicial_binding.py` + `computations/mass_table_comprehensive.py` -> `computations/mass-table-comprehensive.witness.json`, `q0Anchor = \"proton\"`, `0` binary64): evaluates `B_pred_MeV` and `m_symbolic_MeV` across all `14,972` chart rows (`2,542` non-estimated `AME2020` nuclides: `4.79%` median / `5.51%` mean binding error; `0.047%` median / `0.049%` mean composite rest-mass error). Conditional status (owner choice): no fitted parameter, conditional on its three-strand port cap `min(1, 3/deg(v))` and linear spectral measure `q_0 * M_1(q_0^{-1})`.",
    },
  ],
});
