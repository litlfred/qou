import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-neutron-exists",
  title: "Proof of existence of the categorical neutron",
  uses: ["prop:categorical-neutron-exists", "def:categorical-neutron", "prop:categorical-proton-exists", "def:hecke-normal-form"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Proof follows `QOU.CategoricalNeutron.exists_in_hecke`, which is `QOU.BorromeanNF.borromean_word_well_defined` (lean/QOU/MassTheory/BorromeanNormalForm.lean), the same declaration as for the proton. Lean `s1, s2` are the paper's $\\sigma_0, \\sigma_1$; Lean `c` is $q - q^{-1}$." },
  ],
});
