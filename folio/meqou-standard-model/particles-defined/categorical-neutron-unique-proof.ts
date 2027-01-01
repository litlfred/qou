import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-neutron-unique",
  title: "Proof of uniqueness of the categorical neutron",
  uses: ["prop:categorical-neutron-unique", "def:categorical-neutron", "prop:categorical-proton-unique", "meqou-foundations:def:hecke-normal-form"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"The formal check is `QOU.CategoricalNeutron.unique_normal_form` (generators written $s_1, s_2$). $\\square$\"" },
  ],
});
