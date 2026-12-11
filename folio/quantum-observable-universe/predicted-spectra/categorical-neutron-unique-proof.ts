import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-neutron-unique",
  title: "Proof of uniqueness of the categorical neutron",
  uses: ["prop:categorical-neutron-unique", "def:categorical-neutron", "prop:categorical-proton-unique", "def:hecke-normal-form", "prop:categorical-neutron-exists"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Proof follows `QOU.CategoricalNeutron.unique_normal_form` (same content as the proton: `BorromeanNF.borromean_normal_form_unique`, `BorromeanNF.generators_conjugate_distinct`). Not formalised: the isotopy symmetry of the Borromean rings (cited as standard). Lean `s1, s2` are the paper's $\\sigma_0, \\sigma_1$." },
  ],
});
