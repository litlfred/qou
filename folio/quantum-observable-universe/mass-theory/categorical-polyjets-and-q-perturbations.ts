import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:categorical-polyjets-and-q-perturbations",
  title:
    "Categorical poly-jets, simultaneous non-Eisenstein obstructions, " +
    "Bombieri–Siegel remainder transfer, and bi-graded $q = 1 + \\varepsilon$ " +
    "perturbation jets",
  tags: [
    "polylogarithms",
    "formal-power-series",
    "eisenstein-series",
    "q-bessel",
    "little-q-jacobi",
    "transcendence",
    "perturbation-theory",
  ],
  lean: {
    ref: "qou:QOU.Core.QBesselAndQJacobiPerturbationJets.not_isPerturbativelyAlgebraicJet_of_evalEpsZero_transcendental",
    validation: "leanok",
  },
  computation: {
    engine: "python",
    script:
      "computations/probes/categorical_polyjets_qbessel_qjacobi_probe.py",
    witness:
      "computations/probes/categorical-polyjets-qbessel-qjacobi-probe.witness.json",
    status: "verified",
  },
  uses: [
    "thm:state-integral-residue-holomorphic-blocks",
    "thm:huygens-abel-catalan-period-bridge",
  ],
  proofs: ["prf:categorical-polyjets-and-q-perturbations"],
  cites: [
    "kontsevich-zagier2001",
    "zagier-dilogarithm",
    "washington1997",
    "beukers1979",
    "nesterenko1996",
    "koelink-swarttouw-1994",
    "askey1989qhermite",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Exposition block unifying MathlibExt.CategoricalPolyJets and QOU.Core.QBesselAndQJacobiPerturbationJets (PR #10046): PolyJetCat R Frobenius-Euler category, not_isEisensteinJet, polylogSeries_linearIndependent, logSeries_transcendental, expSeries_transcendental, pentagonPoleSignature_injective, bombieri_siegel_remainder_nonvanishing, not_isPerturbativelyAlgebraicJet_of_evalEpsZero_transcendental, coeffEps_one_qBesselPerturbJet, and littleQJacobiLambda_eps_zero / _one / _two.",
    },
  ],
});
