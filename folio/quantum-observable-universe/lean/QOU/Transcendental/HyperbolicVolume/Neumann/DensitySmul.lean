import QOU.Transcendental.HyperbolicVolume.Neumann.DensityComp
import QOU.Transcendental.HyperbolicVolume.Neumann.LinkComplementDense
import QOU.Transcendental.HyperbolicVolume.Neumann.PoincareExtJacobian

/-!
# The Chern–Simons density of a frame field is a form on the quotient `ℍ³/Γ`

Let `κ` be the density of a special singular frame field. Then `κ p · p₂³` is invariant under `Γ`, outside the link. So the 3-form
`κ dx ∧ dy ∧ dt` descends to `ℍ³/Γ`. The frame field is equivariant up to sign, the sign is locally constant, and the form is invariant
under left translations.

Archimedean step: T3 FrameField.IsDensity.smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- Two matrices do not give the same frame on an open set. -/
theorem eventually_not_sameFrame {X : Type*} [TopologicalSpace X] {u v : X → SL2C} {p : X} (hu : ∀ i j, ContinuousAt (fun q => u q i j) p)
    (hv : ∀ i j, ContinuousAt (fun q => v q i j) p) (h : ¬ SameFrame (u p) (v p)) : ∀ᶠ q in 𝓝 p, ¬ SameFrame (u q) (v q) := by
  obtain ⟨h1, h2⟩ := not_or.1 h
  obtain ⟨i, j, hij⟩ : ∃ i j, u p i j - v p i j ≠ 0 := by
    by_contra hc
    push_neg at hc
    exact h1 (Matrix.SpecialLinearGroup.ext _ _ fun i j => sub_eq_zero.1 (hc i j))
  obtain ⟨k, l, hkl⟩ : ∃ k l, u p k l + v p k l ≠ 0 := by
    by_contra hc
    push_neg at hc
    exact h2 (Matrix.SpecialLinearGroup.ext _ _ fun i j => eq_neg_of_add_eq_zero_left (hc i j))
  filter_upwards [((hu i j).sub (hv i j)).eventually_ne hij, ((hu k l).add (hv k l)).eventually_ne hkl] with q h3 h4
  rintro (h5 | h5)
  · exact h3 (by rw [h5]; exact sub_self _)
  · exact h4 (by rw [h5]; exact neg_add_cancel _)

/-- The sign between two continuous lifts of a frame field is locally constant. -/
theorem eventually_eq_or_neg {X : Type*} [TopologicalSpace X] {u v : X → SL2C} {p : X} (hu : ∀ i j, ContinuousAt (fun q => u q i j) p)
    (hv : ∀ i j, ContinuousAt (fun q => v q i j) p) (h : ∀ᶠ q in 𝓝 p, SameFrame (u q) (v q)) :
    (∀ᶠ q in 𝓝 p, u q = v q) ∨ ∀ᶠ q in 𝓝 p, u q = -v q := by
  obtain ⟨i, j, hij⟩ : ∃ i j, v p i j ≠ 0 := by
    by_contra hc
    push_neg at hc
    have h1 := (Matrix.det_fin_two (v p : Matrix (Fin 2) (Fin 2) ℂ)).symm.trans (v p).2
    rw [hc, hc 0 1, zero_mul, zero_mul, sub_zero] at h1
    exact zero_ne_one h1
  rcases h.self_of_nhds with h0 | h0
  · left
    have h1 : ∀ᶠ q in 𝓝 p, u q i j + v q i j ≠ 0 := ((hu i j).add (hv i j)).eventually_ne (by
      rw [h0, ← two_mul]; exact mul_ne_zero two_ne_zero hij)
    filter_upwards [h, h1] with q h2 h3
    refine h2.resolve_right fun h4 => h3 ?_
    rw [h4]; exact neg_add_cancel _
  · right
    have h1 : ∀ᶠ q in 𝓝 p, u q i j - v q i j ≠ 0 := ((hu i j).sub (hv i j)).eventually_ne (by
      rw [h0]
      show -(v p i j) - v p i j ≠ 0
      rw [← neg_add', ← two_mul]; exact neg_ne_zero.2 (mul_ne_zero two_ne_zero hij))
    filter_upwards [h, h1] with q h2 h3
    refine h2.resolve_left fun h4 => h3 ?_
    rw [h4]; exact sub_self _

theorem SameFrame.mul_left {g g' : SL2C} (h : SameFrame g g') (k : SL2C) : SameFrame (k * g) (k * g') :=
  h.imp (fun h => by rw [h]) fun h => by rw [h, mul_neg]

theorem SameFrame.symm {g g' : SL2C} (h : SameFrame g g') : SameFrame g' g :=
  h.imp (fun h => h.symm) fun h => by rw [h, neg_neg]

theorem SameFrame.trans {g g' g'' : SL2C} (h : SameFrame g g') (h' : SameFrame g' g'') : SameFrame g g'' := by
  rcases h with rfl | rfl <;> rcases h' with rfl | rfl
  exacts [.inl rfl, .inr rfl, .inr rfl, .inl (neg_neg _)]

variable {Γ : Subgroup SL2C}

/-- The complement of the link is invariant. -/
theorem FrameField.smul_mem (S : FrameField Γ) {γ : SL2C} (hγ : γ ∈ Γ) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace \ S.link) :
    γ • p ∈ upperHalfSpace \ S.link := by
  refine ⟨(mobiusSMul_mem_iff γ p).2 hp.1, fun h => hp.2 ?_⟩
  obtain ⟨j, x, δ, hδ, e⟩ := (S.mem_link _).1 h
  exact (S.mem_link _).2 ⟨j, x, γ⁻¹ * δ, Γ.mul_mem (Γ.inv_mem hγ) hδ, by rw [mul_smul, ← e, inv_smul_smul]⟩

/-- **The density of a frame field times `t³` is invariant under `Γ`.** -/
theorem FrameField.IsDensity.smul {S : FrameField Γ} {κ : (Fin 3 → ℝ) → ℂ} (hκ : S.IsDensity κ) {γ : SL2C} (hγ : γ ∈ Γ)
    {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace \ S.link) : κ (γ • p) * ((γ • p) 2 : ℂ) ^ 3 = κ p * (p 2 : ℂ) ^ 3 := by
  have hp' := S.smul_mem hγ hp
  obtain ⟨U, β, hU, hpU, hβ, hs⟩ := S.smooth p hp
  obtain ⟨U', β', hU', hpU', hβ', hs'⟩ := S.smooth _ hp'
  obtain ⟨L, hL, hdet⟩ := hasFDerivAt_poincareExt γ.2 p hp.1
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  have hφ : HasFDerivAt (fun q => γ • q) L p := hL.congr_of_eventuallyEq (by
    filter_upwards [hopen.mem_nhds hp.1] with q hq using mobiusSMul_of_mem hq)
  have d1 : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) p := fun i j =>
    ((hβ i j).contDiffAt (hU.mem_nhds hpU)).differentiableAt (by simp)
  have d2 : ∀ i j, DifferentiableAt ℝ (fun q => β' q i j) (γ • p) := fun i j =>
    ((hβ' i j).contDiffAt (hU'.mem_nhds hpU')).differentiableAt (by simp)
  have hγβ : ∀ q, (∀ i j, ContinuousAt (fun q => β q i j) q) → ∀ i j, ContinuousAt (fun q => (γ * β q) i j) q := fun q hq i j => by
    refine ((continuousAt_const.mul (hq 0 j)).add (continuousAt_const.mul (hq 1 j))).congr
      (Eventually.of_forall fun q => ?_) (f := fun q => γ i 0 * β q 0 j + γ i 1 * β q 1 j)
    simp [Matrix.mul_apply, Fin.sum_univ_two]
  have hγc : ∀ q ∈ upperHalfSpace, ContinuousAt (fun q => γ • q) q := fun q hq => by
    obtain ⟨M, hM, -⟩ := hasFDerivAt_poincareExt γ.2 q hq
    refine hM.continuousAt.congr ?_
    filter_upwards [hopen.mem_nhds hq] with r hr using (mobiusSMul_of_mem hr).symm
  have hW : ∀ᶠ q in 𝓝 p, q ∈ U ∧ γ • q ∈ U' ∧ q ∈ upperHalfSpace :=
    Eventually.and (hU.mem_nhds hpU) (Eventually.and ((hγc p hp.1).preimage_mem_nhds (hU'.mem_nhds hpU')) (hopen.mem_nhds hp.1))
  have hsame : ∀ᶠ q in 𝓝 p, SameFrame (β' (γ • q)) (γ * β q) := by
    filter_upwards [hW.eventually_nhds] with q hq
    by_contra hc
    obtain ⟨h1, h2, h3⟩ := hq.self_of_nhds
    have h4 := eventually_not_sameFrame (u := fun q => β' (γ • q)) (v := fun q => γ * β q) (p := q)
      (fun i j => ContinuousAt.comp (f := fun q => γ • q) (g := fun q => β' q i j)
        ((hβ' i j).continuousOn.continuousAt (hU'.mem_nhds h2)) (hγc q h3))
      (hγβ q fun i j => (hβ i j).continuousOn.continuousAt (hU.mem_nhds h1)) hc
    obtain ⟨r, ⟨h5, h6, h7, h8⟩, h9⟩ := S.exists_notMem_link (h4.and hq)
    exact h5 (((hs' _ h7).symm.trans (S.equivariant γ hγ r ⟨h8, h9⟩)).trans ((hs r h6).mul_left γ))
  have hdens : κ p = L.det * κ (γ • p) := by
    rw [hκ p hp U β hU hpU hβ hs, hκ _ hp' U' β' hU' hpU' hβ' hs']
    rcases eventually_eq_or_neg (fun i j => (d2 i j).continuousAt.comp hφ.continuousAt)
        (hγβ p fun i j => (d1 i j).continuousAt) hsame with h | h
    · exact density_of_comp γ hφ d2 d1 h
    · exact density_of_comp (-γ) hφ d2 d1 (h.mono fun q hq => by rw [hq, neg_mul])
  have hdet' : (L.det : ℂ) * (p 2 : ℂ) ^ 3 = ((γ • p) 2 : ℂ) ^ 3 := by
    have : (γ • p) 2 = QOU.Core.QuaternionPoincare.poincareExt γ p 2 := congrFun (mobiusSMul_of_mem hp.1) 2
    rw [this]; exact_mod_cast hdet
  rw [hdens, ← hdet']
  ring

end QOU.HyperbolicVolume.Neumann
