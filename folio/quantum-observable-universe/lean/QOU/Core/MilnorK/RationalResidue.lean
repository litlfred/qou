import QOU.Core.MilnorK.Basic
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.Multiplicity
import Mathlib.Algebra.Polynomial.Div

/-!
# RationalResidue

Rational functions over a field: nonzero polynomials as units of `K(t)`, and the residue (tame symbol) maps at a monic irreducible polynomial and at infinity.
-/

set_option autoImplicit false
open Polynomial nonZeroDivisors
namespace QOU.Core.MilnorK
variable {K : Type*} [Field K] {E : Type*} [Field E] [Algebra K[X] E] [IsFractionRing K[X] E]

/-- a nonzero polynomial as a unit of the field of rational functions -/
noncomputable def pu (p : K[X]⁰) : Eˣ := Units.mk0 (algebraMap K[X] E p) (IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors p.2)

theorem pu_mul (p q : K[X]⁰) : (pu (p * q) : Eˣ) = pu p * pu q := Units.ext (map_mul _ _ _)
theorem pu_one : (pu (1 : K[X]⁰) : Eˣ) = 1 := Units.ext (map_one _)

theorem exists_frac (e : Eˣ) : ∃ x s : K[X]⁰, e = pu x * (pu s)⁻¹ := by
  obtain ⟨⟨x, s⟩, h⟩ := IsLocalization.surj K[X]⁰ (e : E)
  have hs : algebraMap K[X] E s ≠ 0 := IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors s.2
  have hx : x ≠ 0 := by
    rintro rfl
    rw [map_zero] at h
    exact mul_ne_zero e.ne_zero hs h
  exact ⟨⟨x, mem_nonZeroDivisors_of_ne_zero hx⟩, s, eq_mul_inv_iff_mul_eq.2 (Units.ext h)⟩

theorem pu_injective : Function.Injective (pu : K[X]⁰ → Eˣ) := fun _ _ h =>
  Subtype.ext (IsFractionRing.injective K[X] E (congrArg Units.val h))

section Extend
variable {G : Type*} [CommGroup G] (φ : K[X]⁰ →* G)

theorem frac_unique {x s x' s' : K[X]⁰} (h : (pu x * (pu s)⁻¹ : Eˣ) = pu x' * (pu s')⁻¹) : φ x * (φ s)⁻¹ = φ x' * (φ s')⁻¹ := by
  rw [mul_inv_eq_iff_eq_mul, mul_right_comm, eq_mul_inv_iff_mul_eq, ← pu_mul, ← pu_mul] at h
  rw [mul_inv_eq_iff_eq_mul, mul_right_comm, eq_mul_inv_iff_mul_eq, ← map_mul, ← map_mul, pu_injective h]

/-- the extension of a homomorphism from nonzero polynomials to nonzero rational functions -/
noncomputable def extendFrac : Eˣ →* G := MonoidHom.mk' (fun e =>
    φ (⟨(IsLocalization.sec K[X]⁰ (e : E)).1, by
      obtain ⟨x, s, h⟩ := exists_frac (K := K) e
      refine mem_nonZeroDivisors_of_ne_zero fun h0 => ?_
      have := IsLocalization.sec_spec K[X]⁰ (e : E)
      rw [h0, map_zero] at this
      exact mul_ne_zero e.ne_zero (IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors (IsLocalization.sec K[X]⁰ (e : E)).2.2) this⟩) *
      (φ (IsLocalization.sec K[X]⁰ (e : E)).2)⁻¹) fun e f => by
  have key : ∀ (e : Eˣ) (h), e = pu (⟨(IsLocalization.sec K[X]⁰ (e : E)).1, h⟩ : K[X]⁰) * (pu (IsLocalization.sec K[X]⁰ (e : E)).2)⁻¹ :=
    fun e h => eq_mul_inv_iff_mul_eq.2 (Units.ext (IsLocalization.sec_spec K[X]⁰ (e : E)))
  beta_reduce
  rw [mul_mul_mul_comm, ← mul_inv, ← map_mul, ← map_mul]
  refine frac_unique φ (E := E) ?_
  rw [← key, pu_mul, pu_mul, mul_inv, mul_mul_mul_comm, ← key, ← key]

theorem extendFrac_pu (x : K[X]⁰) : extendFrac φ (pu x : Eˣ) = φ x := by
  have h := frac_unique φ (E := E) (x := ⟨(IsLocalization.sec K[X]⁰ ((pu x : Eˣ) : E)).1, by
      refine mem_nonZeroDivisors_of_ne_zero fun h0 => ?_
      have := IsLocalization.sec_spec K[X]⁰ ((pu x : Eˣ) : E)
      rw [h0, map_zero] at this
      exact mul_ne_zero (pu x : Eˣ).ne_zero (IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors (IsLocalization.sec K[X]⁰ ((pu x : Eˣ) : E)).2.2) this⟩)
    (s := (IsLocalization.sec K[X]⁰ ((pu x : Eˣ) : E)).2) (x' := x) (s' := 1) (by
      rw [pu_one, inv_one, mul_one, mul_inv_eq_iff_eq_mul]; exact Units.ext (IsLocalization.sec_spec K[X]⁰ _).symm)
  rw [map_one, inv_one, mul_one] at h
  exact h
end Extend

/-- two units with sum `1` have a common denominator -/
theorem exists_common {a b : Eˣ} (h : (a : E) + b = 1) :
    ∃ x y z : K[X]⁰, (x : K[X]) + y = z ∧ a = pu x * (pu z)⁻¹ ∧ b = pu y * (pu z)⁻¹ := by
  obtain ⟨x, s, rfl⟩ := exists_frac (K := K) a
  obtain ⟨y, t, rfl⟩ := exists_frac (K := K) b
  refine ⟨x * t, y * s, s * t, ?_, ?_, ?_⟩
  · refine IsFractionRing.injective K[X] E ?_
    have hs : ((pu s : Eˣ) : E) ≠ 0 := (pu s : Eˣ).ne_zero
    have ht : ((pu t : Eˣ) : E) ≠ 0 := (pu t : Eˣ).ne_zero
    simp only [Units.val_mul, Units.val_inv_eq_inv_val] at h
    simp only [Submonoid.coe_mul, map_add, map_mul]
    change ((pu x : Eˣ) : E) * (pu t : Eˣ) + (pu y : Eˣ) * (pu s : Eˣ) = (pu s : Eˣ) * (pu t : Eˣ)
    linear_combination (((pu s : Eˣ) : E) * (pu t : Eˣ)) * h
      - (((pu x : Eˣ) : E) * (pu t : Eˣ)) * mul_inv_cancel₀ hs
      - (((pu y : Eˣ) : E) * (pu s : Eˣ)) * mul_inv_cancel₀ ht
  · rw [pu_mul, pu_mul, mul_inv, mul_mul_mul_comm, mul_inv_cancel, mul_one]
  · rw [pu_mul, pu_mul, mul_inv, mul_comm (pu s)⁻¹, mul_mul_mul_comm, mul_inv_cancel, mul_one]

section AtPrime
variable (π : K[X]) [hπ : Fact (Irreducible π)]

theorem decomp (p : K[X]⁰) : ∃ q, (p : K[X]) = π ^ multiplicity π p * q ∧ ¬ π ∣ q :=
  (FiniteMultiplicity.of_not_isUnit hπ.out.not_isUnit (nonZeroDivisors.ne_zero p.2)).exists_eq_pow_mul_and_not_dvd

theorem mult_unique {p : K[X]⁰} {n : ℕ} {q : K[X]} (h : (p : K[X]) = π ^ n * q) (hq : ¬ π ∣ q) : multiplicity π (p : K[X]) = n :=
  multiplicity_eq_of_dvd_of_not_dvd ⟨q, h⟩ fun ⟨r, hr⟩ => hq ⟨r, by
    rw [h, pow_succ, mul_assoc] at hr; exact mul_left_cancel₀ (pow_ne_zero _ hπ.out.ne_zero) hr⟩

omit hπ in
theorem mk_ne_zero' {q : K[X]} (hq : ¬ π ∣ q) : AdjoinRoot.mk π q ≠ 0 := fun h => hq (AdjoinRoot.mk_eq_zero.1 h)

/-- the unit part of a polynomial at `π`, reduced mod `π` -/
noncomputable def unitPart (p : K[X]⁰) : (AdjoinRoot π)ˣ := Units.mk0 (AdjoinRoot.mk π ((p : K[X]) / π ^ multiplicity π (p : K[X]))) (by
  obtain ⟨q, h, hq⟩ := decomp π p
  have h1 : (p : K[X]) / π ^ multiplicity π (p : K[X]) = q := by
    nth_rewrite 1 [h]; exact mul_div_cancel_left₀ _ (pow_ne_zero _ hπ.out.ne_zero)
  rw [h1]; exact mk_ne_zero' π hq)

theorem unitPart_eq {p : K[X]⁰} {n : ℕ} {q : K[X]} (h : (p : K[X]) = π ^ n * q) (hq : ¬ π ∣ q) :
    (unitPart π p : AdjoinRoot π) = AdjoinRoot.mk π q := by
  change AdjoinRoot.mk π _ = _
  rw [mult_unique π h hq]; nth_rewrite 1 [h]; rw [mul_div_cancel_left₀ _ (pow_ne_zero _ hπ.out.ne_zero)]

/-- the valuation of polynomials at `π` -/
noncomputable def valPoly : K[X]⁰ →* Multiplicative ℤ where
  toFun p := Multiplicative.ofAdd (multiplicity π (p : K[X]) : ℤ)
  map_one' := by rw [mult_unique π (p := 1) (n := 0) (q := 1) (by simp) hπ.out.not_dvd_one]; rfl
  map_mul' p p' := by
    obtain ⟨q, h, hq⟩ := decomp π p
    obtain ⟨q', h', hq'⟩ := decomp π p'
    rw [mult_unique π (p := p * p') (n := multiplicity π (p : K[X]) + multiplicity π (p' : K[X])) (q := q * q')
      (by rw [Submonoid.coe_mul]; nth_rewrite 1 [h, h']; ring) fun hd => (hπ.out.prime.dvd_or_dvd hd).elim hq hq']
    push_cast; rfl

/-- the unit part as a homomorphism -/
noncomputable def unitPoly : K[X]⁰ →* (AdjoinRoot π)ˣ where
  toFun := unitPart π
  map_one' := Units.ext (by rw [unitPart_eq π (p := 1) (n := 0) (q := 1) (by simp) hπ.out.not_dvd_one, map_one]; rfl)
  map_mul' p p' := by
    obtain ⟨q, h, hq⟩ := decomp π p
    obtain ⟨q', h', hq'⟩ := decomp π p'
    refine Units.ext ?_
    rw [unitPart_eq π (p := p * p') (n := multiplicity π (p : K[X]) + multiplicity π (p' : K[X])) (q := q * q')
      (by rw [Submonoid.coe_mul]; nth_rewrite 1 [h, h']; ring) fun hd => (hπ.out.prime.dvd_or_dvd hd).elim hq hq', map_mul, Units.val_mul,
      unitPart_eq π h hq, unitPart_eq π h' hq']

/-- the residue of `K(t)` at an irreducible polynomial -/
noncomputable def resAt : Residue E (AdjoinRoot π) where
  v := extendFrac (valPoly π)
  u := extendFrac (unitPoly π)
  cases a b h := by
    obtain ⟨x, y, z, hs, rfl, rfl⟩ := exists_common (K := K) h
    obtain ⟨x', hx, dx⟩ := decomp π x
    obtain ⟨y', hy, dy⟩ := decomp π y
    obtain ⟨z', hz, dz⟩ := decomp π z
    simp only [map_mul, map_inv, extendFrac_pu]
    have ux := unitPart_eq π hx dx; have uy := unitPart_eq π hy dy; have uz := unitPart_eq π hz dz
    change (valPoly π y * _ = 1 ∧ unitPart π y * (unitPart π z)⁻¹ = 1) ∨ (valPoly π x * _ = 1 ∧ unitPart π x * (unitPart π z)⁻¹ = 1) ∨
      (valPoly π x * _ = 1 ∧ valPoly π y * _ = 1 ∧ ((unitPart π x * (unitPart π z)⁻¹ : (AdjoinRoot π)ˣ) : AdjoinRoot π) +
        (unitPart π y * (unitPart π z)⁻¹ : (AdjoinRoot π)ˣ) = 1) ∨ (valPoly π x * _ = valPoly π y * _ ∧
        unitPart π y * (unitPart π z)⁻¹ = -(unitPart π x * (unitPart π z)⁻¹))
    have vv : ∀ p q : K[X]⁰, multiplicity π (p : K[X]) = multiplicity π (q : K[X]) → valPoly π p = valPoly π q := fun p q h => by
      change Multiplicative.ofAdd _ = Multiplicative.ofAdd _; rw [h]
    have hπ0 : AdjoinRoot.mk π π = 0 := AdjoinRoot.mk_self
    rcases lt_trichotomy (multiplicity π (x : K[X])) (multiplicity π (y : K[X])) with h1 | h1 | h1
    · -- `x` has the smaller valuation
      obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_lt h1
      have e : (z : K[X]) = π ^ multiplicity π (x : K[X]) * (x' + π * (π ^ d * y')) := by
        rw [← hs]; nth_rewrite 1 [hx]; nth_rewrite 1 [hy]; rw [hd]; ring
      have nd : ¬ π ∣ x' + π * (π ^ d * y') := fun hh => dx ((dvd_add_left (dvd_mul_right _ _)).1 hh)
      refine Or.inr (Or.inl ⟨by rw [vv x z (mult_unique π e nd).symm, mul_inv_cancel], ?_⟩)
      rw [mul_inv_eq_one]; refine Units.ext ?_
      rw [ux, unitPart_eq π e nd, map_add, map_mul, hπ0, zero_mul, add_zero]
    · by_cases h2 : π ∣ x' + y'
      · refine Or.inr (Or.inr (Or.inr ⟨by rw [vv x y h1], ?_⟩))
        rw [← neg_mul]; congr 1; refine Units.ext ?_
        rw [Units.val_neg, ux, uy, eq_neg_iff_add_eq_zero, ← map_add, add_comm]; exact AdjoinRoot.mk_eq_zero.2 h2
      · have e : (z : K[X]) = π ^ multiplicity π (x : K[X]) * (x' + y') := by
          rw [← hs]; nth_rewrite 1 [hx]; nth_rewrite 1 [hy]; rw [h1]; ring
        have m := mult_unique π e h2
        refine Or.inr (Or.inr (Or.inl ⟨by rw [vv x z m.symm, mul_inv_cancel], by rw [vv y z (m.trans h1).symm, mul_inv_cancel], ?_⟩))
        rw [Units.val_mul, Units.val_mul, ← add_mul, ux, uy, ← map_add, ← unitPart_eq π e h2, Units.mul_inv]
    · obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_lt h1
      have e : (z : K[X]) = π ^ multiplicity π (y : K[X]) * (y' + π * (π ^ d * x')) := by
        rw [← hs]; nth_rewrite 1 [hx]; nth_rewrite 1 [hy]; rw [hd]; ring
      have nd : ¬ π ∣ y' + π * (π ^ d * x') := fun hh => dy ((dvd_add_left (dvd_mul_right _ _)).1 hh)
      refine Or.inl ⟨by rw [vv y z (mult_unique π e nd).symm, mul_inv_cancel], ?_⟩
      rw [mul_inv_eq_one]; refine Units.ext ?_
      rw [uy, unitPart_eq π e nd, map_add, map_mul, hπ0, zero_mul, add_zero]
end AtPrime

/-- minus the degree -/
noncomputable def degPoly : K[X]⁰ →* Multiplicative ℤ where
  toFun p := Multiplicative.ofAdd (-((p : K[X]).natDegree : ℤ))
  map_one' := by simp
  map_mul' p q := by
    rw [Submonoid.coe_mul, natDegree_mul (nonZeroDivisors.ne_zero p.2) (nonZeroDivisors.ne_zero q.2), ← ofAdd_add]; push_cast; rw [neg_add]

/-- the leading coefficient -/
noncomputable def leadPoly : K[X]⁰ →* Kˣ where
  toFun p := Units.mk0 _ (leadingCoeff_ne_zero.2 (nonZeroDivisors.ne_zero p.2))
  map_one' := Units.ext (by simp)
  map_mul' p q := Units.ext (by simp)

/-- the residue of `K(t)` at infinity -/
noncomputable def resInfty : Residue E K where
  v := extendFrac degPoly
  u := extendFrac leadPoly
  cases a b h := by
    obtain ⟨x, y, z, hs, rfl, rfl⟩ := exists_common (K := K) h
    have L : ∀ p : K[X]⁰, extendFrac leadPoly (pu p : Eˣ) = leadPoly p := fun p => extendFrac_pu (K := K) (E := E) (leadPoly (K := K)) p
    simp only [map_mul, map_inv, L]
    have vv : ∀ p q : K[X]⁰, (p : K[X]).natDegree = (q : K[X]).natDegree →
        extendFrac degPoly (pu p : Eˣ) = extendFrac degPoly (pu q : Eˣ) := fun p q h => by
      rw [extendFrac_pu degPoly p, extendFrac_pu degPoly q]; change Multiplicative.ofAdd _ = Multiplicative.ofAdd _; rw [h]
    have hx := nonZeroDivisors.ne_zero x.2; have hy := nonZeroDivisors.ne_zero y.2
    rcases lt_trichotomy (x : K[X]).natDegree (y : K[X]).natDegree with h1 | h1 | h1
    · refine Or.inl ⟨by rw [vv y z (by rw [← hs, natDegree_add_eq_right_of_natDegree_lt h1]), mul_inv_cancel], ?_⟩
      rw [mul_inv_eq_one]; refine Units.ext ?_
      change (y : K[X]).leadingCoeff = (z : K[X]).leadingCoeff
      rw [← hs, leadingCoeff_add_of_degree_lt (degree_lt_degree h1)]
    · by_cases h2 : (x : K[X]).leadingCoeff + (y : K[X]).leadingCoeff = 0
      · refine Or.inr (Or.inr (Or.inr ⟨by rw [vv x y h1], ?_⟩))
        rw [← neg_mul]; congr 1; refine Units.ext ?_
        exact eq_neg_of_add_eq_zero_right h2
      · have hd : (x : K[X]).degree = (y : K[X]).degree := by rw [degree_eq_natDegree hx, degree_eq_natDegree hy, h1]
        have e := leadingCoeff_add_of_degree_eq hd h2
        have m : (z : K[X]).natDegree = (x : K[X]).natDegree := by
          rw [← hs]; exact natDegree_eq_of_degree_eq (degree_add_eq_of_leadingCoeff_add_ne_zero h2 |>.trans (by rw [hd, max_self]))
        refine Or.inr (Or.inr (Or.inl ⟨by rw [vv x z m.symm, mul_inv_cancel], by rw [vv y z (m.trans h1).symm, mul_inv_cancel], ?_⟩))
        rw [Units.val_mul, Units.val_mul, ← add_mul]
        have : ((leadPoly x : Kˣ) : K) + leadPoly y = leadPoly z := by
          change (x : K[X]).leadingCoeff + (y : K[X]).leadingCoeff = (z : K[X]).leadingCoeff
          rw [← hs, e]
        rw [this, Units.mul_inv]
    · refine Or.inr (Or.inl ⟨by rw [vv x z (by rw [← hs, natDegree_add_eq_left_of_natDegree_lt h1]), mul_inv_cancel], ?_⟩)
      rw [mul_inv_eq_one]; refine Units.ext ?_
      change (x : K[X]).leadingCoeff = (z : K[X]).leadingCoeff
      rw [← hs, leadingCoeff_add_of_degree_lt' (degree_lt_degree h1)]
end QOU.Core.MilnorK
