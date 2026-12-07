---
name: strangler-analytic-rest
description: Analytic strangler paydown waves 1-2 (PR 12467 merged); what is left and why
---
PR 12467 merged 2026-12-06: BraidPeriodRealisation debt 12->0 via Core/BraidPeriodGeneric; SpectralLinearIndependence via Core/SpectralLIGeneric; KloostermanSelbergDual via Core/NormSumGeneric.
Base-ring ratchet counts `[Field K]` in Core: use CommRing + Algebra ℚ + Nontrivial, units for negative exponents, Invertible 2 instead of /2.
Left: PLSampleGeom (15 polygon lemmas, Polygon is real-only; needs abstract ordered-field Polygon first); class-wrapper theorems in SpectralLinearIndependence (not_mertensEpsZeroBound, rh_li_mertens, zetaZerosLI_ordinates, frobeniusAngle_eq_pi_div_two) have no generic form. Located-cut small modules belong to level-cut/gamma threads.
Tip: lean-direct-cone needs `lean` on PATH and the .lake/packages symlink; strangler-ratchet-diff takes ~5 min, run in background.
