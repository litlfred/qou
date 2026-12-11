import { remark } from "../../schema/builders";

export default remark({
  label: "rem:glossary-integral-domain",
  title: "Integral domain",
  tags: ["glossary", "algebra"],
  uses: [],
  defines: ["integral-domain"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): Mathlib's `IsDomain` does not require commutativity; in this paper the rings so named are commutative." },
  ],
});
