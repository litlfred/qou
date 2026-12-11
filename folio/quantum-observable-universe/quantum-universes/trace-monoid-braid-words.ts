import { remark } from "../../schema/builders";

export default remark({
  label: "rem:trace-monoid-braid-words",
  title: "Braid words as a partially commutative monoid",
  tags: ["braid", "concurrency", "trace-monoid", "temporal-braiding"],
  interprets: "def:quantum-universe",
  uses: ["def:quantum-universe"],
  cites: ["cartier-foata1969", "mazurkiewicz1977", "diekert-rozenberg1995", "garside1969", "elrifai-morton1994"],
  authorNotes: [
    { kind: "note", date: "2026-12-10", body: "Owner card 2026-12-10, verbatim option: \"Trace-monoid remark, cited\". Related bean: qou-qs2b (asynchronous kite frontier). Cited background only; no new claim." },
  ],
});
