/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import HeckeTemperleyLieb.MarkovTraceUnique
import MathlibExt.RibbonSelfBraiding

/-!
# The ribbon trace of a Hecke-type braiding is the Markov trace

`prop:wenzl-bridge-ribbon-trace`. Let `C` be an `R`-linear ribbon category and `A` an object of
`C` whose braiding with itself satisfies the Hecke relation
`β_{A,A}² = (q - qi) β_{A,A} + q qi`, whose twist is a scalar `θ` and whose quantum dimension is a
unit scalar `δ`. Then:

1. the braidings on adjacent factors of `A^{⊗(n+1)}` define an algebra map
   `ρₙ : H_n(R, q) → End(A^{⊗(n+1)})` (`heckeRep`), compatible with the tower inclusions;
2. the normalised ribbon trace `x ↦ δ^{-(n+1)} · ev(trR(ρₙ x))` is a normalised Markov trace
   family with parameter `z = θ δ⁻¹`, and it is the only one with that parameter.

Here `ev : End(𝟙) → R` is any `R`-linear map with `ev(𝟙) = 1` (for instance the inverse of
`R ≅ End(𝟙)` when the unit object is simple over a field).

The proof has two parts.  `tower_markov` is pure algebra: a tower of algebras `E n` with a
conditional expectation `ε n : E (n+1) → E n` (the partial trace over the last strand) and a
compatible cyclic trace gives a Markov trace once `ε(1) = δ` and `ε(ρ σ_last) = θ`.  The second part
checks these hypotheses for the ribbon partial trace `ptrR`: the bimodule property is
`ptrR_whiskerRight_comp`, the compatibility is `trR_ptrR`, cyclicity is `trR_comp_comm`, and
`ε(ρ σ_last) = θ` is `ptrR_braiding` (a curl is a twist).  The Hecke action itself uses the
Yang–Baxter equation `yang_baxter'` for the braid relation.

Combined with `prop:wenzl-bridge-jimbo-model` (`wenzl_bridge_jimbo_model`, whose part 1 exhibits a
Markov trace family at Wenzl's parameter `wenzlZR q d`) the uniqueness clause gives: if
`θ δ⁻¹ = wenzlZR q d`, the ribbon trace of `A` is the Jimbo trace and hence Wenzl's trace.

For the fundamental object of a quantum observable universe see `prop:wenzl-bridge-applicability-qou`.

-- Ref: [jones1987] V. F. R. Jones, Ann. of Math. 126 (1987) 335–388, §5 (Markov trace via the
--   conditional expectation of a tower).
-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, Ch. I §1.
-/

set_option autoImplicit false

namespace QOU.MassTheory.WenzlBridgeRibbonTrace

open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion

/-! ## Part 1: a tower with a conditional expectation carries a Markov trace -/

section Tower

variable {R : Type*} [CommRing R] {q qi : R}
variable {E : ℕ → Type*} [∀ n, Ring (E n)] [∀ n, Algebra R (E n)]

/-- The normalised tower trace `x ↦ δi^(n+1) · T_n(ρ_n x)` on `H_n`. -/
noncomputable def towerTrace (ρ : ∀ n, Hecke R q qi n →ₐ[R] E n) (T : ∀ n, E n →ₗ[R] R)
    (δi : R) (n : ℕ) : Hecke R q qi n →ₗ[R] R :=
  δi ^ (n + 1) • (T n ∘ₗ (ρ n).toLinearMap)

/-- **A tower with a conditional expectation gives a Markov trace.** -/
theorem tower_markov (ρ : ∀ n, Hecke R q qi n →ₐ[R] E n) (ι : ∀ n, E n →ₐ[R] E (n + 1))
    (ε : ∀ n, E (n + 1) →ₗ[R] E n) (T : ∀ n, E n →ₗ[R] R) (δ δi θ : R)
    (hρι : ∀ n (x : Hecke R q qi n), ρ (n + 1) (heckeIncl R q qi n x) = ι n (ρ n x))
    (hε : ∀ n (a : E n) (y : E (n + 1)), ε n (y * ι n a) = ε n y * a)
    (hε1 : ∀ n, ε n 1 = δ • 1)
    (hεσ : ∀ n, ε n (ρ (n + 1) (σ R q qi (n + 1) (Fin.last n))) = θ • 1)
    (hTc : ∀ n (a b : E n), T n (a * b) = T n (b * a))
    (hTε : ∀ n (y : E (n + 1)), T (n + 1) y = T n (ε n y))
    (hT0 : T 0 1 = δ) (hδ : δ * δi = 1) :
    ∃ M : MarkovTraceFamily R q qi (θ * δi), M.tr = towerTrace ρ T δi := by
  have hT1 : ∀ n, T n 1 = δ ^ (n + 1) := by
    intro n
    induction n with
    | zero => rw [hT0, zero_add, pow_one]
    | succ n ih => rw [hTε, hε1, map_smul, ih, smul_eq_mul]; ring
  have hTι : ∀ n (a : E n), T (n + 1) (ι n a) = δ * T n a := by
    intro n a
    rw [hTε, ← one_mul (ι n a), hε, hε1, smul_mul_assoc, one_mul, map_smul, smul_eq_mul]
  refine ⟨⟨towerTrace ρ T δi, ?_, ?_, ?_, ?_⟩, rfl⟩
  · intro n
    simp only [towerTrace, LinearMap.smul_apply, LinearMap.comp_apply, AlgHom.toLinearMap_apply,
      map_one, hT1, smul_eq_mul]
    rw [← mul_pow, mul_comm, hδ, one_pow]
  · intro n x y
    simp only [towerTrace, LinearMap.smul_apply, LinearMap.comp_apply, AlgHom.toLinearMap_apply,
      map_mul, smul_eq_mul]
    rw [hTc]
  · intro n x
    simp only [towerTrace, LinearMap.smul_apply, LinearMap.comp_apply, AlgHom.toLinearMap_apply,
      smul_eq_mul]
    rw [hρι, hTι]
    linear_combination (δi ^ (n + 1) * T n (ρ n x)) * hδ
  · intro n x
    simp only [towerTrace, LinearMap.smul_apply, LinearMap.comp_apply, AlgHom.toLinearMap_apply,
      smul_eq_mul]
    rw [map_mul, hρι, hTc, hTε, hε, hεσ, smul_mul_assoc, one_mul, map_smul, smul_eq_mul]
    ring

end Tower

/-! ## Part 2: the ribbon partial trace is such a conditional expectation -/

section Ribbon

open CategoryTheory MonoidalCategory BraidedCategory _root_.MathlibExt
  _root_.MathlibExt.BalancedCategory
  _root_.MathlibExt.RibbonTrace

variable {R : Type*} [CommRing R]
variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] [RightRigidCategory C]
  [RibbonCategory C] [Preadditive C] [MonoidalPreadditive C] [Linear R C] [MonoidalLinear R C]

/-- `tpow A n = ((𝟙 ⊗ A) ⊗ A) ⋯ ⊗ A` with `n` factors `A`. -/
def tpow (A : C) : ℕ → C
  | 0 => 𝟙_ C
  | n + 1 => tpow A n ⊗ A

variable (R) in
/-- Adding a strand on the right, `f ↦ f ▷ Y`, as an algebra map. -/
noncomputable def whiskerRightAlgHom (X Y : C) : End X →ₐ[R] End (X ⊗ Y) where
  toFun f := .of (f.asHom ▷ Y)
  map_one' := End.ext (id_whiskerRight X Y)
  map_mul' f g := End.ext (comp_whiskerRight g.asHom f.asHom Y)
  map_zero' := End.ext MonoidalPreadditive.zero_whiskerRight
  map_add' f g := End.ext (MonoidalPreadditive.add_whiskerRight f.asHom g.asHom)
  commutes' r := by
    refine End.ext ?_
    show (r • 𝟙 X) ▷ Y = r • 𝟙 (X ⊗ Y)
    rw [MonoidalLinear.smul_whiskerRight, id_whiskerRight]

/-- The crossing of the last two strands of `(X ⊗ A) ⊗ A`. -/
noncomputable def cross (A X : C) : End ((X ⊗ A) ⊗ A) :=
  .of ((α_ X A A).hom ≫ X ◁ (β_ A A).hom ≫ (α_ X A A).inv)

/-- The generators: `σ_i` crosses strands `i+1` and `i+2` of `tpow A (n+1)`. -/
noncomputable def gens (A : C) : (n : ℕ) → Fin n → End (tpow A (n + 1))
  | 0 => Fin.elim0
  | n + 1 => Fin.lastCases (cross A (tpow A n)) (fun j => .of ((gens A n j).asHom ▷ A))

set_option backward.isDefEq.respectTransparency false in
omit [RightRigidCategory C] [RibbonCategory C] [Preadditive C] [MonoidalPreadditive C] in
theorem gens_last (A : C) (n : ℕ) : gens A (n + 1) (Fin.last n) = cross A (tpow A n) := by
  simp only [gens, Fin.lastCases_last]

set_option backward.isDefEq.respectTransparency false in
omit [RightRigidCategory C] [RibbonCategory C] [Preadditive C] [MonoidalPreadditive C] in
theorem gens_castSucc (A : C) (n : ℕ) (j : Fin n) :
    gens A (n + 1) j.castSucc = .of ((gens A n j).asHom ▷ A) := by
  simp only [gens, Fin.lastCases_castSucc]

omit [BraidedCategory C] [RightRigidCategory C] [RibbonCategory C] [Preadditive C]
    [MonoidalPreadditive C] in
theorem whisker_mul {X : C} (f g : End X) (Y : C) :
    End.of ((f * g).asHom ▷ Y) = End.of (f.asHom ▷ Y) * End.of (g.asHom ▷ Y) :=
  End.ext (comp_whiskerRight g.asHom f.asHom Y)

omit [BraidedCategory C] [RightRigidCategory C] [RibbonCategory C] in
theorem whiskerRightAlgHom_apply (X Y : C) (f : End X) :
    whiskerRightAlgHom R X Y f = .of (f.asHom ▷ Y) := rfl

omit [RightRigidCategory C] [RibbonCategory C] in
/-- The quadratic relation for one crossing. -/
theorem cross_quadratic (A X : C) {q qi : R}
    (hβ : (β_ A A).hom ≫ (β_ A A).hom = (q - qi) • (β_ A A).hom + (q * qi) • 𝟙 (A ⊗ A)) :
    cross A X * cross A X = (q - qi) • cross A X + (q * qi) • (1 : End ((X ⊗ A) ⊗ A)) := by
  have h : (cross A X * cross A X).asHom = (α_ X A A).hom ≫ X ◁ ((β_ A A).hom ≫ (β_ A A).hom) ≫
      (α_ X A A).inv := by
    simp only [End.mul_asHom, cross, Category.assoc, Iso.inv_hom_id_assoc,
      MonoidalCategory.whiskerLeft_comp]
  refine End.ext ?_
  rw [h, hβ, MonoidalPreadditive.whiskerLeft_add, MonoidalLinear.whiskerLeft_smul,
    MonoidalLinear.whiskerLeft_smul, MonoidalCategory.whiskerLeft_id, Preadditive.add_comp,
    Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul, Linear.smul_comp, Linear.comp_smul,
    Category.id_comp, Iso.hom_inv_id]
  rfl

omit [RightRigidCategory C] [RibbonCategory C] [Preadditive C] [MonoidalPreadditive C] in
/-- The braid relation for two consecutive crossings, from the Yang–Baxter equation. -/
theorem cross_braid (A X : C) :
    ((cross A X).asHom ▷ A) ≫ (cross A (X ⊗ A)).asHom ≫ ((cross A X).asHom ▷ A)
      = (cross A (X ⊗ A)).asHom ≫ ((cross A X).asHom ▷ A) ≫ (cross A (X ⊗ A)).asHom := by
  calc ((cross A X).asHom ▷ A) ≫ (cross A (X ⊗ A)).asHom ≫ ((cross A X).asHom ▷ A)
      = 𝟙 _ ⊗≫ X ◁ ((β_ A A).hom ▷ A ⊗≫ A ◁ (β_ A A).hom ⊗≫ (β_ A A).hom ▷ A) ⊗≫ 𝟙 _ := by
        simp only [cross, comp_whiskerRight]; monoidal
    _ = 𝟙 _ ⊗≫ X ◁ (𝟙 _ ⊗≫ (A ◁ (β_ A A).hom ⊗≫ (β_ A A).hom ▷ A ⊗≫ A ◁ (β_ A A).hom) ⊗≫
          𝟙 _) ⊗≫ 𝟙 _ := by rw [yang_baxter' A A A]
    _ = _ := by simp only [cross, comp_whiskerRight]; monoidal

omit [RightRigidCategory C] [RibbonCategory C] [Preadditive C] [MonoidalPreadditive C] in
/-- Crossings far apart commute. -/
theorem cross_comm (A Y : C) (g : End Y) :
    ((g.asHom ▷ A) ▷ A) ≫ (cross A Y).asHom = (cross A Y).asHom ≫ ((g.asHom ▷ A) ▷ A) := by
  simp only [cross]
  rw [associator_naturality_left_assoc, ← whisker_exchange_assoc,
    associator_inv_naturality_left]
  simp only [Category.assoc]

omit [RightRigidCategory C] [RibbonCategory C] in
theorem gens_quadratic (A : C) {q qi : R}
    (hβ : (β_ A A).hom ≫ (β_ A A).hom = (q - qi) • (β_ A A).hom + (q * qi) • 𝟙 (A ⊗ A)) :
    ∀ n (i : Fin n), gens A n i * gens A n i = (q - qi) • gens A n i + (q * qi) • 1 := by
  intro n
  induction n with
  | zero => exact fun i => i.elim0
  | succ n ih =>
    intro i
    induction i using Fin.lastCases with
    | last => rw [gens_last]; exact cross_quadratic A (tpow A n) hβ
    | cast j =>
      have h := congrArg (whiskerRightAlgHom R (tpow A (n + 1)) A) (ih j)
      rw [map_mul, map_add, map_smul, map_smul, map_one] at h
      rw [gens_castSucc]
      exact h

omit [RightRigidCategory C] [RibbonCategory C] [Preadditive C] [MonoidalPreadditive C] in
theorem gens_braid (A : C) :
    ∀ n (i : Fin n) (hi : (i : ℕ) + 1 < n),
      gens A n i * gens A n ⟨(i : ℕ) + 1, hi⟩ * gens A n i
        = gens A n ⟨(i : ℕ) + 1, hi⟩ * gens A n i * gens A n ⟨(i : ℕ) + 1, hi⟩ := by
  intro n
  induction n with
  | zero => exact fun i => i.elim0
  | succ n ih =>
    intro i hi
    by_cases h : (i : ℕ) + 1 < n
    · -- both generators come from the previous level
      obtain ⟨j, rfl⟩ : ∃ j : Fin n, i = j.castSucc := ⟨⟨i, by omega⟩, Fin.ext rfl⟩
      have h' : (j : ℕ) + 1 < n := by simpa using h
      have e2 : (⟨(j.castSucc : ℕ) + 1, hi⟩ : Fin (n + 1)) = (⟨(j : ℕ) + 1, h'⟩ : Fin n).castSucc :=
        Fin.ext rfl
      have hb := congrArg (fun x => End.of (x.asHom ▷ A)) (ih j h')
      rw [whisker_mul, whisker_mul, whisker_mul, whisker_mul] at hb
      rw [e2, gens_castSucc, gens_castSucc]
      exact hb
    · -- the new last crossing with the one before it
      push_neg at h
      cases n with
      | zero => omega
      | succ m =>
        obtain rfl : i = (Fin.last m).castSucc := Fin.ext (by simp; omega)
        have e2 : (⟨((Fin.last m).castSucc : ℕ) + 1, hi⟩ : Fin (m + 2)) = Fin.last (m + 1) :=
          Fin.ext (by simp)
        rw [e2, gens_castSucc, gens_last, gens_last]
        refine End.ext ?_
        simp only [End.mul_asHom]
        exact cross_braid A (tpow A m)

omit [RightRigidCategory C] [RibbonCategory C] [Preadditive C] [MonoidalPreadditive C] in
theorem gens_comm (A : C) :
    ∀ n (i j : Fin n), (j : ℕ) + 2 ≤ (i : ℕ) → gens A n i * gens A n j = gens A n j * gens A n i := by
  intro n
  induction n with
  | zero => exact fun i => i.elim0
  | succ n ih =>
    intro i j hij
    induction i using Fin.lastCases with
    | last =>
      simp only [Fin.val_last] at hij
      cases n with
      | zero => omega
      | succ m =>
        obtain ⟨j, rfl⟩ : ∃ j' : Fin m, j = j'.castSucc.castSucc :=
          ⟨⟨j, by simp at hij; omega⟩, Fin.ext rfl⟩
        rw [gens_castSucc, gens_castSucc, gens_last]
        refine End.ext ?_
        simp only [End.mul_asHom]
        exact cross_comm A (tpow A (m + 1)) (gens A m j)
    | cast i =>
      simp only [Fin.coe_castSucc] at hij
      obtain ⟨j, rfl⟩ : ∃ j' : Fin n, j = j'.castSucc := ⟨⟨j, by omega⟩, Fin.ext rfl⟩
      have hc := congrArg (fun x => End.of (x.asHom ▷ A)) (ih i j (by simpa using hij))
      rw [whisker_mul, whisker_mul] at hc
      rw [gens_castSucc, gens_castSucc]
      exact hc

/-- **The Hecke action of a Hecke-type braiding** on `tpow A (n+1)`. -/
noncomputable def heckeRep (A : C) {q qi : R}
    (hβ : (β_ A A).hom ≫ (β_ A A).hom = (q - qi) • (β_ A A).hom + (q * qi) • 𝟙 (A ⊗ A))
    (n : ℕ) : Hecke R q qi n →ₐ[R] End (tpow A (n + 1)) :=
  Hecke.lift R q qi n (gens A n) (gens_quadratic A hβ n) (gens_braid A n) (gens_comm A n)

set_option backward.isDefEq.respectTransparency false in
omit [RightRigidCategory C] [RibbonCategory C] in
theorem heckeRep_incl (A : C) {q qi : R}
    (hβ : (β_ A A).hom ≫ (β_ A A).hom = (q - qi) • (β_ A A).hom + (q * qi) • 𝟙 (A ⊗ A))
    (n : ℕ) (x : Hecke R q qi n) :
    heckeRep A hβ (n + 1) (heckeIncl R q qi n x)
      = whiskerRightAlgHom R (tpow A (n + 1)) A (heckeRep A hβ n x) := by
  have h : (heckeRep A hβ (n + 1)).comp (heckeIncl R q qi n)
      = (whiskerRightAlgHom R (tpow A (n + 1)) A).comp (heckeRep A hβ n) := by
    apply Hecke.hom_ext
    intro i
    show heckeRep A hβ (n + 1) (heckeIncl R q qi n (σ R q qi n i))
      = whiskerRightAlgHom R (tpow A (n + 1)) A (heckeRep A hβ n (σ R q qi n i))
    rw [heckeIncl_σ, whiskerRightAlgHom_apply]
    simp only [heckeRep, Hecke.lift_σ, gens_castSucc]
  exact AlgHom.congr_fun h x

set_option backward.isDefEq.respectTransparency false in
omit [RightRigidCategory C] [RibbonCategory C] in
theorem heckeRep_last (A : C) {q qi : R}
    (hβ : (β_ A A).hom ≫ (β_ A A).hom = (q - qi) • (β_ A A).hom + (q * qi) • 𝟙 (A ⊗ A))
    (n : ℕ) : heckeRep A hβ (n + 1) (σ R q qi (n + 1) (Fin.last n)) = cross A (tpow A n) := by
  simp only [heckeRep, Hecke.lift_σ, gens_last]

omit [Preadditive C] [MonoidalPreadditive C] in
/-- Closing the last strand of a crossing on `(X ⊗ A) ⊗ A` gives the twist on the middle strand. -/
theorem ptrR_cross (A X : C) : ptrR (cross A X).asHom = X ◁ twist A := by
  rw [← ptrR_braiding A]
  simp only [cross, ptrR]
  monoidal

/-- A closed strand of dimension `δ` is the scalar `δ`. -/
theorem ptrR_id_smul (X A : C) {δ : R} (hd : dimR A = δ • 𝟙 (𝟙_ C)) :
    ptrR (𝟙 (X ⊗ A)) = δ • 𝟙 X := by
  rw [ptrR_id, hd, MonoidalLinear.whiskerLeft_smul]
  simp only [monoidalComp, Linear.smul_comp, Linear.comp_smul]
  congr 1
  monoidal

/-- The ribbon trace is `R`-linear. -/
theorem trR_smul {X : C} (r : R) (f : X ⟶ X) : trR (r • f) = r • trR f := by
  simp only [trR, Linear.smul_comp, Linear.comp_smul, MonoidalLinear.smul_whiskerRight]

/-- The ribbon trace as an `R`-linear map. -/
noncomputable def trRLin (X : C) : End X →ₗ[R] (𝟙_ C ⟶ 𝟙_ C) where
  toFun f := trR f.asHom
  map_add' f g := trR_add f.asHom g.asHom
  map_smul' r f := trR_smul r f.asHom

/-- The partial trace over the last strand as an `R`-linear map. -/
noncomputable def ptrRLin (X A : C) : End (X ⊗ A) →ₗ[R] End X where
  toFun f := .of (ptrR f.asHom)
  map_add' f g := End.ext (ptrR_add f.asHom g.asHom)
  map_smul' r f := End.ext (ptrR_smul r f.asHom)

/-- **The normalised ribbon trace of a Hecke-type braiding is the Markov trace.**

set_option backward.isDefEq.respectTransparency false in
For an object `A` of an `R`-linear ribbon category whose self-braiding satisfies the Hecke relation,
whose twist is `θ` and whose quantum dimension is a unit `δ` (inverse `δi`), the normalised ribbon
trace `x ↦ δi^(n+1) · ev(trR(ρₙ x))` is a normalised Markov trace family on the Hecke tower with
parameter `θ δi`, and every normalised Markov trace family with that parameter equals it. -/
theorem wenzl_bridge_ribbon_trace (A : C) {q qi θ δ δi : R}
    (hβ : (β_ A A).hom ≫ (β_ A A).hom = (q - qi) • (β_ A A).hom + (q * qi) • 𝟙 (A ⊗ A))
    (hθ : twist A = θ • 𝟙 A) (hd : dimR A = δ • 𝟙 (𝟙_ C)) (hδ : δ * δi = 1)
    (ev : (𝟙_ C ⟶ 𝟙_ C) →ₗ[R] R) (hev : ev (𝟙 (𝟙_ C)) = 1) :
    (∃ M : MarkovTraceFamily R q qi (θ * δi),
        ∀ n (x : Hecke R q qi n), M.tr n x = δi ^ (n + 1) * ev (trR (heckeRep A hβ n x).asHom)) ∧
      ∀ M : MarkovTraceFamily R q qi (θ * δi),
        ∀ n (x : Hecke R q qi n), M.tr n x = δi ^ (n + 1) * ev (trR (heckeRep A hβ n x).asHom) := by
  have hex : ∃ M : MarkovTraceFamily R q qi (θ * δi),
      M.tr = towerTrace (heckeRep A hβ) (fun n => ev ∘ₗ trRLin (tpow A (n + 1))) δi := by
    refine tower_markov (E := fun n => End (tpow A (n + 1))) (heckeRep A hβ)
      (fun n => whiskerRightAlgHom R (tpow A (n + 1)) A) (fun n => ptrRLin (tpow A (n + 1)) A)
      (fun n => ev ∘ₗ trRLin (tpow A (n + 1))) δ δi θ (heckeRep_incl A hβ) ?_ ?_ ?_ ?_ ?_ ?_ hδ
    · intro n a y
      exact End.ext (ptrR_whiskerRight_comp a.asHom y.asHom)
    · intro n
      exact End.ext (ptrR_id_smul (tpow A (n + 1)) A hd)
    · intro n
      refine End.ext ?_
      show ptrR (heckeRep A hβ (n + 1) (σ R q qi (n + 1) (Fin.last n))).asHom = θ • 𝟙 _
      rw [heckeRep_last]
      refine (ptrR_cross A (tpow A n)).trans ?_
      rw [hθ, MonoidalLinear.whiskerLeft_smul,
        MonoidalCategory.whiskerLeft_id]
      rfl
    · intro n a b
      show ev (trR (b.asHom ≫ a.asHom)) = ev (trR (a.asHom ≫ b.asHom))
      rw [trR_comp_comm]
    · intro n y
      show ev (trR y.asHom) = ev (trR (ptrR y.asHom))
      exact congrArg ev (trR_ptrR y.asHom).symm
    · show ev (trR (𝟙 (𝟙_ C ⊗ A))) = δ
      rw [← trR_ptrR, ptrR_id_smul (𝟙_ C) A hd, trR_smul, ← dimR, dimR_tensorUnit, map_smul,
        hev, smul_eq_mul, mul_one]
  obtain ⟨M, hM⟩ := hex
  have hval : ∀ n (x : Hecke R q qi n), M.tr n x = δi ^ (n + 1) * ev (trR (heckeRep A hβ n x).asHom) := by
    intro n x
    rw [hM]
    rfl
  exact ⟨⟨M, hval⟩, fun M' n x => (markovTrace_unique M' M n x).trans (hval n x)⟩

/-! ## Part 3: a braiding that is Hecke after a scalar rescaling

The Kauffman normalisation of a self-dual rank-two object makes `β_{A,A}` a scalar multiple of a
Hecke generator, not a Hecke generator (`QOU.BraidsAndKnots.KauffmanTLReduction`). The rescaled
crossings `c • σ_i` still satisfy the braid and far-commutation relations, so the argument above
goes through with Markov parameter `c θ δ⁻¹`. -/

omit [RightRigidCategory C] [RibbonCategory C] in
/-- The quadratic relation for one rescaled crossing. -/
theorem cross_quadratic_scaled (A X : C) {c q qi : R}
    (hβ : (c • (β_ A A).hom) ≫ (c • (β_ A A).hom)
      = (q - qi) • (c • (β_ A A).hom) + (q * qi) • 𝟙 (A ⊗ A)) :
    (c • cross A X) * (c • cross A X)
      = (q - qi) • (c • cross A X) + (q * qi) • (1 : End ((X ⊗ A) ⊗ A)) := by
  have h0 : (cross A X * cross A X).asHom = (α_ X A A).hom ≫ X ◁ ((β_ A A).hom ≫ (β_ A A).hom) ≫
      (α_ X A A).inv := by
    simp only [End.mul_asHom, cross, Category.assoc, Iso.inv_hom_id_assoc,
      MonoidalCategory.whiskerLeft_comp]
  have hβ2 : (c * c) • ((β_ A A).hom ≫ (β_ A A).hom)
      = (q - qi) • (c • (β_ A A).hom) + (q * qi) • 𝟙 (A ⊗ A) := by
    rw [← hβ, Linear.smul_comp, Linear.comp_smul, smul_smul]
  have h : ((c • cross A X) * (c • cross A X)).asHom = (α_ X A A).hom ≫
      X ◁ ((c * c) • ((β_ A A).hom ≫ (β_ A A).hom)) ≫ (α_ X A A).inv := by
    rw [smul_mul_smul_comm, End.smul_asHom, h0, MonoidalLinear.whiskerLeft_smul, Linear.smul_comp,
      Linear.comp_smul]
  refine End.ext ?_
  rw [h, hβ2, MonoidalPreadditive.whiskerLeft_add, MonoidalLinear.whiskerLeft_smul,
    MonoidalLinear.whiskerLeft_smul, MonoidalLinear.whiskerLeft_smul,
    MonoidalCategory.whiskerLeft_id, Preadditive.add_comp,
    Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul, Linear.smul_comp, Linear.comp_smul,
    Linear.smul_comp, Linear.comp_smul, Category.id_comp, Iso.hom_inv_id]
  rfl

omit [RightRigidCategory C] [RibbonCategory C] in
theorem gens_quadratic_scaled (A : C) {c q qi : R}
    (hβ : (c • (β_ A A).hom) ≫ (c • (β_ A A).hom)
      = (q - qi) • (c • (β_ A A).hom) + (q * qi) • 𝟙 (A ⊗ A)) :
    ∀ n (i : Fin n), (c • gens A n i) * (c • gens A n i)
      = (q - qi) • (c • gens A n i) + (q * qi) • 1 := by
  intro n
  induction n with
  | zero => exact fun i => i.elim0
  | succ n ih =>
    intro i
    induction i using Fin.lastCases with
    | last => rw [gens_last]; exact cross_quadratic_scaled A (tpow A n) hβ
    | cast j =>
      have h := congrArg (whiskerRightAlgHom R (tpow A (n + 1)) A) (ih j)
      simp only [map_mul, map_add, map_smul, map_one] at h
      rw [gens_castSucc]
      exact h

omit [RightRigidCategory C] [RibbonCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem gens_braid_scaled (A : C) (c : R) :
    ∀ n (i : Fin n) (hi : (i : ℕ) + 1 < n),
      (c • gens A n i) * (c • gens A n ⟨(i : ℕ) + 1, hi⟩) * (c • gens A n i)
        = (c • gens A n ⟨(i : ℕ) + 1, hi⟩) * (c • gens A n i)
          * (c • gens A n ⟨(i : ℕ) + 1, hi⟩) := by
  intro n i hi
  simp only [smul_mul_smul_comm, gens_braid A n i hi]

omit [RightRigidCategory C] [RibbonCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem gens_comm_scaled (A : C) (c : R) :
    ∀ n (i j : Fin n), (j : ℕ) + 2 ≤ (i : ℕ) →
      (c • gens A n i) * (c • gens A n j) = (c • gens A n j) * (c • gens A n i) := by
  intro n i j hij
  simp only [smul_mul_smul_comm, gens_comm A n i j hij]

/-- **The Hecke action of a rescaled Hecke-type braiding** on `tpow A (n+1)`. -/
noncomputable def heckeRepScaled (A : C) {c q qi : R}
    (hβ : (c • (β_ A A).hom) ≫ (c • (β_ A A).hom)
      = (q - qi) • (c • (β_ A A).hom) + (q * qi) • 𝟙 (A ⊗ A))
    (n : ℕ) : Hecke R q qi n →ₐ[R] End (tpow A (n + 1)) :=
  Hecke.lift R q qi n (fun i => c • gens A n i) (gens_quadratic_scaled A hβ n)
    (gens_braid_scaled A c n) (gens_comm_scaled A c n)

set_option backward.isDefEq.respectTransparency false in
omit [RightRigidCategory C] [RibbonCategory C] in
theorem heckeRepScaled_incl (A : C) {c q qi : R}
    (hβ : (c • (β_ A A).hom) ≫ (c • (β_ A A).hom)
      = (q - qi) • (c • (β_ A A).hom) + (q * qi) • 𝟙 (A ⊗ A))
    (n : ℕ) (x : Hecke R q qi n) :
    heckeRepScaled A hβ (n + 1) (heckeIncl R q qi n x)
      = whiskerRightAlgHom R (tpow A (n + 1)) A (heckeRepScaled A hβ n x) := by
  have h : (heckeRepScaled A hβ (n + 1)).comp (heckeIncl R q qi n)
      = (whiskerRightAlgHom R (tpow A (n + 1)) A).comp (heckeRepScaled A hβ n) := by
    apply Hecke.hom_ext
    intro i
    show heckeRepScaled A hβ (n + 1) (heckeIncl R q qi n (σ R q qi n i))
      = whiskerRightAlgHom R (tpow A (n + 1)) A (heckeRepScaled A hβ n (σ R q qi n i))
    rw [heckeIncl_σ]
    simp only [heckeRepScaled, Hecke.lift_σ, map_smul, gens_castSucc, whiskerRightAlgHom_apply]
  exact AlgHom.congr_fun h x

set_option backward.isDefEq.respectTransparency false in
omit [RightRigidCategory C] [RibbonCategory C] in
theorem heckeRepScaled_last (A : C) {c q qi : R}
    (hβ : (c • (β_ A A).hom) ≫ (c • (β_ A A).hom)
      = (q - qi) • (c • (β_ A A).hom) + (q * qi) • 𝟙 (A ⊗ A))
    (n : ℕ) : heckeRepScaled A hβ (n + 1) (σ R q qi (n + 1) (Fin.last n))
      = c • cross A (tpow A n) := by
  simp only [heckeRepScaled, Hecke.lift_σ, gens_last]

/-- **The normalised ribbon trace of a rescaled Hecke-type braiding is the Markov trace.**

set_option backward.isDefEq.respectTransparency false in
As `wenzl_bridge_ribbon_trace`, but only `c • β_{A,A}` is assumed to satisfy the Hecke relation;
the Markov parameter becomes `c θ δ⁻¹`. -/
theorem wenzl_bridge_ribbon_trace_scaled (A : C) {c q qi θ δ δi : R}
    (hβ : (c • (β_ A A).hom) ≫ (c • (β_ A A).hom)
      = (q - qi) • (c • (β_ A A).hom) + (q * qi) • 𝟙 (A ⊗ A))
    (hθ : twist A = θ • 𝟙 A) (hd : dimR A = δ • 𝟙 (𝟙_ C)) (hδ : δ * δi = 1)
    (ev : (𝟙_ C ⟶ 𝟙_ C) →ₗ[R] R) (hev : ev (𝟙 (𝟙_ C)) = 1) :
    (∃ M : MarkovTraceFamily R q qi (c * θ * δi),
        ∀ n (x : Hecke R q qi n),
          M.tr n x = δi ^ (n + 1) * ev (trR (heckeRepScaled A hβ n x).asHom)) ∧
      ∀ M : MarkovTraceFamily R q qi (c * θ * δi),
        ∀ n (x : Hecke R q qi n),
          M.tr n x = δi ^ (n + 1) * ev (trR (heckeRepScaled A hβ n x).asHom) := by
  have hex : ∃ M : MarkovTraceFamily R q qi (c * θ * δi),
      M.tr = towerTrace (heckeRepScaled A hβ) (fun n => ev ∘ₗ trRLin (tpow A (n + 1))) δi := by
    refine tower_markov (E := fun n => End (tpow A (n + 1))) (heckeRepScaled A hβ)
      (fun n => whiskerRightAlgHom R (tpow A (n + 1)) A) (fun n => ptrRLin (tpow A (n + 1)) A)
      (fun n => ev ∘ₗ trRLin (tpow A (n + 1))) δ δi (c * θ) (heckeRepScaled_incl A hβ)
      ?_ ?_ ?_ ?_ ?_ ?_ hδ
    · intro n a y
      exact End.ext (ptrR_whiskerRight_comp a.asHom y.asHom)
    · intro n
      exact End.ext (ptrR_id_smul (tpow A (n + 1)) A hd)
    · intro n
      refine End.ext ?_
      show ptrR (heckeRepScaled A hβ (n + 1) (σ R q qi (n + 1) (Fin.last n))).asHom = (c * θ) • 𝟙 _
      rw [heckeRepScaled_last]
      refine ((ptrR_smul c (cross A (tpow A n)).asHom).trans
        (congrArg (c • ·) (ptrR_cross A (tpow A n)))).trans ?_
      beta_reduce
      rw [hθ, MonoidalLinear.whiskerLeft_smul,
        MonoidalCategory.whiskerLeft_id, smul_smul]
      rfl
    · intro n a b
      show ev (trR (b.asHom ≫ a.asHom)) = ev (trR (a.asHom ≫ b.asHom))
      rw [trR_comp_comm]
    · intro n y
      show ev (trR y.asHom) = ev (trR (ptrR y.asHom))
      exact congrArg ev (trR_ptrR y.asHom).symm
    · show ev (trR (𝟙 (𝟙_ C ⊗ A))) = δ
      rw [← trR_ptrR, ptrR_id_smul (𝟙_ C) A hd, trR_smul, ← dimR, dimR_tensorUnit, map_smul,
        hev, smul_eq_mul, mul_one]
  obtain ⟨M, hM⟩ := hex
  have hval : ∀ n (x : Hecke R q qi n),
      M.tr n x = δi ^ (n + 1) * ev (trR (heckeRepScaled A hβ n x).asHom) := by
    intro n x
    rw [hM]
    rfl
  exact ⟨⟨M, hval⟩, fun M' n x => (markovTrace_unique M' M n x).trans (hval n x)⟩

end Ribbon

end QOU.MassTheory.WenzlBridgeRibbonTrace
