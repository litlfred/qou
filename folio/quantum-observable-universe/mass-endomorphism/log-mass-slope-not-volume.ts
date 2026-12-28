import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:log-mass-slope-not-volume",
  title: "The slope of the log-mass of a braid class is not a volume over the squared Planck constant",
  tags: ["mass", "markov-trace", "hyperbolic-volume", "quantum-planck"],
  uses: ["def:mass-identity", "prop:braid-trace-never-zero"],
  lean: { ref: "qou:QOU.Torsion.MassLogSlope.volume_eq_zero" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "BraidKnotOctonion/MassLogSlopeNotVolume.lean: isUnit_massClass (the mass is a unit when q^2 + q + 1 = 0), massAtOne_ne_zero (the reduction modulo 3 over Z[1/2]), massClass_one_ne_zero, volume_eq_zero. Literature: the argument is elementary (evaluation at q = 1) and needed no source; the asymptotics of Kashaev's invariant of the figure-eight knot are classical.",
    },
  ],
});
