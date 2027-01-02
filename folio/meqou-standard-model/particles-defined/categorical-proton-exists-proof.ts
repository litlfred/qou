import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-proton-exists",
  title: "Proof of existence of the categorical proton",
  uses: ["prop:categorical-proton-exists", "def:categorical-proton", "meqou-foundations:def:hecke-normal-form"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"The formal check is `QOU.CategoricalProton.exists_in_hecke` (via `QOU.BorromeanNF.borromean_word_well_defined`; the Lean writes the generators as $s_1, s_2$).\"" },
  ],
});
