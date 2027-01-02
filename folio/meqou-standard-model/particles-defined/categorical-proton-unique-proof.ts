import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-proton-unique",
  title: "Proof of uniqueness of the categorical proton",
  uses: ["prop:categorical-proton-unique", "def:categorical-proton", "prop:hadron-unique", "meqou-foundations:def:hecke-normal-form"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"The formal check is `QOU.CategoricalProton.unique_normal_form`, which also proves that the two generators are conjugate with distinct normal forms (it writes them as $s_1, s_2$). $\\square$\"" },
  ],
});
