import QOU.Transcendental.QCalculus.GaroufalidisWheelerCocycleExtension.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerCocycleExtension.RegularAtMul
import QOU.Transcendental.QCalculus.GaroufalidisWheelerCocycleExtension.RegularAtAct

/-!
# Garoufalidis–Wheeler, Theorem 1.2(c): extending the cocycle at `S` is enough

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2(c), p. 5; proof §2.4, pp. 18–20.

Let `Ω` be a cocycle of `SL(2, ℤ)` with `Ω_T = 1`, in the variables `(z, u, τ)`, where the
parameter `u` rescales with `z`. If `Ω_S` extends analytically, with an analytic inverse, to
`τ ∈ ℂ ∖ (−∞, 0]`, then every `Ω_γ` extends to the cut plane `C_γ`.

*Why it holds.* The algebra is `regular_extension`: `Ω_γ` is a product of values of `Ω_S` and
`Ω_{S⁻¹}` at images of the point, and `slitPlane_step` says that all these images are in the domain
when `τ ∈ C_γ`. What is left is that analyticity passes to products and to compositions with
`(z, u, τ) ↦ (z/(cτ+d), u/(cτ+d), γτ)`.

The values are in a monoid `A` read through coordinates `entry i k`, which multiply as matrix
entries do, so no basis is fixed. `good` is the set where the extension is analytic and `mer` the
set where it is meromorphic in `z`; both must be invariant under the action.

Archimedean step: T1 exists_extension_of_S
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerSlash

open Complex
open scoped MatrixGroups


variable {P A ι : Type*} [NormedAddCommGroup P] [NormedSpace ℂ P]

/-- **Garoufalidis–Wheeler, Theorem 1.2(c).** If the cocycle at `S` extends to `F`, regular with a
regular inverse `G` for `τ ∉ (−∞, 0]`, then the cocycle at `γ` extends to a function that is
regular on the cut plane `C_γ`. -/
theorem exists_extension_of_S [Monoid A] [Fintype ι] {entry : ι → ι → A → ℂ}
    (hentry : ∀ i k a b, entry i k (a * b) = ∑ l, entry i l a * entry l k b)
    {good mer dom : ℂ × P × ℂ → Prop} {Ω : SL(2, ℤ) → ℂ × P × ℂ → A}
    (hgood : ∀ γ x, jfac γ x.2.2 ≠ 0 → good x → good (actPt γ x))
    (hmer : ∀ γ x, jfac γ x.2.2 ≠ 0 → mer x → mer (actPt γ x))
    (hdom : ∀ γ x, dom x → dom (actPt γ x))
    (hc : ∀ a b x, dom x → Ω (a * b) x = Ω a (actPt b x) * Ω b x)
    (hT : ∀ x, dom x → Ω ModularGroup.T x = 1)
    {F G : ℂ × P × ℂ → A} (hF : ∀ x, dom x → F x = Ω ModularGroup.S x)
    (hG : ∀ x, dom x → G x * F x = 1)
    (RF : ∀ x, x.2.2 ∈ slitPlane → RegularAt entry good mer F x)
    (RG : ∀ x, x.2.2 ∈ slitPlane → RegularAt entry good mer G x) (γ : SL(2, ℤ)) :
    ∃ H : ℂ × P × ℂ → A, (∀ x, dom x → H x = Ω γ x) ∧
      ∀ x, x.2.2 ∈ cutPlane γ → RegularAt entry good mer H x := by
  have key := regular_extension (act := actPt) (cut := fun γ x => jfac γ x.2.2 ∈ slitPlane)
    (R := RegularAt entry good mer) hdom hc hT
    (fun n γ x h => by simpa only [jfac_T_zpow_mul] using h)
    (fun ε α γ hα p1 p2 p3 x h => slitPlane_step hα p1 p2 p3 h)
    (fun x h => slitPlane_S_inv h) 
    (fun x => ⟨fun _ _ _ => analyticAt_const, fun _ _ _ => MeromorphicAt.const _ _⟩)
    (fun F G x => regularAt_mul hentry)
    (fun F γ x h => regularAt_act hgood hmer (slitPlane_ne_zero h)) hF hG
    (fun x h => RF x (by simpa only [jfac_S] using h)) (fun x h => RG x (by simpa only [jfac_S] using h))
  by_cases hc0 : γ 1 0 = 0
  · have hne : ∀ x : ℂ × P × ℂ, x.2.2 ∈ cutPlane γ → x.2.2.im ≠ 0 := by
      intro x hx
      simpa only [cutPlane, hc0, lt_irrefl, if_false, Set.mem_setOf_eq] using hx
    have hdet := entries_det γ
    rw [hc0, mul_zero, sub_zero] at hdet
    rcases Int.eq_one_or_neg_one_of_mul_eq_one' hdet with ⟨-, hd⟩ | ⟨-, hd⟩
    · obtain ⟨H, h1, h2⟩ := key γ fun _ => hd
      exact ⟨H, h1, fun x hx => h2 x (jfac_mem_slitPlane γ (hne x hx) fun _ => hd)⟩
    · -- `γ = (γ S⁻¹) S`, and `γ S⁻¹` has lower row `(1, 0)`
      have e10 : (γ * ModularGroup.S⁻¹) 1 0 = 1 := by
        rw [mul_entry, hc0, hd, S_inv_entries.2.2.1]; norm_num
      obtain ⟨H, h1, h2⟩ := key (γ * ModularGroup.S⁻¹) fun h => absurd (e10.symm.trans h) one_ne_zero
      refine ⟨fun x => H (actPt ModularGroup.S x) * F x, fun x hx => ?_, fun x hx => ?_⟩
      · have h := hc (γ * ModularGroup.S⁻¹) ModularGroup.S x hx
        rw [inv_mul_cancel_right] at h
        simp only [h, h1 _ (hdom _ x hx), hF x hx]
      · have hi := hne x hx
        refine regularAt_mul hentry (regularAt_act hgood hmer (jfac_ne_zero _ hi) (h2 _ ?_))
          (RF x (mem_slitPlane_iff.2 (Or.inr hi)))
        exact jfac_mem_slitPlane _ (actT_im_ne_zero _ hi)
          fun h => absurd (e10.symm.trans h) one_ne_zero
  · obtain ⟨H, h1, h2⟩ := key γ fun h => absurd h hc0
    refine ⟨H, h1, fun x hτ => h2 x ?_⟩
    show jfac γ x.2.2 ∈ slitPlane
    rw [mem_slitPlane_iff, jfac_im, jfac_re]
    by_cases hi : x.2.2.im = 0
    · left
      rcases lt_or_gt_of_ne hc0 with hneg | hpos
      · have hn : ((γ 1 0 : ℤ) : ℝ) < 0 := by exact_mod_cast hneg
        simp only [cutPlane, not_lt.2 hneg.le, hneg, if_true, if_false, Set.mem_setOf_eq, hi,
          true_and, not_le] at hτ
        rw [lt_div_iff_of_neg hn] at hτ; linarith
      · have hp : (0 : ℝ) < ((γ 1 0 : ℤ) : ℝ) := by exact_mod_cast hpos
        simp only [cutPlane, hpos, if_true, Set.mem_setOf_eq, hi, true_and, not_le] at hτ
        rw [div_lt_iff₀ hp] at hτ; linarith
    · right; exact mul_ne_zero (Int.cast_ne_zero.2 hc0) hi

end QOU.QCalculus.GaroufalidisWheelerSlash
