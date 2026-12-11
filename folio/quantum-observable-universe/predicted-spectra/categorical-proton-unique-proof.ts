import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-proton-unique",
  title: "Proof of uniqueness of the categorical proton",
  uses: ["prop:categorical-proton-unique", "def:categorical-proton", "prop:hadron-unique", "def:hecke-normal-form", "prop:categorical-proton-exists"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Proof follows `QOU.CategoricalProton.unique_normal_form`: `BorromeanNF.borromean_normal_form_unique` (faithful left regular representation `L1`, `L2`; `L1_hecke`, `L2_hecke`, `L_braid`; first-column read-back `eval_L_col`, `eval_L_injective`) and `BorromeanNF.generators_conjugate_distinct`. Not formalised: the isotopy symmetry of the Borromean rings (cited as standard) and the claim that re-placing the down quark changes the normal form beyond the generator example. Lean `s1, s2` are the paper's $\\sigma_0, \\sigma_1$." },
  ],
});
