import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Analysis.Matrix.PosDef
import Mathlib.Data.Real.StarOrdered
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring

/-!
# A PSD matrix of determinant one has trace at least two — and exactly two only when it is the identity

Bean `qou-99qc`. Companion to
`computations/qbeta/qbeta_gamma_gamma_sdp_feasibility_probe.py`.

## Why this exists

`QOU.Mass.GammaGammaWordSelection.SDPSelected` requires a candidate word to be
**PSD-feasible**: every Wedderburn projection `π_λ(w)` is `Matrix.PosSemidef`.
On `H₃` the γγ vertex `σ₀σ₁⁻¹` projects to the two one-dimensional blocks as
`1` (both of them), and to the `(2,1)` block as a real `2×2` matrix `V` with

    det V = 1        and        tr V = −1 − h²,      h = q − q⁻¹

(measured exactly in the companion probe, in the orthogonal Hoefsmit basis).
So `|tr V| < 2` for every `q` with `h² < 1`, i.e. `V` is **elliptic**: its
eigenvalues lie on the unit circle and every power `Vᵏ` again has determinant
`1`.

The lemma below is what turns that into an exclusion, and it is the only part
of the argument that is not a computation. It says a real symmetric PSD `2×2`
matrix of determinant one cannot have trace below `2`, and has trace exactly
`2` only when it is the identity. Since `tr(Vᵏ) = 2cos(kθ) ≤ 2` for an elliptic
`V`, a PSD `Vᵏ` is forced to have trace exactly `2`, hence to **be** the
identity.

Consequence, spelled out because it is the point: **a γγ word on three strands
is PSD-feasible only if its `(2,1)` projection is the identity matrix.** The
companion probe measures that this does not happen for any `k` in the range it
tests, and that `V³ = 1` forces `q = 1` — so the Borromean baryon `(σ₀σ₁⁻¹)³`
is SDP-feasible only in the classical limit.

## Scope

This file proves the `2×2` obstruction and the general `d×d` constructive
ordered-ring AM-GM bound (`sum_ge_card_of_prod_eq_one`, `card_le_trace_of_det_one`).
It does **not** claim the γγ route is excluded — that would need the ellipticity
and the eigenvalue argument formalised too, and the `q`-independence of the trace
formula, none of which is here. What it removes is the possibility that the probe's
exclusion rests on an arithmetic accident: the obstruction is a theorem.
-/

set_option autoImplicit false

namespace QOU.Mass.PsdDetOneTrace

open Matrix

variable {M : Matrix (Fin 2) (Fin 2) ℝ}

/-- The diagonal entries of a real PSD matrix are non-negative. -/
theorem diag_nonneg (h : M.PosSemidef) (i : Fin 2) : 0 ≤ M i i := by
  exact h.diag_nonneg

/-- A real PSD `2×2` matrix is symmetric in the off-diagonal entries. -/
theorem offdiag_symm (h : M.PosSemidef) : M 0 1 = M 1 0 := by
  have h1 := h.1
  have := congrArg (fun A => A 1 0) h1
  simpa [Matrix.conjTranspose_apply] using this

/-- **The obstruction.** A real symmetric PSD `2×2` matrix of determinant `1`
has trace at least `2`. -/
theorem trace_ge_two (h : M.PosSemidef) (hdet : M.det = 1) : 2 ≤ M.trace := by
  have ha : 0 ≤ M 0 0 := diag_nonneg h 0
  have hd : 0 ≤ M 1 1 := diag_nonneg h 1
  have hsym : M 0 1 = M 1 0 := offdiag_symm h
  have hdet' : M 0 0 * M 1 1 - M 0 1 * M 1 0 = 1 := by
    simpa [Matrix.det_fin_two] using hdet
  have htr : M.trace = M 0 0 + M 1 1 := by
    simp [Matrix.trace_fin_two]
  have hdet2 : M 0 0 * M 1 1 - M 0 1 ^ 2 = 1 := by
    rw [← hsym] at hdet'; nlinarith [hdet']
  have hprod : 1 ≤ M 0 0 * M 1 1 := by nlinarith [sq_nonneg (M 0 1), hdet2]
  rw [htr]
  have hab : 0 ≤ M 0 0 + M 1 1 := by linarith
  nlinarith [sq_nonneg (M 0 0 - M 1 1), hprod, hab]

/-- **The equality case.** Trace exactly `2` forces the identity. -/
theorem eq_one_of_trace_eq_two (h : M.PosSemidef) (hdet : M.det = 1)
    (htr : M.trace = 2) : M = 1 := by
  have ha : 0 ≤ M 0 0 := diag_nonneg h 0
  have hd : 0 ≤ M 1 1 := diag_nonneg h 1
  have hsym : M 0 1 = M 1 0 := offdiag_symm h
  have hdet' : M 0 0 * M 1 1 - M 0 1 * M 1 0 = 1 := by
    simpa [Matrix.det_fin_two] using hdet
  have hsum : M 0 0 + M 1 1 = 2 := by
    simpa [Matrix.trace_fin_two] using htr
  have hdet2 : M 0 0 * M 1 1 - M 0 1 ^ 2 = 1 := by
    rw [← hsym] at hdet'; nlinarith [hdet']
  have hb2 : M 0 1 ^ 2 = 0 := by
    nlinarith [sq_nonneg (M 0 0 - M 1 1), sq_nonneg (M 0 1), hdet2, hsum]
  have hb : M 0 1 = 0 := by
    have := sq_eq_zero_iff.mp hb2; exact this
  have hb' : M 1 0 = 0 := by rw [← hsym, hb]
  have h00 : M 0 0 = 1 := by nlinarith [sq_nonneg (M 0 0 - 1), hb2, hdet2, hsum]
  have h11 : M 1 1 = 1 := by linarith
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [h00, h11, hb, hb']

/-- **What the two together say**, in the form the probe uses: for a
determinant-one real `2×2` matrix whose trace is *strictly below* `2`, being
PSD is impossible. An elliptic `SL₂(ℝ)` element's powers all have determinant
one and trace at most `2`, so this is the exclusion. -/
theorem not_posSemidef_of_trace_lt_two (hdet : M.det = 1) (htr : M.trace < 2) :
    ¬ M.PosSemidef := fun h => absurd (trace_ge_two h hdet) (not_le.mpr htr)

/-! ## The general case

`trace_ge_two` is the `d = 2` instance of a bound that holds in every
dimension, and the general form is what the γγ exclusion actually needs: the
Wedderburn blocks of `Hₙ(q)` run to dimension `16` at `n = 6`, so a `2×2`
lemma reaches only the smallest of them.

Bean `qou-99qc`; companion
`computations/qbeta/qbeta_gamma_gamma_trace_ge_one_probe.py` (8/8), which
measures that every γγ vertex has determinant `1` in every block — the braid
generators `σᵢ` and `σᵢ₊₁` are conjugate, so their block images share a
determinant and `det(σᵢσᵢ₊₁⁻¹) = 1` — hence so does every γγ word.
-/

/-- **Constructive AM-GM at unit product, over an ordered ring (`sum_ge_card_of_prod_eq_one`):**
Over every linearly ordered commutative ring `K`, if `x : Fin n → K` has strictly positive entries with `∏ i, x i = 1`,
then `(n : K) ≤ ∑ i, x i`. Proved by pure induction on `n` via `(1 - x_i)(x_j - 1) > 0`
contraction without logarithms or analytic completeness (`qou-dk7p`). -/
theorem sum_ge_card_of_prod_eq_one {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] :
    ∀ {n : ℕ} (x : Fin n → K), (∀ i, 0 < x i) → ∏ i, x i = 1 → (n : K) ≤ ∑ i, x i
  | 0, _, _, _ => by simp
  | 1, x, _, hprod => by
      rw [Fin.prod_univ_one] at hprod
      simp [hprod]
  | k + 2, x, hx, hprod => by
      by_cases hall : ∀ i : Fin (k + 2), (1 : K) ≤ x i
      · have hle : ∑ _i : Fin (k + 2), (1 : K) ≤ ∑ i : Fin (k + 2), x i :=
          Finset.sum_le_sum (fun i _ => hall i)
        simpa [Finset.sum_const, Finset.card_univ, Fintype.card_fin] using hle
      · push_neg at hall
        obtain ⟨i, hi_lt⟩ := hall
        have hex_gt : ∃ j : Fin (k + 2), 1 < x j := by
          by_contra hle_all
          push_neg at hle_all
          have herase := Finset.mul_prod_erase Finset.univ x (Finset.mem_univ i)
          have hrest_le : ∏ j ∈ Finset.univ.erase i, x j ≤ 1 :=
            Finset.prod_le_one₀ (fun j _ => (hx j).le) (fun j _ => hle_all j)
          have hrest_pos : 0 < ∏ j ∈ Finset.univ.erase i, x j :=
            Finset.prod_pos (fun j _ => hx j)
          have hprod_lt : ∏ j : Fin (k + 2), x j < 1 := by
            rw [← herase]
            calc x i * ∏ j ∈ Finset.univ.erase i, x j
                < 1 * ∏ j ∈ Finset.univ.erase i, x j :=
                  mul_lt_mul_of_pos_right hi_lt hrest_pos
              _ = ∏ j ∈ Finset.univ.erase i, x j := one_mul _
              _ ≤ 1 := hrest_le
          linarith [hprod, hprod_lt]
        obtain ⟨j, hj_gt⟩ := hex_gt
        have hij : j ≠ i := fun h => by subst h; linarith
        obtain ⟨j₀, hj₀⟩ := Fin.exists_succAbove_eq hij
        let x' : Fin (k + 1) → K := fun r => x (i.succAbove r)
        let y : Fin (k + 1) → K := Function.update x' j₀ (x i * x j)
        have hy_pos : ∀ r : Fin (k + 1), 0 < y r := by
          intro r
          by_cases hr : r = j₀
          · subst hr; simp only [y, Function.update_self]; exact mul_pos (hx i) (hx j)
          · simp only [y, Function.update_of_ne hr, x']; exact hx _
        have herase_prod : ∏ r ∈ Finset.univ.erase j₀, y r =
            ∏ r ∈ Finset.univ.erase j₀, x' r := by
          refine Finset.prod_congr rfl fun r hr => ?_
          exact Function.update_of_ne (Finset.ne_of_mem_erase hr) _ _
        have herase_sum : ∑ r ∈ Finset.univ.erase j₀, y r =
            ∑ r ∈ Finset.univ.erase j₀, x' r := by
          refine Finset.sum_congr rfl fun r hr => ?_
          exact Function.update_of_ne (Finset.ne_of_mem_erase hr) _ _
        have hy_j₀ : y j₀ = x i * x j := Function.update_self j₀ (x i * x j) x'
        have hy_prod : ∏ r : Fin (k + 1), y r = 1 := by
          rw [← Finset.mul_prod_erase Finset.univ y (Finset.mem_univ j₀),
            hy_j₀, herase_prod]
          have hx'_split := Finset.mul_prod_erase Finset.univ x' (Finset.mem_univ j₀)
          have hx'j₀ : x' j₀ = x j := by dsimp only [x']; rw [hj₀]
          rw [hx'j₀] at hx'_split
          calc x i * x j * ∏ r ∈ Finset.univ.erase j₀, x' r
              = x i * (x j * ∏ r ∈ Finset.univ.erase j₀, x' r) := by ring
            _ = x i * ∏ r : Fin (k + 1), x' r := by rw [hx'_split]
            _ = ∏ s : Fin (k + 2), x s := (Fin.prod_univ_succAbove x i).symm
            _ = 1 := hprod
        have ih_step := sum_ge_card_of_prod_eq_one y hy_pos hy_prod
        have hy_sum : ∑ r : Fin (k + 1), y r =
            x i * x j + ∑ r ∈ Finset.univ.erase j₀, x' r := by
          rw [← Finset.add_sum_erase Finset.univ y (Finset.mem_univ j₀),
            hy_j₀, herase_sum]
        have hx_sum : ∑ s : Fin (k + 2), x s =
            x i + x j + ∑ r ∈ Finset.univ.erase j₀, x' r := by
          rw [Fin.sum_univ_succAbove x i,
            ← Finset.add_sum_erase Finset.univ x' (Finset.mem_univ j₀)]
          have hx'j₀ : x' j₀ = x j := by dsimp only [x']; rw [hj₀]
          rw [hx'j₀]; ring
        have hdiff : 0 < (1 - x i) * (x j - 1) :=
          mul_pos (sub_pos.mpr hi_lt) (sub_pos.mpr hj_gt)
        push_cast at ih_step ⊢
        nlinarith [ih_step, hy_sum, hx_sum, hdiff]

/-- **The bound in every dimension.** A real PSD matrix of determinant `1` has
trace at least its dimension.

The eigenvalues are non-negative with product `1`, so none is zero, and
constructive ordered-ring AM-GM (`sum_ge_card_of_prod_eq_one`) gives `d ≤ Σ λᵢ`.

Equality holds exactly at the identity (each `λᵢ = 1`); the `d = 2` case of
that is `eq_one_of_trace_eq_two` above. -/
theorem card_le_trace_of_det_one {d : ℕ} {A : Matrix (Fin d) (Fin d) ℝ}
    (h : A.PosSemidef) (hdet : A.det = 1) : (d : ℝ) ≤ A.trace := by
  have h1 : A.IsHermitian := h.1
  have hnn : ∀ i, 0 ≤ h1.eigenvalues i := PosSemidef.eigenvalues_nonneg h
  have hprod : ∏ i, h1.eigenvalues i = 1 := by
    have hd := h1.det_eq_prod_eigenvalues
    rw [hdet] at hd
    exact_mod_cast hd.symm
  have hpos : ∀ i, 0 < h1.eigenvalues i := by
    intro i
    rcases (hnn i).lt_or_eq with h' | h'
    · exact h'
    · exact absurd hprod (by
        rw [Finset.prod_eq_zero (Finset.mem_univ i) h'.symm]; norm_num)
  have hsum : A.trace = ∑ i, h1.eigenvalues i := by
    have ht := h1.trace_eq_sum_eigenvalues
    exact_mod_cast ht
  rw [hsum]
  exact sum_ge_card_of_prod_eq_one h1.eigenvalues hpos hprod

end QOU.Mass.PsdDetOneTrace
