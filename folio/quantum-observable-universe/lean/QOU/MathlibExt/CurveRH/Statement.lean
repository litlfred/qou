import QOU.MathlibExt.CurveRH.RecipRoots
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.RingTheory.IntegralDomain

/-!
# The Riemann hypothesis for a function field, stated algebraically

`k` is a finite field with `q` elements, `F` a finite separable extension of `k(x)`, `e` the
degree over `k` of its field of constants, `L` the numerator of its zeta function.

* `isField_of_finrank_quotient_pos`: why `k` is a field. A finite commutative ring over which some
  prime has positive degree is a field. Over `ℤ / 4` no prime of `k[X]` has degree one
  (`isEmpty_place_zmod_four`), so `N₁ = 0`, while the bound for a line asks for `N₁ = q + 1 = 5`.
* `CurveRH k F`: every complex zero `z` of `L` has `|z|² q = 1`, with `|z|² = Re(z)² + Im(z)²`.
* `curveRH_iff_normSq`: equivalently `|α_i|² = q` for the reciprocal roots.
* `sq_placeCount_sub_le'`: it gives `(N_r - [e ∣ r] e (1 + q ^ r))² ≤ (2 g)² q ^ r` for all
  `r > 0`, and `sq_placeCount_sub_le` the Hasse–Weil bound `(N_r - q ^ r - 1)² ≤ 4 g² q ^ r`
  when `k` is algebraically closed in `F`. Both are statements about integers: no square root
  and no limit is used, only the Cauchy–Schwarz inequality `|∑ β_i|² ≤ n ∑ |β_i|²`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial

namespace RiemannRoch

section base

variable {k R : Type*} [CommRing k] [CommRing R] [Algebra k R]

/-- A prime with residue ring of positive rank forces the base ring to be a domain. -/
theorem isDomain_of_finrank_quotient_pos (M : Ideal R) [M.IsPrime]
    (h : 0 < Module.finrank k (R ⧸ M)) : IsDomain k := by
  haveI : Nontrivial k := by
    by_contra hk
    rw [not_nontrivial_iff_subsingleton] at hk
    haveI := Module.subsingleton k (R ⧸ M)
    exact not_subsingleton (R ⧸ M) inferInstance
  obtain ⟨x, hx⟩ : ∃ x : R ⧸ M, ∀ c : k, c • x = 0 → c = 0 := by
    by_contra hn
    push_neg at hn
    have h0 : Module.rank k (R ⧸ M) = 0 := rank_eq_zero_iff.2 fun x => ?_
    · exact h.ne' (by rw [Module.finrank, h0, map_zero])
    obtain ⟨c, hc, hc0⟩ := hn x
    exact ⟨c, hc0, hc⟩
  have hinj : Function.Injective (algebraMap k (R ⧸ M)) :=
    (injective_iff_map_eq_zero _).2 fun c hc => hx c (by rw [Algebra.smul_def, hc, zero_mul])
  exact hinj.isDomain (algebraMap k (R ⧸ M))

/-- **A finite base ring with a place of positive degree is a field.** -/
theorem isField_of_finrank_quotient_pos [Finite k] (M : Ideal R) [M.IsPrime]
    (h : 0 < Module.finrank k (R ⧸ M)) : IsField k := by
  haveI := isDomain_of_finrank_quotient_pos M h
  exact Finite.isField_of_domain k

/-- Over `ℤ / 4` no prime of any algebra has positive degree; in particular the affine line has no
place of degree one. -/
theorem isEmpty_place_zmod_four :
    IsEmpty {M : Ideal (ZMod 4)[X] // M.IsPrime ∧ Module.finrank (ZMod 4) ((ZMod 4)[X] ⧸ M) = 1} :=
  ⟨fun ⟨M, hM, h⟩ => by
    haveI := hM
    haveI := isDomain_of_finrank_quotient_pos (k := ZMod 4) M (by omega)
    have h2 : (2 : ZMod 4) * 2 = 0 := by decide
    rcases mul_eq_zero.1 h2 with h | h <;> exact absurd h (by decide)⟩

end base

variable (k : Type*) [Field k] [Finite k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- **The Riemann hypothesis for `F`**: every complex zero `z` of `L` has `|z|² q = 1`. -/
def CurveRH : Prop :=
  ∀ z : ℂ, aeval z (lPoly k F) = 0 → Complex.normSq z * Nat.card k = 1

theorem card_ne_zero_complex : (Nat.card k : ℂ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'

variable {k F}

theorem ne_zero_of_pairing {ι : Type*} {α : ι → ℂ} {σ : ι → ι}
    (hσ : ∀ i, α i * α (σ i) = Nat.card k) (i : ι) : α i ≠ 0 := fun h => by
  have := hσ i
  rw [h, zero_mul] at this
  exact card_ne_zero_complex k this.symm

/-- The Riemann hypothesis in terms of any family of reciprocal roots: `|α_i|² = q`. -/
theorem curveRH_iff_normSq {ι : Type*} [Fintype ι] {α : ι → ℂ} (h0 : ∀ i, α i ≠ 0)
    (hα : (lPoly k F).map (Int.castRingHom ℂ) = ∏ i, (1 - C (α i) * X)) :
    CurveRH k F ↔ ∀ i, Complex.normSq (α i) = Nat.card k := by
  refine Iff.trans (forall_congr' fun z => ?_) (forall_zero_iff_forall_recipRoot
    (Complex.normSq : ℂ →* ℝ) (Nat.card k : ℝ) (fun i => (h0 i).isUnit) hα)
  rw [aeval_def, ← eval_map]
  rfl

/-- In an ordered commutative ring, `0 ≤ x, y ≤ q` and `x y = q²` force `x = q`. -/
theorem eq_of_mul_eq_sq {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x y q : R} (hq : 0 < q) (hx : 0 ≤ x) (hxq : x ≤ q) (hyq : y ≤ q) (h : x * y = q * q) :
    x = q := by
  nlinarith [mul_le_mul_of_nonneg_left hyq hx]

/-- If `|αᵢ|² ≤ q` for all `i` and `αᵢ α_{σ i} = q` for a map `σ`, then `|αᵢ|² = q`. -/
theorem normSq_eq_of_pairing {ι : Type*} {q : ℝ} (hq : 0 < q) (α : ι → ℂ) (σ : ι → ι)
    (hσ : ∀ i, α i * α (σ i) = q) (h : ∀ i, Complex.normSq (α i) ≤ q) (i : ι) :
    Complex.normSq (α i) = q :=
  eq_of_mul_eq_sq hq (Complex.normSq_nonneg _) (h i) (h (σ i)) (by
    rw [← map_mul, hσ, Complex.normSq_ofReal])

/-- **Cauchy–Schwarz** for `|z|²`: `|∑ β_i|² ≤ n ∑ |β_i|²`. -/
theorem normSq_sum_le {ι : Type*} (s : Finset ι) (β : ι → ℂ) :
    Complex.normSq (∑ i ∈ s, β i) ≤ s.card * ∑ i ∈ s, Complex.normSq (β i) := by
  simp only [Complex.normSq_apply, Complex.re_sum, Complex.im_sum, ← sq]
  rw [Finset.sum_add_distrib, mul_add]
  exact add_le_add sq_sum_le_card_mul_sum_sq sq_sum_le_card_mul_sum_sq

/-- **The Hasse–Weil bound** for any field of constants, squared:
`(N_r - [e ∣ r] e (1 + q ^ r))² ≤ (2 g)² q ^ r`. -/
theorem sq_placeCount_sub_le' (h : CurveRH k F) {r : ℕ} (hr : 0 < r) :
    ((placeCount k F r : ℝ) -
      (if constDeg k F ∣ r then (constDeg k F : ℝ) * (1 + (Nat.card k : ℝ) ^ r) else 0)) ^ 2 ≤
        (2 * genus k F : ℝ) ^ 2 * (Nat.card k : ℝ) ^ r := by
  obtain ⟨α, hα, hN, σ, hσ⟩ := exists_recipRoots k F ℂ (card_ne_zero_complex k)
    (IsAlgClosed.splits _)
  have hn := (curveRH_iff_normSq (ne_zero_of_pairing hσ) hα).1 h
  have e : (((placeCount k F r : ℝ) - (if constDeg k F ∣ r then
      (constDeg k F : ℝ) * (1 + (Nat.card k : ℝ) ^ r) else 0) : ℝ) : ℂ) = -∑ i, α i ^ r := by
    have := hN r hr
    split_ifs at this ⊢ <;> push_cast <;> rw [this] <;> ring
  have h1 := congrArg Complex.normSq e
  rw [Complex.normSq_ofReal, Complex.normSq_neg] at h1
  rw [sq, h1]
  refine (normSq_sum_le _ _).trans (le_of_eq ?_)
  simp only [map_pow, hn, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  push_cast; ring

/-- **The Hasse–Weil bound** `(N_r - q ^ r - 1)² ≤ (2 g)² q ^ r`, for `k` algebraically closed
in `F`. -/
theorem sq_placeCount_sub_le (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F))
    (h : CurveRH k F) {r : ℕ} (hr : 0 < r) :
    ((placeCount k F r : ℝ) - (Nat.card k : ℝ) ^ r - 1) ^ 2 ≤
      (2 * genus k F : ℝ) ^ 2 * (Nat.card k : ℝ) ^ r := by
  have := sq_placeCount_sub_le' h hr
  rw [constDeg_eq_one k F hk, if_pos (one_dvd r)] at this
  convert this using 2
  push_cast; ring

/-- The lower half of the squared bound at an even exponent: `x ≥ c - 2 g q ^ s`. It holds in
any ordered commutative ring; no division is used. -/
theorem le_of_sq_sub_le {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x c B : R} (hB : 0 ≤ B) (h : (x - c) ^ 2 ≤ B ^ 2) : c - B ≤ x := by
  nlinarith [sq_nonneg (x - c + B)]

end RiemannRoch
