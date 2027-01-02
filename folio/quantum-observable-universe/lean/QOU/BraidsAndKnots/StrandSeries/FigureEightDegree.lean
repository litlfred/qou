import QOU.Core.TarskiSignKashaev
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Tactic.LinearCombination

/-!
# The figure-eight sum for a strand of any degree, and Kashaev's sum

`{k} = vᵏ - v⁻ᵏ` and `q = v²`. For the symmetric colour `Sʳ` of a strand of degree `d + 2`, the
figure-eight invariant is the sum over `n ≤ r` of

  (size of `Sⁿ` of the strand of degree `d + 1`) · `∏_{i=1..n} {r + 1 - i} {r + d + 1 + i}`.

For degree two it is proved from the braid (`colouredJones_figureEight`). For higher degree it is cited
(Chen, Liu, Zhu, arXiv:1511.00658, equation (3.12)) and is not proved here. This file proves what its
parts are and what happens at a root of unity.

* `coeff_symSeries`: the sizes of `Sⁿ` are the coefficients of the symmetric series
  `1 / ∏_{j≤d} (1 - v^(d-2j) X)`, and they satisfy `cₙ {1}…{n} = {d+1}…{d+n}`.
* `adjoint_step`: `{1} (A(r) - A(i)) = {d+1} {r-i} {r+i+d+2}`, where `A(r)` is the value of a loop coloured
  by the force strand (the strand times its dual, minus the empty strand) around the colour `Sʳ`.
* `linked_exterior`: for degree two, `-v^(2j) {N-j} {N+j}` is the product of the two Euler characteristics, at
  `vʲ` and `-vʲ`, of the exterior complex of the strand linked with the colour of size `N`.
* `figTerm_at_root`, `sum_at_root`: if `v^(2M) = 1` and `r + 1 = M` or `r + d + 1 = M`, then the sum, times
  `∏_{i=1..d} (1-qⁱ)(1-q⁻ⁱ)`, is Kashaev's sum of level `M` without its first `d` terms.
* `sum_three_at_root`: for degree three, `(1-q)(1-q⁻¹) ·` sum `= ⟨4₁⟩_M - 1`.

*Why.* At such a root one of the two colour factors becomes `-{i}` up to sign and the other `{i+d}`. The
`{i}` cancels the denominator in the size of `Sⁿ`, so every factor is `-{i+d}²`. Raising the degree
only removes the first factors of Kashaev's sum.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.StrandSeries

open PowerSeries Finset

variable {R : Type*} [CommRing R] (v : Rˣ)

/-- `{k} = vᵏ - v⁻ᵏ`. -/
def br (k : ℤ) : R := (v ^ k : Rˣ) - (v ^ (-k) : Rˣ)

theorem val_zpow_mul (a b : ℤ) : ((v ^ a : Rˣ) : R) * (v ^ b : Rˣ) = (v ^ (a + b) : Rˣ) := by
  rw [zpow_add, Units.val_mul]

theorem br_mul (a b : ℤ) : br v a * br v b =
    ((v ^ (a + b) : Rˣ) : R) + (v ^ (-(a + b)) : Rˣ) - (v ^ (a - b) : Rˣ) - (v ^ (b - a) : Rˣ) := by
  simp only [br, sub_mul, mul_sub, val_zpow_mul]
  rw [show a + -b = a - b by ring, show -a + b = b - a by ring, show -a + -b = -(a + b) by ring]
  ring

/-! ### The sizes of the symmetric powers -/

/-- The signed exterior series of the strand of degree `k` with the weights `v^(k-1), …, v^(1-k)`. -/
noncomputable def extSeries (k : ℕ) : R⟦X⟧ :=
  ∏ j ∈ range k, (1 - C ((v ^ ((k : ℤ) - 1 - 2 * j) : Rˣ) : R) * X)

theorem constantCoeff_extSeries (k : ℕ) : constantCoeff (extSeries v k) = 1 := by
  simp [extSeries, map_prod]

/-- The symmetric series of the strand of degree `k`. -/
noncomputable def symSeries (k : ℕ) : R⟦X⟧ := invOfUnit (extSeries v k) 1

theorem ext_mul_sym (k : ℕ) : extSeries v k * symSeries v k = 1 :=
  mul_invOfUnit _ _ (by simp [constantCoeff_extSeries])

theorem rescale_linear (a b : R) : rescale a (1 - C b * X : R⟦X⟧) = 1 - C (a * b) * X := by
  rw [map_sub, map_mul, map_one, rescale_X, map_mul]
  have : rescale a (C b : R⟦X⟧) = C b := by
    ext n; rcases n with _ | n <;> simp [coeff_rescale, coeff_C]
  rw [this]; ring

/-- The exterior series at `v X` and at `v⁻¹ X` differ in their end factors only. -/
theorem ext_step (k : ℕ) :
    rescale (v : R) (extSeries v k) * (1 - C ((v ^ (-(k : ℤ)) : Rˣ) : R) * X) =
      rescale ((v⁻¹ : Rˣ) : R) (extSeries v k) * (1 - C ((v ^ (k : ℤ) : Rˣ) : R) * X) := by
  have h1 : rescale (v : R) (extSeries v k) =
      ∏ j ∈ range k, (1 - C ((v ^ ((k : ℤ) - 2 * j) : Rˣ) : R) * X) := by
    rw [extSeries, map_prod]
    refine prod_congr rfl fun j _ => ?_
    rw [rescale_linear, ← Units.val_mul, ← zpow_one_add]; congr 5; ring
  have h2 : rescale ((v⁻¹ : Rˣ) : R) (extSeries v k) =
      ∏ j ∈ range k, (1 - C ((v ^ ((k : ℤ) - 2 * (j + 1 : ℕ)) : Rˣ) : R) * X) := by
    rw [extSeries, map_prod]
    refine prod_congr rfl fun j _ => ?_
    rw [rescale_linear, ← Units.val_mul, ← zpow_neg_one, ← zpow_add]
    congr 5; push_cast; ring
  have a := prod_range_succ (fun j : ℕ => (1 - C ((v ^ ((k : ℤ) - 2 * j) : Rˣ) : R) * X : R⟦X⟧)) k
  have b := prod_range_succ' (fun j : ℕ => (1 - C ((v ^ ((k : ℤ) - 2 * j) : Rˣ) : R) * X : R⟦X⟧)) k
  rw [show (k : ℤ) - 2 * k = -k by ring] at a
  rw [show (k : ℤ) - 2 * ((0 : ℕ) : ℤ) = k by simp] at b
  rw [h1, h2, ← a, b]

theorem sym_step (k : ℕ) :
    rescale ((v⁻¹ : Rˣ) : R) (symSeries v k) * (1 - C ((v ^ (-(k : ℤ)) : Rˣ) : R) * X) =
      rescale (v : R) (symSeries v k) * (1 - C ((v ^ (k : ℤ) : Rˣ) : R) * X) := by
  have h := ext_step v k
  have h1 : rescale (v : R) (extSeries v k) * rescale (v : R) (symSeries v k) = 1 := by
    rw [← map_mul, ext_mul_sym, map_one]
  have h2 : rescale ((v⁻¹ : Rˣ) : R) (extSeries v k) * rescale ((v⁻¹ : Rˣ) : R) (symSeries v k) = 1 := by
    rw [← map_mul, ext_mul_sym, map_one]
  generalize rescale (v : R) (extSeries v k) = E at *
  generalize rescale (v : R) (symSeries v k) = S at *
  generalize rescale ((v⁻¹ : Rˣ) : R) (extSeries v k) = E' at *
  generalize rescale ((v⁻¹ : Rˣ) : R) (symSeries v k) = S' at *
  generalize (1 - C ((v ^ (-(k : ℤ)) : Rˣ) : R) * X : R⟦X⟧) = a at *
  generalize (1 - C ((v ^ (k : ℤ) : Rˣ) : R) * X : R⟦X⟧) = b at *
  linear_combination (-(S' * a)) * h1 + S * S' * h + S * b * h2

/-- One step: `cₙ₊₁ {n+1} = cₙ {n+k}`. -/
theorem coeff_symSeries_succ (k n : ℕ) :
    coeff (n + 1) (symSeries v k) * br v (n + 1) = coeff n (symSeries v k) * br v (n + k) := by
  have h := congrArg (coeff (n + 1)) (sym_step v k)
  have hx : ∀ (F : R⟦X⟧) (c : R), coeff (n + 1) (F * (1 - C c * X)) = coeff (n + 1) F - c * coeff n F := by
    intro F c
    rw [show F * (1 - C c * X) = F - C c * (X * F) by ring, map_sub, coeff_C_mul, coeff_succ_X_mul]
  rw [hx, hx] at h
  simp only [coeff_rescale, ← Units.val_pow_eq_pow_val] at h
  rw [← zpow_neg_one, ← zpow_natCast, ← zpow_natCast, ← zpow_natCast, ← zpow_natCast, ← zpow_mul,
    ← zpow_mul] at h
  have e1 := val_zpow_mul v (-(k : ℤ)) (-1 * (n : ℤ))
  have e2 := val_zpow_mul v (k : ℤ) (n : ℤ)
  rw [show -(k : ℤ) + -1 * (n : ℤ) = -((n : ℤ) + k) by ring] at e1
  rw [show (k : ℤ) + n = (n : ℤ) + k by ring] at e2
  rw [show -1 * ((n + 1 : ℕ) : ℤ) = -((n : ℤ) + 1) by push_cast; ring,
    show ((n + 1 : ℕ) : ℤ) = (n : ℤ) + 1 by push_cast; ring] at h
  simp only [br]
  linear_combination (-1 : R) * h - coeff n (symSeries v k) * e1 + coeff n (symSeries v k) * e2

theorem coeff_symSeries_zero (k : ℕ) : coeff 0 (symSeries v k) = 1 := by
  have := congrArg constantCoeff (ext_mul_sym v k)
  rw [map_mul, constantCoeff_extSeries, one_mul, map_one] at this
  simpa using this

/-- **The size of `Sⁿ`**, without a division: `cₙ {1}…{n} = {k}…{k+n-1}`. -/
theorem coeff_symSeries (k n : ℕ) :
    coeff n (symSeries v k) * ∏ i ∈ range n, br v (i + 1) = ∏ i ∈ range n, br v (i + k) := by
  induction n with
  | zero => simp [coeff_symSeries_zero]
  | succ n ih =>
    rw [prod_range_succ, prod_range_succ, ← ih]
    linear_combination (∏ i ∈ range n, br v (i + 1)) * coeff_symSeries_succ v k n

/-! ### What the colour factors are -/

/-- The value of a loop of the strand of degree `k + 1` around its colour `Sʳ`, and of its dual for `v⁻¹`. -/
def loop (k r : ℕ) : R := (v ^ (2 * ((r : ℤ) + k)) : Rˣ) + ∑ j ∈ range k, ((v ^ (2 * (j : ℤ)) : Rˣ) : R)

/-- The value of a loop of the force strand around the colour `Sʳ`. -/
def adjoint (k r : ℕ) : R := loop v k r * loop v⁻¹ k r - 1

theorem br_one_mul_sum (k : ℕ) :
    br v 1 * ∑ j ∈ range k, ((v ^ (2 * (j : ℤ)) : Rˣ) : R) = (v ^ ((k : ℤ) - 1) : Rˣ) * br v k := by
  induction k with
  | zero => simp [br]
  | succ k ih =>
    rw [sum_range_succ, mul_add, ih]
    simp only [br, sub_mul, mul_sub, val_zpow_mul]
    push_cast
    ring_nf

theorem br_inv (k : ℤ) : br v⁻¹ k = -br v k := by
  simp [br, inv_zpow']

/-- **The difference of two force loops is a product of two brackets.** -/
theorem adjoint_step (k r i : ℕ) :
    br v 1 * (adjoint v k r - adjoint v k i) =
      br v k * (br v ((r : ℤ) - i) * br v ((r : ℤ) + i + k + 1)) := by
  have h1 := br_one_mul_sum v k
  have h2 := br_one_mul_sum v⁻¹ k
  rw [br_inv, br_inv] at h2
  rw [br_mul]
  have e : ∀ n : ℕ, ((v ^ (2 * ((n : ℤ) + k)) : Rˣ) : R) * (v⁻¹ ^ (2 * ((n : ℤ) + k)) : Rˣ) = 1 := by
    intro n; rw [← Units.val_mul, ← mul_zpow, mul_inv_cancel, one_zpow, Units.val_one]
  simp only [adjoint, loop]
  have f : ∀ n : ℕ, ((v ^ (2 * ((n : ℤ) + k)) : Rˣ) : R) * (v⁻¹ ^ ((k : ℤ) - 1) : Rˣ) =
      (v ^ (2 * (n : ℤ) + k + 1) : Rˣ) := by
    intro n; rw [inv_zpow', val_zpow_mul]; congr 2; ring
  have g : ∀ n : ℕ, ((v⁻¹ ^ (2 * ((n : ℤ) + k)) : Rˣ) : R) * (v ^ ((k : ℤ) - 1) : Rˣ) =
      (v ^ (-(2 * (n : ℤ) + k + 1)) : Rˣ) := by
    intro n; rw [inv_zpow', val_zpow_mul]; congr 2; ring
  rw [show (r : ℤ) - i + (r + i + k + 1) = 2 * r + k + 1 by ring,
    show (r : ℤ) - i - (r + i + k + 1) = -(2 * i + k + 1) by ring,
    show (r : ℤ) + i + k + 1 - (r - i) = 2 * i + k + 1 by ring]
  have a := e r; have b := e i
  have f1 := f r; have f2 := f i; have g1 := g r; have g2 := g i
  linear_combination br v 1 * (a - b)
    + (((v⁻¹ ^ (2 * ((r : ℤ) + k)) : Rˣ) : R) - (v⁻¹ ^ (2 * ((i : ℤ) + k)) : Rˣ)) * h1
    - (((v ^ (2 * ((r : ℤ) + k)) : Rˣ) : R) - (v ^ (2 * ((i : ℤ) + k)) : Rˣ)) * h2
    + br v k * (f1 - f2 + g1 - g2)

/-- The Euler characteristic at `x` of the exterior complex of the strand of degree two, linked with the colour
of size `N`: the empty strand, minus `x` times the loop value, plus `x²` times the volume form. -/
def linkedEuler (N : ℤ) (x : R) : R := 1 - x * ((v ^ N : Rˣ) + (v ^ (-N) : Rˣ)) + x ^ 2

/-- **The colour factor of the figure-eight is a product of two Euler characteristics.** -/
theorem linked_exterior (N j : ℤ) :
    linkedEuler v N (v ^ j : Rˣ) * linkedEuler v N (-(v ^ j : Rˣ)) =
      -((v ^ (2 * j) : Rˣ) : R) * (br v (N - j) * br v (N + j)) := by
  have hN := val_zpow_mul v N (-N)
  have hj := val_zpow_mul v j (-j)
  rw [add_neg_cancel, zpow_zero, Units.val_one] at hN hj
  rw [br_mul, show N - j + (N + j) = N + N by ring, show -(N + N) = -N + -N by ring,
    show N - j - (N + j) = -j + -j by ring, show N + j - (N - j) = j + j by ring,
    show 2 * j = j + j by ring]
  simp only [← val_zpow_mul, linkedEuler]
  generalize ((v ^ N : Rˣ) : R) = a at *
  generalize ((v ^ (-N) : Rˣ) : R) = b at *
  generalize ((v ^ j : Rˣ) : R) = x at *
  generalize ((v ^ (-j) : Rˣ) : R) = y at *
  linear_combination (-2 * x ^ 2) * hN - (x * y + 1) * hj

/-! ### At a root of unity -/

/-- The term `n` of the figure-eight sum for the colour `Sʳ` of a strand of degree `d + 2`. -/
noncomputable def figTerm (d r n : ℕ) : R :=
  coeff n (symSeries v (d + 1)) *
    ∏ i ∈ range n, br v ((r : ℤ) - i) * br v ((r : ℤ) + d + 2 + i)

/-- The factor `(1 - qⁱ)(1 - q⁻ⁱ)` of Kashaev's sum is `-{i}²`. -/
theorem kashaev_br (i : ℕ) :
    2 - QOU.Core.TarskiSignKashaev.dicksonC
      (((v ^ 2 : Rˣ) : R) + ((v ^ 2)⁻¹ : Rˣ)) i = -(br v i * br v i) := by
  rw [QOU.Core.TarskiSignKashaev.dicksonC_add_of_mul_eq_one (Units.mul_inv _), br_mul, sub_self,
    zpow_zero, ← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val,
    show (v ^ 2) ^ i = v ^ ((i : ℤ) + i) by rw [← pow_mul, ← zpow_natCast]; congr 1; push_cast; ring,
    show ((v ^ 2)⁻¹) ^ i = v ^ (-((i : ℤ) + i)) by
      rw [inv_pow, zpow_neg, ← pow_mul, ← zpow_natCast]; congr 2; push_cast; ring, Units.val_one]
  ring

variable {v}

theorem br_root {M : ℤ} (hv : v ^ (2 * M) = 1) (a b : ℤ) :
    br v (M - a) * br v (M + b) = -(br v a * br v b) := by
  have h : ∀ c : ℤ, v ^ (2 * M + c) = v ^ c := fun c => by rw [zpow_add, hv, one_mul]
  have h' : ∀ c : ℤ, v ^ (-(2 * M + c)) = v ^ (-c) := fun c => by rw [zpow_neg, h, zpow_neg]
  rw [br_mul, br_mul, show M - a + (M + b) = 2 * M + (b - a) by ring, h, h',
    show M - a - (M + b) = -(a + b) by ring, show M + b - (M - a) = a + b by ring,
    show -(b - a) = a - b by ring]
  ring

theorem br_level {M : ℕ} (hv : v ^ (2 * (M : ℤ)) = 1) : br v (M : ℤ) = 0 := by
  have : v ^ (M : ℤ) = v ^ (-(M : ℤ)) := by
    rw [zpow_neg, _root_.eq_inv_iff_mul_eq_one, ← zpow_add, ← two_mul, hv]
  rw [br, ← this, sub_self]

/-- **Each term becomes a tail of a term of Kashaev's sum.** -/
theorem figTerm_at_root {M d r : ℕ} (hv : v ^ (2 * (M : ℤ)) = 1) (hr : r + 1 = M ∨ r + d + 1 = M) (n : ℕ) :
    figTerm v d r n = ∏ i ∈ range n, -(br v (i + (d + 1 : ℕ)) * br v (i + (d + 1 : ℕ))) := by
  have key : ∀ i : ℕ, br v ((r : ℤ) - i) * br v ((r : ℤ) + d + 2 + i) =
      br v ((i : ℤ) + 1) * -br v (i + (d + 1 : ℕ)) := by
    intro i
    rcases hr with rfl | rfl
    · have := br_root (M := ((r + 1 : ℕ) : ℤ)) hv ((i : ℤ) + 1) (i + (d + 1 : ℕ))
      rw [show ((r + 1 : ℕ) : ℤ) - (i + 1) = (r : ℤ) - i by push_cast; ring,
        show ((r + 1 : ℕ) : ℤ) + (i + (d + 1 : ℕ)) = (r : ℤ) + d + 2 + i by push_cast; ring] at this
      rw [this]; ring
    · have := br_root (M := ((r + d + 1 : ℕ) : ℤ)) hv (i + (d + 1 : ℕ)) ((i : ℤ) + 1)
      rw [show ((r + d + 1 : ℕ) : ℤ) - (i + (d + 1 : ℕ)) = (r : ℤ) - i by push_cast; ring,
        show ((r + d + 1 : ℕ) : ℤ) + (i + 1) = (r : ℤ) + d + 2 + i by push_cast; ring] at this
      rw [this]; ring
  rw [figTerm, prod_congr rfl fun i _ => key i, prod_mul_distrib, ← mul_assoc, coeff_symSeries,
    ← prod_mul_distrib]
  exact prod_congr rfl fun i _ => by ring

/-- **The sum for a strand of degree `d + 2` at a root of unity is the end of Kashaev's sum.** -/
theorem sum_at_root {M d r : ℕ} (hd : d ≤ M) (hv : v ^ (2 * (M : ℤ)) = 1)
    (hr : r + 1 = M ∨ r + d + 1 = M) :
    (∏ i ∈ range d, -(br v (i + 1) * br v (i + 1))) * ∑ n ∈ range (r + 1), figTerm v d r n +
        QOU.Core.TarskiSignKashaev.kashaevFigureEight (((v ^ 2 : Rˣ) : R) + ((v ^ 2)⁻¹ : Rˣ)) d =
      QOU.Core.TarskiSignKashaev.kashaevFigureEight (((v ^ 2 : Rˣ) : R) + ((v ^ 2)⁻¹ : Rˣ)) M := by
  let P : ℕ → R := fun n => ∏ i ∈ range n, -(br v ((i : ℤ) + 1) * br v (i + 1))
  have hK : ∀ m, QOU.Core.TarskiSignKashaev.kashaevFigureEight
      (((v ^ 2 : Rˣ) : R) + ((v ^ 2)⁻¹ : Rˣ)) m = ∑ n ∈ range m, P n := fun m =>
    sum_congr rfl fun n _ => prod_congr rfl fun j _ => by rw [kashaev_br]; push_cast; rfl
  have hP : ∀ n, M ≤ n → P n = 0 := by
    intro n hn
    refine prod_eq_zero (i := M - 1) (mem_range.2 (by omega)) ?_
    have : ((M - 1 : ℕ) : ℤ) + 1 = M := by omega
    rw [this, br_level hv]; ring
  have hT : ∀ n, P d * figTerm v d r n = P (d + n) := by
    intro n
    rw [figTerm_at_root hv hr]
    simp only [P, prod_range_add]
    congr 1
    exact prod_congr rfl fun i _ => by
      rw [show ((d + i : ℕ) : ℤ) + 1 = i + (d + 1 : ℕ) by push_cast; ring]
  rw [hK, hK, mul_sum, sum_congr rfl fun n _ => hT n, add_comm, ← sum_range_add]
  rcases hr with h | h
  · rw [show d + (r + 1) = M + d by omega, sum_range_add]
    rw [sum_eq_zero fun n _ => hP (M + n) (by omega), add_zero]
  · rw [show d + (r + 1) = M by omega]

/-- **Degree two**: the sum is Kashaev's sum. -/
theorem sum_two_at_root {M r : ℕ} (hv : v ^ (2 * (M : ℤ)) = 1) (hr : r + 1 = M) :
    ∑ n ∈ range (r + 1), figTerm v 0 r n =
      QOU.Core.TarskiSignKashaev.kashaevFigureEight (((v ^ 2 : Rˣ) : R) + ((v ^ 2)⁻¹ : Rˣ)) M := by
  have h := sum_at_root (d := 0) (Nat.zero_le M) hv (Or.inl hr)
  simpa [QOU.Core.TarskiSignKashaev.kashaevFigureEight] using h

/-- **Degree three**: the sum, times `(1 - q)(1 - q⁻¹)`, is Kashaev's sum minus one. -/
theorem sum_three_at_root {M r : ℕ} (hv : v ^ (2 * (M : ℤ)) = 1) (hr : r + 1 = M ∨ r + 2 = M) :
    (1 - ((v ^ 2 : Rˣ) : R)) * (1 - ((v ^ 2)⁻¹ : Rˣ)) * ∑ n ∈ range (r + 1), figTerm v 1 r n =
      QOU.Core.TarskiSignKashaev.kashaevFigureEight (((v ^ 2 : Rˣ) : R) + ((v ^ 2)⁻¹ : Rˣ)) M - 1 := by
  have h := sum_at_root (d := 1) (by omega) hv hr
  have k := kashaev_br v 1
  have hu : ((v ^ 2 : Rˣ) : R) * ((v ^ 2)⁻¹ : Rˣ) = 1 := Units.mul_inv _
  simp only [QOU.Core.TarskiSignKashaev.dicksonC_one] at k
  simp only [range_one, prod_singleton, Nat.cast_zero, zero_add] at h
  have h1 : QOU.Core.TarskiSignKashaev.kashaevFigureEight
      (((v ^ 2 : Rˣ) : R) + ((v ^ 2)⁻¹ : Rˣ)) 1 = 1 := by
    simp [QOU.Core.TarskiSignKashaev.kashaevFigureEight]
  rw [h1] at h
  simp only [Nat.cast_one] at k
  generalize ((v ^ 2 : Rˣ) : R) = q at *
  generalize (((v ^ 2)⁻¹ : Rˣ) : R) = q' at *
  linear_combination h + (∑ n ∈ range (r + 1), figTerm v 1 r n) * (k + hu)

end QOU.BraidsAndKnots.StrandSeries
