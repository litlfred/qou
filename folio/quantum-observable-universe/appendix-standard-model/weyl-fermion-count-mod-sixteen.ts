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
    ref: "qou:QOU.StandardModel.HyperchargeZ16.nu_with_singlet",
  },
  tags: ["appendix", "standard-model", "witt-group", "anomaly"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-04",
      body:
        "Sorry-free (`HyperchargeZ16Count.lean`): xint_mod_four, nu_with_singlet, " +
        "nu_without_singlet, generations_without_singlet, nu_sign_blind. Bordism " +
        "Omega_5^{Spin-Z4} = Z/16 cited (arXiv 1808.00009, 1805.02772, 1808.02881), not " +
        "formalised. Named choices: B-L, content 1+10+5bar. Bean qou-h0zz, epic qou-n24q.",
    },
  ],
});
