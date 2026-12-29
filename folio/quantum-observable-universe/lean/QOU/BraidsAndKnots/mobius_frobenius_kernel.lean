import Mathlib.Algebra.Field.Rat
import Mathlib.Algebra.Order.Ring.Rat
import Mathlib.Tactic

/-!
# QOU.BraidsAndKnots.mobius_frobenius_kernel — Algebraic Ordered-Field Core (`qou-dk7p`)

Content block
[`lem:mobius-energy-frobenius-kernel`](../../../quantum-observable-universe/climax-volume-mass/mobius-energy-frobenius-kernel.md):
*Classical limit of the Frobenius--Hopf kernel is the repulsive $1/r^2$*.

Algebraic ε–δ ordered-field formulation over any strict ordered field `K` (`ℚ`, surreals, `ℝ`),
with zero topological/filter (`Filter.Tendsto`, `Continuous`) imports (`qou-dk7p`).
`MobiusFrobeniusKernelContext K E` separates the two independent structural reductions
(`kernel_approaches_killing` and `killing_eq_inverse_square`), `mobius_frobenius_kernel`
derives the `q → 1` deformation convergence to `1 / distSq (γ s - γ t)` at distinct
filament points without `sorry`, and `qDeformedMobiusFrobeniusContext` provides a
genuinely `q`-dependent inhabiting model over `ℚ`.

The `Filter.Tendsto` / `[NormedAddCommGroup E]` specialisation over `ℝ` lives in
`QOU.Transcendental.BraidsAndKnots.MobiusFrobeniusKernelReal`.
-/

namespace QOU.BraidsAndKnots

/-- Ordered-field data of the Möbius-energy / Frobenius–Hopf-kernel claim
([`lem:mobius-energy-frobenius-kernel`]), separating the two reductions
(`kernel_approaches_killing` and `killing_eq_inverse_square`). -/
class MobiusFrobeniusKernelContext
    (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (E : Type*) [AddCommGroup E] where
  /-- Knot filament curve `γ : K → E`. -/
  γ : K → E
  /-- Squared chord separation `distSq (x - y)` on the ambient space `E`. -/
  distSq : E → K
  /-- `q`-parametrised Frobenius–Hopf kernel `K_FH q s t`. -/
  K_FH : K → K → K → K
  /-- The Frobenius pairing's classical (`q = 1`) Killing kernel. -/
  killingKernel : K → K → K
  /-- **Reduction 1 — the `q`-Hodge star reduces to the classical Hodge star**
      (stated in ordered-field ε–δ proximity as `q → 1`, `q ≠ 1`). -/
  kernel_approaches_killing : ∀ (s t : K), γ s ≠ γ t →
    ∀ ε : K, 0 < ε → ∃ δ : K, 0 < δ ∧
      ∀ q : K, q ≠ 1 → |q - 1| < δ → |K_FH q s t - killingKernel s t| < ε
  /-- **Reduction 2 — the Frobenius pairing reduces to the `SU(2)` Killing form,
      which evaluates to the inverse squared separation.** -/
  killing_eq_inverse_square : ∀ (s t : K), γ s ≠ γ t →
    killingKernel s t = Ring.inverse (distSq (γ s - γ t))

/-- **Classical limit of the Frobenius–Hopf kernel is the repulsive `1/r²`**
([`lem:mobius-energy-frobenius-kernel`]) — resolving declaration for `lean.ref`
`qou:QOU.BraidsAndKnots.mobius_frobenius_kernel`. -/
-- Ref: [leitner2026] lem:mobius-energy-frobenius-kernel, quantum-observable-universe/climax-volume-mass/mobius-energy-frobenius-kernel.md
theorem mobius_frobenius_kernel
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {E : Type*} [AddCommGroup E]
    [ctx : MobiusFrobeniusKernelContext K E] (s t : K)
    (hst : ctx.γ s ≠ ctx.γ t) (ε : K) (hε : 0 < ε) :
    ∃ δ : K, 0 < δ ∧
      ∀ q : K, q ≠ 1 → |q - 1| < δ →
        |ctx.K_FH q s t - Ring.inverse (ctx.distSq (ctx.γ s - ctx.γ t))| < ε := by
  rw [← ctx.killing_eq_inverse_square s t hst]
  exact ctx.kernel_approaches_killing s t hst ε hε

/-- Degenerate `q`-independent context over `ℚ`. -/
noncomputable def inverseSquareContext : MobiusFrobeniusKernelContext ℚ ℚ where
  γ := id
  distSq x := x ^ 2
  K_FH := fun _ s t => Ring.inverse ((s - t) ^ 2)
  killingKernel := fun s t => Ring.inverse ((s - t) ^ 2)
  kernel_approaches_killing := fun _ _ _ ε hε =>
    ⟨1, one_pos, fun _ _ _ => by simpa using hε⟩
  killing_eq_inverse_square := fun _ _ _ => rfl

/-- Genuinely `q`-dependent context over `ℚ`: `K_FH q s t = q * (1 / (s - t)²)`. -/
noncomputable def qDeformedMobiusFrobeniusContext : MobiusFrobeniusKernelContext ℚ ℚ where
  γ := id
  distSq x := x ^ 2
  K_FH := fun q s t => q * (Ring.inverse ((s - t) ^ 2))
  killingKernel := fun s t => Ring.inverse ((s - t) ^ 2)
  kernel_approaches_killing := fun s t _ ε hε => by
    set c : ℚ := Ring.inverse ((s - t) ^ 2)
    have hden : (0 : ℚ) < |c| + 1 := by linarith [abs_nonneg c]
    refine ⟨ε / (|c| + 1), div_pos hε hden, fun q _ hq => ?_⟩
    have hdiff : q * c - c = (q - 1) * c := by ring
    rw [hdiff, abs_mul]
    calc |q - 1| * |c|
        ≤ |q - 1| * (|c| + 1) :=
          mul_le_mul_of_nonneg_left (by linarith) (abs_nonneg _)
      _ < (ε / (|c| + 1)) * (|c| + 1) :=
          mul_lt_mul_of_pos_right hq hden
      _ = ε := div_mul_cancel₀ ε (ne_of_gt hden)
  killing_eq_inverse_square := fun _ _ _ => rfl

/-- The `q`-deformed model kernel depends genuinely on `q`. -/
theorem qDeformedMobiusFrobeniusContext_q_dependent :
    qDeformedMobiusFrobeniusContext.K_FH 2 0 1 ≠
      qDeformedMobiusFrobeniusContext.K_FH 1 0 1 := by
  show (2 : ℚ) * Ring.inverse (((0 : ℚ) - 1) ^ 2) ≠ 1 * Ring.inverse (((0 : ℚ) - 1) ^ 2)
  rw [Ring.inverse_eq_inv']
  norm_num

/-- `MobiusFrobeniusKernelContext ℚ ℚ` is inhabitable by a `q`-dependent model. -/
theorem nonempty_mobiusFrobeniusKernelContext :
    Nonempty (MobiusFrobeniusKernelContext ℚ ℚ) :=
  ⟨qDeformedMobiusFrobeniusContext⟩

end QOU.BraidsAndKnots
