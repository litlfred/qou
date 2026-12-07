import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:blowup-yekutieli",
  label: "rem:blowup-yekutieli-sobolev",
  title: "Blowup as a finite obstruction level (heuristic)",
  tags: ["blowup", "yekutieli", "obstruction", "sobolev", "navier-stokes"],
  uses: ["def:blowup-yekutieli", "prop:descent-condition"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Section \"Blowup as cohomological obstruction\" of the former def:blowup-yekutieli, moved here in its original wording when that block was reclassified as def:blowup-yekutieli (owner: \"Fix all as proposed\", 2026-12-07)." },
  ],
});
