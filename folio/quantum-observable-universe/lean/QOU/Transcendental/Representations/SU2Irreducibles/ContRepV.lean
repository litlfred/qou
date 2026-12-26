import QOU.Transcendental.Representations.SU2Irreducibles.ContD
import QOU.Transcendental.Representations.SU2Irreducibles.ContC

/-!
# The irreducible representations of `SU(2)` are the `V(n)`: `cont_repV`

Part of `QOU.Transcendental.Representations.SU2Irreducibles`.

Archimedean step: T3 `cont_repV`

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/

set_option autoImplicit false

open TensorProduct Sl2Mod MeasureTheory SL2

namespace QOU.SU2

variable {G : Type*} [Group G] [TopologicalSpace G] (q : G →* SL2 ℂ)
variable {q}

namespace IsSU2

variable (h : IsSU2 q)
include h

/-- `V(n)` is a continuous representation. -/
lemma cont_repV (n : ℕ) (v : Fin (n + 1) → ℂ) : Continuous fun x => repV n (q x) v := by
  have he := LinearMap.isClosedEmbedding_of_injective (f := form (K := ℂ) n)
    (LinearMap.ker_eq_bot.2 (form_injective n))
  rw [he.isEmbedding.continuous_iff]
  refine continuous_pi fun z => ?_
  have : (fun x => (form n ∘ fun x => repV n (q x) v) x z) = fun x =>
      ∑ i : Fin (n + 1), v i * ((n.choose i : ℂ) *
        (((q x).a * z.1 + (q x).c * z.2) ^ (n - i.val) *
          ((q x).b * z.1 + (q x).d * z.2) ^ i.val)) := by
    funext x
    rw [Function.comp_apply, form_repV, subst_apply, form_apply]
  rw [this]
  have ha := h.cont_a; have hb := h.cont_b; have hc := h.cont_c; have hd := h.cont_d
  fun_prop

end IsSU2

end QOU.SU2
