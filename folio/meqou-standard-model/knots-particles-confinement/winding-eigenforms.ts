import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:winding-eigenforms",
  title: "The winding form is a sum of particles of its own weight",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.WindingForm.winding_particles",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:prop:oriented-closed-braid-winding-form", "meqou-foundations:def:q-harmonic-form", "meqou-foundations:def:fermion-boson-decomposition"],
  proofs: ["prf:winding-eigenforms"],
  tags: ["fermion", "boson", "q-laplacian", "torus-knot"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean qou-9y6i. Lean: `lean/QOU/Transcendental/BraidsAndKnots/WindingParticles.lean`; the version over a commutative ring, for an operator with a split separable polynomial, is `winding_eigenforms` in `lean/QOU/BraidsAndKnots/WindingEigenforms.lean`. There `knot_eigenform` proves clause 2 over every commutative ring, without an inner product, and `antiparallel_eigenform` that for T(2,n) with antiparallel strands the form is a constant plus an eigenform when the operator kills constants and its other eigenvalue is a unit.",
    },
  ],
});
