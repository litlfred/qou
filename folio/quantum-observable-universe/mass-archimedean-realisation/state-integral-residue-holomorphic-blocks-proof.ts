import { proof } from "../../schema/builders";

export default proof({
  label: "prf:state-integral-residue-holomorphic-blocks",
  title: "Proof of the state-integral pole-residue, Hahn–Exton block and Stokes-invariance identities",
  uses: ["thm:state-integral-residue-holomorphic-blocks"],
  cites: ["andersen-kashaev2014", "garoufalidis-kashaev2015", "garoufalidis-kashaev2017", "garoufalidis-gu-marino2023peacock"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal status of the cited input: \"are all cited; their Lean statements are pending.\"" },
  ],
});
