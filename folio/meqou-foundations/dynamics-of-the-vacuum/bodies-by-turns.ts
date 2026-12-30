import { definition } from "../../schema/builders";

export default definition({
  label: "def:bodies-by-turns",
  title: "Bodies joined by full turns",
  defines: ["rung-body", "rung-body-extra-strand", "commutator-body"],
  tags: ["braid", "body", "pre-transcription"],
  uses: ["def:braid-depth"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card taps by Carl 2026-12-29: 20:12:41Z \"Yes, all five\" on \"Move these general definitions to Volume I?\". Definitions, not axioms." },
  ],
});
