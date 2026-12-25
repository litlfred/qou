import QOU.Transcendental.MathlibExt.CompactSurface.PoleDimension.PoleMapInjective

/-!
# `ℓ(nP)` in the function field: `poleMap_surjective`

One step towards `ell_eq`; see `PoleDimension.lean`.

Archimedean step: T3 poleMap_surjective
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch Asymptotics
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {P : X.X} {n : ℕ}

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
      obtain ⟨c, hc⟩ := (tendsto_pow_mul_iff (g := inChart (regular F) P) hm).2 h1
      refine (isBigO_coordinate.2 (hc.isBigO_one ℂ)).congr' ?_ (Eventually.of_forall fun _ => rfl)
      filter_upwards [hn P] with y hy
      rw [hy]
  refine ⟨⟨f, hf⟩, Subtype.ext ?_⟩
  refine Eq.trans ?_ (mk_regular F)
  exact mk_eq.2 hn

end CompactSurface
