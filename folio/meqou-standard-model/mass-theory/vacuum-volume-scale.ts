import { definition } from "../../schema/builders";

export default definition({
  label: "def:vacuum-volume-scale",
  defines: ["vacuum-volume-scale"],
  title: "Vacuum volume scale of a hyperbolic knot",
  tags: ["hyperbolic-volume", "quantum-planck", "archimedean"],
  uses: ["meqou-foundations:def:quantum-planck-constant", "prop:cone-sum-figure-eight-volume", "meqou-foundations:def:aether-parameter", "meqou-foundations:prop:q-integers-over-vacuum-ring", "meqou-geometry-and-mass:prop:complex-volume-levi-sign-placement"],
  lean: { ref: "qou:QCalculus.VolumeScale.vacuumVolumeScale" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Replaces conj:topological-mass-formula, which set the mass of a hyperbolic knot equal to this quantity (retired to fsh-guts). Owner choice 2026-12-27 16:03:52Z: option \"Make it a definition\" on \"Turn the mass formula Vol(K)/ħ_q² into a definition?\"; the owner also asked (16:07:43Z) for context on the square and on the physics involved. Name: owner choice 2026-12-27 16:26:05Z, \"Vacuum volume scale\". No number changes. Lean defines the scale over any commutative ring in which ħ_q is a unit; vacuumVolumeScale_mul_sq and eq_vacuumVolumeScale_iff say that it is the unique solution of m ħ² = v; vacuumVolumeScale_bar is the exchange of q and 1/q, and loop_sub_two_mul_vacuumVolumeScale is the relation with δ − 2.",
    },
  ],
});
