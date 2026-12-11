import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:classical-limit-stpart",
  tracking: ["qou-8kbo"],
  title:
    "Classical-limit functor as standard-part of evaluation at $q = 1 + \\varepsilon$",
  tags: [
    "tier:P",
    "surreal-numbers",
    "classical-limit",
    "standard-part",
    "nonstandard-analysis",
    "substrate-parameter",
    "open-problem",
  ],
  uses: [
    "def:classical-limit-functor",
    "def:aether-parameter",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean: the earlier encoding was a class over free real functions, satisfied by constant zero, so it said nothing about the claim; it is in fsh-guts at retired-lean/empty-conjecture-lean-2026-12-11/ (owner card 2026-12-11, \"Retire Lean + beans (Recommended)\"). The conjecture stands with no Lean link until its objects exist; the missing objects are tracked by qou-8kbo." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): | [archimedean QOU is standard-part of surreal](#conj:archimedean-stpart) | Whole-tuple surreal replacement on $(\\mathbf{C}, \\varTheta, G, \\mathcal{S})$ | Conjecture (open) |" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The current block provides the single-functor version; the whole-tuple version is the appendix companion. Both are likely equivalent modulo functoriality." },
  ],
  cites: ["robinson1966", "berarducci-mantova2018"],
});
