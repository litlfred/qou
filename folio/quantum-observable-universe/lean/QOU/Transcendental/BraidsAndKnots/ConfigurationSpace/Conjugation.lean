import QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.HalfTwist
import QOU.Core.BlockRotationPositions
import Mathlib.Topology.Homotopy.Product

/-!
# Conjugating `σᵢ` by the block half-turn gives `σᵢ₊₁`

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §3b (bean `qou-xp08`, open item 4).

`blockTurn i i' i''` is the loop that turns the three points `i, i + 1, i + 2` of the standard
configuration rigidly by the angle `π` about the middle one (it ends at the same unordered
configuration: `i` and `i + 2` have exchanged). The theorem `blockTurn_conj` says
`Δ ⬝ σᵢ₊₁ ≃ σᵢ ⬝ Δ` rel end points, where `Δ = blockTurn` and `σ = halfTwist`.

Why. Let `Φ(s, t)` be the configuration in which the pair `(i, i + 1)` is at time `t` of its
half-twist and then the whole block is turned by `π s` about `i + 1` (`rotPos`; the points stay
distinct by `rotPos_injective_of_chord`: the block stays in the unit disc about `i + 1`, every
other point is at distance at least two). Its edges: `s = 0` is `σᵢ`; `t = 0` is `Δ`; `t = 1` is
`Δ` with `i, i + 1` relabelled; `s = 1` is `σᵢ₊₁` with `i, i + 2` relabelled, because the
half-turn carries the pair `(i, i + 1)` onto the pair `(i + 1, i + 2)`. As for
`halfTwist_far_comm`, the two ways round the square are homotopic, and `Φ` carries that
homotopy to the relation.

Archimedean step: T3 blockTurn_conj (a homotopy of loops built from a square of
configurations).
-/

namespace QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

open Real unitInterval QOU.Core.HalfTwistPositions QOU.Core.BlockRotationPositions

variable {n : ℕ} (i i' i'' : Fin n)

/-- The pair `(i, i')` at time `t` of its half-twist, then the block `{i, i', i''}` turned by
`π s` about `i + 1`. -/
noncomputable def turnConf (hi : (i' : ℕ) = i + 1) (hi' : (i'' : ℕ) = i' + 1) (s t : ℝ) :
    Conf n ℂ :=
  ⟨rotPos i i' i'' (Circle.exp (π * s)) (twistU t),
    rotPos_injective_of_chord i i' i'' hi (by omega) _ _ (Circle.exp (π * t))
      (Circle.normSq_coe _) (Circle.normSq_coe _) (by unfold twistU; ring)⟩

/-- The block half-turn `Δ`: the block `{i, i + 1, i + 2}` turned by `π` about `i + 1`. -/
noncomputable def blockTurn (hi : (i' : ℕ) = i + 1) (hi' : (i'' : ℕ) = i' + 1) :
    Path (UConf.mk (stdConf n)) (UConf.mk (stdConf n)) where
  toFun s := UConf.mk (turnConf i i' i'' hi hi' s 0)
  continuous_toFun := continuous_quot_mk.comp (continuous_induced_rng.2
    (continuous_pi fun j => by
      show Continuous fun s : I => rotPos i i' i'' (Circle.exp (π * s)) (twistU 0) j
      unfold rotPos twistPos twistU; split_ifs <;> fun_prop))
  source' := congrArg UConf.mk (Subtype.ext (funext fun j => by
    simp only [turnConf, stdConf, rotPos, twistPos, twistU, Set.Icc.coe_zero, mul_zero,
      Circle.exp_zero, Circle.coe_one, sub_self, zero_div, one_mul]
    split_ifs <;> ring))
  target' := by
    have ne : ∀ a b : Fin n, (a : ℕ) ≠ b → a ≠ b := fun a b h e => h (congrArg Fin.val e)
    have hii : i ≠ i' := ne _ _ (by omega)
    have hii'' : i ≠ i'' := ne _ _ (by omega)
    have hi'i'' : i' ≠ i'' := ne _ _ (by omega)
    have hm1 : ((Circle.exp (π * ((1 : I) : ℝ)) : Circle) : ℂ) = -1 := by
      simp only [Set.Icc.coe_one, mul_one, Circle.coe_exp]; exact Complex.exp_pi_mul_I
    refine Quotient.sound ⟨Equiv.swap i i'', Subtype.ext (funext fun j => ?_)⟩
    show ((((Equiv.swap i i'')⁻¹ j : Fin n) : ℕ) : ℂ) =
      rotPos i i' i'' (Circle.exp (π * ((1 : I) : ℝ))) (twistU 0) j
    rw [Equiv.swap_inv, hm1]
    have hu0 : twistU 0 = 0 := by simp [twistU]
    simp only [rotPos, inBlock, twistPos, twistSign, hu0, mul_zero, add_zero]
    by_cases h1 : j = i
    · subst h1; rw [Equiv.swap_apply_left]; simp only [true_or, if_true]
      push_cast [hi, hi']; ring
    · by_cases h3 : j = i''
      · subst h3; rw [Equiv.swap_apply_right]; simp only [or_true, if_true]
        push_cast [hi, hi']; ring
      · rw [Equiv.swap_apply_of_ne_of_ne h1 h3]
        by_cases h2 : j = i'
        · subst h2; simp only [true_or, or_true, if_true]; push_cast [hi]; ring
        · simp [h1, h2, h3]

/-- The square `(s, t) ↦ turnConf s t`. -/
noncomputable def turnSquare (hi : (i' : ℕ) = i + 1) (hi' : (i'' : ℕ) = i' + 1) :
    C(I × I, UConf n ℂ) where
  toFun p := UConf.mk (turnConf i i' i'' hi hi' p.1 p.2)
  continuous_toFun := continuous_quot_mk.comp (continuous_induced_rng.2
    (continuous_pi fun j => by
      show Continuous fun p : I × I => rotPos i i' i'' (Circle.exp (π * p.1)) (twistU p.2) j
      unfold rotPos twistPos twistU; split_ifs <;> fun_prop))

/-- **Conjugation.** `Δ ⬝ σᵢ₊₁ ≃ σᵢ ⬝ Δ` rel end points. -/
theorem blockTurn_conj (hi : (i' : ℕ) = i + 1) (hi' : (i'' : ℕ) = i' + 1) :
    ((blockTurn i i' i'' hi hi').trans (halfTwist i' i'' hi')).Homotopic
      ((halfTwist i i' hi).trans (blockTurn i i' i'' hi hi')) := by
  let Φ := turnSquare i i' i'' hi hi'
  let α : Path (0 : I) 1 := ⟨ContinuousMap.id I, rfl, rfl⟩
  have key : ((α.prod (Path.refl (0 : I))).trans ((Path.refl (1 : I)).prod α)).Homotopic
      (((Path.refl (0 : I)).prod α).trans (α.prod (Path.refl (1 : I)))) := by
    suffices h : Path.Homotopic.Quotient.mk ((α.prod (Path.refl (0 : I))).trans ((Path.refl (1 : I)).prod α)) =
        Path.Homotopic.Quotient.mk (((Path.refl (0 : I)).prod α).trans (α.prod (Path.refl (1 : I)))) from
      Path.Homotopic.Quotient.eq.mp h
    rw [Path.Homotopic.Quotient.mk_trans, Path.Homotopic.Quotient.mk_trans, ← Path.Homotopic.prod_lift,
      ← Path.Homotopic.prod_lift, ← Path.Homotopic.prod_lift, ← Path.Homotopic.prod_lift,
      Path.Homotopic.comp_prod_eq_prod_comp, Path.Homotopic.comp_prod_eq_prod_comp,
      ← Path.Homotopic.Quotient.mk_trans, ← Path.Homotopic.Quotient.mk_trans]
    congr 1
    · exact Quotient.sound ⟨(Path.Homotopy.transRefl α).trans (Path.Homotopy.reflTrans α).symm⟩
    · exact Quotient.sound ⟨(Path.Homotopy.reflTrans α).trans (Path.Homotopy.transRefl α).symm⟩
  have hmap := key.map Φ
  rw [Path.map_trans, Path.map_trans] at hmap
  have hu0 : twistU 0 = 0 := by simp [twistU]
  have hu1 : twistU 1 = 1 := by
    simp only [twistU, mul_one, Circle.coe_exp]
    rw [Complex.exp_pi_mul_I]; norm_num
  have hρ0 : ((Circle.exp (π * 0) : Circle) : ℂ) = 1 := by simp
  have hρ1 : ((Circle.exp (π * 1) : Circle) : ℂ) = -1 := by
    simp only [mul_one, Circle.coe_exp]; exact Complex.exp_pi_mul_I
  have ne : ∀ a b : Fin n, (a : ℕ) ≠ b → a ≠ b := fun a b h e => h (congrArg Fin.val e)
  have hii : i ≠ i' := ne _ _ (by omega)
  have hii'' : i ≠ i'' := ne _ _ (by omega)
  have hi'i'' : i' ≠ i'' := ne _ _ (by omega)
  -- bottom edge: the half-turn
  have e1 : ∀ s, Φ (s, 0) = blockTurn i i' i'' hi hi' s := fun s => rfl
  -- left edge: `σᵢ`
  have e3 : ∀ t, Φ (0, t) = halfTwist i i' hi t := fun t =>
    congrArg UConf.mk (Subtype.ext (funext fun j => by
      show rotPos i i' i'' (Circle.exp (π * ((0 : I) : ℝ))) (twistU t) j = twistPos i i' (twistU t) j
      rw [Set.Icc.coe_zero, hρ0]; unfold rotPos; split_ifs <;> ring))
  -- right edge: `σᵢ₊₁`, with `i` and `i + 2` relabelled
  have e2 : ∀ t, Φ (1, t) = halfTwist i' i'' hi' t := fun t => by
    show UConf.mk _ = UConf.mk (twistConf i' i'' hi' t)
    refine Quotient.sound ?_
    refine ⟨Equiv.swap i i'', Subtype.ext (funext fun j => ?_)⟩
    show twistPos i' i'' (twistU t) ((Equiv.swap i i'')⁻¹ j) =
      rotPos i i' i'' (Circle.exp (π * ((1 : I) : ℝ))) (twistU t) j
    rw [Equiv.swap_inv, Set.Icc.coe_one, hρ1]
    simp only [rotPos, inBlock, twistPos, twistSign]
    by_cases h1 : j = i
    · subst h1; rw [Equiv.swap_apply_left]
      simp only [true_or, if_true, hii, hii'', hi'i''.symm, if_false]
      push_cast [hi, hi']; ring
    · by_cases h3 : j = i''
      · subst h3; rw [Equiv.swap_apply_right]
        simp only [or_true, if_true, hii, hii'', hii''.symm, hi'i''.symm, if_false]
        push_cast [hi, hi']; ring
      · rw [Equiv.swap_apply_of_ne_of_ne h1 h3]
        by_cases h2 : j = i'
        · subst h2; simp only [true_or, or_true, if_true, hii.symm, hi'i'', if_false]
          push_cast [hi]; ring
        · simp [h1, h2, h3]
  -- top edge: the half-turn, with `i` and `i + 1` relabelled
  have e4 : ∀ s, Φ (s, 1) = blockTurn i i' i'' hi hi' s := fun s => by
    show UConf.mk _ = UConf.mk (turnConf i i' i'' hi hi' s 0)
    refine Quotient.sound ?_
    refine ⟨Equiv.swap i i', Subtype.ext (funext fun j => ?_)⟩
    show rotPos i i' i'' (Circle.exp (π * s)) (twistU 0) ((Equiv.swap i i')⁻¹ j) =
      rotPos i i' i'' (Circle.exp (π * s)) (twistU 1) j
    rw [Equiv.swap_inv, hu0, hu1]
    simp only [rotPos, inBlock, twistPos, twistSign]
    by_cases h1 : j = i
    · subst h1; rw [Equiv.swap_apply_left]
      simp only [true_or, or_true, if_true, hii, hii.symm, hii'', hi'i'', if_false]
      push_cast [hi]; ring
    · by_cases h2 : j = i'
      · subst h2; rw [Equiv.swap_apply_right]
        simp only [true_or, or_true, if_true, hii, hii.symm, hii'', hi'i'', if_false]
        push_cast [hi]; ring
      · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]
        simp [h1, h2]
  have h00 : Φ (0, 0) = UConf.mk (stdConf n) := (e1 0).trans (blockTurn i i' i'' hi hi').source
  have h11 : Φ (1, 1) = UConf.mk (stdConf n) := (e2 1).trans (halfTwist i' i'' hi').target
  have aux : ∀ {a b c d : UConf n ℂ} (h : a = c) (h' : b = d) {p q : Path a b}, p.Homotopic q →
      (p.cast h.symm h'.symm).Homotopic (q.cast h.symm h'.symm) := by
    intro a b c d h h' p q hpq; subst h h'; exact hpq
  convert aux h00 h11 hmap using 1 <;> ext t <;>
    simp only [Path.trans_apply, Path.cast_coe, Path.map_coe, Path.prod_coe, Path.refl_apply,
      Function.comp_apply] <;> split_ifs <;> simp [α, e1, e2, e3, e4] <;> rfl

end QOU.Transcendental.BraidsAndKnots.ConfigurationSpace
