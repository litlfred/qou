import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:huygens-abel-catalan-period-bridge",
  title:
    "Huygens's tautochrone, division-free Abel fractional inversion via " +
    "Temperley–Lieb Catalan series, and the shared $X = 1/16$ period bridge",
  tags: [
    "hyperbolic-volume",
    "catalan-numbers",
    "temperley-lieb",
    "tautochrone",
    "abel-inversion",
    "figure-eight-knot",
    "periods",
  ],
  lean: {
    ref: "qou:QOU.MassTheory.Backing.HuygensAbelCatalanPeriodBridge.huygens_abel_catalan_period_bridge",
    validation: "leanok",
  },
  computation: {
    engine: "python",
    script: "computations/probes/huygens_tautochrone_abel_catalan_probe.py",
    witness:
      "computations/probes/huygens-tautochrone-abel-catalan-probe.witness.json",
    status: "verified",
  },
  uses: [
    "meqou-geometry-and-mass:thm:abel-catalan-ballot-period-bridge", "meqou-geometry-and-mass:thm:ideal-tetrahedron-law-of-sines",
    "thm:state-integral-residue-holomorphic-blocks",
    "meqou-geometry-and-mass:thm:figure-eight-complement",
  ],
  proofs: ["prf:huygens-abel-catalan-period-bridge"],
  cites: [
    "huygens1673",
    "abel1823",
    "abel1826-mechanik",
    "zagier2010",
    "thurston1978",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Exposition block unifying QOU.Core.HuygensTautochroneAndAbelCatalanBridge (PR #10065) and the Laurent constant-term Catalan identity of QOU.Core.CatalanConstantTermPeriodResidues (PR #10050): centralBinomSeries_mul_one_sub_two_X_catalanSeries_eq_one, abel_half_integral_involutive_step, tautochrone_jet_unique_iff, whewell_cycloid_evolute_self_duality, constantTerm_catalanBallot, and the X = 1/16 odd Euler-resolvent evaluations of pi and Vol(4_1).",
    },
  ],
});
