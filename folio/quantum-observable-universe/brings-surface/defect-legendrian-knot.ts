import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:defect-legendrian-knot",
  tracking: ["qou-y2ko"],
  title: "The unit defect as a Legendrian knot",
  uses: [
    "def:unit-particle-state",
    "def:categorical-reeb-derivation",
  ],
  tags: ["legendrian", "knot", "contact-geometry", "torsion-leaf"],
  cites: ["geiges2008"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean: the earlier encoding was a predicate over free morphisms that holds at theta = zero; no contact structure is defined, so it said nothing about the claim; it is in fsh-guts at retired-lean/empty-conjecture-lean-2026-12-11/ (owner card 2026-12-11, \"Retire Lean + beans (Recommended)\"). The conjecture stands with no Lean link until its objects exist; the missing objects are tracked by qou-y2ko." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: VACUOUS-LEAN. `θ ≫ supp = zero ≫ supp` over free morphisms; holds at θ = zero. No contact structure (A, Θ) is defined in Lean.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "status",
      date: "2026-10-10",
      body:
        "**Demoted `proposition` -> `conjecture` (bean `qou-8b0q`).** The Lean sibling is a single `def defect_legendrian_knot` that NAMES the claim; it derives nothing, and the manifest's own `validation: \"stub\"` said so. A provable kind whose Lean only names its statement is the `proof-statement-integrity` gap AGENTS.md §3b-cond item 5 defines, so the honest kind is `conjecture` until the geometric content (the $q$-torsion leaf / Reeb-derivation substrate its docstring defers to) is actually formalised. Predecessor `qou-q407` had already converted the vacuous `theorem (h : P) : P := h` form to an honest declaration; this completes the pair by fixing the block kind to match. Nothing about the mathematics changed. Blast radius measured before the relabel: **0 `uses[]` edges** reference this label, and **1** prose anchor (the auto-generated `definition-index.md`, regenerated here).",
    },
  ],
});
