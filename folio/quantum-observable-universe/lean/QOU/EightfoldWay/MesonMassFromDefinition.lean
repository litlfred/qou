import QOU.EightfoldWay.PionKaonMassLaws
import QOU.FluidDynamics.AetherNetworkShunt
import QOU.MassTheory.LabelledMassTrace
import QOU.StandardModel.Particles.Composites

/-!
# What the paper's own definitions say about the kaon and pion masses

Beans qou-hu7x, qou-mkem. `MesonShuntMass` derives the mass laws from a premise: a quark's mass is
a shunt of the aether operator, and the shunts of two strands add. This file tests the premise
against the definitions. No measured value appears here.

**1. Generation is not seen.** `def:labelled-mass-trace` reads the word and, on each strand, the
label in `C_colour ⊠ C_weak` with its weight. `strand_strange_eq_down`: these agree for the strange
and the down quark. `kaon_eq_pion`: every mass that reads only these data is the same for `K⁺` and
`π⁺`. `laws_need_generation`: with the mass laws this forces `B (m_s - m_d) = 0`.

**2. The forced shunt is not the premise.** `prop:aether-shunt-forced` fixes the shunt of a strand
`X` as `d_X - deg`. It depends on `X` alone, so it is the same for `s` and `d`
(`forced_shunt_unique_value`). For a pair it is that of `X ⊗ Y` (`forced_shunt_pair`), and the
shunts do not add: `w_XY = n_Y w_X + n_X w_Y + w_X w_Y`.

**3. The mass is multiplicative in strand scalars.** `strand_scalar`: scalars `a`, `b` on the two
strands multiply the mass of `def:mass-identity` by `a b`. `product_not_sum`: this is of the form
`B (a + b)` for all `a`, `b` only if it vanishes.

**4. The missing statement.** `separating_mass_reads_generation`: a mass that separates the kaon
from the pion must read the generation. `ratio_independent`: letting generation act by a scalar
keeps every first-generation value and realises every kaon-to-pion ratio, so the definitions do not
determine it.

So the definitions do not give the premise. What is missing is a rule for how the generation index
acts on a strand.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.MesonMassFromDefinition

open QOU.BraidKnot QOU.StandardModel.Particles QOU.MassTheory.LabelledMassTrace
open QOU.EightfoldWay.PionKaonMassLaws

/-! ## 1. Generation is not seen -/

/-- What `def:labelled-mass-trace` reads on a quark strand: its label and its weight. -/
def strand (x : Quark) : StrandLabel × ℤ := (if x.matter then quark else antiquark, x.weight)

theorem strand_strange_eq_down :
    strand strangeQuark = strand downQuark ∧ strand strangeQuark.anti = strand downQuark.anti := by
  decide

/-- **The kaon has the pion's mass** for every mass that reads the word and the strand data. -/
theorem kaon_eq_pion {R : Type*} (m : BraidWord 2 → StrandLabel × ℤ → StrandLabel × ℤ → R) :
    m kaonPlus.word (strand kaonPlus.quark) (strand kaonPlus.antiquark) =
      m pionPlus.word (strand pionPlus.quark) (strand pionPlus.antiquark) := rfl

/-- With equal masses for `K⁺` and `π⁺`, the laws at `ε = 1` leave no room for the strange weight. -/
theorem laws_need_generation {R : Type*} [CommRing R] {ρ B u d s D p0 pp kp k0 : R}
    (h : Laws ρ 1 B u d s D p0 pp kp k0) (he : kp = pp) : B * (s - d) = 0 := by
  have h1 := h.pip
  rw [← he, h.kpl] at h1
  linear_combination h1

/-! ## 2. The forced shunt -/

section Shunt

open QOU.FluidDynamics.AetherNetworkShunt

variable {K V : Type*} [CommRing K] [Fintype V]

/-- Two shunts that make the same amplitude source-free on the same graph are equal. -/
theorem forced_shunt_unique_value (κ : V → V → K) (w w' dX : K) (d : V → K) (A : V)
    (hfus : ∑ B, κ A B * d B = dX * d A) (hreg : ∀ x : K, x * d A = 0 → x = 0)
    (h : shuntedOp κ w d A = 0) (h' : shuntedOp κ w' d A = 0) : w = w' := by
  rw [(shunt_unique κ w dX d A hfus hreg).1 h, (shunt_unique κ w' dX d A hfus hreg).1 h']

/-- The fusion graph of `X ⊗ Y`. -/
def tensorGraph (κ κ' : V → V → K) (A B : V) : K := ∑ C, κ A C * κ' C B

/-- **The shunts of two strands do not add.** Where the degrees are constant (`nX`, `nY`), the
shunt forced on `X ⊗ Y` is `nY wX + nX wY + wX wY`, with `wX = dX - nX` and `wY = dY - nY`. -/
theorem forced_shunt_pair (κ κ' : V → V → K) (w dX dY nX nY : K) (d : V → K) (A : V)
    (hX : ∀ A, ∑ B, κ A B * d B = dX * d A) (hY : ∀ A, ∑ B, κ' A B * d B = dY * d A)
    (nXA : deg κ A = nX) (nYA : ∀ C, deg κ' C = nY) (hreg : ∀ x : K, x * d A = 0 → x = 0) :
    shuntedOp (tensorGraph κ κ') w d A = 0 ↔
      w = nY * (dX - nX) + nX * (dY - nY) + (dX - nX) * (dY - nY) := by
  have hf : ∑ B, tensorGraph κ κ' A B * d B = (dX * dY) * d A := by
    simp only [tensorGraph, Finset.sum_mul]
    rw [Finset.sum_comm]
    have : ∀ C, ∑ B, κ A C * κ' C B * d B = dY * (κ A C * d C) := fun C => by
      simp only [mul_assoc, ← Finset.mul_sum, hY C]; ring
    simp only [this, ← Finset.mul_sum, hX A]; ring
  have hd : deg (tensorGraph κ κ') A = nX * nY := by
    simp only [deg, tensorGraph]
    rw [Finset.sum_comm]
    have : ∀ C, ∑ B, κ A C * κ' C B = κ A C * nY := fun C => by
      rw [← Finset.mul_sum, ← nYA C, deg]
    simp only [this, ← Finset.sum_mul]
    rw [← nXA, deg]
  rw [shunt_unique _ w (dX * dY) d A hf hreg, hd]
  constructor <;> intro h <;> rw [h] <;> ring

end Shunt

/-! ## 3. Strand scalars -/

section Scalar

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **Strand scalars multiply the mass.** The mass of `def:mass-identity` is `ρ ↦ ∫ (u ρ)`, with
`I` the Frobenius form and `u` a fixed element. -/
theorem strand_scalar (I : A → R) (hI : ∀ (r : R) x, I (r • x) = r * I x) (u ρ : A) (a b : R) :
    I (u * (a • (b • ρ))) = a * b * I (u * ρ) := by
  rw [mul_smul_comm, mul_smul_comm, hI, hI, mul_assoc]

/-- The product form and the sum form agree for all strand scalars only when both vanish. -/
theorem product_not_sum (c B : R) (h : ∀ a b : R, a * b * c = B * (a + b)) : B = 0 ∧ c = 0 := by
  have h1 := h 1 0
  have h2 := h 1 1
  have hB : B = 0 := by linear_combination -h1
  exact ⟨hB, by rw [hB] at h2; linear_combination h2⟩

end Scalar

/-! ## 4. The missing statement -/

section Missing

variable {R : Type*} [CommRing R]

omit [CommRing R] in
/-- A mass that separates `K⁺` from `π⁺` is not a function of the word and the strand data. -/
theorem separating_mass_reads_generation (M : BraidWord 2 → Quark → Quark → R)
    (h : M kaonPlus.word kaonPlus.quark kaonPlus.antiquark ≠
      M pionPlus.word pionPlus.quark pionPlus.antiquark) :
    ¬ ∃ m : BraidWord 2 → StrandLabel × ℤ → StrandLabel × ℤ → R,
      ∀ w x y, M w x y = m w (strand x) (strand y) := by
  rintro ⟨m, hm⟩
  exact h (by rw [hm, hm]; exact kaon_eq_pion m)

/-- A mass in which generation `g` acts on a strand by a scalar `γ g`, as it must when it acts by
an endomorphism of a simple strand object. -/
def scalarMass (m : BraidWord 2 → StrandLabel × ℤ → StrandLabel × ℤ → R) (γ : Fin 3 → R)
    (w : BraidWord 2) (x y : Quark) : R :=
  γ x.generation * γ y.generation * m w (strand x) (strand y)

/-- With such an action the kaon-to-pion ratio is `γ₂ / γ₁`, cleared of the denominator. -/
theorem scalar_ratio (m : BraidWord 2 → StrandLabel × ℤ → StrandLabel × ℤ → R) (γ : Fin 3 → R) :
    γ 0 * scalarMass m γ kaonPlus.word kaonPlus.quark kaonPlus.antiquark =
      γ 1 * scalarMass m γ pionPlus.word pionPlus.quark pionPlus.antiquark := by
  change γ 0 * (γ 0 * γ 1 * _) = γ 1 * (γ 0 * γ 0 * _)
  rw [kaon_eq_pion m]; ring

/-- **The ratio is independent of the definitions.** Every value `r` occurs, with the same mass on
the first generation; the definitions as written are `r = 1`. -/
theorem ratio_independent (m : BraidWord 2 → StrandLabel × ℤ → StrandLabel × ℤ → R) (r : R) :
    ∃ γ : Fin 3 → R,
      (∀ w x y, x.generation = 0 → y.generation = 0 →
        scalarMass m γ w x y = m w (strand x) (strand y)) ∧
      scalarMass m γ kaonPlus.word kaonPlus.quark kaonPlus.antiquark =
        r * scalarMass m γ pionPlus.word pionPlus.quark pionPlus.antiquark := by
  refine ⟨![1, r, 1], fun w x y hx hy => by simp [scalarMass, hx, hy], ?_⟩
  have h := scalar_ratio m ![1, r, 1]
  simpa using h

end Missing

end QOU.EightfoldWay.MesonMassFromDefinition
