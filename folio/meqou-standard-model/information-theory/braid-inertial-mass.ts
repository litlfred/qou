import { definition } from "../../schema/builders";

export default definition({
  label: "def:braid-inertial-mass",
  defines: ["braid-inertial-mass"],
  title: "Inertial mass of a braid class",
  tags: ["mass-energy", "inertial-mass", "legendre-transform"],
  lean: {
    ref: "qou:QOU.Core.CategoricalHamiltonianLegendre.braidInertialMass",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:def:mass-identity", "meqou-foundations:def:information-speed-of-light"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body:
        "Owner card 2026-12-27 16:58Z (bean qou-2k68), option *Say it is a definition*. " +
        "Replaces conj:braid-boost-inertial-equivalence, whose Lean class took inertial mass as a free " +
        "function and so asserted nothing; the conjecture block is in fsh-guts " +
        "(retired-blocks/information-theory/).",
    },
  ],
});
