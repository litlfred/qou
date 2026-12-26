import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightReduction.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightReduction.WronskianNeZero
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightReduction.CocycleVT
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightReduction.CocycleVS
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightReduction.DetOmegaExt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightReduction.OmegaExtAnalyticAt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightReduction.OmegaExtInvAnalyticAt

/-!
# Garoufalidis–Wheeler, Theorem 1.7(b), reduced to one function

-- Ref: [garoufalidis-wheeler-modular] §5.5, eqs. (250)–(252), pp. 46–47.

The cocycle of `V` at `S` has four entries, and each is an elementary function times a shift of

`J(z, τ) = g⁽⁰⁰⁾(z/τ, −1/τ) g⁽⁰¹⁾(z, τ) − τ⁻¹ g⁽⁰¹⁾(z/τ, −1/τ) g⁽⁰⁰⁾(z, τ)`,

because the Wronskian of `V` is `−q⁻¹t⁻²` (`wronskian_V`) and `(z/τ) + (−1/τ) = (z − 1)/τ`. If `J`
extends analytically to `ℂ × (ℂ ∖ (−∞, 0])`, then so does `Ω_S`, by the same formula. Its
determinant is an elementary function without zeros there, so the inverse extends too, and
Theorem 1.2(c) (`exists_extension_of_S`) gives every `γ`.

The hypothesis is what the paper proves with the state integral
`∫ Φ_b(x)² exp(−πi x² − 2πzx/b) dx`; it is proved in `GaroufalidisWheelerStateTheorem`.

Archimedean step: T1 GWTheorem17b_of_extension
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology
open QOU.QCalculus.GaroufalidisWheelerSlash
open scoped MatrixGroups

/-- **Theorem 1.7(b) from the extension of one function.** If the bilinear combination (250)
extends to a function analytic on `ℂ × (ℂ ∖ (−∞, 0])`, then Theorem 1.7(b) holds. -/
theorem GWTheorem17b_of_extension {J : ℂ → ℂ → ℂ}
    (hJ : ∀ z τ, 0 < τ.im → OffLattice z τ → J z τ = bilinearJ z τ)
    (hJa : ∀ z τ, τ ∈ slitPlane → AnalyticAt ℂ (fun p : ℂ × ℂ => J p.1 p.2) (z, τ)) :
    GWTheorem17b := by
  rw [GWTheorem17b_iff_isModular_V]
  have hE : ∀ z τ, 0 < τ.im → OffLattice z τ → omegaExt J z τ = omegaExt bilinearJ z τ := by
    intro z τ hτ hz
    have h1 := hJ z τ hτ hz
    have h2 := hJ _ τ hτ hz.add_tau
    have h3 := hJ _ τ hτ hz.sub_one
    have h4 := hJ _ τ hτ hz.sub_one.add_tau
    funext i k
    fin_cases i <;> fin_cases k <;> simp [omegaExt, h1, h2, h3, h4]
  intro γ u
  obtain ⟨H, h1, h2⟩ := exists_extension_of_S (P := ℂ) (entry := fun i k a => a i k)
    (fun i k a b => rfl) (good := fun _ => True) (mer := fun _ => False)
    (dom := fun x => 0 < x.2.2.im ∧ OffLattice x.1 x.2.2)
    (Ω := fun γ x => cocycle kappa (P := ℂ) V γ x.1 x.2.1 x.2.2) (fun _ _ _ h => h)
    (fun _ _ _ h => h)
    (fun γ x h => ⟨actT_im_pos γ h.1, h.2.act γ (jfac_ne_zero γ h.1.ne')⟩)
    (fun a b x h => cocycle_mul kappa V a b (jfac_ne_zero b h.1.ne')
      (isUnit_det_two (wronskian_ne_zero (actT_im_pos b h.1) (h.2.act b (jfac_ne_zero b h.1.ne')))))
    (fun x h => cocycle_V_T x.2.1 h.1 h.2)
    (F := fun x => omegaExt J x.1 x.2.2) (G := fun x => omegaExtInv J x.1 x.2.2)
    (fun x h => (hE _ _ h.1 h.2).trans (cocycle_V_S x.2.1 h.1 h.2).symm)
    (fun x h => by
      have hd := det_omegaExt h.1 h.2
      have h0 : x.2.2 ≠ 0 := fun h' => by simpa [h'] using h.1
      have hne : detOmegaS x.1 x.2.2 ≠ 0 := by simp [detOmegaS, h0, e_ne_zero]
      have hF := hE _ _ h.1 h.2
      funext i k
      show ∑ l, omegaExtInv J x.1 x.2.2 i l * omegaExt J x.1 x.2.2 l k = _
      simp only [omegaExtInv, hF, Fin.sum_univ_two]
      fin_cases i <;> fin_cases k <;> simp
      all_goals
        first
        | (field_simp; linear_combination hd)
        | (field_simp; ring))
    (fun x h => ⟨fun _ => omegaExt_analyticAt hJa h, False.elim⟩)
    (fun x h => ⟨fun _ => omegaExtInv_analyticAt hJa h, False.elim⟩) γ
  have an : ∀ τ ∈ cutPlane γ, ∀ z i k,
      AnalyticAt ℂ (fun p : ℂ × ℂ => H (p.1, u, p.2) i k) (z, τ) := fun τ hτ z i k =>
    AnalyticAt.comp' (g := fun x => H x i k) (f := fun p : ℂ × ℂ => (p.1, u, p.2))
      ((h2 (z, u, τ) hτ).1 trivial i k)
      (analyticAt_fst.prod (analyticAt_const.prod analyticAt_snd))
  refine ⟨{0}, fun z τ => H (z, u, τ), fun z τ hv hz => h1 _ ⟨hv.1.1, fun m n h => hz ?_⟩,
    fun τ hτ z _ => an τ hτ z, fun τ hτ i k z _ => ?_⟩
  · exact ⟨0, Finset.mem_singleton_self 0, m, n, by rw [zero_add]; exact h⟩
  · exact (AnalyticAt.comp' (g := fun p : ℂ × ℂ => H (p.1, u, p.2) i k) (f := fun w : ℂ => (w, τ)) (an τ hτ z i k)
      (analyticAt_id.prod analyticAt_const)).meromorphicAt

end QOU.QCalculus.GaroufalidisWheelerFigureEight
