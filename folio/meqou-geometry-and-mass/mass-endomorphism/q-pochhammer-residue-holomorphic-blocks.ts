import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:q-pochhammer-residue-holomorphic-blocks",
  title: "Finite $q$-Pochhammer pole-residue factorisation and $\\mathrm{SL}_2(R[[q]])$-invariant holomorphic blocks",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.StateIntegralResidueBlocks.state_integral_residue_holomorphic_blocks",
    validation: "leanok",
  },
  uses: ["thm:figure-eight-complement", "thm:ideal-tetrahedron-law-of-sines"],
  proofs: ["prf:q-pochhammer-residue-holomorphic-blocks"],
  cites: ["andersen-kashaev2014", "garoufalidis-kashaev2015", "garoufalidis-kashaev2017", "beem-dimofte-pasquetti2014", "dimofte-gaiotto-gukov2013"],
  tags: ["q-pochhammer", "holomorphic-blocks", "stokes-invariance", "figure-eight"],
});
