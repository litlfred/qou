import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Instances.AddCircle.Defs
import Mathlib.Topology.Algebra.ConstMulAction
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Topology.Order.ProjIcc

/-!
# Lifting an annulus to a contractible covering

Let `p : E → M` be a covering by a contractible space whose fibres are the orbits of a group `Γ` that acts freely.
A map of the annulus `S¹ × [0, 1]` to `M` lifts to the strip `ℝ × [0, 1]`, and the shift by `1` becomes an element
`γ` of `Γ`. If the first boundary circle is not contractible in `M`, then `γ ≠ 1`.

Archimedean step: T3 exists_lift_annulus
-/

set_option autoImplicit false

namespace MathlibExt.CoveringAnnulus

open unitInterval

/-- **The lift of an annulus to the strip.** -/
theorem exists_lift_annulus {Γ E M : Type*} [Group Γ] [TopologicalSpace E] [ContractibleSpace E] [MulAction Γ E]
    [ContinuousConstSMul Γ E] [TopologicalSpace M] {p : C(E, M)} (hc : IsCoveringMap p)
    (hs : Function.Surjective p) (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y')
    (f : C(AddCircle (1 : ℝ) × I, M))
    (hf : ¬ (f.comp ((ContinuousMap.id _).prodMk (ContinuousMap.const _ 0))).Nullhomotopic) :
    ∃ (F : C(ℝ × I, E)) (γ : Γ), γ ≠ 1 ∧ (∀ s t, p (F (s, t)) = f ((s : AddCircle (1 : ℝ)), t)) ∧
      ∀ s t, F (s + 1, t) = γ • F (s, t) := by
  have hq : Continuous ((↑) : ℝ → AddCircle (1 : ℝ)) := AddCircle.continuous_mk' 1
  let f' : C(ℝ × ℝ, M) := ⟨fun x => f ((x.1 : AddCircle (1 : ℝ)), Set.projIcc 0 1 zero_le_one x.2),
    f.continuous.comp ((hq.comp continuous_fst).prodMk (continuous_projIcc.comp continuous_snd))⟩
  obtain ⟨e₀, he₀⟩ := hs (f' (0, 0))
  obtain ⟨F', ⟨-, hF'⟩, -⟩ := hc.existsUnique_continuousMap_lifts f' (0, 0) e₀ he₀
  let F : C(ℝ × I, E) := ⟨fun x => F' (x.1, x.2), F'.continuous.comp
    (continuous_fst.prodMk (continuous_subtype_val.comp continuous_snd))⟩
  have hF : ∀ s t, p (F (s, t)) = f ((s : AddCircle (1 : ℝ)), t) := fun s t => by
    refine (congrFun hF' (s, (t : ℝ))).trans ?_
    show f ((s : AddCircle (1 : ℝ)), Set.projIcc 0 1 zero_le_one (t : ℝ)) = _
    rw [Set.projIcc_val]
  have h1 : ∀ s : ℝ, ((s + 1 : ℝ) : AddCircle (1 : ℝ)) = s := AddCircle.coe_add_period 1
  obtain ⟨γ, hγ⟩ := (hp (F (0, 0)) (F (0 + 1, 0))).1 (by rw [hF, hF, h1])
  have hshift : ∀ s t, F (s + 1, t) = γ • F (s, t) := by
    have e := hc.eq_of_comp_eq (g₁ := fun x : ℝ × I => F (x.1 + 1, x.2)) (g₂ := fun x => γ • F x)
      (F.continuous.comp ((continuous_fst.add continuous_const).prodMk continuous_snd))
      (F.continuous.const_smul γ) (by
        funext ⟨s, t⟩
        show p (F (s + 1, t)) = p (γ • F (s, t))
        rw [hF, h1, ← (hp _ _).2 ⟨γ, rfl⟩, hF]) (0, 0) hγ.symm
    exact fun s t => congrFun e (s, t)
  refine ⟨F, γ, fun h => hf ?_, hF, hshift⟩
  have hper : Function.Periodic (fun s : ℝ => F (s, 0)) 1 := fun s => by
    show F (s + 1, 0) = F (s, 0)
    rw [hshift, h, one_smul]
  let l : C(AddCircle (1 : ℝ), E) := ⟨hper.lift, continuous_quot_lift _
    (F.continuous.comp (continuous_id.prodMk continuous_const))⟩
  have e : f.comp ((ContinuousMap.id _).prodMk (ContinuousMap.const _ 0)) = p.comp l := by
    ext z
    induction z using QuotientAddGroup.induction_on with
    | H s => exact (hF s 0).symm
  rw [e]
  have h2 : l.Nullhomotopic := by
    have := (id_nullhomotopic E).comp_left l
    rwa [ContinuousMap.id_comp] at this
  exact h2.comp_right p

end MathlibExt.CoveringAnnulus
