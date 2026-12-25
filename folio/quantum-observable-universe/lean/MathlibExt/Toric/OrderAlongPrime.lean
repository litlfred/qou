import Mathlib.RingTheory.DedekindDomain.AdicValuation
import Mathlib.RingTheory.DiscreteValuationRing.Basic
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.Localization.AtPrime.Basic
import Mathlib.RingTheory.Valuation.Discrete.Basic

/-!
# The order of a rational function along a prime divisor

Let `A` be a domain with fraction field `K`, and let `P` be a prime ideal of `A` at which the
localization is a discrete valuation ring. `OrderGE P n f` says that the rational function `f` has
order at least `n` along `P`: it is `t ^ n` times a quotient `a / s`, with `t` a generator of `P` in
the local ring and `s` outside `P`. It is stated without fractions, for any `A`-algebra `K`.

* `orderGE_iff_valuation`: this is the valuation of Mathlib;
* `IsParameter.height_eq_one`, `IsParameter.isDiscreteValuationRing`: if every nonzero element of
  `A` is, up to elements outside `P`, a power of a fixed `t ∈ P`, then `P` has height one and its
  local ring is a discrete valuation ring.

## References

* D. Cox, J. Little, H. Schenck, *Toric varieties*, §4.0. [cox-little-schenck2011]
-/

namespace MathlibExt.Toric

variable {A : Type*} [CommRing A]

/-- The element `t` of the prime `P` generates the maximal ideal of the local ring at `P`. -/
def IsUniformizer (P : Ideal A) (t : A) : Prop :=
  t ∈ P ∧ t ≠ 0 ∧ ∀ a ∈ P, ∃ s ∉ P, ∃ b, s * a = b * t

/-- The element `f` has order at least `n` along the prime `P`: up to a factor outside `P`, it is a
multiple of `t ^ n`, for a uniformizer `t` and `n = j - i`. -/
def OrderGE {K : Type*} [CommRing K] [Algebra A K] (P : Ideal A) (n : ℤ) (f : K) : Prop :=
  ∃ t, IsUniformizer P t ∧ ∃ s ∉ P, ∃ (a : A) (i j : ℕ), (j : ℤ) - i = n ∧
    f * algebraMap A K (s * t ^ i) = algebraMap A K (a * t ^ j)

/-- Up to elements outside `P`, every nonzero element of `A` is a power of `t ∈ P`. -/
structure IsParameter (P : Ideal A) (t : A) : Prop where
  mem : t ∈ P
  ne_zero : t ≠ 0
  factor : ∀ a ≠ 0, ∃ n : ℕ, ∃ s ∉ P, ∃ b ∉ P, s * a = b * t ^ n

variable {P : Ideal A} {t : A}

theorem IsParameter.isUniformizer [P.IsPrime] (h : IsParameter P t) : IsUniformizer P t := by
  refine ⟨h.mem, h.ne_zero, fun a ha => ?_⟩
  by_cases h0 : a = 0
  · exact ⟨1, (Ideal.ne_top_iff_one P).1 Ideal.IsPrime.ne_top', 0, by simp [h0]⟩
  obtain ⟨n, s, hs, b, hb, e⟩ := h.factor a h0
  cases n with
  | zero =>
    rw [pow_zero, mul_one] at e
    exact absurd (e ▸ P.mul_mem_left s ha) hb
  | succ n => exact ⟨s, hs, b * t ^ n, by rw [e]; ring⟩

/-- A prime with a parameter has height one. -/
theorem IsParameter.height_eq_one [IsDomain A] [hP : P.IsPrime] (h : IsParameter P t) :
    P.height = 1 := by
  refine le_antisymm ?_ ?_
  · have h' := Ideal.height_le_iff (p := P) (n := 1)
    refine h'.2 fun Q hQ hlt => ?_
    suffices Q = ⊥ by subst this; simp
    by_contra hne
    obtain ⟨a, ha, h0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hne
    obtain ⟨n, s, hs, b, hb, e⟩ := h.factor a h0
    have h1 : b * t ^ n ∈ Q := e ▸ Q.mul_mem_left s ha
    have ht : t ∈ Q := hQ.mem_of_pow_mem n ((hQ.mem_or_mem h1).resolve_left fun k => hb (hlt.le k))
    refine hlt.not_ge fun x hx => ?_
    obtain ⟨s', hs', b', e'⟩ := h.isUniformizer.2.2 x hx
    exact (hQ.mem_or_mem (e' ▸ Q.mul_mem_left b' ht : s' * x ∈ Q)).resolve_left
      fun k => hs' (hlt.le k)
  · rw [Order.one_le_iff_pos, pos_iff_ne_zero, Ideal.height_eq_primeHeight, Ne,
      Ideal.primeHeight_eq_zero_iff, IsDomain.minimalPrimes_eq_singleton_bot]
    rintro rfl
    exact h.ne_zero h.mem

/-- In a domain, a prime of height one contains no other nonzero prime. -/
theorem eq_of_height_eq_one [IsDomain A] [hP : P.IsPrime] (h : P.height = 1) {Q : Ideal A}
    [hQ : Q.IsPrime] (h0 : Q ≠ ⊥) (hle : Q ≤ P) : Q = P := by
  by_contra hne
  have h1 := (Ideal.height_le_iff (p := P) (n := 1)).1 h.le Q hQ (lt_of_le_of_ne hle hne)
  have h2 : Q.height = 0 := by simpa [ENat.lt_one_iff_eq_zero] using h1
  rw [Ideal.height_eq_primeHeight, Ideal.primeHeight_eq_zero_iff,
    IsDomain.minimalPrimes_eq_singleton_bot] at h2
  exact h0 h2

/-- The local ring at a prime with a parameter is a discrete valuation ring. -/
theorem IsParameter.isDiscreteValuationRing [IsDomain A] [hP : P.IsPrime] (h : IsParameter P t) :
    IsDiscreteValuationRing (Localization.AtPrime P) := by
  have hinj : Function.Injective (algebraMap A (Localization.AtPrime P)) :=
    IsLocalization.injective _ P.primeCompl_le_nonZeroDivisors
  have hu : ∀ s ∉ P, IsUnit (algebraMap A (Localization.AtPrime P) s) := fun s hs =>
    IsLocalization.map_units (Localization.AtPrime P) (⟨s, hs⟩ : P.primeCompl)
  have fac : ∀ x : Localization.AtPrime P, x ≠ 0 → ∃ n : ℕ,
      Associated (algebraMap A (Localization.AtPrime P) t ^ n) x := by
    intro x hx
    obtain ⟨⟨a, s⟩, e⟩ := IsLocalization.surj P.primeCompl x
    have ha : a ≠ 0 := by
      rintro rfl
      rw [map_zero] at e
      exact hx ((IsLocalization.map_units _ s).mul_left_eq_zero.1 e)
    obtain ⟨n, r, hr, b, hb, e'⟩ := h.factor a ha
    refine ⟨n, ?_⟩
    have h1 : Associated x (algebraMap A (Localization.AtPrime P) a) := by
      rw [← e]; exact associated_mul_unit_right _ _ (IsLocalization.map_units _ s)
    have h2 : Associated (algebraMap A (Localization.AtPrime P) a)
        (algebraMap A (Localization.AtPrime P) (r * a)) := by
      rw [map_mul]; exact associated_unit_mul_right _ _ (hu r hr)
    have h3 : Associated (algebraMap A (Localization.AtPrime P) t ^ n)
        (algebraMap A (Localization.AtPrime P) (b * t ^ n)) := by
      rw [map_mul, map_pow]; exact associated_unit_mul_right _ _ (hu b hb)
    exact h3.trans ((e' ▸ h2.symm).trans h1.symm)
  refine IsDiscreteValuationRing.ofHasUnitMulPowIrreducibleFactorization
    ⟨algebraMap A _ t, ?_, fun {x} hx => fac x hx⟩
  have hnu : ¬ IsUnit (algebraMap A (Localization.AtPrime P) t) := fun k =>
    ((IsLocalization.AtPrime.isUnit_to_map_iff (Localization.AtPrime P) P t).1 k) h.mem
  have h0 : algebraMap A (Localization.AtPrime P) t ≠ 0 :=
    (map_ne_zero_iff _ hinj).2 h.ne_zero
  refine ⟨hnu, fun {x y} e => ?_⟩
  have hx : x ≠ 0 := by rintro rfl; exact h0 (by simpa using e)
  have hy : y ≠ 0 := by rintro rfl; exact h0 (by simpa using e)
  obtain ⟨n, hn⟩ := fac x hx
  obtain ⟨m, hm⟩ := fac y hy
  rcases n with - | n
  · exact .inl (by simpa using hn.isUnit (by simp))
  rcases m with - | m
  · exact .inr (by simpa using hm.isUnit (by simp))
  exfalso
  have h1 : Associated (algebraMap A (Localization.AtPrime P) t ^ (n + 1 + (m + 1)))
      (algebraMap A (Localization.AtPrime P) t) := by
    rw [pow_add]; nth_rw 3 [e]; exact hn.mul_mul hm
  obtain ⟨c, hc⟩ := h1.dvd
  refine hnu (IsUnit.of_mul_eq_one (a := _) (algebraMap A _ t ^ (n + m) * c) ?_)
  refine mul_left_cancel₀ h0 (Eq.trans ?_ (hc.symm.trans (mul_one _).symm))
  ring

/-- The order does not depend on the uniformizer. -/
theorem orderGE_iff [IsDomain A] [hP : P.IsPrime] {K : Type*} [CommRing K] [Algebra A K]
    (ht : IsUniformizer P t) (n : ℤ) (f : K) :
    OrderGE P n f ↔ ∃ s ∉ P, ∃ (a : A) (i j : ℕ), (j : ℤ) - i = n ∧
      f * algebraMap A K (s * t ^ i) = algebraMap A K (a * t ^ j) := by
  refine ⟨?_, fun h => ⟨t, ht, h⟩⟩
  rintro ⟨r, hr, s, hs, a, i, j, hn, e⟩
  obtain ⟨c, hc, d, h1⟩ := ht.2.2 r hr.1
  obtain ⟨c', hc', d', h2⟩ := hr.2.2 t ht.1
  have h3 : c * c' = d * d' := mul_right_cancel₀ hr.2.1 (by linear_combination c' * h1 + d * h2)
  have hd : d ∉ P := fun k =>
    (h3 ▸ fun k => (hP.mem_or_mem k).elim hc hc' : d * d' ∉ P) (P.mul_mem_right _ k)
  have hpow : ∀ x ∉ P, ∀ m : ℕ, x ^ m ∉ P := fun x hx m k => hx (hP.mem_of_pow_mem m k)
  refine ⟨s * (c ^ j * d ^ i), fun k => (hP.mem_or_mem k).elim hs fun k =>
    (hP.mem_or_mem k).elim (hpow c hc j) (hpow d hd i), a * (c ^ i * d ^ j), i, j, hn, ?_⟩
  have e1 : s * (c ^ j * d ^ i) * t ^ i = s * r ^ i * (c ^ j * c ^ i) := by
    have : d ^ i * t ^ i = c ^ i * r ^ i := by rw [← mul_pow, ← mul_pow, h1]
    linear_combination s * c ^ j * this
  have e2 : a * (c ^ i * d ^ j) * t ^ j = a * r ^ j * (c ^ j * c ^ i) := by
    have : d ^ j * t ^ j = c ^ j * r ^ j := by rw [← mul_pow, ← mul_pow, h1]
    linear_combination a * c ^ i * this
  rw [e1, e2, map_mul _ (s * r ^ i), map_mul _ (a * r ^ j), ← mul_assoc, e]

/-- The elements of order at least zero are those of the local ring. -/
theorem orderGE_zero_iff [IsDomain A] [P.IsPrime] {K : Type*} [CommRing K] [IsDomain K]
    [Algebra A K] [FaithfulSMul A K] (ht : IsUniformizer P t) (f : K) :
    OrderGE P 0 f ↔ ∃ s ∉ P, ∃ a, f * algebraMap A K s = algebraMap A K a := by
  rw [orderGE_iff ht]
  constructor
  · rintro ⟨s, hs, a, i, j, hn, e⟩
    obtain rfl : j = i := by omega
    refine ⟨s, hs, a, mul_right_cancel₀ (b := algebraMap A K (t ^ j)) ?_ ?_⟩
    · exact (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective A K)).2 (pow_ne_zero _ ht.2.1)
    · rw [mul_assoc, ← map_mul, ← map_mul, e]
  · rintro ⟨s, hs, a, e⟩
    exact ⟨s, hs, a, 0, 0, by simp, by simpa using e⟩

/-- The local ring at `P`. -/
local notation "Lₚ" => Localization.AtPrime P

/-- The fraction field of the local ring at `P`. -/
local notation "Kₚ" => FractionRing (Localization.AtPrime P)

/-- **The order is the valuation of the local ring**: `f` has order at least `n` along `P` when its
valuation is at most `exp (-n)`. -/
theorem orderGE_iff_valuation [IsDomain A] [hP : P.IsPrime]
    [IsDiscreteValuationRing Lₚ] (n : ℤ) (f : Kₚ) :
    OrderGE P n f ↔
      (IsDiscreteValuationRing.maximalIdeal Lₚ).valuation Kₚ f ≤ WithZero.exp (-n) := by
  let v := (IsDiscreteValuationRing.maximalIdeal Lₚ).valuation Kₚ
  have hinj : Function.Injective (algebraMap A Lₚ) :=
    IsLocalization.injective _ P.primeCompl_le_nonZeroDivisors
  have hinjK : Function.Injective (algebraMap A Kₚ) := by
    rw [IsScalarTower.algebraMap_eq A Lₚ Kₚ]
    exact (IsFractionRing.injective Lₚ Kₚ).comp hinj
  have hu : ∀ s ∉ P, IsUnit (algebraMap A Lₚ s) := fun s hs =>
    IsLocalization.map_units Lₚ (⟨s, hs⟩ : P.primeCompl)
  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible Lₚ
  obtain ⟨⟨t, s⟩, hts⟩ := IsLocalization.surj P.primeCompl ϖ
  simp only at hts
  have hmax := hϖ.maximalIdeal_eq
  have hass : Associated ϖ (algebraMap A Lₚ t) := by
    rw [← hts]; exact associated_mul_unit_right _ _ (IsLocalization.map_units Lₚ s)
  have hspan : IsLocalRing.maximalIdeal Lₚ = Ideal.span {algebraMap A Lₚ t} := by
    rw [hmax, Ideal.span_singleton_eq_span_singleton]; exact hass
  have hT0 : algebraMap A Lₚ t ≠ 0 := hass.ne_zero_iff.1 hϖ.ne_zero
  have memP : ∀ a : A, a ∈ P ↔ algebraMap A Lₚ a ∈ IsLocalRing.maximalIdeal Lₚ := fun a =>
    (IsLocalization.AtPrime.to_map_mem_maximal_iff Lₚ P a).symm
  have ht : IsUniformizer P t := by
    refine ⟨(memP t).2 (hspan ▸ Ideal.mem_span_singleton_self _), fun h => hT0 (by simp [h]),
      fun a ha => ?_⟩
    obtain ⟨c, hc⟩ := Ideal.mem_span_singleton'.1 (hspan ▸ (memP a).1 ha)
    obtain ⟨⟨b, r⟩, hb⟩ := IsLocalization.surj P.primeCompl c
    refine ⟨r, r.2, b, hinj ?_⟩
    simp only at hb
    rw [map_mul, map_mul, ← hc, ← hb]; ring
  have hvt : v (algebraMap A Kₚ t) = WithZero.exp (-1 : ℤ) := by
    rw [IsScalarTower.algebraMap_apply A Lₚ Kₚ,
      IsDedekindDomain.HeightOneSpectrum.valuation_of_algebraMap]
    exact IsDedekindDomain.HeightOneSpectrum.intValuation_singleton _ hT0 hspan
  have hvu : ∀ x : Lₚ, IsUnit x → v (algebraMap Lₚ Kₚ x) = 1 := by
    intro x hx
    obtain ⟨y, hy⟩ := hx.exists_right_inv
    have h1 : v (algebraMap Lₚ Kₚ x) ≤ 1 := IsDedekindDomain.HeightOneSpectrum.valuation_le_one _ _
    have h2 : v (algebraMap Lₚ Kₚ y) ≤ 1 := IsDedekindDomain.HeightOneSpectrum.valuation_le_one _ _
    have h3 : v (algebraMap Lₚ Kₚ x) * v (algebraMap Lₚ Kₚ y) = 1 := by
      rw [← map_mul, ← map_mul, hy, map_one, map_one]
    refine le_antisymm h1 ?_
    calc (1 : WithZero (Multiplicative ℤ)) = _ := h3.symm
      _ ≤ v (algebraMap Lₚ Kₚ x) * 1 := mul_le_mul_left' h2 _
      _ = _ := mul_one _
  have htK : algebraMap A Kₚ t ≠ 0 := (map_ne_zero_iff _ hinjK).2 ht.2.1
  have hv1 : ∀ r ∉ P, v (algebraMap A Kₚ r) = 1 := fun r hr => by
    rw [IsScalarTower.algebraMap_apply A Lₚ Kₚ]; exact hvu _ (hu r hr)
  have hvp : ∀ i : ℤ, v (algebraMap A Kₚ t ^ i) = WithZero.exp (-i) := fun i => by
    rw [map_zpow₀, hvt, ← WithZero.exp_zsmul]; simp
  have hvt' : ∀ i : ℕ, v (algebraMap A Kₚ (t ^ i)) = WithZero.exp (-(i : ℤ)) := fun i => by
    rw [map_pow (algebraMap A Kₚ), ← zpow_natCast, hvp]
  change OrderGE P n f ↔ v f ≤ _
  rw [orderGE_iff ht]
  constructor
  · rintro ⟨r, hr, a, i, j, hn, e⟩
    have h2 : v (algebraMap A Kₚ a) ≤ 1 := by
      rw [IsScalarTower.algebraMap_apply A Lₚ Kₚ]
      exact IsDedekindDomain.HeightOneSpectrum.valuation_le_one _ _
    have h3 := congrArg v e
    rw [map_mul, map_mul, map_mul, map_mul, map_mul, hv1 r hr, one_mul, hvt', hvt'] at h3
    have h4 : v f = v (algebraMap A Kₚ a) * WithZero.exp (-n) := by
      have h5 : v f * WithZero.exp (-(i : ℤ)) * WithZero.exp (i : ℤ) = v f := by
        rw [mul_assoc, ← WithZero.exp_add]; simp
      rw [← h5, h3, mul_assoc, ← WithZero.exp_add]
      congr 2; omega
    rw [h4]
    exact mul_le_of_le_one_left' h2
  · intro h
    have h1 : v (f * algebraMap A Kₚ t ^ (-n)) ≤ 1 := by
      rw [map_mul, hvp, neg_neg]
      calc _ ≤ WithZero.exp (-n) * WithZero.exp n := mul_le_mul_right' h _
        _ = 1 := by rw [← WithZero.exp_add]; simp
    obtain ⟨x, hx⟩ := IsDiscreteValuationRing.exists_lift_of_le_one h1
    obtain ⟨⟨a, r⟩, ha⟩ := IsLocalization.surj P.primeCompl x
    simp only at ha
    have h2 := congrArg (algebraMap Lₚ Kₚ) ha
    rw [map_mul, hx, ← IsScalarTower.algebraMap_apply, ← IsScalarTower.algebraMap_apply] at h2
    have h3 : algebraMap A Kₚ t ^ (-n) * algebraMap A Kₚ t ^ n.toNat
        = algebraMap A Kₚ t ^ (-n).toNat := by
      rw [← zpow_natCast, ← zpow_natCast, ← zpow_add₀ htK]
      congr 1; omega
    refine ⟨r, r.2, a, (-n).toNat, n.toNat, by omega, ?_⟩
    rw [map_mul, map_mul, map_pow, map_pow, ← h3, ← h2]
    ring

end MathlibExt.Toric
