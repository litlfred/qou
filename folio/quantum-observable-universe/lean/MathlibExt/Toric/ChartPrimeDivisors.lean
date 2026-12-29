import MathlibExt.Toric.LaurentFactorial
import MathlibExt.Toric.OrderAlongPrime
import Mathlib.Algebra.Algebra.Subalgebra.Basic

/-!
# The prime divisors of an affine toric variety

`M` is a lattice, `σ` a finite set of rays, each given by its primitive functional `u ρ : M → ℤ`.
The affine toric variety of the cone on these rays has the coordinate ring
`chart k (dualCone u σ)`: the Laurent polynomials whose exponents `m` satisfy `0 ≤ u ρ m` for all
`ρ ∈ σ`. The base ring `k` is a factorial domain, for example a field or `ℤ`.

* `rayIdeal`: the prime divisor `D_ρ` of a ray;
* `isParameter_rayIdeal`, `orderGE_rayIdeal`: `D_ρ` is a prime divisor, its local ring is a discrete
  valuation ring, and the order of a Laurent polynomial along `D_ρ` is the least value of `u ρ` on
  its exponents;
* `eq_rayIdeal_or`: a prime of height one is some `D_ρ`, or it contains no character;
* `isParameter_of_no_character`: in the second case it also has a parameter;
* `torusIdeal`: every prime element of the Laurent polynomials gives a prime of the second kind.

## References

* D. Cox, J. Little, H. Schenck, *Toric varieties*, §1.2, §3.2, §4.1. [cox-little-schenck2011]
-/

namespace MathlibExt.Toric

open AddMonoidAlgebra Finset

variable {k M ι : Type*} [CommRing k] [AddCommGroup M] [DecidableEq M]

/-- The character `χ ^ m`, as a Laurent polynomial. -/
noncomputable def character (k : Type*) [CommRing k] (m : M) : AddMonoidAlgebra k M := single m 1

omit [DecidableEq M] in
theorem character_mul (m n : M) : character k m * character k n = character k (m + n) := by
  simp [character, single_mul_single]

omit [DecidableEq M] in
theorem character_zero : character k (0 : M) = 1 := rfl

omit [DecidableEq M] in
theorem character_pow (m : M) (n : ℕ) : character k m ^ n = character k (n • m) := by
  simp [character, single_pow]

omit [DecidableEq M] in
theorem isUnit_character (m : M) : IsUnit (character k m) :=
  IsUnit.of_mul_eq_one (a := _) (character k (-m)) (by rw [character_mul, add_neg_cancel, character_zero])

/-- The exponents of a product are sums of exponents. -/
theorem exists_add_of_mem_support_mul {f g : AddMonoidAlgebra k M} {m : M}
    (h : m ∈ (f * g).coeff.support) : ∃ a ∈ f.coeff.support, ∃ b ∈ g.coeff.support, a + b = m := by
  exact Finset.mem_add.1 (support_coeff_mul_subset f g h)

omit [AddCommGroup M] [DecidableEq M] in
theorem mem_support_character [Nontrivial k] {m n : M} :
    m ∈ (character k n).coeff.support ↔ m = n := by
  simp [character, Finsupp.support_single_ne_zero]

omit [AddCommGroup M] [DecidableEq M] in
theorem eq_of_mem_support_character {m n : M} (h : m ∈ (character k n).coeff.support) : m = n := by
  simpa using Finsupp.support_single_subset h

theorem exists_of_mem_support_mul_character {f : AddMonoidAlgebra k M} {n m : M}
    (h : m ∈ (f * character k n).coeff.support) : ∃ a ∈ f.coeff.support, a + n = m := by
  obtain ⟨a, ha, b, hb, e⟩ := exists_add_of_mem_support_mul h
  exact ⟨a, ha, by rw [← e, eq_of_mem_support_character hb]⟩

omit [DecidableEq M] in
theorem mem_support_mul_character {f : AddMonoidAlgebra k M} {n a : M} (h : a ∈ f.coeff.support) :
    a + n ∈ (f * character k n).coeff.support := by
  rw [Finsupp.mem_support_iff] at h ⊢
  rwa [character, coeff_mul_single_eq_coeff_mul (m₁ := a + n) a (fun b _ => by simp), mul_one]

/-- The least values of a functional on the exponents add up in a product. -/
theorem exists_min_mul [IsDomain (AddMonoidAlgebra k M)] (v : M →+ ℤ) {f g : AddMonoidAlgebra k M}
    {d e : ℤ} (hf : ∀ m ∈ f.coeff.support, d ≤ v m) (hg : ∀ m ∈ g.coeff.support, e ≤ v m)
    (hf' : ∃ m ∈ f.coeff.support, v m = d) (hg' : ∃ m ∈ g.coeff.support, v m = e) :
    ∃ m ∈ (f * g).coeff.support, v m = d + e := by
  let f₀ : AddMonoidAlgebra k M := ofCoeff (Finsupp.filter (fun m => v m = d) f.coeff)
  let f₁ : AddMonoidAlgebra k M := ofCoeff (Finsupp.filter (fun m => ¬ v m = d) f.coeff)
  let g₀ : AddMonoidAlgebra k M := ofCoeff (Finsupp.filter (fun m => v m = e) g.coeff)
  let g₁ : AddMonoidAlgebra k M := ofCoeff (Finsupp.filter (fun m => ¬ v m = e) g.coeff)
  have ef : f₀ + f₁ = f :=
    AddMonoidAlgebra.ext (Finsupp.filter_pos_add_filter_neg f.coeff _)
  have eg : g₀ + g₁ = g :=
    AddMonoidAlgebra.ext (Finsupp.filter_pos_add_filter_neg g.coeff _)
  have s0 : ∀ m ∈ f₀.coeff.support, v m = d := fun m hm => by
    rw [coeff_ofCoeff, Finsupp.support_filter, mem_filter] at hm; exact hm.2
  have s1 : ∀ m ∈ f₁.coeff.support, d < v m := fun m hm => by
    rw [coeff_ofCoeff, Finsupp.support_filter, mem_filter] at hm
    exact lt_of_le_of_ne (hf m hm.1) (Ne.symm hm.2)
  have t0 : ∀ m ∈ g₀.coeff.support, v m = e := fun m hm => by
    rw [coeff_ofCoeff, Finsupp.support_filter, mem_filter] at hm; exact hm.2
  have t1 : ∀ m ∈ g₁.coeff.support, e < v m := fun m hm => by
    rw [coeff_ofCoeff, Finsupp.support_filter, mem_filter] at hm
    exact lt_of_le_of_ne (hg m hm.1) (Ne.symm hm.2)
  have nf : f₀ ≠ 0 := by
    obtain ⟨m, hm, h⟩ := hf'
    refine coeff_eq_zero.not.1 <| Finsupp.support_nonempty_iff.1
      ⟨m, by rw [coeff_ofCoeff, Finsupp.support_filter, mem_filter]; exact ⟨hm, h⟩⟩
  have ng : g₀ ≠ 0 := by
    obtain ⟨m, hm, h⟩ := hg'
    refine coeff_eq_zero.not.1 <| Finsupp.support_nonempty_iff.1
      ⟨m, by rw [coeff_ofCoeff, Finsupp.support_filter, mem_filter]; exact ⟨hm, h⟩⟩
  have nfg : f₀ * g₀ ≠ 0 := mul_ne_zero nf ng
  obtain ⟨m, hm⟩ := Finsupp.support_nonempty_iff.2 (coeff_eq_zero.not.2 nfg)
  have hv : v m = d + e := by
    obtain ⟨a, ha, b, hb, rfl⟩ := exists_add_of_mem_support_mul hm
    rw [map_add, s0 a ha, t0 b hb]
  refine ⟨m, ?_, hv⟩
  have z1 : (f₀ * g₁ : AddMonoidAlgebra k M).coeff m = 0 := by
    by_contra h
    obtain ⟨a, ha, b, hb, rfl⟩ := exists_add_of_mem_support_mul (Finsupp.mem_support_iff.2 h)
    have := s0 a ha; have := t1 b hb; rw [map_add] at hv; omega
  have z2 : (f₁ * g : AddMonoidAlgebra k M).coeff m = 0 := by
    by_contra h
    obtain ⟨a, ha, b, hb, rfl⟩ := exists_add_of_mem_support_mul (Finsupp.mem_support_iff.2 h)
    have := s1 a ha; have := hg b hb; rw [map_add] at hv; omega
  have ex : f * g = f₀ * g₀ + f₀ * g₁ + f₁ * g := by
    nth_rw 1 [← ef]; rw [add_mul]; nth_rw 1 [← eg]; rw [mul_add]
  rw [Finsupp.mem_support_iff] at hm ⊢
  have : (f * g).coeff m = (f₀ * g₀ : AddMonoidAlgebra k M).coeff m + (f₀ * g₁ : AddMonoidAlgebra k M).coeff m
      + (f₁ * g : AddMonoidAlgebra k M).coeff m := by
    rw [ex]; rfl
  rwa [this, z1, z2, add_zero, add_zero]

/-- The exponents of the regular functions on the affine toric variety of a cone. -/
def dualCone (u : ι → M →+ ℤ) (σ : Finset ι) : AddSubmonoid M where
  carrier := {m | ∀ ρ ∈ σ, 0 ≤ u ρ m}
  zero_mem' := fun ρ _ => by simp
  add_mem' := fun {a b} ha hb ρ hρ => by
    rw [map_add]; exact add_nonneg (ha ρ hρ) (hb ρ hρ)

omit [DecidableEq M] in
theorem mem_dualCone {u : ι → M →+ ℤ} {σ : Finset ι} {m : M} :
    m ∈ dualCone u σ ↔ ∀ ρ ∈ σ, 0 ≤ u ρ m := Iff.rfl

/-- The Laurent polynomials with exponents in the submonoid `S`. -/
def chart (k : Type*) [CommRing k] (S : AddSubmonoid M) : Subalgebra k (AddMonoidAlgebra k M) where
  carrier := {f | ∀ m ∈ f.coeff.support, m ∈ S}
  mul_mem' := fun {f g} hf hg m hm => by
    obtain ⟨a, ha, b, hb, rfl⟩ := exists_add_of_mem_support_mul hm
    exact S.add_mem (hf a ha) (hg b hb)
  add_mem' := fun {f g} hf hg m hm => by
    rcases Finset.mem_union.1 (Finsupp.support_add hm) with h | h
    exacts [hf m h, hg m h]
  algebraMap_mem' := fun r m hm => by
    have : m = 0 := by simpa using Finsupp.support_single_subset hm
    exact this ▸ S.zero_mem

theorem mem_chart {S : AddSubmonoid M} {f : AddMonoidAlgebra k M} :
    f ∈ chart k S ↔ ∀ m ∈ f.coeff.support, m ∈ S := Iff.rfl

theorem character_mem_chart {S : AddSubmonoid M} {m : M} (h : m ∈ S) : character k m ∈ chart k S :=
  fun _ hn => eq_of_mem_support_character hn ▸ h

/-- The functionals `u ρ`, `ρ ∈ σ`, are the primitive generators of the rays of a strongly convex
cone: each is onto `ℤ`, and each ray is a face, cut out by some `m` in the dual cone. -/
structure IsCone (u : ι → M →+ ℤ) (σ : Finset ι) : Prop where
  primitive : ∀ ρ ∈ σ, ∃ m, u ρ m = 1
  face : ∀ ρ ∈ σ, ∃ m, u ρ m = 0 ∧ ∀ τ ∈ σ, τ ≠ ρ → 0 < u τ m

omit [DecidableEq M] in
/-- Finitely many exponents move into the dual cone along a vector on which the functionals are
positive. -/
theorem exists_shift (u : ι → M →+ ℤ) (T : Finset ι) {w : M} (hw : ∀ ρ ∈ T, 0 < u ρ w)
    (F : Finset M) : ∃ N : ℕ, ∀ m ∈ F, ∀ ρ ∈ T, 0 ≤ u ρ (m + N • w) := by
  refine ⟨∑ m ∈ F, ∑ ρ ∈ T, (u ρ m).natAbs, fun m hm ρ hρ => ?_⟩
  have h1 : (u ρ m).natAbs ≤ ∑ m ∈ F, ∑ ρ ∈ T, (u ρ m).natAbs :=
    (single_le_sum (f := fun ρ => (u ρ m).natAbs) (fun _ _ => Nat.zero_le _) hρ).trans
      (single_le_sum (f := fun m => ∑ ρ ∈ T, (u ρ m).natAbs) (fun _ _ => Nat.zero_le _) hm)
  generalize ∑ m ∈ F, ∑ ρ ∈ T, (u ρ m).natAbs = N at h1
  have h2 := hw ρ hρ
  rw [map_add, map_nsmul, nsmul_eq_mul]
  have h3 : (N : ℤ) * 1 ≤ N * u ρ w := mul_le_mul_of_nonneg_left (by omega) (by omega)
  omega

variable [DecidableEq ι] {u : ι → M →+ ℤ} {σ : Finset ι}

omit [DecidableEq M] in
/-- An exponent of the chart with value one on a given ray. -/
theorem IsCone.exists_eq_one (h : IsCone u σ) {ρ : ι} (hρ : ρ ∈ σ) :
    ∃ e ∈ dualCone u σ, u ρ e = 1 := by
  obtain ⟨m, hm⟩ := h.primitive ρ hρ
  obtain ⟨w, hw, hw'⟩ := h.face ρ hρ
  obtain ⟨N, hN⟩ := exists_shift u (σ.erase ρ)
    (fun τ hτ => hw' τ (mem_of_mem_erase hτ) (ne_of_mem_erase hτ)) {m}
  have h1 : u ρ (m + N • w) = 1 := by simp [hm, hw]
  refine ⟨m + N • w, fun τ hτ => ?_, h1⟩
  by_cases e : τ = ρ
  · subst e; omega
  · exact hN m (mem_singleton_self m) τ (mem_erase.2 ⟨e, hτ⟩)

omit [DecidableEq M] in
/-- An exponent in the interior of the dual cone. -/
theorem IsCone.exists_pos (h : IsCone u σ) : ∃ w, ∀ ρ ∈ σ, 0 < u ρ w := by
  have h' : ∀ ρ : σ, ∃ e ∈ dualCone u σ, u ρ e = 1 := fun ρ => h.exists_eq_one ρ.2
  choose e he he' using h'
  refine ⟨∑ ρ, e ρ, fun ρ hρ => ?_⟩
  rw [map_sum]
  have := single_le_sum (f := fun τ => u ρ (e τ)) (fun τ _ => he τ ρ hρ) (mem_univ ⟨ρ, hρ⟩)
  have h1 := he' ⟨ρ, hρ⟩
  simp only at h1 this
  omega

/-- The prime divisor `D_ρ` in the chart of `σ`: the functions whose exponents are positive on
the ray `ρ`. -/
def rayIdeal (k : Type*) [CommRing k] (u : ι → M →+ ℤ) (σ : Finset ι) {ρ : ι} (hρ : ρ ∈ σ) :
    Ideal (chart k (dualCone u σ)) where
  carrier := {f | ∀ m ∈ (f : AddMonoidAlgebra k M).coeff.support, 0 < u ρ m}
  zero_mem' := fun m hm => by simp at hm
  add_mem' := fun {f g} hf hg m hm => by
    rcases Finset.mem_union.1 (Finsupp.support_add hm) with h | h
    exacts [hf m h, hg m h]
  smul_mem' := fun c f hf m hm => by
    obtain ⟨a, ha, b, hb, rfl⟩ := exists_add_of_mem_support_mul hm
    rw [map_add]
    exact add_pos_of_nonneg_of_pos (c.2 a ha ρ hρ) (hf b hb)

omit [DecidableEq ι] in
theorem mem_rayIdeal {ρ : ι} (hρ : ρ ∈ σ) {f : chart k (dualCone u σ)} :
    f ∈ rayIdeal k u σ hρ ↔ ∀ m ∈ (f : AddMonoidAlgebra k M).coeff.support, 0 < u ρ m := Iff.rfl

/-- The character of an exponent of the chart, as a function on the chart. -/
noncomputable def chartCharacter (k : Type*) [CommRing k] {S : AddSubmonoid M} (m : S) :
    chart k S :=
  ⟨character k m, character_mem_chart m.2⟩

omit [DecidableEq ι] in
theorem chartCharacter_mem_rayIdeal [Nontrivial k] {ρ : ι} (hρ : ρ ∈ σ) (m : dualCone u σ) :
    chartCharacter k m ∈ rayIdeal k u σ hρ ↔ 0 < u ρ m :=
  ⟨fun h => h m (mem_support_character.2 rfl), fun h _ hn => eq_of_mem_support_character hn ▸ h⟩

omit [DecidableEq ι] in
theorem not_mem_rayIdeal {ρ : ι} (hρ : ρ ∈ σ) {f : chart k (dualCone u σ)} :
    f ∉ rayIdeal k u σ hρ ↔ ∃ m ∈ (f : AddMonoidAlgebra k M).coeff.support, u ρ m = 0 := by
  rw [mem_rayIdeal]
  push_neg
  exact exists_congr fun m => and_congr_right fun hm => ⟨fun h => le_antisymm h (f.2 m hm ρ hρ),
    fun h => h.le⟩

section Domain

variable [IsDomain k] [Module.Free ℤ M]

instance isPrime_rayIdeal {ρ : ι} (hρ : ρ ∈ σ) : (rayIdeal k u σ hρ).IsPrime := by
  refine ⟨(Ideal.ne_top_iff_one _).2 ?_, fun {f g} h => ?_⟩
  · rw [not_mem_rayIdeal]
    exact ⟨0, mem_support_character.2 rfl, map_zero _⟩
  · by_contra hc
    push_neg at hc
    rw [not_mem_rayIdeal, not_mem_rayIdeal] at hc
    obtain ⟨m, hm, e⟩ := exists_min_mul (u ρ) (fun m hm => f.2 m hm ρ hρ)
      (fun m hm => g.2 m hm ρ hρ) hc.1 hc.2
    have := h m hm
    omega

omit [Module.Free ℤ M] in
/-- **The prime divisor of a ray** has a parameter: the character of an exponent with value one. -/
theorem isParameter_rayIdeal (hσ : IsCone u σ) {ρ : ι} (hρ : ρ ∈ σ) {e : dualCone u σ}
    (he : u ρ e = 1) : IsParameter (rayIdeal k u σ hρ) (chartCharacter k e) := by
  refine ⟨(chartCharacter_mem_rayIdeal hρ e).2 (by omega), fun h => ?_, fun a ha => ?_⟩
  · exact (isUnit_character (k := k) (e : M)).ne_zero (congrArg Subtype.val h)
  have hne : (a : AddMonoidAlgebra k M).coeff.support.Nonempty :=
    Finsupp.support_nonempty_iff.2 fun h => ha (Subtype.ext (AddMonoidAlgebra.ext h))
  obtain ⟨m₀, hm₀, hmin⟩ := exists_min_image _ (u ρ) hne
  obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (a.2 m₀ hm₀ ρ hρ)
  obtain ⟨w, hw, hw'⟩ := hσ.face ρ hρ
  obtain ⟨N, hN⟩ := exists_shift u (σ.erase ρ)
    (fun τ hτ => hw' τ (mem_of_mem_erase hτ) (ne_of_mem_erase hτ))
    ((a : AddMonoidAlgebra k M).coeff.support.image (· - n • (e : M)))
  have hwS : N • w ∈ dualCone u σ := by
    refine AddSubmonoid.nsmul_mem _ (mem_dualCone.2 fun τ hτ => ?_) N
    by_cases h : τ = ρ
    · rw [h, hw]
    · exact (hw' τ hτ h).le
  have hb : (a : AddMonoidAlgebra k M) * character k (-(n • (e : M)) + N • w)
      ∈ chart k (dualCone u σ) := by
    intro m hm τ hτ
    obtain ⟨m', hm', rfl⟩ := exists_of_mem_support_mul_character hm
    by_cases h : τ = ρ
    · subst h
      have := hmin m' hm'
      simp only [map_add, map_neg, map_nsmul, hw, he, smul_zero, nsmul_eq_mul]
      omega
    · have := hN _ (mem_image_of_mem _ hm') τ (mem_erase.2 ⟨h, hτ⟩)
      rwa [sub_eq_add_neg, add_assoc] at this
  refine ⟨n, chartCharacter k ⟨N • w, hwS⟩, ?_, ⟨_, hb⟩, ?_, Subtype.ext ?_⟩
  · rw [chartCharacter_mem_rayIdeal]; simp [hw]
  · rw [not_mem_rayIdeal]
    refine ⟨_, mem_support_mul_character hm₀, ?_⟩
    simp [hw, he, hn]
  · change character k (N • w) * (a : AddMonoidAlgebra k M)
      = (a : AddMonoidAlgebra k M) * character k (-(n • (e : M)) + N • w) * character k (e : M) ^ n
    rw [mul_assoc, character_pow, character_mul, mul_comm]
    congr 2; abel

theorem height_rayIdeal (hσ : IsCone u σ) {ρ : ι} (hρ : ρ ∈ σ) :
    (rayIdeal k u σ hρ).height = 1 := by
  obtain ⟨e, he, h1⟩ := hσ.exists_eq_one hρ
  exact (isParameter_rayIdeal hσ hρ (e := ⟨e, he⟩) h1).height_eq_one

omit [Module.Free ℤ M] in
theorem rayIdeal_injective (hσ : IsCone u σ) {ρ τ : ι} (hρ : ρ ∈ σ) (hτ : τ ∈ σ)
    (h : rayIdeal k u σ hρ = rayIdeal k u σ hτ) : ρ = τ := by
  by_contra hne
  obtain ⟨w, hw, hw'⟩ := hσ.face ρ hρ
  have hwS : w ∈ dualCone u σ := fun κ hκ => by
    by_cases h : κ = ρ
    · rw [h, hw]
    · exact (hw' κ hκ h).le
  have h1 := (chartCharacter_mem_rayIdeal (k := k) hτ ⟨w, hwS⟩).2 (hw' τ hτ (Ne.symm hne))
  rw [← h, chartCharacter_mem_rayIdeal] at h1
  simp only [hw] at h1
  omega

/-- **A prime divisor of the chart** is the divisor of a ray, or it contains no character. -/
theorem eq_rayIdeal_or (hσ : IsCone u σ) (P : Ideal (chart k (dualCone u σ))) [hP : P.IsPrime]
    (h1 : P.height = 1) :
    (∃ (ρ : ι) (hρ : ρ ∈ σ), P = rayIdeal k u σ hρ) ∨ ∀ m, chartCharacter k m ∉ P := by
  by_cases hc : ∀ ρ ∈ σ, ∃ m : dualCone u σ, chartCharacter k m ∉ P ∧ 0 < u ρ m
  · right
    have h' : ∀ ρ : σ, ∃ m : dualCone u σ, chartCharacter k m ∉ P ∧ 0 < u ρ m := fun ρ => hc ρ ρ.2
    choose f hf hf' using h'
    let w : dualCone u σ := ∑ ρ, f ρ
    have hmul : ∀ a b : dualCone u σ,
        chartCharacter k (a + b) = chartCharacter k a * chartCharacter k b := fun a b =>
      Subtype.ext (character_mul _ _).symm
    have hone : chartCharacter k (0 : dualCone u σ) = 1 := rfl
    have hsum : ∀ T : Finset σ, chartCharacter k (∑ ρ ∈ T, f ρ) ∉ P := by
      intro T
      induction T using Finset.induction_on with
      | empty =>
        rw [sum_empty, hone]; exact (Ideal.ne_top_iff_one P).1 hP.ne_top
      | insert a T ha ih =>
        rw [sum_insert ha, hmul]
        exact fun h => (hP.mem_or_mem h).elim (hf a) ih
    have hw : chartCharacter k w ∉ P := hsum _
    have hpos : ∀ ρ ∈ σ, 0 < u ρ w := by
      intro ρ hρ
      have h2 := single_le_sum (f := fun τ => u ρ (f τ : M)) (fun τ _ => (f τ).2 ρ hρ)
        (mem_univ ⟨ρ, hρ⟩)
      have h3 := hf' ⟨ρ, hρ⟩
      have h4 : u ρ (w : M) = ∑ τ, u ρ (f τ : M) := by simp [w]
      simp only at h2 h3
      omega
    intro m hm
    obtain ⟨N, hN⟩ := exists_shift u σ hpos {-(m : M)}
    have h2 : m + ⟨-(m : M) + N • (w : M), hN _ (mem_singleton_self _)⟩ = N • w :=
      Subtype.ext (by simp)
    have h3 : chartCharacter k (N • w) ∈ P := by
      rw [← h2, hmul]; exact P.mul_mem_right _ hm
    have h4 : chartCharacter k (N • w) = chartCharacter k w ^ N :=
      Subtype.ext (by simp [chartCharacter, character_pow])
    exact hw (hP.mem_of_pow_mem N (h4 ▸ h3))
  · left
    push_neg at hc
    obtain ⟨ρ, hρ, h⟩ := hc
    refine ⟨ρ, hρ, (eq_of_height_eq_one h1 (Q := rayIdeal k u σ hρ) ?_ ?_).symm⟩
    · obtain ⟨e, he, h1⟩ := hσ.exists_eq_one hρ
      have h2 := isParameter_rayIdeal (k := k) hσ hρ (e := ⟨e, he⟩) h1
      exact fun h => h2.ne_zero (by simpa [h] using h2.mem)
    · intro f hf
      have key : f = ∑ m ∈ (f : AddMonoidAlgebra k M).coeff.support.attach,
          algebraMap k _ ((f : AddMonoidAlgebra k M).coeff m)
            * chartCharacter k (⟨m, f.2 m m.2⟩ : dualCone u σ) := by
        apply Subtype.ext
        rw [AddSubmonoidClass.coe_finset_sum]
        refine Eq.trans ?_ (sum_attach _ fun m =>
          algebraMap k (AddMonoidAlgebra k M) ((f : AddMonoidAlgebra k M).coeff m) * character k m).symm
        conv_lhs => rw [← sum_coeff_single (f : AddMonoidAlgebra k M)]
        refine sum_congr rfl fun m _ => ?_
        change _ = (single 0 _ : AddMonoidAlgebra k M) * single m 1
        rw [single_mul_single, zero_add, mul_one]; rfl
      rw [key]
      refine P.sum_mem fun m _ => P.mul_mem_left _ ?_
      by_contra hm
      exact (h _ hm).not_gt (hf m m.2)

/-! ## Prime divisors that meet the torus -/

/-- The prime of the chart that a Laurent polynomial cuts out on the torus. -/
noncomputable def torusIdeal (S : AddSubmonoid M) (p : AddMonoidAlgebra k M) : Ideal (chart k S) :=
  (Ideal.span {p}).comap (chart k S).val

omit [IsDomain k] [Module.Free ℤ M] in
theorem mem_torusIdeal {S : AddSubmonoid M} {p : AddMonoidAlgebra k M} {a : chart k S} :
    a ∈ torusIdeal S p ↔ p ∣ (a : AddMonoidAlgebra k M) := Ideal.mem_span_singleton

omit [DecidableEq ι] [IsDomain k] [Module.Free ℤ M] in
/-- Every Laurent polynomial times a character is a function on the chart. -/
theorem exists_mul_character_mem {w : M} (hw : ∀ ρ ∈ σ, 0 < u ρ w) (f : AddMonoidAlgebra k M) :
    ∃ N : ℕ, f * character k (N • w) ∈ chart k (dualCone u σ) := by
  obtain ⟨N, hN⟩ := exists_shift u σ hw f.coeff.support
  refine ⟨N, fun m hm => ?_⟩
  obtain ⟨a, ha, rfl⟩ := exists_of_mem_support_mul_character hm
  exact hN a ha

omit [DecidableEq ι] [Module.Free ℤ M] [DecidableEq M] in
theorem nsmul_mem_dualCone {w : M} (hw : ∀ ρ ∈ σ, 0 < u ρ w) (N : ℕ) : N • w ∈ dualCone u σ :=
  AddSubmonoid.nsmul_mem _ (mem_dualCone.2 fun ρ hρ => (hw ρ hρ).le) N

omit [IsDomain k] [Module.Free ℤ M] in
theorem isPrime_torusIdeal (S : AddSubmonoid M) {p : AddMonoidAlgebra k M} (hp : Prime p) :
    (torusIdeal S p).IsPrime := by
  have := (Ideal.span_singleton_prime hp.ne_zero).2 hp
  exact Ideal.comap_isPrime _ _

omit [IsDomain k] [Module.Free ℤ M] in
theorem chartCharacter_not_mem_torusIdeal {S : AddSubmonoid M} {p : AddMonoidAlgebra k M}
    (hp : Prime p) (m : S) : chartCharacter k m ∉ torusIdeal S p := fun h =>
  hp.not_unit (isUnit_of_dvd_unit (mem_torusIdeal.1 h) (isUnit_character (m : M)))

variable [UniqueFactorizationMonoid k]

/-- **A prime divisor that meets the torus** has a parameter. -/
theorem isParameter_torusIdeal (hσ : IsCone u σ) {p : chart k (dualCone u σ)}
    (hp : Prime (p : AddMonoidAlgebra k M)) :
    IsParameter (torusIdeal (dualCone u σ) (p : AddMonoidAlgebra k M)) p := by
  have : UniqueFactorizationMonoid (AddMonoidAlgebra k M) :=
    uniqueFactorizationMonoid_addMonoidAlgebra
  obtain ⟨w, hw⟩ := hσ.exists_pos
  refine ⟨mem_torusIdeal.2 dvd_rfl, fun h => hp.ne_zero (congrArg Subtype.val h), fun a ha => ?_⟩
  have ha' : (a : AddMonoidAlgebra k M) ≠ 0 := fun h => ha (Subtype.ext h)
  obtain ⟨n, b, hb, e⟩ := WfDvdMonoid.max_power_factor ha' hp.irreducible
  obtain ⟨N, hN⟩ := exists_mul_character_mem hw b
  refine ⟨n, chartCharacter k ⟨N • w, nsmul_mem_dualCone hw N⟩,
    chartCharacter_not_mem_torusIdeal hp _, ⟨_, hN⟩, fun h => hb ?_, Subtype.ext ?_⟩
  · exact (isUnit_character _).dvd_mul_right.1 (mem_torusIdeal.1 h)
  · change character k (N • w) * (a : AddMonoidAlgebra k M)
      = b * character k (N • w) * (p : AddMonoidAlgebra k M) ^ n
    rw [e]; ring

/-- A prime divisor that contains no character is cut out by a prime Laurent polynomial. -/
theorem exists_eq_torusIdeal (hσ : IsCone u σ) (P : Ideal (chart k (dualCone u σ)))
    [hP : P.IsPrime] (h1 : P.height = 1) (hc : ∀ m, chartCharacter k m ∉ P) :
    ∃ p : chart k (dualCone u σ), Prime (p : AddMonoidAlgebra k M) ∧
      P = torusIdeal (dualCone u σ) (p : AddMonoidAlgebra k M) := by
  have : UniqueFactorizationMonoid (AddMonoidAlgebra k M) :=
    uniqueFactorizationMonoid_addMonoidAlgebra
  obtain ⟨w, hw⟩ := hσ.exists_pos
  have hP0 : P ≠ ⊥ := by
    rintro rfl
    rw [Ideal.height_bot] at h1
    exact zero_ne_one h1
  have key : ∀ x : AddMonoidAlgebra k M, x ≠ 0 →
      (∃ y ∈ P, ∃ N : ℕ, (y : AddMonoidAlgebra k M) = x * character k (N • w)) →
      ∃ q, Prime q ∧ ∃ y ∈ P, ∃ N : ℕ, (y : AddMonoidAlgebra k M) = q * character k (N • w) := by
    intro x
    induction x using UniqueFactorizationMonoid.induction_on_prime with
    | h₁ => exact fun h => absurd rfl h
    | h₂ x hx =>
      rintro - ⟨y, hy, N, e⟩
      exfalso
      obtain ⟨x', hx'⟩ := hx.exists_right_inv
      obtain ⟨N', hN'⟩ := exists_mul_character_mem hw x'
      refine hc ⟨(N + N') • w, nsmul_mem_dualCone hw _⟩ ?_
      have : chartCharacter k ⟨(N + N') • w, nsmul_mem_dualCone hw _⟩
          = (⟨_, hN'⟩ : chart k (dualCone u σ)) * y := by
        refine Subtype.ext ?_
        change character k ((N + N') • w) = x' * character k (N' • w) * (y : AddMonoidAlgebra k M)
        rw [e, add_smul, ← character_mul]
        linear_combination (-(character k (N • w) * character k (N' • w))) * hx'
      rw [this]; exact P.mul_mem_left _ hy
    | h₃ a q ha hq ih =>
      rintro - ⟨y, hy, N, e⟩
      obtain ⟨N₁, h₁⟩ := exists_mul_character_mem hw q
      obtain ⟨N₂, h₂⟩ := exists_mul_character_mem hw a
      have hz : (⟨_, h₁⟩ : chart k (dualCone u σ)) * ⟨_, h₂⟩ ∈ P := by
        have h3 : chartCharacter k ⟨N • w, nsmul_mem_dualCone hw _⟩
            * ((⟨_, h₁⟩ : chart k (dualCone u σ)) * ⟨_, h₂⟩) ∈ P := by
          have : chartCharacter k ⟨N • w, nsmul_mem_dualCone hw _⟩
              * ((⟨_, h₁⟩ : chart k (dualCone u σ)) * ⟨_, h₂⟩)
              = chartCharacter k ⟨N₁ • w, nsmul_mem_dualCone hw _⟩
                * chartCharacter k ⟨N₂ • w, nsmul_mem_dualCone hw _⟩ * y := by
            refine Subtype.ext ?_
            change character k (N • w) * (q * character k (N₁ • w) * (a * character k (N₂ • w)))
              = character k (N₁ • w) * character k (N₂ • w) * (y : AddMonoidAlgebra k M)
            rw [e]; ring
          rw [this]; exact P.mul_mem_left _ hy
        exact (hP.mem_or_mem h3).resolve_left (hc _)
      rcases hP.mem_or_mem hz with h | h
      · exact ⟨q, hq, _, h, N₁, rfl⟩
      · exact ih ha ⟨_, h, N₂, rfl⟩
  obtain ⟨a, ha, h0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hP0
  obtain ⟨q, hq, p, hp, N, e⟩ := key a (fun h => h0 (Subtype.ext h))
    ⟨a, ha, 0, by rw [zero_smul, character_zero, mul_one]⟩
  have hp' : Prime (p : AddMonoidAlgebra k M) := by
    rw [e]
    exact (associated_mul_unit_right q _ (isUnit_character _)).prime hq
  refine ⟨p, hp', (eq_of_height_eq_one h1 (hQ := isPrime_torusIdeal _ hp') ?_ ?_).symm⟩
  · exact fun h => (isParameter_torusIdeal hσ hp').ne_zero
      (by simpa [h] using (isParameter_torusIdeal hσ hp').mem)
  · intro x hx
    obtain ⟨y, hy⟩ := mem_torusIdeal.1 hx
    obtain ⟨N', hN'⟩ := exists_mul_character_mem hw y
    have h3 : chartCharacter k ⟨N' • w, nsmul_mem_dualCone hw _⟩ * x ∈ P := by
      have : chartCharacter k ⟨N' • w, nsmul_mem_dualCone hw _⟩ * x
          = (⟨_, hN'⟩ : chart k (dualCone u σ)) * p := by
        refine Subtype.ext ?_
        change character k (N' • w) * (x : AddMonoidAlgebra k M)
          = y * character k (N' • w) * (p : AddMonoidAlgebra k M)
        rw [hy]; ring
      rw [this]; exact P.mul_mem_left _ hp
    exact (hP.mem_or_mem h3).resolve_left (hc _)

/-- **Every local ring of the chart at a prime divisor is a discrete valuation ring.** -/
theorem exists_isParameter (hσ : IsCone u σ) (P : Ideal (chart k (dualCone u σ))) [P.IsPrime]
    (h1 : P.height = 1) : ∃ t, IsParameter P t := by
  rcases eq_rayIdeal_or hσ P h1 with ⟨ρ, hρ, rfl⟩ | h
  · obtain ⟨e, he, h2⟩ := hσ.exists_eq_one hρ
    exact ⟨_, isParameter_rayIdeal hσ hρ (e := ⟨e, he⟩) h2⟩
  · obtain ⟨p, hp, e⟩ := exists_eq_torusIdeal hσ P h1 h
    exact ⟨p, e ▸ isParameter_torusIdeal hσ hp⟩

end Domain

end MathlibExt.Toric
