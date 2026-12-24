---
name: leitner-ugb-errata-lean
description: Thesis (leitner2005) and UGB errata formalised in Lean; PR 11201 / issue 11200; Lean env notes
metadata:
  type: project
  modified: 2026-12-04T06:53:21.739Z
---
2026-12-04: errata of the 2005 thesis and of UGB (Leitner–Pawloski) formalised in PR 11201 (issue 11200):
Leitner2005/Thesis/Errata.lean, ErrataFormalGroupLaw.lean, UGB/UnitalGroebner/Errata.lean; 11 `rem:erratum-*-lean` blocks.
New proposed (unsettled) erratum: UGB Theorem 2 note (c), literal Õ(G) reading fails (x² in (x)).
Not formalised: E5.3/E5.6 (Lucas/Kummer), E5.10, E6.15 gaps, Prop 6.2.9 itself, full Prop 2.2.5.

**Why:** user asked "do all" errata, Lean-formalised with proofs updated.
**How to apply:** Leitner2005 oleans are NOT in the lake cache; build them lean-direct (Basic first). `partial` is a Lean keyword. Prod-algebra Submodule.span needs `letI : Module _ _ := Algebra.toModule` to avoid instance clash.
2026-12-04 backfill (same PR 11201, head d495a60d9): Leitner2005.Thesis.multiplicative (fixed broken ref), UGB.UnitalGroebner.MainTheorem.theorem2_free (Thm 2, free algebra), UGB.UnitalGroebner.Defs (Defs 3.4-5.3 general). Proposed unsettled erratum: UGB Cor 9 needs g free (Cohn 1963). Open gaps: beans qou-y5ov (Dist(G) items), qou-rako (general-A Thm 2/8).
