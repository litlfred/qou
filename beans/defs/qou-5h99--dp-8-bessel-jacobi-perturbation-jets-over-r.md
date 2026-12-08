---
# qou-5h99
$schema: bean/1.0.0
title: DP-8 Bessel / Jacobi perturbation jets over R
status: completed
type: task
priority: normal
tags:
    - constructive
    - divided-powers
created_at: 2026-11-29T14:24:43Z
updated_at: 2026-12-07T05:00:10Z
parent: qou-ifwe
---

Core/QBesselAndQJacobiPerturbationJets (classicalBesselSiegelJet ν = Σ (−1)^k X^k/(k!(ν+k)!)). 1/(k!(ν+k)!) is a product of two divided powers; check which statements need ℚ.


- **2026-12-01 (`17:07 EST` Owner Milestone Consolidation):** Re-parented from retired milestone `qou-b86f` onto unified milestone **`qou-ifwe`**.


- **2026-12-03T13:23Z (session_0151ZZJy1AVkFZ7kVUxgipSw), triage, no code:** `classicalBesselSiegelJet ν = Σ (−1)^k X^k/(k!(ν+k)!)` is integral in the Hurwitz ring after X ↦ y²: y^{ν+2k}/(k!(ν+k)!) = C(ν+2k,k)·y^{[ν+2k]}, so y^ν·J(y²) = Σ (−1)^k C(ν+2k,k) y^{[ν+2k]} ∈ ℤ⟨⟨y⟩⟩ (not yet in Lean). What needs ℚ by nature: the non-Eisenstein / IsTranscendentalFormalJet statements (they are about denominators over ℚ) and the q-jets that invert [k]_{1+ε}! (qFactJetUnit lives in ℚ[[ε]], unit because k! ≠ 0). Next step: define the Hurwitz Bessel series and prove its toHurwitz identity over ℚ plus the Bessel equation over R, in MathlibExt, using MathlibExt/HurwitzExpLog.lean.

- **2026-12-07 (session_01Qmmkt7b4Fs8C9ztoj6BeGR):** Done in PR #12737 (issue #12736): MathlibExt/HurwitzBessel.lean, besselH ν = Σ (-1)^k C(ν+2k,k) y^[ν+2k] over CommRing R, recurrence (n²−ν²)u_n + 4n(n−1)u_{n−2} = 0 and Bessel ODE besselH_ode; ℚ bridge toHurwitz_besselSiegelEven in Core. Mark completed when merged.

- **2026-12-07:** PR #12737 merged (HurwitzBessel + besselSiegelEven).
