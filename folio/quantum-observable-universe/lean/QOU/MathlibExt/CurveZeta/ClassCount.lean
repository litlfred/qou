import QOU.MathlibExt.CurveZeta.EffectiveClass
import QOU.MathlibExt.CurveZeta.RationalityArith
import Mathlib.Data.ZMod.QuotientGroup
import Mathlib.GroupTheory.Archimedean

/-!
# Counting effective divisors by classes

Over a finite field with `q` elements, `Z4`'s hypotheses hold for the two-chart function field:
the classes of a given degree are finite in number, and Riemann–Roch gives the duality.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain nonZeroDivisors Finset

namespace RiemannRoch

variable (k : Type*) [Field k]
variable (F : Type*) [Field F] [Algebra k F]
variable (R₁ : Type*) [CommRing R₁] [IsDedekindDomain R₁] [Algebra R₁ F] [IsFractionRing R₁ F]
  [Algebra k R₁] [IsScalarTower k R₁ F]
variable (R₂ : Type*) [CommRing R₂] [IsDedekindDomain R₂] [Algebra R₂ F] [IsFractionRing R₂ F]
  [Algebra k R₂] [IsScalarTower k R₂ F]
variable [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
  [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)]

/-- The degree homomorphism `Div → ℤ`. -/
noncomputable def degHom : Divisor R₁ R₂ →+ ℤ := AddMonoidHom.mk' (deg k) deg_add

/-- The least positive degree of a divisor: the index of `deg Div` in `ℤ`. By F. K. Schmidt it
is the degree of the constant field, for a function field over a finite field. -/
noncomputable def period : ℕ := (degHom k R₁ R₂).range.index

variable {R₁ R₂}

theorem period_dvd_iff (n : ℤ) : (period k R₁ R₂ : ℤ) ∣ n ↔ ∃ D : Divisor R₁ R₂, deg k D = n := by
  obtain ⟨a, ha⟩ : ∃ a : ℤ, (degHom k R₁ R₂).range = AddSubgroup.zmultiples a := by
    obtain ⟨g, hg⟩ := (Int.subgroup_cyclic (degHom k R₁ R₂).range).exists_generator
    refine ⟨g, le_antisymm (fun x hx => ?_) (AddSubgroup.zmultiples_le_of_mem g.2)⟩
    obtain ⟨n, hn⟩ := hg ⟨x, hx⟩
    exact ⟨n, by simpa using congrArg Subtype.val hn⟩
  have h1 : n ∈ (degHom k R₁ R₂).range ↔ ∃ D : Divisor R₁ R₂, deg k D = n := Iff.rfl
  rw [← h1, period, ha, Int.index_zmultiples, Int.mem_zmultiples_iff, Int.natAbs_dvd]

theorem period_pos (P : HeightOneSpectrum R₁) : 0 < period k R₁ R₂ := by
  refine Nat.pos_of_ne_zero fun h => ?_
  have h1 := (period_dvd_iff k (R₁ := R₁) (R₂ := R₂) (primeDeg k P)).2 ⟨_, deg_single₁ P⟩
  rw [h, Nat.cast_zero, zero_dvd_iff] at h1
  have := one_le_primeDeg k P
  omega

variable {k} {F}
variable (hdeg : ∀ x : F, x ≠ 0 → deg k (pdiv R₁ R₂ x) = 0)

include hdeg in
theorem deg_eq_of_cl_eq {D E : Divisor R₁ R₂} (h : cl F E = cl F D) : deg k E = deg k D := by
  obtain ⟨x, hx, rfl⟩ := cl_eq_iff.1 h
  rw [deg_add, hdeg x hx, add_zero]

theorem finrank_eq_of_cl_eq {D E : Divisor R₁ R₂} (h : cl F E = cl F D) :
    Module.finrank k (L k F E) = Module.finrank k (L k F D) := by
  obtain ⟨x, hx, rfl⟩ := cl_eq_iff.1 h
  rw [finrank_L_pdiv _ hx]

variable (k) in
/-- The degree of a class. -/
noncomputable def degCl (c : Cl F R₁ R₂) : ℤ := deg k (Quotient.out c)

variable (k) in
/-- `l(c)` for a class `c`. -/
noncomputable def ellCl (c : Cl F R₁ R₂) : ℕ := Module.finrank k (L k F (Quotient.out c))

theorem cl_out (c : Cl F R₁ R₂) : cl F (Quotient.out c) = c := Quotient.out_eq' c

include hdeg in
theorem degCl_cl (D : Divisor R₁ R₂) : degCl k (cl F D) = deg k D :=
  deg_eq_of_cl_eq hdeg (cl_out _)

theorem ellCl_cl (D : Divisor R₁ R₂) : ellCl k (cl F D) = Module.finrank k (L k F D) :=
  finrank_eq_of_cl_eq (cl_out _)

variable (k F R₁ R₂) in
/-- The classes of degree `n`. -/
abbrev ClDeg (n : ℤ) : Type _ := {c : Cl F R₁ R₂ // degCl k c = n}

variable (k F R₁ R₂) in
/-- The class number: the number of classes of degree `0`. -/
noncomputable def classNumber : ℕ := Nat.card (ClDeg k F R₁ R₂ 0)

variable (k F R₁ R₂) in
/-- `∑ q ^ l(c)` over the classes of degree `n`. -/
noncomputable def classSum (n : ℤ) : ℕ := ∑ᶠ c : ClDeg k F R₁ R₂ n, Nat.card k ^ ellCl k c.1

include hdeg in
theorem degCl_add_cl (c : Cl F R₁ R₂) (D : Divisor R₁ R₂) :
    degCl k (c + cl F D) = degCl k c + deg k D := by
  conv_lhs => rw [← cl_out c]
  change degCl k (cl F (Quotient.out c + D)) = _
  rw [degCl_cl hdeg, deg_add]; rfl

/-- Translation by a divisor of degree `m`. -/
noncomputable def clDegShift (D : Divisor R₁ R₂) {n m : ℤ} (h : n + deg k D = m) :
    ClDeg k F R₁ R₂ n ≃ ClDeg k F R₁ R₂ m :=
  (Equiv.addRight (cl F D)).subtypeEquiv fun c => by
    rw [Equiv.coe_addRight, degCl_add_cl hdeg]; omega

include hdeg in
theorem card_clDeg (n : ℤ) : Nat.card (ClDeg k F R₁ R₂ n) =
    if (period k R₁ R₂ : ℤ) ∣ n then classNumber k F R₁ R₂ else 0 := by
  split_ifs with h
  · obtain ⟨D, hD⟩ := (period_dvd_iff k n).1 h
    exact Nat.card_congr (clDegShift hdeg D (by omega)).symm
  · haveI : IsEmpty (ClDeg k F R₁ R₂ n) := ⟨fun c => h ((period_dvd_iff k n).2 ⟨_, c.2⟩)⟩
    exact Nat.card_of_isEmpty

/-- Reflection `c ↦ W - c`. -/
noncomputable def clDegDual (W : Divisor R₁ R₂) {n m : ℤ} (h : deg k W - n = m) :
    ClDeg k F R₁ R₂ n ≃ ClDeg k F R₁ R₂ m :=
  (Equiv.subLeft (cl F W)).subtypeEquiv fun c => by
    have : degCl k (cl F W - c) = deg k W - degCl k c := by
      conv_lhs => rw [← cl_out c]
      change degCl k (cl F (W - Quotient.out c)) = _
      have := deg_add (k := k) (W - Quotient.out c) (Quotient.out c)
      rw [sub_add_cancel] at this
      rw [degCl_cl hdeg, this]; simp [degCl]
    rw [Equiv.subLeft_apply, this]; omega

variable (hfin : ∀ n, {p | placeDeg k R₁ R₂ p = n}.Finite)

include hfin in
theorem finite_eff_div (n : ℕ) : Finite {D : Divisor R₁ R₂ // 0 ≤ D ∧ deg k D = n} :=
  haveI := finite_eff (placeDeg_pos k) hfin n
  Finite.of_equiv _ (effDegEquiv k n)

section euler

variable (c : ℤ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F c D) (P : HeightOneSpectrum R₁)

include hfin hχ P in
/-- **Finitely many classes of each degree.** -/
theorem finite_clDeg (n : ℤ) : Finite (ClDeg k F R₁ R₂ n) := by
  have hdeg : ∀ x : F, x ≠ 0 → deg k (pdiv R₁ R₂ x) = 0 := fun x hx => deg_pdiv' c hχ hx
  -- translate to a large degree, where every class has an effective divisor
  set m : ℕ := (1 - c - n).toNat + n.natAbs with hm
  set B : Divisor R₁ R₂ := (Finsupp.single P (m : ℤ), 0) with hB
  have hdB : deg k B = (m : ℤ) * primeDeg k P := deg_single₁' P m
  have hP := one_le_primeDeg k P
  have hmB : (m : ℤ) ≤ deg k B := by rw [hdB]; nlinarith
  obtain ⟨N, hN⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ n + deg k B by omega)
  haveI := finite_eff_div hfin N
  have hsurj : Function.Surjective fun E : {D : Divisor R₁ R₂ // 0 ≤ D ∧ deg k D = N} =>
      (⟨cl F E.1, by rw [degCl_cl hdeg, E.2.2]⟩ : ClDeg k F R₁ R₂ N) := by
    rintro ⟨a, ha⟩
    obtain ⟨_, _, e⟩ := hχ (Quotient.out a)
    have ha' : deg k (Quotient.out a) = N := ha
    have hpos : 0 < Module.finrank k (L k F (Quotient.out a)) := by omega
    obtain ⟨x, hx, hx0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot
      (Submodule.one_le_finrank_iff.1 hpos)
    refine ⟨⟨Quotient.out a - pdiv R₁ R₂ x, nonneg_sub_iff.2 ((mem_L_iff hx0).1 hx), ?_⟩,
      Subtype.ext ?_⟩
    · have := deg_add (k := k) (Quotient.out a - pdiv R₁ R₂ x) (pdiv R₁ R₂ x)
      rw [sub_add_cancel, hdeg x hx0] at this; omega
    · refine Eq.trans ?_ (cl_out a)
      exact cl_eq_iff.2 ⟨x, hx0, sub_add_cancel _ _⟩
  haveI := Finite.of_surjective _ hsurj
  exact Finite.of_equiv _ (clDegShift hdeg B hN).symm

theorem classNumber_pos [Finite (ClDeg k F R₁ R₂ 0)] (hdeg : ∀ x : F, x ≠ 0 → deg k (pdiv R₁ R₂ x) = 0) :
    0 < classNumber k F R₁ R₂ := by
  haveI : Nonempty (ClDeg k F R₁ R₂ 0) := ⟨⟨cl F 0, by rw [degCl_cl hdeg]; simp [deg]⟩⟩
  exact Nat.card_pos

include hdeg in
/-- The effective divisors of degree `n`, sorted by class. -/
theorem effCard_eq_sum (n : ℕ) [Fintype (ClDeg k F R₁ R₂ n)] (hfin : ∀ n, {p | placeDeg k R₁ R₂ p = n}.Finite) :
    effCard (placeDeg k R₁ R₂) n = ∑ a : ClDeg k F R₁ R₂ n, effInClass F a.1 := by
  haveI := finite_eff_div hfin n
  have hE : ∀ (a : ClDeg k F R₁ R₂ n) (E : Divisor R₁ R₂), cl F E = a.1 → deg k E = n :=
    fun a E h => by rw [← degCl_cl hdeg, h, a.2]
  haveI : ∀ a : ClDeg k F R₁ R₂ n, Finite {E : Divisor R₁ R₂ // 0 ≤ E ∧ cl F E = a.1} := fun a =>
    Finite.of_injective (β := {D : Divisor R₁ R₂ // 0 ≤ D ∧ deg k D = n})
      (fun E => ⟨E.1, E.2.1, hE a E.1 E.2.2⟩) fun E E' h => Subtype.ext (congrArg (·.1) h)
  simp only [effInClass]
  rw [← Nat.card_sigma, effCard, Nat.card_congr (effDegEquiv k n)]
  exact Nat.card_congr
    { toFun := fun E => ⟨⟨cl F E.1, by rw [degCl_cl hdeg, E.2.2]⟩, ⟨E.1, E.2.1, rfl⟩⟩
      invFun := fun p => ⟨p.2.1, p.2.2.1, hE p.1 _ p.2.2.2⟩
      left_inv := fun _ => rfl
      right_inv := by rintro ⟨⟨a, ha⟩, ⟨E, h0, h1⟩⟩; obtain rfl : cl F E = a := h1; rfl }

include hχ P in
/-- **The input to `Z4`** for a function field over a finite field, from Riemann–Roch. -/
theorem zetaData [Finite k] (hfin : ∀ n, {p | placeDeg k R₁ R₂ p = n}.Finite) :
    ZetaData (Nat.card k) (period k R₁ R₂)
      (Module.finrank k (L k F (0 : Divisor R₁ R₂))) c (classNumber k F R₁ R₂)
      (classSum k F R₁ R₂) (effCard (placeDeg k R₁ R₂)) := by
  have hdeg : ∀ x : F, x ≠ 0 → deg k (pdiv R₁ R₂ x) = 0 := fun x hx => deg_pdiv' c hχ hx
  haveI hF := finite_clDeg hfin c hχ P
  letI : ∀ n, Fintype (ClDeg k F R₁ R₂ n) := fun n => Fintype.ofFinite _
  have hS : ∀ n, classSum k F R₁ R₂ n = ∑ a : ClDeg k F R₁ R₂ n, Nat.card k ^ ellCl k a.1 :=
    fun n => finsum_eq_sum_of_fintype _
  have hq : 1 < Nat.card k := Finite.one_lt_card
  have hq0 : (Nat.card k : ℚ) ≠ 0 := by positivity
  obtain ⟨hf0, _, _⟩ := hχ (0 : Divisor R₁ R₂)
  obtain ⟨W, hW⟩ := riemannRoch_of' c hχ P
  have hdegW : deg k W = -2 * c := by
    have h1 := hW 0
    have h2 := hW W
    rw [sub_zero, show deg k (0 : Divisor R₁ R₂) = 0 by simp [deg]] at h1
    rw [sub_self] at h2
    omega
  have hneg : ∀ (n : ℤ) (a : ClDeg k F R₁ R₂ n), n < 0 → ellCl k a.1 = 0 := fun n a hn => by
    rw [ellCl, L_eq_bot_of_deg_neg c hχ (by have := a.2; rw [degCl] at this; omega), finrank_bot]
  refine ⟨hq, period_pos k P, ?_, fun n hn => ?_, fun n hn hd => ?_, fun n => ?_, fun n => ?_,
    effCard_zero (placeDeg_pos k)⟩
  · haveI : Nontrivial (L k F (0 : Divisor R₁ R₂)) :=
      ⟨⟨⟨1, one_mem_L_zero'⟩, 0, fun h => one_ne_zero (congrArg Subtype.val h)⟩⟩
    exact Module.finrank_pos
  · haveI : IsEmpty (ClDeg k F R₁ R₂ n) := ⟨fun a => hn ((period_dvd_iff k n).2 ⟨_, a.2⟩)⟩
    rw [hS, Fintype.sum_empty]
  · rw [hS, sum_congr rfl fun a _ => by rw [hneg n a hn, pow_zero], sum_const, card_univ,
      ← Nat.card_eq_fintype_card, card_clDeg hdeg, if_pos hd, smul_eq_mul, mul_one]
  · rw [hS, hS, ← Equiv.sum_comp (clDegDual hdeg W (n := n) (m := -2 * c - n) (by omega))]
    push_cast
    rw [mul_sum]
    refine sum_congr rfl fun a _ => ?_
    have h1 := hW (Quotient.out a.1)
    have h2 : ellCl k ((clDegDual hdeg W (n := n) (m := -2 * c - n) (by omega)) a).1 =
        Module.finrank k (L k F (W - Quotient.out a.1)) := by
      rw [← ellCl_cl]
      congr 1
      change cl F W - a.1 = cl F W - cl F (Quotient.out a.1)
      rw [cl_out]
    have h3 : deg k (Quotient.out a.1) = n := a.2
    rw [h2, ← zpow_natCast, ← zpow_natCast, ← zpow_add₀ hq0]
    congr 1
    rw [ellCl]; omega
  · have key : ∀ a : ClDeg k F R₁ R₂ n, ((Nat.card k : ℚ) ^
        Module.finrank k (L k F (0 : Divisor R₁ R₂)) - 1) * effInClass F a.1 =
          (Nat.card k : ℚ) ^ ellCl k a.1 - 1 := fun a => by
      obtain ⟨_, _, _⟩ := hχ (Quotient.out a.1)
      have := effInClass_mul hdeg (Quotient.out a.1)
      rw [cl_out] at this
      have h4 := congrArg (Nat.cast (R := ℚ)) this
      rw [Nat.cast_mul, Nat.cast_sub (Nat.one_le_pow _ _ (by omega)),
        Nat.cast_sub (Nat.one_le_pow _ _ (by omega))] at h4
      push_cast at h4
      rw [mul_comm]; exact h4
    rw [effCard_eq_sum hdeg n hfin, hS]
    push_cast
    rw [mul_sum, sum_congr rfl fun a _ => key a, sum_sub_distrib, sum_const, card_univ,
      ← Nat.card_eq_fintype_card, card_clDeg hdeg]
    simp only [Int.natCast_dvd_natCast, nsmul_eq_mul, mul_one]
    split_ifs <;> simp

end euler

end RiemannRoch
