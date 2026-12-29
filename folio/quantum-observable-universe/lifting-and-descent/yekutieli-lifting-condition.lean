import Mathlib.Algebra.Group.Basic
import MathlibExt.CentralExtensionH2
import MathlibExt.StackGerbeCentralExtensionTheorem417

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false


/-!
# QOU.YekutieliLiftingCondition — Lifting condition for gerbe extensions

A rigid monoidal category 𝒞 satisfies the Yekutieli lifting condition
if every gerbe object can be lifted, with obstruction classified by
a single cohomology class κ ∈ H²(𝒮, ℬ).

The obstruction space is an abelian group (typically a cohomology group),
and vanishing of the obstruction is necessary and sufficient for the lift.

## References

- [yekutieli2010] Central Extensions of Gerbes, §3
- [leitner2026] §3
-/

namespace QOU

/-- The Yekutieli lifting condition for a category with gerbe structure.

    Given a central extension of gerbes
      1 → ℬ → 𝔊' → 𝔊 → 1
    banded by an abelian sheaf ℬ on a site 𝒮, each object x ∈ Ob(𝔊)
    has an obstruction class κ(x) ∈ H²(𝒮, ℬ), and x admits a lift
    to 𝔊' if and only if κ(x) = 0.

    LaTeX: `\label{def:yekutieli-lifting-condition}` -/
-- Ref: [yekutieli2010] §3, [leitner2026] §3
structure YekutieliLiftingCondition where
  /-- The obstruction space (representing H²(𝒮, ℬ)). -/
  ObstructionSpace : Type*
  /-- The obstruction space is an additive commutative group. -/
  [addCommGroup : AddCommGroup ObstructionSpace]
  /-- The obstruction map: each object (indexed by ℕ for the tower)
      gets an obstruction class in H²(𝒮, ℬ). -/
  obstruction : ℕ → ObstructionSpace
  /-- The type of lifts at level n. -/
  LiftType : ℕ → Type*
  /-- The lifting exists when the obstruction vanishes. -/
  lift_of_zero : ∀ n, obstruction n = 0 → Nonempty (LiftType n)
  /-- Non-zero obstruction prevents lifting. -/
  no_lift_of_nonzero : ∀ n, obstruction n ≠ 0 → IsEmpty (LiftType n)

attribute [instance] YekutieliLiftingCondition.addCommGroup

/-- An object lifts iff its obstruction is zero (the iff formulation).
    Combines lift_of_zero and no_lift_of_nonzero. -/
theorem YekutieliLiftingCondition.lift_iff
    (ylc : YekutieliLiftingCondition)
    (n : ℕ) :
    (ylc.obstruction n = 0) ↔ Nonempty (ylc.LiftType n) := by
  constructor
  · exact ylc.lift_of_zero n
  · intro ⟨_⟩
    by_contra h
    exact (ylc.no_lift_of_nonzero n h).elim ‹_›

/-! ### The condition is satisfied by central group extensions (derived)

The two fields `lift_of_zero` and `no_lift_of_nonzero` are the content of the
definition. The construction below shows they are **satisfiable by derived
theorems, not by assumption**: for any tower of central group extensions
`1 → Aₙ → Eₙ → Gₙ → 1` and homomorphisms `φₙ : Hₙ →* Gₙ`, both fields are
discharged by `CentralExtension.obstructionClass_eq_one_iff`. The
obstruction space is `∏ₙ H²(Hₙ, Aₙ)` (written additively), and level `n`
places its class `κ(φₙ)` in the `n`-th factor.

This is the group-level (single-object groupoid) case of Yekutieli Thm 4.17;
the gerbe-level case over a site is the subject of bean `qou-533l`, tiers
T3–T4. -/

open _root_.CentralExtension in
/-- **Derived instance** of `def:yekutieli-lifting-condition` for a tower of
central group extensions. No field is assumed: each is proved from the
class-form lifting criterion. -/
noncomputable def YekutieliLiftingCondition.ofCentralExtensions
    {A E G H : ℕ → Type*} [∀ n, CommGroup (A n)] [∀ n, Group (E n)]
    [∀ n, Group (G n)] [∀ n, Group (H n)]
    (S : ∀ n, GroupExtension (A n) (E n) (G n))
    (hcen : ∀ n (a : A n) (e : E n), (S n).inl a * e = e * (S n).inl a)
    (σ : ∀ n, (S n).Section) (φ : ∀ n, H n →* G n) :
    YekutieliLiftingCondition where
  ObstructionSpace := ∀ n, Additive (H2 (H n) (A n))
  obstruction n := Pi.single n (Additive.ofMul (obstructionClass (hcen n) (σ n) (φ n)))
  LiftType n := {ψ : H n →* E n // (S n).rightHom.comp ψ = φ n}
  lift_of_zero n h := by
    have h' : obstructionClass (hcen n) (σ n) (φ n) = 1 := by
      simpa using congrFun h n
    obtain ⟨ψ, hψ⟩ := (obstructionClass_eq_one_iff (hcen n) (σ n) (φ n)).mp h'
    exact ⟨⟨ψ, hψ⟩⟩
  no_lift_of_nonzero n h := by
    refine ⟨fun ⟨ψ, hψ⟩ => h ?_⟩
    have h1 := (obstructionClass_eq_one_iff (hcen n) (σ n) (φ n)).mpr ⟨ψ, hψ⟩
    rw [h1]
    simp

/-! ### The condition is satisfied by stack-level central extensions of gerbes (`qou-533l` T3–T4)

Generalizing `ofCentralExtensions` from single-object groupoids to arbitrary Grothendieck sites
`(Cₙ, Jₙ)`, `ofAbelianBandedGerbeTower` and `ofSiteTorsorGerbeTower` discharge both
`lift_of_zero` and `no_lift_of_nonzero` from stack-level Yekutieli Theorem 4.17
(`MathlibExt.StackGerbeCentralExtensionTheorem417`), with the obstruction class living in the
genuine commutative group `∏ₙ Ȟ²(Uₙ, 𝒜ₙ)`. Perpetual non-vanishing across a jet-prolongation
tower is **not** assumed (`qou-lx8f` stays conditional per the 2026-11-15/2026-11-27 rulings). -/

section StackGerbeTower

universe w' w v u

open CategoryTheory Opposite
open _root_.CentralExtension
open _root_.CentralExtension.CechGerbe
open StackGerbe
open MathlibExt.GerbeCentralExtensionAndCocycleComparison
open MathlibExt.StackGerbeCentralExtensionTheorem417

/-- **Derived instance** of `def:yekutieli-lifting-condition` for a tower of stack-level
abelian-banded central extensions of gerbes (Yekutieli Def 3.21 & Thm 4.17, `qou-533l`). -/
noncomputable def YekutieliLiftingCondition.ofAbelianBandedGerbeTower
    {C : ℕ → Type u} [∀ n, Category.{v} (C n)]
    {J : ∀ n, GrothendieckTopology (C n)}
    {I : ℕ → Type w'} {U : ∀ n, I n → C n}
    {𝒜 : ∀ n, (C n)ᵒᵖ ⥤ GrpCat.{w}} [∀ n, IsCommPresheaf (𝒜 n)]
    (E : ∀ n, StackGerbeCentralExtension.{w', w, v, u} (J n) (𝒜 n))
    (j : ∀ n, (E n).ObjG)
    (D : ∀ n, LocalLiftDatum (E n) (U n) (j n))
    (hU : ∀ n (T : C n), Sieve.ofObjects (U n) T ∈ (J n) T)
    (hDesc : ∀ n, (E n).StackEffectiveDescentOn (U n))
    (hLocalComp : ∀ n (i : (E n).ObjE)
      (φ : (E n).GlobalIsoG ((E n).mapObj i) (j n)) (k : I n),
      ∃ h : ((E n).IsoE i ((D n).locObj k)).obj (op (U n k)),
        (E n).mapIso.app (op (U n k)) h =
          (E n).compG (φ.app (U n k)) ((E n).invG ((D n).locIso k))) :
    YekutieliLiftingCondition where
  ObstructionSpace := ∀ n, Additive (H2 (U n) (𝒜 n))
  obstruction n := Pi.single n (Additive.ofMul (D n).obstructionClass)
  LiftType n := Σ i : (E n).ObjE, (E n).GlobalIsoG ((E n).mapObj i) (j n)
  lift_of_zero :=
    (GerbeTowerLiftingCondition.ofAbelianBandedGerbeTower E j D hU hDesc hLocalComp).lift_of_zero
  no_lift_of_nonzero :=
    (GerbeTowerLiftingCondition.ofAbelianBandedGerbeTower E j D hU hDesc hLocalComp).no_lift_of_nonzero

/-- **Derived instance** of `def:yekutieli-lifting-condition` for a tower of site-level
torsor-gerbe central extensions `1 → 𝒜ₙ → 𝓔ₙ → 𝒢ₙ`. -/
noncomputable def YekutieliLiftingCondition.ofSiteTorsorGerbeTower
    {C : ℕ → Type w} [∀ n, Category.{w} (C n)]
    {J : ∀ n, GrothendieckTopology (C n)}
    {I : ℕ → Type w} {U : ∀ n, I n → C n}
    {𝒜 𝓔 𝒢 : ∀ n, (C n)ᵒᵖ ⥤ GrpCat.{w}}
    (S : ∀ n, SiteTorsorGerbeCentralExtension (J n) (𝒜 n) (𝓔 n) (𝒢 n))
    (hU : ∀ n (T : C n), Sieve.ofObjects (U n) T ∈ (J n) T)
    (hsurj : ∀ n (k : I n), Function.Surjective ((S n).ext.π.app (op (U n k))))
    (P : ∀ n, MulSheafTorsor (J n) (𝒢 n ⋙ forget GrpCat))
    (s : ∀ n (k : I n), (P n).carrier.obj (op (U n k)))
    (ξ : ∀ n, PresheafOfGroups.OneCochain (𝓔 n) (U n))
    (hξ : ∀ n (k₀ k₁ : I n) ⦃T : C n⦄ (a : T ⟶ U n k₀) (b : T ⟶ U n k₁),
      (S n).ext.π.app (op T) ((ξ n).ev k₀ k₁ a b) =
        (torsCocycleEquivOneCocycle (𝒢 n) (transition (P n) (s n))).ev k₀ k₁ a b) :
    YekutieliLiftingCondition where
  ObstructionSpace :=
    (GerbeTowerLiftingCondition.ofSiteTorsorGerbeTower S hU hsurj P s ξ hξ).ObstructionSpace
  obstruction :=
    (GerbeTowerLiftingCondition.ofSiteTorsorGerbeTower S hU hsurj P s ξ hξ).obstruction
  LiftType :=
    (GerbeTowerLiftingCondition.ofSiteTorsorGerbeTower S hU hsurj P s ξ hξ).LiftType
  lift_of_zero :=
    (GerbeTowerLiftingCondition.ofSiteTorsorGerbeTower S hU hsurj P s ξ hξ).lift_of_zero
  no_lift_of_nonzero :=
    (GerbeTowerLiftingCondition.ofSiteTorsorGerbeTower S hU hsurj P s ξ hξ).no_lift_of_nonzero

/-- **Concrete non-vacuous finite witness** of `YekutieliLiftingCondition` over `ZMod2Site`
(`1 → Multiplicative (ZMod 2) → Multiplicative (ZMod 4) → Multiplicative (ZMod 2) → 1`),
with level `0` unobstructed (`zmod2TrivialCocycle`) and levels `n + 1` obstructed
(`zmod2ParityCocycle`). -/
noncomputable def YekutieliLiftingCondition.zmod2PresheafGerbeTower :
    YekutieliLiftingCondition where
  ObstructionSpace := ∀ _ : ℕ,
    Additive (H2 zmod2Cover (constGrpPresheaf ZMod2Site (Multiplicative (ZMod 2))))
  obstruction
    | 0 => Pi.single 0 (Additive.ofMul zmod2TrivialObsCocycle.class)
    | n + 1 => Pi.single (n + 1) (Additive.ofMul zmod2ParityObsCocycle.class)
  LiftType
    | 0 => {η : PresheafOfGroups.OneCocycle
        (constGrpPresheaf ZMod2Site (Multiplicative (ZMod 4))) zmod2Cover //
        ∀ (i j : Unit) ⦃T : ZMod2Site⦄ (a : T ⟶ zmod2Cover i) (b : T ⟶ zmod2Cover j),
          zmod2PresheafCentralExt.π.app (op T) (η.ev i j a b) = zmod2TrivialCocycle.ev i j a b}
    | _ + 1 => {η : PresheafOfGroups.OneCocycle
        (constGrpPresheaf ZMod2Site (Multiplicative (ZMod 4))) zmod2Cover //
        ∀ (i j : Unit) ⦃T : ZMod2Site⦄ (a : T ⟶ zmod2Cover i) (b : T ⟶ zmod2Cover j),
          zmod2PresheafCentralExt.π.app (op T) (η.ev i j a b) = zmod2ParityCocycle.ev i j a b}
  lift_of_zero
    | 0, _ => by
        obtain ⟨α, hα⟩ := (TwoCocycle.class_eq_one_iff IsCommPresheaf.comm _).mp
          zmod2TrivialObsCocycle_class_eq_one
        obtain ⟨η, hη⟩ := (zmod2PresheafCentralExt.exists_lift_iff zmod2TrivialCocycle
          zmod2TrivialLift zmod2TrivialLift_proj).mpr ⟨α, hα⟩
        exact ⟨⟨η, hη⟩⟩
    | n + 1, h => by
        have hn := congrFun h (n + 1)
        dsimp only at hn
        rw [Pi.single_eq_same, Pi.zero_apply] at hn
        exact (zmod2ParityObsCocycle_class_ne_one (Additive.ofMul.injective hn)).elim
  no_lift_of_nonzero
    | 0, h => by
        exfalso
        apply h
        dsimp only
        rw [zmod2TrivialObsCocycle_class_eq_one]
        simp
    | _ + 1, _ => by
        refine ⟨fun ⟨η, hη⟩ => zmod2ParityObsCocycle_class_ne_one ?_⟩
        rw [TwoCocycle.class_eq_one_iff IsCommPresheaf.comm]
        exact (zmod2PresheafCentralExt.exists_lift_iff zmod2ParityCocycle
          zmod2ParityLift zmod2ParityLift_proj).mp ⟨η, hη⟩

/-- Level `0` of `zmod2PresheafGerbeTower` admits a genuine lift. -/
theorem YekutieliLiftingCondition.zmod2PresheafGerbeTower_zero_lifts :
    Nonempty (YekutieliLiftingCondition.zmod2PresheafGerbeTower.LiftType 0) := by
  rw [← YekutieliLiftingCondition.zmod2PresheafGerbeTower.lift_iff 0]
  dsimp only [YekutieliLiftingCondition.zmod2PresheafGerbeTower]
  rw [zmod2TrivialObsCocycle_class_eq_one]
  simp

/-- Every positive level `n + 1` of `zmod2PresheafGerbeTower` is genuinely obstructed (`IsEmpty`). -/
theorem YekutieliLiftingCondition.zmod2PresheafGerbeTower_succ_obstructed (n : ℕ) :
    IsEmpty (YekutieliLiftingCondition.zmod2PresheafGerbeTower.LiftType (n + 1)) := by
  apply YekutieliLiftingCondition.zmod2PresheafGerbeTower.no_lift_of_nonzero (n + 1)
  intro h
  have hn := congrFun h (n + 1)
  dsimp only [YekutieliLiftingCondition.zmod2PresheafGerbeTower] at hn
  rw [Pi.single_eq_same, Pi.zero_apply] at hn
  exact zmod2ParityObsCocycle_class_ne_one (Additive.ofMul.injective hn)

end StackGerbeTower

end QOU
