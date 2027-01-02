import Mathlib.Tactic

/-!
# An exponential sum is never a non-constant affine function on a long window

Block `prop:wigner-hh2-nonzero`, step 3 (the only step that is a computation
inside a ring; steps 1 and 2, flatness by the diamond lemma and the lift of the
Casimir, are by hand on the page, because Mathlib has no Hochschild cohomology).

Key step of `prop:wigner-hh2-nonzero`: the grading derivation of `U_q(sl₂)` is
not inner. On the simple module of dimension `n` an element of the weight-zero
part acts on the weight vector `v_j` by `c₀ + Σ_{t ∈ S} a_t v_t^j`, where the
`v_t = q^t` are finitely many values different from `1` that do not depend on
`n`; an inner grading derivation would force this to equal `c - j`.

`exp_sum_ne_affine`: over an integral domain, if `v_t ≠ 1` for every `t ∈ S`
and `β ≠ 0`, then `c₀ + Σ_{t ∈ S} a_t v_t^j = α + β j` cannot hold for all
`j ≤ |S| + 1`.

Proof: apply `g(j) = f(j+1) - u f(j)` with `u = v_s`. It kills the `s` term,
keeps the others (with factor `v_t - u`), and sends `α + β j` to an affine
function of slope `β(1 - u) ≠ 0`. Induct on `S`; with `S = ∅` a constant
cannot equal a function of non-zero slope at two points.
-/

namespace QOU.BringsSurface.WignerHH2

open Finset

theorem exp_sum_ne_affine {R ι : Type*} [CommRing R] [IsDomain R] [DecidableEq ι]
    (S : Finset ι) (v : ι → R) (hv : ∀ t ∈ S, v t ≠ 1) :
    ∀ (c₀ α β : R) (a : ι → R), β ≠ 0 →
      ¬ (∀ j : ℕ, j ≤ S.card + 1 →
          c₀ + ∑ t ∈ S, a t * v t ^ j = α + β * j) := by
  induction S using Finset.induction_on with
  | empty =>
    intro c₀ α β a hβ h
    have h0 := h 0 (by simp)
    have h1 := h 1 (by simp)
    simp at h0 h1
    apply hβ
    linear_combination h0 - h1
  | @insert s S hs ih =>
    intro c₀ α β a hβ h
    have hvS : ∀ t ∈ S, v t ≠ 1 := fun t ht => hv t (mem_insert_of_mem ht)
    have hus : v s ≠ 1 := hv s (mem_insert_self s S)
    set u := v s
    have hu : (1 : R) - u ≠ 0 := sub_ne_zero.mpr (Ne.symm hus)
    refine ih hvS (c₀ * (1 - u)) (α * (1 - u) + β) (β * (1 - u))
      (fun t => a t * (v t - u)) (mul_ne_zero hβ hu) ?_
    intro j hj
    have hcard : (insert s S).card = S.card + 1 := card_insert_of_notMem hs
    have e1 := h (j + 1) (by omega)
    have e0 := h j (by omega)
    rw [sum_insert hs] at e1 e0
    have key : ∑ t ∈ S, a t * (v t - u) * v t ^ j
        = ∑ t ∈ S, a t * v t ^ (j + 1) - u * ∑ t ∈ S, a t * v t ^ j := by
      rw [mul_sum, ← sum_sub_distrib]
      refine sum_congr rfl fun t _ => ?_
      ring
    rw [key]
    push_cast at e1 e0 ⊢
    linear_combination e1 - u * e0

end QOU.BringsSurface.WignerHH2
