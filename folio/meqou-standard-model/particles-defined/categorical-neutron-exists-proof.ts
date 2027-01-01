import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-neutron-exists",
  title: "Proof of existence of the categorical neutron",
  uses: ["prop:categorical-neutron-exists", "def:categorical-neutron", "prop:categorical-proton-exists", "meqou-foundations:def:hecke-normal-form"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"The formal check is `QOU.CategoricalNeutron.exists_in_hecke` (via `QOU.BorromeanNF.borromean_word_well_defined`; the Lean writes the generators as $s_1, s_2$).\"" },
  ],
});
