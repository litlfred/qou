import Mathlib.RingTheory.HahnSeries.PowerSeries
import QCalculus.VanDerPutReversatIrreducible

/-!
# QCalculus.VanDerPutReversatSlices — tools for Prop. 1.3 (3)

* `exists_scalar_solution`: `Σ_i B_i ρ^i y(p^i w) = 0` is solved by a power series, one coefficient
  at a time, when `ρ` is a root of the leading polynomial and no `ρ p^m`, `m ≥ 1`, is one.
* `lift`, `slice`: `K((z)) ⊂ K((w))`, `z = wⁿ`, and the part of a series in `w` whose exponents are
  `N` mod `n`; `slice_lift_mul` is the projection formula.
* `exists_slope`: the smallest slope `t/n` of the Newton polygon of a relation, in lowest terms.

-- Ref: [vanderput-reversat2007] van der Put, Reversat, *Galois theory of q-difference
--   equations*, Ann. Fac. Sci. Toulouse Math. (6) XVI:3 (2007) 665–718, Prop. 1.3 (§1.4, p. 670).
-/

set_option autoImplicit false
namespace QCalculus.VanDerPutReversat
open HahnSeries QOU.Core.VanDerPutReversatAlgebra Finset

/-! ### The scalar equation -/

/-- A sequence may be defined by its value in terms of the earlier ones. -/
theorem exists_recursive_seq {K : Type*} (F : (m : ℕ) → ((k : ℕ) → k < m → K) → K) :
    ∃ Y : ℕ → K, ∀ m, Y m = F m fun k _ => Y k := by
  refine ⟨fun m => Nat.strongRecOn m fun m ih => F m ih, fun m => ?_⟩
  exact Nat.strongRecOn_eq _ _

variable {K : Type*} [CommRing K]

/-- **The scalar equation.** `Σ_i B_i ρ^i y(p^i w) = 0` has a power series solution with
`y(0) = 1`, if `ρ` is a root of `Σ_i B_i(0) X^i` and the leading polynomial evaluated at `ρ p^m`
is a unit for every `m ≥ 1`. -/
theorem exists_scalar_solution (r : ℕ) (B : ℕ → PowerSeries K) (p ρ : K)
    (h0 : ∑ i ∈ range (r + 1), PowerSeries.coeff 0 (B i) * ρ ^ i = 0)
    (hm : ∀ m : ℕ, m ≠ 0 →
      IsUnit (∑ i ∈ range (r + 1), PowerSeries.coeff 0 (B i) * (ρ * p ^ m) ^ i)) :
    ∃ y : PowerSeries K, PowerSeries.coeff 0 y = 1 ∧
      ∑ i ∈ range (r + 1), PowerSeries.C (ρ ^ i) * (B i * PowerSeries.rescale (p ^ i) y) = 0 := by
  let G : ℕ → ℕ → K := fun a b =>
    ∑ i ∈ range (r + 1), PowerSeries.coeff a (B i) * ρ ^ i * (p ^ i) ^ b
  obtain ⟨Y, hY⟩ := exists_recursive_seq (K := K) fun m ih =>
    if m = 0 then 1 else -Ring.inverse (G 0 m) * ∑ ab ∈ antidiagonal m,
      if h : ab.2 < m then G ab.1 ab.2 * ih ab.2 h else 0
  have hY0 : Y 0 = 1 := by rw [hY 0]; simp
  refine ⟨PowerSeries.mk Y, by simpa using hY0, ?_⟩
  ext m
  have hc : PowerSeries.coeff m
      (∑ i ∈ range (r + 1), PowerSeries.C (ρ ^ i) * (B i * PowerSeries.rescale (p ^ i)
        (PowerSeries.mk Y))) = ∑ ab ∈ antidiagonal m, G ab.1 ab.2 * Y ab.2 := by
    simp only [map_sum, PowerSeries.coeff_C_mul]
    simp only [PowerSeries.coeff_mul, PowerSeries.coeff_rescale,
      PowerSeries.coeff_mk, G, sum_mul, mul_sum]
    rw [sum_comm]
    refine sum_congr rfl fun ab _ => sum_congr rfl fun i _ => by ring
  rw [hc, map_zero]
  rcases Nat.eq_zero_or_pos m with rfl | hmpos
  · simp only [Finset.Nat.antidiagonal_zero, sum_singleton, hY0, G, pow_zero, mul_one]; exact h0
  · have hG : IsUnit (G 0 m) := by
      have := hm m hmpos.ne'
      convert this using 2 with i
      rw [mul_pow, ← pow_mul, ← pow_mul, mul_comm i m, mul_assoc]
    have h1 : G 0 m * Y m = -∑ ab ∈ antidiagonal m,
        if ab.2 < m then G ab.1 ab.2 * Y ab.2 else 0 := by
      conv_lhs => rw [hY m, if_neg hmpos.ne']
      simp only [dite_eq_ite]
      rw [neg_mul, mul_neg, ← mul_assoc, Ring.mul_inverse_cancel _ hG, one_mul]
    have hmem : ((0, m) : ℕ × ℕ) ∈ antidiagonal m := by simp
    rw [← add_sum_erase _ _ hmem, h1, ← add_sum_erase _ _ hmem]
    simp only [lt_irrefl, if_false, zero_add]
    rw [neg_add_eq_zero]
    refine sum_congr rfl fun ab hab => ?_
    have h2 := mem_erase.mp hab
    have h3 := mem_antidiagonal.mp h2.2
    rw [if_pos]
    by_contra h4
    exact h2.1 (Prod.ext (by simp; omega) (by simp; omega))

/-! ### `K((z))` inside `K((w))`, `z = wⁿ`, and the slices of a series in `w` -/

/-- `f(z) ↦ f(wⁿ)`. -/
noncomputable def lift (n : ℕ) (hn : n ≠ 0) : KhatR K →+* KhatR K :=
  embDomainRingHom (AddMonoidHom.mulLeft (n : ℤ))
    (fun a b h => mul_left_cancel₀ (by exact_mod_cast hn) h)
    (fun a b => by
      have : (0 : ℤ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
      simpa using mul_le_mul_iff_right₀ this)

theorem lift_coeff (n : ℕ) (hn : n ≠ 0) (f : KhatR K) (m : ℤ) :
    (lift n hn f).coeff (n * m) = f.coeff m :=
  embDomain_coeff (f := ⟨⟨fun a : ℤ => (n : ℤ) * a, _⟩, _⟩)

theorem lift_coeff_of_not_dvd (n : ℕ) (hn : n ≠ 0) (f : KhatR K) {k : ℤ}
    (hk : ¬ (n : ℤ) ∣ k) : (lift n hn f).coeff k = 0 := by
  refine embDomain_notin_range (f := ⟨⟨fun a : ℤ => (n : ℤ) * a, _⟩, _⟩) ?_
  rintro ⟨a, rfl⟩
  exact hk ⟨a, rfl⟩

/-- The part `Σ_m x_{nm+N} z^m` of a series `x` in `w`. -/
def slice (n : ℕ) (hn : n ≠ 0) (N : ℤ) (x : KhatR K) : KhatR K where
  coeff m := x.coeff (n * m + N)
  isPWO_support' := by
    have hpos : (0 : ℤ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
    refine (x.isPWO_support.image_of_monotone (f := fun k : ℤ => (k - N) / n) fun a b hab =>
      Int.ediv_le_ediv hpos (by linarith)).mono ?_
    intro m hm
    exact ⟨n * m + N, hm, by
      simp only [add_sub_cancel_right]; exact Int.mul_ediv_cancel_left _ hpos.ne'⟩

@[simp] theorem slice_coeff (n : ℕ) (hn : n ≠ 0) (N : ℤ) (x : KhatR K) (m : ℤ) :
    (slice n hn N x).coeff m = x.coeff (n * m + N) := rfl

theorem slice_add (n : ℕ) (hn : n ≠ 0) (N : ℤ) (x y : KhatR K) :
    slice n hn N (x + y) = slice n hn N x + slice n hn N y := by ext m; simp

theorem slice_sub (n : ℕ) (hn : n ≠ 0) (N : ℤ) (x y : KhatR K) :
    slice n hn N (x - y) = slice n hn N x - slice n hn N y := by ext m; simp

theorem slice_zero (n : ℕ) (hn : n ≠ 0) (N : ℤ) : slice n hn N (0 : KhatR K) = 0 := by
  ext m; simp

theorem slice_mono_mul (n : ℕ) (hn : n ≠ 0) (N t : ℤ) (a : K) (x : KhatR K) :
    slice n hn N (monoR t a * x) = C a * slice n hn (N - t) x := by
  ext m
  rw [slice_coeff, show (n : ℤ) * m + N = (n * m + (N - t)) + t by ring, monoR,
    coeff_single_mul_add, C_mul_eq_smul, coeff_smul, slice_coeff, smul_eq_mul]

theorem slice_sub_period (n : ℕ) (hn : n ≠ 0) (N k : ℤ) (x : KhatR K) :
    slice n hn (N - n * k) x = monoR k 1 * slice n hn N x := by
  ext m
  rw [show m = (m - k) + k by ring, monoR, coeff_single_mul_add, one_mul, slice_coeff,
    slice_coeff]
  congr 1; ring

theorem phiR_slice {p q : Kˣ} (n : ℕ) (hn : n ≠ 0) (hp : p ^ n = q) (N : ℤ) (x : KhatR K) :
    phiR q (slice n hn N x) = C ((p ^ (-N) : Kˣ) : K) * slice n hn N (phiR p x) := by
  ext m
  rw [phiR_coeff, slice_coeff, C_mul_eq_smul, coeff_smul, slice_coeff, phiR_coeff, smul_eq_mul,
    ← mul_assoc, ← Units.val_mul, ← zpow_add, ← hp, ← zpow_natCast, ← zpow_mul]
  congr 3; ring

/-- The projection formula: `K((z))` passes through the slices. -/
theorem slice_lift_mul (n : ℕ) (hn : n ≠ 0) (N : ℤ) (f x : KhatR K) :
    slice n hn N (lift n hn f * x) = f * slice n hn N x := by
  have hn' : (n : ℤ) ≠ 0 := by exact_mod_cast hn
  ext m
  rw [slice_coeff, coeff_mul, coeff_mul]
  symm
  refine sum_nbij' (fun ij => ((n : ℤ) * ij.1, (n : ℤ) * ij.2 + N))
    (fun ij => (ij.1 / n, (ij.2 - N) / n)) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨i, j⟩ h
    rw [mem_addAntidiagonal] at h ⊢
    refine ⟨?_, h.2.1, by have := h.2.2; simp only at this ⊢; rw [← this]; ring⟩
    simpa [lift_coeff] using h.1
  · rintro ⟨i, j⟩ h
    rw [mem_addAntidiagonal] at h ⊢
    obtain ⟨h1, h2, h3⟩ := h
    simp only at h1 h2 h3 ⊢
    have hd : (n : ℤ) ∣ i := by
      by_contra hd; exact h1 (lift_coeff_of_not_dvd n hn f hd)
    obtain ⟨a, rfl⟩ := hd
    have e : j = n * (m - a) + N := by linear_combination h3
    subst e
    rw [mem_support, lift_coeff] at h1
    rw [Int.mul_ediv_cancel_left _ hn', add_sub_cancel_right, Int.mul_ediv_cancel_left _ hn']
    exact ⟨h1, h2, by ring⟩
  · rintro ⟨i, j⟩ _
    simp only [add_sub_cancel_right, Int.mul_ediv_cancel_left _ hn']
  · rintro ⟨i, j⟩ h
    rw [mem_addAntidiagonal] at h
    obtain ⟨h1, h2, h3⟩ := h
    simp only at h1 h2 h3 ⊢
    have hd : (n : ℤ) ∣ i := by
      by_contra hd; exact h1 (lift_coeff_of_not_dvd n hn f hd)
    obtain ⟨a, rfl⟩ := hd
    have e : j = n * (m - a) + N := by linear_combination h3
    subst e
    rw [Int.mul_ediv_cancel_left _ hn', add_sub_cancel_right, Int.mul_ediv_cancel_left _ hn']
  · rintro ⟨i, j⟩ _
    rw [lift_coeff, slice_coeff]

theorem slice_eq_zero (n : ℕ) (hn : n ≠ 0) {x : KhatR K} (h : ∀ N, slice n hn N x = 0) :
    x = 0 := by
  ext m
  have := congrArg (fun f : KhatR K => f.coeff 0) (h m)
  simpa using this

/-! ### The Newton slope -/

/-- The smallest slope `t/n` of a finite family of Laurent series, not all zero: `ℓ_j` has order
at least `(t/n) j` for `1 ≤ j ≤ r`, with equality for some `j`. -/
theorem exists_slope (r : ℕ) (l : ℕ → KhatR K) (h : ∃ j, 1 ≤ j ∧ j ≤ r ∧ l j ≠ 0) :
    ∃ (n : ℕ) (t : ℤ), n ≠ 0 ∧ Int.gcd t n = 1 ∧
      (∀ j, 1 ≤ j → j ≤ r → ∀ k : ℤ, (l j).coeff k ≠ 0 → t * j ≤ n * k) ∧
      ∃ j, 1 ≤ j ∧ j ≤ r ∧ ∃ k : ℤ, (l j).coeff k ≠ 0 ∧ t * j = n * k := by
  obtain ⟨j, ⟨hj1, hjr, hj2⟩, hmin⟩ := Set.exists_min_image {j | 1 ≤ j ∧ j ≤ r ∧ l j ≠ 0}
    (fun j => ((l j).order : ℚ) / j) ((Set.finite_Iic r).subset fun _ h => h.2.1) h
  set s : ℚ := ((l j).order : ℚ) / j with hs
  have hden : (0 : ℚ) < s.den := by exact_mod_cast s.den_pos
  have hsnum : s * s.den = s.num := Rat.mul_den_eq_num s
  refine ⟨s.den, s.num, s.den_ne_zero, by simpa [Int.gcd] using s.reduced, ?_, j, hj1, hjr,
    (l j).order, ?_, ?_⟩
  · intro i hi1 hir k hk
    have hi0 : l i ≠ 0 := fun h0 => hk (by rw [h0]; rfl)
    have h1 := hmin i ⟨hi1, hir, hi0⟩
    have h2 : (l i).order ≤ k := order_le_of_coeff_ne_zero hk
    have hipos : (0 : ℚ) < i := by exact_mod_cast hi1
    have h3 : s * i ≤ k := by
      have := (le_div_iff₀ hipos).mp h1
      exact this.trans (by exact_mod_cast h2)
    have h4 : (s.num : ℚ) * i ≤ s.den * k := by
      rw [← hsnum]; nlinarith
    exact_mod_cast h4
  · exact HahnSeries.coeff_order_eq_zero.not.2 hj2
  · have hjpos : (j : ℚ) ≠ 0 := by positivity
    have h3 : s * j = (l j).order := div_mul_cancel₀ _ hjpos
    have h4 : (s.num : ℚ) * j = s.den * (l j).order := by rw [← hsnum, ← h3]; ring
    exact_mod_cast h4

end QCalculus.VanDerPutReversat
