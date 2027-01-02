import { remark } from "../../schema/builders";

export default remark({
  label: "rem:molecular-spectra-identifiers",
  title: "Labelling molecular spectra by InChIKey",
  tags: ["molecular", "inchi", "spectra", "database-links", "conditional"],
  uses: ["meqou-annexes:rem:molecular-identifier-map"],
  interprets: "meqou-annexes:rem:molecular-identifier-map",
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-12",
      body: "Labelling convention only, scope (a). Molecular spectra tables are not part of this chapter yet; the diatomic and water-mode work (open PRs) is the intended consumer. Database URLs are patterns, not fetched from this session.",
    },
  ],
});
