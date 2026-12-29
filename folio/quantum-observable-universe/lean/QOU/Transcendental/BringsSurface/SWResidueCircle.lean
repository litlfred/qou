import Mathlib.Analysis.Complex.CauchyIntegral

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The residue theorem on a circle, for a function given by its principal parts

Bean `qou-w8z3`, for `prop:sw-period-residue-sum` (cited `forster1981` Thm. 10.21). A meromorphic
function on a neighbourhood of a closed disc with finitely many poles is a holomorphic function
plus the principal parts at its poles; for a rational function on the `z`-line, such as the
prolonged Seiberg–Witten differential, this is the partial-fraction decomposition. For such a
function, with no pole on the circle `|z - c| = R`, the circle integral is `2πi` times the sum of
the residues (the coefficients of `(z - p)⁻¹`) at the poles inside the circle. Poles outside the
circle and all higher-order terms contribute nothing.

Archimedean step: T3 circleIntegral_principal_parts
-/

namespace QOU.Transcendental.Brings.SWResidue

open Complex Metric Real

/-- **Residue theorem on a circle.** Let `f = g + Σ_{p ∈ P} Σ_{k < m} a p k (z - p)^{-(k+1)}` with
`g` continuous on the closed disc and holomorphic inside, and no pole `p ∈ P` on the circle. Then
`∮_{|z-c|=R} f = 2πi Σ_{p ∈ P, |p - c| < R} a p 0`. -/
theorem circleIntegral_principal_parts {c : ℂ} {R : ℝ} (hR : 0 < R) (g : ℂ → ℂ)
    (hgc : ContinuousOn g (closedBall c R)) (hgd : ∀ z ∈ ball c R, DifferentiableAt ℂ g z)
    (P : Finset ℂ) (m : ℕ) (hm : 0 < m) (a : ℂ → ℕ → ℂ) (hP : ∀ p ∈ P, dist p c ≠ R) :
    (∮ z in C(c, R), (g z + ∑ p ∈ P, ∑ k ∈ Finset.range m, a p k * (z - p) ^ (-((k : ℤ) + 1))))
      = 2 * π * I * ∑ p ∈ P.filter (fun p => dist p c < R), a p 0 := by
  -- integral of a finite sum
  have hsum : ∀ {ι : Type} [DecidableEq ι] (s : Finset ι) (f : ι → ℂ → ℂ),
      (∀ i ∈ s, CircleIntegrable (f i) c R) →
        CircleIntegrable (fun z => ∑ i ∈ s, f i z) c R ∧
          (∮ z in C(c, R), ∑ i ∈ s, f i z) = ∑ i ∈ s, ∮ z in C(c, R), f i z := by
    intro ι _ s f hf
    induction s using Finset.induction_on with
    | empty => simp [circleIntegrable_const, circleIntegral]
    | insert i s hi ih =>
      have ih' := ih (fun j hj => hf j (Finset.mem_insert_of_mem hj))
      have hfi := hf i (Finset.mem_insert_self i s)
      simp only [Finset.sum_insert hi]
      exact ⟨hfi.add ih'.1, by rw [circleIntegral.integral_add hfi ih'.1, ih'.2]⟩
  -- each pole term is integrable
  have hterm : ∀ p ∈ P, ∀ k : ℕ,
      CircleIntegrable (fun z => a p k * (z - p) ^ (-((k : ℤ) + 1))) c R := by
    intro p hp k
    have hi : CircleIntegrable (fun z => (z - p) ^ (-((k : ℤ) + 1))) c R := by
      rw [circleIntegrable_sub_zpow_iff]
      right; right
      simp only [mem_sphere, abs_of_pos hR]
      exact hP p hp
    have := hi.const_smul (a := a p k)
    exact this
  -- each pole term's integral
  have hval : ∀ p ∈ P, ∀ k : ℕ,
      (∮ z in C(c, R), a p k * (z - p) ^ (-((k : ℤ) + 1))) =
        if k = 0 ∧ dist p c < R then 2 * π * I * a p 0 else 0 := by
    intro p hp k
    rw [circleIntegral.integral_const_mul]
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · simp only [Nat.cast_zero, zero_add, true_and, zpow_neg_one]
      by_cases hin : dist p c < R
      · rw [if_pos hin, circleIntegral.integral_sub_inv_of_mem_ball (mem_ball.2 hin)]
        ring
      · rw [if_neg hin]
        have hout : R < dist p c := lt_of_le_of_ne (not_lt.1 hin) (hP p hp).symm
        have hne : ∀ z ∈ closedBall c R, z - p ≠ 0 := by
          intro z hz h
          rw [sub_eq_zero] at h
          subst h
          exact absurd (mem_closedBall.1 hz) (not_le.2 hout)
        rw [circleIntegral_eq_zero_of_differentiable_on_off_countable (f := fun z => (z - p)⁻¹)
          hR.le Set.countable_empty
          ((continuousOn_id.sub continuousOn_const).inv₀ hne)
          (fun z hz => ((differentiableAt_id.sub (differentiableAt_const p)).inv
            (hne z (ball_subset_closedBall hz.1))))]
        simp
    · rw [circleIntegral.integral_sub_zpow_of_ne (by omega) c p R]
      simp [Nat.pos_iff_ne_zero.1 hk]
  have hin : ∀ p ∈ P, CircleIntegrable
      (fun z => ∑ k ∈ Finset.range m, a p k * (z - p) ^ (-((k : ℤ) + 1))) c R :=
    fun p hp => (hsum _ _ (fun k _ => hterm p hp k)).1
  have hgI : CircleIntegrable g c R := (hgc.mono sphere_subset_closedBall).circleIntegrable hR.le
  rw [circleIntegral.integral_add hgI (hsum _ _ hin).1, (hsum _ _ hin).2,
    circleIntegral_eq_zero_of_differentiable_on_off_countable hR.le Set.countable_empty hgc
      (fun z hz => hgd z hz.1), zero_add]
  rw [Finset.sum_filter, Finset.mul_sum]
  refine Finset.sum_congr rfl fun p hp => ?_
  rw [(hsum _ _ (fun k _ => hterm p hp k)).2, Finset.sum_congr rfl (fun k _ => hval p hp k)]
  rw [Finset.sum_eq_single 0 (fun k _ hk => by simp [hk])
    (fun h => absurd (Finset.mem_range.2 hm) h)]
  by_cases hin : dist p c < R <;> simp [hin]

end QOU.Transcendental.Brings.SWResidue
