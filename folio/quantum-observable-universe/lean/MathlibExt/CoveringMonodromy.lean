import Mathlib.Topology.Homotopy.Lifting
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# Monodromy of a covering map

Let `p : E → X` be a covering map. Lifting a path `γ` from `x` to `y` starting at a point `e`
of the fibre over `x` and taking the end point gives a map `endpoint γ` from the fibre over `x`
to the fibre over `y`. By the homotopy lifting property it depends only on the homotopy class of
`γ`, and lifting a composite path is lifting one piece after the other. So the fibres form a
functor from the fundamental groupoid of `X` to types (`monodromy`); restricted to the loops at
`x`, this is the monodromy action of `π₁(X, x)` on the fibre over `x`.

The action is transitive when `E` is path-connected, and the stabiliser of `e` consists of the
classes of the loops that are images of loops at `e` (`endpoint_transitive_stabilizer`): a loop
`γ` at `p e` lifts to a loop at `e` exactly when it is homotopic to `p ∘ Γ` for a loop `Γ` at
`e`. This is the classical description of the fibre of a connected covering as the coset space
`π₁(X, x) / p_*π₁(E, e)`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CoveringMonodromy

open CategoryTheory

universe u v

variable {E : Type u} {X : Type v} [TopologicalSpace E] [TopologicalSpace X] {p : E → X}

/-- The fibre of `p` over `x`. -/
def Fibre (p : E → X) (x : X) : Type u := {e : E // p e = x}

variable (cov : IsCoveringMap p)

/-- The lift of the path `γ` starting at the point `e` of the fibre over its start. -/
def lift {x y : X} (γ : Path x y) (e : Fibre p x) : C(unitInterval, E) :=
  cov.liftPath γ.toContinuousMap e.1 (by simp [e.2])

/-- The end point of the lift of `γ` starting at `e`: a point of the fibre over the end of `γ`. -/
def endpoint {x y : X} (γ : Path x y) (e : Fibre p x) : Fibre p y :=
  ⟨lift cov γ e 1, by
    have h := congr_fun (cov.liftPath_lifts γ.toContinuousMap e.1 (by simp [e.2])) 1
    simpa [lift] using h⟩

/-- The monodromy functor of a covering map: the fibre over each point, and over each homotopy
class of paths the end point of lifts. -/
def monodromy : FundamentalGroupoid X ⥤ Type u where
  obj x := Fibre p x.as
  map {x y} f := TypeCat.ofHom (Quotient.lift (s := Path.Homotopic.setoid x.as y.as)
    (fun γ => endpoint cov γ)
    (fun a b h => funext fun e => Subtype.ext
      (cov.liftPath_apply_one_eq_of_homotopicRel h e.1 _ _)) f)
  map_id x := ConcreteCategory.hom_ext _ _ fun e => Subtype.ext <| by
    show (lift cov (Path.refl x.as) e) 1 = e.1
    have h : (ContinuousMap.const unitInterval e.1) = lift cov (Path.refl x.as) e :=
      (cov.eq_liftPath_iff' _).2 ⟨funext fun t => by simp [e.2], rfl⟩
    rw [← h]; rfl
  map_comp {x y z} f g := Quotient.inductionOn₂ (s₁ := Path.Homotopic.setoid x.as y.as)
    (s₂ := Path.Homotopic.setoid y.as z.as) f g fun γ δ => ConcreteCategory.hom_ext _ _ fun e => by
      change endpoint cov (γ.trans δ) e = endpoint cov δ (endpoint cov γ e)
      apply Subtype.ext
      let Γ : Path e.1 (endpoint cov γ e).1 :=
        ⟨lift cov γ e, cov.liftPath_zero _ _ _, rfl⟩
      let Δ : Path (endpoint cov γ e).1 (endpoint cov δ (endpoint cov γ e)).1 :=
        ⟨lift cov δ (endpoint cov γ e), cov.liftPath_zero _ _ _, rfl⟩
      have hΓ : p ∘ Γ = γ := cov.liftPath_lifts _ _ (by simp [e.2])
      have hΔ : p ∘ Δ = δ := cov.liftPath_lifts _ _ (by simp [(endpoint cov γ e).2])
      have h : (Γ.trans Δ).toContinuousMap = lift cov (γ.trans δ) e := by
        refine (cov.eq_liftPath_iff' (γ_0 := by simp [e.2])).2 ⟨funext fun t => ?_, by simp⟩
        show p ((Γ.trans Δ) t) = (γ.trans δ) t
        simp only [Path.trans_apply]
        split_ifs
        · exact congr_fun hΓ _
        · exact congr_fun hΔ _
      show (lift cov (γ.trans δ) e) 1 = (lift cov δ (endpoint cov γ e)) 1
      rw [← h]; simp; rfl

/-- **Monodromy of a covering.** For a covering map `p : E → X` with `E` path-connected and a
point `e : E`, the monodromy action of the loops at `p e` on the fibre over `p e` is transitive,
and a loop `γ` at `p e` fixes `e` exactly when it is homotopic to the image `p ∘ Γ` of a loop
`Γ` at `e`: the stabiliser of `e` is `p_*π₁(E, e)`. -/
theorem endpoint_transitive_stabilizer [PathConnectedSpace E] (e : E) :
    (∀ e' : Fibre p (p e), ∃ γ : Path (p e) (p e), endpoint cov γ ⟨e, rfl⟩ = e') ∧
    ∀ γ : Path (p e) (p e), endpoint cov γ ⟨e, rfl⟩ = ⟨e, rfl⟩ ↔
      ∃ Γ : Path e e, (Γ.map cov.continuous).Homotopic γ := by
  -- the lift of the image of a path `Γ` from `e` is `Γ`
  have key : ∀ (e' : E) (Γ : Path e e') (y : X) (hy : p e' = y),
      endpoint cov ((Γ.map cov.continuous).cast rfl hy.symm) ⟨e, rfl⟩ = ⟨e', hy⟩ :=
    fun e' Γ y hy => Subtype.ext <| by
    have h :
        Γ.toContinuousMap = lift cov ((Γ.map cov.continuous).cast rfl hy.symm) ⟨e, rfl⟩ :=
      (cov.eq_liftPath_iff' (γ_0 := by simp)).2 ⟨rfl, by simp⟩
    show (lift cov ((Γ.map cov.continuous).cast rfl hy.symm) ⟨e, rfl⟩) 1 = e'
    rw [← h]; simp
  refine ⟨fun e' => ?_, fun γ => ⟨fun hγ => ?_, fun ⟨Γ, hΓ⟩ => ?_⟩⟩
  · obtain ⟨e', he'⟩ := e'
    obtain ⟨Γ⟩ := PathConnectedSpace.joined e e'
    exact ⟨_, key e' Γ (p e) he'⟩
  · have h1 : lift cov γ ⟨e, rfl⟩ 1 = e := congrArg Subtype.val hγ
    let Γ : Path e e := ⟨lift cov γ ⟨e, rfl⟩, cov.liftPath_zero _ _ _, h1⟩
    refine ⟨Γ, ?_⟩
    have : Γ.map cov.continuous = γ := Path.ext (cov.liftPath_lifts _ _ (by simp))
    rw [this]
  · have h : endpoint cov (Γ.map cov.continuous) ⟨e, rfl⟩ = endpoint cov γ ⟨e, rfl⟩ :=
      Subtype.ext (cov.liftPath_apply_one_eq_of_homotopicRel hΓ e _ _)
    rw [← h]
    simpa using key e Γ (p e) rfl

end MathlibExt.CoveringMonodromy
