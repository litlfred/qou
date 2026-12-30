import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tetrahedral-simplicial-network-saturation",
  of: "prop:tetrahedral-simplicial-network-saturation",
  title:
    "Proof of the tetrahedral simplicial network saturation proposition",
  uses: [
    "prop:tetrahedral-simplicial-network-saturation",
    "meqou-foundations:prop:kron-reduction",
    "meqou-foundations:prop:spectral-loop-current-scale-bridge",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation.threeDimTetrahedralCluster_saturation",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free by item in `QOU/Nuclear/ThreeDimTetrahedralVsOneDimChainSaturation.lean`: Item 1 (`oneDimSortedChain_linear_deficit`), Item 2 (`alphaTetrahedron_simplicial_counts`, `polytetrahedralStack_counts`, `fccUnitCubeHinge_combinatorics`), Item 3 (`threeDimTetrahedralCluster_saturation`), Item 4 (`shermanMorrisonSpectralCushion_and_qtet_enclosures`).",
    },
  ],
});
