import { remark } from "../../schema/builders";

export default remark({
  label: "rem:trace-monoid-braid-words",
  title: "Braid words, the braid relation, and the causal reading",
  tags: ["braid", "concurrency", "trace-monoid", "temporal-braiding", "weak-order"],
  interprets: "prop:trace-prefix-causal-site",
  uses: ["def:quantum-universe", "prop:trace-prefix-causal-site", "prop:trace-normal-form", "prop:three-strand-prefixes-not-stable"],
  cites: ["cartier-foata1969", "mazurkiewicz1977", "diekert-rozenberg1995", "garside1969", "elrifai-morton1994"],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "Issue #18316: the normal form and the computation on three strands are now proved propositions (prop:trace-normal-form, prop:three-strand-prefixes-not-stable) and no longer cited or checked by hand here." },
    { kind: "note", date: "2026-12-10", body: "Owner card 2026-12-10, verbatim option: \"Proposition + Lean core (Recommended)\": the cited remark now interprets prop:trace-prefix-causal-site. The hexagon and N5 computation in B_3^+ is a finite check by hand; the comparison-lemma equivalence is cited (Johnstone, Elephant C2.2.3), not proved. Related beans: qou-t7mn, qou-qs2b." },
  ],
});
