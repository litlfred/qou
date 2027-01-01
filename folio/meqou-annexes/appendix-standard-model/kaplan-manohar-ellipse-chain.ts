import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kaplan-manohar-ellipse-chain",
  lean: { ref: "qou:QOU.StandardModel.WeinbergOperatorRgAndChiralQuarkRatio.kaplan_manohar_ellipse_statement", validation: "trivial" },
  title: "Cleared Kaplan--Manohar ellipse: factorisations and the strict chain $0 < m_u < m_d < m_s$",
  uses: ["meqou-foundations:prop:cleared-algebraic-ellipse-chain", 
    "lem:dashen-chiral-mass-extraction"
  ],
  cites: [
    "kaplan-manohar1986"
  ],
  proofs: [
    "prf:kaplan-manohar-ellipse-chain"
  ],
  tags: [
    "appendix",
    "standard-model",
    "chiral-perturbation-theory",
    "quark-masses"
  ],
  authorNotes: [
    {
      "kind": "note",
      "date": "2026-12-29",
      "body": "Item 4 of `thm:weinberg-dim5-rg-and-chiral-ckm-alpha` before the split of the owner card of 2026-12-29 (RT-3 rank 3, bean qou-da6d). `lean.ref` is the new statement theorem `kaplan_manohar_ellipse_statement`, which conjoins `kaplan_manohar_ellipse_quadratic_and_linear_factorizations` and `kaplan_manohar_ellipse_excludes_mu_zero_and_forces_strict_chain`."
    }
  ],
});
