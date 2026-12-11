---
# qou-dn2m
$schema: bean/1.0.0
title: 'Convergent shell correction for the C1 deformation energy: full deformed-oscillator diagonalisation with ΔN = 2 mixing'
status: todo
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
updated_at: 2026-12-11T12:25:00Z
---

Opened 2026-12-11 on the owner card (verbatim): *"Close; bean for ΔN=2 mixing (Recommended)"*. **Not started.** Tracking only.

**Why.** qou-9t44 (C1, #13422; C1′, #13426) was refuted. Arm_4's `l²` centroid term together with the single-j coupling (which grows like `N + 3/2`) gives a Strutinsky shell correction that does not converge in `N_max`: about 0.45 MeV per added shell, at (β₂, γ, β₄) = (0.35, 60°, 0.12).

**Task.** Replace the single-j projection by a full diagonalisation of the deformed oscillator in a stretched or cylindrical basis.
- Include the ΔN = 2 couplings of `r²Y₂μ` and `r²Y₄₀`, and keep arm_4's spin-orbit and `l²` strengths. The `l²` term must keep its `⟨l²⟩_N` subtraction. Any `N`-dependence of the `l²` coefficient must be **derived**, never fitted. (Bengtsson–Ragnarsson `μ_N` is prior art, not an input.)
- First show that the spectrum is bounded below shell by shell at the C1 grid corners, and that the Strutinsky plateau exists. Then reuse C1's `E_def`, grid, scope and arms.

**Rules.** NO FITTING, EXCEPT CAL-1/2/3. A preregistration (convergence rule in `N_max` with a justified cap, plateau check, target band `Q_α` 180–209 against arm_4, `selected = "none"`) is committed **before any run**. Run under `heavy.lock`, checkpointed. Literature first: Nilsson 1955; Brack et al. RMP 44 (1972) 320; Bengtsson & Ragnarsson NPA 436 (1985) 14.

**Done when.** A preregistered arm with a converged (< 1 keV) shell correction is scored on all 1,051 `Q_α`, 2,548 B and 1,009 `Q_β⁻` against arm_4, and the owner is asked "promote to production?".
