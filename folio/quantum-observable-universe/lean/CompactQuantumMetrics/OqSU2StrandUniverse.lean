import CompactQuantumMetrics.OqSU2UniversalFrame
import CompactQuantumMetrics.UniverseModels
import CompactQuantumMetrics.OqSU2ObservableUniverse

/-!
# The comodules of `O_q(SU(2))` are a quantum universe

* `coact_shift`: for an invariant pairing `e` of two comodules, `e(x₀, y) x₁ = e(x, y₀) S(y₁)`.
* `time_moves`: the time operator can be moved across every pairing of comodules.
* `strandUniverse`: over every commutative ring and for every unit `s`, the comodules of `O_q(SU(2))` are a quantum
  universe.
* `observableUniverse`: if `R` is Noetherian and every `qⁿ - 1` is a unit, they are a quantum observable universe.
* `every_functional_exchange`: for every map of comodules `f : A ⟶ R` on `O_q(SU(2))`, not only the integral, exchanging
  the two factors of `f(ab)` costs one turn of time.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open TensorProduct DualQuasiBialgebra CategoryTheory MonoidalCategory

namespace QOU.AlgebraicSubstrate.OqSU2.Transmutation

universe u
variable {R : Type u} [CommRing R] {s : Rˣ}

local notation "A" => SU2 s
local notation "S" => aS s

/-- `x ⊗ (y ⊗ a) ↦ e(x₀, y) x₁ a`. -/
noncomputable def pairL {X Y : Cat s} (e : X ⊗ Y ⟶ 𝟙_ (Cat s)) (x : X.carrier) :
    Y.carrier ⊗[R] SU2 s →ₗ[R] SU2 s :=
  TensorProduct.lid R (SU2 s) ∘ₗ TensorProduct.map (e.lin : X.carrier ⊗[R] Y.carrier →ₗ[R] R) (LinearMap.mul' R (SU2 s)) ∘ₗ
    (TensorProduct.tensorTensorTensorComm R X.carrier (SU2 s) Y.carrier (SU2 s)).toLinearMap ∘ₗ
      TensorProduct.mk R _ _ (X.coaction.ρ x)

/-- `y ⊗ a ↦ y₀ ⊗ y₁ a`. -/
noncomputable def coactMul (Y : Cat s) : Y.carrier ⊗[R] SU2 s →ₗ[R] Y.carrier ⊗[R] SU2 s :=
  TensorProduct.map .id (LinearMap.mul' R (SU2 s)) ∘ₗ (TensorProduct.assoc R Y.carrier (SU2 s) (SU2 s)).toLinearMap ∘ₗ
    TensorProduct.map Y.coaction.ρ .id

theorem pairL_mul {X Y : Cat s} (e : X ⊗ Y ⟶ 𝟙_ (Cat s)) (x : X.carrier) (t : Y.carrier ⊗[R] SU2 s) (b : SU2 s) :
    pairL e x (TensorProduct.map .id (LinearMap.mulRight R b) t) = pairL e x t * b := by
  induction t with
  | add t u ht hu => simp only [map_add, ht, hu, _root_.add_mul]
  | tmul y a =>
    suffices h : ∀ z : X.carrier ⊗[R] SU2 s,
        TensorProduct.lid R (SU2 s) (TensorProduct.map (e.lin : X.carrier ⊗[R] Y.carrier →ₗ[R] R) (LinearMap.mul' R (SU2 s))
          (TensorProduct.tensorTensorTensorComm R X.carrier (SU2 s) Y.carrier (SU2 s) (z ⊗ₜ (y ⊗ₜ (a * b))))) =
        TensorProduct.lid R (SU2 s) (TensorProduct.map (e.lin : X.carrier ⊗[R] Y.carrier →ₗ[R] R) (LinearMap.mul' R (SU2 s))
          (TensorProduct.tensorTensorTensorComm R X.carrier (SU2 s) Y.carrier (SU2 s) (z ⊗ₜ (y ⊗ₜ a)))) * b from
      h (X.coaction.ρ x)
    intro z
    induction z with
    | add z w hz hw => simp only [TensorProduct.add_tmul, map_add, hz, hw, _root_.add_mul]
    | tmul x' c =>
      change e.lin (x' ⊗ₜ y) • (c * (a * b)) = (e.lin (x' ⊗ₜ y) • (c * a)) * b
      rw [smul_mul_assoc, _root_.mul_assoc]

/-- The pairing is a map of comodules. -/
theorem pairL_coact {X Y : Cat s} (e : X ⊗ Y ⟶ 𝟙_ (Cat s)) (x : X.carrier) (y : Y.carrier) :
    pairL e x (Y.coaction.ρ y) = (e.lin (x ⊗ₜ[R] y) : R) • (1 : SU2 s) := by
  have h : (e.lin (x ⊗ₜ[R] y) : R) ⊗ₜ[R] (1 : SU2 s) = TensorProduct.map (e.lin : X.carrier ⊗[R] Y.carrier →ₗ[R] R) .id
      (TensorProduct.map .id (LinearMap.mul' R (SU2 s)) (TensorProduct.tensorTensorTensorComm R X.carrier (SU2 s)
        Y.carrier (SU2 s) (X.coaction.ρ x ⊗ₜ[R] Y.coaction.ρ y))) := e.covariant (x ⊗ₜ[R] y)
  rw [← LinearMap.comp_apply (TensorProduct.map _ _), ← TensorProduct.map_comp, LinearMap.comp_id, LinearMap.id_comp] at h
  exact (congrArg (TensorProduct.lid R (SU2 s)) h).symm

theorem pairL_coactMul {X Y : Cat s} (e : X ⊗ Y ⟶ 𝟙_ (Cat s)) (x : X.carrier) (t : Y.carrier ⊗[R] SU2 s) :
    pairL e x (coactMul Y t) = TensorProduct.lid R (SU2 s)
      (TensorProduct.map ((e.lin : X.carrier ⊗[R] Y.carrier →ₗ[R] R) ∘ₗ TensorProduct.mk R _ _ x) .id t) := by
  induction t with
  | add t u ht hu => simp only [map_add, ht, hu]
  | tmul y b =>
    have h : coactMul Y (y ⊗ₜ[R] b) = TensorProduct.map .id (LinearMap.mulRight R b) (Y.coaction.ρ y) := by
      change TensorProduct.map .id (LinearMap.mul' R (SU2 s)) (TensorProduct.assoc R Y.carrier (SU2 s) (SU2 s)
        (Y.coaction.ρ y ⊗ₜ[R] b)) = _
      generalize Y.coaction.ρ y = z
      induction z with
      | add z w hz hw => simp only [TensorProduct.add_tmul, map_add, hz, hw]
      | tmul y' c => rfl
    rw [h, pairL_mul, pairL_coact]
    change (e.lin (x ⊗ₜ[R] y) • (1 : SU2 s)) * b = e.lin (x ⊗ₜ[R] y) • b
    rw [smul_mul_assoc, _root_.one_mul]

theorem mul_antipode_apply (b : SU2 s) : LinearMap.mul' R (SU2 s) (TensorProduct.map .id S (Coalgebra.comul (R := R) b)) =
    Coalgebra.counit (R := R) b • (1 : SU2 s) := by
  refine LinearMap.congr_fun (f := LinearMap.mul' R (SU2 s) ∘ₗ TensorProduct.map .id S ∘ₗ Coalgebra.comul)
    (g := (Coalgebra.counit : SU2 s →ₗ[R] R).smulRight (1 : SU2 s)) (ext_corep' fun n C hC i j => ?_) b
  change LinearMap.mul' R (SU2 s) (TensorProduct.map .id S (Coalgebra.comul (R := R) (C i j))) =
    Coalgebra.counit (R := R) (C i j) • (1 : SU2 s)
  rw [comul_corep hC, map_sum, map_sum]
  refine (mul_antipode_corep hC i j).trans ?_
  rw [counit_corep hC, ite_smul, _root_.one_smul, zero_smul]

/-- `y₀ ⊗ y₁ S(y₂) = y ⊗ 1`. -/
theorem coactMul_antipode (Y : Cat s) (y : Y.carrier) :
    coactMul Y (TensorProduct.map .id S (Y.coaction.ρ y)) = y ⊗ₜ[R] (1 : SU2 s) := by
  have h1 : ∀ t : Y.carrier ⊗[R] SU2 s, coactMul Y (TensorProduct.map .id S t) =
      TensorProduct.map .id (LinearMap.mul' R (SU2 s) ∘ₗ TensorProduct.map .id S)
        (TensorProduct.assoc R Y.carrier (SU2 s) (SU2 s) (TensorProduct.map Y.coaction.ρ .id t)) := fun t => by
    induction t with
    | add t u ht hu => simp only [map_add, ht, hu]
    | tmul y b =>
      change TensorProduct.map .id (LinearMap.mul' R (SU2 s)) (TensorProduct.assoc R Y.carrier (SU2 s) (SU2 s)
        (Y.coaction.ρ y ⊗ₜ[R] S b)) = TensorProduct.map .id (LinearMap.mul' R (SU2 s) ∘ₗ TensorProduct.map .id S)
          (TensorProduct.assoc R Y.carrier (SU2 s) (SU2 s) (Y.coaction.ρ y ⊗ₜ[R] b))
      generalize Y.coaction.ρ y = z
      induction z with
      | add z w hz hw => simp only [TensorProduct.add_tmul, map_add, hz, hw]
      | tmul y' c => rfl
  rw [h1, Y.coaction.coassoc]
  have h2 : ∀ t : Y.carrier ⊗[R] SU2 s, TensorProduct.map .id (LinearMap.mul' R (SU2 s) ∘ₗ TensorProduct.map .id S)
      (TensorProduct.map .id Coalgebra.comul t) =
        TensorProduct.rid R Y.carrier (TensorProduct.map .id Coalgebra.counit t) ⊗ₜ[R] (1 : SU2 s) := fun t => by
    induction t with
    | add t u ht hu => simp only [map_add, ht, hu, TensorProduct.add_tmul]
    | tmul y b =>
      change y ⊗ₜ[R] LinearMap.mul' R (SU2 s) (TensorProduct.map .id S (Coalgebra.comul (R := R) b)) =
        (Coalgebra.counit (R := R) b • y) ⊗ₜ[R] (1 : SU2 s)
      rw [mul_antipode_apply, TensorProduct.tmul_smul, TensorProduct.smul_tmul']
  rw [h2, Y.coaction.rid_counit]

/-- **Invariance, one factor at a time**: `e(x₀, y) x₁ = e(x, y₀) S(y₁)`. -/
theorem coact_shift {X Y : Cat s} (e : X ⊗ Y ⟶ 𝟙_ (Cat s)) (x : X.carrier) (y : Y.carrier) :
    pairL e x (y ⊗ₜ[R] (1 : SU2 s)) = S (TensorProduct.lid R (SU2 s)
      (TensorProduct.map ((e.lin : X.carrier ⊗[R] Y.carrier →ₗ[R] R) ∘ₗ TensorProduct.mk R _ _ x) .id (Y.coaction.ρ y))) := by
  rw [← coactMul_antipode, pairL_coactMul]
  generalize Y.coaction.ρ y = z
  induction z with
  | add z w hz hw => simp only [map_add, hz, hw]
  | tmul y' c => exact (map_smul S _ _).symm

theorem act_left {X Y : Cat s} (e : X ⊗ Y ⟶ 𝟙_ (Cat s)) (f : SU2 s →ₗ[R] R) (y : Y.carrier) (z : X.carrier ⊗[R] SU2 s) :
    f (TensorProduct.lid R (SU2 s) (TensorProduct.map (e.lin : X.carrier ⊗[R] Y.carrier →ₗ[R] R) (LinearMap.mul' R (SU2 s))
      (TensorProduct.tensorTensorTensorComm R X.carrier (SU2 s) Y.carrier (SU2 s) (z ⊗ₜ (y ⊗ₜ (1 : SU2 s)))))) =
      e.lin (TensorProduct.rid R _ (TensorProduct.map .id f z) ⊗ₜ[R] y) := by
  induction z with
  | add z w hz hw => simp only [TensorProduct.add_tmul, map_add, hz, hw]
  | tmul x' c =>
    change f ((e.lin (x' ⊗ₜ y) : R) • (c * 1)) = e.lin ((f c • x') ⊗ₜ[R] y)
    rw [_root_.mul_one, map_smul, ← TensorProduct.smul_tmul', map_smul]
    exact mul_comm _ _

theorem act_right {X Y : Cat s} (e : X ⊗ Y ⟶ 𝟙_ (Cat s)) (f : SU2 s →ₗ[R] R) (x : X.carrier) (z : Y.carrier ⊗[R] SU2 s) :
    f (TensorProduct.lid R (SU2 s) (TensorProduct.map ((e.lin : X.carrier ⊗[R] Y.carrier →ₗ[R] R) ∘ₗ
      TensorProduct.mk R _ _ x) .id z)) = e.lin (x ⊗ₜ[R] TensorProduct.rid R _ (TensorProduct.map .id f z)) := by
  induction z with
  | add z w hz hw => simp only [TensorProduct.tmul_add, map_add, hz, hw]
  | tmul y' c =>
    change f ((e.lin (x ⊗ₜ y') : R) • c) = e.lin (x ⊗ₜ[R] (f c • y'))
    rw [map_smul, TensorProduct.tmul_smul, map_smul]
    exact mul_comm _ _

/-- **Time can be moved across every pairing** of comodules of `O_q(SU(2))`. -/
theorem time_moves (s : Rˣ) : QOU.Core.FunctorialModels.TimeMoves (Cat s) := fun {X Y} e =>
  Comod.Hom.ext (TensorProduct.ext' fun x y =>
    (act_left e (thetaF s).lin y (X.coaction.ρ x)).symm.trans ((congrArg (thetaF s).lin (coact_shift e x y)).trans
      ((thetaF_antipode s _).trans (act_right e (thetaF s).lin x (Y.coaction.ρ y)))))

theorem frame_comul (s : Rˣ) (X : Cat s) : (frameU s).app X ≫ aObj s ◁ (frameU s).app X =
    (frameU s).app X ≫ ComonObj.comul (X := aObj s) ▷ X ≫ (α_ (aObj s) (aObj s) X).hom :=
  MathlibExt.BraidedComodule.flipCoaction_coassoc _ (rightCoaction_coassoc s X)

theorem frame_counit (s : Rˣ) (X : Cat s) :
    (frameU s).app X ≫ ComonObj.counit (X := aObj s) ▷ X ≫ (λ_ X).hom = 𝟙 X :=
  MathlibExt.BraidedComodule.flipCoaction_counit _ (rightCoaction_counit s X)

/-- **The comodules of `O_q(SU(2))` are a quantum universe**, over every commutative ring and for every unit `s`. -/
noncomputable def strandUniverse (s : Rˣ) :
    QOU.Core.FunctorialModels.StrandUniverse.{u + 1, u} where
  C := Cat s
  «A» := aObj s
  frame := frameU s
  frame_universal := frame_universal s
  frame_comul := frame_comul s
  frame_counit := frame_counit s
  frame_mul := frame_tensor

theorem mul_section' (s : Rˣ) : ((λ_ (aObj s)).inv ≫ @MonObj.one _ _ _ (aObj s) _ ▷ aObj s) ≫
    QOU.Core.FunctorialModels.aetherMul (𝟭 (Cat s)) (aObj s) = 𝟙 (aObj s) := by
  have h : QOU.Core.FunctorialModels.aetherMul (𝟭 (Cat s)) (aObj s) = @MonObj.mul _ _ _ (aObj s) _ := Category.id_comp _
  rw [h]; exact mul_section

/-- The model of the quantum universe that forgets the coaction. -/
noncomputable def universeModel (s : Rˣ) : QOU.Core.FunctorialModels.UniverseModel.{u + 1, u, u + 1, u, u} R where
  base := strandUniverse s
  D := Cat s
  transcribe := 𝟭 (Cat s)
  transcribeMonoidal := letI i : (𝟭 (Cat s)).Monoidal := inferInstance; i
  fibre := Comod.forget (ofBialgebra R (SU2 s))
  unitEndEquiv := unitEnd
  unitEndEquiv_apply _ := rfl
  differentialForms := Comod.kernelFork _ _ (mul_section' s)
  differentialForms_isLimit := Comod.kernelForkIsLimit _ _ (mul_section' s)

/-- **`R²` is a fundamental strand of degree two**, with volume form `cap`, one turn `s³` and crossing `-s⁻³`. -/
noncomputable def strandV [Nontrivial R] [IsNoetherianRing R]
    (hq : ∀ n : ℕ, 0 < n → IsUnit (((s ^ 2 : Rˣ) : R) ^ n - 1)) :
    MathlibExt.FundamentalStrand (𝟭 (Cat s)) (Comod.forget (ofBialgebra R (SU2 s))) (vObj s) where
  form := .ofSnakes (Y := vObj s) (capC s) (capC_epi s) (Iso.refl _) (cupC s) ⟨snake_left' s, snake_right' s⟩
  turn := s ^ 3
  crossing := -(((s⁻¹ : Rˣ) : R) ^ 3)
  vacuum := MathlibExt.noetherianVacuum_of_degree_two _ rfl le_rfl (Pi.basisFun R (Fin 2))
  antisymmetric :=
    { turn := (twist_vObj s).trans (by rw [Units.val_pow_eq_pow_val]; rfl)
      crossing := by
        intro x hx
        obtain rfl := List.mem_singleton.1 hx
        exact braid_capC s
      normalised := by
        change (- -(((s⁻¹ : Rˣ) : R) ^ 3)) ^ 1 * ((s ^ 3 : Rˣ) : R) = 1
        rw [neg_neg, pow_one, Units.val_pow_eq_pow_val, ← mul_pow, Units.inv_mul, one_pow]
      regular := fun h => absurd h (lt_irrefl 0) }
  chirality := (qouModel hq).two_strand_braiding_sq_ne_id

/-- **The comodules of `O_q(SU(2))` are a quantum observable universe**, with universal frame, over a nonzero Noetherian
ring in which every `qⁿ - 1`, `n > 0`, is a unit, `q = s²`. -/
noncomputable def observableUniverse [Nontrivial R] [IsNoetherianRing R]
    (hq : ∀ n : ℕ, 0 < n → IsUnit (((s ^ 2 : Rˣ) : R) ^ n - 1)) :
    QOU.Core.FunctorialModels.ObservableUniverse.{u + 1, u, u + 1, u, u} R :=
  let M := qouModel hq
  { universeModel s with
    rigid := M.rigid
    time_dual := fun X Y _ => time_moves s _
    integral := haarC (isHaar_haarState hq)
    integral_left := haarC_left _
    integral_right := haarC_right _
    detects := fun a ha => haar_bmul_nondegenerate s hq fun b => ha b
    adjointObj := M.adjointObj
    adjointIncl := M.adjointIncl
    adjoint_mono := M.adjoint_mono
    adjoint_augmented := M.adjoint_augmented
    adjoint_nontrivial := M.adjoint_nontrivial
    adjoint_vanishing := M.adjoint_vanishing
    fundamental := vObj s
    strand := strandV hq
    strand_degree := rfl }

/-- **Every functional on `O_q(SU(2))` obeys the exchange rule**, with or without a Haar integral. -/
theorem every_functional_exchange (s : Rˣ) (f : aObj s ⟶ 𝟙_ (Cat s)) :
    MathlibExt.TimeSymmetric.Exchange (MonObj.mul (X := aObj s) ≫ f) :=
  MathlibExt.UniversalFrame.exchange (frame_universal s) frame_tensor (time_moves s _)

/-- **`O_q(SU(2))` is the aether of its comodules.** Over every commutative ring and for every unit `s`: the frame is
universal and compatible with the coproduct, the counit and the braided product; time can be moved across every pairing; exchanging the factors of
`f(ab)` costs one turn of time for every functional; and so the comodules are a quantum universe with aether `aObj s`, and
with a normalised Haar functional this is the pair `(C, A)` of the model `quModel`. -/
theorem strand_facts (s : Rˣ) :
    MathlibExt.UniversalFrame.Universal (frameU s) ∧
    ((∀ X : Cat s, (frameU s).app X ≫ aObj s ◁ (frameU s).app X =
      (frameU s).app X ≫ ComonObj.comul (X := aObj s) ▷ X ≫ (α_ (aObj s) (aObj s) X).hom) ∧
      ∀ X : Cat s, (frameU s).app X ≫ ComonObj.counit (X := aObj s) ▷ X ≫ (λ_ X).hom = 𝟙 X) ∧
    (∀ X Y : Cat s, (frameU s).app (X ⊗ Y) = ((frameU s).app X ⊗ₘ (frameU s).app Y) ≫
      tensorμ (aObj s) X (aObj s) Y ≫ MonObj.mul (X := aObj s) ▷ (X ⊗ Y)) ∧
    QOU.Core.FunctorialModels.TimeMoves (Cat s) ∧
    (∀ f : aObj s ⟶ 𝟙_ (Cat s), MathlibExt.TimeSymmetric.Exchange (MonObj.mul (X := aObj s) ≫ f)) ∧
    ∀ {h : SU2 s →ₗ[R] R} (hh : IsHaar s h), ((strandUniverse s).toThreeAxiom (haarC hh) (haarC_left hh)
      (hu := by change IsIso (MonObj.one ≫ haarC hh); rw [haarC_one hh]; infer_instance)
      (time_moves s _)).toRingFree = (quModel hh).base :=
  ⟨frame_universal s, ⟨frame_comul s, frame_counit s⟩, frame_tensor, time_moves s, every_functional_exchange s,
    fun _ => rfl⟩

/-- **The comodules of `O_q(SU(2))` form a quantum observable universe.** The observable universe `observableUniverse` has
the comodules as category, the braided form of `O_q(SU(2))` as aether, the Haar state as integral, `R²` as fundamental object,
the volume form `cap` and one turn `s³`. -/
theorem observable_universe [Nontrivial R] [IsNoetherianRing R]
    (hq : ∀ n : ℕ, 0 < n → IsUnit (((s ^ 2 : Rˣ) : R) ^ n - 1)) :
    (observableUniverse hq).toUniverseModel = universeModel s ∧ (observableUniverse hq).fundamental = vObj s ∧
      (observableUniverse hq).integral = haarC (isHaar_haarState hq) ∧
      (observableUniverse hq).strand = strandV hq ∧ (strandV hq).form.topProj = capC s ∧ (strandV hq).turn = s ^ 3 :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **The comodules of `O_q(SU(2))` form a quantum observable universe**: the statement of the paper. The first part is
taken from `comodule_universe`: for every normalised invariant functional the aether is the braided form and the integral is that
functional, and `cap` has the values `1` and `-s²`. The second part is `observable_universe`: with the universal frame, volume form
`cap`, and one turn `s³`; an antiparticle keeps the time of its particle. -/
theorem comodule_universe_full :
    ((∀ (h : SU2 s →ₗ[R] R) (hh : IsHaar s h), (quModel hh).transcribedHopfHaar.obj = aObj s ∧
        (quModel hh).transcribedHopfHaar.haarIntegral = haarC hh) ∧
      ∀ i j : Fin 2, (capC s).lin (bv R i ⊗ₜ[R] bv R j) = capM s i j) ∧
    ∀ [Nontrivial R] [IsNoetherianRing R] (hq : ∀ n : ℕ, 0 < n → IsUnit (((s ^ 2 : Rˣ) : R) ^ n - 1)),
      (observableUniverse hq).toUniverseModel = universeModel s ∧ (observableUniverse hq).fundamental = vObj s ∧
      (observableUniverse hq).integral = haarC (isHaar_haarState hq) ∧
      (observableUniverse hq).strand = strandV hq ∧ (strandV hq).form.topProj = capC s ∧ (strandV hq).turn = s ^ 3 :=
  ⟨⟨comodule_universe.1, comodule_universe.2.2⟩, fun hq => observable_universe hq⟩

end QOU.AlgebraicSubstrate.OqSU2.Transmutation
