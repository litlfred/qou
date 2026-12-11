import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-proton-exists",
  title: "Proof of existence of the categorical proton",
  uses: ["prop:categorical-proton-exists", "def:categorical-proton", "def:hecke-normal-form"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Proof follows `QOU.CategoricalProton.exists_in_hecke`, which is `QOU.BorromeanNF.borromean_word_well_defined` (lean/QOU/MassTheory/BorromeanNormalForm.lean): `rs1`, `rs2`, `rs2inv` are the right-multiplication rules, `borromeanPow` the iterated vector, `eval_borromeanPow` the induction, `s2_inv_right`/`s2_inv_left` the inverse. Lean `s1, s2` are the paper's $\\sigma_0, \\sigma_1$; Lean `c` is $q - q^{-1}$." },
  ],
});
