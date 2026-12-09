import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:half-twist-dihedral-framing-and-pion-sphere-ladder",
  lean: {
    ref: "qou:QOU.Nuclear.HalfTwistDihedralFramingAndPionSphereLadder.halfTwist_dihedral_framing_and_pionSphere_ladder_package",
  },
  title:
    "Closed-dihedral spin-$\\tfrac{1}{2}$ half-twist skein framing, five-class honeycomb boundary excess, and three-scale pion-sphere Pauli-ladder unification",
  uses: [
    "thm:equatorial-polar-kinetic-and-simplicial-hodge",
    "prop:level-3a-two-row-isobaric-parabola",
    "conj:pauli-ladder-fermi-spacing",
    "conj:one-nuclear-density",
  ],
  cites: [
    "turaev-viro1992",
    "jones1987",
    "wigner1937",
    "danielewicz-lee2009",
  ],
  proofs: ["prf:half-twist-dihedral-framing-and-pion-sphere-ladder"],
  tags: [
    "edge-share",
    "skein-theory",
    "turaev-viro",
    "symmetry-energy",
    "pauli-ladder",
    "nuclear-binding",
    "beta-decay",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "Machine-checked (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` `[Field]` binders, `0` `field_simp`, `0` `classical`, `0` array-operator imports in `QOU/Nuclear/HalfTwistDihedralFramingAndPionSphereLadder.lean`, Stage `T2`, `outside boundary: 0`; single-theorem Archimedean `ℝ` companion `halfTwistDihedral_and_pionSphereK2_real_package` in `QOU/Transcendental/Nuclear/HalfTwistDihedralFramingReal.lean`, `debt: 0`). Companion 85-dps witness: `computations/probes/tf-cg-half-twist-k2-ladder-unification.witness.json` (bean `qou-ac2t`).",
    },
  ],
});
