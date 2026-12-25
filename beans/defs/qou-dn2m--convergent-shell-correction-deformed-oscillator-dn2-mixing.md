---
# qou-dn2m
$schema: bean/1.0.0
title: 'Convergent shell correction for the C1 deformation energy: full deformed-oscillator diagonalisation with ΔN = 2 mixing'
status: completed
type: task
priority: normal
tags:
    - accuracy-frontier
    - nuclear
    - q-alpha
    - unstaffed
parent: qou-10v9
related: [qou-9t44]
created_at: 2026-12-11T12:25:00Z
updated_at: 2026-12-25T16:50:00Z
---

Opened 2026-12-11 on the owner card (verbatim): *"Close; bean for ΔN=2 mixing (Recommended)"*. **Not started.** Tracking only.

**Why.** qou-9t44 (C1, #13422; C1′, #13426) was refuted. Arm_4's `l²` centroid term together with the single-j coupling (which grows like `N + 3/2`) gives a Strutinsky shell correction that does not converge in `N_max`: about 0.45 MeV per added shell, at (β₂, γ, β₄) = (0.35, 60°, 0.12).

**Task.** Replace the single-j projection by a full diagonalisation of the deformed oscillator in a stretched or cylindrical basis.
- Include the ΔN = 2 couplings of `r²Y₂μ` and `r²Y₄₀`, and keep arm_4's spin-orbit and `l²` strengths. The `l²` term must keep its `⟨l²⟩_N` subtraction. Any `N`-dependence of the `l²` coefficient must be **derived**, never fitted. (Bengtsson–Ragnarsson `μ_N` is prior art, not an input.)
- First show that the spectrum is bounded below shell by shell at the C1 grid corners, and that the Strutinsky plateau exists. Then reuse C1's `E_def`, grid, scope and arms.

**Rules.** NO FITTING, EXCEPT CAL-1/2/3. A preregistration (convergence rule in `N_max` with a justified cap, plateau check, target band `Q_α` 180–209 against arm_4, `selected = "none"`) is committed **before any run**. Run under `heavy.lock`, checkpointed. Literature first: Nilsson 1955; Brack et al. RMP 44 (1972) 320; Bengtsson & Ragnarsson NPA 436 (1985) 14.

**Done when.** A preregistered arm with a converged (< 1 keV) shell correction is scored on all 1,051 `Q_α`, 2,548 B and 1,009 `Q_β⁻` against arm_4, and the owner is asked "promote to production?".

## 2026-12-12 status (recorded by the handoff-bean thread from the dn2m thread)

The status "not started" is stale. Draft PR #13543 (head 12ccf4f717) has run stages 1 to 6: stage 1 refuted at N_max 32; stage 1' converged at N*=23 under 1 keV; stage 2 Q_alpha 180-209 error 32.47 to 16.35 %; stage 3 full range refuted (18.44 to 25.89 %); stages 6' to 6'''' phase-shift / l2 follow-up. Nothing promoted; production stays arm_4. Scope (a).


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Physics/research group: card "Run preregistered probes on three production-relevant research gaps now?" posted in the thread (rec. A: dn2m, edt7, 48is probes; others get one-line scopes).


## 2026-12-15 — owner card follow-up (thread "Probe lattice stiffness and anisotropy")
The probe asked for on the owner card already exists: draft PR #13543 (head 12ccf4f717, last updated 2026-12-12) ran stages 1 to 6, converged at N* = 23 under 1 keV and refuted the arm over the full Q_alpha range (18.44 to 25.89 %). Nothing is promoted. That PR's thread owns the next step, which is the owner's "promote?" question if any stage passes.

## 2026-12-22 note (thread "Prove the 3D binding network conjectures")

qou-11j1 now tracks settling conj:deformed-level-pairing-shell; this item stays the compute route (draft PR #13543).

## 2026-12-25 completed (thread "Diagonalise the ΔN=2 deformed oscillator")

Done criterion met. Stage 19 (PR #19330, checks #19340, merged) scored the converged arm on all three sets: certificate 0.949 keV at Z, N ≥ 49. B 2548 median 0.564 %, Q_α 1051 20.10 %, Q_β⁻ 1009 two-mass 11.75 %, against arm_4's 0.557 %, 17.93 % and 11.98 %. Carl tapped a Selected Q_β row (PR #19382). The conjecture itself stays with qou-11j1.
