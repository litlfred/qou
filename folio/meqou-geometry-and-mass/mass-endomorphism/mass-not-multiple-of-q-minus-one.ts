import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mass-not-multiple-of-q-minus-one",
  title: "The mass of a braid class is not a multiple of q − 1",
  tags: ["mass", "markov-trace", "classical-limit"],
  uses: ["def:mass-identity", "prop:braid-trace-never-zero", "prop:log-mass-slope-not-volume"],
  lean: { ref: "qou:QOU.Torsion.MassNotDivisible.massClass_ne_sub_one_mul" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "Refutes the former conj:photon-threading-mass, m = (q - 1)^2 wt(gamma beta). BraidKnotOctonion/MassNotDivisible.lean: massClass_ne_sub_one_mul and massClass_ne_sub_one_sq_mul, from MassLogSlope.massClass_one_ne_zero. Literature: the argument is elementary (evaluation at q = 1) and needed no source.",
    },
  ],
});
