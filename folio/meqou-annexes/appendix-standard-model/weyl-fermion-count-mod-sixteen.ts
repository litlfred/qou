import { proposition } from "../../schema/builders";

/**
 * Every state of 1 + 10 + 5bar has Z/4 charge 1 under X = 5(B-L) - 4Y; the Z/16 count is
 * 16 = 0 with the neutral singlet and 15 without; blind to the sign of Y.
 */
export default proposition({
  label: "prop:weyl-fermion-count-mod-sixteen",
  title: "One generation cancels the mod-16 anomaly only with the neutral singlet",
  uses: ["conj:sm-hypercharge-invariant", "prop:hypercharge-glue-witt-class"],
  lean: {
    ref: "qou:QOU.StandardModel.HyperchargeZ16.weyl_count_every_item",
  },
  tags: ["appendix", "standard-model", "witt-group", "anomaly"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.HyperchargeZ16.weyl_count_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21237." },
    {
      kind: "status",
      date: "2026-12-04",
      body:
        "Sorry-free (`HyperchargeZ16Count.lean`): xint_mod_four, nu_with_singlet, " +
        "nu_without_singlet, generations_without_singlet, nu_sign_blind. Bordism " +
        "Omega_5^{Spin-Z4} = Z/16 cited (arXiv 1808.00009, 1805.02772, 1808.02881), not " +
        "formalised. Named choices: B-L, content 1+10+5bar. Bean qou-h0zz, epic qou-n24q.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Sign-blindness sentence restated as the tautology it is: nu_sign_blind proves 5*bl + 4*(-hyp) = 4k+1, which is X itself, so flipping Y and the sign in X' cancel by construction. The statement and proof now say so, and nu_sign_blind is not presented as an independent result. A substantive version would need an independently fixed Z/4 generator for -Y. Review sm3 (disagree).",
    },
  ],
});
