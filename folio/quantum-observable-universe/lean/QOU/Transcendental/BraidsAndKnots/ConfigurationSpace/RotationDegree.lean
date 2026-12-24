import QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.CircleDegree
import QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.FullRotation
import QOU.Core.ConfigurationDiscriminant

/-!
# The full rotation of a configuration has discriminant degree `n(n − 1)`

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §3b (bean `qou-xp08`, open item 4).

The discriminant `D(y) = ∏_{i≠j}(yᵢ − yⱼ)` (`QOU.Core.ConfigurationDiscriminant`) does not
depend on the labelling, so it is a continuous function `udisc` on `UConf n ℂ`, and it never
vanishes there. Its phase relative to a base configuration `x`, `y ↦ phase(D(y)/D(x))`
(`discPhase x`), is a continuous map `UConf n ℂ → S¹` sending `x` to `1`, so it carries each loop
`γ` at `x` to a loop `phaseLoop x γ` at `1` in the circle, whose degree (`CircleDegree`) depends
only on the homotopy class of `γ`.

**`rotation_degree`:** every loop homotopic to the full rotation of `x` (`FullRotation`) has
degree `n(n − 1)`. Proof: degree is a homotopy invariant, so it suffices to compute it for the
rotation itself. Rotating by `λ ∈ S¹` multiplies `D` by `λ^{n(n−1)}` (`offDiagDisc_smul`), which
already has modulus one; so the phase loop is `t ↦ e^{2πi n(n−1) t}`, whose lift from `0` is
`t ↦ 2π n(n−1) t`, ending at `2π n(n−1)`.

`n(n − 1)` is the exponent sum of `Δ² = (σ₁⋯σ_{n−1})^n`. Under the cited identification
`π₁(UConf n ℂ) ≅ B_n` the discriminant degree is the abelianisation `B_n → ℤ` (each `σᵢ` has
degree one; not proved here). Given those citations and Chow's `Z(B_n) = ⟨Δ²⟩`, the rotation
loop, central by `FullRotation`, is a power of `Δ²` with the exponent sum of `Δ²` itself, so it is
`Δ²` and not a higher power.

Archimedean step: T3 rotation_degree (the winding number of the discriminant along the rotation
loop).
-/

namespace QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

open Real unitInterval QOU.Core.ConfigurationDiscriminant

/-- The discriminant of an unordered configuration (well defined by relabelling invariance). -/
noncomputable def udisc {n : ℕ} : C(UConf n ℂ, ℂ) where
  toFun := Quotient.lift (fun y : Conf n ℂ => offDiagDisc y.1) (by
    rintro y z ⟨τ, rfl⟩
    exact offDiagDisc_perm z.1 τ⁻¹)
  continuous_toFun := by
    refine continuous_quot_lift _ ?_
    unfold offDiagDisc
    exact continuous_finset_prod _ fun p _ =>
      ((continuous_apply p.1).comp continuous_subtype_val).sub
        ((continuous_apply p.2).comp continuous_subtype_val)

/-- The phase `w/|w|` of a nonzero complex number, on the circle. -/
noncomputable def phase (w : ℂ) : Circle :=
  if hw : w = 0 then 1 else ⟨w / (‖w‖ : ℂ), by
    rw [Submonoid.unitSphere, Submonoid.mem_mk, Subsemigroup.mem_mk, mem_sphere_zero_iff_norm,
      norm_div, Complex.norm_real, norm_norm, div_self (norm_ne_zero_iff.2 hw)]⟩



/-- The phase of the discriminant, normalised to be `1` at `x`. -/
noncomputable def discPhase {n : ℕ} (x : UConf n ℂ) : C(UConf n ℂ, Circle) where
  toFun y := phase (udisc y / udisc x)
  continuous_toFun := by
    have hne : ∀ y : UConf n ℂ, udisc y / udisc x ≠ 0 :=
      fun y => div_ne_zero (Quotient.inductionOn y fun z => (offDiagDisc_ne_zero_iff z.1).2 z.2 : udisc y ≠ 0)
        (Quotient.inductionOn x fun z => (offDiagDisc_ne_zero_iff z.1).2 z.2 : udisc x ≠ 0)
    refine continuous_induced_rng.2 ?_
    have hq : Continuous fun y : UConf n ℂ => udisc y / udisc x := udisc.continuous.div_const _
    have : (fun y : UConf n ℂ => ((phase (udisc y / udisc x) : Circle) : ℂ)) =
        fun y => (udisc y / udisc x) / (‖udisc y / udisc x‖ : ℂ) := funext fun y => by simp [phase, hne y]
    show Continuous fun y : UConf n ℂ => ((phase (udisc y / udisc x) : Circle) : ℂ)
    rw [this]
    exact hq.div (Complex.continuous_ofReal.comp hq.norm) fun y => by
      exact_mod_cast norm_ne_zero_iff.2 (hne y)

/-- The image of a loop at `x` under the discriminant phase: a loop at `1` in the circle. -/
noncomputable def phaseLoop {n : ℕ} (x : UConf n ℂ) (γ : Path x x) : Path (1 : Circle) 1 :=
  have h : discPhase x x = 1 := by
    apply Subtype.ext
    show (phase (udisc x / udisc x) : ℂ) = 1
    rw [div_self (Quotient.inductionOn x fun z => (offDiagDisc_ne_zero_iff z.1).2 z.2 : udisc x ≠ 0)]; simp [phase]
  (γ.map (discPhase x).continuous).cast h.symm h.symm

/-- **The full rotation has discriminant degree `n(n − 1)`**, and so does every loop homotopic to
it. -/
theorem rotation_degree {n : ℕ} (x : UConf n ℂ) {γ : Path x x}
    (hγ : γ.Homotopic (orbitLoop fullRotation x)) :
    degree (phaseLoop x γ) = ((n * (n - 1) : ℕ) : ℤ) := by
  have hmap : (phaseLoop x γ).Homotopic (phaseLoop x (orbitLoop fullRotation x)) := by
    obtain ⟨H⟩ := hγ.map (discPhase x)
    exact ⟨H⟩
  rw [degree_eq_of_homotopic hmap]
  have udisc_smul : ∀ (c : Circle) (x : UConf n ℂ),
      udisc (c • x) = (c : ℂ) ^ (n * (n - 1)) * udisc x := fun c x =>
    Quotient.inductionOn x fun y => offDiagDisc_smul (c : ℂ) y.1
  set N := n * (n - 1)
  let Γ : C(I, ℝ) := ⟨fun t => 2 * π * N * t, by fun_prop⟩
  have hΓ : Γ = loopLift (phaseLoop x (orbitLoop fullRotation x)) := by
    refine (isCoveringMap_circleExp.eq_liftPath_iff' _).2 ⟨?_, by simp [Γ]⟩
    funext t
    apply Subtype.ext
    show (Circle.exp (2 * π * N * t) : ℂ) = (phase (udisc (fullRotation t • x) / udisc x) : ℂ)
    rw [udisc_smul, mul_div_assoc, div_self (Quotient.inductionOn x fun z => (offDiagDisc_ne_zero_iff z.1).2 z.2 : udisc x ≠ 0), mul_one]
    have hc : ((fullRotation t : Circle) : ℂ) ^ N ≠ 0 := pow_ne_zero _ (Circle.coe_ne_zero _)
    rw [show ((phase (((fullRotation t : Circle) : ℂ) ^ N) : Circle) : ℂ) =
        ((fullRotation t : Circle) : ℂ) ^ N / (‖((fullRotation t : Circle) : ℂ) ^ N‖ : ℂ) by
      simp [phase, hc], norm_pow, Circle.norm_coe, one_pow, Complex.ofReal_one, div_one]
    show (Circle.exp (2 * π * N * t) : ℂ) = (Circle.exp (2 * π * t) : ℂ) ^ N
    rw [Circle.coe_exp, Circle.coe_exp, ← Complex.exp_nat_mul]
    congr 1; push_cast; ring
  unfold degree
  rw [← hΓ]
  show round (2 * π * N * (1 : ℝ) / (2 * π)) = (N : ℤ)
  rw [mul_one, mul_div_cancel_left₀ _ (by positivity)]
  exact round_natCast N

end QOU.Transcendental.BraidsAndKnots.ConfigurationSpace
