import { proof } from "../../schema/builders";

export default proof({
  label: "prf:interface-never-realises-isospin-weight",
  of: "cor:interface-never-realises-isospin-weight",
  title: "Proof that the interface never realises an isospin weight",
  uses: ["cor:interface-never-realises-isospin-weight", "prop:interface-band-between-isospin-weights"],
  lean: { ref: "qou:QOU.QBeta.GramSignature.interface_never_equals_isospin_weight" },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"In Lean, `interface_never_equals_isospin_weight` takes those two inequalities and the bounds on $d$ as hypotheses, obtains the strict inequalities from `band_strictly_between`, and closes with `ne_of_gt` and `ne_of_lt`.\"" },
  ],
});
