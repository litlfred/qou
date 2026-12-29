import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ym-coamenability-and-continuum-walls",
  computation: {
    engine: "mpmath",
    script: "computations/q_pinning_50_digit.py",
    witness: "computations/q-pinning-50-digit.witness.json",
    status: "verified",
  },
  title: "The four bridge walls: signed tower transport, physical $q(x) > 1$ continuum and doubling, Bichon coamenability, and dimensional transmutation",
  interprets: "conj:yang-mills-mass-gap",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.FibreCoamenabilityBraided",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Wires QOU.BraidsAndKnots.MassGapFrontier (FiltrationBase, TowerTransport -> CrossingFiltration, YMUniversality, AxiomatizedYMWithGap), QOU.Units.NaiveLatticeContinuum and QOU.Units.HeckeLongWavelength (Obstruction N64: Jucys-Murphy Chebyshev error 12 B(c) = c^2(c^2 - 1) and 2^4 = 16 Weyl doublers corner_chirality_sum_zero), and QOU.BraidsAndKnots.FibreCoamenabilityBraided (Obstruction N46: tl_coamenable_iff_eq_two, tl_three_not_coamenable, 9^k SO(3)_q and 49^k (G_2)_q bounds; audit 2026-12-05-mass-gap-literature-review.md).",
    },
  ],
  uses: [
    "rem:ym-quantum-pressure-and-bogomolny",
    "conj:yang-mills-mass-gap",
    "quantum-observable-universe:conj:os-reflection-positivity-from-reeb",
  ],
  cites: ["jaffe2006", "bichon-derijdt-vaes2006", "banica1998-quantum-subfactors"],
  tags: ["yang-mills", "coamenability", "continuum-limit", "fermion-doubling", "dimensional-transmutation", "rung-3a"],
});
