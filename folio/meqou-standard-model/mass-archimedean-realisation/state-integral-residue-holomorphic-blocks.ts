import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:state-integral-residue-holomorphic-blocks",
  title:
    "State-integral $q$-Pochhammer pole residues, Hahn–Exton $q$-Bessel " +
    "blocks for $4_1$, and unimodular Stokes bilinear invariance",
  tags: [
    "hyperbolic-volume",
    "ideal-tetrahedron",
    "state-integral",
    "holomorphic-blocks",
    "stokes-phenomenon",
    "figure-eight-knot",
    "q-pochhammer",
  ],
  lean: {
    ref: "qou:QOU.MassTheory.Backing.StateIntegralResidueBlocks.state_integral_residue_holomorphic_blocks",
    validation: "leanok",
  },
  computation: {
    engine: "python",
    script: "computations/probes/state_integral_qresidue_holomorphic_blocks_probe.py",
    witness:
      "computations/probes/state-integral-qresidue-holomorphic-blocks-probe.witness.json",
    status: "verified",
  },
  uses: ["meqou-geometry-and-mass:thm:q-pochhammer-residue-holomorphic-blocks", "meqou-geometry-and-mass:thm:ideal-tetrahedron-law-of-sines", "meqou-geometry-and-mass:thm:figure-eight-complement"],
  proofs: ["prf:state-integral-residue-holomorphic-blocks"],
  cites: [
    "andersen-kashaev2014",
    "garoufalidis-kashaev2015",
    "garoufalidis-kashaev2017",
    "beem-dimofte-pasquetti2014",
    "dimofte-gaiotto-gukov2013",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Exposition block for QOU.BraidsAndKnots.StateIntegralResidueHolomorphicBlocks (PR #10065): truncated_qPochhammer_pole_residue, two_tetrahedra_residue_sq_eq_hahnExton_block, two_tetrahedra_chernSimons_twist_eq_garoufalidis_g0, holomorphicBlockPairing_naStokes_invariant, and stokesShear41_q0_jump_and_invariance, all proved over arbitrary [CommRing R] without division or real analysis.",
    },
  ],
});
