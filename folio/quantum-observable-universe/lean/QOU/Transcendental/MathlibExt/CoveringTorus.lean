import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Instances.AddCircle.Defs
import Mathlib.Topology.Algebra.ConstMulAction
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected

/-!
# Lifting a torus to a contractible covering

Let `p : E → M` be a covering by a contractible space whose fibres are the orbits of a group `Γ` that acts freely.
A map of the torus `S¹ × S¹` to `M` lifts to the plane `ℝ × ℝ`, and the two shifts by `1` become commuting elements
`α` and `β` of `Γ`. If the map takes no closed curve of slope `(m, n) ≠ (0, 0)` to a contractible curve, then
`α ^ m * β ^ n ≠ 1` for these `m, n`.

Archimedean step: T3 exists_lift_torus
-/

set_option autoImplicit false

namespace MathlibExt.CoveringTorus

/-- The closed curve of slope `(m, n)` on the torus. -/
def slope (m n : ℤ) : C(AddCircle (1 : ℝ), AddCircle (1 : ℝ) × AddCircle (1 : ℝ)) :=
  ⟨fun z => (m • z, n • z), (continuous_zsmul m).prodMk (continuous_zsmul n)⟩

/-- **The lift of a torus to the plane.** -/
theorem exists_lift_torus {Γ E M : Type*} [Group Γ] [TopologicalSpace E] [ContractibleSpace E] [MulAction Γ E]
    [ContinuousConstSMul Γ E] [TopologicalSpace M] {p : C(E, M)} (hc : IsCoveringMap p)
    (hs : Function.Surjective p) (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y')
    (hfree : ∀ (γ : Γ) (y : E), γ • y = y → γ = 1) (f : C(AddCircle (1 : ℝ) × AddCircle (1 : ℝ), M))
    (hf : ∀ m n : ℤ, (f.comp (slope m n)).Nullhomotopic → m = 0 ∧ n = 0) :
    ∃ (F : C(ℝ × ℝ, E)) (α β : Γ), α * β = β * α ∧ (∀ m n : ℤ, α ^ m * β ^ n = 1 → m = 0 ∧ n = 0) ∧
      (∀ s t : ℝ, p (F (s, t)) = f ((s : AddCircle (1 : ℝ)), (t : AddCircle (1 : ℝ)))) ∧
      (∀ s t, F (s + 1, t) = α • F (s, t)) ∧ ∀ s t, F (s, t + 1) = β • F (s, t) := by
  have hq : Continuous ((↑) : ℝ → AddCircle (1 : ℝ)) := AddCircle.continuous_mk' 1
  let f' : C(ℝ × ℝ, M) := ⟨fun x => f ((x.1 : AddCircle (1 : ℝ)), (x.2 : AddCircle (1 : ℝ))),
    f.continuous.comp ((hq.comp continuous_fst).prodMk (hq.comp continuous_snd))⟩
  obtain ⟨e₀, he₀⟩ := hs (f' (0, 0))
  obtain ⟨F, ⟨-, hF⟩, -⟩ := hc.existsUnique_continuousMap_lifts f' (0, 0) e₀ he₀
  have hF : ∀ s t : ℝ, p (F (s, t)) = f ((s : AddCircle (1 : ℝ)), (t : AddCircle (1 : ℝ))) :=
    fun s t => congrFun hF (s, t)
  have h1 : ∀ s : ℝ, ((s + 1 : ℝ) : AddCircle (1 : ℝ)) = s := AddCircle.coe_add_period 1
  obtain ⟨α, hα⟩ := (hp (F (0, 0)) (F (0 + 1, 0))).1 (by rw [hF, hF, h1])
  obtain ⟨β, hβ⟩ := (hp (F (0, 0)) (F (0, 0 + 1))).1 (by rw [hF, hF, h1])
  have hA : ∀ s t, F (s + 1, t) = α • F (s, t) := by
    have e := hc.eq_of_comp_eq (g₁ := fun x : ℝ × ℝ => F (x.1 + 1, x.2)) (g₂ := fun x => α • F x)
      (F.continuous.comp ((continuous_fst.add continuous_const).prodMk continuous_snd))
      (F.continuous.const_smul α) (by
        funext ⟨s, t⟩
        show p (F (s + 1, t)) = p (α • F (s, t))
        rw [hF, h1, ← (hp _ _).2 ⟨α, rfl⟩, hF]) (0, 0) hα.symm
    exact fun s t => congrFun e (s, t)
  have hB : ∀ s t, F (s, t + 1) = β • F (s, t) := by
    have e := hc.eq_of_comp_eq (g₁ := fun x : ℝ × ℝ => F (x.1, x.2 + 1)) (g₂ := fun x => β • F x)
      (F.continuous.comp (continuous_fst.prodMk (continuous_snd.add continuous_const)))
      (F.continuous.const_smul β) (by
        funext ⟨s, t⟩
        show p (F (s, t + 1)) = p (β • F (s, t))
        rw [hF, h1, ← (hp _ _).2 ⟨β, rfl⟩, hF]) (0, 0) hβ.symm
    exact fun s t => congrFun e (s, t)
  have hAz : ∀ (m : ℤ) s t, F (s + m, t) = α ^ m • F (s, t) := fun m => by
    induction m using Int.induction_on with
    | zero => intro s t; simp
    | succ n ih =>
      intro s t
      rw [Int.cast_add, Int.cast_one, ← add_assoc, hA, ih, zpow_add_one, ← mul_smul, ← zpow_one_add,
        ← zpow_add_one, add_comm]
    | pred n ih =>
      intro s t
      have := hA (s + ((-n - 1 : ℤ) : ℝ)) t
      rw [show s + ((-n - 1 : ℤ) : ℝ) + 1 = s + ((-n : ℤ) : ℝ) by push_cast; ring, ih] at this
      rw [← inv_smul_eq_iff.2 this, smul_smul, ← zpow_neg_one, ← zpow_add, add_comm (-1 : ℤ)]; rfl
  have hBz : ∀ (m : ℤ) s t, F (s, t + m) = β ^ m • F (s, t) := fun m => by
    induction m using Int.induction_on with
    | zero => intro s t; simp
    | succ n ih =>
      intro s t
      rw [Int.cast_add, Int.cast_one, ← add_assoc, hB, ih, zpow_add_one, ← mul_smul, ← zpow_one_add,
        ← zpow_add_one, add_comm]
    | pred n ih =>
      intro s t
      have := hB s (t + ((-n - 1 : ℤ) : ℝ))
      rw [show t + ((-n - 1 : ℤ) : ℝ) + 1 = t + ((-n : ℤ) : ℝ) by push_cast; ring, ih] at this
      rw [← inv_smul_eq_iff.2 this, smul_smul, ← zpow_neg_one, ← zpow_add, add_comm (-1 : ℤ)]; rfl
  refine ⟨F, α, β, ?_, fun m n h => hf m n ?_, hF, hA, hB⟩
  · refine (inv_mul_eq_one.1 (hfree _ (F (0, 0)) ?_)).symm
    rw [mul_smul, inv_smul_eq_iff, mul_smul, mul_smul, ← hB, ← hA, ← hA, ← hB]
  have hper : Function.Periodic (fun s : ℝ => F (m * s, n * s)) 1 := fun s => by
    show F (m * (s + 1), n * (s + 1)) = F (m * s, n * s)
    rw [mul_add, mul_add, mul_one, mul_one, hAz, hBz, smul_smul, h, one_smul]
  let l : C(AddCircle (1 : ℝ), E) := ⟨hper.lift, continuous_quot_lift _
    (F.continuous.comp ((continuous_const.mul continuous_id).prodMk (continuous_const.mul continuous_id)))⟩
  have e : f.comp (slope m n) = p.comp l := by
    ext z
    induction z using QuotientAddGroup.induction_on with
    | H s =>
      refine Eq.trans ?_ (hF (m * s) (n * s)).symm
      show f (m • (s : AddCircle (1 : ℝ)), n • (s : AddCircle (1 : ℝ))) = _
      rw [← AddCircle.coe_zsmul, ← AddCircle.coe_zsmul, zsmul_eq_mul, zsmul_eq_mul]
  rw [e]
  have h2 : l.Nullhomotopic := by
    have := (id_nullhomotopic E).comp_left l
    rwa [ContinuousMap.id_comp] at this
  exact h2.comp_right p

end MathlibExt.CoveringTorus
