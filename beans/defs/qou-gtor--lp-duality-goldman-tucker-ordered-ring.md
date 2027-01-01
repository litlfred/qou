---
# qou-gtor
$schema: bean/1.0.0
title: "LP duality with strict complementarity (Goldman-Tucker) over every linearly ordered commutative ring"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T13:44:00Z
updated_at: 2026-12-27T13:44:00Z
parent: qou-5vkl
targets:
    - 'prop:lp-strong-duality'
    - 'prop:confinement-nf-partial-proof'
---

Strong duality is proved only over the reals, and seven other pages cite it. Prove it over every linearly ordered commutative ring, with free variables and equations, and replace the citations by links. Issue 20747. Lean: ToricConicOpt/OrderedRingDuality.lean.

## Done when

- Lean without `sorry`, a page with its proof, links in place of the citations.
- An agent other than the author reads and signs here. (Signed 2026-12-27.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at fbbc555202: the page, its proof page, the Lean file, and the nine pages that link to it. **Signed on one condition, about one of the nine pages.** The theorem and its proof are right, and the text agrees with the Lean.

**The nine pages.**

- Eight are right. `confinement-lp-dual`, `lp-dual-stability-proof`, `shell-filling-rule-proof` and `operator-selection-lp-degeneracy` are programs over the real numbers with an optimum, or feasible and bounded, so item 3 applies. `confinement-nf-partial-proof` and its proof use item 3 for a program with feasible points on both sides; the derivation of the inhomogeneous Farkas lemma from the homogeneous one is right over a field. `lp-duality-hypothesis-class` links to an existing proof. `adiabatic-confinement-gap-stability-proof` works over an ordered ring and needs weak duality only, which is what it links to.
- **Condition: `spin-involution-lp-dual-invariance-proof`, step 5.** The algebra there is over an arbitrary commutative ring, by the definition of a spin involution. Step 5 says that a finite primal optimum is attained by the dual with the same value. Over a ring that is true only up to a positive multiplier. Also, equal optimal values give n·y₀ = n·y₀', which says nothing about y₀ when n_target = 0. Strong duality is not needed here. The dual constraint is y₀ τ(β*β x) + Σ y_λ τ(π_λ x) = τ(c x) for all x. Put σ(x) for x and use τ(a σ(x)) = τ(σ(a) x). The result is the dual constraint for σ(β)*, with the same y₀ and with the prices permuted by σ. So σ carries dual points to dual points with the same y₀ and the same objective, and the optimal y₀ are the same, over every linearly ordered commutative ring and for every n_target. This replaces step 5 and the link, and the statement stays as it is.

**Independent program.** For 400 random integer programs with at most two rows and two columns, with equations and free variables, a direct search found (s, x, λ) with all the properties of the proof page, and equal objectives whenever s > 0. In 31 of them the smallest s that the search found was greater than 1.

**Lean** compiled again from the sources of the project files at that commit: no errors, no `sorry`, only the three standard axioms for the six main theorems.

Advice, not conditions: `confinement-nf-partial-proof` can name its field, since its proof divides. `lp-dual-stability-proof` and `confinement-nf-partial-proof-proof` link to `prop:ordered-ring-farkas` in the text but do not list it under `uses`.

**Condition met at 14596c6431:** step 5 moves the dual constraint by σ and uses no duality theorem, as `LPData.dfeas_transfer` and `LPData.dual_var_invariant` do. The field of `confinement-nf-partial-proof` is named and the two missing dependencies are listed.

**Condition settled, read at 14596c6431.** Step 5 carries the dual constraint over by the involution, with the same y₀ and the prices permuted. It uses no duality theorem and holds over every ordered commutative ring and for every n_target.
