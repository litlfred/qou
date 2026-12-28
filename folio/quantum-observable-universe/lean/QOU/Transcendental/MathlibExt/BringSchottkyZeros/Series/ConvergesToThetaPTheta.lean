import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.ExpSgn
import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.ThetaEq

/-!
# Convergence of the theta constants: `convergesTo_thetaP_theta`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `convergesTo_thetaP_theta`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries BringSiegelFixedLine BringSchottkyRelation
  MathlibExt.BringSchottkyCoefficients
open MathlibExt.SingularModuli
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {f g : PowerSeries ℤ} {F G : ℂ → ℂ}

/-- **The theta constants are pairs of located cuts**: the partial sums over the boxes
`-N ≤ n ≤ N` converge to them. -/
theorem convergesTo_thetaP_theta (e h : Fin 4 → ℤ) (ε δ : ℤ) {τ : ℂ} (hτ : 0 < τ.im) :
    (∃ f : (Fin 4 → ℤ) → ℂ, (QOU.Core.CutLimit.ConvergesTo (fun N : ℕ =>
        (∑ n ∈ Fintype.piFinset fun _ : Fin 4 => Finset.Icc (-(N : ℤ)) N, f n).re)
          (thetaP e h τ).re ∧
      QOU.Core.CutLimit.ConvergesTo (fun N : ℕ =>
        (∑ n ∈ Fintype.piFinset fun _ : Fin 4 => Finset.Icc (-(N : ℤ)) N, f n).im)
          (thetaP e h τ).im)) ∧
    ∃ f : ℤ → ℂ, QOU.Core.CutLimit.ConvergesTo (fun N : ℕ =>
        (∑ n ∈ Finset.Icc (-(N : ℤ)) N, f n).re) (theta ε δ τ).re ∧
      QOU.Core.CutLimit.ConvergesTo (fun N : ℕ =>
        (∑ n ∈ Finset.Icc (-(N : ℤ)) N, f n).im) (theta ε δ τ).im := by
  have hz := norm_par_lt (n := 4) (by norm_num) hτ
  have key : ∀ {α : Type} (S : ℕ → Finset α), Monotone S → (∀ x, ∃ N, x ∈ S N) → ∀ F : α → ℂ,
      Summable F → QOU.Core.CutLimit.ConvergesTo (fun N => (∑ n ∈ S N, F n).re) (∑' n, F n).re ∧
        QOU.Core.CutLimit.ConvergesTo (fun N => (∑ n ∈ S N, F n).im) (∑' n, F n).im := by
    intro α S hS hc F hF
    have h1 := hF.hasSum.comp (tendsto_atTop_finset_of_monotone hS hc)
    constructor <;> refine QOU.Core.CutLimit.convergesTo_of_tendstoEps fun ε hε => ?_ <;>
      obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 h1 ε hε <;>
      refine ⟨N, fun n hn => lt_of_le_of_lt ?_ (hN n hn)⟩ <;> rw [dist_eq_norm]
    · rw [← Complex.sub_re]; exact Complex.abs_re_le_norm _
    · rw [← Complex.sub_im]; exact Complex.abs_im_le_norm _
  have hs : ∀ k : ℤ, ‖(sgn k : ℂ)‖ ≤ 1 := fun k => by rw [sgn]; split <;> norm_num
  have hI : Monotone fun N : ℕ => Finset.Icc (-(N : ℤ)) N := fun a b h =>
    Finset.Icc_subset_Icc (by simpa using h) (by simpa using h)
  constructor
  · rw [thetaP_eq]
    refine ⟨_, key _ (fun a b h => Fintype.piFinset_subset _ _ fun _ => hI h) (fun x => ?_) _ ?_⟩
    · refine ⟨∑ i, (x i).natAbs, Fintype.mem_piFinset.2 fun i => Finset.mem_Icc.2 ?_⟩
      have := Finset.single_le_sum (f := fun i => (x i).natAbs) (fun _ _ => Nat.zero_le _)
        (Finset.mem_univ i)
      simp only at this
      omega
    · refine .of_norm_bounded (summable_qf e (norm_nonneg _) hz) fun n => ?_
      rw [norm_mul, norm_pow]
      exact mul_le_of_le_one_left (by positivity) (hs _)
  · rw [show τ = ((1 : ℤ) : ℂ) * τ by push_cast; ring, theta_eq ε δ one_pos]
    refine ⟨_, key _ hI (fun x => ⟨x.natAbs, Finset.mem_Icc.2 (by omega)⟩) _ ?_⟩
    refine .of_norm_bounded (summable_sq ε (norm_nonneg (par 4 τ)) hz) fun n => ?_
    rw [norm_mul, norm_pow, one_mul]
    exact mul_le_of_le_one_left (by positivity) (hs _)

end

end MathlibExt.BringSchottkyZeros
