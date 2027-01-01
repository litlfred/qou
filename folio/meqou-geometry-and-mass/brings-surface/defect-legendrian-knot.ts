import { remark } from "../../schema/builders";

export default remark({
  label: "rem:defect-legendrian-knot",
  renamedFrom: ["conj:defect-legendrian-knot"],
  interprets: "def:unit-particle-state",
  title: "Reading the unit defect as a Legendrian knot",
  uses: [
    "def:unit-particle-state",
    "meqou-foundations:def:categorical-reeb-derivation",
  ],
  tags: ["legendrian", "knot", "contact-geometry", "torsion-leaf"],
  cites: ["geiges2008"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Made an identification remark by owner card (relayed by swarm manager #2), verbatim option \"A Yes, one rule (Recommended)\", applying option (b) of the lot's before/after. Was conj:defect-legendrian-knot. The support of Li_q is not defined as a curve, so the Legendrian claim had no object; the Lean sibling was a def naming θ ≫ supp = zero ≫ supp over free morphisms and went to the Recycle Bin. Defining the curve γ ⊂ L_q, after which Θ|γ = 0 could be proved or refuted, is tracked in a bean." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: VACUOUS-LEAN. `θ ≫ supp = zero ≫ supp` over free morphisms; holds at θ = zero. No contact structure (A, Θ) is defined in Lean.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "status",
      date: "2026-10-10",
      body:
        "**Demoted `proposition` -> `conjecture` (bean `qou-8b0q`).** The Lean sibling is a single `def defect_legendrian_knot` that NAMES the claim; it derives nothing, and the manifest's own `validation: \"stub\"` said so. A provable kind whose Lean only names its statement is the `proof-statement-integrity` gap AGENTS.md §3b-cond item 5 defines, so the honest kind is `conjecture` until the geometric content (the $q$-torsion leaf / Reeb-derivation substrate its docstring defers to) is actually formalised. Predecessor `qou-q407` had already converted the vacuous `theorem (h : P) : P := h` form to an honest declaration; this completes the pair by fixing the block kind to match. Nothing about the mathematics changed. Blast radius measured before the relabel: **0 `uses[]` edges** reference this label, and **1** prose anchor (the auto-generated `definition-index.md`, regenerated here).",
    },
  ],
});
