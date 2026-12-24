import QOU.Transcendental.MathlibExt.CompactSurface.Differential
import QOU.Transcendental.MathlibExt.CompactSurface.PoleSpace
import Mathlib.Analysis.Complex.RemovableSingularity

/-!
# `ℓ(nP)` in the function field

`ell_eq`: the space of the functions that are holomorphic outside `P` with a pole of order at most
`n` at `P` has the same dimension as `poleSpace P n` in the field of meromorphic functions.

Archimedean step: T3 ell_eq
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Set Filter Topology RiemannRoch Asymptotics
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {P : X.X} {n : ℕ}

theorem isBigO_coordinate {f : X.X → ℂ} :
    ((fun x => (chartAt ℂ P x - chartAt ℂ P P) ^ n * f x) =O[𝓝[≠] P] fun _ => (1 : ℂ)) ↔
      (fun w => (w - chartAt ℂ P P) ^ n * inChart f P w) =O[𝓝[≠] (chartAt ℂ P P)]
        fun _ => (1 : ℂ) := by
  have hP := mem_chart_source ℂ P
  have hPt := mem_chart_target ℂ P
  constructor
  · intro h
    refine (h.comp_tendsto (tendsto_coordinate_symm hP)).congr' ?_
        (Eventually.of_forall fun _ => rfl)
    filter_upwards [mem_nhdsWithin_of_mem_nhds ((chartAt ℂ P).open_target.mem_nhds hPt)] with w hw
    simp only [Function.comp_apply, (chartAt ℂ P).right_inv hw, inChart]
  · intro h
    refine (h.comp_tendsto (tendsto_coordinate hP)).congr' ?_ (Eventually.of_forall fun _ => rfl)
    filter_upwards [mem_nhdsWithin_of_mem_nhds ((chartAt ℂ P).open_source.mem_nhds hP)] with x hx
    simp only [Function.comp_apply, inChart, (chartAt ℂ P).left_inv hx]

theorem order_pow_mul {g : ℂ → ℂ} {z : ℂ} (hm : MeromorphicAt g z) :
    0 ≤ meromorphicOrderAt (fun w => (w - z) ^ n * g w) z ↔
      ((-(n : ℤ) : ℤ) : WithTop ℤ) ≤ meromorphicOrderAt g z := by
  have h1 : AnalyticAt ℂ (fun w : ℂ => (w - z) ^ n) z := (analyticAt_id.sub analyticAt_const).pow n
  have h2 : meromorphicOrderAt (fun w : ℂ => (w - z) ^ n) z = ((n : ℤ) : WithTop ℤ) :=
    (meromorphicOrderAt_eq_int_iff h1.meromorphicAt).2 ⟨fun _ => 1, analyticAt_const, one_ne_zero,
      Eventually.of_forall fun w => by rw [zpow_natCast, smul_eq_mul, mul_one]⟩
  have h3 := meromorphicOrderAt_mul h1.meromorphicAt hm
  change 0 ≤ meromorphicOrderAt ((fun w : ℂ => (w - z) ^ n) * g) z ↔ _
  rw [h3, h2]
  induction meromorphicOrderAt g z using WithTop.recTopCoe with
  | top => simp
  | coe o =>
    rw [← WithTop.coe_add, ← WithTop.coe_zero, WithTop.coe_le_coe, WithTop.coe_le_coe]
    omega

/-- Bounded growth and orders. -/
theorem order_of_isBigO {g : ℂ → ℂ} {z : ℂ} (hd : ∀ᶠ w in 𝓝[≠] z, DifferentiableAt ℂ g w)
    (h : (fun w => (w - z) ^ n * g w) =O[𝓝[≠] z] fun _ => (1 : ℂ)) :
    MeromorphicAt g z ∧ ((-(n : ℤ) : ℤ) : WithTop ℤ) ≤ meromorphicOrderAt g z := by
  set G : ℂ → ℂ := fun w => (w - z) ^ n * g w with hG
  have hGd : ∀ᶠ w in 𝓝[≠] z, DifferentiableAt ℂ G w := hd.mono fun w hw =>
    ((differentiableAt_id.sub_const z).pow n).mul hw
  have hb : IsBoundedUnder (· ≤ ·) (𝓝[≠] z) fun w => ‖G w - G z‖ := by
    have h1 : (fun w => G w - G z) =O[𝓝[≠] z] fun _ => (1 : ℂ) :=
      h.sub (isBigO_const_const _ one_ne_zero _)
    exact (isBigO_one_iff ℂ).1 h1
  have ht := Complex.tendsto_limUnder_of_differentiable_on_punctured_nhds_of_bounded_under hGd hb
  set c := limUnder (𝓝[≠] z) G
  have hu : ∀ᶠ w in 𝓝[≠] z, Function.update G z c w = G w :=
    eventually_nhdsWithin_of_forall fun w hw => Function.update_of_ne hw _ _
  have hGm : MeromorphicAt G z := by
    refine MeromorphicAt.congr (AnalyticAt.meromorphicAt
      (Complex.analyticAt_of_differentiable_on_punctured_nhds_of_continuousAt ?_
        (continuousAt_update_same.2 ht))) hu
    filter_upwards [hGd, self_mem_nhdsWithin] with w h1 h2
    refine h1.congr_of_eventuallyEq ?_
    filter_upwards [isOpen_compl_singleton.mem_nhds h2] with v hv
    exact Function.update_of_ne hv _ _
  have hgm : MeromorphicAt g z := by
    have h1 : MeromorphicAt (fun w : ℂ => (w - z) ^ (-(n : ℤ))) z :=
      ((MeromorphicAt.id _).sub (MeromorphicAt.const _ _)).zpow _
    refine (h1.mul hGm).congr ?_
    filter_upwards [self_mem_nhdsWithin] with w hw
    have h2 : w - z ≠ 0 := sub_ne_zero.2 hw
    change (w - z) ^ (-(n : ℤ)) * ((w - z) ^ n * g w) = g w
    rw [zpow_neg, zpow_natCast, inv_mul_cancel_left₀ (pow_ne_zero _ h2)]
  exact ⟨hgm, (order_pow_mul hgm).1 ((tendsto_nhds_iff_meromorphicOrderAt_nonneg hGm).1 ⟨c, ht⟩)⟩

theorem isBigO_of_order {g : ℂ → ℂ} {z : ℂ} (hm : MeromorphicAt g z)
    (h : ((-(n : ℤ) : ℤ) : WithTop ℤ) ≤ meromorphicOrderAt g z) :
    (fun w => (w - z) ^ n * g w) =O[𝓝[≠] z] fun _ => (1 : ℂ) := by
  have h1 : MeromorphicAt (fun w => (w - z) ^ n * g w) z :=
    (((MeromorphicAt.id _).sub (MeromorphicAt.const _ _)).pow n).mul hm
  obtain ⟨c, hc⟩ := (tendsto_nhds_iff_meromorphicOrderAt_nonneg h1).2 ((order_pow_mul hm).2 h)
  exact hc.isBigO_one ℂ

/-- Functions with one pole are meromorphic. -/
theorem polesAt_mem {f : X.X → ℂ} (hf : f ∈ polesAt X P n) : f ∈ merFun X.X ∧
    ((-(n : ℤ) : ℤ) : WithTop ℤ) ≤ ordAt (chartAt ℂ P) f P := by
  have h1 : ∀ x, x ≠ P → ∀ᶠ y in 𝓝 x, MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) f y := fun x hx => by
    filter_upwards [isOpen_ne.mem_nhds hx] with y hy using hf.2.1 y hy
  have h2 := order_of_isBigO (n := n) (g := inChart f P) (z := chartAt ℂ P P) (by
    have hPt := mem_chart_target ℂ P
    filter_upwards [self_mem_nhdsWithin,
      mem_nhdsWithin_of_mem_nhds ((chartAt ℂ P).open_target.mem_nhds hPt)] with w hw hwt
    have h3 : (chartAt ℂ P).symm w ≠ P := fun h => hw
      ((chartAt ℂ P).right_inv hwt ▸ congrArg (chartAt ℂ P) h)
    have h4 := differentiableAt_coordinate (mdifferentiable_chart P)
      ((chartAt ℂ P).map_target hwt) (hf.2.1 _ h3)
    rwa [(chartAt ℂ P).right_inv hwt] at h4) (isBigO_coordinate.1 hf.2.2)
  refine ⟨fun x => ?_, h2.2⟩
  by_cases hx : x = P
  · rw [hx]; exact h2.1
  · exact (merAt_of_holomorphic (h1 x hx)).meromorphicAt

theorem mk_mem_poleSpace {f : X.X → ℂ} (hf : f ∈ polesAt X P n) :
    mk ⟨f, (polesAt_mem hf).1⟩ ∈ poleSpace P n := by
  by_cases h0 : mk (⟨f, (polesAt_mem hf).1⟩ : merFun X.X) = 0
  · rw [h0]; exact zero_mem _
  refine ⟨fun x hx => .inr ?_, .inr ?_⟩
  · have h1 := ordAt_nonneg_of_holomorphic (f := f) (x := x) (by
      filter_upwards [isOpen_ne.mem_nhds hx] with y hy using hf.2.1 y hy)
    rw [show ordAt (chartAt ℂ x) f x = _ from coe_ord h0 x] at h1
    exact_mod_cast h1
  · have h1 := (polesAt_mem hf).2
    rw [show ordAt (chartAt ℂ P) f P = _ from coe_ord h0 P] at h1
    exact_mod_cast h1

/-- The class of a function with one pole. -/
noncomputable def poleMap (P : X.X) (n : ℕ) : polesAt X P n →ₗ[ℂ] poleSpace P n where
  toFun f := ⟨mk ⟨f.1, (polesAt_mem f.2).1⟩, mk_mem_poleSpace f.2⟩
  map_add' f g := Subtype.ext (map_add mk (⟨f.1, (polesAt_mem f.2).1⟩ : merFun X.X)
    ⟨g.1, (polesAt_mem g.2).1⟩)
  map_smul' c f := Subtype.ext (map_smul mk c (⟨f.1, (polesAt_mem f.2).1⟩ : merFun X.X))

theorem poleMap_injective : Function.Injective (poleMap P n) := by
  refine (injective_iff_map_eq_zero _).2 fun f hf => Subtype.ext (funext fun x => ?_)
  by_cases hx : x = P
  · rw [hx]; exact f.2.1
  have h1 := mk_eq_zero.1 (congrArg Subtype.val hf) x
  haveI := neBot_punctured x
  have h2 := (f.2.2.1 x hx).continuousAt.tendsto.mono_left (nhdsWithin_le_nhds (s := {x}ᶜ))
  exact tendsto_nhds_unique (h2.congr' h1) tendsto_const_nhds

theorem poleMap_surjective : Function.Surjective (poleMap P n) := by
  rintro ⟨F, hF⟩
  let f : X.X → ℂ := Set.indicator {P}ᶜ (regular F)
  have hfe : ∀ x, x ≠ P → f x = regular F x := fun x hx => Set.indicator_of_mem hx _
  have hn : ∀ x : X.X, ∀ᶠ y in 𝓝[≠] x, f y = regular F y := fun x => by
    by_cases hx : x = P
    · subst hx
      filter_upwards [self_mem_nhdsWithin] with y hy using hfe y hy
    · filter_upwards [mem_nhdsWithin_of_mem_nhds (isOpen_ne.mem_nhds hx)] with y hy using hfe y hy
  have hf : f ∈ polesAt X P n := by
    refine ⟨Set.indicator_of_notMem (fun h : P ∈ ({P}ᶜ : Set X.X) => h rfl) _, fun x hx => ?_, ?_⟩
    · have h0 : 0 ≤ ord x F := (hF.1 x hx).elim (fun h => by rw [h, ord_zero]) id
      refine (regular_mdifferentiableAt h0).congr_of_eventuallyEq ?_
      filter_upwards [isOpen_ne.mem_nhds hx] with y hy using hfe y hy
    · have hm := regular_mem F P
      have h1 : ((-(n : ℤ) : ℤ) : WithTop ℤ) ≤ ordAt (chartAt ℂ P) (regular F) P := by
        by_cases h0 : F = 0
        · have h2 := mk_eq_zero.1 ((mk_regular F).trans h0) P
          have h3 : ordAt (chartAt ℂ P) (regular F) P = ⊤ := meromorphicOrderAt_eq_top_iff.2
            ((eventually_coordinate (mem_chart_source ℂ P) (p := fun y => regular F y = 0)).2 h2)
          rw [h3]; exact le_top
        · rw [show ordAt (chartAt ℂ P) (regular F) P = _ from ordAt_eq_of_mk (mk_regular F) h0 P]
          exact_mod_cast hF.2.resolve_left h0
      refine (isBigO_coordinate.2 (isBigO_of_order (g := inChart (regular F) P) hm h1)).congr'
        ?_ (Eventually.of_forall fun _ => rfl)
      filter_upwards [hn P] with y hy
      rw [hy]
  refine ⟨⟨f, hf⟩, Subtype.ext ?_⟩
  refine Eq.trans ?_ (mk_regular F)
  exact mk_eq.2 hn

/-- **`ℓ(nP)` in the function field.** -/
theorem ell_eq : ell X P n = Module.finrank ℂ (poleSpace P n) :=
  (LinearEquiv.ofBijective (poleMap P n) ⟨poleMap_injective, poleMap_surjective⟩).finrank_eq

end CompactSurface
