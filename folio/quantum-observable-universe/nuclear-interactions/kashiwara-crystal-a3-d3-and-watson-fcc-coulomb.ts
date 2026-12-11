import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb",
  lean: {
    ref: "qou:QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice.kashiwara_crystal_a3_d3_and_watson_fcc_coulomb_complete",
  },
  title:
    "$Q(A_3) \\simeq_{\\mathbb{Z}} D_3$ root-lattice isometry, Kashiwara crystal saturation, and Watson--Cserti $12$-neighbour harmonic identity",
  uses: [
    "conj:wigner-su4-from-spin-isospin",
  ],
  cites: [
    "wigner1937",
    "kashiwara1990",
    "cook-dallacasa1987",
    "watson1939-triple",
    "cserti2000",
  ],
  proofs: ["prf:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb"],
  tags: [
    "wigner-su4",
    "kashiwara-crystal",
    "fcc-lattice",
    "root-lattice",
    "greens-function",
    "coulomb",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body: "Machine-checked (`0` `sorry`, `0` custom axioms, `0` `ℝ` imports, `outside boundary: 0`) in `QOU/Nuclear/KashiwaraCrystalAndA3D3RootLattice.lean`: `a3ToD3LinearEquiv`, `a3ToD3_preserves_inner`, `a3Roots_image_eq_fccNearestNeighbors`, `bcc_odd_vector_not_mem_d3FccLattice`, `sl3_smallest_colour_singlet_at_three_quarks`, `sl4_antisymmetric_quartet_closes_at_four`, `watson_cserti_harmonic_nn_identity`, `WatsonFccThomsonBlobCoulombClass`, `watsonFccThomsonBlob_three_times_split_eq`, and `watsonFccThomsonBlobCoulomb_trivialModel`. Companion 85-dps witness: `computations/probes/watson-cserti-fcc-greens-coulomb-probe.witness.json`.",
    },
  ],
});
