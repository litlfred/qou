import { remark } from "../../schema/builders";

export default remark({
  label: "rem:molecular-identifier-map",
  title: "Molecular identifiers (InChI) and their braid-graph reading",
  tags: ["molecular", "inchi", "database-links", "appendix", "conditional"],
  uses: ["rem:borromean-gluon-content"],
  interprets: "meqou-standard-model:rem:knot-particle-dictionary",
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: The molecule table `computations/probes/inchi_braid_map/molecule_table.json` holds the full strings." },
    {
      kind: "status",
      date: "2026-12-12",
      body: "Conditional ansatz, scope (a). Probe and audit: `computations/probes/inchi_braid_map/`, `docs/audits/2026-12-12-inchi-to-qou-braid-map.md` (PR 13822). Database URLs are patterns and were not fetched from this session (network blocked); check each before citing.",
    },
  ],
});
