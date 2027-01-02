import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cl3-zeta5-pslq-independence",
  title:
    "Cl$_3$(2$\\pi$/5) $-$ Cl$_3$(4$\\pi$/5) $= \\tfrac{\\sqrt5}{2}\\,L(3,\\chi_5)$, with PSLQ evidence of independence from standard depth-3 periods",
  lean: {
    ref: "qou:QOU.BraidKnot.Cl3Zeta5PslqIndependence.cl3_diff_eq_sqrt5_L3_chi5",
    validation: "not_checked",
  },
  computation: {
    engine: "mpmath",
    script: "computations/cl3_zeta5_pslq_search.py",
    witness:
      "computations/cl3-zeta5-pslq-search.witness.json",
    status: "verified",
  },
  // rem:b1-current-status dropped from uses[] 2026-11-20 (owner choice, bean qou-tm3c):
  // not cited in the statement or proof. A remark carries no premise; the edge only put this block
  // downstream of a conjecture.
  uses: [],
  proofs: ["prf:cl3-zeta5-pslq-independence"],
  cites: ["bloch2000", "zagier1986", "zhao2010-standard-relations"],
  tags: [
    "pslq",
    "numerical-certification",
    "Cl3-zeta5",
    "depth-3",
    "antisymmetric-generator",
    "graded-mikusinski",
    "irreducibility-evidence",
  ],
});
