import QOU.Transcendental.MathlibExt.QDiffSummation.OrderEqOne
import Mathlib.Analysis.Meromorphic.NormalForm

/-!
# Poles on a `q`-spiral

`PoleBound q c d f` says that `f` is meromorphic on `ℂ \ {0}`, that all its poles are on the
`q`-spiral `[-c; q] = {-c qⁿ}`, and that their orders are at most `d`. This is condition (4) of
Ramis and Sauloy for one block. The value of `f` at a pole is not used.

Multiplication by `Θ^d`, with a theta function `Θ` which has simple zeros on the spiral and no other
zeros, turns such a function into a holomorphic one.

Archimedean step: T1 PoleBound.exists_holomorphic
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

open Filter Topology

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

/-- `z` is not on the `q`-spiral `[-c; q]`. -/
def OffSpiral (q c z : ℂ) : Prop := ∀ n : ℤ, z ≠ -c * q ^ n

/-- `f` is meromorphic on `ℂ \ {0}` with poles only on `[-c; q]`, of order at most `d`. -/
structure PoleBound (q c : ℂ) (d : ℤ) (f : ℂ → E) : Prop where
  meromorphic : ∀ z : ℂ, z ≠ 0 → MeromorphicAt f z
  analytic : ∀ z : ℂ, z ≠ 0 → OffSpiral q c z → AnalyticAt ℂ f z
  order : ∀ n : ℤ, ((-d : ℤ) : WithTop ℤ) ≤ meromorphicOrderAt f (-c * q ^ n)

theorem PoleBound.exists_holomorphic [CompleteSpace E] {q c : ℂ} {d : ℤ}
    {f : ℂ → E} (hf : PoleBound q c d f) {Θ : ℂ → ℂ} (hΘ : DifferentiableOn ℂ Θ {0}ᶜ)
    (hΘ0 : ∀ z, z ≠ 0 → OffSpiral q c z → Θ z ≠ 0)
    (hΘ1 : ∀ n : ℤ, Θ (-c * q ^ n) = 0 ∧ deriv Θ (-c * q ^ n) ≠ 0) :
    ∃ G : ℂ → E, DifferentiableOn ℂ G {0}ᶜ ∧
      ∀ z, z ≠ 0 → OffSpiral q c z → G z = Θ z ^ d • f z := by
  let g : ℂ → E := Θ ^ d • f
  have hΘa : ∀ z, z ≠ 0 → AnalyticAt ℂ Θ z := fun z hz =>
    hΘ.analyticAt (isOpen_compl_singleton.mem_nhds hz)
  have hg : MeromorphicOn g {0}ᶜ := fun z hz =>
    ((hΘa z hz).meromorphicAt.zpow d).smul (hf.meromorphic z hz)
  have hga : ∀ z, z ≠ 0 → OffSpiral q c z → AnalyticAt ℂ g z := fun z hz ho =>
    ((hΘa z hz).zpow (hΘ0 z hz ho)).smul (hf.analytic z hz ho)
  have hnf := meromorphicNFOn_toMeromorphicNFOn g {0}ᶜ
  have hev : ∀ z, z ≠ 0 → toMeromorphicNFOn g {0}ᶜ =ᶠ[𝓝[≠] z] g := fun z hz =>
    hg.toMeromorphicNFOn_eq_self_on_nhdsNE hz
  have han : ∀ z, z ≠ 0 → AnalyticAt ℂ (toMeromorphicNFOn g {0}ᶜ) z := fun z hz => by
    refine (hnf hz).meromorphicOrderAt_nonneg_iff_analyticAt.1 ?_
    rw [meromorphicOrderAt_congr (hev z hz)]
    by_cases ho : OffSpiral q c z
    · exact (hga z hz ho).meromorphicOrderAt_nonneg
    · obtain ⟨n, hn⟩ := not_forall.1 ho
      rw [not_not.1 hn] at hz ⊢
      rw [meromorphicOrderAt_smul ((hΘa _ hz).meromorphicAt.zpow d) (hf.meromorphic _ hz)]
      have h1 : meromorphicOrderAt (Θ ^ d) (-c * q ^ n) = (d : ℤ) := by
        have := meromorphicOrderAt_zpow (hΘa _ hz).meromorphicAt (n := d)
        rw [order_eq_one_of_deriv_ne_zero isOpen_compl_singleton hz hΘ (hΘ1 n).1 (hΘ1 n).2,
          mul_one] at this
        exact this
      rw [h1]
      refine le_trans (le_of_eq ?_) (add_le_add_left (hf.order n) _)
      rw [← WithTop.coe_add, add_neg_cancel]; rfl
  refine ⟨toMeromorphicNFOn g {0}ᶜ, fun z hz =>
    (han z hz).differentiableAt.differentiableWithinAt, fun z hz ho => ?_⟩
  exact ((han z hz).continuousAt.eventuallyEq_nhds_iff_eventuallyEq_nhdsNE
    (hga z hz ho).continuousAt).1 (hev z hz) |>.eq_of_nhds

end MathlibExt.QDiffSummation
