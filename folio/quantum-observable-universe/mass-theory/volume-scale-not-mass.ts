import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:volume-scale-not-mass",
  title: "The mass of a braid class is not a volume scale",
  tags: ["mass", "hyperbolic-volume", "quantum-planck"],
  uses: ["def:volume-scale", "def:mass-identity"],
  lean: { ref: "qou:QOU.Torsion.MassTraceMarkovClass.massClass_ne_volumeScale" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "Refutes the former conj:topological-mass-formula. QCalculus/VolumeScaleNotMass.lean has the ring argument (value_eq_zero, ne_volumeScale); BraidKnotOctonion/MassClassNotVolumeScale.lean applies it to massClass. Literature: the argument is elementary (evaluation at q = 1) and needed no source.",
    },
  ],
});
