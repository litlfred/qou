# Muon Conditional, 2026-12-18: probe outputs and reports

Audit: `docs/audits/2026-12-18-muon-conditional-six-step.md`. Lean: `QOU/MassTheory/MuonConditional/`.

This folder holds the preregistrations, reports, outputs and exact data (`attackA/tp.json`, `tm.json`: exact twisted torsions of 4₁ over ℚ(ω)). The numeric comparison scripts (mpmath working precision, quadrature, SnapPy geodesics, PSLQ) are kept out of the repository, following the precedent of #14375 under the non-exact compute ratchet (milestone qou-sdx0). They stay in the project folder `muon-conditional-2026-12-18/` (attackA/, attackB/, attackC/, round2/). No proof depends on them; they are comparison rows only.
