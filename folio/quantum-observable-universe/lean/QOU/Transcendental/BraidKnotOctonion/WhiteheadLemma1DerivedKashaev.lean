import BraidKnotOctonion.WhiteheadLemma1Derived
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev.VdvWhiteheadLinkJonesAtKashaevPoint

/-!
# The Whitehead Kashaev-point value is the limit of the quantum trace

Transcendental companion of `BraidKnotOctonion/WhiteheadLemma1Derived.lean` (strangler split,
bean `qou-dk7p`): continuity and limits at `s = e^{πi/N}`.

-- Ref: [vanderveen2008] van der Veen, AGT 8 (2008) 603–624, Lemma 1 and its proof

Archimedean step: T3 `kpoint_den_ne_zero`. The remaining 2 statement(s) of this file are one per module in the `WhiteheadLemma1DerivedKashaev/` chain; import `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1DerivedKashaev.WhiteheadTraceSideTendstoKashaev` for all of them.

-/

namespace QOU.Knot.FigureEightVolume

open QOU.Mass.QuantumSl2.Alg

/-! ### The Kashaev-point value is the limit of the trace

At `s = e^{πi/N}` the quantum integer `[N]` vanishes, so the trace identity above does not
hold there. The formula `vdvWhiteheadLinkJones` is continuous at that point (its only
denominators are `1 − s^{2j}` with `0 < j < N`), and the hypotheses of the trace identity
hold on a punctured neighbourhood of any square root `σ₀` of it. So the Kashaev-point value
`whiteheadLinkKashaev N` is the limit of the normalised quantum trace as `σ → σ₀`. -/

/-- The trace side of `vdvWhiteheadLinkJones_eq_trace`, as a function of `σ` (set to `0` at
`σ = 0`, where the representation is not defined). -/
noncomputable def whiteheadTraceSide (m : ℕ) (σ : ℂ) : ℂ :=
  if hσ : σ = 0 then 0 else
    (-1) ^ m * (qint (σ ^ 2) (m + 1))⁻¹ * LinearMap.trace ℂ _ (kk σ σ⁻¹ m
      * (beltT (sigma_mul_inv hσ) m
        * ((σ ^ 2) ^ ((m : ℤ) * (m + 2)) • claspX (sigma_mul_inv hσ) m)))

theorem qint_ne_zero_of_pow {q : ℂ} (hq : q ≠ 0) (h1 : q ^ 2 ≠ 1) {i : ℕ} (hi : q ^ (2 * i) ≠ 1) :
    qint q i ≠ 0 := by
  unfold qint
  refine div_ne_zero ?_ ?_
  · intro h
    apply hi
    have h' : q ^ i = q⁻¹ ^ i := sub_eq_zero.mp h
    calc q ^ (2 * i) = q ^ i * q ^ i := by ring
      _ = q⁻¹ ^ i * q ^ i := by rw [← h']
      _ = 1 := by rw [← mul_pow, inv_mul_cancel₀ hq, one_pow]
  · intro h
    apply h1
    have h' : q = q⁻¹ := sub_eq_zero.mp h
    calc q ^ 2 = q * q := by ring
      _ = q⁻¹ * q := by rw [← h']
      _ = 1 := inv_mul_cancel₀ hq

/-- Away from a point, `σ^k ≠ 1` holds on a punctured neighbourhood (finitely many roots). -/
theorem eventually_pow_ne_one (σ₀ : ℂ) {k : ℕ} (hk : 0 < k) :
    ∀ᶠ σ in nhdsWithin σ₀ {σ₀}ᶜ, σ ^ k ≠ 1 := by
  set T : Set ℂ := ((Polynomial.nthRoots k (1 : ℂ)).toFinset : Set ℂ) \ {σ₀}
  have hT : IsClosed T := ((Polynomial.nthRoots k (1 : ℂ)).toFinset.finite_toSet.diff).isClosed
  have h1 : ∀ᶠ σ in nhds σ₀, σ ∉ T := hT.isOpen_compl.mem_nhds (by simp [T])
  filter_upwards [nhdsWithin_le_nhds h1, self_mem_nhdsWithin] with σ h1 h2 h
  apply h1
  simp only [T, Set.mem_diff, Finset.mem_coe, Multiset.mem_toFinset,
    Polynomial.mem_nthRoots hk, Set.mem_singleton_iff]
  exact ⟨h, h2⟩

theorem kpoint_den_ne_zero {N j : ℕ} (hj : j + 1 < N) :
    1 - Complex.exp (((Real.pi / N : ℝ) : ℂ) * Complex.I) ^ (2 * ((j : ℤ) + 1)) ≠ 0 := by
  have hsin : Real.sin ((((j : ℤ) + 1 : ℤ) : ℝ) * (Real.pi / N)) ≠ 0 := by
    have := sin_grid_pos (N := N) (j := j + 1) (by omega) (by omega)
    push_cast at this ⊢; exact this.ne'
  have h := kpoint_clasp_den (N := N) _ hsin
  intro h0
  rw [h0, div_zero] at h
  have hc : (((2 * Real.sin ((((j : ℤ) + 1 : ℤ) : ℝ) * (Real.pi / N))) : ℝ) : ℂ) ≠ 0 := by
    exact_mod_cast mul_ne_zero two_ne_zero hsin
  exact (div_ne_zero (mul_ne_zero Complex.I_ne_zero (Complex.exp_ne_zero _)) hc) h.symm


end QOU.Knot.FigureEightVolume
