import QOU.MathlibExt.RiemannHurwitz.QuarticSymmetricPoints

/-!
# The Weierstrass points of a quartic `𝒞_t`

Let `E = k(x, y)` be the function field of the quartic `𝒞_t` in the coordinates `x`, `y`, `1`, with
genus 3.

* `IsQuartic.perm`, `IsQuartic.sign`: the coordinates can be permuted, and their signs changed.
* `exists_aut`: two pairs of coordinates with the same `t` differ by an automorphism.
* `weierstrass_orbit`: **if `t ≠ 0` and `t ≠ 3`, then there are 24 Weierstrass points, and the
  automorphisms permute them transitively.**
* `ncard_lt`: if `t = 0` or `t = 3`, there are fewer than 24.

## Why

The 24 permutations and sign changes of the coordinates (up to a common sign) give 24 automorphisms.
A point fixed by one of them other than the identity has two coordinates with equal squares, or a
coordinate 0, or coordinates whose squares are the three cube roots of a constant. For `t ≠ 0, 3`
these points have weight 0 (`QuarticSymmetricPoints`). So the orbit of a Weierstrass point has 24
elements, and the sum of all weights is 24. For `t = 0` and for `t = 3` one of these points has
weight 2.

-- Ref: [reyes-carocca-2022] Reyes-Carocca, §4, Theorem 2.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain

namespace RiemannRoch.KleinFourQuartic

section coordinates

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E] {t : k} {x y : E}

/-- If `y` is algebraic over `k` and the equation holds, `x` is algebraic. -/
theorem isAlgebraic_of_rel
    (hrel : x ^ 4 + y ^ 4 + 1 + algebraMap k E t * (x ^ 2 * y ^ 2 + y ^ 2 + x ^ 2) = 0)
    (hx : IsAlgebraic k x) : IsAlgebraic k y := by
  set K := IntermediateField.adjoin k {x}
  haveI : Algebra.IsAlgebraic k K := by
    haveI := IntermediateField.adjoin.finiteDimensional (K := k) hx.isIntegral
    exact Algebra.IsAlgebraic.of_finite k K
  have h1 : IsIntegral K y := ⟨quarticPoly t (IntermediateField.AdjoinSimple.gen k x),
    quarticPoly_monic _ _, aeval_quarticPoly (k := k) hrel
      (IntermediateField.AdjoinSimple.algebraMap_gen k x)⟩
  exact IsAlgebraic.restrictScalars k h1.isAlgebraic

/-- Other coordinates that generate the same field and satisfy the equation. -/
theorem IsQuartic.of (h : IsQuartic k t x y) {x' y' : E}
    (hx : x ∈ IntermediateField.adjoin k {x', y'}) (hy : y ∈ IntermediateField.adjoin k {x', y'})
    (hrel : x' ^ 4 + y' ^ 4 + 1 + algebraMap k E t * (x' ^ 2 * y' ^ 2 + y' ^ 2 + x' ^ 2) = 0) :
    IsQuartic k t x' y' := by
  refine ⟨fun hal => h.trans ?_, ?_, hrel, h.ne₁, h.ne₂, h.ne₃⟩
  · have hal' := isAlgebraic_of_rel hrel hal
    haveI : Algebra.IsAlgebraic k (IntermediateField.adjoin k {x', y'}) :=
      IntermediateField.isAlgebraic_adjoin (by
        rintro z (rfl | rfl)
        · exact hal.isIntegral
        · exact hal'.isIntegral)
    exact (Algebra.IsAlgebraic.isAlgebraic
      (⟨x, hx⟩ : IntermediateField.adjoin k {x', y'})).algebraMap (A := E)
  · rw [eq_top_iff, ← h.gen, IntermediateField.adjoin_le_iff]
    rintro z (rfl | rfl) <;> assumption

theorem IsQuartic.swap (h : IsQuartic k t x y) : IsQuartic k t y x :=
  h.of (IntermediateField.subset_adjoin k _ (.inr rfl))
    (IntermediateField.subset_adjoin k _ (.inl rfl))
    (by linear_combination h.rel)

theorem IsQuartic.sign (h : IsQuartic k t x y) (e₁ e₂ : ℤˣ) :
    IsQuartic k t (((e₁ : ℤ) : E) * x) (((e₂ : ℤ) : E) * y) := by
  have hs : ∀ e : ℤˣ, ((e : ℤ) : E) * ((e : ℤ) : E) = 1 := fun e => by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
  have h1 := hs e₁
  have h2 := hs e₂
  have hm : ∀ (S : IntermediateField k E) (e : ℤˣ) (z : E), ((e : ℤ) : E) * z ∈ S → z ∈ S :=
    fun S e z hz => by
      have := mul_mem (intCast_mem S (e : ℤ)) hz
      rwa [← mul_assoc, hs, one_mul] at this
  refine h.of (hm _ e₁ x (IntermediateField.subset_adjoin k _ (.inl rfl)))
    (hm _ e₂ y (IntermediateField.subset_adjoin k _ (.inr rfl))) ?_
  have h3 : (((e₁ : ℤ) : E) * x) ^ 2 = x ^ 2 := by linear_combination x ^ 2 * h1
  have h4 : (((e₂ : ℤ) : E) * y) ^ 2 = y ^ 2 := by linear_combination y ^ 2 * h2
  rw [h3, h4, show ∀ z : E, z ^ 4 = (z ^ 2) ^ 2 from fun z => by ring, h3,
    show (((e₂ : ℤ) : E) * y) ^ 4 = ((((e₂ : ℤ) : E) * y) ^ 2) ^ 2 by ring, h4]
  linear_combination h.rel

theorem IsQuartic.x_ne_zero (h : IsQuartic k t x y) : x ≠ 0 := fun h0 =>
  h.trans (h0 ▸ isAlgebraic_zero)

theorem IsQuartic.cycle (h : IsQuartic k t x y) : IsQuartic k t (y / x) (1 / x) := by
  have hx := h.x_ne_zero
  have h1 : 1 / x ∈ IntermediateField.adjoin k {y / x, 1 / x} :=
    IntermediateField.subset_adjoin k _ (.inr rfl)
  have h2 : y / x ∈ IntermediateField.adjoin k {y / x, 1 / x} :=
    IntermediateField.subset_adjoin k _ (.inl rfl)
  refine h.of ?_ ?_ ?_
  · have := inv_mem h1
    rwa [show (1 / x)⁻¹ = x by rw [one_div, inv_inv]] at this
  · have := div_mem h2 h1
    rwa [show y / x / (1 / x) = y by rw [div_div_div_cancel_right₀ hx, div_one]] at this
  · simp only [div_eq_mul_inv, one_mul]
    linear_combination (x)⁻¹ ^ 4 * h.rel - (((x * (x)⁻¹) + 1) * ((x * (x)⁻¹) ^ 2 + 1) + algebraMap k E t * ((y) ^ 2 + (1) ^ 2) * (x)⁻¹ ^ 2 * ((x * (x)⁻¹) + 1)) * mul_inv_cancel₀ hx

/-- The coordinates can be permuted. -/
theorem IsQuartic.perm (h : IsQuartic k t x y) {i j l : Fin 3} (hij : i ≠ j) (hjl : j ≠ l)
    (hil : i ≠ l) : IsQuartic k t ((![x, y, 1] : Fin 3 → E) i / (![x, y, 1] : Fin 3 → E) l)
      ((![x, y, 1] : Fin 3 → E) j / (![x, y, 1] : Fin 3 → E) l) := by
  have e : ∀ z : E, z / 1 = z := div_one
  fin_cases i <;> fin_cases j <;> fin_cases l <;>
    first
    | exact absurd rfl hij
    | exact absurd rfl hjl
    | exact absurd rfl hil
    | skip
  · change IsQuartic k t (x / 1) (y / 1); rw [e, e]; exact h
  · exact h.swap.cycle
  · change IsQuartic k t (y / 1) (x / 1); rw [e, e]; exact h.swap
  · exact h.cycle
  · exact h.swap.cycle.swap
  · exact h.cycle.swap

end coordinates

section points

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E]
  [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E]
  [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E] {t : k} {x y : E}

/-- A generator gives a power basis. -/
theorem exists_powerBasis {K L : Type*} [Field K] [Field L] [Algebra K L] {z : L}
    (hz : IsIntegral K z) (h : IntermediateField.adjoin K {z} = ⊤) :
    ∃ pb : PowerBasis K L, pb.gen = z := by
  refine ⟨(IntermediateField.adjoin.powerBasis hz).map
    ((IntermediateField.equivOfEq h).trans IntermediateField.topEquiv), ?_⟩
  rw [PowerBasis.map_gen, IntermediateField.adjoin.powerBasis_gen]
  rfl

theorem isSeparable_rebase (x : E) [Fact (Transcendental k x)]
    [FiniteDimensional (RatFunc k) (Rebase k E x)] :
    Algebra.IsSeparable (RatFunc k) (Rebase k E x) := by
  haveI : CharZero (RatFunc k) := charZero_of_injective_algebraMap (algebraMap k _).injective
  infer_instance

theorem isQuartic_rebase (h : IsQuartic k t x y) [Fact (Transcendental k x)] :
    IsQuartic k t (algebraMap k[X] (Rebase k E x) X) (y : Rebase k E x) := by
  rw [Rebase.algebraMap_poly, aeval_X]; exact h

/-- **Two pairs of coordinates of `𝒞_t` differ by an automorphism.** -/
theorem exists_aut (hg : genus k E = 3) (h : IsQuartic k t x y) {x' y' : E}
    (h' : IsQuartic k t x' y') : ∃ σ : E ≃ₐ[k] E, σ x = x' ∧ σ y = y' := by
  have key : ∀ {x y : E} (h : IsQuartic k t x y) [Fact (Transcendental k x)],
      ∃ pb : PowerBasis (RatFunc k) (Rebase k E x), pb.gen = y ∧
        minpoly (RatFunc k) (pb.gen) = quarticPoly t RatFunc.X := by
    intro x y h _
    haveI := finiteDimensional_rebase (k := k) x
    haveI := isSeparable_rebase (k := k) x
    have hg' : genus k (Rebase k E x) = 3 := (genus_congr (Rebase.equiv (k := k) x)).symm.trans hg
    have hX : algebraMap (RatFunc k) (Rebase k E x) RatFunc.X = x := by
      rw [Rebase.algebraMap_ratFunc, Rebase.lift_X]
    have hq : aeval (R := RatFunc k) (A := Rebase k E x) y (quarticPoly t RatFunc.X) = 0 :=
      aeval_quarticPoly (k := k) (K := RatFunc k) (E := Rebase k E x) (x := x) (y := y) h.rel hX
    have hint : IsIntegral (R := RatFunc k) (A := Rebase k E x) y := ⟨_, quarticPoly_monic _ _, hq⟩
    have htop : IntermediateField.adjoin (F := RatFunc k) (E := Rebase k E x) {y} = ⊤ :=
      adjoin_y_eq_top (k := k) (K := RatFunc k) (E := Rebase k E x) (x := x) (y := y)
      h.gen hX
    obtain ⟨pb, hpb⟩ := exists_powerBasis (K := RatFunc k) (L := Rebase k E x) (z := y) hint htop
    refine ⟨pb, hpb, ?_⟩
    rw [hpb]
    obtain ⟨-, -, -, -, -, h4⟩ := canonical hg' (isQuartic_rebase h)
    refine (eq_of_monic_of_dvd_of_natDegree_le (minpoly.monic hint) (quarticPoly_monic _ _)
      (minpoly.dvd _ _ hq) ?_).symm
    rw [quarticPoly_natDegree, ← h4]
    exact (((congrArg (fun S : IntermediateField (RatFunc k) (Rebase k E x) =>
      Module.finrank (RatFunc k) S) htop).trans IntermediateField.finrank_top').symm.trans
        (IntermediateField.adjoin.finrank hint)).le
  haveI : Fact (Transcendental k x) := ⟨h.trans⟩
  haveI : Fact (Transcendental k x') := ⟨h'.trans⟩
  obtain ⟨pb, hpb, hm⟩ := key h
  obtain ⟨pb', hpb', hm'⟩ := key h'
  let ψ : Rebase k E x ≃ₐ[RatFunc k] Rebase k E x' := pb.equivOfMinpoly pb' (hm.trans hm'.symm)
  let σ : E ≃ₐ[k] E := ψ.restrictScalars k
  refine ⟨σ, ?_, ?_⟩
  · have h1 : (x : Rebase k E x) = algebraMap (RatFunc k) (Rebase k E x) RatFunc.X := by
      rw [Rebase.algebraMap_ratFunc, Rebase.lift_X]
    have h2 : algebraMap (RatFunc k) (Rebase k E x') RatFunc.X = x' := by
      rw [Rebase.algebraMap_ratFunc, Rebase.lift_X]
    exact ((congrArg ψ h1).trans (ψ.commutes _)).trans h2
  · change ψ y = y'
    exact ((congrArg ψ hpb.symm).trans (pb.equivOfMinpoly_gen _ _)).trans hpb'

/-- The weight at a point, for any coordinates. -/
theorem exists_place (hg : genus k E = 3) (x : E) [Fact (Transcendental k x)]
    [FiniteDimensional (RatFunc k) (Rebase k E x)] [Algebra.IsSeparable (RatFunc k) (Rebase k E x)]
    {ν : E → ℤ} (hν : ν ∈ curvePoints k E) :
    genus k (Rebase k E x) = 3 ∧
    ∃ p : Place (chart₁ k (Rebase k E x)) (chart₂ k (Rebase k E x)), pord p = ν ∧
      (weierstrassWeight k (Rebase k E x) p = 0 → ν ∉ weierstrassSet k E 3) ∧
      (weierstrassWeight k (Rebase k E x) p = 2 → (weierstrassSet k E 3).ncard < 24) := by
  have hg' : genus k (Rebase k E x) = 3 := (genus_congr (Rebase.equiv (k := k) x)).symm.trans hg
  obtain ⟨p, hp⟩ := (mem_curvePoints_iff (k := k) (F := Rebase k E x)).1 hν
  refine ⟨hg', p, hp.symm, fun h0 hW => ?_, fun h2 => ?_⟩
  · refine (isWeierstrass_iff_weight hg' p).1 ((isWeierstrass_iff_mem p).2 ?_) h0
    rw [hg']
    change (pord p : Rebase k E x → ℤ) ∈ _
    rw [← hp]; exact hW
  · have := (ncard_le hg').2.2 p (by omega)
    rw [hg'] at this
    exact this

variable (hg : genus k E = 3) (h : IsQuartic k t x y) {ν : E → ℤ} (hν : ν ∈ curvePoints k E)
include hg h hν

theorem point_zero {a : k} (hx : Near ν 1 (x - algebraMap k E a)) (hy : Near ν 1 y) :
    (t ≠ 0 → ν ∉ weierstrassSet k E 3) ∧ (t = 0 → (weierstrassSet k E 3).ncard < 24) := by
  haveI : Fact (Transcendental k x) := ⟨h.trans⟩
  haveI := finiteDimensional_rebase (k := k) x
  haveI := isSeparable_rebase (k := k) x
  obtain ⟨hg', p, rfl, h1, h2⟩ := exists_place hg x hν
  have h3 := weight_zero hg' (isQuartic_rebase h) p (a := a)
    (by rw [Rebase.algebraMap_poly, aeval_X]; exact hx) hy
  exact ⟨fun ht => h1 (h3.1 ht), fun ht => h2 (h3.2 ht)⟩

theorem point_diag {a : k} (hx : Near ν 1 (x - algebraMap k E a))
    (hy : Near ν 1 (y - algebraMap k E a)) :
    (t ≠ 3 → ν ∉ weierstrassSet k E 3) ∧
      (t = 3 → a ^ 2 = -1 → (weierstrassSet k E 3).ncard < 24) := by
  haveI : Fact (Transcendental k x) := ⟨h.trans⟩
  haveI := finiteDimensional_rebase (k := k) x
  haveI := isSeparable_rebase (k := k) x
  obtain ⟨hg', p, rfl, h1, h2⟩ := exists_place hg x hν
  have h3 := weight_diag hg' (isQuartic_rebase h) p (a := a)
    (by rw [Rebase.algebraMap_poly, aeval_X]; exact hx) hy
  exact ⟨fun ht => h1 (h3.1 ht), fun ht ha => h2 (h3.2 ht ha)⟩

theorem point_cube {ζ : k} (hζ : ζ ^ 2 + ζ + 1 = 0) (hx : Near ν 1 (x - algebraMap k E ζ))
    (hy : Near ν 1 (y - algebraMap k E (ζ ^ 2))) : ν ∉ weierstrassSet k E 3 := by
  haveI : Fact (Transcendental k x) := ⟨h.trans⟩
  haveI := finiteDimensional_rebase (k := k) x
  haveI := isSeparable_rebase (k := k) x
  obtain ⟨hg', p, rfl, h1, h2⟩ := exists_place hg x hν
  exact h1 (weight_cube hg' (isQuartic_rebase h) p hζ
    (by rw [Rebase.algebraMap_poly, aeval_X]; exact hx) hy)

omit hg in
/-- Where `y` vanishes, `x` has a value. -/
theorem exists_value_of_zero (hy : Near ν 1 y) : ∃ a : k, Near ν 1 (x - algebraMap k E a) := by
  refine exists_value_of_nonneg (k := k) ⟨ν, hν⟩ x (.inr ?_)
  change 0 ≤ ν x
  by_contra hlt
  push_neg at hlt
  have h1 := pole_le hν.1 hν.2.2 h.y_ne_zero h.x_ne_zero h.swap.rel hlt
  have h2 := hy.resolve_left h.y_ne_zero
  omega

theorem not_near_zero (ht : t ≠ 0) (hW : ν ∈ weierstrassSet k E 3) : ¬ Near ν 1 y := fun hy => by
  obtain ⟨a, ha⟩ := exists_value_of_zero h hν hy
  exact (point_zero hg h hν ha hy).1 ht hW

/-- At a Weierstrass point the coordinates have values different from 0. -/
theorem exists_values (ht : t ≠ 0) (hW : ν ∈ weierstrassSet k E 3) :
    ∃ a b : k, a ≠ 0 ∧ b ≠ 0 ∧ Near ν 1 (x - algebraMap k E a) ∧
      Near ν 1 (y - algebraMap k E b) := by
  have aux : ∀ {x y : E}, IsQuartic k t x y →
      ∃ a : k, a ≠ 0 ∧ Near ν 1 (x - algebraMap k E a) := by
    intro x y h
    have hx : Near ν 0 x := .inr (by
      by_contra hlt
      push_neg at hlt
      refine not_near_zero hg h.cycle hν ht hW (.inr ?_)
      rw [one_div, hν.1.inv h.x_ne_zero]; omega)
    obtain ⟨a, ha⟩ := exists_value_of_nonneg (k := k) ⟨ν, hν⟩ x hx
    refine ⟨a, fun h0 => not_near_zero hg h.swap hν ht hW ?_, ha⟩
    rwa [h0, map_zero, sub_zero] at ha
  obtain ⟨a, ha0, ha⟩ := aux h
  obtain ⟨b, hb0, hb⟩ := aux h.swap
  exact ⟨a, b, ha0, hb0, ha, hb⟩

omit hg h in
theorem value_div {f g : E} {a b : k} (hb : b ≠ 0) (hf : Near ν 1 (f - algebraMap k E a))
    (hg : Near ν 1 (g - algebraMap k E b)) : Near ν 1 (f / g - algebraMap k E (a / b)) := by
  obtain ⟨hg0, hg1⟩ := Near.ord_eq_zero hν.1 hν.2.2 hb hg
  have hb' : algebraMap k E b ≠ 0 := (_root_.map_ne_zero _).2 hb
  refine Near.of_mul hν.1 (mul_ne_zero hg0 hb') (by
    rw [hν.1.mul _ _ hg0 hb', hg1, hν.2.2 b hb, add_zero]) ?_
  have h1 := Near.sub hν.1 (Near.mul_left hν.1 (Near.const hν.1 hν.2.2 b) hf)
    (Near.mul_left hν.1 (Near.const hν.1 hν.2.2 a) hg)
  rwa [show g * algebraMap k E b * (f / g - algebraMap k E (a / b)) =
    algebraMap k E b * (f - algebraMap k E a) - algebraMap k E a * (g - algebraMap k E b) by
      rw [map_div₀]; simp only [div_eq_mul_inv]
      linear_combination (algebraMap k E b * f) * mul_inv_cancel₀ hg0
        - (g * algebraMap k E a) * mul_inv_cancel₀ hb']

omit hg h in
theorem value_sign {f : E} {a : k} (e : ℤˣ) (hf : Near ν 1 (f - algebraMap k E a)) :
    Near ν 1 (((e : ℤ) : E) * f - algebraMap k E (((e : ℤ) : k) * a)) := by
  have := value_mul hν.1 hν.2.2 (value_const hν.1 hν.2.2 ((e : ℤ) : k)) hf
  rwa [map_intCast] at this

omit hg h hν in
/-- Equal squares differ by a sign. -/
theorem exists_sign {a b : k} (hab : a ^ 2 = b ^ 2) : ∃ e : ℤˣ, ((e : ℤ) : k) * a = b := by
  rcases sq_eq_sq_iff_eq_or_eq_neg.1 hab with h | h
  · exact ⟨1, by simp [h]⟩
  · exact ⟨-1, by simp [h]⟩

/-- Two coordinates with equal squares do not occur at a Weierstrass point. -/
theorem sq_ne (ht : t ≠ 3) (hW : ν ∈ weierstrassSet k E 3) {a b : k}
    (hx : Near ν 1 (x - algebraMap k E a)) (hy : Near ν 1 (y - algebraMap k E b)) :
    a ^ 2 ≠ b ^ 2 := fun hab => by
  obtain ⟨e, he⟩ := exists_sign hab
  have h1 := value_sign hν e hx
  rw [he] at h1
  have h2 := h.sign e 1
  simp only [Units.val_one, Int.cast_one, one_mul] at h2
  exact (point_diag hg h2 hν h1 hy).1 ht hW

/-- **The coordinates of a Weierstrass point.** Their squares are different and not 0, and they are
not the three cube roots of a constant. -/
theorem weierstrass_values (ht0 : t ≠ 0) (ht3 : t ≠ 3) (hW : ν ∈ weierstrassSet k E 3) :
    ∃ a b : k, Near ν 1 (x - algebraMap k E a) ∧ Near ν 1 (y - algebraMap k E b) ∧
      a ≠ 0 ∧ b ≠ 0 ∧ a ^ 2 ≠ b ^ 2 ∧ a ^ 2 ≠ 1 ∧ b ^ 2 ≠ 1 ∧
      ¬ (a ^ 2 + b ^ 2 + 1 = 0 ∧ a ^ 2 * b ^ 2 + a ^ 2 + b ^ 2 = 0) := by
  obtain ⟨a, b, ha0, hb0, ha, hb⟩ := exists_values hg h hν ht0 hW
  have h1 : Near ν 1 ((1 : E) - algebraMap k E 1) := by rw [map_one, sub_self]; exact .inl rfl
  refine ⟨a, b, ha, hb, ha0, hb0, sq_ne hg h hν ht3 hW ha hb, fun e => ?_, fun e => ?_,
    fun ⟨e1, e2⟩ => ?_⟩
  · refine sq_ne hg h.swap.cycle hν ht3 hW (value_div hν hb0 ha hb) (value_div hν hb0 h1 hb) ?_
    rw [div_pow, div_pow, e, one_pow]
  · refine sq_ne hg h.cycle hν ht3 hW (value_div hν ha0 hb ha) (value_div hν ha0 h1 ha) ?_
    rw [div_pow, div_pow, e, one_pow]
  · have e3 : a ^ 4 + a ^ 2 + 1 = 0 := by linear_combination (a ^ 2 + 1) * e1 - e2
    have e4 : b ^ 2 = a ^ 4 := by linear_combination e1 - e3
    obtain ⟨s, hs⟩ := exists_sign (a := a) (b := a ^ 4) (by
      linear_combination (-(a ^ 2) * (a ^ 2 - 1)) * e3)
    obtain ⟨s', hs'⟩ := exists_sign (a := b) (b := (a ^ 4) ^ 2) (by
      linear_combination e4 - a ^ 4 * (a ^ 2 - 1) * (a ^ 6 + 1) * e3)
    have h2 := value_sign hν s ha
    have h3 := value_sign hν s' hb
    rw [hs] at h2
    rw [hs'] at h3
    exact point_cube hg (h.sign s s') hν (by linear_combination (a ^ 4 - a ^ 2 + 1) * e3) h2 h3 hW

omit hg h hν in
/-- Three different numbers that are not the cube roots of a constant are not proportional to a
permutation of themselves. -/
theorem perm_eq_one {c : Fin 3 → k} (hinj : Function.Injective c) (h0 : ∀ i, c i ≠ 0)
    (hc : ¬ (c 0 + c 1 + c 2 = 0 ∧ c 0 * c 1 + c 1 * c 2 + c 0 * c 2 = 0)) (q : Equiv.Perm (Fin 3))
    (e₀ : c 0 * c (q 2) = c (q 0) * c 2) (e₁ : c 1 * c (q 2) = c (q 1) * c 2) : q = 1 := by
  have h01 : c 0 ≠ c 1 := hinj.ne (by decide)
  have h12 : c 1 ≠ c 2 := hinj.ne (by decide)
  have h02 : c 0 ≠ c 2 := hinj.ne (by decide)
  have hq := (by decide : ∀ q : Equiv.Perm (Fin 3),
      (q 0 = 0 ∧ q 1 = 1 ∧ q 2 = 2) ∨ (q 0 = 1 ∧ q 1 = 0 ∧ q 2 = 2) ∨
      (q 0 = 0 ∧ q 1 = 2 ∧ q 2 = 1) ∨ (q 0 = 2 ∧ q 1 = 1 ∧ q 2 = 0) ∨
      (q 0 = 1 ∧ q 1 = 2 ∧ q 2 = 0) ∨ (q 0 = 2 ∧ q 1 = 0 ∧ q 2 = 1)) q
  rcases hq with ⟨a, b, c'⟩ | ⟨a, b, c'⟩ | ⟨a, b, c'⟩ | ⟨a, b, c'⟩ | ⟨a, b, c'⟩ | ⟨a, b, c'⟩
  · ext i; fin_cases i <;> simp [a, b, c']
  all_goals rw [a, c'] at e₀; rw [b, c'] at e₁; exfalso
  · exact h01 (mul_right_cancel₀ (h0 2) e₀)
  · exact h12 (mul_left_cancel₀ (h0 0) e₀)
  · exact h02 (mul_left_cancel₀ (h0 1) (by linear_combination e₁))
  · have h3 : c 0 + c 1 + c 2 = 0 :=
      (mul_eq_zero.1 (show (c 0 - c 2) * (c 0 + c 1 + c 2) = 0 by
        linear_combination e₀ + e₁)).resolve_left (sub_ne_zero.2 h02)
    exact hc ⟨h3, by linear_combination c 2 * h3 + e₁⟩
  · have h3 : c 0 + c 1 + c 2 = 0 :=
      (mul_eq_zero.1 (show (c 1 - c 2) * (c 0 + c 1 + c 2) = 0 by
        linear_combination e₀ + e₁)).resolve_left (sub_ne_zero.2 h12)
    exact hc ⟨h3, by linear_combination c 2 * h3 + e₀⟩

end points

section orbit

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E]
  [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E]
  [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E] {t : k} {x y : E}

/-- **For `t ≠ 0, 3` a quartic `𝒞_t` has 24 Weierstrass points, and its automorphisms permute them
transitively.** -/
theorem weierstrass_orbit (hg : genus k E = 3) (h : IsQuartic k t x y) (ht0 : t ≠ 0)
    (ht3 : t ≠ 3) : (weierstrassSet k E 3).ncard = 24 ∧
      ∀ ν ∈ weierstrassSet k E 3, ∀ ν' ∈ weierstrassSet k E 3,
        ∃ σ : E ≃ₐ[k] E, ν' = fun f => ν (σ f) := by
  have hN := ncard_le (k := k) (E := E) hg
  rw [hg] at hN
  have hfin : (weierstrassSet k E 3).Finite := Set.finite_of_ncard_pos hN.1
  have key : ∀ ν ∈ weierstrassSet k E 3, (weierstrassSet k E 3).ncard = 24 ∧
      ∀ ν' ∈ weierstrassSet k E 3, ∃ σ : E ≃ₐ[k] E, ν' = fun f => ν (σ f) := by
    intro ν hW
    have hν : ν ∈ curvePoints k E := hW.1
    obtain ⟨a, b, ha, hb, ha0, hb0, hab, ha1, hb1, hcube⟩ :=
      weierstrass_values hg h hν ht0 ht3 hW
    set z : Fin 3 → E := ![x, y, 1] with hz
    set P : Fin 3 → k := ![a, b, 1] with hP
    have hzP : ∀ i, Near ν 1 (z i - algebraMap k E (P i)) := fun i => by
      fin_cases i
      · exact ha
      · exact hb
      · change Near ν 1 ((1 : E) - algebraMap k E 1); rw [map_one, sub_self]; exact .inl rfl
    have hP0 : ∀ i, P i ≠ 0 := fun i => by
      fin_cases i
      · exact ha0
      · exact hb0
      · exact one_ne_zero
    have hsq : Function.Injective fun i => P i ^ 2 := by
      have e2 : (1 : k) ^ 2 = 1 := one_pow 2
      intro i j hij
      fin_cases i <;> fin_cases j <;>
        first
        | rfl
        | exact absurd hij hab
        | exact absurd hij.symm hab
        | exact absurd (hij.trans e2) ha1
        | exact absurd (hij.symm.trans e2) ha1
        | exact absurd (hij.trans e2) hb1
        | exact absurd (hij.symm.trans e2) hb1
    -- the automorphisms
    have hσ : ∀ j : Equiv.Perm (Fin 3) × ℤˣ × ℤˣ, ∃ σ : E ≃ₐ[k] E,
        σ x = ((j.2.1 : ℤ) : E) * (z (j.1 0) / z (j.1 2)) ∧
        σ y = ((j.2.2 : ℤ) : E) * (z (j.1 1) / z (j.1 2)) := fun j =>
      exists_aut hg h ((h.perm (j.1.injective.ne (by decide)) (j.1.injective.ne (by decide))
        (j.1.injective.ne (by decide))).sign j.2.1 j.2.2)
    choose σ hσx hσy using hσ
    let Φ : Equiv.Perm (Fin 3) × ℤˣ × ℤˣ → E → ℤ := fun j f => ν (σ j f)
    have hΦW : ∀ j, Φ j ∈ weierstrassSet k E 3 := fun j => comp_mem_weierstrassSet hW (σ j)
    have hvx : ∀ j, Near (Φ j) 1 (x - algebraMap k E (((j.2.1 : ℤ) : k) *
        (P (j.1 0) / P (j.1 2)))) := fun j => by
      have h1 := value_sign hν j.2.1 (value_div hν (hP0 (j.1 2)) (hzP (j.1 0)) (hzP (j.1 2)))
      rw [← hσx, ← (σ j).commutes, ← map_sub] at h1
      exact h1.imp (fun e => (map_eq_zero (σ j)).1 e) id
    have hvy : ∀ j, Near (Φ j) 1 (y - algebraMap k E (((j.2.2 : ℤ) : k) *
        (P (j.1 1) / P (j.1 2)))) := fun j => by
      have h1 := value_sign hν j.2.2 (value_div hν (hP0 (j.1 2)) (hzP (j.1 1)) (hzP (j.1 2)))
      rw [← hσy, ← (σ j).commutes, ← map_sub] at h1
      exact h1.imp (fun e => (map_eq_zero (σ j)).1 e) id
    have hs : ∀ e : ℤˣ, ((e : ℤ) : k) ^ 2 = 1 := fun e => by
      rw [pow_two, ← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
    have hsinj : ∀ (e e' : ℤˣ) (c : k), c ≠ 0 → ((e : ℤ) : k) * c = ((e' : ℤ) : k) * c → e = e' :=
      fun e e' c hc he => by
        have := mul_right_cancel₀ hc he
        exact Units.ext (Int.cast_injective this)
    have hinj : Function.Injective Φ := by
      intro j j' hj
      have hj0 : Φ j ∈ curvePoints k E := (hΦW j).1
      have e₀ := Near.value_unique hj0.1 hj0.2.2 (hvx j) (hj ▸ hvx j')
      have e₁ := Near.value_unique hj0.1 hj0.2.2 (hvy j) (hj ▸ hvy j')
      obtain ⟨p, s₁, s₂⟩ := j
      obtain ⟨p', s₁', s₂'⟩ := j'
      simp only at e₀ e₁
      have hp : p⁻¹ * p' = 1 := by
        refine perm_eq_one (c := fun i => P (p i) ^ 2) (hsq.comp p.injective)
          (fun i => pow_ne_zero 2 (hP0 _)) ?_ _ ?_ ?_
        · rintro ⟨c1, c2⟩
          have t1 : ∑ i, P (p i) ^ 2 = ∑ i, P i ^ 2 := Equiv.sum_comp p fun i => P i ^ 2
          have t2 : ∑ i, (P (p i) ^ 2) ^ 2 = ∑ i, (P i ^ 2) ^ 2 :=
            Equiv.sum_comp p fun i => (P i ^ 2) ^ 2
          rw [Fin.sum_univ_three, Fin.sum_univ_three] at t1 t2
          rw [c1] at t1
          change (0 : k) = a ^ 2 + b ^ 2 + 1 ^ 2 at t1
          change _ = (a ^ 2) ^ 2 + (b ^ 2) ^ 2 + (1 ^ 2) ^ 2 at t2
          have t3 : a ^ 2 + b ^ 2 + 1 = 0 := by linear_combination -t1
          refine hcube ⟨t3, ?_⟩
          have t4 : 2 * (a ^ 2 * b ^ 2 + a ^ 2 + b ^ 2) = 0 := by
            linear_combination (a ^ 2 + b ^ 2 + 1) * t3 + t2 -
              (P (p 0) ^ 2 + P (p 1) ^ 2 + P (p 2) ^ 2) * c1 + 2 * c2
          exact (mul_eq_zero.1 t4).resolve_left two_ne_zero
        · simp only [Equiv.Perm.mul_apply, Equiv.Perm.inv_def, Equiv.apply_symm_apply]
          have := congrArg (· ^ 2) e₀
          simp only [mul_pow, div_pow, hs, one_mul] at this
          rwa [div_eq_div_iff (pow_ne_zero 2 (hP0 _)) (pow_ne_zero 2 (hP0 _))] at this
        · simp only [Equiv.Perm.mul_apply, Equiv.Perm.inv_def, Equiv.apply_symm_apply]
          have := congrArg (· ^ 2) e₁
          simp only [mul_pow, div_pow, hs, one_mul] at this
          rwa [div_eq_div_iff (pow_ne_zero 2 (hP0 _)) (pow_ne_zero 2 (hP0 _))] at this
      have hp' : p' = p := by rw [← mul_one p, ← hp, mul_inv_cancel_left]
      subst hp'
      rw [hsinj _ _ _ (div_ne_zero (hP0 _) (hP0 _)) e₀,
        hsinj _ _ _ (div_ne_zero (hP0 _) (hP0 _)) e₁]
    have hrange : (Set.range Φ).ncard = 24 := by
      rw [← Set.image_univ, Set.ncard_image_of_injective _ hinj, Set.ncard_univ,
        Nat.card_eq_fintype_card]
      decide
    have hsub : Set.range Φ ⊆ weierstrassSet k E 3 := by rintro _ ⟨j, rfl⟩; exact hΦW j
    have heq : Set.range Φ = weierstrassSet k E 3 :=
      Set.eq_of_subset_of_ncard_le hsub (by rw [hrange]; exact hN.2.1) hfin
    refine ⟨by rw [← heq, hrange], fun ν' hν' => ?_⟩
    rw [← heq] at hν'
    obtain ⟨j, rfl⟩ := hν'
    exact ⟨σ j, rfl⟩
  obtain ⟨ν, hν⟩ := (Set.ncard_pos hfin).1 hN.1
  exact ⟨(key ν hν).1, fun ν hν => (key ν hν).2⟩

/-- **For `t = 0` and for `t = 3` a quartic `𝒞_t` has fewer than 24 Weierstrass points.** -/
theorem ncard_lt (hg : genus k E = 3) (h : IsQuartic k t x y) (ht : t = 0 ∨ t = 3) :
    (weierstrassSet k E 3).ncard < 24 := by
  rcases ht with ht | ht
  · obtain ⟨ν, hν⟩ := exists_point_value (k := k) h.swap.trans 0
    rw [map_zero, sub_zero] at hν
    obtain ⟨a, ha⟩ := exists_value_of_zero h ν.2 hν
    exact (point_zero hg h ν.2 ha hν).2 ht
  · obtain ⟨i, hi⟩ := IsAlgClosed.exists_pow_nat_eq (-1 : k) (n := 2) (by norm_num)
    obtain ⟨ν, hx⟩ := exists_point_value (k := k) h.trans i
    have hν := ν.2
    have hi0 : i ≠ 0 := by rintro rfl; norm_num at hi
    have hx0 := (Near.ord_eq_zero hν.1 hν.2.2 hi0 hx).2
    obtain ⟨b, hy⟩ := exists_value_of_nonneg (k := k) ν y (.inr (by
      by_contra hlt
      push_neg at hlt
      have := pole_le hν.1 hν.2.2 h.x_ne_zero h.y_ne_zero h.rel hlt
      omega))
    have hb := value_rel hν.1 hν.2.2 h.rel hx hy
    rw [ht] at hb
    have hb4 : (b ^ 2 - i ^ 2) * (b ^ 2 - 1) = 0 := by
      linear_combination hb - (4 * b ^ 2 + i ^ 2 + 1) * hi
    rcases mul_eq_zero.1 hb4 with h1 | h1
    · obtain ⟨e, he⟩ := exists_sign (sub_eq_zero.1 h1)
      have h2 := value_sign hν e hy
      rw [he] at h2
      have h3 := h.sign 1 e
      simp only [Units.val_one, Int.cast_one, one_mul] at h3
      exact (point_diag hg h3 hν hx h2).2 ht hi
    · have h4 : Near ν.1 1 ((1 : E) - algebraMap k E 1) := by
        rw [map_one, sub_self]; exact .inl rfl
      obtain ⟨e, he⟩ := exists_sign (a := b / i) (b := 1 / i) (by
        rw [div_pow, div_pow, sub_eq_zero.1 h1, one_pow])
      have h2 := value_sign hν e (value_div hν hi0 hy hx)
      rw [he] at h2
      have h3 := h.cycle.sign e 1
      simp only [Units.val_one, Int.cast_one, one_mul] at h3
      exact (point_diag hg h3 hν h2 (value_div hν hi0 h4 hx)).2 ht (by
        rw [div_pow, hi]; norm_num)


end orbit

end RiemannRoch.KleinFourQuartic
