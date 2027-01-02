import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:even-exterior-z16-neutral-singlet",
  renamedFrom: ["prop:weyl-fermion-count-mod-sixteen"],
  title: "The $\\mathbb{Z}/16$ count of $\\Lambda^{\\mathrm{even}} R^5$ vanishes only with the neutral singlet $\\Lambda^0$",
  lean: {
    ref: "qou:QOU.StandardModel.HyperchargeZ16.weyl_count_every_item",
  },
  uses: ["prop:odd-rank-exterior-chirality", "prop:levi-grading-fermat-cubic"],
  tags: ["exterior-algebra", "levi-grading", "z16-count", "neutral-singlet", "witt-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.HyperchargeZ16.weyl_count_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21237." },
    { kind: "status", date: "2026-12-04", body: "Sorry-free (`HyperchargeZ16Count.lean`): xint_mod_four, nu_with_singlet, nu_without_singlet, generations_without_singlet, nu_sign_blind. Bordism Omega_5^{Spin-Z4} = Z/16 cited (Garcia-Etxebarria-Montero 2019; Tachikawa-Yonekura 2019; Hsieh 2018), not formalised. Named choices: B_split assignment, content 1+10+5bar." },
    { kind: "note", date: "2026-12-07", body: "Sign-blindness sentence stated as the relabelling tautology it is: nu_sign_blind proves 5*bl + 4*(-hyp) = 4k+1, which is X itself, so flipping Y and the sign in X' cancel by construction." },
  ],
});
