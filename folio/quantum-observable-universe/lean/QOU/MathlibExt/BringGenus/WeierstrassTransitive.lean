import QOU.MathlibExt.BringGenus.WeierstrassPoints
import QOU.MathlibExt.BringGenus.PermutationAutomorphisms

/-! # Bring's curve satisfies the hypotheses of Theorem 3.4

`IsBring.weierstrass_transitive`: the automorphisms of the function field permute the 60 = 4³ - 4
Weierstrass points transitively.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Proposition 3.3
   and Theorem 3.4.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial BringWeierstrassPoints BringCyclicFixedPoints

namespace RiemannRoch

theorem IsNormVal.comp_equiv {F : Type*} [Field F] {ν : F → ℤ} (h : IsNormVal ν) (σ : F ≃+* F) :
    IsNormVal fun f => ν (σ f) where
  mul x y hx hy := by
    rw [map_mul]
    exact h.mul _ _ ((map_ne_zero σ).2 hx) ((map_ne_zero σ).2 hy)
  add x y hx hy hxy := by
    rw [map_add]
    exact h.add _ _ ((map_ne_zero σ).2 hx) ((map_ne_zero σ).2 hy)
      (by rw [← map_add]; exact (map_ne_zero σ).2 hxy)
  surj := by
    obtain ⟨x, hx, h1⟩ := h.surj
    exact ⟨σ.symm x, (map_ne_zero σ.symm).2 hx, by rw [σ.apply_symm_apply]; exact h1⟩

/-- An automorphism acts on the points of the curve. -/
theorem curvePoints_comp {k F : Type*} [Field k] [Field F] [Algebra k F] {ν : F → ℤ}
    (h : ν ∈ curvePoints k F) (σ : F ≃ₐ[k] F) : (fun f => ν (σ f)) ∈ curvePoints k F :=
  ⟨h.1.comp_equiv (σ : F ≃+* F), by beta_reduce; rw [map_zero]; exact h.2.1, fun c hc => by
    beta_reduce; rw [σ.commutes]; exact h.2.2 c hc⟩

/-- An automorphism that permutes the coordinates permutes the coordinates of the points. -/
theorem HasPoint.comp {k F : Type*} [Field k] [Field F] [Algebra k F] {ν : F → ℤ} {z : Fin 5 → F}
    {P : Fin 5 → k} (h : HasPoint ν z P) (hz : ∀ i, z i ≠ 0) (σ : F ≃ₐ[k] F)
    {π : Equiv.Perm (Fin 5)} (hσ : ∀ i j, σ (z i / z j) = z (π i) / z (π j)) :
    HasPoint (fun f => ν (σ f)) z fun i => P (π i) := by
  obtain ⟨y, hy, hP⟩ := h
  have hu : σ.symm (z (π 0) / y) ≠ 0 := (map_ne_zero σ.symm).2 (div_ne_zero (hz _) hy)
  refine ⟨z 0 / σ.symm (z (π 0) / y), div_ne_zero (hz 0) hu, fun i => ?_⟩
  have e : σ (z i / (z 0 / σ.symm (z (π 0) / y)) - algebraMap k F (P (π i))) =
      z (π i) / y - algebraMap k F (P (π i)) := by
    rw [show z i / (z 0 / σ.symm (z (π 0) / y)) = z i / z 0 * σ.symm (z (π 0) / y) by
      rw [div_div_eq_mul_div, mul_div_right_comm],
      map_sub, map_mul, hσ, σ.apply_symm_apply, σ.commutes]
    have := hz (π 0)
    simp only [div_eq_mul_inv]
    linear_combination (z (π i) * y⁻¹) * mul_inv_cancel₀ this
  rcases hP (π i) with h0 | h0
  · exact .inl ((map_eq_zero σ).1 (e.trans h0))
  · exact .inr (by change 1 ≤ ν (σ _); rw [e]; exact h0)

/-- **Bring's curve has exactly 60 Weierstrass points, and its automorphisms permute them
transitively** (Braden and Disney-Hogg, Proposition 3.3). The points are listed in
`IsBring.weierstrass_points`, and the automorphism group is `S₅` by `IsBring.autEquivPerm`.

Cited result: s40879-023-00706-0#proposition:3.3 (part; missing: the statement for
the Riemann surface, which is `RiemannSurfaceField.bring_weierstrass`) -/
theorem IsBring.weierstrass_transitive {k : Type*} [Field k] [IsAlgClosed k] {F : Type*} [Field F]
    [Algebra k F] {z : Fin 5 → F} (h : IsBring k z) (h30 : (30 : k) ≠ 0) {α β γ : k}
    (hR : IsRoots 1 α β γ) {ν ν' : F → ℤ} (hν : ν ∈ curvePoints k F) (hν' : ν' ∈ curvePoints k F)
    (hw : IsWeierstrassPoint k 4 ν) (hw' : IsWeierstrassPoint k 4 ν') :
    ∃ σ : F ≃ₐ[k] F, ν' = fun f => ν (σ f) := by
  have h2 : (2 : k) ≠ 0 := fun h => h30 (by linear_combination 15 * h)
  have h5 : (5 : k) ≠ 0 := fun h => h30 (by linear_combination 6 * h)
  obtain ⟨h1, hU, -⟩ := h.weierstrass_points h30 hR
  obtain ⟨τ, hτ⟩ := (h1 ν hν).1 hw
  obtain ⟨τ', hτ'⟩ := (h1 ν' hν').1 hw'
  obtain ⟨σ, hσ, -⟩ := Hyperelliptic.IsBring.existsUnique_aut h h2 h5 (τ⁻¹ * τ')
  have hz : ∀ i, z i ≠ 0 := fun i h0 => by
    obtain ⟨j, hj⟩ : ∃ j : Fin 5, i ≠ j := (by decide : ∀ i : Fin 5, ∃ j, i ≠ j) i
    exact Hyperelliptic.IsBring.transcendental h h2 h5 hj (by
      rw [h0, zero_div]; exact isAlgebraic_zero)
  have h3 := hτ.comp hz σ hσ
  simp only [Equiv.Perm.mul_apply, Equiv.Perm.inv_def, Equiv.apply_symm_apply] at h3
  exact ⟨σ, (hU τ').unique ⟨hν', hτ'⟩ ⟨curvePoints_comp hν σ, h3⟩⟩

end RiemannRoch

