import { definition } from "../../schema/builders";

export default definition({
  label: "def:braid-depth",
  title: "Full turns and the depth of a braid",
  defines: ["pure-braid-of-strands", "full-turn-of-strands", "braid-depth"],
  tags: ["braid", "pure-braid", "pre-transcription"],
  cites: ["kassel2008"],
  uses: ["def:strand-force"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card tap by Carl 2026-12-29 19:28:47Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMHZYDLv9mMkEpAYqFATGMwa), verbatim option \"Yes, and define it in Volume I\" on \"Use the full-turn text for N26, and define it for all models?\"; his question of 19:25:20Z was \"is this maybe a SM axiom?  or something that should be in all models with a well defined least action princple, that is strictily non-decreasing?\". A definition, not an axiom. The lower central series is standard; no Lean declaration of this paper names the depth." },
  ],
});
