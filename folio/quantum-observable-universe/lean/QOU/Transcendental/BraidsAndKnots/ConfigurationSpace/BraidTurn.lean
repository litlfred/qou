import QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.BraidMix

/-!
# `σᵢ ⬝ (σᵢ₊₁ ⬝ σᵢ)` is homotopic to the block half-turn

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §3b (bean `qou-xp08`, open item 4).

`halfTwist_braid_turn`: the loop `σᵢ ⬝ (σᵢ₊₁ ⬝ σᵢ)` in `UConf n ℂ` is homotopic rel end points to
`Δ = blockTurn`, the half-turn of the block `{i, i + 1, i + 2}` about `i + 1`.

Why. Lift both loops to labelled positions and join them by straight lines (`braidMix`): weight
`1 − ν` on `σᵢ ⬝ (σᵢ₊₁ ⬝ σᵢ)`, `ν` on `Δ`, at the same time `τ`. The points stay distinct
(`braidMix_injective`), the three segments of the composite meet where they should (at `τ = ½`
and `τ = ¾` the twist parameters are `1` and then `0`, and the relabelled positions agree), at
`ν = 0` the lift of each segment is the half-twist up to relabelling, at `ν = 1` it is `Δ`, and
at `τ = 0, 1` both loops sit at the standard configuration (up to the exchange of `i`, `i + 2`),
so every intermediate loop is too.

Archimedean step: T3 halfTwist_braid_turn (a straight-line homotopy of loops).
-/

namespace QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

open Real unitInterval QOU.Core.HalfTwistPositions QOU.Core.BlockRotationPositions
  QOU.Core.BraidHomotopyPositions

variable {n : ℕ} (i i' i'' : Fin n)

/-- **`σᵢ σᵢ₊₁ σᵢ ≃ Δ`.** -/
theorem halfTwist_braid_turn (hi : (i' : ℕ) = i + 1) (hi' : (i'' : ℕ) = i' + 1) :
    ((halfTwist i i' hi).trans ((halfTwist i' i'' hi').trans (halfTwist i i' hi))).Homotopic
      (blockTurn i i' i'' hi hi') := by
  have ne : ∀ a b : Fin n, (a : ℕ) ≠ b → a ≠ b := fun a b h e => h (congrArg Fin.val e)
  have hii : i ≠ i' := ne _ _ (by omega)
  have hii'' : i ≠ i'' := ne _ _ (by omega)
  have hi'i'' : i' ≠ i'' := ne _ _ (by omega)
  -- `e^{iπτ}` at the times the segments use
  have E2 : ∀ τ : ℝ, (Circle.exp (π * (2 * τ)) : ℂ) = (Circle.exp (π * τ) : ℂ) ^ 2 := by
    intro τ; simp only [Circle.coe_exp]; rw [← Complex.exp_nat_mul]; congr 1; push_cast; ring
  have E4a : ∀ τ : ℝ, (Circle.exp (π * (2 * (2 * τ - 1))) : ℂ) = (Circle.exp (π * τ) : ℂ) ^ 4 := by
    intro τ; simp only [Circle.coe_exp]; rw [← Complex.exp_nat_mul]
    have : (↑(π * (2 * (2 * τ - 1))) * Complex.I) =
        ((4 : ℕ) : ℂ) * (↑(π * τ) * Complex.I) - 2 * π * Complex.I := by push_cast; ring
    rw [this, Complex.exp_sub, Complex.exp_two_pi_mul_I, div_one]
  have E4b : ∀ τ : ℝ, (Circle.exp (π * (2 * (2 * τ - 1) - 1)) : ℂ) =
      -((Circle.exp (π * τ) : ℂ) ^ 4) := by
    intro τ; simp only [Circle.coe_exp]; rw [← Complex.exp_nat_mul]
    have : (↑(π * (2 * (2 * τ - 1) - 1)) * Complex.I) =
        ((4 : ℕ) : ℂ) * (↑(π * τ) * Complex.I) - 2 * π * Complex.I - π * Complex.I := by
      push_cast; ring
    rw [this, Complex.exp_sub, Complex.exp_sub, Complex.exp_two_pi_mul_I, Complex.exp_pi_mul_I]
    ring
  have Ehalf : (Circle.exp (π * (1 / 2 : ℝ)) : ℂ) ^ 2 = -1 := by
    rw [← E2]; simp only [Circle.coe_exp]; norm_num
  have E34 : (Circle.exp (π * (3 / 4 : ℝ)) : ℂ) ^ 4 = -1 := by
    rw [← E4a]; simp only [Circle.coe_exp]; norm_num
  have E0 : (Circle.exp (π * (0 : ℝ)) : ℂ) = 1 := by simp
  have E1 : (Circle.exp (π * (1 : ℝ)) : ℂ) = -1 := by
    simp only [mul_one, Circle.coe_exp]; exact Complex.exp_pi_mul_I
  have hu0 : twistU 0 = 0 := by simp [twistU]
  -- the segments meet, and the end points
  have M1 : twistPos i i' 1 = seg2Pos i i' i'' 0 := by
    funext j
    by_cases h1 : j = i
    · subst h1; simp only [seg2Pos, twistPos, twistSign, Equiv.swap_apply_left, hii, hi'i'', if_true, if_false, mul_one, mul_zero, add_zero]; push_cast [hi, hi']; ring
    by_cases h2 : j = i'
    · subst h2; simp only [seg2Pos, twistPos, twistSign, Equiv.swap_apply_right, hii, hii.symm, hii'', if_true, if_false, mul_one, mul_zero, add_zero]; push_cast [hi, hi']; ring
    by_cases h3 : j = i''
    · subst h3; simp only [seg2Pos, twistPos, twistSign, Equiv.swap_apply_of_ne_of_ne hii''.symm hi'i''.symm, hii''.symm, hi'i''.symm, if_true, if_false, mul_one, mul_zero, add_zero]; push_cast [hi, hi']; ring
    simp only [seg2Pos, twistPos, twistSign, if_false, mul_one, mul_zero, add_zero, h1, h2, h3, Equiv.swap_apply_of_ne_of_ne h1 h2,
      if_false, Int.cast_zero]
  have M2 : seg2Pos i i' i'' 1 = seg3Pos i i' i'' 0 := by
    funext j
    by_cases h1 : j = i
    · subst h1; simp only [seg2Pos, seg3Pos, twistPos, twistSign, Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne hii''.symm hi'i''.symm, hii''.symm, hi'i'', hi'i''.symm, if_true, if_false, mul_one, mul_zero, add_zero]; push_cast [hi, hi']; ring
    by_cases h2 : j = i'
    · subst h2; simp only [seg2Pos, seg3Pos, twistPos, twistSign, Equiv.swap_apply_right, Equiv.swap_apply_of_ne_of_ne hii.symm hi'i'', hii, hii'', if_true, if_false, mul_one, mul_zero, add_zero]; push_cast [hi, hi']; ring
    by_cases h3 : j = i''
    · subst h3; simp only [seg2Pos, seg3Pos, twistPos, twistSign, Equiv.swap_apply_left, Equiv.swap_apply_right, Equiv.swap_apply_of_ne_of_ne hii''.symm hi'i''.symm, hii.symm, hi'i''.symm, if_true, if_false, mul_one, mul_zero, add_zero]; push_cast [hi, hi']; ring
    simp only [seg2Pos, seg3Pos, twistPos, twistSign, if_false, mul_one, mul_zero, add_zero, h1, h2, h3, Equiv.swap_apply_of_ne_of_ne h1 h2,
      Equiv.swap_apply_of_ne_of_ne h1 h3, if_false, Int.cast_zero]
  have M0 : twistPos i i' 0 = turnPos i i' i'' 1 := by
    funext j
    by_cases h1 : j = i
    · subst h1; simp only [turnPos, rotPos, inBlock, twistPos, twistSign, hii, hii'', true_or, if_true, if_false, mul_zero, add_zero]; ring
    by_cases h2 : j = i'
    · subst h2; simp only [turnPos, rotPos, inBlock, twistPos, twistSign, hii.symm, hi'i'', true_or, or_true, if_true, if_false, mul_zero, add_zero]; push_cast [hi, hi']; ring
    by_cases h3 : j = i''
    · subst h3; simp only [turnPos, rotPos, inBlock, twistPos, twistSign, hii''.symm, hi'i''.symm, or_true, if_true, if_false, mul_zero, add_zero]; push_cast [hi, hi']; ring
    simp only [turnPos, rotPos, inBlock, twistPos, twistSign, if_false, mul_zero, add_zero, h1, h2, h3, 
      if_false, or_self, Int.cast_zero]
  have M3 : seg3Pos i i' i'' 1 = turnPos i i' i'' (-1) := by
    funext j
    by_cases h1 : j = i
    · subst h1; simp only [seg3Pos, turnPos, rotPos, inBlock, twistPos, twistSign, Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne hii''.symm hi'i''.symm, hii, hii'', hii''.symm, hi'i''.symm, true_or, if_true, if_false, mul_one, mul_zero, add_zero]; push_cast [hi, hi']; ring
    by_cases h2 : j = i'
    · subst h2; simp only [seg3Pos, turnPos, rotPos, inBlock, twistPos, twistSign, Equiv.swap_apply_right, Equiv.swap_apply_of_ne_of_ne hii.symm hi'i'', hii, hii.symm, hi'i'', true_or, or_true, if_true, if_false, mul_one, mul_zero, add_zero]; push_cast [hi, hi']; ring
    by_cases h3 : j = i''
    · subst h3; simp only [seg3Pos, turnPos, rotPos, inBlock, twistPos, twistSign, Equiv.swap_apply_left, Equiv.swap_apply_right, hii.symm, hii''.symm, hi'i''.symm, or_true, if_true, if_false, mul_one, mul_zero, add_zero]; push_cast [hi, hi']; ring
    simp only [seg3Pos, turnPos, rotPos, inBlock, twistPos, twistSign, if_false, mul_one, mul_zero, add_zero, h1, h2, h3, Equiv.swap_apply_of_ne_of_ne h1 h2,
      Equiv.swap_apply_of_ne_of_ne h1 h3, if_false, or_self, Int.cast_zero]
  have mixSame : ∀ (ν : ℝ) (X : Fin n → ℂ), mixPos (1 - ν) ν X X = X := by
    intro ν X; funext j; simp only [mixPos]; push_cast; ring
  have mix0 : ∀ X Y : Fin n → ℂ, mixPos (1 - 0) 0 X Y = X := by
    intro X Y; funext j; simp [mixPos]
  have mix1 : ∀ X Y : Fin n → ℂ, mixPos (1 - 1) 1 X Y = Y := by
    intro X Y; funext j; simp [mixPos]
  refine ⟨{
    toFun := fun p => UConf.mk ⟨braidMix i i' i'' p.1 p.2,
      braidMix_injective i i' i'' hi hi' _ _ ⟨p.1.2.1, p.1.2.2⟩ ⟨p.2.2.1, p.2.2.2⟩⟩
    continuous_toFun := ?_
    map_zero_left := ?_
    map_one_left := ?_
    prop' := ?_ }⟩
  · -- continuity: three continuous pieces that agree where they meet
    refine continuous_quot_mk.comp (continuous_induced_rng.2 (continuous_pi fun j => ?_))
    show Continuous fun p : I × I => braidMix i i' i'' p.1 p.2 j
    have hb : ∀ ν τ : ℝ, braidMix i i' i'' ν τ j =
        if τ ≤ 1 / 2 then mixPos (1 - ν) ν (twistPos i i' ((1 - (Circle.exp (π * τ) : ℂ) ^ 2) / 2))
          (turnPos i i' i'' (Circle.exp (π * τ))) j
        else if τ ≤ 3 / 4 then
          mixPos (1 - ν) ν (seg2Pos i i' i'' ((1 - (Circle.exp (π * τ) : ℂ) ^ 4) / 2))
            (turnPos i i' i'' (Circle.exp (π * τ))) j
        else mixPos (1 - ν) ν (seg3Pos i i' i'' ((1 + (Circle.exp (π * τ) : ℂ) ^ 4) / 2))
          (turnPos i i' i'' (Circle.exp (π * τ))) j := by
      intro ν τ; unfold braidMix; split_ifs <;> rfl
    simp only [hb]
    have cA : Continuous fun p : I × I => mixPos (1 - (p.1 : ℝ)) p.1
        (twistPos i i' ((1 - (Circle.exp (π * p.2) : ℂ) ^ 2) / 2))
        (turnPos i i' i'' (Circle.exp (π * p.2))) j := by
      unfold mixPos twistPos turnPos rotPos; split_ifs <;> fun_prop
    have cB : Continuous fun p : I × I => mixPos (1 - (p.1 : ℝ)) p.1
        (seg2Pos i i' i'' ((1 - (Circle.exp (π * p.2) : ℂ) ^ 4) / 2))
        (turnPos i i' i'' (Circle.exp (π * p.2))) j := by
      unfold mixPos seg2Pos twistPos turnPos rotPos; split_ifs <;> fun_prop
    have cC : Continuous fun p : I × I => mixPos (1 - (p.1 : ℝ)) p.1
        (seg3Pos i i' i'' ((1 + (Circle.exp (π * p.2) : ℂ) ^ 4) / 2))
        (turnPos i i' i'' (Circle.exp (π * p.2))) j := by
      unfold mixPos seg3Pos twistPos turnPos rotPos; split_ifs <;> fun_prop
    refine Continuous.if_le cA (Continuous.if_le cB cC (by fun_prop) continuous_const ?_)
      (by fun_prop) continuous_const ?_
    · intro p hp
      rw [hp, E34]
      have h1 : (1 - (-1 : ℂ)) / 2 = 1 := by norm_num
      have h0 : (1 + (-1 : ℂ)) / 2 = 0 := by norm_num
      rw [h1, h0, M2]
    · intro p hp
      rw [if_pos (by rw [hp]; norm_num), hp]
      have h4 : (Circle.exp (π * (1 / 2 : ℝ)) : ℂ) ^ 4 = 1 := by
        rw [show (Circle.exp (π * (1 / 2 : ℝ)) : ℂ) ^ 4 = ((Circle.exp (π * (1 / 2 : ℝ)) : ℂ) ^ 2) ^ 2
          by ring, Ehalf]; norm_num
      have h1 : (1 - (-1 : ℂ)) / 2 = 1 := by norm_num
      have h0 : (1 - (1 : ℂ)) / 2 = 0 := by norm_num
      rw [Ehalf, h4, h1, h0, M1]
  · -- at `ν = 0`: the three half-twists, relabelled
    intro τ
    show UConf.mk _ = ((halfTwist i i' hi).trans ((halfTwist i' i'' hi').trans (halfTwist i i' hi))) τ
    rw [Path.trans_apply]
    split_ifs with h1
    · show UConf.mk _ = UConf.mk (twistConf i i' hi (2 * τ))
      congr 1; apply Subtype.ext; funext j
      show braidMix i i' i'' 0 τ j = twistPos i i' (twistU (2 * τ)) j
      unfold braidMix; rw [if_pos h1, mix0]; unfold twistU; rw [E2]
    · rw [Path.trans_apply]
      split_ifs with h2
      · show UConf.mk _ = UConf.mk (twistConf i' i'' hi' (2 * (2 * τ - 1)))
        refine Quotient.sound ⟨Equiv.swap i i', Subtype.ext (funext fun j => ?_)⟩
        show twistPos i' i'' (twistU (2 * (2 * τ - 1))) ((Equiv.swap i i')⁻¹ j) =
          braidMix i i' i'' 0 τ j
        have h2' : (τ : ℝ) ≤ 3 / 4 := by simp at h2; linarith
        unfold braidMix; rw [if_neg h1, if_pos h2', mix0]; unfold seg2Pos twistU
        rw [E4a, Equiv.swap_inv]
      · show UConf.mk _ = UConf.mk (twistConf i i' hi (2 * (2 * τ - 1) - 1))
        refine Quotient.sound ⟨(Equiv.swap i i' * Equiv.swap i i'')⁻¹,
          Subtype.ext (funext fun j => ?_)⟩
        show twistPos i i' (twistU (2 * (2 * τ - 1) - 1))
          (((Equiv.swap i i' * Equiv.swap i i'')⁻¹)⁻¹ j) = braidMix i i' i'' 0 τ j
        have h2' : ¬ (τ : ℝ) ≤ 3 / 4 := by simp at h2; linarith
        unfold braidMix; rw [if_neg h1, if_neg h2', mix0]; unfold seg3Pos twistU
        rw [E4b, inv_inv, Equiv.Perm.mul_apply, sub_neg_eq_add]
  · -- at `ν = 1`: the half-turn
    intro τ
    show UConf.mk _ = UConf.mk (turnConf i i' i'' hi hi' τ 0)
    congr 1; apply Subtype.ext; funext j
    show braidMix i i' i'' 1 τ j = rotPos i i' i'' (Circle.exp (π * τ)) (twistU 0) j
    rw [hu0]; unfold braidMix; split_ifs <;> rw [mix1] <;> rfl
  · -- the end points stay put
    intro ν x hx
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx
    rcases hx with rfl | rfl
    · refine Eq.trans ?_ ((blockTurn i i' i'' hi hi').source.trans
        (Path.source ((halfTwist i i' hi).trans ((halfTwist i' i'' hi').trans (halfTwist i i' hi)))).symm)
      show UConf.mk _ = UConf.mk (turnConf i i' i'' hi hi' 0 0)
      congr 1; apply Subtype.ext; funext j
      show braidMix i i' i'' ν 0 j = rotPos i i' i'' (Circle.exp (π * 0)) (twistU 0) j
      have h0 : (1 - (1 : ℂ) ^ 2) / 2 = 0 := by norm_num
      unfold braidMix; rw [if_pos (by norm_num), E0, hu0, h0, M0, mixSame]; rfl
    · refine Eq.trans ?_ ((blockTurn i i' i'' hi hi').target.trans
        (Path.target ((halfTwist i i' hi).trans ((halfTwist i' i'' hi').trans (halfTwist i i' hi)))).symm)
      show UConf.mk _ = UConf.mk (turnConf i i' i'' hi hi' 1 0)
      congr 1; apply Subtype.ext; funext j
      show braidMix i i' i'' ν 1 j = rotPos i i' i'' (Circle.exp (π * 1)) (twistU 0) j
      have h1 : (1 + (-1 : ℂ) ^ 4) / 2 = 1 := by norm_num
      unfold braidMix
      rw [if_neg (by norm_num), if_neg (by norm_num), E1, hu0, h1, M3, mixSame]; rfl

end QOU.Transcendental.BraidsAndKnots.ConfigurationSpace
