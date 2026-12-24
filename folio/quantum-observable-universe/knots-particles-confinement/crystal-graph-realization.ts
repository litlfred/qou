import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:crystal-graph-realization",
  title:
    "The Gröbner–Shirshov order realises the crystal labelling of simple Hecke modules",
  uses: [
    "def:hecke-normal-form",
    "prop:hecke-simple-modules-restricted",
    "prop:restricted-partitions-crystal",
    "prop:basic-module-crystal-base",
    "prop:modular-branching-rule",
  ],
  cites: [
    "ariki2007finite",
    "grojnowski1999",
    "brundankleshchev2009",
    "kashiwara1991",
    "lecouvey2007",
  ],
  tags: [
    "tier:S",
    "crystal-graph",
    "kashiwara-operator",
    "highest-weight",
    "klr",
    "computational-shortcut",
    "audit-flag-13a",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Issue #18576: the modular branching of the simple modules now points at prop:modular-branching-rule, proved in Lean. No step of the background paragraph is only cited except the graded (KLR) form. The conjecture itself is unchanged." },
    { kind: "status", date: "2026-12-23", body: "Issue #18549: the identification of the graph with B(Lambda_0) now points at prop:basic-module-crystal-base, proved in Lean. Only the modular branching stays cited. The conjecture itself is unchanged." },
    { kind: "status", date: "2026-12-23", body: "Issue #18503: the good-node graph on the labels and its connectedness now point at prop:restricted-partitions-crystal, proved in Lean. The identification with B(Lambda_0) and the modular branching stay cited. The conjecture itself is unchanged." },
    { kind: "status", date: "2026-12-23", body: "The labels of the simple modules now point at prop:hecke-simple-modules-restricted, proved in Lean; the crystal operators on them stay cited. The conjecture itself is unchanged." },
    { kind: "status", date: "2026-12-15", body: "Restated (owner card \"All six as proposed\", 2026-12-15; issue #14952; answers the audit verdict FALSE of 2026-11-28): the cited labelling of simple H_n(q)-modules by the depth-n vertices of B(Λ₀) (Ariki 2007 survey Thms 3.27, 3.29, 3.31 at level one; Grojnowski 1999 Thm 14.3) is stated as background; the conjecture is now only that the GS reduction order induces it. The lean.ref to the old carrier, which encoded the false claim that every T_w is highest weight, is dropped. Superseded wording in fsh-guts retired-content/2026-12-15-t2-restatements/." },
    { kind: "deprecated", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: FALSE (as stated). Brundan–Kleshchev matches *indecomposable projectives* (p(n) of them at generic q) with crystal vertices, not the n! basis elements T_w (n = 3: 6 ≠ 3). And \"ẽ_i T_w = 0 for all i\" makes every vertex highest weight, but B(Λ₀) has exactly one highest-weight vertex (∅).", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`): `2026-09-04-conjecture-carriers-round-two.lean` (`C1`) inhabits `QOU.BraidKnot.CrystalGraphRealization` on `PUnit` with `raising := fun _ _ => none`.",
      see: "docs/audits/2026-09-04-conjecture-carriers-round-two.lean",
    },
  ],
});
