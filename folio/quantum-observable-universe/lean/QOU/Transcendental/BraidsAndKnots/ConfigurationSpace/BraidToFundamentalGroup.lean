import QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.BraidRelation
import QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.FarCommute
import HeckeTemperleyLieb.BraidGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# The Artin braid group maps to `π₁(Conf_{n+1}(ℂ)/S_{n+1})`

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §3b (bean `qou-xp08`, open item 4).

`braidToPi1 n : BraidGroup n →* FundamentalGroup (UConf (n + 1) ℂ) x₀` sends the Artin generator
`σᵢ` to the class of the half-twist loop `halfTwist i (i + 1)` at the standard configuration
`x₀ = {0, 1, …, n}` (`braidToPi1_σ`). It is well defined because the half-twists satisfy the
Artin relations: far commutation (`halfTwist_far_comm`) and the braid relation
(`halfTwist_braid`). This is the algebraic half of `π₁(Conf_n(ℂ)/S_n) ≅ B_n`; that the map is
bijective stays cited (Fox–Neuwirth 1962).

Archimedean step: T3 braidToPi1_σ (the generators go to the half-twist loops).
-/

namespace QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

open CategoryTheory QOU.MathlibExt.Braid

/-- The class of a loop at the standard configuration of `n + 1` points. -/
noncomputable def loopClass (n : ℕ) (p : Path (UConf.mk (stdConf (n + 1))) (UConf.mk (stdConf (n + 1)))) :
    FundamentalGroup (UConf (n + 1) ℂ) (UConf.mk (stdConf (n + 1))) :=
  asIso (⟦p⟧ : (⟨UConf.mk (stdConf (n + 1))⟩ : FundamentalGroupoid (UConf (n + 1) ℂ)) ⟶
    ⟨UConf.mk (stdConf (n + 1))⟩)

/-- The class of the half-twist `σᵢ`. -/
noncomputable def halfTwistClass (n : ℕ) (i : Fin n) :
    FundamentalGroup (UConf (n + 1) ℂ) (UConf.mk (stdConf (n + 1))) :=
  loopClass n (halfTwist i.castSucc i.succ (by simp))

/-- **`B_n → π₁`**, `σᵢ ↦ [σᵢ]`. -/
noncomputable def braidToPi1 (n : ℕ) :
    BraidGroup n →* FundamentalGroup (UConf (n + 1) ℂ) (UConf.mk (stdConf (n + 1))) :=
  PresentedGroup.toGroup (f := halfTwistClass n) (by
    -- homotopic composites give equal products (a product reads right to left)
    have two : ∀ p q r s : Path (UConf.mk (stdConf (n + 1))) (UConf.mk (stdConf (n + 1))),
        (p.trans q).Homotopic (r.trans s) →
        loopClass n q * loopClass n p = loopClass n s * loopClass n r := by
      intro p q r s h
      apply Iso.ext
      change (Path.Homotopic.Quotient.comp ⟦p⟧ ⟦q⟧ : Path.Homotopic.Quotient _ _) =
        Path.Homotopic.Quotient.comp ⟦r⟧ ⟦s⟧
      rw [← Path.Homotopic.comp_lift, ← Path.Homotopic.comp_lift]
      exact Quotient.sound h
    have three : ∀ p q r s t u : Path (UConf.mk (stdConf (n + 1))) (UConf.mk (stdConf (n + 1))),
        (p.trans (q.trans r)).Homotopic (s.trans (t.trans u)) →
        loopClass n r * loopClass n q * loopClass n p =
          loopClass n u * loopClass n t * loopClass n s := by
      intro p q r s t u h
      apply Iso.ext
      change (Path.Homotopic.Quotient.comp ⟦p⟧ (Path.Homotopic.Quotient.comp ⟦q⟧ ⟦r⟧) :
        Path.Homotopic.Quotient _ _) =
        Path.Homotopic.Quotient.comp ⟦s⟧ (Path.Homotopic.Quotient.comp ⟦t⟧ ⟦u⟧)
      rw [← Path.Homotopic.comp_lift, ← Path.Homotopic.comp_lift, ← Path.Homotopic.comp_lift,
        ← Path.Homotopic.comp_lift]
      exact Quotient.sound h
    rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
      exact two _ _ _ _ (halfTwist_far_comm _ _ _ _ (by simp) (by simp) (by simpa using hij)).symm
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [mul_inv_eq_one]
      have hk : ((⟨(i : ℕ) + 1, h⟩ : Fin n).succ : ℕ) = (i.succ : ℕ) + 1 := by simp
      have hg : halfTwistClass n ⟨(i : ℕ) + 1, h⟩ =
          loopClass n (halfTwist i.succ (⟨(i : ℕ) + 1, h⟩ : Fin n).succ hk) := by
        have e : ∀ (a b : Fin (n + 1)) (hab : (b : ℕ) = a + 1) (a' : Fin (n + 1))
            (hab' : (b : ℕ) = a' + 1), a = a' → halfTwist a b hab = halfTwist a' b hab' := by
          rintro a b hab a' hab' rfl; rfl
        unfold halfTwistClass
        rw [e _ _ _ i.succ hk (Fin.ext (by simp))]
      rw [hg]
      exact three _ _ _ _ _ _ (halfTwist_braid i.castSucc i.succ _ (by simp) hk).symm)

/-- The generators go to the half-twist loops. -/
theorem braidToPi1_σ (n : ℕ) (i : Fin n) :
    braidToPi1 n (σ i) = loopClass n (halfTwist i.castSucc i.succ (by simp)) := by
  simp only [braidToPi1, σ]
  erw [PresentedGroup.toGroup.of]
  rfl

end QOU.Transcendental.BraidsAndKnots.ConfigurationSpace
