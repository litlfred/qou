import { algorithm } from "../../schema/builders";

export default algorithm({
  label: "alg:tetrahedral-simplicial-nuclear-binding",
  title:
    "Three-Dimensional $\\Lambda_{\\mathrm{FCC}}$ $q$-Tetrahedral Simplicial Binding and Composite Rest-Mass Evaluation ($\\mathcal{L}_2$)",
  uses: [
    "meqou-standard-model:def:three-calibration-discipline",
    "meqou-standard-model:prop:tetrahedral-simplicial-network-saturation",
    "meqou-foundations:prop:spectral-loop-current-scale-bridge",
    "def:recursive-atom-atlas",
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
    {
      kind: "status",
      date: "2026-12-25",
      body:
        "The `4.79%` median / `5.51%` mean figures in the 2026-12-02 note are on the ball Coulomb ($c = q_0^2$). With the FCC site-sum Coulomb (#12890), the mass-table witness of 2026-12-18 (`computations/mass-table-comprehensive.witness.json`, `data.summary.ame2020_2542_3d_simplicial`) gives `16.32%` median / `15.92%` mean binding error across the same `2,542` non-estimated `AME2020` nuclides, under-bound in every band from `A = 41` up. No model change; relabel only (owner card 2026-12-25, \"Relabel and regenerate all 14\").",
    },
  ],
});
