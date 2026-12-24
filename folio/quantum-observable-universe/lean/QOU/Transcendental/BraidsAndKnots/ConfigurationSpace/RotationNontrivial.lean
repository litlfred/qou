import QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.RotationDegree

/-!
# The full rotation of two or more points is not null-homotopic

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §3b (bean `qou-xp08`, open item 4).

For `n ≥ 2` the loop rotating a configuration of `n` points of `ℂ` once about the origin is not
homotopic rel end points to the constant loop (`fullRotation_not_nullhomotopic`): the constant
loop has discriminant degree `0`, its lift being constant, while every loop homotopic to the
rotation has degree `n(n − 1) ≠ 0` (`rotation_degree`). So the rotation is a nontrivial central
element of `π₁(UConf n ℂ, x)` (centrality: `FullRotation`).

Archimedean step: T3 fullRotation_not_nullhomotopic (the rotation loop is essential).
-/

namespace QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

open Real unitInterval

/-- **The full rotation of `n ≥ 2` points is essential** in `π₁(Conf_n(ℂ)/S_n)`. -/
theorem fullRotation_not_nullhomotopic {n : ℕ} (hn : 2 ≤ n) (x : UConf n ℂ) :
    ¬ (Path.refl x).Homotopic (orbitLoop fullRotation x) := by
  intro h
  have hdeg := rotation_degree x h
  have hrefl : phaseLoop x (Path.refl x) = Path.refl 1 := by
    ext t
    exact congrArg Subtype.val ((phaseLoop x (Path.refl x)).source)
  have h0 : degree (Path.refl (1 : Circle)) = 0 := by
    have hΓ : ContinuousMap.const I (0 : ℝ) = loopLift (Path.refl 1) :=
      (isCoveringMap_circleExp.eq_liftPath_iff' _).2 ⟨by funext t; simp, by simp⟩
    unfold degree
    rw [← hΓ]
    simp
  rw [hrefl, h0] at hdeg
  have : n * (n - 1) ≠ 0 := Nat.mul_ne_zero (by omega) (by omega)
  exact this (by exact_mod_cast hdeg.symm)

end QOU.Transcendental.BraidsAndKnots.ConfigurationSpace
