import QOU.Core.CategoricalInstanton
import QOU.Core.GroupAlgebraQuantumUniverse

/-!
# Constant connections on a group algebra

Let `G` be a finite group, `R` a commutative ring and `A = R[G]`, a Frobenius–Hopf object of
`R-Mod` (`QOU.GroupAlgebraQuantumUniverse.frob`). Take the forms of flat four-space: one-forms
spanned by `dx₀, …, dx₃`, two-forms split as `(E, B)`, where `E` holds the coefficients of
`dx₀∧dx₁, dx₀∧dx₂, dx₀∧dx₃` and `B` those of `dx₂∧dx₃, dx₃∧dx₁, dx₁∧dx₂`. The Euclidean Hodge star
exchanges `E` and `B`.

Four elements `X₀, …, X₃` of `A` give the connection `∇ a = ∑ᵢ [Xᵢ, a] ⊗ dxᵢ` (`connection`), the
covariant derivative of a gauge field that does not depend on the point. Its curvature is
`F a = ∑_{i<j} [[Xᵢ, Xⱼ], a] ⊗ dxᵢ∧dxⱼ` (`curvature_apply`), so it is an instanton when

`[X₀, X₁] = [X₂, X₃]`, `[X₀, X₂] = [X₃, X₁]`, `[X₀, X₃] = [X₁, X₂]`,

the self-duality equations reduced to a point (`instanton`).
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory TensorProduct

namespace QOU.InnerInstanton

open QOU.GroupAlgebraQuantumUniverse

universe w

section Forms

variable (R : Type w) [CommRing R]

/-- Constant one-forms on four-space. -/
abbrev OneForms : ModuleCat.{w} R := ModuleCat.of R (Fin 4 → R)

/-- Constant two-forms on four-space, as pairs `(E, B)`. -/
abbrev TwoForms : ModuleCat.{w} R := ModuleCat.of R ((Fin 3 → R) × (Fin 3 → R))

/-- The wedge product of two one-forms. -/
def wedgeL : (Fin 4 → R) →ₗ[R] (Fin 4 → R) →ₗ[R] (Fin 3 → R) × (Fin 3 → R) :=
  LinearMap.mk₂ R (fun x y =>
    (![x 0 * y 1 - x 1 * y 0, x 0 * y 2 - x 2 * y 0, x 0 * y 3 - x 3 * y 0],
      ![x 2 * y 3 - x 3 * y 2, x 3 * y 1 - x 1 * y 3, x 1 * y 2 - x 2 * y 1]))
    (fun x x' y => by
      ext i <;> fin_cases i <;> simp <;> ring)
    (fun c x y => by
      ext i <;> fin_cases i <;> simp <;> ring)
    (fun x y y' => by
      ext i <;> fin_cases i <;> simp <;> ring)
    (fun c x y => by
      ext i <;> fin_cases i <;> simp <;> ring)

/-- The wedge product as a morphism. -/
def wedge : OneForms R ⊗ OneForms R ⟶ TwoForms R :=
  ModuleCat.ofHom (TensorProduct.lift (wedgeL R))

theorem wedge_antisymm : (β_ (OneForms R) (OneForms R)).hom ≫ wedge R = -wedge R := by
  apply ModuleCat.hom_ext
  apply TensorProduct.ext'
  intro x y
  change wedgeL R y x = -wedgeL R x y
  ext i <;> fin_cases i <;> simp [wedgeL] <;> ring

/-- The Euclidean Hodge star on two-forms: it exchanges `E` and `B`. -/
def hodge : CatHodgeInvolution (TwoForms R) where
  star := ModuleCat.ofHom (LinearEquiv.prodComm R (Fin 3 → R) (Fin 3 → R)).toLinearMap
  star_sq := rfl

end Forms

variable {R : Type w} [CommRing R] {G : Type} [Group G]

/-- The commutator with `x`. -/
noncomputable def ad (x : A R G) : A R G →ₗ[R] A R G :=
  LinearMap.mulLeft R x - LinearMap.mulRight R x

theorem ad_apply (x a : A R G) : ad x a = x * a - a * x := rfl

theorem ad_mul (x a b : A R G) : ad x (a * b) = ad x a * b + a * ad x b := by
  simp only [ad_apply]; noncomm_ring

theorem ad_ad_sub (x y a : A R G) : ad x (ad y a) - ad y (ad x a) = ad (x * y - y * x) a := by
  simp only [ad_apply]; noncomm_ring

/-- `a ↦ ∑ᵢ [Xᵢ, a] ⊗ dxᵢ`. -/
noncomputable def nabla (X : Fin 4 → A R G) : Ob R G ⟶ Ob R G ⊗ OneForms R :=
  ModuleCat.ofHom (∑ i, (TensorProduct.mk R (A R G) (Fin 4 → R)).flip (Pi.single i 1) ∘ₗ ad (X i))

theorem nabla_apply (X : Fin 4 → A R G) (a : A R G) :
    (nabla X).hom a = ∑ i, ad (X i) a ⊗ₜ[R] (Pi.single i 1 : Fin 4 → R) := by
  change (∑ i, (TensorProduct.mk R (A R G) (Fin 4 → R)).flip (Pi.single i 1) ∘ₗ ad (X i)) a = _
  rw [LinearMap.sum_apply]
  rfl

variable [DecidableEq G] [Fintype G]

/-- The connection `∇ a = ∑ᵢ [Xᵢ, a] ⊗ dxᵢ` on `R[G]`. -/
noncomputable def connection (X : Fin 4 → A R G) : LeibnizConnection (frob R G) where
  Omega1 := OneForms R
  nabla := nabla X
  leibniz_rhs := (frob R G).mul ≫ nabla X
  leibniz := rfl
  isLeibniz := by
    rw [CategoricalConnection.isLeibniz_iff, CategoricalConnection.leibnizSum_eq]
    apply ModuleCat.hom_ext
    apply TensorProduct.ext'
    intro (a : A R G) (b : A R G)
    have h1 : ((nabla X ▷ Ob R G ≫ (α_ _ _ _).hom ≫ Ob R G ◁ (β_ (OneForms R) (Ob R G)).hom ≫
        (α_ _ _ _).inv ≫ mulM R G ▷ OneForms R).hom (a ⊗ₜ[R] b)) =
        ∑ i, (ad (X i) a * b) ⊗ₜ[R] (Pi.single i 1 : Fin 4 → R) := by
      change (mulM R G ▷ OneForms R).hom ((α_ (Ob R G) (Ob R G) (OneForms R)).inv.hom
        ((Ob R G ◁ (β_ (OneForms R) (Ob R G)).hom).hom
          ((α_ (Ob R G) (OneForms R) (Ob R G)).hom.hom ((nabla X).hom a ⊗ₜ[R] b)))) = _
      rw [nabla_apply, sum_tmul]
      simp only [map_sum]
      rfl
    have h2 : ((Ob R G ◁ nabla X ≫ (α_ _ _ _).inv ≫ mulM R G ▷ OneForms R).hom (a ⊗ₜ[R] b)) =
        ∑ i, (a * ad (X i) b) ⊗ₜ[R] (Pi.single i 1 : Fin 4 → R) := by
      change (mulM R G ▷ OneForms R).hom ((α_ (Ob R G) (Ob R G) (OneForms R)).inv.hom
        (a ⊗ₜ[R] (nabla X).hom b)) = _
      rw [nabla_apply, tmul_sum]
      simp only [map_sum]
      rfl
    refine Eq.trans ?_ (congrArg₂ (· + ·) h1 h2).symm
    change (nabla X).hom (a * b) = _
    rw [nabla_apply, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => by rw [ad_mul, add_tmul]

/-- The square of the connection, before the terms are collected. -/
theorem curvature_eq_sum (X : Fin 4 → A R G) (a : A R G) :
    ((connection X).curvature (wedge R) 0).hom a =
      ∑ i, ∑ j, ad (X j) (ad (X i) a) ⊗ₜ[R] wedgeL R (Pi.single j 1) (Pi.single i 1) := by
  have h0 : Ob R G ◁ (0 : OneForms R ⟶ TwoForms R) = 0 := MonoidalPreadditive.whiskerLeft_zero
  have h : (connection X).curvature (wedge R) 0 = nabla X ≫ nabla X ▷ OneForms R ≫
      (α_ _ _ _).hom ≫ Ob R G ◁ wedge R := by
    change nabla X ≫ (nabla X ▷ OneForms R ≫ (α_ _ _ _).hom ≫ Ob R G ◁ wedge R +
      Ob R G ◁ (0 : OneForms R ⟶ TwoForms R)) = _
    rw [h0, add_zero]
  rw [h]
  change (Ob R G ◁ wedge R).hom
    ((α_ (Ob R G) (OneForms R) (OneForms R)).hom.hom ((nabla X ▷ OneForms R).hom
    ((nabla X).hom a))) = _
  rw [nabla_apply]
  simp only [map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  change (Ob R G ◁ wedge R).hom
    ((α_ (Ob R G) (OneForms R) (OneForms R)).hom.hom ((nabla X).hom (ad (X i) a) ⊗ₜ[R]
    (Pi.single i 1 : Fin 4 → R))) = _
  rw [nabla_apply, sum_tmul]
  simp only [map_sum]
  rfl

/-- The commutators `[X₀, X₁], [X₀, X₂], [X₀, X₃]`. -/
noncomputable def electric (X : Fin 4 → A R G) : Fin 3 → A R G :=
  ![X 0 * X 1 - X 1 * X 0, X 0 * X 2 - X 2 * X 0, X 0 * X 3 - X 3 * X 0]

/-- The commutators `[X₂, X₃], [X₃, X₁], [X₁, X₂]`. -/
noncomputable def magnetic (X : Fin 4 → A R G) : Fin 3 → A R G :=
  ![X 2 * X 3 - X 3 * X 2, X 3 * X 1 - X 1 * X 3, X 1 * X 2 - X 2 * X 1]

/-- The curvature of `∇ a = ∑ᵢ [Xᵢ, a] ⊗ dxᵢ` is `∑_{i<j} [[Xᵢ, Xⱼ], a] ⊗ dxᵢ∧dxⱼ`. -/
theorem curvature_apply (X : Fin 4 → A R G) (a : A R G) :
    ((connection X).curvature (wedge R) 0).hom a =
      ∑ k, ad (electric X k) a ⊗ₜ[R] ((Pi.single k 1, 0) : (Fin 3 → R) × (Fin 3 → R)) +
        ∑ k, ad (magnetic X k) a ⊗ₜ[R] ((0, Pi.single k 1) : (Fin 3 → R) × (Fin 3 → R)) := by
  let E : Fin 3 → (Fin 3 → R) × (Fin 3 → R) := fun k => (Pi.single k 1, 0)
  let B : Fin 3 → (Fin 3 → R) × (Fin 3 → R) := fun k => (0, Pi.single k 1)
  have hw : ∀ i j : Fin 4, wedgeL R (Pi.single i 1) (Pi.single j 1) =
      ![![0, E 0, E 1, E 2], ![-E 0, 0, B 2, -B 1], ![-E 1, -B 2, 0, B 0],
        ![-E 2, B 1, -B 0, 0]] i j := by
    intro i j
    fin_cases i <;> fin_cases j <;> ext k <;> fin_cases k <;> simp [wedgeL, E, B]
  have he : ∀ k, ad (electric X k) a = ![ad (X 0) (ad (X 1) a) - ad (X 1) (ad (X 0) a),
      ad (X 0) (ad (X 2) a) - ad (X 2) (ad (X 0) a),
      ad (X 0) (ad (X 3) a) - ad (X 3) (ad (X 0) a)] k := by
    intro k; fin_cases k <;> exact (ad_ad_sub _ _ a).symm
  have hm : ∀ k, ad (magnetic X k) a = ![ad (X 2) (ad (X 3) a) - ad (X 3) (ad (X 2) a),
      ad (X 3) (ad (X 1) a) - ad (X 1) (ad (X 3) a),
      ad (X 1) (ad (X 2) a) - ad (X 2) (ad (X 1) a)] k := by
    intro k; fin_cases k <;> exact (ad_ad_sub _ _ a).symm
  rw [curvature_eq_sum]
  change _ = ∑ k, ad (electric X k) a ⊗ₜ[R] E k + ∑ k, ad (magnetic X k) a ⊗ₜ[R] B k
  clear_value E B
  simp only [hw, he, hm, Fin.sum_univ_four, Fin.sum_univ_three]
  simp [sub_tmul, tmul_neg]
  abel

/-- If the commutators satisfy the self-duality equations, the Hodge star fixes the curvature. -/
theorem curvature_selfDual (X : Fin 4 → A R G) (h : electric X = magnetic X) :
    (connection X).curvature (wedge R) 0 ≫ Ob R G ◁ (hodge R).star =
      (connection X).curvature (wedge R) 0 := by
  let F : Ob R G ⟶ Ob R G ⊗ TwoForms R := (connection X).curvature (wedge R) 0
  have hF : ∀ a : A R G, F.hom a = _ := curvature_apply X
  change F ≫ Ob R G ◁ (hodge R).star = F
  clear_value F
  let T : A R G ⊗[R] ((Fin 3 → R) × (Fin 3 → R)) →ₗ[R]
      A R G ⊗[R] ((Fin 3 → R) × (Fin 3 → R)) := (Ob R G ◁ (hodge R).star).hom
  have hT : ∀ (x : A R G) (u v : Fin 3 → R), T (x ⊗ₜ[R] (u, v)) = x ⊗ₜ[R] (v, u) :=
    fun _ _ _ => rfl
  refine ModuleCat.hom_ext (LinearMap.ext fun a => ?_)
  refine (congrArg T (hF a)).trans (Eq.trans ?_ (hF a).symm)
  rw [h, map_add, map_sum, map_sum, add_comm]
  simp only [hT]

/-- **Self-dual constant gauge fields give instantons.** If `[X₀, X₁] = [X₂, X₃]`,
`[X₀, X₂] = [X₃, X₁]` and `[X₀, X₃] = [X₁, X₂]`, then `∇ a = ∑ᵢ [Xᵢ, a] ⊗ dxᵢ` is an instanton on
`R[G]` for the Euclidean Hodge star. -/
noncomputable def instanton (X : Fin 4 → A R G) (h : electric X = magnetic X) :
    CategoricalInstanton (frob R G) where
  connection := connection X
  Omega2 := TwoForms R
  wedge := wedge R
  wedge_antisymm := wedge_antisymm R
  dOmega := 0
  hodge := hodge R
  self_dual := curvature_selfDual X h

theorem instanton_curvature_apply (X : Fin 4 → A R G) (h : electric X = magnetic X) (a : A R G) :
    (instanton X h).curvature.hom a =
      ∑ k, ad (electric X k) a ⊗ₜ[R]
        ((Pi.single k 1, Pi.single k 1) : (Fin 3 → R) × (Fin 3 → R)) := by
  refine (curvature_apply X a).trans ?_
  rw [← h, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [← tmul_add, Prod.mk_add_mk, add_zero, zero_add]

/-- The curvature vanishes only if the commutators `[X₀, Xₖ]` are central. -/
theorem ad_electric_eq_zero (X : Fin 4 → A R G) (h : electric X = magnetic X)
    (h0 : (instanton X h).curvature = 0) (k : Fin 3) (a : A R G) : ad (electric X k) a = 0 := by
  let c : A R G ⊗[R] ((Fin 3 → R) × (Fin 3 → R)) →ₗ[R] A R G :=
    TensorProduct.lift ((LinearMap.lsmul R (A R G)).flip.compl₂
      (LinearMap.proj k ∘ₗ LinearMap.fst R (Fin 3 → R) (Fin 3 → R)))
  have h1 := congrArg c (instanton_curvature_apply X h a)
  rw [h0, map_sum] at h1
  have h2 : ∀ j, c (ad (electric X j) a ⊗ₜ[R]
      ((Pi.single j 1, Pi.single j 1) : (Fin 3 → R) × (Fin 3 → R))) =
        (Pi.single j (1 : R) : Fin 3 → R) k • ad (electric X j) a := fun j => rfl
  simp only [h2] at h1
  rw [Finset.sum_eq_single k (fun j _ hj => by rw [Pi.single_eq_of_ne hj.symm, zero_smul])
    fun hk => absurd (Finset.mem_univ k) hk, Pi.single_eq_same, one_smul] at h1
  exact h1.symm.trans (map_zero c)

end QOU.InnerInstanton
