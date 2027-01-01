import { remark } from "../../schema/builders";

export default remark({
  label: "rem:shell-closure-tight-blocks",
  interprets: "prop:shell-closure-stability",
  title: "Primal reading and tight blocks at closures",
  uses: ["prop:shell-closure-stability", "prop:confinement-sdp"],
  tags: ["shell-closure", "frobenius-stability", "sdp-duality"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"and is not formalised\" (the packing bound)." },
  ],
});
