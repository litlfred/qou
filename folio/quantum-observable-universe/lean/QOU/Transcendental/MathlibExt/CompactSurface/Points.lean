import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField

/-!
# The order at a point is a discrete valuation

`const_of_ord_nonneg`: a function without poles is constant. `finite_gaps`: only finitely many
pole orders are missing at a point. `ord_mem`: `ord P` is a normalised discrete valuation, trivial
on `ℂ`. `ord_injective`: different points have different valuations.

Archimedean step: T3 ord_mem
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

universe u

open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]

section local_

/-- Functions that are holomorphic near a point are meromorphic there. -/
theorem merAt_of_holomorphic {f : X → ℂ} {x : X}
    (h : ∀ᶠ y in 𝓝 x, MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) f y) :
    AnalyticAt ℂ (fun w => f ((chartAt ℂ x).symm w)) (chartAt ℂ x x) := by
  have hx := mem_chart_source ℂ x
  have hxt := mem_chart_target ℂ x
  rw [Complex.analyticAt_iff_eventually_differentiableAt]
  have h1 : Tendsto (chartAt ℂ x).symm (𝓝 (chartAt ℂ x x)) (𝓝 x) := by
    have := ((chartAt ℂ x).continuousAt_symm hxt).tendsto
    rwa [(chartAt ℂ x).left_inv hx] at this
  filter_upwards [h1.eventually h, (chartAt ℂ x).open_target.eventually_mem hxt] with w hw hwt
  exact mdifferentiableAt_iff_differentiableAt.1
    (hw.comp w ((mdifferentiable_chart x).mdifferentiableAt_symm hwt))

theorem ordAt_nonneg_of_holomorphic {f : X → ℂ} {x : X}
    (h : ∀ᶠ y in 𝓝 x, MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) f y) : 0 ≤ ordAt (chartAt ℂ x) f x :=
  (merAt_of_holomorphic h).meromorphicOrderAt_nonneg

/-- The order at a pole. -/
theorem HasPole.ordAt {e : OpenPartialHomeomorph X ℂ} {P : X} {n : ℕ} {f : X → ℂ}
    (h : HasPole e P n f) : MerAt e f P ∧ ordAt e f P = (-(n : ℤ) : ℤ) := by
  obtain ⟨g, hg, hg0, hfg⟩ := h
  have e1 : ∀ᶠ w in 𝓝[≠] (e P), f (e.symm w) = (w - e P) ^ (-(n : ℤ)) • g w := by
    filter_upwards [hfg] with w hw
    rw [hw, zpow_neg, zpow_natCast, smul_eq_mul]
  have hm : MeromorphicAt (fun w => f (e.symm w)) (e P) := by
    refine MeromorphicAt.congr (f := fun w => (w - e P) ^ (-(n : ℤ)) • g w) ?_
      (e1.mono fun w hw => hw.symm)
    exact (((MeromorphicAt.id _).sub (MeromorphicAt.const _ _)).zpow _).smul hg.meromorphicAt
  exact ⟨hm, (meromorphicOrderAt_eq_int_iff hm).2 ⟨g, hg, hg0, e1⟩⟩

end local_

variable [CompactSpace X] [ConnectedSpace X]

theorem regular_mdifferentiableAt {F : Mero X} {x : X} (h : 0 ≤ ord x F) :
    MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) (regular F) x :=
  mdifferentiableAt_of_coordinate (mdifferentiable_chart x) (mem_chart_source ℂ x)
    ((regular_spec F (mk_rep F) x).2 h).differentiableAt

/-- **A function without poles is constant.** -/
theorem const_of_ord_nonneg {F : Mero X} (h : ∀ x, 0 ≤ ord x F) :
    F ∈ Set.range (algebraMap ℂ (Mero X)) := by
  have h1 : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (regular F) := fun x => regular_mdifferentiableAt (h x)
  obtain ⟨c, hc⟩ := h1.exists_eq_const_of_compactSpace
  refine ⟨c, ?_⟩
  rw [← mk_rep F, ← mk.commutes c]
  refine mk_eq.2 fun x => ?_
  filter_upwards [(regular_spec F (mk_rep F) x).1] with y hy
  rw [← hy, hc]; rfl

/-- **Functions with one pole.** For all but finitely many `n` there is a meromorphic function whose
only pole is at `P`, of order `n + 1`. -/
theorem finite_gaps (P : X) :
    {n : ℕ | ¬∃ F : Mero X, (∀ x, x ≠ P → 0 ≤ ord x F) ∧ ord P F = -((n : ℤ) + 1)}.Finite := by
  obtain ⟨ι, _, C, o, hP, hP0⟩ := exists_discCover P
  refine (C.finite_gaps hP hP0).subset fun n hn h => hn ?_
  obtain ⟨f, hf, hpole⟩ := h
  have hev : ∀ x, x ≠ P → ∀ᶠ y in 𝓝 x, MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) f y := fun x hx => by
    filter_upwards [isOpen_ne.eventually_mem hx] with y hy
    exact hf y hy
  have h1 := hpole.ordAt
  have h2 := ordAt_eq (mdifferentiable_chart P) (C.md o) (mem_chart_source ℂ P) hP h1.1
  have hm : f ∈ merFun X := fun x => by
    by_cases hx : x = P
    · rw [hx]; exact h2.1
    · exact (merAt_of_holomorphic (hev x hx)).meromorphicAt
  refine ⟨mk ⟨f, hm⟩, fun x hx => ?_, ?_⟩
  · rw [ord_mk]
    exact WithTop.untop₀_nonneg.2 (ordAt_nonneg_of_holomorphic (hev x hx))
  · rw [ord_mk]
    change (CompactSurface.ordAt (chartAt ℂ P) f P).untop₀ = _
    rw [h2.2, h1.2, WithTop.untop₀_coe]
    push_cast; ring

/-- **Every point gives a point of the function field.** -/
theorem ord_mem (P : X) : ord P ∈ curvePoints ℂ (Mero X) := by
  have hmul : ∀ F G : Mero X, F ≠ 0 → G ≠ 0 → ord P (F * G) = ord P F + ord P G :=
    fun F G => ord_mul P
  refine ⟨⟨hmul, fun F G => ord_add P, ?_⟩, ord_zero P, fun c hc => ord_algebraMap P hc⟩
  obtain ⟨N, hN⟩ := (finite_gaps P).bddAbove
  have hex : ∀ n, N < n → ∃ F : Mero X, F ≠ 0 ∧ ord P F = -((n : ℤ) + 1) := fun n hn => by
    by_contra h
    refine absurd (hN (a := n) ?_) (not_le.2 hn)
    rintro ⟨F, -, hF⟩
    refine h ⟨F, ?_, hF⟩
    rintro rfl
    rw [ord_zero] at hF
    omega
  obtain ⟨F, hF0, hF⟩ := hex (N + 1) (by omega)
  obtain ⟨G, hG0, hG⟩ := hex (N + 2) (by omega)
  have hi : ord P (G⁻¹) = -ord P G := by
    have h1 := hmul G G⁻¹ hG0 (inv_ne_zero hG0)
    have h2 : ord P (1 : Mero X) = 0 := by
      rw [← map_one (algebraMap ℂ (Mero X))]; exact ord_algebraMap P one_ne_zero
    rw [mul_inv_cancel₀ hG0, h2] at h1
    omega
  refine ⟨F * G⁻¹, mul_ne_zero hF0 (inv_ne_zero hG0), ?_⟩
  rw [hmul _ _ hF0 (inv_ne_zero hG0), hi, hF, hG]
  push_cast; ring

/-- The points are separated. -/
theorem ord_injective : Function.Injective (ord : X → Mero X → ℤ) := fun P Q h => by
  by_contra hne
  obtain ⟨N, hN⟩ := (finite_gaps P).bddAbove
  obtain ⟨F, h1, h2⟩ : ∃ F : Mero X, (∀ x, x ≠ P → 0 ≤ ord x F) ∧ ord P F =
      -(((N + 1 : ℕ) : ℤ) + 1) := by
    by_contra h
    exact absurd (hN h) (by omega)
  have h3 := h1 Q (Ne.symm hne)
  rw [← congrFun h F, h2] at h3
  omega

end CompactSurface
