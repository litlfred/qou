import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:hecke-baer-star-generic",
  label: "rem:hecke-baer-star-generic-corollary",
  title:
    "Central primitive idempotents as a complete system of central projections",
  lean: { ref: "qou:QOU.BraidKnot.CentralProjections.central_projections_every_item" },
  tags: ["hecke-algebra", "baer-star", "central-idempotent", "bar-involution"],
  uses: [
    "prop:hecke-baer-star-generic",
    "prop:explicit-central-idempotent",
    "thm:explicit-central-idempotent-cross-checks",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elwz. Lean: BraidKnotOctonion/CentralProjections.lean, over the fraction ring of a domain, with q not a root of unity." },
  ],
});
