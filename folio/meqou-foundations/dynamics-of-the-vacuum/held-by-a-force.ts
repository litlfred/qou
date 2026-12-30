import { definition } from "../../schema/builders";

export default definition({
  label: "def:held-by-a-force",
  title: "When a force holds a body together",
  defines: ["held-by-a-force"],
  tags: ["braid", "force", "body", "pre-transcription"],
  uses: ["def:bodies-by-turns", "def:strand-force", "prop:independent-strands-meet", "def:braid-depth"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card taps by Carl 2026-12-29: 20:12:41Z \"Yes, all five\" on \"Move these general definitions to Volume I?\". The draft said: for every division of its strands into two groups, the braid is not a phase times a braid on each group; and that the step that sorts the strands had to be written out. It is the sorting braid here." },
  ],
});
