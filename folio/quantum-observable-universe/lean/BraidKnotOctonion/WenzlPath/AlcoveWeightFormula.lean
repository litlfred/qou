import BraidKnotOctonion.WenzlPath.HookContentDimension
import HeckeTemperleyLieb.OcneanuWeightWindowInvolution
import BraidKnotOctonion.WenzlPath.SchurWeights

/-!
# The weights `s_{λ,k}(q)` at a root of unity (Wenzl 1988, (3.8) and Lemma 3.5(c))

For a diagram `λ` with `n` boxes and at most `k` rows let

`W_λ = ([1]/[k])^n ∏_{r<s} [λ_r - λ_s + s - r] / [s - r]`, `[d] = u^d - u^{-d}`, `q = u²`

(`weylWeight`). The denominators `[k]` and `[s - r]`, `0 < s - r < k`, are units if `q` is not a root of
unity, and also if `q` is a primitive `e`-th root of unity with `k < e`. Wherever the hook lengths of `λ`
give units too, `W_λ` is Wenzl's weight

`s_{λ,k}(q) = q^{n(λ)} ∏_{(i,j)} (1 - q)(1 - q^{j-i+k}) / ((1 - q^k)(1 - q^{h(i,j)}))`,

the specialization `η = a_{-k}(q)` of `s_λ(η, q)` (`weylWeight_eq_schurWeight`). So `W_λ` is the
rational function `s_{λ,k}` after the cancellations of Lemma 3.5(c), and it commutes with
specialization (`map_weylWeight`). The end point of every path in the alcove is a diagram
(`exists_shape`), and the weight of the path is `W_λ` (`wt_eq_weylWeight`).
-/

set_option autoImplicit false

namespace QOU.WenzlPath.Alcove

open Finset QOU.SchurWeyl QOU.SchurWeyl.SemisimpleCriterion
open QOU.SchurWeyl.HeckeSeparable
open YoungDiagram (mem_iff_lt_rowLen mem_iff_lt_colLen)

section Weights

variable {R : Type*} [CommRing R] (u : Rˣ)

/-- The weight `W_λ`. -/
noncomputable def weylWeight (k : ℕ) (μ : YoungDiagram) : R :=
  (br u 1 * Ring.inverse (br u k)) ^ μ.cells.card
    * Ring.inverse (dim u fun r : Fin k => -((r : ℕ) : ℤ)) * dim u (shapePt k μ)

theorem one_sub_pow_eq (d : ℕ) :
    1 - ((u : R) ^ 2) ^ d = -1 * (u : R) ^ d * br u d := by
  have h1 : ((u ^ (d : ℤ) : Rˣ) : R) = (u : R) ^ d := by rw [zpow_natCast, Units.val_pow_eq_pow_val]
  have h2 : (u : R) ^ d * ((u ^ (-(d : ℤ)) : Rˣ) : R) = 1 := by
    rw [← h1, ← Units.val_mul, ← zpow_add, add_neg_cancel, zpow_zero, Units.val_one]
  rw [br, h1, ← pow_mul, mul_comm 2 d, pow_mul]
  linear_combination -h2

/-- **`W_λ = s_{λ,k}(q)`** wherever the denominators of (3.8) are units. -/
theorem weylWeight_eq_schurWeight {k : ℕ} {μ : YoungDiagram} (hk : μ.colLen 0 ≤ k)
    (hbk : IsUnit (br u k))
    (hd : IsUnit (dim u fun r : Fin k => -((r : ℕ) : ℤ)))
    (hH : IsUnit (∏ c ∈ μ.cells, (1 - ((u : R) ^ 2) ^ hookLength μ c))) {η : R}
    (hη : (1 + (u : R) ^ 2) * br u k * η = u * br u (k - 1)) :
    weylWeight u k μ
      = schurWeight (u : R) (1 - η * (1 + (u : R) ^ 2)) ((u : R) ^ 2 - η * (1 + (u : R) ^ 2)) μ := by
  set κ := br u 1 * Ring.inverse (br u k) with hκ
  have e1 := Ring.mul_inverse_cancel _ hbk
  have e2 := Ring.mul_inverse_cancel _ hd
  have hz : ∀ (a : ℤ) (n : ℕ), ((u ^ (a + n) : Rˣ) : R) = ((u ^ a : Rˣ) : R) * (u : R) ^ n :=
    fun a n => by rw [zpow_add, zpow_natCast, Units.val_mul, Units.val_pow_eq_pow_val]
  have hu1 : ∀ a : ℤ, (u : R) * ((u ^ a : Rˣ) : R) = ((u ^ (1 + a) : Rˣ) : R) := fun a => by
    rw [zpow_add, zpow_one, Units.val_mul]
  have ha : 1 - η * (1 + (u : R) ^ 2) = ((u ^ (1 - (k : ℤ)) : Rˣ) : R) * κ := by
    apply hbk.mul_left_cancel
    have e3 : (u : R) * br u ((k : ℤ) - 1) = br u k - ((u ^ (1 - (k : ℤ)) : Rˣ) : R) * br u 1 := by
      simp only [br, mul_sub, hu1]
      simp only [← Units.val_mul, ← zpow_add]
      rw [show (1 : ℤ) + (k - 1) = k by ring, show (1 : ℤ) + -(k - 1) = 1 - k + 1 by ring,
        show 1 - (k : ℤ) + -1 = -k by ring]
      ring
    linear_combination -hη - e3 - ((u ^ (1 - (k : ℤ)) : Rˣ) : R) * br u 1 * e1
  have hb : (u : R) ^ 2 - η * (1 + (u : R) ^ 2) = ((u ^ (k + (1 : ℕ) : ℤ) : Rˣ) : R) * κ := by
    apply hbk.mul_left_cancel
    have e3 : (u : R) * br u ((k : ℤ) - 1)
        = (u : R) ^ 2 * br u k - ((u ^ (k + (1 : ℕ) : ℤ) : Rˣ) : R) * br u 1 := by
      rw [← Units.val_pow_eq_pow_val, ← zpow_natCast]
      simp only [br, mul_sub, hu1]
      simp only [← Units.val_mul, ← zpow_add]
      rw [show (1 : ℤ) + (k - 1) = (k : ℤ) + (1 : ℕ) + -1 by push_cast; ring,
        show (1 : ℤ) + -(k - 1) = ((2 : ℕ) : ℤ) + -k by push_cast; ring,
        show ((2 : ℕ) : ℤ) + k = (k : ℤ) + (1 : ℕ) + 1 by push_cast; ring]
      ring
    linear_combination -hη - e3 - ((u ^ (k + (1 : ℕ) : ℤ) : Rˣ) : R) * br u 1 * e1
  rw [schurWeight, ha, hb]
  have hN : ∏ c ∈ μ.cells, (((u ^ (1 - (k : ℤ)) : Rˣ) : R) * κ * ((u : R) ^ 2) ^ c.1
        - ((u ^ (k + (1 : ℕ) : ℤ) : Rˣ) : R) * κ * ((u : R) ^ 2) ^ c.2)
      = (∏ _c ∈ μ.cells, (-1 : R)) * (u : R) ^ (∑ c ∈ μ.cells, (c.1 + c.2 + 1))
        * κ ^ μ.cells.card * ∏ c ∈ μ.cells, br u (k + c.2 - c.1) := by
    rw [← prod_pow_eq_pow_sum, ← prod_const, ← prod_mul_distrib, ← prod_mul_distrib,
      ← prod_mul_distrib]
    refine prod_congr rfl fun c _ => ?_
    have h3 : (u : R) ^ (c.1 + c.2 + 1) * br u (k + c.2 - c.1)
        = ((u ^ (k + (1 : ℕ) : ℤ) : Rˣ) : R) * ((u : R) ^ 2) ^ c.2
          - ((u ^ (1 - (k : ℤ)) : Rˣ) : R) * ((u : R) ^ 2) ^ c.1 := by
      rw [← pow_mul, ← pow_mul, ← hz, ← hz, br, mul_sub, ← Units.val_pow_eq_pow_val, ← zpow_natCast,
        ← Units.val_mul, ← Units.val_mul, ← zpow_add, ← zpow_add]
      congr 3 <;> (push_cast; ring)
    linear_combination κ * h3
  have hHk : ∏ c ∈ μ.cells, (1 - ((u : R) ^ 2) ^ hookLength μ c)
      = (∏ _c ∈ μ.cells, (-1 : R)) * (u : R) ^ (∑ c ∈ μ.cells, (c.1 + c.2 + 1))
        * ∏ c ∈ μ.cells, br u (μ.hookLength c.1 c.2) := by
    rw [← QOU.SchurWeyl.WindowInvolution.sum_hookLength μ, ← prod_pow_eq_pow_sum, ← prod_mul_distrib,
      ← prod_mul_distrib]
    refine prod_congr rfl fun c hc => ?_
    rw [one_sub_pow_eq, hookLength_eq_hook hc, QOU.Mathlib.SYTBeta.wenzlHook_eq_hookLength hc]
  apply hH.mul_left_cancel
  rw [mul_left_comm, Ring.mul_inverse_cancel _ hH, mul_one, hN, hHk, weylWeight, ← hκ]
  linear_combination ((∏ _c ∈ μ.cells, (-1 : R)) * (u : R) ^ (∑ c ∈ μ.cells, (c.1 + c.2 + 1))
    * κ ^ μ.cells.card) * (-(Ring.inverse (dim u fun r : Fin k => -((r : ℕ) : ℤ)) * dim_shape u hk)
      + (∏ c ∈ μ.cells, br u (k + c.2 - c.1)) * e2)

/-- `W_λ` commutes with specialization. -/
theorem map_weylWeight {A : Type*} [CommRing A] (f : R →+* A) {k : ℕ} (μ : YoungDiagram)
    (hbk : IsUnit (br u k)) (hd : IsUnit (dim u fun r : Fin k => -((r : ℕ) : ℤ))) :
    f (weylWeight u k μ) = weylWeight (Units.map (f : R →* A) u) k μ := by
  have h1 : ∀ d : ℤ, f (br u d) = br (Units.map (f : R →* A) u) d := fun d => by
    rw [br, br, map_sub, ← map_zpow, ← map_zpow]; rfl
  have h2 : ∀ x : Fin k → ℤ, f (dim u x) = dim (Units.map (f : R →* A) u) x := fun x => by
    simp only [dim, map_prod]
    exact prod_congr rfl fun r _ => prod_congr rfl fun s _ => by split_ifs; exacts [h1 _, map_one f]
  rw [weylWeight, weylWeight, map_mul, map_mul, map_pow, map_mul, WenzlRingTransfer.map_inverse_of_isUnit f hbk,
    WenzlRingTransfer.map_inverse_of_isUnit f hd, h1, h1, h2, h2]

end Weights

/-! ## The end points of the paths -/

section Shape

variable {e k n : ℕ}

theorem sum_pos (w : Fin n → Fin k) : ∑ r : Fin k, (pos w n r + (r : ℕ)) = n := by
  simp only [pos, sub_add_cancel]
  rw [sum_comm]
  have h : ∀ j : Fin n, (∑ r : Fin k, if (j : ℕ) < n ∧ w j = r then (1 : ℤ) else 0) = 1 := fun j => by
    simp [j.isLt]
  rw [sum_congr rfl fun j _ => h j]; simp

theorem card_eq_sum_rowLen {μ : YoungDiagram} (hk : μ.colLen 0 ≤ k) :
    μ.cells.card = ∑ i ∈ range k, μ.rowLen i := by
  have h := prod_cells_rows (M := Multiplicative ℕ) hk fun _ => Multiplicative.ofAdd 1
  simp only [prod_const] at h
  have h2 := congrArg Multiplicative.toAdd h
  rw [toAdd_prod] at h2
  simpa using h2

/-- **The end point of a path is a `(k, e)`-diagram**: at most `k` rows and `λ_1 - λ_k + k ≤ e`. -/
theorem exists_shape (hk : 1 ≤ k) (hke : k < e) (w : Path e k n) : ∃ μ : YoungDiagram, μ.colLen 0 ≤ k ∧
    μ.rowLen 0 + k ≤ μ.rowLen (k - 1) + e ∧ μ.cells.card = n ∧ pos w.1 n = shapePt k μ := by
  have hin := (isPath_iff_inside _).1 w.2 n le_rfl
  let c : Fin k → ℕ := fun r => (pos w.1 n r + (r : ℕ)).toNat
  have hc : ∀ r, (c r : ℤ) = pos w.1 n r + (r : ℕ) := fun r => by
    refine Int.toNat_of_nonneg ?_
    rw [pos, sub_add_cancel]
    exact sum_nonneg fun _ _ => by split_ifs <;> simp
  have hanti : ∀ r s : Fin k, r < s → c s ≤ c r := by
    have hcons : ∀ (d : ℕ) (r s : Fin k), (s : ℕ) = r + (d + 1) → c s ≤ c r := fun d => by
      induction d with
      | zero =>
        intro r s hs
        have h1 := hin r s (Fin.lt_def.2 (by omega))
        have := hc r; have := hc s; omega
      | succ d ih =>
        intro r s hs
        have h1 := ih r ⟨r + (d + 1), by have := s.isLt; omega⟩ rfl
        have h2 := hin ⟨r + (d + 1), by have := s.isLt; omega⟩ s (Fin.lt_def.2 (by simp; omega))
        have h3 := hc ⟨r + (d + 1), by have := s.isLt; omega⟩
        have h4 := hc s
        simp only at h3
        omega
    exact fun r s hrs => hcons (s - r - 1) r s (by have := Fin.lt_def.1 hrs; omega)
  have hs : (List.ofFn c).Pairwise (· ≥ ·) := List.pairwise_ofFn.2 fun r s h => hanti r s h
  let μ := YoungDiagram.ofRowLens (List.ofFn c) hs.sortedGE
  have hrow : ∀ r : Fin k, μ.rowLen r = c r := fun r => by
    have h := YoungDiagram.rowLen_ofRowLens (w := List.ofFn c) (hw := hs.sortedGE)
      ⟨r, by rw [List.length_ofFn]; exact r.isLt⟩
    simpa using h
  have hcol : μ.colLen 0 ≤ k := by
    by_contra hcon
    have h1 := mem_iff_lt_colLen.2 (not_le.1 hcon)
    obtain ⟨h2, _⟩ := YoungDiagram.mem_ofRowLens.1 h1
    simp at h2
  refine ⟨μ, hcol, ?_, ?_, ?_⟩
  · have h1 := hrow ⟨0, by omega⟩
    have h2 := hrow ⟨k - 1, by omega⟩
    simp only at h1 h2
    rw [h1, h2]
    rcases Nat.lt_or_ge 1 k with h3 | h3
    · have h4 := hin ⟨0, by omega⟩ ⟨k - 1, by omega⟩ (Fin.lt_def.2 (by simp; omega))
      have h5 := hc ⟨0, by omega⟩
      have h6 := hc ⟨k - 1, by omega⟩
      simp only at h5 h6
      omega
    · obtain rfl : k = 1 := by omega
      change c 0 + 1 ≤ c 0 + e
      omega
  · have h1 := sum_pos w.1
    rw [← sum_congr rfl fun r _ => hc r] at h1
    rw [card_eq_sum_rowLen hcol, ← Fin.sum_univ_eq_sum_range (fun i => μ.rowLen i),
      sum_congr rfl fun r _ => hrow r]
    exact_mod_cast h1
  · funext r
    rw [shapePt, hrow, hc]; ring

theorem wt_eq_weylWeight {R : Type*} [CommRing R] {u : Rˣ} (w : Path e k n) {μ : YoungDiagram}
    (hc : μ.cells.card = n) (hp : pos w.1 n = shapePt k μ) : wt e k u w = weylWeight u k μ := by
  rw [wt, weylWeight, hc, hp]

end Shape

end QOU.WenzlPath.Alcove
