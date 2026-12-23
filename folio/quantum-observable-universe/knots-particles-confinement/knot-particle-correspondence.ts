import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:knot-particle-correspondence",
  title:
    "Knot--particle correspondence via $q$-Schur--Weyl duality",
  tags: ["knot", "particle", "dictionary", "schur-weyl", "markov-trace"],
  lean: { ref: "qou:QOU.Braiding.knot_particle_correspondence",
    validation: "not_checked",
  },
  cites: ["jones1987", "rolfsen"],
  uses: ["def:hadron", "prop:knot-eigenbasis-complete", "def:localized-knot"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Lean statement pending for the cited input that the closures give infinitely many link types; the q-Schur-Weyl labelling is prop:knot-eigenbasis-complete (moved from prose)." },
    { kind: "note", date: "2026-12-14", body: "Lean statement pending for the cited Markov-trace normalisation of the link invariant (moved from prose)." },
  ],
});
