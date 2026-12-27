import QOU.Transcendental.QCalculus.ExtendedBloch.ExistsLocal
import BraidKnotOctonion.FiveTermArguments

/-!
# Analytic continuation of the lifted five-term sum

A lift of a five-term configuration is a 5-tuple of points of the cover lying over
`(x, y, y/x, (1−x⁻¹)/(1−y⁻¹), (1−x)/(1−y))`. Where the logarithmic coordinates satisfy
Neumann's linear relations (`Defect W = 0`), the alternating sum of the Rogers dilogarithm
has derivative `½ Σ (−1)ⁱ (bᵢ daᵢ − aᵢ dbᵢ)`, and the relations make it vanish. So the sum is
constant along every connected family of lifts that contains one point satisfying the
relations; the relations themselves propagate because the defects take discrete values.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- `W` is a 5-tuple of points of the cover lying over a five-term configuration. -/
def OverFT (W : Fin 5 → ℂ × ℂ × ℂ) : Prop :=
  (∀ i, IsLift (W i)) ∧ ∃ x y, Good x y ∧ ∀ i, (W i).1 = five x y i

/-- The five defects of Neumann's linear relations between the logarithmic coordinates. -/
def defect (W : Fin 5 → ℂ × ℂ × ℂ) : Fin 5 → ℂ :=
  ![(W 2).2.1 - ((W 1).2.1 - (W 0).2.1),
    (W 3).2.1 - ((W 1).2.1 - (W 0).2.1 + (W 1).2.2 - (W 0).2.2),
    (W 3).2.2 - ((W 2).2.2 - (W 1).2.2),
    (W 4).2.1 - ((W 1).2.2 - (W 0).2.2),
    (W 4).2.2 - ((W 2).2.2 - (W 1).2.2 - (W 0).2.1)]

/-- The alternating sum of the Rogers dilogarithm over a 5-tuple. -/
noncomputable def altSum (W : Fin 5 → ℂ × ℂ × ℂ) : CModPiSq :=
  rog (W 0) - rog (W 1) + rog (W 2) - rog (W 3) + rog (W 4)

theorem IsLift.exp_a {w : ℂ × ℂ × ℂ} (h : IsLift w) : exp (2 * w.2.1) = w.1 ^ 2 := by
  obtain ⟨h0, -, ⟨p, hp⟩, -⟩ := h
  rw [hp, mul_add, exp_add, two_mul, exp_add, exp_log h0,
    show 2 * (p * ((Real.pi : ℂ) * I)) = p * (2 * Real.pi * I) by ring, exp_int_mul_two_pi_mul_I]
  ring

end ExtendedBloch
