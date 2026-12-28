import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.RootsOfUnity.Basic
import Mathlib.Algebra.Order.Group.Nat
import Mathlib.Data.Int.GCD
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# The levels of the Kummer tower at which an integer class vanishes

The groups `μₙ` of `n`-th roots of unity are ordered by divisibility. A class `e` in an infinite cyclic group has an `n`-th root
exactly when `n` divides `e`, so for `e ≠ 0` the class vanishes at finitely many levels.
-/

namespace MathlibExt.RootsOfUnityLevels

/-- The circle is a divisible group: `1 → μₙ → U(1) → U(1) → 1` is exact on the right for `n ≥ 1`. -/
theorem circle_pow_surjective {n : ℕ} (hn : n ≠ 0) : Function.Surjective fun z : Circle => z ^ n := by
  intro z
  obtain ⟨w, hw⟩ := IsAlgClosed.exists_pow_nat_eq (z : ℂ) (Nat.pos_of_ne_zero hn)
  have h : ‖w‖ = 1 := by
    have := congrArg norm hw
    rw [norm_pow, Circle.norm_coe] at this
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) hn).1 this
  exact ⟨⟨w, mem_sphere_zero_iff_norm.2 h⟩, Circle.ext ((map_pow Circle.coeHom _ n).trans hw)⟩

/-- **Every item of the page.** `K` is a commutative ring, `μₙ` is the group of `n`-th roots of unity in `Kˣ`, and `e` is the Euler
class, an integer.

1. `μₘ ⊆ μₙ` when `m` divides `n`, and for the complex numbers only then; in particular `μ₂` is not contained in `μ₃`.
2. A unit is a root of unity exactly when it lies in some `μₙ` with `n ≥ 1`, and any two levels lie in the level of their product.
3. The `n`-th power map of the circle is onto with kernel `μₙ`.
4. The class of `e` modulo `n` vanishes exactly when `n` divides `e`, exactly when `e` is `n` times a class.
5. For `e ≠ 0` the vanishing levels are the positive divisors of `|e|`, so at most `|e|` of the levels up to any `N` are vanishing
   levels, and the obstruction persists at every level above `|e|`. For `e = -6` they are `1, 2, 3, 6`.
6. In the integers no two non-zero subgroups are complementary. -/
theorem kummer_levels_every_item :
    ((∀ {K : Type*} [CommRing K] {m n : ℕ}, m ∣ n → rootsOfUnity m K ≤ rootsOfUnity n K) ∧
      (∀ {m n : ℕ}, m ≠ 0 → (rootsOfUnity m ℂ ≤ rootsOfUnity n ℂ ↔ m ∣ n)) ∧ ¬ rootsOfUnity 2 ℂ ≤ rootsOfUnity 3 ℂ) ∧
    (∀ {K : Type*} [CommRing K], (∀ u : Kˣ, IsOfFinOrder u ↔ ∃ n, n ≠ 0 ∧ u ∈ rootsOfUnity n K) ∧
      ∀ m n : ℕ, rootsOfUnity m K ⊔ rootsOfUnity n K ≤ rootsOfUnity (m * n) K) ∧
    (∀ n : ℕ, n ≠ 0 → Function.Surjective (fun z : Circle => z ^ n) ∧
      ∀ z : Circle, z ^ n = 1 ↔ Circle.toUnits z ∈ rootsOfUnity n ℂ) ∧
    (∀ (e : ℤ) (n : ℕ), (((e : ZMod n) = 0) ↔ (n : ℤ) ∣ e) ∧ ((n : ℤ) ∣ e ↔ ∃ c : ℤ, n • c = e)) ∧
    ((∀ e : ℤ, e ≠ 0 → (∀ n : ℕ, (e : ZMod n) = 0 ↔ n ∈ e.natAbs.divisors) ∧
        (∀ N : ℕ, ((Finset.range (N + 1)).filter fun n => n ∈ e.natAbs.divisors).card ≤ e.natAbs) ∧
        ∀ n : ℕ, e.natAbs < n → (e : ZMod n) ≠ 0) ∧
      ∀ n : ℕ, ((-6 : ℤ) : ZMod n) = 0 ↔ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 6) ∧
    ∀ A B : AddSubgroup ℤ, IsCompl A B → A = ⊥ ∨ B = ⊥ := by
  have L : ∀ (e : ℤ) (n : ℕ), ((e : ZMod n) = 0) ↔ (n : ℤ) ∣ e := fun e n => ZMod.intCast_zmod_eq_zero_iff_dvd e n
  have D : ∀ e : ℤ, e ≠ 0 → ∀ n : ℕ, (e : ZMod n) = 0 ↔ n ∈ e.natAbs.divisors := fun e he n => by
    rw [L, Nat.mem_divisors, Int.natCast_dvd]
    exact ⟨fun h => ⟨h, Int.natAbs_ne_zero.2 he⟩, fun h => h.1⟩
  have M : ∀ {m n : ℕ}, m ≠ 0 → (rootsOfUnity m ℂ ≤ rootsOfUnity n ℂ ↔ m ∣ n) := fun {m n} hm => by
    refine ⟨fun h => ?_, fun h => rootsOfUnity_le_of_dvd h⟩
    have p := Complex.isPrimitiveRoot_exp m hm
    obtain ⟨u, hu⟩ := p.isUnit hm
    have p' : IsPrimitiveRoot u m := by rw [← hu] at p; exact IsPrimitiveRoot.coe_units_iff.1 p
    exact p'.dvd_of_pow_eq_one _ ((mem_rootsOfUnity n u).1 (h ((mem_rootsOfUnity m u).2 p'.pow_eq_one)))
  refine ⟨⟨fun h => rootsOfUnity_le_of_dvd h, M, fun h => absurd ((M (by norm_num)).1 h) (by decide)⟩,
    fun {K} _ => ⟨fun u => ?_, fun m n =>
      sup_le (rootsOfUnity_le_of_dvd (Dvd.intro _ rfl)) (rootsOfUnity_le_of_dvd (Dvd.intro_left _ rfl))⟩,
    fun n hn => ⟨circle_pow_surjective hn, fun z => ?_⟩, fun e n => ⟨L e n, ?_⟩,
    ⟨fun e he => ⟨D e he, fun N => ?_, fun n hn h => ?_⟩, fun n => ?_⟩, ?_⟩
  · rw [isOfFinOrder_iff_pow_eq_one]
    simp only [mem_rootsOfUnity, Nat.pos_iff_ne_zero]
  · rw [mem_rootsOfUnity, ← map_pow, ← map_one Circle.toUnits]
    exact ⟨fun h => by rw [h], fun h => Circle.ext (by simpa using congrArg Units.val h)⟩
  · simp only [nsmul_eq_mul]
    exact ⟨fun ⟨c, h⟩ => ⟨c, h.symm⟩, fun ⟨c, h⟩ => ⟨c, h.symm⟩⟩
  · calc _ ≤ (Finset.Icc 1 e.natAbs).card := Finset.card_le_card fun n hn => by
          have := (Finset.mem_filter.1 hn).2
          exact Finset.mem_Icc.2 ⟨Nat.pos_of_mem_divisors this, Nat.divisor_le this⟩
      _ = _ := by simp
  · exact absurd (Nat.divisor_le ((D e he n).1 h)) (by omega)
  · rw [D _ (by norm_num)]
    simp [show (6 : ℕ).divisors = {1, 2, 3, 6} by decide]
  · intro A B h
    by_contra k
    push_neg at k
    obtain ⟨a, ha, a0⟩ := A.bot_or_exists_ne_zero.resolve_left k.1
    obtain ⟨b, hb, b0⟩ := B.bot_or_exists_ne_zero.resolve_left k.2
    have : a * b ∈ A ⊓ B := ⟨by rw [mul_comm]; simpa using A.zsmul_mem ha b, by simpa using B.zsmul_mem hb a⟩
    rw [h.inf_eq_bot] at this
    exact mul_ne_zero a0 b0 this

end MathlibExt.RootsOfUnityLevels
