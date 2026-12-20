import QOU.Transcendental.Core.QThetaLocatedCut
import QOU.Transcendental.Nuclear.C1ConnectionPoles
import QOU.Transcendental.Nuclear.C1ConnectionPoles.ArgumentPrincipleAnnulusFinset

/-!
# The complex `q`-theta `θ_P(w) = ∑_{n ∈ ℤ} P^{−n(n+1)} wⁿ`, `w ∈ ℂ`, as two located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
For `P > 1` and `w ≠ 0` each complex term has modulus equal to the real term at `‖w‖`,
so the error of the symmetric partial sums of the complex series is at most the error of
the real series at `‖w‖`. That real error has the halving rate of
`QThetaLocatedCut.qTheta_convergesTo`; so the real and imaginary parts of the complex
partial sums are located cuts converging to the real and imaginary parts of `θ_P(w)`.

Archimedean step: T2 qThetaC_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.QThetaComplexLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.QThetaLocatedCut QOU.QBeta.C1Poles

/-- **`θ_P(w)`, `w ∈ ℂ`, is a pair of located cuts for `P > 1`, `w ≠ 0`**: the real and
imaginary parts of the symmetric partial sums converge to those of `θ_P(w)`, with the rate
of the real series at `‖w‖`. -/
theorem qThetaC_convergesTo {P : ℝ} {w : ℂ} (hP : 1 < P) (hw : w ≠ 0) :
    ConvergesTo (fun n => (∑ k ∈ Finset.range n,
        (qThetaCTerm P w (k : ℤ) + qThetaCTerm P w (-((k : ℤ) + 1)))).re) (qThetaC P w).re ∧
    ConvergesTo (fun n => (∑ k ∈ Finset.range n,
        (qThetaCTerm P w (k : ℤ) + qThetaCTerm P w (-((k : ℤ) + 1)))).im) (qThetaC P w).im := by
  have hP0 : 0 < P := by linarith
  have hnw : ‖w‖ ≠ 0 := norm_ne_zero_iff.mpr hw
  set c : ℕ → ℂ := fun k => qThetaCTerm P w (k : ℤ) + qThetaCTerm P w (-((k : ℤ) + 1)) with hc
  set a : ℕ → ℝ := fun k => qThetaTerm P ‖w‖ (k : ℤ) with ha
  set b : ℕ → ℝ := fun k => qThetaTerm P ‖w‖ (-((k : ℤ) + 1)) with hb
  have hS := summable_qThetaTerm P ‖w‖ hP hnw
  have hsa : Summable a := hS.comp_injective Nat.cast_injective
  have hsb : Summable b := by
    refine hS.comp_injective ?_
    intro i j h; simp only at h; omega
  have hst : Summable (fun k => a k + b k) := hsa.add hsb
  have hca : ∀ k : ℕ, ‖qThetaCTerm P w (k : ℤ)‖ = a k := fun k => norm_qThetaCTerm P hP0 w _
  have hcb : ∀ k : ℕ, ‖qThetaCTerm P w (-((k : ℤ) + 1))‖ = b k :=
    fun k => norm_qThetaCTerm P hP0 w _
  have hsca : Summable (fun k : ℕ => qThetaCTerm P w (k : ℤ)) :=
    Summable.of_norm_bounded hsa (fun k => (hca k).le)
  have hscb : Summable (fun k : ℕ => qThetaCTerm P w (-((k : ℤ) + 1))) :=
    Summable.of_norm_bounded hsb (fun k => (hcb k).le)
  have hcn : ∀ k, ‖c k‖ ≤ a k + b k := fun k => by
    simp only [hc]; rw [← hca k, ← hcb k]; exact norm_add_le _ _
  have hsc : Summable c := hsca.add hscb
  have hθ : qThetaC P w = ∑' k, c k := by
    rw [qThetaC_eq_tsum, tsum_of_nat_of_neg_add_one hsca hscb, ← hsca.tsum_add hscb]
  have hθr : qTheta P ‖w‖ = ∑' k, (a k + b k) := by
    simp only [qTheta, ha, hb]
    rw [tsum_of_nat_of_neg_add_one hsa hsb, ← hsa.tsum_add hsb]
  -- the real majorant series is a located cut
  have hR := tendstoEps_of_convergesTo (qTheta_convergesTo (P := P) (w := ‖w‖) hP hnw)
  -- complex error ≤ real error
  have herr : ∀ n, ‖(∑ k ∈ Finset.range n, c k) - qThetaC P w‖ ≤
      |(∑ k ∈ Finset.range n, (a k + b k)) - qTheta P ‖w‖| := by
    intro n
    rw [hθ, hθr, ← hsc.sum_add_tsum_nat_add n, ← hst.sum_add_tsum_nat_add n]
    have htail : 0 ≤ ∑' k, (a (k + n) + b (k + n)) :=
      tsum_nonneg fun k => by rw [← hca, ← hcb]; positivity
    rw [show (∑ k ∈ Finset.range n, c k) - ((∑ k ∈ Finset.range n, c k) + ∑' k, c (k + n))
        = -∑' k, c (k + n) by ring,
      show (∑ k ∈ Finset.range n, (a k + b k)) - ((∑ k ∈ Finset.range n, (a k + b k))
        + ∑' k, (a (k + n) + b (k + n))) = -∑' k, (a (k + n) + b (k + n)) by ring,
      norm_neg, abs_neg, abs_of_nonneg htail]
    have h1 : Summable (fun k => ‖c (k + n)‖) :=
      hsc.norm.comp_injective (add_left_injective n)
    have h2 : Summable (fun k => a (k + n) + b (k + n)) :=
      hst.comp_injective (add_left_injective n)
    have h3 : ∀ k, ‖c (k + n)‖ ≤ a (k + n) + b (k + n) := fun k => hcn (k + n)
    exact (norm_tsum_le_tsum_norm h1).trans (h1.tsum_le_tsum h3 h2)
  have hsplit : ∀ n, (∑ k ∈ Finset.range n, (a k + b k)) =
      ∑ k ∈ Finset.range n, (qThetaTerm P ‖w‖ (k : ℤ) + qThetaTerm P ‖w‖ (-((k : ℤ) + 1))) :=
    fun n => rfl
  have key : ∀ ε > 0, ∃ N, ∀ n ≥ N, ‖(∑ k ∈ Finset.range n, c k) - qThetaC P w‖ < ε := by
    intro ε hε
    obtain ⟨N, hN⟩ := hR ε hε
    exact ⟨N, fun n hn => lt_of_le_of_lt (herr n) (by rw [hsplit]; exact hN n hn)⟩
  constructor
  · refine convergesTo_of_tendstoEps fun ε hε => ?_
    obtain ⟨N, hN⟩ := key ε hε
    refine ⟨N, fun n hn => lt_of_le_of_lt ?_ (hN n hn)⟩
    rw [← Complex.sub_re]; exact Complex.abs_re_le_norm _
  · refine convergesTo_of_tendstoEps fun ε hε => ?_
    obtain ⟨N, hN⟩ := key ε hε
    refine ⟨N, fun n hn => lt_of_le_of_lt ?_ (hN n hn)⟩
    rw [← Complex.sub_im]; exact Complex.abs_im_le_norm _

end QOU.Transcendental.QThetaComplexLocatedCut
