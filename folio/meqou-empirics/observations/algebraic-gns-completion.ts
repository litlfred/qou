import { remark } from "../../schema/builders";

export default remark({
  label: "rem:algebraic-gns-completion",
  title: "Positivity of the Markov trace and the Hilbert completion of the GNS space",
  interprets: "meqou-standard-model:prop:algebraic-gns-embedding",
  uses: ["meqou-standard-model:prop:algebraic-gns-embedding", "meqou-foundations:thm:jones-markov-trace", "meqou-standard-model:prop:wedderburn-weight-canonical"],
  cites: ["jones1985", "jones1987", "wenzl1988"],
  tags: ["gns", "markov-trace", "positivity", "temperley-lieb", "hilbert-space"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"they are not formalised in Lean\" (the classical arguments)." },
    { kind: "status", date: "2026-12-11", body: "Moved from `prop:algebraic-gns-embedding` and its proof under the result-completeness standing rules (2) and (3): positivity of the Markov trace is now the named hypothesis (P) of the proposition, and the tower, Markov, positivity, Temperley-Lieb radical and completion arguments, which have no Lean proof, are kept here." },
  ],
});
