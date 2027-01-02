import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tetrahedral-simplicial-network-saturation",
  lean: {
    ref: "qou:QOU.QuantumNetworks.tetrahedral_simplicial_network_saturation",
  },
  title:
    "Tree saturation bound, unit-cube FCC $q$-tetrahedral hinges, three-dimensional simplicial saturation laws, and Kirchhoff resolvent ceiling",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:electrical-network",
    "meqou-foundations:prop:kron-reduction",
    "meqou-foundations:prop:electrical-collision-rewrite-bridge",
    "meqou-foundations:prop:spectral-loop-current-scale-bridge",
  ],
  cites: [
    "weyl1923",
    "lyons-peres2016",
    "wigner1937",
    "kenyon2002",
    "turaev-viro1992",
  ],
  proofs: ["prf:tetrahedral-simplicial-network-saturation"],
  tags: [
    "electrical-network",
    "simplicial-complex",
    "nuclear-binding",
    "fcc-lattice",
    "turaev-viro",
    "wigner-su4",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): an input with no Lean" },
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free over `ℕ`, `ℤ`, `[CommRing R]`, `[Field K]`, and `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (`0` `ℝ`/`ℂ` imports, `0 [Coev]`): `QOU/Nuclear/ThreeDimTetrahedralVsOneDimChainSaturation.lean` (`oneDimSortedChain_linear_deficit`, `alphaTetrahedron_simplicial_counts`, `polytetrahedralStack_counts`, `fccUnitCubeHinge_combinatorics`, `threeDimTetrahedralCluster_saturation`, `shermanMorrisonSpectralCushion_and_qtet_enclosures`) and sibling `tetrahedral-simplicial-network-saturation.lean` (`QOU.QuantumNetworks.tetrahedral_simplicial_network_saturation`).",
    },
  ],
});
