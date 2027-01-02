import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:removable-curls-force-a-disc",
  title: "Removable curls force a circle that bounds a disc",
  tags: ["braid-closure", "skein-algebra", "curl", "temperley-lieb", "brings-surface"],
  lean: {
    ref: "qou:QOU.BraidClosurePlacement.removable_curls_iff_disc",
    validation: "leanok",
  },
  uses: ["def:braid-closure", "def:brings-surface"],
  proofs: ["prf:removable-curls-force-a-disc"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body:
        "Owner 2026-12-27 14:27Z, verbatim: \"I think the paper is the middle one but can we try to derive?\" Owner card, verbatim option: \"Add it, merge when green\". Owner 14:36Z, verbatim: \"Make sure you backfill the citation\". Done for nonseparating loops: `QOU.CurlOnOddLoop.curl_not_removable` proves by a parity argument that no curl along such a loop is removable. Only the case of a separating loop that does not bound a disc still rests on the cited basis theorem (a hypothesis of `independent_loop_excluded`). Bean qou-geoc.",
    },
  ],
});
