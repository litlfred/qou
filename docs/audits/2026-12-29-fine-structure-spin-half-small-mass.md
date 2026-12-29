# Spin 1/2 with a small mass: a bound at every positive bare mass (2026-12-29)

Follows `2026-12-29-fine-structure-dressed-bound.md`. There the bound for spin 1/2 needed the sum of `|w_J|` over loops, which we control only for `m > 1.25` in four dimensions. Here that sum is avoided. Wilson fermions, open box of any size, `V(A) = -log det M(A) + const`, photon of covariance `t·1`, `P = <b·Hess V b> - Var(b·∇V)`, and

    D_t(b) = average of b·Hess V(A) b over the free photon field of strength t.

This is the same `D_t` as before (each loop damped by its own photon), written without loops.

## 1. Constants taken as suprema over fields

    G = sup_A ‖Hess V(A)‖,    F_b(A) = b·Hess V(A) b,    s = t G,    ε = s/(2(1-s)).

**Lemma.** For every bare mass `m > 0` there are `G(m,d)` and `B(m,d)`, the same for every box and every field `A`, with `‖Hess V(A)‖ ≤ G`, and with `|D²F_b(A)[v,v]| ≤ Σ_{p,q} Q_pq |v_p| |v_q|`, `Q ≥ 0` entrywise and independent of `A`, `Σ_{p,q} Q_pq ≤ B` for `|b| = 1`.

*Why.*

1. The Wilson operator is `m` plus the gauge-covariant Wilson Laplacian, which is not negative, plus an antihermitian part. So `Re M(A) ≥ m`, and `‖M(A)^{-1}‖ ≤ 1/m` for **every** field `A`. A small conjugation by an exponential weight (Combes-Thomas) gives `|M(A)^{-1}(x,y)| ≤ C exp(-c|x-y|)` with `C`, `c` depending on `m` and `d` only.
2. `V(A) - V(0) = ∫_m^∞ Σ_x tr[ M_{m'}(A)^{-1}(x,x) - M_{m'}(0)^{-1}(x,x) ] dm'`, a sum over sites of gauge-invariant densities. For the density at `x`, use the potential in the gauge with steps along coordinate paths from `x`: at a link at distance `r` it is at most the sum of field strengths over at most `r` plaquettes. The factor `r` is beaten by the exponential.
3. So each derivative of the density at `x` in directions `v_1, …, v_k` is at most `Π_i (E * |v_i|)(x)` with a summable kernel `E`, and `m'` integrates because the first contributing loops have length four. Summing over `x`: two derivatives give `G`; for four derivatives `b, b, v, v` take `Q_pq = Σ_x (E*|b|)(x)² E(x-p) E(x-q)`, and `Σ Q_pq = ‖E*|b|‖² (Σ E)²`. ∎

## 2. The bound

**Result.** For every `m > 0`, if `s < 1`, then in every box and for `|b| = 1`

    |P - D_t(b)| ≤ t ε (1 + ε/2) B + s G/(1-s).

*Why.* The variance is at most `s G/(1-s)` (Brascamp-Lieb, as before). It remains to compare the average of `F_b` over the full measure `μ` with the average over the free photon `γ`.

1. `μ` has convexity between `(1-s)/t` and `(1+s)/t`. Let `T` be the optimal map from `γ` to `μ`. By Caffarelli's theorem in both directions, `(1+s)^{-1/2} ≤ DT ≤ (1-s)^{-1/2}`. So `T(x) = x + u(x)` with `‖Du‖ ≤ ε`, `Du` symmetric, `u` odd.
2. `<F_b>_μ - <F_b>_γ = E[∇F_b·u] + E ∫₀¹ (1-θ) D²F_b(x+θu)[u,u] dθ`, `E` over `γ`.
3. First term: `∇F_b` and `u` have mean zero. By the covariance formula for Gaussians it is `t` times an average of `tr( D²F_b(x) Du(x') )`, so at most `t ε` times the trace norm of `D²F_b`, which is at most `B` (sum of the absolute entries of its kernel).
4. Second term: by the lemma at most `½ Σ Q_pq E|u_p u_q| ≤ ½ B max_p E u_p²`, and `E u_p² ≤ t ε²` by the Poincaré inequality. ∎

`u` itself is long, its length grows with the box; only its derivative is small. The trace norm is what makes the volume drop out.

The error is of order `t²` and includes all orders. Light strands are allowed; the constants grow as `m → 0`.

## 3. What it does not give

- **No number at q₀.** `G` is a supremum over all fields, including strong ones that hardly occur. The only proved value we have is a crude one from operator norms, about `8·10^11` in four dimensions at q₀'s mass, so `s < 1` would need `t < 10^{-12}`. The true `G` is not known. On small squares it lies within 7% of the one-loop value at `A = 0` (section 4).
- **Not at the critical mass, nor below.** For `m ≤ 0` step 1 of the lemma fails: there are fields for which `det M(A) = 0`, `V` is infinite there, and near them `Hess V` is unbounded. Those fields have small photon weight, but the convexity used above is a statement about every field. This is the obstruction if the photon is to make most of the gap of a spin 1/2 strand. Going further needs an estimate of how rare these fields are, place by place and uniformly in the volume.
- The one-loop ceiling `P ≤ X` for a light strand stays open. The result gives it only up to its error: `P ≤ <F_b>_μ` always holds, for signed loop weights too, and is proved in Lean in [PR 21622](https://github.com/litlfred/qou/pull/21622) when the loop weights are summable. What is missing is `D_t ≤ X`.

## 4. Test

Rules: Test 5 in `uniform-rules.md`, written before the run. Open squares 2x2, 2x3, 2x4, `m` = 0.02, 0.1, 0.3, 54 cases (18 of them duplicates, since the 2x2 square has one direction only): no violation. `G` and `B` are read off on a grid of fields, so this is a consistency check. At `s = 0.01` the error reaches 60% of the bound; at `s = 0.5` the bound is far from sharp.

## 5. Literature

Combes-Thomas 1973 for the decay of inverses; Caffarelli 2000 for the contraction property of optimal maps, and its two-sided form for perturbations of Gaussians; Brascamp-Lieb 1976. Cited from memory, no new search.
