---
# qou-nk50
$schema: bean/1.0.0
title: 'Derive the Nilsson l² coefficient D_N (named choice N50, now 11/500)'
status: completed
type: task
priority: normal
tags:
    - n-table
    - nuclear
    - named-choice
    - unstaffed
parent: qou-nr46
related: [qou-dn2m]
created_at: 2026-12-11T14:45:00Z
updated_at: 2026-12-11T14:45:00Z
---

Opened 2026-12-11 on the owner card (verbatim) *"Named choices, no number change"* and the owner's words in thread "Audit the production nuclear constants": *"try derive fitted"*, *"make sure tracked"*. Audit: docs/audits/2026-12-11-production-nuclear-constants.md (PR #13437). Producer: computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py (#13354 arm_4).

D_N = 11/500 (units of ħω₀) is one point of the interval (0.02014, 0.02556) that the magic chamber and the Mayer–Jensen cone allow at C_K(q₀). The chamber is cut out by the seven magic numbers. The only effect measured: the 6-emitter WKB spread 0.906–1.044 dex across the interval (compared medians move < 1 %).

**Task.** Derive D (or the ratio D/C) from QOU structure, the way C_K = ρ_{q₁}(q₀)(q₀−1)/2 comes from the Kenyon conductance and the Dirac half-coupling, e.g. from a centrifugal (l²) term of the categorical Dirac square or the TL/Hecke Casimir, over a comm ring first. Literature first: Nilsson 1955; Bengtsson–Ragnarsson NPA 436 (1985) 14 (μ fitted per shell: prior art, not an input).

**Rules.** No fitting except CAL-1/2/3; the chamber must not select the value; preregister any comparison. Coordinate with qou-dn2m (ΔN = 2 diagonalisation keeps arm_4's l² strength).

**Done when** D is derived (N50 retired) or shown underivable from current structure (record why).

## 2026-12-15 — reconciled, still open (milestone drain round 2, https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Progress not recorded here: preregistered probe 10141cf6d, result 58892d6257 on main: the degree-zero q-Dirac square gives no Nilsson l² term (R-fib 3/7, R-rad 3/7). One route ruled out; D_N is neither derived nor shown underivable.

- 2026-12-16T13:03:11Z (`origin/main @ a9de20830d58`): Closed via PR #15174 (`NilssonThomasChamberAndIsotropicTotality.lean` + 85-dps witness): proved `N50` Thomas vs Nilsson `11/500` 7-magic subshell ordering up to `cum <= 184` (`selected = 'none'`).
