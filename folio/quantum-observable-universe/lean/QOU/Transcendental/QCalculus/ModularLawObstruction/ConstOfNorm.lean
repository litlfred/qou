import QOU.Transcendental.QCalculus.ModularLawObstruction.NormNome
import QOU.Transcendental.QCalculus.ModularLawObstruction.LaurentAnalytic
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Complex.Convex
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# A Laurent polynomial of constant norm on the disc is constant

Archimedean step: T3 const_of_norm
-/

namespace QOU.Transcendental.QCalculus.ModularLaw

open Complex Filter Topology MathlibExt.ModularLaw

open LaurentPolynomial in
/-- A Laurent polynomial of constant absolute value on the punctured unit disc is constant. -/
theorem const_of_norm (P : ℂ[T;T⁻¹]) {r : ℝ}
    (h : ∀ τ : ℂ, 0 < τ.im → ‖eval₂ (RingHom.id ℂ) (nomeUnit τ) P‖ = r) : ∃ a : ℂ, P = C a := by
  obtain ⟨G, hG, hv⟩ := exists_analytic P
  have hI : I ∈ {w : ℂ | 0 < w.im} := by simp
  have hd : DifferentiableOn ℂ (fun w => G (nome w)) {w | 0 < w.im} := fun w _ => by
    have h1 : DifferentiableAt ℂ nome w := by unfold nome; fun_prop
    have h2 : DifferentiableAt ℂ G (nome w) := (hG _ (exp_ne_zero _)).differentiableAt
    exact (h2.comp w h1).differentiableWithinAt
  have hm : ∀ w : ℂ, 0 < w.im → ‖G (nome w)‖ = r := fun w hw => by
    rw [← h w hw, ← hv]; rfl
  have hc (w : ℂ) (hw : 0 < w.im) : G (nome w) = G (nome I) := by
    refine Complex.eqOn_of_isPreconnected_of_isMaxOn_norm
      (convex_halfSpace_im_gt 0).isPreconnected (isOpen_lt continuous_const continuous_im)
      hd hI (fun v hv' => ?_) hw
    simp only [Function.comp, Set.mem_ofPred_eq]
    rw [hm v hv', hm I hI]
  refine ⟨G (nome I), eq_C_of_infinite (s := Set.range fun n : ℕ => nomeUnit ((n + 1 : ℕ) * I))
    (Set.infinite_range_of_injective fun a b hab => ?_) ?_⟩
  · have h1 : ‖nome ((a + 1 : ℕ) * I)‖ = ‖nome ((b + 1 : ℕ) * I)‖ :=
      congrArg norm (congrArg Units.val hab)
    rw [norm_nome, norm_nome, Real.exp_eq_exp] at h1
    simpa [Real.pi_ne_zero] using h1
  · rintro _ ⟨n, rfl⟩
    have hn : 0 < (((n + 1 : ℕ) : ℂ) * I).im := by simp; positivity
    rw [← hv]; exact hc _ hn

end QOU.Transcendental.QCalculus.ModularLaw
