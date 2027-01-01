import QOU.MassTheory.MarkovTraceClosedForm
import MassArchimedeanRealisation.WenzlBridgeJimboModel
import MassArchimedeanRealisation.WenzlBridgeRibbonTrace
import QuantumObservableUniverses.CrossingFromLoopValue

/-!
# The closure trace of an aether is Wenzl's Markov trace

LaTeX label: `prop:wenzl-bridge-applicability-qou`

Let `V` be the fundamental object of a two-strand chiral quantum observable universe, `d` its volume form, `c` its coform and
`δ` the value of the loop. If `δ² - 4` is not a zero divisor, the loop value forces the crossing `β = a + a⁻¹ (d ≫ c)`. Then
`a β` satisfies the Hecke relation at `q = a²`. If `δ` is a unit, closing all strands with `c` and `d` and dividing by the value of
the closed identity gives a Markov trace with the parameter `q³ / (q² + 1)`, and there is no other one with that parameter.

The closure is not assumed to be cyclic. `eq_tower_of_markov` compares it with a Markov trace that is known to exist, on the
spanning family `ι(w)`, `ι(w) σ_last ι(t)` of the Hecke algebra; cyclicity is used for the known trace only.

`not_kauffman_of_loop_two` is the reason for the hypothesis on `δ`: the finite model of the existence proposition is chiral, has
`δ = -2`, and its crossing is not a combination of the identity and `d ≫ c`.

-- Ref: [kauffman1987] L. H. Kauffman, State models and the Jones polynomial, Topology 26 (1987) 395–407.
-- Ref: [jones1987] V. F. R. Jones, Ann. of Math. 126 (1987) 335–388, §5.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory
open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion

namespace QOU.MassTheory.WenzlBridgeAether

section Tower

variable {R : Type*} [CommRing R] {q qi : R}
variable {E : ℕ → Type*} [∀ n, Ring (E n)] [∀ n, Algebra R (E n)]

/-- **A Markov trace agrees with every normalised iterated closure.** `ε n` closes the last strand, and `T n` closes all strands.
No cyclicity of `T` is assumed. -/
theorem eq_tower_of_markov {θ δ δi : R} (M : MarkovTraceFamily R q qi (θ * δi))
    (ρ : ∀ n, Hecke R q qi n →ₐ[R] E n) (ι : ∀ n, E n →ₐ[R] E (n + 1))
    (ε : ∀ n, E (n + 1) →ₗ[R] E n) (T : ∀ n, E n →ₗ[R] R)
    (hρι : ∀ n (x : Hecke R q qi n), ρ (n + 1) (heckeIncl R q qi n x) = ι n (ρ n x))
    (hr : ∀ n (a : E n) (y : E (n + 1)), ε n (y * ι n a) = ε n y * a)
    (hl : ∀ n (a : E n) (y : E (n + 1)), ε n (ι n a * y) = a * ε n y)
    (hε1 : ∀ n, ε n 1 = δ • 1) (hεσ : ∀ n, ε n (ρ (n + 1) (σ R q qi (n + 1) (Fin.last n))) = θ • 1)
    (hTε : ∀ n (y : E (n + 1)), T (n + 1) y = T n (ε n y)) (hT0 : T 0 1 = δ) (hδ : δ * δi = 1) :
    ∀ n (x : Hecke R q qi n), M.tr n x = δi ^ (n + 1) * T n (ρ n x) := by
  intro n
  induction n with
  | zero =>
    intro x
    have hx : x ∈ Submodule.span R (Set.range (cosetFam (K := R) (q := q) (qi := qi) 0)) := by
      rw [span_cosetFam_eq_top]; trivial
    induction hx using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨p, rfl⟩ := hy
      show M.tr 0 1 = δi ^ (0 + 1) * T 0 (ρ 0 1)
      rw [M.tr_one, map_one, hT0, zero_add, pow_one, mul_comm, hδ]
    | zero => simp
    | add a b _ _ ha hb => simp only [map_add, ha, hb, mul_add]
    | smul c a _ ha => simp only [map_smul, ha, smul_eq_mul]; ring
  | succ m ih =>
    intro x
    have hx : x ∈ Submodule.span R (Set.range (cosetFam (K := R) (q := q) (qi := qi) (m + 1))) := by
      rw [span_cosetFam_eq_top]; trivial
    induction hx using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨p, rfl⟩ := hy
      rw [cosetFam_succ]
      rcases Nat.eq_zero_or_pos (p.2 : ℕ) with h0 | hp
      · rw [h0, descProd_zero, mul_one, M.tr_incl, ih, hρι, hTε, ← one_mul (ι m _), hr, hε1, smul_mul_assoc, one_mul, map_smul,
          smul_eq_mul]
        linear_combination -(δi ^ (m + 1) * T m (ρ m (cosetFam m p.1))) * hδ
      · obtain ⟨t, ht⟩ := descProd_eq_last_mul_incl (K := R) (q := q) (qi := qi) m (p.2 : ℕ) hp
          (by have := p.2.isLt; omega)
        rw [ht, M.tr_coset, M.tr_cyclic, ih, map_mul (ρ (m + 1)), map_mul (ρ (m + 1)), hρι, hρι, hTε, hl, hr,
          hεσ, smul_mul_assoc, one_mul, mul_smul_comm, map_smul, smul_eq_mul, ← map_mul]
        ring
    | zero => simp
    | add a b _ _ ha hb => simp only [map_add, ha, hb, mul_add]
    | smul c a _ ha => simp only [map_smul, ha, smul_eq_mul]; ring

end Tower

section Closure

variable {R : Type*} [CommRing R] {C : Type*} [Category C] [MonoidalCategory C]

/-- The partial closure of the last strand with a cup `c` and a cap `d`. -/
def closeLast {X : C} (c : 𝟙_ C ⟶ X ⊗ X) (d : X ⊗ X ⟶ 𝟙_ C) {Y : C}
    (f : Y ⊗ X ⟶ Y ⊗ X) : Y ⟶ Y :=
  (ρ_ Y).inv ≫ Y ◁ c ≫ (α_ Y X X).inv ≫ f ▷ X ≫ (α_ Y X X).hom ≫ Y ◁ d ≫ (ρ_ Y).hom

variable {X : C} (c : 𝟙_ C ⟶ X ⊗ X) (d : X ⊗ X ⟶ 𝟙_ C)

theorem closeLast_whisker_comp {Y : C} (a : Y ⟶ Y) (f : Y ⊗ X ⟶ Y ⊗ X) :
    closeLast c d ((a ▷ X) ≫ f) = a ≫ closeLast c d f := by
  simp only [closeLast, comp_whiskerRight, Category.assoc]
  rw [← associator_inv_naturality_left_assoc, whisker_exchange_assoc,
    ← rightUnitor_inv_naturality_assoc]

theorem closeLast_comp_whisker {Y : C} (a : Y ⟶ Y) (f : Y ⊗ X ⟶ Y ⊗ X) :
    closeLast c d (f ≫ (a ▷ X)) = closeLast c d f ≫ a := by
  simp only [closeLast, comp_whiskerRight, Category.assoc]
  rw [associator_naturality_left_assoc, ← whisker_exchange_assoc, rightUnitor_naturality]

/-- Closing the last strand of a cup-cap on the last two strands gives the identity. -/
theorem closeLast_cupCap
    (hl : (λ_ X).inv ≫ c ▷ X ≫ (α_ X X X).hom ≫ X ◁ d ≫ (ρ_ X).hom = 𝟙 X)
    (hr : (ρ_ X).inv ≫ X ◁ c ≫ (α_ X X X).inv ≫ d ▷ X ≫ (λ_ X).hom = 𝟙 X) (Y : C) :
    closeLast c d (Y := Y ⊗ X) ((α_ Y X X).hom ≫ Y ◁ (d ≫ c) ≫ (α_ Y X X).inv) = 𝟙 (Y ⊗ X) := by
  have h : closeLast c d (Y := Y ⊗ X) ((α_ Y X X).hom ≫ Y ◁ (d ≫ c) ≫ (α_ Y X X).inv) =
      Y ◁ (((ρ_ X).inv ≫ X ◁ c ≫ (α_ X X X).inv ≫ d ▷ X ≫ (λ_ X).hom) ≫
        ((λ_ X).inv ≫ c ▷ X ≫ (α_ X X X).hom ≫ X ◁ d ≫ (ρ_ X).hom)) := by
    simp only [closeLast, MonoidalCategory.whiskerLeft_comp, comp_whiskerRight]
    monoidal
  rw [h, hl, hr, Category.comp_id, MonoidalCategory.whiskerLeft_id]

variable [Preadditive C] [MonoidalPreadditive C] [Linear R C] [MonoidalLinear R C]

theorem closeLast_add {Y : C} (f g : Y ⊗ X ⟶ Y ⊗ X) :
    closeLast c d (f + g) = closeLast c d f + closeLast c d g := by
  have h : (f + g) ▷ X = f ▷ X + g ▷ X := MonoidalPreadditive.add_whiskerRight f g
  unfold closeLast
  rw [h]
  simp only [Preadditive.add_comp, Preadditive.comp_add]

theorem closeLast_smul {Y : C} (r : R) (f : Y ⊗ X ⟶ Y ⊗ X) :
    closeLast c d (r • f) = r • closeLast c d f := by
  have h : (r • f) ▷ X = r • f ▷ X := MonoidalLinear.smul_whiskerRight r f X
  unfold closeLast
  rw [h]
  simp only [Linear.smul_comp, Linear.comp_smul]

variable (R) in
/-- The partial closure as a linear map. -/
def closeLastLin (Y : C) : End (Y ⊗ X) →ₗ[R] End Y where
  toFun f := .of (closeLast c d f.asHom)
  map_add' f g := End.ext (closeLast_add c d f.asHom g.asHom)
  map_smul' r f := End.ext (closeLast_smul c d r f.asHom)

theorem closeLast_id {δ : R} (hδ : c ≫ d = δ • 𝟙 (𝟙_ C)) (Y : C) :
    closeLast c d (𝟙 (Y ⊗ X)) = δ • 𝟙 Y := by
  have h : closeLast c d (𝟙 (Y ⊗ X)) = (ρ_ Y).inv ≫ Y ◁ (c ≫ d) ≫ (ρ_ Y).hom := by
    simp [closeLast]
  rw [h, hδ, MonoidalLinear.whiskerLeft_smul]
  simp

/-- Closing the last strand of `a + s (d ≫ c)` on the last two strands gives `a δ + s`. -/
theorem closeLast_kauffman {a s δ : R} (hδ : c ≫ d = δ • 𝟙 (𝟙_ C)) {b : X ⊗ X ⟶ X ⊗ X}
    (hb : b = a • 𝟙 _ + s • (d ≫ c))
    (hl : (λ_ X).inv ≫ c ▷ X ≫ (α_ X X X).hom ≫ X ◁ d ≫ (ρ_ X).hom = 𝟙 X)
    (hr : (ρ_ X).inv ≫ X ◁ c ≫ (α_ X X X).inv ≫ d ▷ X ≫ (λ_ X).hom = 𝟙 X) (Y : C) :
    closeLast c d (Y := Y ⊗ X) ((α_ Y X X).hom ≫ Y ◁ b ≫ (α_ Y X X).inv) =
      (a * δ + s) • 𝟙 (Y ⊗ X) := by
  have h : ((α_ Y X X).hom ≫ Y ◁ b ≫ (α_ Y X X).inv) =
      a • 𝟙 ((Y ⊗ X) ⊗ X) + s • ((α_ Y X X).hom ≫ Y ◁ (d ≫ c) ≫ (α_ Y X X).inv) := by
    rw [hb]
    simp only [MonoidalPreadditive.whiskerLeft_add, MonoidalLinear.whiskerLeft_smul,
      MonoidalCategory.whiskerLeft_id, Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul,
      Category.id_comp, Iso.hom_inv_id]
  rw [h, closeLast_add, closeLast_smul, closeLast_smul, closeLast_id c d hδ, closeLast_cupCap c d hl hr, smul_smul,
    add_smul]

/-- Close all strands of `tpow X (n + 1)`, from the last to the first, and read the scalar with `ev`. -/
def closeAll (ev : (𝟙_ C ⟶ 𝟙_ C) →ₗ[R] R) : (n : ℕ) → End (WenzlBridgeRibbonTrace.tpow X (n + 1)) →ₗ[R] R
  | 0 => ev ∘ₗ ⟨⟨End.asHom, fun _ _ => rfl⟩, fun _ _ => rfl⟩ ∘ₗ closeLastLin R c d (𝟙_ C)
  | n + 1 => closeAll ev n ∘ₗ closeLastLin R c d (WenzlBridgeRibbonTrace.tpow X (n + 1))

omit [MonoidalPreadditive C] [MonoidalLinear R C] [MonoidalCategory C] in
/-- `b = a + a⁻¹ e` with `e² = δ e` and `δ = -(a² + a⁻²)`: then `a b` satisfies the Hecke relation at `q = a²`. -/
theorem kauffman_quadratic {Y : C} {a ai δ : R} (ha : a * ai = 1) (hd : δ = -(a ^ 2 + ai ^ 2)) {e b : Y ⟶ Y}
    (he : e ≫ e = δ • e) (hb : b = a • 𝟙 Y + ai • e) :
    (a • b) ≫ (a • b) = (a ^ 2 - ai ^ 2) • (a • b) + (a ^ 2 * ai ^ 2) • 𝟙 Y := by
  have h : a • b = (a ^ 2) • 𝟙 Y + e := by
    rw [hb, smul_add, smul_smul, smul_smul, ha, one_smul, ← sq]
  rw [h]
  simp only [Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul, Category.id_comp,
    Category.comp_id, he, hd]
  match_scalars
  · ring
  · ring

variable [BraidedCategory C]

/-- **The normalised closure trace of a Kauffman crossing is Wenzl's trace at rank two.** -/
theorem closure_eq_markov {a ai δ δi : R} (hδ : c ≫ d = δ • 𝟙 (𝟙_ C)) (hi : δ * δi = 1) (ha : a * ai = 1)
    (hd : δ = -(a ^ 2 + ai ^ 2)) (hb : (β_ X X).hom = a • 𝟙 _ + ai • (d ≫ c))
    (hl : (λ_ X).inv ≫ c ▷ X ≫ (α_ X X X).hom ≫ X ◁ d ≫ (ρ_ X).hom = 𝟙 X)
    (hr : (ρ_ X).inv ≫ X ◁ c ≫ (α_ X X X).inv ≫ d ▷ X ≫ (λ_ X).hom = 𝟙 X)
    (hβ : (a • (β_ X X).hom) ≫ (a • (β_ X X).hom) =
      (a ^ 2 - ai ^ 2) • (a • (β_ X X).hom) + (a ^ 2 * ai ^ 2) • 𝟙 (X ⊗ X))
    (ev : (𝟙_ C ⟶ 𝟙_ C) →ₗ[R] R) (hev : ev (𝟙 (𝟙_ C)) = 1)
    (M : MarkovTraceFamily R (a ^ 2) (ai ^ 2) (wenzlZR (a ^ 2) 2)) :
    ∀ n (x : Hecke R (a ^ 2) (ai ^ 2) n),
      M.tr n x = δi ^ (n + 1) * closeAll c d ev n (WenzlBridgeRibbonTrace.heckeRepScaled X hβ n x) := by
  have hu : (a ^ 2 * levelBracket 2 ((a ^ 2) ^ 2)) * (-(δi * ai ^ 4)) = 1 := by
    have h : a ^ 2 * (1 + (a ^ 2) ^ 2) * ai ^ 4 = -δ := by
      rw [hd]; linear_combination (a * ai + 1) * (ai ^ 2 + a ^ 2 * (a ^ 2 * ai ^ 2 + 1)) * ha
    rw [levelBracket_two]
    linear_combination hi - δi * h
  have hz : wenzlZR (a ^ 2) 2 = (a * (a * δ + ai)) * δi := by
    have hinv : Ring.inverse (a ^ 2 * levelBracket 2 ((a ^ 2) ^ 2)) = -(δi * ai ^ 4) := by
      have hU : IsUnit (a ^ 2 * levelBracket 2 ((a ^ 2) ^ 2)) := .of_mul_eq_one _ hu
      calc _ = Ring.inverse (a ^ 2 * levelBracket 2 ((a ^ 2) ^ 2)) *
            ((a ^ 2 * levelBracket 2 ((a ^ 2) ^ 2)) * (-(δi * ai ^ 4))) := by rw [hu, mul_one]
        _ = _ := by rw [← mul_assoc, Ring.inverse_mul_cancel _ hU, one_mul]
    rw [wenzlZR, hinv, hd]
    linear_combination (-(a ^ 4 * (a * ai + 1) * (a ^ 2 * ai ^ 2 + 1) * δi) + δi * (a * ai)) * ha
  revert M
  rw [hz]
  intro M
  refine eq_tower_of_markov (E := fun n => End (WenzlBridgeRibbonTrace.tpow X (n + 1))) M
    (WenzlBridgeRibbonTrace.heckeRepScaled X hβ)
    (fun n => WenzlBridgeRibbonTrace.whiskerRightAlgHom R (WenzlBridgeRibbonTrace.tpow X (n + 1)) X)
    (fun n => closeLastLin R c d (WenzlBridgeRibbonTrace.tpow X (n + 1))) (closeAll c d ev)
    (WenzlBridgeRibbonTrace.heckeRepScaled_incl X hβ) ?_ ?_ ?_ ?_ (fun _ _ => rfl) ?_ hi
  · exact fun n f y => End.ext (closeLast_whisker_comp c d f.asHom y.asHom)
  · exact fun n f y => End.ext (closeLast_comp_whisker c d f.asHom y.asHom)
  · exact fun n => End.ext (closeLast_id c d hδ _)
  · intro n
    refine End.ext ?_
    show closeLast c d (WenzlBridgeRibbonTrace.heckeRepScaled X hβ (n + 1) (σ R _ _ (n + 1) (Fin.last n))).asHom = _
    rw [WenzlBridgeRibbonTrace.heckeRepScaled_last]
    refine (closeLast_smul c d a (WenzlBridgeRibbonTrace.cross X (WenzlBridgeRibbonTrace.tpow X n)).asHom).trans ?_
    rw [show closeLast c d (WenzlBridgeRibbonTrace.cross X (WenzlBridgeRibbonTrace.tpow X n)).asHom = (a * δ + ai) • 𝟙 _ from
      closeLast_kauffman c d hδ hb hl hr _, smul_smul]
    rfl
  · show ev (closeLast c d (𝟙 (𝟙_ C ⊗ X))) = δ
    rw [closeLast_id c d hδ, map_smul, hev, smul_eq_mul, mul_one]

end Closure

section Aether

universe v₁ u₁ u

variable {R : Type u} [CommRing R]

/-- The scalar of a closed diagram, read on the fibre of the unit object. -/
def unitScalar {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [Preadditive C] [Linear R C]
    (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] [F.Additive] [F.Linear R] : (𝟙_ C ⟶ 𝟙_ C) →ₗ[R] R where
  toFun g := (Functor.LaxMonoidal.ε F ≫ F.map g ≫ Functor.OplaxMonoidal.η F).hom (1 : R)
  map_add' g h := by
    rw [Functor.map_add, Preadditive.add_comp, Preadditive.comp_add]; rfl
  map_smul' r g := by
    rw [Functor.map_smul, Linear.smul_comp, Linear.comp_smul]; rfl

theorem unitScalar_id {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [Preadditive C] [Linear R C]
    (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] [F.Additive] [F.Linear R] : unitScalar F (𝟙 (𝟙_ C)) = 1 := by
  show (Functor.LaxMonoidal.ε F ≫ F.map (𝟙 _) ≫ Functor.OplaxMonoidal.η F).hom (1 : R) = 1
  rw [CategoryTheory.Functor.map_id, Category.id_comp, Functor.Monoidal.ε_η]
  rfl

variable (Q : QuantumObservableUniverse.{u₁, v₁, u} R)

/-- **The Wenzl bridge in a quantum observable universe.** Let `Q` be two-strand chiral, let the fibre of its fundamental object `V`
be free of finite rank, let `δ² - 4` not be a zero divisor and let `δ` be a unit with inverse `δi`. Then every endomorphism of
`V ⊗ V` is `x + y (d ≫ c)` for exactly one pair `(x, y)`. There is `a` with inverse `ai`, twist `a³` and `β = a + ai (d ≫ c)`,
such that `a β` satisfies the Hecke relation at `q = a²`. There is a Markov trace on the Hecke algebras with the parameter
`q³ / (q² + 1)`, and every such trace is the closure with `d` and `c`, divided by the value `δⁿ⁺¹` of the closed identity. -/
theorem wenzl_bridge_aether (hχ : Q.TwoStrandChiral) {m : ℕ}
    (b : letI := Q.catInst; Module.Basis (Fin m) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (h4 : Q.loopScalar ^ 2 - 4 ∈ nonZeroDivisors R) {δi : R} (hi : Q.loopScalar * δi = 1) :
    letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst; letI := Q.braidedInst
    letI := Q.fibreMonoidal; letI := Q.fibreFaithful; letI := Q.fibreAdditive; letI := Q.fibreLinear
    letI : MonoidalPreadditive Q.C := monoidalPreadditive_of_faithful Q.fibreFunctor
    letI : MonoidalLinear R Q.C := MonoidalLinear.ofFaithful R Q.fibreFunctor
    let d : Q.fundamentalObj ⊗ Q.fundamentalObj ⟶ 𝟙_ Q.C := Q.exteriorSquareProj ≫ Q.volumeIso.hom
    let β := (β_ Q.fundamentalObj Q.fundamentalObj).hom
    (∀ f : Q.fundamentalObj ⊗ Q.fundamentalObj ⟶ Q.fundamentalObj ⊗ Q.fundamentalObj,
        ∃! p : R × R, f = p.1 • 𝟙 _ + p.2 • (d ≫ Q.coform)) ∧
      ∃ a ai : R, a * ai = 1 ∧ Q.twistScalar = a ^ 3 ∧ β = a • 𝟙 _ + ai • (d ≫ Q.coform) ∧
        Nonempty (MarkovTraceFamily R (a ^ 2) (ai ^ 2) (wenzlZR (a ^ 2) 2)) ∧
        ∃ hβ : (a • β) ≫ (a • β) = (a ^ 2 - ai ^ 2) • (a • β) +
            (a ^ 2 * ai ^ 2) • 𝟙 (Q.fundamentalObj ⊗ Q.fundamentalObj),
          ∀ (M : MarkovTraceFamily R (a ^ 2) (ai ^ 2) (wenzlZR (a ^ 2) 2)) (n : ℕ) (x : Hecke R (a ^ 2) (ai ^ 2) n),
            M.tr n x = δi ^ (n + 1) *
              closeAll Q.coform d (unitScalar Q.fibreFunctor) n (WenzlBridgeRibbonTrace.heckeRepScaled Q.fundamentalObj hβ n x) := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst; letI := Q.braidedInst
  letI := Q.fibreMonoidal; letI := Q.fibreFaithful; letI := Q.fibreAdditive; letI := Q.fibreLinear
  haveI : MonoidalPreadditive Q.C := monoidalPreadditive_of_faithful Q.fibreFunctor
  haveI : MonoidalLinear R Q.C := MonoidalLinear.ofFaithful R Q.fibreFunctor
  intro d β
  obtain ⟨⟨⟨a, ai⟩, hb, -⟩, hs, -, hfull⟩ :=
    QOU.QuantumObservableUniverses.crossing_of_quantumObservableUniverse Q hχ b h4
  obtain ⟨ha, hd, ht⟩ := hs a ai hb
  have hE := BridgeALoopValue.cupCap_sq Q
  have hδ : Q.coform ≫ d = Q.loopScalar • 𝟙 (𝟙_ Q.C) :=
    MathlibExt.FibreTorsionFree.eq_loopScalarOf_smul Q.fibreFunctor _
  have hβ : (a • β) ≫ (a • β) = (a ^ 2 - ai ^ 2) • (a • β) + (a ^ 2 * ai ^ 2) • 𝟙 _ :=
    kauffman_quadratic ha hd hE hb
  have hu : IsUnit (levelBracket 2 ((a ^ 2) ^ 2)) := by
    refine .of_mul_eq_one (-(ai ^ 2 * δi)) ?_
    rw [levelBracket_two]
    linear_combination hi - δi * hd + (-(δi * a ^ 2 * (a * ai + 1))) * ha
  have hq : a ^ 2 * ai ^ 2 = 1 := by linear_combination (a * ai + 1) * ha
  obtain ⟨T, -⟩ := ((WenzlBridgeJimboModel.wenzl_bridge_jimbo_model 2 (a ^ 2) (ai ^ 2) hq).1 hu).1
  refine ⟨hfull, a, ai, ha, ht, hb, ⟨T⟩, hβ, fun M n x => ?_⟩
  exact closure_eq_markov Q.coform d hδ hi ha hd hb Q.coform_snake_left Q.coform_snake_right hβ (unitScalar Q.fibreFunctor)
    (unitScalar_id Q.fibreFunctor) M n x

/-- **The hypothesis on the loop value is needed.** Over `ℚ` there is a two-strand chiral universe with loop value `-2`, a unit,
whose crossing is not a combination of the identity and the cup-cap. -/
theorem not_kauffman_of_loop_two :
    ∃ Q : QuantumObservableUniverse.{1, 0, 0} ℚ, Q.TwoStrandChiral ∧ Q.loopScalar = -2 ∧
      ∀ x y : ℚ, ¬ BridgeAHeckePremise.CrossingInSpan Q x y := by
  have hq : (2 : ℚ) * (1 / 2) = 1 := by norm_num
  have hc : IsUnit ((2 : ℚ) - 1 / 2) := by norm_num
  have h6 : IsUnit (6 : ℚ) := by norm_num
  have hg : ∀ k : ℕ, 2 ≤ k → (2 : ℚ) ^ k ≠ 1 := fun k hk =>
    (one_lt_pow₀ (by norm_num) (by omega)).ne'
  exact ⟨_, BridgeAHeckeIndependence.qFaithful_chiral 2 (1 / 2) hq hc h6 hg,
    BridgeALoopValue.qFaithful_loopScalar 2 (1 / 2) hq hc h6 hg, fun x _ h =>
      BridgeAHeckeIndependence.qFaithful_not_heckeCrossing 2 (1 / 2) hq hc h6 hg x
        (BridgeAHeckePremise.heckeCrossing_of_span _ h)⟩

end Aether

end QOU.MassTheory.WenzlBridgeAether
