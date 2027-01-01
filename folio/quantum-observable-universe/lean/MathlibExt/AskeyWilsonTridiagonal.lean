/-
Copyright (c) 2026 Carl Leitner. Released under CC BY 4.0.

# Tridiagonality from the Askey–Wilson relation

The Casimirs `A = Ω₁₂` and `B = Ω₂₃` of `U_q(sl₂)^{⊗3}` satisfy the Askey–Wilson relation
`B²A − βBAB + AB² + ρA = (central)·B + (central)`, with `β = q² + q⁻²` and
`ρ = ((q + q⁻¹)/(q − q⁻¹))²`. On the depth-`n` highest-weight space of `M(λ)^{⊗3}` the
central elements are scalars, so `B` (diagonal in its eigenbasis, eigenvalues `θ_j`) commutes
with `B²A − βBAB + AB² + ρA`. This file proves, ring-first and without fractions:

* `tdPoly_factor`: the factorisation of `x² − βxy + y² + ρ` at `x = c(u + u⁻¹)`,
  `y = c(v + v⁻¹)`, `β = b + b⁻¹`, `ρ = c²(b − b⁻¹)²`;
* `td_entry`: the commutation relation forces `(θ_j − θ_k)·P(θ_j, θ_k)·A_{jk} = 0`;
* `tridiagonal_at_endpoint`: with `u_j = Q^{2λ − 2j + 1}` (the Casimir parameter of
  `M(2λ − 2j)`, `b = Q²`, `Q` of infinite order, over a domain), at `λ = −1` and at `λ = n`
  every entry `A_{jk}` with `|j − k| ≥ 2` vanishes: `A` is tridiagonal.

The Askey–Wilson relation itself is checked by an exact computation in the PBW basis of
`U_q(sl₂)^{⊗3}` (`computations/probes/n18_braided_fock_levels/integral_weights/
askey_wilson_relations_check.py`, with an independent matrix check beside it); here it enters as
the hypothesis `h` of `tridiagonal_at_endpoint`.
-/
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace MathlibExt.AskeyWilsonTridiagonal

section Poly

variable {R : Type*} [CommRing R]

/-- The tridiagonal polynomial `x² − βxy + y² + ρ`. -/
def tdPoly (β ρ x y : R) : R := x ^ 2 - β * x * y + y ^ 2 + ρ

/-- Factorisation of the tridiagonal polynomial at Casimir-type eigenvalues, with the inverses
`w = u⁻¹`, `z = v⁻¹`, `b' = b⁻¹` given as hypotheses (no fractions). -/
theorem tdPoly_factor (c u w v z b b' : R) (hu : u * w = 1) (hv : v * z = 1) (hb : b * b' = 1) :
    b ^ 2 * u ^ 2 * v ^ 2 *
        tdPoly (b + b') (c ^ 2 * (b - b') ^ 2) (c * (u + w)) (c * (v + z)) =
      c ^ 2 * ((u * v - b) * (b * u - v) * (u - b * v) * (b * u * v - 1)) := by
  unfold tdPoly
  linear_combination
    (c ^ 2 * (-b ^ 2 * v ^ 2 * (b * u * v + b * u * z + b' * u * v + b' * u * z - 2 * u ^ 2
      - u * w - 1))) * hu +
    (c ^ 2 * (b ^ 2 * u * (-b * u ^ 2 * v - b * v - b' * u ^ 2 * v - b' * v + 2 * u * v ^ 2
      + u * v * z + u))) * hv +
    (c ^ 2 * (-u * v * (2 * b ^ 2 * u * v - b * b' * u * v + b * u ^ 2 * v ^ 2 + b * u ^ 2
      + b * v ^ 2 + b - u * v))) * hb

/-- Difference of two Casimir-type eigenvalues. -/
theorem eig_diff (c u w v z : R) (hu : u * w = 1) (hv : v * z = 1) :
    u * v * (c * (u + w) - c * (v + z)) = c * ((u - v) * (u * v - 1)) := by
  linear_combination (c * v) * hu - (c * u) * hv

/-- The `(j, k)` entry of `B²A − βBAB + AB² + ρA` when `B` is diagonal with eigenvalues `θ`
(a square array `A : n → n → R` in the eigenbasis of `B`). -/
def tdEntry {n : Type*} (θ : n → R) (A : n → n → R) (β ρ : R) (j k : n) : R :=
  θ j * θ j * A j k - β * (θ j * A j k * θ k) + A j k * θ k * θ k + ρ * A j k

/-- If `B = diag θ` commutes with `B²A − βBAB + AB² + ρA` (entrywise:
`θ_j X_{jk} = X_{jk} θ_k`), then `(θ_j − θ_k)·P(θ_j, θ_k)·A_{jk} = 0`. -/
theorem td_entry {n : Type*} (θ : n → R) (A : n → n → R) (β ρ : R)
    (h : ∀ j k, θ j * tdEntry θ A β ρ j k = tdEntry θ A β ρ j k * θ k)
    (j k : n) : (θ j - θ k) * tdPoly β ρ (θ j) (θ k) * A j k = 0 := by
  have e := h j k
  unfold tdEntry at e
  unfold tdPoly
  linear_combination e

end Poly

section Endpoint

variable {R : Type*} [CommRing R] [IsDomain R]

/-- The Casimir parameter `u_j = Q^{2λ − 2j + 1}` of the component `M(2λ − 2j)`. -/
def upar (Q : Rˣ) (lam : ℤ) (j : ℕ) : Rˣ := Q ^ (2 * lam - 2 * (j : ℤ) + 1)

/-- The Casimir eigenvalue `θ_j = c(u_j + u_j⁻¹)`. -/
def theta (c : R) (Q : Rˣ) (lam : ℤ) (j : ℕ) : R :=
  c * (((upar Q lam j : Rˣ) : R) + (((upar Q lam j)⁻¹ : Rˣ) : R))

/-- `β = b + b⁻¹` with `b = Q²`. -/
def awBeta (Q : Rˣ) : R := ((Q ^ (2 : ℤ) : Rˣ) : R) + ((Q ^ (-2 : ℤ) : Rˣ) : R)

/-- `ρ = c²(b − b⁻¹)²` with `b = Q²`. -/
def awRho (c : R) (Q : Rˣ) : R :=
  c ^ 2 * (((Q ^ (2 : ℤ) : Rˣ) : R) - ((Q ^ (-2 : ℤ) : Rˣ) : R)) ^ 2

omit [IsDomain R] in
lemma exp_eq {Q : Rˣ} (hQ : ∀ m : ℤ, Q ^ m = 1 → m = 0) {a b : ℤ}
    (h : ((Q ^ a : Rˣ) : R) = ((Q ^ b : Rˣ) : R)) : a = b := by
  have h' : Q ^ a = Q ^ b := Units.ext h
  have h1 : Q ^ (a - b) = 1 := by rw [zpow_sub, h', mul_inv_cancel]
  have := hQ _ h1
  omega

omit [IsDomain R] in
lemma val_zpow_mul (Q : Rˣ) (a b : ℤ) :
    ((Q ^ a : Rˣ) : R) * ((Q ^ b : Rˣ) : R) = ((Q ^ (a + b) : Rˣ) : R) := by
  rw [← Units.val_mul, ← zpow_add]

omit [IsDomain R] in
lemma val_zpow_inv (Q : Rˣ) (a : ℤ) : (((Q ^ a)⁻¹ : Rˣ) : R) = ((Q ^ (-a) : Rˣ) : R) := by
  rw [zpow_neg]

omit [IsDomain R] in
lemma one_eq_zpow_zero (Q : Rˣ) : (1 : R) = ((Q ^ (0 : ℤ) : Rˣ) : R) := by simp

/-- **Tridiagonality at the two endpoints.** Over a domain, with `Q` of infinite order, `c ≠ 0`,
`b = Q²`, and `B = diag θ` the Casimir eigenvalues `θ_j = c(u_j + u_j⁻¹)`, `u_j = Q^{2λ−2j+1}`,
`0 ≤ j ≤ n`: if `B` commutes with `B²A − βBAB + AB² + ρA` entrywise (the Askey–Wilson relation on the
depth-`n` highest-weight space, written in the eigenbasis of `B`), then at `λ = −1` and at `λ = n` the matrix `A` is tridiagonal. -/
theorem tridiagonal_at_endpoint (n : ℕ) (lam : ℤ) (hlam : lam = -1 ∨ lam = n)
    (c : R) (hc : c ≠ 0) (Q : Rˣ) (hQ : ∀ m : ℤ, Q ^ m = 1 → m = 0)
    (A : Fin (n + 1) → Fin (n + 1) → R)
    (h : ∀ j k : Fin (n + 1),
      theta c Q lam j * tdEntry (fun i : Fin (n + 1) => theta c Q lam i) A (awBeta Q) (awRho c Q) j k =
        tdEntry (fun i : Fin (n + 1) => theta c Q lam i) A (awBeta Q) (awRho c Q) j k *
          theta c Q lam k)
    (j k : Fin (n + 1)) (hjk : 2 ≤ |((j : ℕ) : ℤ) - ((k : ℕ) : ℤ)|) : A j k = 0 := by
  have hj := j.isLt
  have hk := k.isLt
  have habs := le_abs.mp hjk
  have e := td_entry (fun i : Fin (n + 1) => theta c Q lam i) A _ _ h j k
  simp only [awBeta, awRho] at e
  -- names for the parameters
  set ej : ℤ := 2 * lam - 2 * ((j : ℕ) : ℤ) + 1 with hej
  set ek : ℤ := 2 * lam - 2 * ((k : ℕ) : ℤ) + 1 with hek
  have hu : ((Q ^ ej : Rˣ) : R) * ((Q ^ (-ej) : Rˣ) : R) = 1 := by
    rw [val_zpow_mul]; simp
  have hv : ((Q ^ ek : Rˣ) : R) * ((Q ^ (-ek) : Rˣ) : R) = 1 := by
    rw [val_zpow_mul]; simp
  have hb : ((Q ^ (2 : ℤ) : Rˣ) : R) * ((Q ^ (-2 : ℤ) : Rˣ) : R) = 1 := by
    rw [val_zpow_mul]; simp
  have hθj : theta c Q lam j = c * (((Q ^ ej : Rˣ) : R) + ((Q ^ (-ej) : Rˣ) : R)) := by
    simp only [theta, upar, val_zpow_inv, hej]
  have hθk : theta c Q lam k = c * (((Q ^ ek : Rˣ) : R) + ((Q ^ (-ek) : Rˣ) : R)) := by
    simp only [theta, upar, val_zpow_inv, hek]
  simp only [hθj, hθk] at e
  -- the eigenvalue difference is nonzero
  have hd : c * (((Q ^ ej : Rˣ) : R) + ((Q ^ (-ej) : Rˣ) : R)) -
      c * (((Q ^ ek : Rˣ) : R) + ((Q ^ (-ek) : Rˣ) : R)) ≠ 0 := by
    intro h0
    have := eig_diff c _ _ _ _ hu hv
    rw [h0, mul_zero] at this
    rcases mul_eq_zero.mp this.symm with h1 | h1
    · exact hc h1
    rcases mul_eq_zero.mp h1 with h2 | h2
    · have := exp_eq hQ (sub_eq_zero.mp h2); omega
    · rw [val_zpow_mul, one_eq_zpow_zero Q] at h2
      have := exp_eq hQ (sub_eq_zero.mp h2); rcases hlam with rfl | rfl <;> omega
  -- the tridiagonal polynomial is nonzero
  have hP : tdPoly (((Q ^ (2 : ℤ) : Rˣ) : R) + ((Q ^ (-2 : ℤ) : Rˣ) : R))
      (c ^ 2 * (((Q ^ (2 : ℤ) : Rˣ) : R) - ((Q ^ (-2 : ℤ) : Rˣ) : R)) ^ 2)
      (c * (((Q ^ ej : Rˣ) : R) + ((Q ^ (-ej) : Rˣ) : R)))
      (c * (((Q ^ ek : Rˣ) : R) + ((Q ^ (-ek) : Rˣ) : R))) ≠ 0 := by
    intro h0
    have := tdPoly_factor c _ _ _ _ _ _ hu hv hb
    rw [h0, mul_zero] at this
    rcases mul_eq_zero.mp this.symm with h1 | h1
    · exact hc (pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h1)
    rcases mul_eq_zero.mp h1 with h2 | h2
    · rcases mul_eq_zero.mp h2 with h3 | h3
      · rcases mul_eq_zero.mp h3 with h4 | h4
        · rw [val_zpow_mul] at h4
          have := exp_eq hQ (sub_eq_zero.mp h4); rcases hlam with rfl | rfl <;> omega
        · rw [val_zpow_mul] at h4
          have := exp_eq hQ (sub_eq_zero.mp h4); omega
      · rw [val_zpow_mul] at h3
        have := exp_eq hQ (sub_eq_zero.mp h3); omega
    · rw [val_zpow_mul, val_zpow_mul, one_eq_zpow_zero Q] at h2
      have := exp_eq hQ (sub_eq_zero.mp h2); rcases hlam with rfl | rfl <;> omega
  rcases mul_eq_zero.mp e with h1 | h1
  · rcases mul_eq_zero.mp h1 with h2 | h2
    · exact absurd h2 hd
    · exact absurd h2 hP
  · exact h1

end Endpoint

end MathlibExt.AskeyWilsonTridiagonal
