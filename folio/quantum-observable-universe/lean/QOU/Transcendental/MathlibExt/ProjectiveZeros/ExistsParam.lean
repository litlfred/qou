/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.ProjectiveZeros.HasStrictFDerivAtEval

set_option autoImplicit false

/-!
# Holomorphic parameters: `exists_param`

Archimedean step: T3 `exists_param`
-/

open MvPolynomial Topology ContDiff

namespace ProjectiveZeros

/-- **A holomorphic parameter near a smooth point.** Let `v` be a common zero of `m` polynomials in `m + 2` variables with `v l = 1`, and
let the tangent vectors `w` at `v` with `w l = w i = 0` be zero. Then near `v` the zeros with `l`-th coordinate `1` are the values of an
analytic map `g` of the `i`-th coordinate. -/
theorem exists_param {m : ℕ} (P : Fin m → MvPolynomial (Fin (m + 2)) ℂ) {v : Fin (m + 2) → ℂ} {l i : Fin (m + 2)}
    (hi : ∀ w : Fin (m + 2) → ℂ, (∀ j, ∑ a, eval v (pderiv a (P j)) * w a = 0) → w l = 0 → w i = 0 → w = 0) :
    ∃ (U : Set (Fin (m + 2) → ℂ)) (T : Set ℂ) (g : ℂ → Fin (m + 2) → ℂ), IsOpen U ∧ v ∈ U ∧ IsOpen T ∧ AnalyticOnNhd ℂ g T ∧
      (∀ y ∈ U, (∀ j, eval y (P j) = 0) → y l = 1 → y i ∈ T ∧ g (y i) = y) ∧
      ∀ z ∈ T, g z ∈ U ∧ (∀ j, eval (g z) (P j) = 0) ∧ g z l = 1 ∧ g z i = z := by
  set Φ : (Fin (m + 2) → ℂ) → (Fin m → ℂ) × ℂ × ℂ := fun y => (fun j => eval y (P j), y l, y i)
  set L : (Fin (m + 2) → ℂ) →L[ℂ] (Fin m → ℂ) × ℂ × ℂ := (ContinuousLinearMap.pi fun j => ∑ a, eval v (pderiv a (P j)) •
    ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin (m + 2) => ℂ) a).prod
      ((ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin (m + 2) => ℂ) l).prod
        (ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin (m + 2) => ℂ) i))
  have hΦ : HasStrictFDerivAt Φ L v := (hasStrictFDerivAt_pi.2 fun j => hasStrictFDerivAt_eval (P j) v).prodMk
    ((ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin (m + 2) => ℂ) l).hasStrictFDerivAt.prodMk
      (ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin (m + 2) => ℂ) i).hasStrictFDerivAt)
  have hinj : Function.Injective L := (injective_iff_map_eq_zero L).2 fun w hw => by
    have h1 := congrArg Prod.fst hw
    have h2 := congrArg (fun q => q.2.1) hw
    have h3 := congrArg (fun q => q.2.2) hw
    exact hi w (fun j => by simpa [L] using congrFun h1 j) h2 h3
  obtain ⟨A, hA⟩ : ∃ A : (Fin (m + 2) → ℂ) ≃L[ℂ] (Fin m → ℂ) × ℂ × ℂ, (A : (Fin (m + 2) → ℂ) →L[ℂ] _) = L :=
    ⟨(LinearEquiv.ofInjectiveOfFinrankEq L.toLinearMap hinj (by simp)).toContinuousLinearEquiv, by ext <;> rfl⟩
  have hC : ContDiffAt ℂ ω Φ v := by
    refine AnalyticAt.contDiffAt ?_
    refine (analyticAt_pi_iff.2 fun j => AnalyticOnNhd.eval_mvPolynomial (P j) v (Set.mem_univ v)).prod
      (AnalyticAt.prod ?_ ?_)
    · exact (ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin (m + 2) => ℂ) l).analyticAt v
    · exact (ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin (m + 2) => ℂ) i).analyticAt v
  have hd : HasFDerivAt Φ (A : (Fin (m + 2) → ℂ) →L[ℂ] _) v := hA ▸ hΦ.hasFDerivAt
  obtain ⟨e, he, hve, hsymm⟩ : ∃ e : OpenPartialHomeomorph (Fin (m + 2) → ℂ) ((Fin m → ℂ) × ℂ × ℂ), (∀ y, e y = Φ y) ∧ v ∈ e.source ∧
      ContDiffAt ℂ ω e.symm (Φ v) :=
    ⟨hC.toOpenPartialHomeomorph Φ hd (by simp), fun _ => rfl, hC.mem_toOpenPartialHomeomorph_source hd (by simp),
      hC.to_localInverse hd (by simp)⟩
  obtain ⟨W, hW, hWo, hvW⟩ := eventually_nhds_iff.1 (hsymm.eventually (by simp))
  have hc : Continuous fun z : ℂ => ((0 : Fin m → ℂ), (1 : ℂ), z) := by fun_prop
  refine ⟨e.source ∩ e ⁻¹' W, {z | ((0 : Fin m → ℂ), (1 : ℂ), z) ∈ e.target ∩ W}, fun z => e.symm (0, 1, z),
    e.isOpen_inter_preimage hWo, ⟨hve, by rw [Set.mem_preimage, he]; exact hvW⟩, (e.open_target.inter hWo).preimage hc, ?_, ?_, ?_⟩
  · intro z hz
    refine ((hW _ hz.2).comp z ?_).analyticAt
    exact contDiffAt_const.prodMk (contDiffAt_const.prodMk contDiffAt_id)
  · intro y hy h0 h1
    have h2 : e y = (0, 1, y i) := by rw [he]; exact Prod.ext (funext h0) (Prod.ext h1 rfl)
    exact ⟨⟨h2 ▸ e.map_source hy.1, h2 ▸ hy.2⟩, (congrArg e.symm h2.symm).trans (e.left_inv hy.1)⟩
  · intro z hz
    have h2 := e.right_inv hz.1
    refine ⟨⟨e.map_target hz.1, by rw [Set.mem_preimage, h2]; exact hz.2⟩, ?_⟩
    rw [he] at h2
    exact ⟨congrFun (congrArg Prod.fst h2), congrArg (fun q => q.2.1) h2, congrArg (fun q => q.2.2) h2⟩

end ProjectiveZeros
