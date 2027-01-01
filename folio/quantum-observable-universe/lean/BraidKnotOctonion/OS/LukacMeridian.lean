import BraidKnotOctonion.OS.HadjiMorton
import Mathlib.Combinatorics.Young.YoungDiagram

/-!
# Lukac's determinants are eigenvectors of the meridian map

`h_n` is the closure of the `n`-th row idempotent in the Homfly skein of the annulus, with `h_0 = 1`
and `h_n = 0` for `n < 0`. For a Young diagram `λ` with `l(λ)` rows, `S_λ` is the determinant with
the entries `h_{λ_i + j - i}`. The map `Γ` puts one loop around a diagram in the annulus.

* `lukac_meridian`: `Γ(S_λ) = q_λ S_λ`, with Lukac's scalar `q_λ`.

*Why it holds.* These are the determinants of Hadji and Morton in which all rows have the same
direction. Their theorem (`merE_A`) gives an eigenvalue for every such determinant. For the index
vector `λ_i - i` it is `q_λ`.

-- Ref: [lukac-2001] §7
-/

set_option autoImplicit false

namespace QOU.OrientedSkein.OS

open Finset _root_.MathlibExt.MeridianDeterminant QOU.SchurWeyl QOU.OrientedSkein.AnnulusRow
  QOU.OrientedSkein.Morton

universe r

variable {R : Type r} [CommRing R] {s v : Rˣ} {δ : R}
  (hδ : ((s : R) - ((s⁻¹ : Rˣ) : R)) * δ = ((v⁻¹ : Rˣ) : R) - v)

/-- `S_λ`, the determinant with the entries `h_{λ_i + j - i}`, for `i, j` from `1` to `l(λ)`. -/
noncomputable def lukacS (H : ∀ n, Hecke R (s : R) ((s⁻¹ : Rˣ) : R) n) (lam : YoungDiagram) :
    Annulus hδ :=
  A hδ H (fun _ : Fin (lam.colLen 0) => false) fun i => (lam.rowLen i : ℤ) - (i : ℕ)

/-- **Lukac's theorem on the meridian map.** Let `R` be a commutative ring with units `s` and `v`,
and let `δ` be the value of a loop, so `(s - s⁻¹) δ = v⁻¹ - v`. Then `Γ(S_λ) = q_λ S_λ`, with

`q_λ = δ + v s⁻¹ ∑_{k=1}^{l(λ)} (s^{2(k - λ_k)} - s^{2k})`.

In the sum below, the row `k` of the source has the index `k - 1`.

Cited result: arxiv-math-0110119v1#theorem:7.2 -/
theorem lukac_meridian {H : ∀ n, Hecke R (s : R) ((s⁻¹ : Rˣ) : R) n}
    (hH : RowIdempotents R (s : R) ((s⁻¹ : Rˣ) : R) s.mul_inv H) (lam : YoungDiagram) :
    merE hδ (lukacS hδ H lam) =
      (δ + v * ((s⁻¹ : Rˣ) : R) * ∑ k ∈ range (lam.colLen 0),
        (((s ^ (2 * (((k + 1 : ℕ) : ℤ) - lam.rowLen k)) : Rˣ) : R) - (s : R) ^ (2 * (k + 1)))) •
        lukacS hδ H lam := by
  rw [lukacS, merE_A hδ hH]
  congr 1
  have h1 : ∀ i : Fin (lam.colLen 0),
      ((v * s ^ (1 - 2 * ((lam.rowLen i : ℤ) - (i : ℕ))) : Rˣ) : R) =
        v * ((s⁻¹ : Rˣ) : R) * ((s ^ (2 * (((i + 1 : ℕ) : ℤ) - lam.rowLen i)) : Rˣ) : R) := by
    intro i
    rw [← Units.val_mul, ← Units.val_mul, mul_assoc, ← zpow_neg_one, ← zpow_add]
    congr 3; push_cast; ring
  have h2 : ∀ k : ℕ, (v : R) * ((s⁻¹ : Rˣ) : R) * (s : R) ^ (2 * (k + 1)) =
      v * s * (s : R) ^ (2 * k) := fun k => by
    linear_combination (v * (s : R) ^ (2 * k + 1)) * s.inv_mul
  simp only [value, rowWeight, Bool.false_eq_true, if_false, filter_false, card_empty, h1]
  rw [Fin.sum_univ_eq_sum_range (fun i => (v : R) * ((s⁻¹ : Rˣ) : R) *
    ((s ^ (2 * (((i + 1 : ℕ) : ℤ) - lam.rowLen i)) : Rˣ) : R)), mul_sum, mul_sum]
  simp only [mul_sub, h2, sum_sub_distrib]
  simp
  ring

end QOU.OrientedSkein.OS
