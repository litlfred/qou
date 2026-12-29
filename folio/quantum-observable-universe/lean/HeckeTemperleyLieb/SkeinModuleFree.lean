import HeckeTemperleyLieb.SkeinModuleSpanning

/-!
# The HOMFLYPT skein module of closed braids is free on the unknot

Bean `qou-r2uk` (`prop:skein-generation`, lickorish1997 Ch. 15, Thm 15.2, on the braid-closure
model `QOU.LinkCarrier.BraidClosure`).

Over any commutative ring `R` with `q · qi = 1`, `(q − qi) · zinv = 1` and a unit `a`, let
`SkeinModule` be the free module on braid closures modulo

  `a · [β σ γ] − a⁻¹ · [β σ⁻¹ γ] = (q − qi) · [β γ]`.

* `homflyAt : BraidClosure → R` is the HOMFLYPT polynomial, the value of `homflyClosure` at
  `v = a⁻¹`.  It is a skein function (`homflyAt_isSkein`) with value `1` at the unknot.
* `skeinEquiv : SkeinModule ≃ R` sends the class of a closed braid to its HOMFLYPT polynomial, so
  the skein module is free of rank one on the unknot (`skein_module_free_on_unknot`).
* `IsSkein.eq_homfly_smul`: every skein function is `f(L) = P_L • f(unknot)`; in particular the
  HOMFLYPT polynomial is the only skein function with value `1` at the unknot.

Spanning is `IsSkein.mem_span_unknot`, freeness is the existence of `homflyAt`.

That braid closures modulo the Markov moves are the oriented links in the three-sphere up to
isotopy is Alexander's and Markov's theorems (`GeomBraid.alexanderTheorem_linkTypes`,
`GeomBraid.markovTheorem_linkTypes`).
-/

namespace QOU.LinkCarrier

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HomflyMFW QOU.SchurWeyl.OcneanuTraceAnyRing
open QOU.SchurWeyl.HeckeCoset LaurentPolynomial

variable {R : Type*} [CommRing R] (q qi zinv : R) (a : Rˣ)

/-- **The HOMFLYPT skein relation for braids**: `v⁻¹ P(β σ γ) − v P(β σ⁻¹ γ) = z P(β γ)`. -/
theorem homflyBraid_skein (hqi : q * qi = 1) (m : ℕ) (β γ : Braid m) (i : Fin m) :
    T (-1) * homflyBraid q qi zinv hqi ⟨m, β * σ i * γ⟩
        - T 1 * homflyBraid q qi zinv hqi ⟨m, β * (σ i)⁻¹ * γ⟩
      = LaurentPolynomial.C (q - qi) * homflyBraid q qi zinv hqi ⟨m, β * γ⟩ := by
  set B : Hecke R q qi m := ↑(heckeRep q qi hqi m β)
  set G : Hecke R q qi m := ↑(heckeRep q qi hqi m γ)
  have hplus : (heckeRep q qi hqi m (β * σ i * γ) : Hecke R q qi m)
      = B * Hecke.σ R q qi m i * G := by
    rw [map_mul, map_mul, Units.val_mul, Units.val_mul, heckeRep_σ]
  have hminus : (heckeRep q qi hqi m (β * (σ i)⁻¹ * γ) : Hecke R q qi m)
      = B * Hecke.σ R q qi m i * G - (q - qi) • (B * G) := by
    rw [map_mul, map_mul, map_inv, Units.val_mul, Units.val_mul]
    simp [heckeRep, σUnit, σInv, mul_sub, sub_mul, B, G]
  have h0 : (heckeRep q qi hqi m (β * γ) : Hecke R q qi m) = B * G := by
    rw [map_mul, Units.val_mul]
  have w1 : Multiplicative.toAdd (writhe m (β * σ i * γ))
      = Multiplicative.toAdd (writhe m (β * γ)) + 1 := by
    simp only [map_mul, writhe_σ, toAdd_mul, toAdd_ofAdd]; ring
  have w2 : Multiplicative.toAdd (writhe m (β * (σ i)⁻¹ * γ))
      = Multiplicative.toAdd (writhe m (β * γ)) - 1 := by
    simp only [map_mul, map_inv, writhe_σ, toAdd_mul, toAdd_inv, toAdd_ofAdd]; ring
  simp only [homflyBraid]
  rw [hplus, hminus, h0, w1, w2, map_sub, map_smul, sub_eq_add_neg (ptr q qi m _), Hom_add,
    ← neg_smul, Hom_smul, map_neg, T_add, T_sub]
  have h1 : (T (-1) : R[T;T⁻¹]) * T 1 = 1 := by rw [← T_add]; simp
  linear_combination (LaurentPolynomial.C (q - qi) * T (Multiplicative.toAdd (writhe m (β * γ)))
    * Hom zinv m (ptr q qi m (B * G))) * h1

variable (hqi : q * qi = 1) (hz : (q - qi) * zinv = 1)

/-- **The HOMFLYPT polynomial of a closed braid**, with values in `R`. -/
noncomputable def homflyAt (c : BraidClosure) : R :=
  eval₂ (RingHom.id R) a⁻¹ (homflyClosure q qi zinv hqi hz c)

theorem homflyAt_isSkein : IsSkein q qi a (homflyAt q qi zinv a hqi hz) := by
  intro m β γ i
  have h := congrArg (eval₂ (RingHom.id R) a⁻¹) (homflyBraid_skein q qi zinv hqi m β γ i)
  simp only [map_sub, map_mul, eval₂_T, eval₂_C, RingHom.id_apply, zpow_neg, zpow_one,
    inv_inv] at h
  simpa only [homflyAt, homflyClosure_close, Units.smul_def, smul_eq_mul] using h

/-- The unknot has HOMFLYPT polynomial `1`. -/
@[simp] theorem homflyAt_unknot : homflyAt q qi zinv a hqi hz unknot = 1 := by
  rw [homflyAt, unknot, homflyClosure_close, homflyBraid]
  simp [Hom, ptr, symTrace_one]

/-- **Uniqueness.** A skein function is the HOMFLYPT polynomial times its value at the unknot. -/
theorem IsSkein.eq_homfly_smul {M : Type*} [AddCommGroup M] [Module R M] {f : BraidClosure → M}
    (hf : IsSkein q qi a f) (c : BraidClosure) :
    f c = homflyAt q qi zinv a hqi hz c • f unknot := by
  have hu : IsUnit (q - qi) := isUnit_iff_exists_inv.mpr ⟨zinv, hz⟩
  -- the pair `(P, f)` is a skein function, and `P` reads off the coefficient
  have hpair : IsSkein q qi a (fun c => (homflyAt q qi zinv a hqi hz c, f c)) := by
    intro m β γ i
    exact Prod.ext (homflyAt_isSkein q qi zinv a hqi hz m β γ i) (hf m β γ i)
  obtain ⟨r, hr⟩ := Submodule.mem_span_singleton.mp (hpair.mem_span_unknot hqi hu c)
  have h1 := congrArg Prod.fst hr
  have h2 := congrArg Prod.snd hr
  simp only [Prod.smul_fst, Prod.smul_snd, homflyAt_unknot, smul_eq_mul, mul_one] at h1 h2
  rw [← h2, h1]

/-- The skein relations in the free module on braid closures. -/
noncomputable def skeinRelations : Submodule R (BraidClosure →₀ R) :=
  Submodule.span R {x | ∃ (m : ℕ) (β γ : Braid m) (i : Fin m),
    x = a • Finsupp.single (close ⟨m, β * σ i * γ⟩) 1
        - a⁻¹ • Finsupp.single (close ⟨m, β * (σ i)⁻¹ * γ⟩) 1
        - (q - qi) • Finsupp.single (close ⟨m, β * γ⟩) 1}

/-- **The HOMFLYPT skein module** of closed braids. -/
abbrev SkeinModule : Type _ := (BraidClosure →₀ R) ⧸ skeinRelations q qi a

/-- The class of a closed braid in the skein module. -/
noncomputable def skeinClass (c : BraidClosure) : SkeinModule q qi a :=
  Submodule.Quotient.mk (Finsupp.single c 1)

theorem skeinClass_isSkein : IsSkein q qi a (skeinClass q qi a) := by
  intro m β γ i
  refine sub_eq_zero.mp ?_
  exact (Submodule.Quotient.mk_eq_zero _).mpr (Submodule.subset_span ⟨m, β, γ, i, rfl⟩)

/-- Linear extension of the HOMFLYPT polynomial to the skein module. -/
noncomputable def homflyLin : SkeinModule q qi a →ₗ[R] R :=
  (skeinRelations q qi a).liftQ (Finsupp.linearCombination R (homflyAt q qi zinv a hqi hz)) (by
    rw [skeinRelations, Submodule.span_le]
    rintro _ ⟨m, β, γ, i, rfl⟩
    have h := homflyAt_isSkein q qi zinv a hqi hz m β γ i
    simp only [Units.smul_def, smul_eq_mul] at h
    simp only [SetLike.mem_coe, LinearMap.mem_ker, map_sub, map_smul, Units.smul_def,
      Finsupp.linearCombination_single, one_mul, smul_eq_mul]
    rw [h, sub_self])

theorem homflyLin_class (c : BraidClosure) :
    homflyLin q qi zinv a hqi hz (skeinClass q qi a c) = homflyAt q qi zinv a hqi hz c := by
  simp [homflyLin, skeinClass]

/-- **The skein module is `R`**, by the HOMFLYPT polynomial. -/
noncomputable def skeinEquiv : SkeinModule q qi a ≃ₗ[R] R :=
  LinearEquiv.ofLinear (homflyLin q qi zinv a hqi hz)
    (LinearMap.toSpanSingleton R _ (skeinClass q qi a unknot))
    (by ext; simp [homflyLin_class])
    (by
      refine Submodule.linearMap_qext _ (Finsupp.lhom_ext' fun c => LinearMap.ext_ring ?_)
      show homflyLin q qi zinv a hqi hz (skeinClass q qi a c) • skeinClass q qi a unknot
        = skeinClass q qi a c
      rw [homflyLin_class]
      exact ((skeinClass_isSkein q qi a).eq_homfly_smul q qi zinv a hqi hz c).symm)

/-- **`prop:skein-generation`** (lickorish1997, Thm 15.2). The HOMFLYPT skein module is free of
rank one on the unknot, `[L] = P_L [U]` with `P_L` the HOMFLYPT polynomial, normalised by
`P_U = 1`; and `P` is the only function satisfying the skein relation with this normalisation. -/
theorem skein_module_free_on_unknot :
    (∃ b : Module.Basis Unit R (SkeinModule q qi a), b () = skeinClass q qi a unknot) ∧
    (∀ c, skeinClass q qi a c
      = homflyAt q qi zinv a hqi hz c • skeinClass q qi a unknot) ∧
    IsSkein q qi a (homflyAt q qi zinv a hqi hz) ∧
    homflyAt q qi zinv a hqi hz unknot = 1 ∧
    ∀ P : BraidClosure → R, IsSkein q qi a P → P unknot = 1 →
      P = homflyAt q qi zinv a hqi hz := by
  refine ⟨⟨(Module.Basis.singleton Unit R).map (skeinEquiv q qi zinv a hqi hz).symm, ?_⟩,
    fun c => (skeinClass_isSkein q qi a).eq_homfly_smul q qi zinv a hqi hz c,
    homflyAt_isSkein q qi zinv a hqi hz, homflyAt_unknot q qi zinv a hqi hz,
    fun P hP h1 => funext fun c => ?_⟩
  · rw [Module.Basis.map_apply, Module.Basis.singleton_apply, LinearEquiv.symm_apply_eq]
    exact ((homflyLin_class q qi zinv a hqi hz unknot).trans
      (homflyAt_unknot q qi zinv a hqi hz)).symm
  · rw [hP.eq_homfly_smul q qi zinv a hqi hz c, h1, smul_eq_mul, mul_one]

/-! ## The ground ring `ℚ(a, q)` -/

/-- `ℚ(a, q)`, the fractions of polynomials in `a = X 0` and `q = X 1`. -/
abbrev Qaq : Type := FractionRing (MvPolynomial (Fin 2) ℚ)

/-- The variable `a` or `q` in `ℚ(a, q)`. -/
noncomputable def qaqVar (i : Fin 2) : Qaq := algebraMap (MvPolynomial (Fin 2) ℚ) Qaq (MvPolynomial.X i)

theorem qaqVar_ne_zero (i : Fin 2) : qaqVar i ≠ 0 :=
  (map_ne_zero_iff _ (IsFractionRing.injective (MvPolynomial (Fin 2) ℚ) Qaq)).mpr
    (MvPolynomial.X_ne_zero i)

theorem qaq_z_ne_zero : qaqVar 1 - (qaqVar 1)⁻¹ ≠ 0 := by
  intro h
  have h2 : qaqVar 1 * qaqVar 1 = 1 := by
    have h0 := mul_inv_cancel₀ (qaqVar_ne_zero 1)
    linear_combination qaqVar 1 * h + h0
  have h3 : (MvPolynomial.X 1 * MvPolynomial.X 1 : MvPolynomial (Fin 2) ℚ) = 1 :=
    IsFractionRing.injective (MvPolynomial (Fin 2) ℚ) Qaq (by rw [map_mul, map_one]; exact h2)
  have h4 := congrArg (MvPolynomial.eval fun _ => (2 : ℚ)) h3
  norm_num at h4

/-- The skein module over `ℚ(a, q)` with `a L₊ − a⁻¹ L₋ = (q − q⁻¹) L₀` is free of rank one on the
unknot. -/
theorem skein_module_free_on_unknot_Qaq :
    ∃ b : Module.Basis Unit Qaq
        (SkeinModule (qaqVar 1) (qaqVar 1)⁻¹ (Units.mk0 _ (qaqVar_ne_zero 0))),
      b () = skeinClass _ _ _ unknot :=
  (skein_module_free_on_unknot (qaqVar 1) (qaqVar 1)⁻¹ (qaqVar 1 - (qaqVar 1)⁻¹)⁻¹ _
    (mul_inv_cancel₀ (qaqVar_ne_zero 1)) (mul_inv_cancel₀ qaq_z_ne_zero)).1

end QOU.LinkCarrier
