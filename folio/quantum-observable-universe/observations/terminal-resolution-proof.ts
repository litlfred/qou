import { proof } from "../../schema/builders";

export default proof({
  label: "prf:terminal-resolution",
  of: "prop:terminal-resolution",
  title: "Proof of the pair Skein nucleon identities",
  uses: ["prop:terminal-resolution", "lem:pair-skein-mass-formula"],
  lean: { ref: "qou:QOU.MassTheory.PairSkeinNucleon.terminal_resolution" },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"In Lean, `QOU.MassTheory.PairSkeinNucleon` proves (i) as `neutron_sub_proton`, the linear forms as `proton_linear` and `neutron_linear`, the determinant as `det_eq`, the inverse formulas as `up_eq` and `down_eq`, and the bijection as `injective` and `surjective`, collected in `terminal_resolution`, over any field.\"" },
  ],
});
