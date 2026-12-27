import { definition } from "../../schema/builders";

export default definition({
  label: "def:volume-scale",
  defines: ["volume-scale"],
  title: "Volume scale of a hyperbolic knot",
  tags: ["hyperbolic-volume", "quantum-planck", "archimedean"],
  uses: ["def:quantum-planck-constant", "prop:cone-sum-figure-eight-volume", "rem:cone-nonabelian-stokes", "def:aether-parameter", "prop:q-integers-over-vacuum-ring"],
  lean: { ref: "qou:QCalculus.VolumeScale.volumeScale" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Replaces conj:topological-mass-formula, which set the mass of a hyperbolic knot equal to this quantity (retired to fsh-guts). Owner choice 2026-12-27 16:03:52Z: option \"Make it a definition\" on \"Turn the mass formula Vol(K)/ħ_q² into a definition?\"; the owner also asked (16:07:43Z) for context on the square and on the physics involved. No number changes. Lean defines the scale over any commutative ring in which ħ_q is a unit; volumeScale_mul_sq and eq_volumeScale_iff say that it is the unique solution of m ħ² = v; volumeScale_bar is the exchange of q and 1/q, and vacuum_mul_volumeScale is the relation with δ − 2.",
    },
  ],
});
