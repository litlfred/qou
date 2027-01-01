import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vacuum-volume-scale-not-mass",
  title: "The mass of a braid class is not a vacuum volume scale",
  tags: ["mass", "hyperbolic-volume", "quantum-planck"],
  uses: ["def:vacuum-volume-scale", "meqou-geometry-and-mass:def:mass-identity"],
  lean: { ref: "qou:QOU.Torsion.MassTraceMarkovClass.massClass_ne_vacuumVolumeScale" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "Refutes the former conj:topological-mass-formula. QCalculus/VacuumVolumeScaleNotMass.lean has the ring argument (value_eq_zero, ne_vacuumVolumeScale); BraidKnotOctonion/MassClassNotVacuumVolumeScale.lean applies it to massClass. Literature: the argument is elementary (evaluation at q = 1) and needed no source.",
    },
  ],
});
