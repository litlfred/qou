import QOU.Transcendental.MathlibExt.BostConnes.Roots
import MathlibExt.BostConnes.Fourier
import MathlibExt.BostConnes.HeckeQ

/-!
# The waves are a basis of the periodic functions

`wave γ`, `γ ∈ ℚ/ℤ`, is a basis of the space of periodic functions (`waveBasis`), so this space is the
group algebra of `ℚ/ℤ`. The shift by `n` averages over the solutions of `n δ = γ` (`shift_wave`), which is
relation (f) of the Hecke algebra. Both are the case `R = ℂ` of `MathlibExt.BostConnes.Fourier`, which holds
over commutative rings.

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Per

theorem rt_injective : Function.Injective rt := by
  intro γ δ h
  obtain ⟨q, rfl⟩ := QuotientAddGroup.mk_surjective γ
  obtain ⟨r, rfl⟩ := QuotientAddGroup.mk_surjective δ
  rw [rt_mk, rt_mk, Complex.exp_eq_exp_iff_exists_int] at h
  obtain ⟨z, hz⟩ := h
  refine mk_eq_mk.2 ⟨-z, ?_⟩
  have h2 : (2 * Real.pi * Complex.I : ℂ) ≠ 0 := Complex.two_pi_I_ne_zero
  have h3 : (q : ℂ) = r + z := mul_left_cancel₀ h2 (by rw [hz]; ring)
  have h4 : q = r + z := by exact_mod_cast h3
  rw [h4]
  push_cast
  ring

/-- The roots of unity `exp(2πi/N)` are roots of the cyclotomic polynomials. -/
theorem aeval_rtHom {N : ℕ} (hN : 0 < N) :
    Polynomial.aeval (chr rtHom (unitFrac N)) (Polynomial.cyclotomic N ℤ) = 0 := by
  rw [Polynomial.aeval_def, ← Polynomial.eval_map, Polynomial.map_cyclotomic]
  exact (isPrimitiveRoot_rt hN).isRoot_cyclotomic hN

theorem waveR_rtHom (γ : QmodZ) : waveR rtHom γ = wave γ := PerR.ext' fun x => rt_zsmul x γ

/-- **The Fourier transform** `ℂ[ℚ/ℤ] ≃ Per`: the case `R = ℂ` of `waveEquiv`. -/
noncomputable def fourier : AddMonoidAlgebra ℂ QmodZ ≃ₐ[ℂ] Per :=
  waveEquiv (φ := rtHom) (fun _ hN => aeval_rtHom hN) fun _ hN =>
    (Nat.cast_ne_zero.2 hN.ne').isUnit

theorem fourier_single (γ : QmodZ) (a : ℂ) :
    fourier (AddMonoidAlgebra.single γ a) = a • wave γ :=
  (waveMap_single rtHom γ a).trans (congrArg (a • ·) (waveR_rtHom γ))

/-- The sum of `rt δ ^ x` over the solutions of `n δ = γ`. -/
theorem sum_divs_zpow {n : ℕ} (hn : 0 < n) (γ : QmodZ) (x : ℤ) :
    ∑ δ ∈ divs n hn γ, rt δ ^ x = n * shift n hn (wave γ) x := by
  have h := congrArg (fun f : Per => f x)
    (natCast_smul_shift_wave (φ := rtHom) (fun _ hN => aeval_rtHom hN) hn γ)
  simp only [waveR_rtHom] at h
  rw [smul_apply, sum_apply] at h
  exact h.symm

/-- **Relation (f)**: the shift of `wave γ` is the average of `wave δ` over `n δ = γ`. -/
theorem shift_wave {n : ℕ} (hn : 0 < n) (γ : QmodZ) :
    shift n hn (wave γ) = (n : ℂ)⁻¹ • ∑ δ ∈ divs n hn γ, wave δ := by
  ext x
  have : (n : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
  rw [smul_apply, sum_apply]
  simp only [wave_apply]
  rw [sum_divs_zpow hn, inv_mul_cancel_left₀ this]

/-- **The waves form a basis**: the periodic functions are the group algebra of `ℚ/ℤ`. -/
noncomputable def waveBasis : Module.Basis QmodZ ℂ Per :=
  Module.Basis.map (Finsupp.basisSingleOne (R := ℂ) (ι := QmodZ)) fourier.toLinearEquiv

@[simp] theorem waveBasis_apply (γ : QmodZ) : waveBasis γ = wave γ := by
  refine (Module.Basis.map_apply _ _ _).trans ?_
  rw [Finsupp.coe_basisSingleOne]
  exact (fourier_single γ 1).trans (one_smul _ _)

theorem linearIndependent_wave : LinearIndependent ℂ wave := by
  simpa only [funext waveBasis_apply] using waveBasis.linearIndependent

theorem span_wave : ⊤ ≤ Submodule.span ℂ (Set.range wave) := by
  rw [← funext waveBasis_apply, waveBasis.span_eq]

end BostConnes
