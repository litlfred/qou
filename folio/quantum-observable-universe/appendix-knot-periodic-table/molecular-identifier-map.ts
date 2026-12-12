import { remark } from "../../schema/builders";

export default remark({
  label: "rem:molecular-identifier-map",
  title: "Molecular identifiers (InChI) and their braid-graph reading",
  tags: ["molecular", "inchi", "database-links", "appendix", "conditional"],
  uses: ["rem:borromean-gluon-content"],
  interprets: "rem:knot-particle-dictionary",
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-12",
      body: "Conditional ansatz, scope (a). Probe and audit: `computations/probes/inchi_braid_map/`, `docs/audits/2026-12-12-inchi-to-qou-braid-map.md` (PR 13822). Database URLs are patterns and were not fetched from this session (network blocked); check each before citing.",
    },
  ],
});
