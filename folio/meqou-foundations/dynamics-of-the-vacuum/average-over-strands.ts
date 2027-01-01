import { definition } from "../../schema/builders";

export default definition({
  label: "def:average-over-strands",
  title: "The average over copies of a strand",
  defines: ["average-over-strands"],
  tags: ["braid", "average", "pre-transcription"],
  uses: ["def:braid-depth"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card taps by Carl 2026-12-29: 20:12:41Z \"Yes, all five\" on \"Move these general definitions to Volume I?\"; 20:12:40Z \"Yes, all six\" on \"Split rows N5, N18, N28, N47, N64 and N69 as drafted?\". The general form of the average in row N69, with n strands in place of three." },
  ],
});
