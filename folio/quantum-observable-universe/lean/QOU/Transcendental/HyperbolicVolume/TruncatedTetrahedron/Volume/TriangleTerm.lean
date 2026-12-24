import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Integral
import QOU.Transcendental.HyperbolicVolume.Ideal.IVolShape
import QOU.Transcendental.MassTheory.BlochRigidity.Instance.BlochDInv

/-!
# The term of a boundary triangle

The integral of the signed cone over an ideal triangle, seen from `∞`, is a value of the
Bloch–Wigner function.

Archimedean step: T3 hasInt_triangle
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

theorem blochD_zero' : blochD 0 = 0 := by
  have := blochD_inv (z := 0)
  rw [inv_zero] at this
  linarith

theorem iVol_eq_blochD (u v w : ℂ) :
    iVol ![none, some u, some v, some w] = blochD ((w - u) / (v - u)) := by
  by_cases h : u = v
  · have hd : det4 (liftB ∘ ![none, some u, some v, some w]) = 0 := by
      rw [det4_infty, h]; ring
    rw [iVol, hd, h, sub_self, div_zero, blochD_zero', sign_zero]; simp
  have hn : 0 < Complex.normSq (v - u) := Complex.normSq_pos.2 (sub_ne_zero.2 (Ne.symm h))
  have him : ((w - u) / (v - u)).im * Complex.normSq (v - u) =
      det4 (liftB ∘ ![none, some u, some v, some w]) := by
    rw [det4_infty, Complex.div_im]
    field_simp
    simp only [Complex.sub_re, Complex.sub_im]
    ring
  rw [iVol, vol_idealTet_infty h, ENNReal.toReal_ofReal (abs_nonneg _), ← him, sign_mul,
    sign_pos hn, mul_one]
  rcases lt_trichotomy ((w - u) / (v - u)).im 0 with hi | hi | hi
  · rw [sign_neg hi, abs_of_neg (blochD_neg_of_im_neg hi)]; simp
  · have h0 : blochD ((w - u) / (v - u)) = 0 := by
      have := blochD_conj ((w - u) / (v - u))
      rw [Complex.conj_eq_iff_im.2 hi] at this
      linarith
    rw [h0]; simp
  · rw [sign_pos hi, abs_of_pos (blochD_pos' hi)]; simp

theorem measurableSet_idealTet (w : Fin 4 → Option ℂ) : MeasurableSet (idealTet w) := by
  have h1 : idealTet w = liftH ⁻¹' ⋃ n : ℕ,
      (fun μ : Fin 4 → ℝ => ∑ i, μ i • liftB (w i)) '' Icc 0 (fun _ => (n : ℝ)) := by
    ext p; simp only [idealTet, mem_setOf_eq, mem_preimage, mem_iUnion, mem_image]
    constructor
    · rintro ⟨μ, hμ, h⟩
      obtain ⟨n, hn⟩ := exists_nat_ge (∑ i, μ i)
      exact ⟨n, μ, ⟨fun i => hμ i, fun i =>
        (Finset.single_le_sum (fun j _ => hμ j) (Finset.mem_univ i)).trans hn⟩, h.symm⟩
    · rintro ⟨n, μ, hμ, h⟩; exact ⟨μ, hμ.1, h.symm⟩
  rw [h1]
  exact measurable_liftH (MeasurableSet.iUnion fun n =>
    ((isCompact_Icc).image (by fun_prop)).isClosed.measurableSet)

/-- **The term of a boundary triangle.** -/
theorem hasInt_triangle {A B C : ℝ × ℂ × ℝ} {a b c : ℂ} {ra rb rc : ℝ} (ha : 0 < ra) (hb : 0 < rb)
    (hc : 0 < rc) (hA : A = ra • liftB (some a)) (hB : B = rb • liftB (some b))
    (hC : C = rc • liftB (some c)) :
    HasInt (fun p => coneSign ![liftB none, A, B, C] p) (blochD ((c - a) / (b - a))) := by
  have e : ![liftB none, A, B, C] = fun i => (![1, ra, rb, rc] : Fin 4 → ℝ) i •
      (liftB ∘ ![none, some a, some b, some c]) i := by
    funext i
    fin_cases i
    · exact (one_smul _ _).symm
    · exact hA
    · exact hB
    · exact hC
  have h1 : ∀ i, 0 < (![1, ra, rb, rc] : Fin 4 → ℝ) i := by
    intro i; fin_cases i; exacts [one_pos, ha, hb, hc]
  have hfin : H3.vol (idealTet ![none, some a, some b, some c]) ≠ ⊤ :=
    ((vol_idealTet_le _).trans_lt ENNReal.ofReal_lt_top).ne
  have hI := (integrable_indicator_iff (measurableSet_idealTet _)).2
    (integrableOn_const (C := (1 : ℝ)) hfin)
  simp only [e, coneSign_smul _ h1]
  refine ⟨hI.const_mul _, ?_⟩
  rw [← iVol_eq_blochD]
  show ∫ p, _ * _ ∂H3.vol = _
  rw [integral_const_mul]
  exact congrArg _ (integral_indicator_one (measurableSet_idealTet _))

end QOU.HyperbolicVolume.TruncatedTetrahedron
