import Mathlib.Algebra.Group.Basic
import MathlibExt.PresheafLiftTwist
import QOU.LiftingDescent.QuantumCharClassCocycle
import QOU.LiftingDescent.DescentCondition


/-!
# QOU.Torsion.descent_condition — Twisted 2-cocycle condition

The global consistency of the distributional connection A_∞ is
equivalent to the satisfaction of the twisted 2-cocycle condition:
for every triple intersection U_i ∩ U_j ∩ U_k,

  d(g_{ijk}^{(n)}) = a_{ij}^{(n)} · g_{ijk}^{(n)} · (a_{jk}^{(n)})⁻¹

where g_{ijk} is the Čech 1-cocycle deviation and a_{ij} are the
2-morphisms (quantum deformation feedback).

LaTeX label: `prop:descent-condition`

## References

- [yekutieli2010] https://doi.org/10.1016/j.aim.2010.03.002
- [leitner2026] §3-lifting-of-quantum-torsion/descent-condition
-/

namespace QOU.Torsion




attribute [instance] DescentCondition.grp DescentCondition.addComm

/-- If all obstructions vanish, the distributional connection is
    globally consistent. -/
-- Ref: [yekutieli2010] Yekutieli, "Central Extensions of Gerbes," Adv. Math. 225 (2010), arXiv:0801.0083
theorem descent_condition_global
    (dc : DescentCondition)
    (h : ∀ n, dc.obstruction n = 0) :
    dc.GloballyConsistent :=
  dc.global_iff_vanishing.mp h

end QOU.Torsion

namespace QOU.Torsion

open QOU.QuantumCharClasses

variable {I G' G : Type*} [Group G'] [Group G] (π : G' →* G)

/-- For a central band-valued cochain, `δ(β⁻¹) · δβ = 1`. -/
theorem coboundary_inv_mul (hcent : ∀ x : G', π x = 1 → ∀ y : G', x * y = y * x)
    (β : I → I → G') (hβ : ∀ a b, π (β a b) = 1) (a b c : I) :
    (β a b)⁻¹ * (β b c)⁻¹ * ((β a c)⁻¹)⁻¹ * (β a b * β b c * (β a c)⁻¹) = 1 := by
  have hx := hcent _ (hβ a b)
  have hz := hcent _ (hβ a c)
  rw [inv_inv, hx (β b c), mul_assoc ((β a b)⁻¹ * (β b c)⁻¹) (β a c), hz]
  group

/-- **Descent condition, all three items.** For local lifts `ξ` of a cocycle `g`
    through `π` with central kernel: (1) the deviation lies in the band and is a
    Čech 2-cocycle; (2) twisting the lifts by band-valued `a` multiplies the
    deviation by the coboundary `δa`; (3) band-valued corrections `b` making
    `b·ξ` a cocycle exist iff the deviation is a coboundary. -/
theorem descent_condition_of_lifts {g : I → I → G} (hg : ∀ a b c, g a b * g b c = g a c)
    (hcent : ∀ x : G', π x = 1 → ∀ y : G', x * y = y * x)
    (ξ : I → I → G') (hξ : ∀ a b, π (ξ a b) = g a b) :
    (∀ a b c, π (defect ξ a b c) = 1) ∧
    (∀ a b c d, defect ξ a b c * defect ξ a c d = defect ξ b c d * defect ξ a b d) ∧
    (∀ α : I → I → G', (∀ a b, π (α a b) = 1) → ∀ a b c,
      defect (fun x y => α x y * ξ x y) a b c = α a b * α b c * (α a c)⁻¹ * defect ξ a b c) ∧
    ((∃ β : I → I → G', (∀ a b, π (β a b) = 1) ∧
        ∀ a b c, defect (fun x y => β x y * ξ x y) a b c = 1) ↔
      (∃ β : I → I → G', (∀ a b, π (β a b) = 1) ∧
        ∀ a b c, defect ξ a b c = β a b * β b c * (β a c)⁻¹)) := by
  refine ⟨defect_mem_ker π hg ξ hξ, defect_cocycle π hg hcent ξ hξ,
    fun α hα => defect_change_of_lift π hcent ξ α hα, ?_⟩
  have hinv : ∀ β : I → I → G', (∀ a b, π (β a b) = 1) → ∀ a b, π ((β a b)⁻¹) = 1 :=
    fun β hβ a b => by rw [map_inv, hβ, inv_one]
  constructor
  · rintro ⟨β, hβ, h⟩
    refine ⟨fun x y => (β x y)⁻¹, hinv β hβ, fun a b c => ?_⟩
    have e := h a b c
    rw [defect_change_of_lift π hcent ξ β hβ] at e
    calc defect ξ a b c
        = ((β a b)⁻¹ * (β b c)⁻¹ * ((β a c)⁻¹)⁻¹) *
            (β a b * β b c * (β a c)⁻¹ * defect ξ a b c) := by
          rw [← mul_assoc, coboundary_inv_mul π hcent β hβ, one_mul]
      _ = (β a b)⁻¹ * (β b c)⁻¹ * ((β a c)⁻¹)⁻¹ := by rw [e, mul_one]
  · rintro ⟨β, hβ, h⟩
    refine ⟨fun x y => (β x y)⁻¹, hinv β hβ, fun a b c => ?_⟩
    rw [defect_change_of_lift π hcent ξ _ (hinv β hβ), h]
    have := coboundary_inv_mul π hcent β hβ a b c
    simpa only [mul_assoc] using this

end QOU.Torsion

namespace QOU.Torsion

open CategoryTheory Opposite CentralExtension CentralExtension.PresheafCentralExtension

universe w' w v u

/-- **`prop:descent-condition`, for sections over the overlaps.** Let `1 → 𝒜 → 𝓔 → 𝒢 → 1` be a
central extension of presheaves of groups, `γ` a 1-cocycle of `𝒢`, and for each level `n` let `ξ n`
be a 1-cochain of `𝓔` lifting `γ`, with `ξ (n + 1) = a n · ξ n` for band-valued `a n`.

1. The deviation of each `ξ n` is an `𝒜`-valued Čech 2-cocycle, and any other lift of `γ` changes
   it by a coboundary.
2. The deviation of level `n + 1` is `δ (a n)` times that of level `n`.
3. Band-valued corrections making every level a cocycle exist iff every deviation is a
   coboundary. -/
-- Ref: [yekutieli2010] Theorem 4.17
theorem descent_condition_of_sections {C : Type u} [Category.{v} C] {I : Type w'} {U : I → C}
    {𝒜 𝓔 𝒢 : Cᵒᵖ ⥤ GrpCat.{w}} (X : PresheafCentralExtension 𝒜 𝓔 𝒢)
    (γ : PresheafOfGroups.OneCocycle 𝒢 U) (ξ : ℕ → PresheafOfGroups.OneCochain 𝓔 U)
    (hξ : ∀ n (i j : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j),
      X.π.app (op T) ((ξ n).ev i j a b) = γ.ev i j a b)
    (a : ℕ → PresheafOfGroups.OneCochain 𝒜 U) (hstep : ∀ n, ξ (n + 1) = X.twist (a n) (ξ n)) :
    (∀ n, (∀ (i j k l : I) ⦃T : C⦄ (p : T ⟶ U i) (q : T ⟶ U j) (r : T ⟶ U k) (s : T ⟶ U l),
        (X.obstruction γ (ξ n) (hξ n)).ev i j k p q r *
            (X.obstruction γ (ξ n) (hξ n)).ev i k l p r s =
          (X.obstruction γ (ξ n) (hξ n)).ev j k l q r s *
            (X.obstruction γ (ξ n) (hξ n)).ev i j l p q s) ∧
      ∀ (ξ' : PresheafOfGroups.OneCochain 𝓔 U)
        (hξ' : ∀ (i j : I) ⦃T : C⦄ (p : T ⟶ U i) (q : T ⟶ U j),
          X.π.app (op T) (ξ'.ev i j p q) = γ.ev i j p q),
        ∃ t : PresheafOfGroups.OneCochain 𝒜 U, ∀ (i j k : I) ⦃T : C⦄ (p : T ⟶ U i)
          (q : T ⟶ U j) (r : T ⟶ U k), (X.obstruction γ ξ' hξ').ev i j k p q r =
            (X.obstruction γ (ξ n) (hξ n)).ev i j k p q r *
              (t.ev i j p q * t.ev j k q r * (t.ev i k p r)⁻¹)) ∧
    (∀ n (i j k : I) ⦃T : C⦄ (p : T ⟶ U i) (q : T ⟶ U j) (r : T ⟶ U k),
      (X.obstruction γ (ξ (n + 1)) (hξ (n + 1))).ev i j k p q r =
        (a n).ev i j p q * (a n).ev j k q r * ((a n).ev i k p r)⁻¹ *
          (X.obstruction γ (ξ n) (hξ n)).ev i j k p q r) ∧
    ((∀ n, ∃ β : PresheafOfGroups.OneCochain 𝒜 U, ∀ (i j k : I) ⦃T : C⦄ (p : T ⟶ U i)
        (q : T ⟶ U j) (r : T ⟶ U k), (X.twist β (ξ n)).ev i j p q * (X.twist β (ξ n)).ev j k q r =
          (X.twist β (ξ n)).ev i k p r) ↔
      ∀ n, IsCoboundary (X.obstruction γ (ξ n) (hξ n))) := by
  refine ⟨fun n => ⟨X.obstruction_cocycle γ (ξ n) (hξ n),
    X.obstruction_lift_change γ (ξ n) (hξ n)⟩, fun n i j k T p q r => ?_,
    forall_congr' fun n => (X.descent_condition γ (ξ n) (hξ n)).2.2⟩
  have key : ∀ (ξ' : PresheafOfGroups.OneCochain 𝓔 U)
      (h' : ∀ (i j : I) ⦃T : C⦄ (p : T ⟶ U i) (q : T ⟶ U j),
        X.π.app (op T) (ξ'.ev i j p q) = γ.ev i j p q), ξ' = X.twist (a n) (ξ n) →
      (X.obstruction γ ξ' h').ev i j k p q r =
        (a n).ev i j p q * (a n).ev j k q r * ((a n).ev i k p r)⁻¹ *
          (X.obstruction γ (ξ n) (hξ n)).ev i j k p q r := by
    rintro _ h' rfl
    exact X.obstruction_twist γ (ξ n) (hξ n) (a n) i j k p q r
  exact key _ (hξ (n + 1)) (hstep n)

end QOU.Torsion
