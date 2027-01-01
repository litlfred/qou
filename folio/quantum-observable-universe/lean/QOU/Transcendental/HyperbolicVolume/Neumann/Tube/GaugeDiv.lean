import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.SmoothTurn
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.WedgeGrad
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.DlogOfExp
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv

/-!
# The change of the density under a rotation of the frame

Archimedean step: T3 density_turn
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- **The densities of two frames that differ by a rotation** differ by the divergence of the 2-form `h' ∧ h` of their connection forms. -/
theorem density_turn {β β' : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p)
    (hβ' : ∀ i j, ContDiffAt ℝ 2 (fun q => β' q i j) p) (h : ∀ᶠ q in 𝓝 p, ∃ u : Circle, SameFrame (β' q) (β q * rotation u)) :
    (∀ᶠ q in 𝓝 p, ∀ x : Fin 2 → ℂ, columnForm x β q ≠ 0 → columnForm x β' q ≠ 0 ∧ ∀ k, dlogForm x β' q k + diagForm β' q k = dlogForm x β q k + diagForm β q k) ∧
    (∀ i, DifferentiableAt ℝ (fun q => wedge (diagForm β' q) (diagForm β q) i) p) ∧
    density β' p = density β p + div (fun q => wedge (diagForm β' q) (diagForm β q)) p := by
  obtain ⟨v, hv⟩ := exists_smooth_turn hβ hβ' h
  have hev : ∀ {β : (Fin 3 → ℝ) → SL2C}, (∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p) → ∀ᶠ q in 𝓝 p, ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) q := fun h =>
    eventually_all.2 fun i => eventually_all.2 fun j => (h i j).eventually (by simp)
  have hdf : ∀ {β : (Fin 3 → ℝ) → SL2C} {q}, (∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) q) → ∀ i j, DifferentiableAt ℝ (fun q => β q i j) q :=
    fun h i j => (h i j).differentiableAt (by norm_num)
  have hcg : ∀ {β β' : (Fin 3 → ℝ) → SL2C} {q}, (∀ᶠ r in 𝓝 q, β r = β' r) → ∀ k, logDeriv β q k = logDeriv β' q k := fun {β β' q} h k => by
    have h1 : partialDeriv β q k = partialDeriv β' q k := by
      funext i j
      rw [partialDeriv, partialDeriv, Filter.EventuallyEq.fderiv_eq (h.mono fun r hr => by show (β r) i j = (β' r) i j; rw [hr])]
    simp only [logDeriv, h1, h.self_of_nhds]
  have key : ∀ᶠ q in 𝓝 p, ∀ x : Fin 2 → ℂ, columnForm x β q ≠ 0 → columnForm x β' q ≠ 0 ∧ ∀ k, dlogForm x β' q k + diagForm β' q k = dlogForm x β q k + diagForm β q k := by
    filter_upwards [hv.eventually_nhds, hev hβ, hev hβ'] with q h1 h2 h3 x hx
    obtain ⟨e1, -, φ, hφ⟩ := h1.self_of_nhds
    obtain ⟨a, b, c, d⟩ := rotation_entries (v q)
    have hs := star_mul_circle (v q)
    have f1 : columnForm x β' q = star (v q : ℂ) * columnForm x β q := by
      simp only [columnForm, e1, mul_entry, b, d]; ring
    have f0 : x 0 * β' q 0 0 + x 1 * β' q 1 0 = v q * (x 0 * β q 0 0 + x 1 * β q 1 0) := by
      simp only [e1, mul_entry, a, c]; ring
    have hs0 : star (v q : ℂ) ≠ 0 := left_ne_zero_of_mul (by rw [hs]; exact one_ne_zero)
    have hx' : columnForm x β' q ≠ 0 := by rw [f1]; exact mul_ne_zero hs0 hx
    refine ⟨hx', fun k => ?_⟩
    have g1 := (partial_columnForm (hdf h2) x k).2
    have g2 := (partial_columnForm (hdf h3) x k).2
    have g3 : logDeriv β' q k = _ := (hcg (h1.mono fun r hr => hr.1) k).trans (logDeriv_mul_rotation (hdf h2) hφ k)
    have g4 : logDeriv β' q k 1 = star (v q : ℂ) ^ 2 * logDeriv β q k 1 := by rw [g3]; rfl
    have key : ∀ {f f' g L H H' : ℂ} {s w : ℂ}, f ≠ 0 → s ≠ 0 → f' = s * f → s * w = 1 →
        (-H' * f' + s ^ 2 * L * (w * g)) / f' + H' = (-H * f + L * g) / f + H := fun {f f' g L H H' s w} hf hs e e' => by
      rw [e]; field_simp; linear_combination L * g * e'
    simp only [dlogForm, diagForm]
    rw [g1, g2, g4, f0]
    exact key hx hs0 f1 hs
  refine ⟨key, ?_⟩
  obtain ⟨x, hx⟩ : ∃ x : Fin 2 → ℂ, columnForm x β p ≠ 0 := by
    by_contra hc
    push_neg at hc
    have h1 := hc ![1, 0]
    have h2 := hc ![0, 1]
    simp [columnForm] at h1 h2
    have h3 := sl_det (β p)
    rw [h1, h2] at h3
    simp at h3
  have hcf : ∀ {β : (Fin 3 → ℝ) → SL2C}, (∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p) → ContDiffAt ℝ 2 (columnForm x β) p := fun h =>
    (contDiffAt_const.mul (h 0 1)).add (contDiffAt_const.mul (h 1 1))
  -- near `p` the logarithmic differential is a gradient
  have hlog : ∀ {β : (Fin 3 → ℝ) → SL2C}, (∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p) → columnForm x β p ≠ 0 →
      ∃ l : (Fin 3 → ℝ) → ℂ, ContDiffAt ℝ 2 l p ∧ ∀ᶠ q in 𝓝 p, dlogForm x β q = grad l q := fun {β} hβ hx => by
    have h1 : ContDiffAt ℝ 2 (fun q => columnForm x β q / columnForm x β p) p := (hcf hβ).div_const _
    have h2 : columnForm x β p / columnForm x β p ∈ Complex.slitPlane := by rw [div_self hx]; exact Complex.one_mem_slitPlane
    have h3 : ContDiffAt ℝ 2 Complex.log (columnForm x β p / columnForm x β p) := (Complex.contDiffAt_log (n := 2) h2).restrict_scalars ℝ
    have h4 : ContDiffAt ℝ 2 (fun q => Complex.log (columnForm x β q / columnForm x β p) + Complex.log (columnForm x β p)) p :=
      (ContDiffAt.comp (g := Complex.log) p h3 h1).add contDiffAt_const
    refine ⟨_, h4, ?_⟩
    filter_upwards [(hcf hβ).continuousAt.eventually_ne hx, hev hβ, h4.eventually (by simp),
      ((hcf hβ).continuousAt.eventually_ne hx).eventually_nhds] with q h5 h6 h7 h8
    funext k
    refine dlogForm_eq_fderiv (hdf h6) h5 (h7.differentiableAt (by norm_num)) (h8.mono fun r hr => ?_) k
    rw [two_mul, Complex.exp_add, Complex.exp_add, Complex.exp_log (div_ne_zero hr hx), Complex.exp_log hx, div_mul_cancel₀ _ hx]; ring
  have hx' := (key.self_of_nhds x hx).1
  obtain ⟨l, hl, el⟩ := hlog hβ hx
  obtain ⟨l', hl', el'⟩ := hlog hβ' hx'
  obtain ⟨w1, w2⟩ := div_wedge_grad hl' hl
  have hDd : ∀ {β : (Fin 3 → ℝ) → SL2C}, (∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p) → ∀ k, DifferentiableAt ℝ (fun q => diagForm β q k) p := fun hβ k =>
    ((IsLift.of_contDiffAt hβ).contDiffAt_logDeriv k 0).differentiableAt one_ne_zero
  have hw : ∀ {a b : (Fin 3 → ℝ) → Fin 3 → ℂ}, (∀ k, DifferentiableAt ℝ (fun q => a q k) p) → (∀ k, DifferentiableAt ℝ (fun q => b q k) p) →
      ∀ i, DifferentiableAt ℝ (fun q => wedge (a q) (b q) i) p := fun {a b} ha hb i => by
    fin_cases i
    exacts [((ha 1).mul (hb 2)).sub ((ha 2).mul (hb 1)), ((ha 2).mul (hb 0)).sub ((ha 0).mul (hb 2)), ((ha 0).mul (hb 1)).sub ((ha 1).mul (hb 0))]
  have hdg : ∀ {l : (Fin 3 → ℝ) → ℂ}, ContDiffAt ℝ 2 l p → ∀ k, DifferentiableAt ℝ (fun q => grad l q k) p := fun hl k =>
    (((hl.fderiv_right (m := 1) (by norm_num)).clm_apply contDiffAt_const).differentiableAt one_ne_zero)
  have hW := hw (hDd hβ') (hDd hβ)
  have hS := hw (hDd hβ) (hdg hl)
  refine ⟨hW, ?_⟩
  have hcongr : ∀ {A B : (Fin 3 → ℝ) → Fin 3 → ℂ}, (∀ᶠ q in 𝓝 p, A q = B q) → div A p = div B p := fun h =>
    Finset.sum_congr rfl fun i _ => by rw [Filter.EventuallyEq.fderiv_eq (h.mono fun q hq => congrFun hq i)]
  have hadd : ∀ {A B : (Fin 3 → ℝ) → Fin 3 → ℂ}, (∀ i, DifferentiableAt ℝ (fun q => A q i) p) → (∀ i, DifferentiableAt ℝ (fun q => B q i) p) →
      div (fun q i => A q i + B q i) p = div A p + div B p := fun ha hb => by
    simp only [div]
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => by rw [fderiv_fun_add (ha i) (hb i)]; rfl
  have e1 : density β p = div (fun q => wedge (diagForm β q) (grad l q)) p := by
    rw [density_eq_div_symbol hβ hx]
    exact hcongr (el.mono fun q hq => by rw [symbolField, hq])
  have e2 : div (symbolField x β') p + div (fun q => wedge (grad l' q) (grad l q)) p =
      div (fun q => wedge (diagForm β q) (grad l q)) p + div (fun q => wedge (diagForm β' q) (diagForm β q)) p := by
    have hS' : ∀ i, DifferentiableAt ℝ (fun q => symbolField x β' q i) p := fun i => by
      refine (hw (hDd hβ') (hdg hl') i).congr_of_eventuallyEq ?_
      filter_upwards [el'] with q hq
      rw [symbolField, hq]
    rw [← hadd hS' w1, ← hadd hS hW]
    refine hcongr ?_
    filter_upwards [key, el, el', (hcf hβ).continuousAt.eventually_ne hx] with q h1 h2 h3 h4
    have h5 := (h1 x h4).2
    rw [h2, h3] at h5
    have h6 : ∀ k, diagForm β' q k = grad l q k + diagForm β q k - grad l' q k := fun k => by linear_combination h5 k
    funext i
    rw [symbolField, h3]
    fin_cases i <;> simp [wedge, h6] <;> ring
  rw [density_eq_div_symbol hβ' hx', e1]
  linear_combination e2 - w2

end QOU.HyperbolicVolume.Neumann
