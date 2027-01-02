import QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.HalfTwist
import QOU.Core.TwoTwistPositions
import Mathlib.Topology.Homotopy.Product

/-!
# Far-apart half-twists commute in `π₁(Conf_n(ℂ)/S_n)`

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §3b (bean `qou-xp08`, open item 4).

For blocks `{i, i + 1}` and `{k, k + 1}` with `i + 2 ≤ k`, the loops `σᵢ` and `σₖ`
(`halfTwist`) commute up to homotopy rel end points (`halfTwist_far_comm`): the far-commutation
relation of the Artin presentation holds for the half-twist loops.

Why. Run both twists at independent times: `Φ(s, t)` is the configuration with block `i` at
time `s` of its twist and block `k` at time `t` of its own (`QOU.Core.TwoTwistPositions`; the
points stay distinct because the blocks are disjoint). Its four edges are `σᵢ` (bottom and top:
the top has block `k` exchanged, the same unordered configuration) and `σₖ` (left and right).
Going along the bottom then the right edge, or the left then the top, are both homotopic in the
square to its diagonal (`Path.Homotopic.comp_prod_eq_prod_comp`), and `Φ` carries that homotopy
to `σᵢ ⬝ σₖ ≃ σₖ ⬝ σᵢ`.

Archimedean step: T3 halfTwist_far_comm (a homotopy of loops built from a square of
configurations).
-/

namespace QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

open Real unitInterval QOU.Core.HalfTwistPositions QOU.Core.TwoTwistPositions

variable {n : ℕ} (i i' k k' : Fin n)

/-- The square `(s, t) ↦` (block `i` at time `s`, block `k` at time `t`). -/
noncomputable def twistSquare (hi : (i' : ℕ) = i + 1) (hk : (k' : ℕ) = k + 1)
    (hfar : (i : ℕ) + 2 ≤ k) : C(I × I, UConf n ℂ) where
  toFun p := UConf.mk ⟨twistPos2 i i' k k' (twistU p.1) (twistU p.2),
    twistPos2_injective i i' k k' hi hk hfar _ _
    (by
      have h : (twistU p.1).re = (1 - Real.cos (π * p.1)) / 2 := by
        simp only [twistU, Circle.coe_exp, Complex.div_ofNat_re, Complex.sub_re, Complex.one_re]
        rw [Complex.exp_ofReal_mul_I_re]
      rw [h]; constructor <;> nlinarith [Real.cos_le_one (π * p.1), Real.neg_one_le_cos (π * p.1)])
    (by
      have h : (twistU p.2).re = (1 - Real.cos (π * p.2)) / 2 := by
        simp only [twistU, Circle.coe_exp, Complex.div_ofNat_re, Complex.sub_re, Complex.one_re]
        rw [Complex.exp_ofReal_mul_I_re]
      rw [h]; constructor <;> nlinarith [Real.cos_le_one (π * p.2), Real.neg_one_le_cos (π * p.2)])
    (by
      have : 1 - 2 * twistU p.1 = (Circle.exp (π * p.1) : ℂ) := by unfold twistU; ring
      rw [this]; exact Circle.coe_ne_zero _)
    (by
      have : 1 - 2 * twistU p.2 = (Circle.exp (π * p.2) : ℂ) := by unfold twistU; ring
      rw [this]; exact Circle.coe_ne_zero _)⟩
  continuous_toFun := continuous_quot_mk.comp (continuous_induced_rng.2
    (continuous_pi fun j => by
      show Continuous fun p : I × I => twistPos i i' (twistU p.1) j + (twistSign k k' j : ℂ) * twistU p.2
      unfold twistPos twistU; fun_prop))

/-- **Far commutation.** For `i + 2 ≤ k`, `σᵢ ⬝ σₖ ≃ σₖ ⬝ σᵢ` rel end points. -/
theorem halfTwist_far_comm (hi : (i' : ℕ) = i + 1) (hk : (k' : ℕ) = k + 1)
    (hfar : (i : ℕ) + 2 ≤ k) :
    ((halfTwist i i' hi).trans (halfTwist k k' hk)).Homotopic
      ((halfTwist k k' hk).trans (halfTwist i i' hi)) := by
  let Φ := twistSquare i i' k k' hi hk hfar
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
  have ne : ∀ a b : Fin n, (a : ℕ) ≠ b → a ≠ b := fun a b h e => h (congrArg Fin.val e)
  have hii : i ≠ i' := ne _ _ (by omega)
  have hkk : k ≠ k' := ne _ _ (by omega)
  have hik : i ≠ k := ne _ _ (by omega)
  have hik' : i ≠ k' := ne _ _ (by omega)
  have hi'k : i' ≠ k := ne _ _ (by omega)
  have hi'k' : i' ≠ k' := ne _ _ (by omega)
  have e1 : ∀ s, Φ (s, 0) = halfTwist i i' hi s := fun s =>
    congrArg UConf.mk (Subtype.ext (funext fun j => by
      simp [twistPos2, hu0, twistConf]))
  have e3 : ∀ t, Φ (0, t) = halfTwist k k' hk t := fun t =>
    congrArg UConf.mk (Subtype.ext (funext fun j => by
      simp [twistPos2, hu0, twistConf, twistPos]))
  have e2 : ∀ t, Φ (1, t) = halfTwist k k' hk t := fun t => by
    show UConf.mk _ = UConf.mk (twistConf k k' hk t)
    refine Quotient.sound ?_
    refine ⟨Equiv.swap i i', Subtype.ext (funext fun j => ?_)⟩
    show twistPos k k' (twistU t) ((Equiv.swap i i')⁻¹ j) = twistPos2 i i' k k' (twistU 1) (twistU t) j
    rw [Equiv.swap_inv, hu1]
    simp only [twistPos2, twistPos, twistSign, mul_one]
    by_cases h1 : j = i
    · subst h1; rw [Equiv.swap_apply_left]
      simp only [hik, hik', hi'k, hi'k', if_false, if_true]; push_cast [hi]; ring
    · by_cases h2 : j = i'
      · subst h2; rw [Equiv.swap_apply_right]
        simp only [hik, hik', hi'k, hi'k', if_false, if_true, h1]; push_cast [hi]; ring
      · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]; simp [h1, h2]
  have e4 : ∀ s, Φ (s, 1) = halfTwist i i' hi s := fun s => by
    show UConf.mk _ = UConf.mk (twistConf i i' hi s)
    refine Quotient.sound ?_
    refine ⟨Equiv.swap k k', Subtype.ext (funext fun j => ?_)⟩
    show twistPos i i' (twistU s) ((Equiv.swap k k')⁻¹ j) = twistPos2 i i' k k' (twistU s) (twistU 1) j
    rw [Equiv.swap_inv, hu1]
    simp only [twistPos2, twistPos, twistSign, mul_one]
    by_cases h1 : j = k
    · subst h1; rw [Equiv.swap_apply_left]
      simp only [hik.symm, hik'.symm, hi'k.symm, hi'k'.symm, if_false, if_true]
      push_cast [hk]; ring
    · by_cases h2 : j = k'
      · subst h2; rw [Equiv.swap_apply_right]
        simp only [hik.symm, hik'.symm, hi'k.symm, hi'k'.symm, if_false, if_true, h1]
        push_cast [hk]; ring
      · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]; simp [h1, h2]
  have h00 : Φ (0, 0) = UConf.mk (stdConf n) := (e1 0).trans (halfTwist i i' hi).source
  have h11 : Φ (1, 1) = UConf.mk (stdConf n) := (e2 1).trans (halfTwist k k' hk).target
  have aux : ∀ {a b c d : UConf n ℂ} (h : a = c) (h' : b = d) {p q : Path a b}, p.Homotopic q →
      (p.cast h.symm h'.symm).Homotopic (q.cast h.symm h'.symm) := by
    intro a b c d h h' p q hpq; subst h h'; exact hpq
  convert aux h00 h11 hmap using 1 <;> ext t <;>
    simp only [Path.trans_apply, Path.cast_coe, Path.map_coe, Path.prod_coe, Path.refl_apply,
      Function.comp_apply] <;> split_ifs <;> simp [α, e1, e2, e3, e4] <;> rfl

end QOU.Transcendental.BraidsAndKnots.ConfigurationSpace
