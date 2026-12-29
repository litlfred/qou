import Mathlib.Logic.Small.Basic
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic
import Mathlib.RingTheory.Valuation.ValuationRing
import QOU.Observations.StandardPart

/-!
# The finite elements of an ordered extension of the reals, and the size of the finite surreals

`K` is an ordered field that contains `ℝ` and an infinite element. `finite_surreals_every_item` says that the finite elements form a convex
valuation ring, that the infinitesimals are its unique maximal ideal and that the standard part is the quotient map onto `ℝ`. It also
says that the finite elements are not small when `K` has the defining property of the surreal numbers: between two sets `L < R` there is
always a number.
-/

namespace QOU.BraidKnot.FiniteSurrealValuation

open QOU.AppendixSurreals SurrealField

universe u v

/-- If every small family above `a` leaves room above `a`, then no interval above `a` is small. -/
theorem not_small {K : Type v} [LinearOrder K] {a b : K} (hab : a < b)
    (h : ∀ (ι : Type u) (r : ι → K), (∀ i, a < r i) → ∃ x, a < x ∧ ∀ i, x < r i) : ¬ Small.{u} {x : K // a < x ∧ x ≤ b} := by
  intro hs
  obtain ⟨x, hx, hr⟩ := h (Shrink.{u} {x : K // a < x ∧ x ≤ b}) (fun i => ((equivShrink _).symm i).1) fun i => ((equivShrink _).symm i).2.1
  have hb : x < b := by simpa using hr (equivShrink _ ⟨b, hab, le_rfl⟩)
  have := hr (equivShrink _ ⟨x, hx, hb.le⟩)
  rw [Equiv.symm_apply_apply] at this
  exact lt_irrefl _ this

section
variable {K : Type v} [SurrealBase K]

/-- The infinitesimals, as an ideal of the finite elements: the kernel of the standard part. -/
noncomputable def infinitesimals : Ideal (finiteSubring (K := K)) := RingHom.ker standardPartRingHom

theorem mem_infinitesimals (x : finiteSubring (K := K)) : x ∈ infinitesimals ↔ IsInfinitesimal (x : K) := by
  refine ⟨fun h => ?_, fun h => standardPart_of_infinitesimal h⟩
  have h0 : standardPart (x : K) = 0 := h
  have := standardPart_spec x.2
  rwa [h0, map_zero, sub_zero] at this

/-- A finite element that is not infinitesimal has a finite inverse. -/
theorem isUnit_iff (x : finiteSubring (K := K)) : IsUnit x ↔ ¬ IsInfinitesimal (x : K) := by
  constructor
  · intro hu h
    have := (mem_infinitesimals x).2 h
    exact (RingHom.ker_ne_top (standardPartRingHom (K := K))) (Ideal.eq_top_of_isUnit_mem _ this hu)
  · intro h
    have h' : ∃ ε : ℝ, 0 < ε ∧ ofReal (K := K) ε ≤ |(x : K)| := by
      by_contra hc
      push_neg at hc
      exact h hc
    obtain ⟨ε, hε, hx⟩ := h'
    have hε' : (0 : K) < ofReal (K := K) ε := by rw [← map_zero (ofReal (K := K))]; exact ofReal_strictMono hε
    have hx0 : (x : K) ≠ 0 := fun h0 => by rw [h0, abs_zero] at hx; exact absurd hx (not_le.2 hε')
    obtain ⟨n, hn⟩ := ofReal_isFinite (K := K) ε⁻¹
    have hf : IsFinite ((x : K)⁻¹) := ⟨n, by
      rw [abs_inv]
      refine le_trans ((inv_le_inv₀ (abs_pos.2 hx0) hε').2 hx) ?_
      rw [← map_inv₀]
      exact (le_abs_self _).trans hn⟩
    exact isUnit_iff_exists_inv.2 ⟨⟨(x : K)⁻¹, hf⟩, Subtype.ext (mul_inv_cancel₀ hx0)⟩

/-- An element that is not finite has an infinitesimal inverse. -/
theorem inv_of_not_finite {x : K} (h : ¬ IsFinite x) : IsInfinitesimal x⁻¹ := by
  intro ε hε
  have hε' : (0 : K) < ofReal (K := K) ε := by rw [← map_zero (ofReal (K := K))]; exact ofReal_strictMono hε
  obtain ⟨n, hn⟩ := ofReal_isFinite (K := K) ε⁻¹
  have hx : (n : K) < |x| := lt_of_not_ge fun hc => h ⟨n, hc⟩
  have hi : ofReal (K := K) ε⁻¹ < |x| := ((le_abs_self _).trans hn).trans_lt hx
  rw [map_inv₀] at hi
  rw [abs_inv]
  have h0 : (0 : K) < (ofReal (K := K) ε)⁻¹ := inv_pos.2 hε'
  exact (inv_lt_comm₀ (h0.trans hi) hε').2 hi

/-- **The finite surreals: every statement of the page.** -/
theorem finite_surreals_every_item :
    -- the subring of finite elements is convex, and it contains `x` or `x⁻¹` for every `x`
    (∀ x : K, x ∈ finiteSubring (K := K) ↔ ∃ n : ℕ, -(n : K) < x ∧ x < n) ∧
    (∀ x y z : K, x ∈ finiteSubring (K := K) → z ∈ finiteSubring (K := K) → x ≤ y → y ≤ z → y ∈ finiteSubring (K := K)) ∧
    (∀ x : K, x ∈ finiteSubring (K := K) ∨ x⁻¹ ∈ finiteSubring (K := K)) ∧ ValuationRing (finiteSubring (K := K)) ∧
    -- the infinitesimals are its unique maximal ideal
    (∃ m : Ideal (finiteSubring (K := K)), (∀ x, x ∈ m ↔ IsInfinitesimal (x : K)) ∧ m.IsMaximal ∧
      (∀ m' : Ideal (finiteSubring (K := K)), m'.IsMaximal → m' = m) ∧
      -- the standard part is the quotient map onto the reals
      ∃ e : (finiteSubring (K := K)) ⧸ m ≃+* ℝ, ∀ x, e (Ideal.Quotient.mk m x) = standardPart (x : K)) ∧
    -- the standard part of `x` is the unique real infinitely close to `x`
    (∀ x : K, IsFinite x → ∀ r : ℝ, (∀ n : ℕ, 0 < n → |x - ofReal (K := K) r| * n < 1) ↔ r = standardPart x) ∧
    (∃ x : K, x ∉ finiteSubring (K := K)) ∧
    -- the finite elements are not a small set when `K` has the interpolation property of the surreal numbers
    ((∀ (ι : Type u) (r : ι → K), (∀ i, 0 < r i) → ∃ x, 0 < x ∧ ∀ i, x < r i) → ¬ Small.{u} (finiteSubring (K := K))) := by
  have hin : ∀ x : K, x ∈ finiteSubring (K := K) ∨ x⁻¹ ∈ finiteSubring (K := K) := fun x => by
    by_cases h : IsFinite x
    · exact Or.inl h
    · exact Or.inr (inv_of_not_finite h).isFinite
  have hlt : ∀ x : K, x ∈ finiteSubring (K := K) ↔ ∃ n : ℕ, -(n : K) < x ∧ x < n := fun x => by
    constructor
    · rintro ⟨n, hn⟩
      refine ⟨n + 1, abs_lt.1 (hn.trans_lt ?_)⟩
      push_cast; exact lt_add_one _
    · rintro ⟨n, hn⟩; exact ⟨n, (abs_lt.2 hn).le⟩
  have hmax : (infinitesimals (K := K)).IsMaximal := RingHom.ker_isMaximal_of_surjective _ fun r =>
    ⟨⟨ofReal (K := K) r, ofReal_isFinite r⟩, standardPart_ofReal (K := K) r⟩
  refine ⟨hlt, fun x y z hx hz h1 h2 => ?_, hin, ?_, ⟨infinitesimals, mem_infinitesimals, hmax, fun m' hm' => ?_,
    RingHom.quotientKerEquivOfSurjective (f := standardPartRingHom (K := K))
      fun r => ⟨⟨ofReal (K := K) r, ofReal_isFinite r⟩, standardPart_ofReal (K := K) r⟩,
    fun x => rfl⟩, fun x hx r => ⟨fun h => ?_, ?_⟩, ⟨omegaSurreal, ?_⟩, fun h hs => ?_⟩
  · obtain ⟨n, hn, -⟩ := (hlt x).1 hx
    obtain ⟨k, -, hk⟩ := (hlt z).1 hz
    refine (hlt y).2 ⟨max n k, ?_, ?_⟩
    · refine lt_of_le_of_lt (neg_le_neg ?_) (hn.trans_le h1); exact_mod_cast le_max_left n k
    · refine lt_of_lt_of_le (h2.trans_lt hk) ?_; exact_mod_cast le_max_right n k
  · suffices h : PreValuationRing (finiteSubring (K := K)) from {}
    refine ⟨fun a b => ?_⟩
    by_cases hb : (b : K) = 0
    · exact ⟨0, Or.inl (Subtype.ext (by simp [hb]))⟩
    by_cases ha : (a : K) = 0
    · exact ⟨0, Or.inr (Subtype.ext (by simp [ha]))⟩
    rcases hin ((a : K)⁻¹ * b) with h | h
    · exact ⟨⟨_, h⟩, Or.inl (Subtype.ext (mul_inv_cancel_left₀ ha _))⟩
    · refine ⟨⟨_, h⟩, Or.inr (Subtype.ext ?_)⟩
      change (b : K) * ((a : K)⁻¹ * b)⁻¹ = a
      rw [mul_inv, inv_inv, mul_comm (a : K), mul_inv_cancel_left₀ hb]
  · refine hm'.eq_of_le hmax.ne_top fun x hx => (mem_infinitesimals x).2 ?_
    by_contra hc
    exact hm'.ne_top (Ideal.eq_top_of_isUnit_mem _ hx ((isUnit_iff x).2 hc))
  · refine (standardPart_unique (x := x) ?_ (standardPart_spec hx))
    intro ε hε
    obtain ⟨n, hn⟩ := exists_nat_gt ε⁻¹
    have hn0 : (0 : ℝ) < n := (inv_pos.2 hε).trans hn
    have h1 := h n (by exact_mod_cast hn0)
    have h2 : (1 : K) < ofReal (K := K) ε * n := by
      rw [← map_one (ofReal (K := K)), ← map_natCast (ofReal (K := K)) n, ← map_mul]
      refine ofReal_strictMono ?_
      rwa [← inv_lt_iff_one_lt_mul₀' hε]
    have h3 : (0 : K) < n := by exact_mod_cast hn0
    exact lt_of_mul_lt_mul_right (h1.trans h2) h3.le
  · rintro rfl n hn
    have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
    have := standardPart_spec hx (n : ℝ)⁻¹ (inv_pos.2 hn0)
    rw [map_inv₀, map_natCast] at this
    have h3 : (0 : K) < n := by exact_mod_cast hn
    have h4 := mul_lt_mul_of_pos_right this h3
    rwa [inv_mul_cancel₀ h3.ne'] at h4
  · rintro ⟨n, hn⟩
    exact absurd ((le_abs_self _).trans hn) (not_le.2 (omegaSurreal_gt_natCast n))
  · refine not_small (K := K) (a := 0) (b := 1) zero_lt_one h ?_
    refine small_of_injective (β := finiteSubring (K := K))
      (f := fun x => ⟨x.1, 1, by rw [abs_of_pos x.2.1]; exact_mod_cast x.2.2⟩) fun x y hxy => ?_
    have h1 : (x : K) = y := congrArg (fun z : finiteSubring (K := K) => (z : K)) hxy
    exact Subtype.ext h1

end
end QOU.BraidKnot.FiniteSurrealValuation
