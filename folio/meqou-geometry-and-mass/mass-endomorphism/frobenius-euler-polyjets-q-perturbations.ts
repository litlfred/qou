import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:frobenius-euler-polyjets-q-perturbations",
  renamedFrom: ["thm:categorical-polyjets-and-q-perturbations"],
  title: "Frobenius--Euler polyjet category, non-Eisenstein obstructions, and $q = 1 + \\varepsilon$ perturbation jets",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.CategoricalPolyjetsAndQPerturbations.categorical_polyjets_and_q_perturbations",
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
  uses: ["thm:q-pochhammer-residue-holomorphic-blocks", "thm:abel-catalan-ballot-period-bridge"],
  proofs: ["prf:frobenius-euler-polyjets-q-perturbations"],
  cites: ["kontsevich-zagier2001", "zagier-dilogarithm", "washington1997", "beukers1979", "nesterenko1996", "koelink-swarttouw-1994", "koekoek-lesky-swarttouw2010", "gasper-rahman-2004", "podles1987", "schmidt1990-eisenstein"],
  tags: ["polyjets", "kummer-decimation", "eisenstein", "q-bessel"],
});
