import QOU.MathlibExt.CurveZeta.Places

/-!
# The effective divisors in a divisor class over a finite field

`x ↦ D + (x)` maps `L(D) ∖ {0}` onto the effective divisors linearly equivalent to `D`, and its
fibres are torsors under `L(0) ∖ {0}`. Over a field with `q` elements this gives
`#{E ≥ 0, E ~ D} * (q ^ l(0) - 1) = q ^ l(D) - 1`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

variable {k : Type*} [Field k]
variable {F : Type*} [Field F] [Algebra k F]
variable {R₁ : Type*} [CommRing R₁] [IsDedekindDomain R₁] [Algebra R₁ F] [IsFractionRing R₁ F]
  [Algebra k R₁] [IsScalarTower k R₁ F]
variable {R₂ : Type*} [CommRing R₂] [IsDedekindDomain R₂] [Algebra R₂ F] [IsFractionRing R₂ F]
  [Algebra k R₂] [IsScalarTower k R₂ F]

theorem divOf_mul {R K : Type*} [CommRing R] [IsDedekindDomain R] [Field K] [Algebra R K]
    [IsFractionRing R K] {x y : K} (hx : x ≠ 0) (hy : y ≠ 0) :
    divOf (FractionalIdeal.spanSingleton R⁰ (x * y)) =
      divOf (FractionalIdeal.spanSingleton R⁰ x) + divOf (FractionalIdeal.spanSingleton R⁰ y) := by
  have h : ∀ {z : K}, z ≠ 0 → FractionalIdeal.spanSingleton R⁰ z ≠ 0 := fun hz => by
    simpa [FractionalIdeal.spanSingleton_eq_zero_iff] using hz
  rw [← divOf_chartIdeal (K := K) (_ + _), chartIdeal_add, chartIdeal_divOf (h hx),
    chartIdeal_divOf (h hy), FractionalIdeal.spanSingleton_mul_spanSingleton]

theorem pdiv_mul {x y : F} (hx : x ≠ 0) (hy : y ≠ 0) :
    pdiv R₁ R₂ (x * y) = pdiv R₁ R₂ x + pdiv R₁ R₂ y :=
  Prod.ext (divOf_mul hx hy) (divOf_mul hx hy)

variable (F R₁ R₂) in
/-- `x ↦ -(x)` as a homomorphism `Fˣ → Div`. -/
noncomputable def pdivHom : Additive Fˣ →+ Divisor R₁ R₂ :=
  AddMonoidHom.mk' (fun x => pdiv R₁ R₂ ((Additive.toMul x : Fˣ) : F)) fun x y => by
    simpa using pdiv_mul (Additive.toMul x).ne_zero (Additive.toMul y).ne_zero

variable (F R₁ R₂) in
/-- The divisor class group. -/
abbrev Cl : Type _ := Divisor R₁ R₂ ⧸ (pdivHom F R₁ R₂).range

variable (F) in
/-- The class of a divisor. -/
noncomputable abbrev cl (D : Divisor R₁ R₂) : Cl F R₁ R₂ := QuotientAddGroup.mk D

theorem cl_eq_iff {D E : Divisor R₁ R₂} :
    cl F E = cl F D ↔ ∃ x : F, x ≠ 0 ∧ E + pdiv R₁ R₂ x = D := by
  rw [QuotientAddGroup.eq, AddMonoidHom.mem_range]
  constructor
  · rintro ⟨x, hx⟩
    exact ⟨_, (Additive.toMul x).ne_zero, by
      change E + pdivHom F R₁ R₂ x = D; rw [hx, add_neg_cancel_left]⟩
  · rintro ⟨x, hx, rfl⟩
    exact ⟨Additive.ofMul (Units.mk0 x hx), by rw [neg_add_cancel_left]; rfl⟩

variable (F) in
/-- The number of effective divisors in a class. -/
noncomputable def effInClass (c : Cl F R₁ R₂) : ℕ :=
  Nat.card {E : Divisor R₁ R₂ // 0 ≤ E ∧ cl F E = c}

theorem nonneg_sub_iff {D A : Divisor R₁ R₂} : 0 ≤ D - A ↔ A ≤ D :=
  ⟨fun h => ⟨fun v => sub_nonneg.1 (h.1 v), fun v => sub_nonneg.1 (h.2 v)⟩,
    fun h => ⟨fun v => sub_nonneg.2 (h.1 v), fun v => sub_nonneg.2 (h.2 v)⟩⟩

variable (k) in
/-- `L(D) ∖ {0} ≃ {E ≥ 0, E ~ D} × (L(0) ∖ {0})`, once units of `L(0)` have trivial divisor. -/
theorem nonempty_sectionEquiv (h0 : ∀ u : F, u ≠ 0 → u ∈ L k F (0 : Divisor R₁ R₂) →
    pdiv R₁ R₂ u = 0) (D : Divisor R₁ R₂) :
    Nonempty ({x : L k F D // x ≠ 0} ≃
      {E : Divisor R₁ R₂ // 0 ≤ E ∧ cl F E = cl F D} ×
        {u : L k F (0 : Divisor R₁ R₂) // u ≠ 0}) := by
  choose s hs0 hs using fun E : {E : Divisor R₁ R₂ // 0 ≤ E ∧ cl F E = cl F D} =>
    cl_eq_iff.1 E.2.2
  have ne : ∀ {A : Divisor R₁ R₂} (x : {x : L k F A // x ≠ 0}), (x.1 : F) ≠ 0 :=
    fun x h => x.2 (Subtype.ext h)
  let T : {x : L k F D // x ≠ 0} → {E : Divisor R₁ R₂ // 0 ≤ E ∧ cl F E = cl F D} := fun x =>
    ⟨D - pdiv R₁ R₂ x.1.1, nonneg_sub_iff.2 ((mem_L_iff (ne x)).1 x.1.2),
      cl_eq_iff.2 ⟨x.1.1, ne x, sub_add_cancel _ _⟩⟩
  have hinv : ∀ {x : F}, x ≠ 0 → pdiv R₁ R₂ x⁻¹ = -pdiv R₁ R₂ x := fun {x} hx => by
    have h1 : pdiv R₁ R₂ (1 : F) = 0 := h0 1 one_ne_zero one_mem_L_zero'
    rw [eq_neg_iff_add_eq_zero, ← pdiv_mul (inv_ne_zero hx) hx, inv_mul_cancel₀ hx, h1]
  refine ⟨{ toFun := fun x => (T x, ⟨⟨x.1.1 * (s (T x))⁻¹, ?_⟩, ?_⟩)
            invFun := fun p => ⟨⟨p.2.1.1 * s p.1, ?_⟩, ?_⟩
            left_inv := fun x => ?_
            right_inv := fun p => ?_ }⟩
  · rw [mem_L_iff (mul_ne_zero (ne x) (inv_ne_zero (hs0 _))),
      pdiv_mul (ne x) (inv_ne_zero (hs0 _)), hinv (hs0 _)]
    have := hs (T x)
    simp only [T] at this ⊢
    rw [sub_add_eq_add_sub, sub_eq_iff_eq_add, add_right_inj] at this
    rw [this, add_neg_cancel]
  · exact fun h => mul_ne_zero (ne x) (inv_ne_zero (hs0 (T x))) (congrArg Subtype.val h)
  · rw [mem_L_iff (mul_ne_zero (ne p.2) (hs0 _)), pdiv_mul (ne p.2) (hs0 _),
      h0 _ (ne p.2) p.2.1.2, zero_add]
    conv_rhs => rw [← hs p.1]
    refine nonneg_sub_iff.1 ?_
    rw [add_sub_cancel_right]; exact p.1.2.1
  · exact fun h => mul_ne_zero (ne p.2) (hs0 p.1) (congrArg Subtype.val h)
  · refine Subtype.ext (Subtype.ext ?_)
    exact inv_mul_cancel_right₀ (hs0 _) _
  · obtain ⟨E, u⟩ := p
    have hT : ∀ y : {x : L k F D // x ≠ 0}, y.1.1 = u.1.1 * s E → T y = E := by
      intro y hy
      refine Subtype.ext ?_
      change D - pdiv R₁ R₂ y.1.1 = E.1
      rw [hy, pdiv_mul (ne u) (hs0 _), h0 _ (ne u) u.1.2, zero_add, sub_eq_iff_eq_add]
      exact (hs E).symm
    refine Prod.ext (hT _ rfl) (Subtype.ext (Subtype.ext ?_))
    change u.1.1 * s E * (s (T _))⁻¹ = u.1.1
    rw [hT _ rfl, mul_inv_cancel_right₀ (hs0 _)]

theorem natCard_ne_zero (V : Type*) [AddCommGroup V] [Module k V] [Finite k]
    [FiniteDimensional k V] :
    Nat.card {x : V // x ≠ 0} = Nat.card k ^ Module.finrank k V - 1 := by
  haveI : Finite V := Module.finite_of_finite k
  have h : {x : V | x ≠ 0} = Set.univ \ {0} := by ext; simp
  calc Nat.card {x : V // x ≠ 0} = {x : V | x ≠ 0}.ncard := Nat.card_coe_set_eq _
    _ = (Set.univ : Set V).ncard - 1 := by rw [h, Set.ncard_diff_singleton_of_mem (Set.mem_univ _)]
    _ = _ := by rw [Set.ncard_univ, Module.natCard_eq_pow_finrank (K := k)]

variable [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
  [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)]

theorem pdiv_eq_zero_of_mem_L_zero (hdeg : ∀ x : F, x ≠ 0 → deg k (pdiv R₁ R₂ x) = 0)
    (u : F) (hu : u ≠ 0) (h : u ∈ L k F (0 : Divisor R₁ R₂)) : pdiv R₁ R₂ u = 0 := by
  by_contra hne
  have h1 : (0 : Divisor R₁ R₂) ≤ 0 - pdiv R₁ R₂ u := nonneg_sub_iff.2 ((mem_L_iff hu).1 h)
  rw [zero_sub] at h1
  have := deg_pos (k := k) h1 (neg_ne_zero.2 hne)
  rw [deg_neg, hdeg u hu] at this
  omega

/-- **The number of effective divisors in a class**: `#{E ≥ 0, E ~ D} (q ^ l(0) - 1) =
q ^ l(D) - 1`. When `L(0) = k` this is `(q ^ l(D) - 1) / (q - 1)`. -/
theorem effInClass_mul [Finite k] (hdeg : ∀ x : F, x ≠ 0 → deg k (pdiv R₁ R₂ x) = 0)
    (D : Divisor R₁ R₂) [FiniteDimensional k (L k F D)]
    [FiniteDimensional k (L k F (0 : Divisor R₁ R₂))] :
    effInClass F (cl F D) *
        (Nat.card k ^ Module.finrank k (L k F (0 : Divisor R₁ R₂)) - 1) =
      Nat.card k ^ Module.finrank k (L k F D) - 1 := by
  obtain ⟨e⟩ := nonempty_sectionEquiv k (pdiv_eq_zero_of_mem_L_zero hdeg) D
  rw [← natCard_ne_zero, ← natCard_ne_zero, Nat.card_congr e, Nat.card_prod, effInClass]

end RiemannRoch
