import { proof } from "../../schema/builders";

export default proof({
  label: "prf:crystal-r-matrix-sub-lemma",
  title: "Proof of the pole order of the seminormal diagonal entry",
  uses: ["prop:crystal-r-matrix-sub-lemma"],
  cites: ["hoefsmit1974", "wenzl1988"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal status of the cited input: \"This identification is taken from those sources; its Lean statement is pending.\"" },
  ],
});
