/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.LinearAlgebra.Matrix.DotProduct
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Electroweak Cartan Projection and Discrete-to-Continuum Reeb Hodge–Maxwell Limit

Pure algebraic and discrete-exterior-calculus formalisation (`0 sorry`, `0` `ℝ`/`ℂ` imports,
generic `[CommRing R]` throughout, with explicit unit hypotheses where reciprocals appear) of the
two steps connecting non-abelian quantum-network transport to continuum Maxwell electrodynamics:

## Wing (i): Projecting `SU_q(2) × H_4(q)` Onto the Abelian `Q_EM = T_3 + Y` Cartan Line
* `weakT3Mat`, `trace_weakT3Mat`, `weakT3Mat_sq`: weak isospin `T_3 = (1/2) diag(1, -1)` on the
  two-dimensional `(2,2)` doublet carrier `K²`, satisfying `tr(T_3) = 0` and `T_3² = (1/4) I_2`.
* `SMChannel`, `GenWeyl`, `qemChannel`, `qem_values_and_anomaly_neutrality`: one-generation
  fermion multiplet carrier aligned with the `(4,0) ⊕ (3,1) ⊕ (2,2)` block split (`15` chiral
  states across `7` electroweak-flavour channels `ν_L, e_L, e_R, u_L, d_L, u_R, d_R` with quark
  colour multiplicity `3` on `(3,1)`). Proves the exact Gell-Mann–Nishijima readout
  `Q_EM = (0, -1, -1, 2/3, -1/3, 2/3, -1/3)`, Kirchhoff generation charge neutrality
  `Tr_gen(Q_EM) = 0`, trace orthogonality `Tr_gen(T_3 Y) = 0`, chiral gauge/gravitational anomaly
  cancellations `Tr_L(T_3² Y) = 0` and `Tr_L(Y³) - Tr_R(Y³) = 0`, and the unnormalized multiplet
  projection ratio `Tr_gen(T_3²) / Tr_gen(Q_EM²) = 2 / (16/3) = 3 / 8` (`char K ≠ 2, 3`).
* `qem_colour_blind_and_trace_orthogonal`: on any product carrier `m × Fin 3`, every electroweak
  operator `Q_EW ⊗ I_3` commutes identically with every colour operator `I_EW ⊗ X_c`
  (`[Q_EM ⊗ I_3, I_EW ⊗ X_c] = 0`) and satisfies `tr((Q_EM ⊗ I_3)(I_EW ⊗ X_c)) = 0` whenever
  `tr(X_c) = 0` (`X_c ∈ sl_3(R)`), eliminating photon–gluon kinetic mixing.
* `abelian_cartan_curvature_kills_commutator`: projecting a non-abelian gauge connection onto any
  single Cartan generator `A_{i,EM} = α_i • Q` kills the self-interaction commutator
  `[A_{1,EM}, A_{2,EM}] = 0` and reduces `F = dA + [A, A]` to `F_EM = dA_EM`.

## Wing (ii): Discrete Exterior Calculus (DEC) Hodge-Star / Reeb-Metric Maxwell Limit
* `DiscreteCellComplex`: finite 3D cochain complex `C⁰ →[d₀] C¹ →[d₁] C² →[d₂] C³` over any
  `[CommRing R]` satisfying `d₁ ∘ d₀ = 0` and `d₂ ∘ d₁ = 0`.
* `discrete_gauss_magnetic_and_faraday` & `discrete_gauge_invariance`: for `B = d₁ A` and
  `E = -d₀ φ - A_dot` with `B_dot = d₁ A_dot`, proves `d₂ B = 0`, `d₁ E + B_dot = 0`, and exact
  invariance under `φ ↦ φ - χ_dot`, `A ↦ A + d₀ χ`.
* `discrete_ampere_implies_charge_continuity`: from discrete Ampère–Maxwell
  `d₁ᵀ(⋆₂ B) - ⋆₁ E_dot = J` and Gauss charge `ρ = d₀ᵀ(⋆₁ E)`, proves dynamic Kirchhoff charge
  continuity `ρ_dot + d₀ᵀ J = 0` via `d₀ᵀ d₁ᵀ = (d₁ d₀)ᵀ = 0`.
* `discrete_ibp_curl` & `discrete_poynting_energy_balance`: proves exact discrete Stokes /
  integration-by-parts `⟨E, d₁ᵀ H⟩ - ⟨d₁ E, H⟩ = 0` and exact discrete Poynting power balance
  `⟨E, ⋆₁ E_dot⟩ + ⟨B, ⋆₂ B_dot⟩ = -⟨E, J⟩` at every finite lattice spacing.
* `second_diff_eq_a_sq_second_deriv_add_O_a4` &
  `reeb_hodge_anisotropy_and_continuum_wave_error`: proves the uniaxial Reeb Hodge-star ratio
  `⋆_{1,∥} / ⋆_{1,⊥} = q²` (`= 1` at `q = 1`), Tellegen gyrator phase-velocity scaling
  `c_light² = a² / γ²`, and the exact quartic centered second-difference identity
  `P(x + a) - 2 P(x) + P(x - a) = a² P''(x) + 2 c₄ a⁴`, establishing exact `O(a²)` algebraic
  convergence of the discrete cell wave operator to the continuum Reeb–Maxwell operator.

-- Ref: [dipper-james1986] R. Dipper, G. James, Proc. London Math. Soc. 52 (1986) 20–52.
-- Ref: [weinberg1990] S. Weinberg, The Quantum Theory of Fields, Vol. II.
-- Ref: [weyl1923] H. Weyl, Rev. Mat. Hisp.-Amer. 5 (1923) 153–164.
-- Ref: [maxwell1873treatise2] J. C. Maxwell, A Treatise on Electricity and Magnetism, Vol. II (1873).
-/

set_option autoImplicit false

namespace MathlibExt.Electrical

open Finset Matrix

/-! ## §1. Wing (i): `SU_q(2) × H_4` Cartan Projection Onto `Q_EM = T_3 + Y` -/

section CartanProjection

/-- The seven electroweak-flavour channels of one Standard Model generation:
left-handed lepton doublet `(ν_L, e_L)`, right-handed charged lepton singlet `e_R`,
left-handed quark doublet `(u_L, d_L)`, and right-handed quark singlets `(u_R, d_R)`. -/
inductive SMChannel : Type
  | nuL : SMChannel
  | eL  : SMChannel
  | eR  : SMChannel
  | uL  : SMChannel
  | dL  : SMChannel
  | uR  : SMChannel
  | dR  : SMChannel
  deriving DecidableEq, Repr

/-- Explicit `Fintype` enumeration of the 7 electroweak-flavour channels. -/
instance : Fintype SMChannel where
  elems := {SMChannel.nuL, SMChannel.eL, SMChannel.eR,
            SMChannel.uL, SMChannel.dL, SMChannel.uR, SMChannel.dR}
  complete x := by cases x <;> simp

/-- Full 15-state one-generation chiral fermion basis: leptons are colour singlets on `(4,0)`,
while quarks carry a `Fin 3` colour index on the 3-dimensional `(3,1)` sector. -/
inductive GenWeyl : Type
  | nuL : GenWeyl
  | eL  : GenWeyl
  | eR  : GenWeyl
  | uL  : Fin 3 → GenWeyl
  | dL  : Fin 3 → GenWeyl
  | uR  : Fin 3 → GenWeyl
  | dR  : Fin 3 → GenWeyl
  deriving DecidableEq, Repr

/-- Equivalence `GenWeyl ≃ Fin 3 ⊕ (Fin 4 × Fin 3)` witnessing `|GenWeyl| = 15`. -/
def genWeylEquiv : GenWeyl ≃ Sum (Fin 3) (Fin 4 × Fin 3) where
  toFun
    | .nuL  => Sum.inl 0
    | .eL   => Sum.inl 1
    | .eR   => Sum.inl 2
    | .uL c => Sum.inr (0, c)
    | .dL c => Sum.inr (1, c)
    | .uR c => Sum.inr (2, c)
    | .dR c => Sum.inr (3, c)
  invFun
    | Sum.inl 0      => .nuL
    | Sum.inl 1      => .eL
    | Sum.inl 2      => .eR
    | Sum.inr (0, c) => .uL c
    | Sum.inr (1, c) => .dL c
    | Sum.inr (2, c) => .uR c
    | Sum.inr (3, c) => .dR c
  left_inv x := by cases x <;> rfl
  right_inv y := by
    rcases y with i | ⟨j, c⟩
    · fin_cases i <;> rfl
    · fin_cases j <;> rfl

instance : Fintype GenWeyl := Fintype.ofEquiv _ genWeylEquiv.symm

/-- One generation carries `3 + 4 × 3 = 15` chiral basis states. -/
theorem card_genWeyl : Fintype.card GenWeyl = 15 := by
  rw [Fintype.card_congr genWeylEquiv]
  decide

/-- Underlying electroweak-flavour channel of each state in `GenWeyl`. -/
def GenWeyl.channel : GenWeyl → SMChannel
  | .nuL  => .nuL
  | .eL   => .eL
  | .eR   => .eR
  | .uL _ => .uL
  | .dL _ => .dL
  | .uR _ => .uR
  | .dR _ => .dR

/-- Chirality sign (`+1` on left-handed doublets, `-1` on right-handed singlets) for chiral
anomaly traces `Tr_L - Tr_R`. -/
def SMChannel.chiralitySign {R : Type*} [Ring R] : SMChannel → R
  | .nuL | .eL | .uL | .dL => 1
  | .eR  | .uR | .dR       => -1

/-- Weak-isospin Cartan matrix `T_3 = (1/2) diag(1, -1)` on the 2D `(2,2)` doublet carrier `R²`,
parametrized by a unit `u2 : Rˣ` (representing `2`). -/
def weakT3Mat {R : Type*} [CommRing R] (u2 : Rˣ) : Matrix (Fin 2) (Fin 2) R :=
  !![((u2⁻¹ : Rˣ) : R), 0; 0, -((u2⁻¹ : Rˣ) : R)]

/-- `tr(T_3) = 0` on the 2D doublet carrier `R²`. -/
theorem trace_weakT3Mat {R : Type*} [CommRing R] (u2 : Rˣ) :
    Matrix.trace (weakT3Mat u2) = 0 := by
  simp [weakT3Mat, Matrix.trace, Fin.sum_univ_two]

/-- `T_3² = (1/4) I_2` on `R²` whenever `2` is a unit `u2 : Rˣ`. -/
theorem weakT3Mat_sq {R : Type*} [CommRing R] (u2 : Rˣ) (hu2 : (u2 : R) = 2) :
    weakT3Mat u2 * weakT3Mat u2 =
      (((u2⁻¹ : Rˣ) : R) ^ 2) • (1 : Matrix (Fin 2) (Fin 2) R) ∧
    (4 : R) * ((u2⁻¹ : Rˣ) : R) ^ 2 = 1 := by
  have h2 : (2 : R) * ((u2⁻¹ : Rˣ) : R) = 1 := by
    rw [← hu2, ← Units.val_mul, mul_inv_cancel, Units.val_one]
  refine ⟨?_, ?_⟩
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [weakT3Mat, Matrix.mul_apply, Fin.sum_univ_two] <;> ring1
  · linear_combination (2 * ((u2⁻¹ : Rˣ) : R) + 1) * h2

/-- Weak-isospin eigenvalue `T_3` on each of the 7 Standard Model channels, with unit `u2` for `2`. -/
def t3Channel {R : Type*} [CommRing R] (u2 : Rˣ) : SMChannel → R
  | .nuL => ((u2⁻¹ : Rˣ) : R)
  | .eL  => -((u2⁻¹ : Rˣ) : R)
  | .eR  => 0
  | .uL  => ((u2⁻¹ : Rˣ) : R)
  | .dL  => -((u2⁻¹ : Rˣ) : R)
  | .uR  => 0
  | .dR  => 0

/-- Weak hypercharge `Y` (normalisation `Q = T_3 + Y`, `Y_H = 1/2`) on `(4,0)` across the 7
Standard Model channels: `(-1/2, -1/2, -1, 1/6, 1/6, 2/3, -1/3)`, over any `[CommRing R]`
with units `u2, u3 : Rˣ` representing `2` and `3`. -/
def hyperchargeChannel {R : Type*} [CommRing R] (u2 u3 : Rˣ) : SMChannel → R
  | .nuL => -((u2⁻¹ : Rˣ) : R)
  | .eL  => -((u2⁻¹ : Rˣ) : R)
  | .eR  => -1
  | .uL  => ((u2⁻¹ : Rˣ) : R) * ((u3⁻¹ : Rˣ) : R)
  | .dL  => ((u2⁻¹ : Rˣ) : R) * ((u3⁻¹ : Rˣ) : R)
  | .uR  => 2 * ((u3⁻¹ : Rˣ) : R)
  | .dR  => -((u3⁻¹ : Rˣ) : R)

/-- Electroweak Cartan combination `Q_EM := T_3 + Y` on `SMChannel`. -/
def qemChannel {R : Type*} [CommRing R] (u2 u3 : Rˣ) (c : SMChannel) : R :=
  t3Channel u2 c + hyperchargeChannel u2 u3 c

/-- Weak isospin `T_3` lifted to the 15-state generation carrier `GenWeyl`. -/
def t3Gen {R : Type*} [CommRing R] (u2 : Rˣ) (f : GenWeyl) : R := t3Channel u2 f.channel

/-- Weak hypercharge `Y` lifted to the 15-state generation carrier `GenWeyl`. -/
def hyperchargeGen {R : Type*} [CommRing R] (u2 u3 : Rˣ) (f : GenWeyl) : R :=
  hyperchargeChannel u2 u3 f.channel

/-- Electromagnetic charge `Q_EM = T_3 + Y` lifted to `GenWeyl`. -/
def qemGen {R : Type*} [CommRing R] (u2 u3 : Rˣ) (f : GenWeyl) : R :=
  qemChannel u2 u3 f.channel

/-- Helper expanding a sum over `GenWeyl` via `genWeylEquiv`. -/
theorem sum_genWeyl {M : Type*} [AddCommMonoid M] (g : GenWeyl → M) :
    (∑ f : GenWeyl, g f) =
      g .nuL + g .eL + g .eR +
      (g (.uL 0) + g (.uL 1) + g (.uL 2)) +
      (g (.dL 0) + g (.dL 1) + g (.dL 2)) +
      (g (.uR 0) + g (.uR 1) + g (.uR 2)) +
      (g (.dR 0) + g (.dR 1) + g (.dR 2)) := by
  rw [← Equiv.sum_comp genWeylEquiv.symm]
  simp [Fintype.sum_sum_type, Fintype.sum_prod_type, Fin.sum_univ_three, Fin.sum_univ_four,
    genWeylEquiv, add_assoc]

/-- **Gell-Mann–Nishijima Charge Readout, Anomaly Neutrality, & `3/8` Multiplet Ratio
(`qem_values_and_anomaly_neutrality`).**
Over any commutative ring `R` in which `2` and `3` are units (`u2, u3 : Rˣ`):
1. `Q_EM = T_3 + Y` evaluates on `(ν_L, e_L, e_R, u_L, d_L, u_R, d_R)` to
   `(0, -1, -1, 2/3, -1/3, 2/3, -1/3)`.
2. Exact 1-generation Kirchhoff charge neutrality `Tr_gen(Q_EM) = 0` and Cartan trace
   orthogonality `Tr_gen(T_3 · Y) = 0`.
3. Mixed `SU(2)_L² U(1)_Y` and cubic `U(1)_Y³` chiral anomaly traces vanish identically:
   `Tr_L(T_3² Y) = 0` and `∑_f χ(f) Y(f)³ = 0`.
4. `Tr_gen(T_3²) = 2`, `Tr_gen(Q_EM²) = 16 / 3`, and the unnormalized multiplet projection
   ratio satisfies `8 · Tr_gen(T_3²) = 3 · Tr_gen(Q_EM²)` (i.e. `Tr_gen(T_3²) / Tr_gen(Q_EM²) = 3/8`). -/
theorem qem_values_and_anomaly_neutrality {R : Type*} [CommRing R]
    (u2 u3 : Rˣ) (hu2 : (u2 : R) = 2) (hu3 : (u3 : R) = 3) :
    (qemChannel u2 u3 SMChannel.nuL = (0 : R) ∧
     qemChannel u2 u3 SMChannel.eL  = (-1 : R) ∧
     qemChannel u2 u3 SMChannel.eR  = (-1 : R) ∧
     qemChannel u2 u3 SMChannel.uL  = 2 * ((u3⁻¹ : Rˣ) : R) ∧
     qemChannel u2 u3 SMChannel.dL  = -((u3⁻¹ : Rˣ) : R) ∧
     qemChannel u2 u3 SMChannel.uR  = 2 * ((u3⁻¹ : Rˣ) : R) ∧
     qemChannel u2 u3 SMChannel.dR  = -((u3⁻¹ : Rˣ) : R)) ∧
    (∑ f : GenWeyl, qemGen u2 u3 f) = 0 ∧
    (∑ f : GenWeyl, t3Gen u2 f * hyperchargeGen u2 u3 f) = 0 ∧
    (∑ f : GenWeyl, (t3Gen u2 f) ^ 2 * hyperchargeGen u2 u3 f) = 0 ∧
    (∑ f : GenWeyl, f.channel.chiralitySign * (hyperchargeGen u2 u3 f) ^ 3) = 0 ∧
    (∑ f : GenWeyl, (t3Gen u2 f) ^ 2) = 2 ∧
    (∑ f : GenWeyl, (qemGen u2 u3 f) ^ 2) = 16 * ((u3⁻¹ : Rˣ) : R) ∧
    8 * (∑ f : GenWeyl, (t3Gen u2 f) ^ 2) = 3 * (∑ f : GenWeyl, (qemGen u2 u3 f) ^ 2) := by
  set i2 : R := ((u2⁻¹ : Rˣ) : R)
  set i3 : R := ((u3⁻¹ : Rˣ) : R)
  have h2 : (2 : R) * i2 = 1 := by
    change (2 : R) * ((u2⁻¹ : Rˣ) : R) = 1
    rw [← hu2, ← Units.val_mul, mul_inv_cancel, Units.val_one]
  have h3 : (3 : R) * i3 = 1 := by
    change (3 : R) * ((u3⁻¹ : Rˣ) : R) = 1
    rw [← hu3, ← Units.val_mul, mul_inv_cancel, Units.val_one]
  have hq_nuL : qemChannel u2 u3 SMChannel.nuL = (0 : R) := by
    simp only [qemChannel, t3Channel, hyperchargeChannel]; ring
  have hq_eL : qemChannel u2 u3 SMChannel.eL = (-1 : R) := by
    simp only [qemChannel, t3Channel, hyperchargeChannel]
    change -i2 + -i2 = -1; linear_combination -h2
  have hq_eR : qemChannel u2 u3 SMChannel.eR = (-1 : R) := by
    simp only [qemChannel, t3Channel, hyperchargeChannel]; ring
  have hq_uL : qemChannel u2 u3 SMChannel.uL = 2 * i3 := by
    simp only [qemChannel, t3Channel, hyperchargeChannel]
    change i2 + i2 * i3 = 2 * i3; linear_combination 2 * i3 * h2 - i2 * h3
  have hq_dL : qemChannel u2 u3 SMChannel.dL = -i3 := by
    simp only [qemChannel, t3Channel, hyperchargeChannel]
    change -i2 + i2 * i3 = -i3; linear_combination i2 * h3 - i3 * h2
  have hq_uR : qemChannel u2 u3 SMChannel.uR = 2 * i3 := by
    simp only [qemChannel, t3Channel, hyperchargeChannel]; ring
  have hq_dR : qemChannel u2 u3 SMChannel.dR = -i3 := by
    simp only [qemChannel, t3Channel, hyperchargeChannel]; ring
  have hT3sq : (∑ f : GenWeyl, (t3Gen u2 f) ^ 2) = 2 := by
    simp only [sum_genWeyl, t3Gen, GenWeyl.channel, t3Channel]
    change i2 ^ 2 + (-i2) ^ 2 + 0 ^ 2 + (i2 ^ 2 + i2 ^ 2 + i2 ^ 2) +
      ((-i2) ^ 2 + (-i2) ^ 2 + (-i2) ^ 2) + (0 ^ 2 + 0 ^ 2 + 0 ^ 2) + (0 ^ 2 + 0 ^ 2 + 0 ^ 2) = 2
    linear_combination (2 * (2 * i2 + 1)) * h2
  have hQsq : (∑ f : GenWeyl, (qemGen u2 u3 f) ^ 2) = 16 * i3 := by
    simp only [sum_genWeyl, qemGen, GenWeyl.channel, hq_nuL, hq_eL, hq_eR, hq_uL, hq_dL, hq_uR, hq_dR]
    linear_combination (10 * i3 - 2) * h3
  refine ⟨⟨hq_nuL, hq_eL, hq_eR, hq_uL, hq_dL, hq_uR, hq_dR⟩, ?_, ?_, ?_, ?_, hT3sq, hQsq, ?_⟩
  · simp only [sum_genWeyl, qemGen, GenWeyl.channel, hq_nuL, hq_eL, hq_eR, hq_uL, hq_dL, hq_uR, hq_dR]
    linear_combination 2 * h3
  · simp only [sum_genWeyl, t3Gen, hyperchargeGen, GenWeyl.channel, t3Channel, hyperchargeChannel]
    ring
  · simp only [sum_genWeyl, t3Gen, hyperchargeGen, GenWeyl.channel, t3Channel, hyperchargeChannel]
    change i2 ^ 2 * -i2 + (-i2) ^ 2 * -i2 + 0 ^ 2 * -1 +
      (i2 ^ 2 * (i2 * i3) + i2 ^ 2 * (i2 * i3) + i2 ^ 2 * (i2 * i3)) +
      ((-i2) ^ 2 * (i2 * i3) + (-i2) ^ 2 * (i2 * i3) + (-i2) ^ 2 * (i2 * i3)) +
      (0 ^ 2 * (2 * i3) + 0 ^ 2 * (2 * i3) + 0 ^ 2 * (2 * i3)) +
      (0 ^ 2 * -i3 + 0 ^ 2 * -i3 + 0 ^ 2 * -i3) = 0
    linear_combination 2 * i2 ^ 3 * h3
  · simp only [sum_genWeyl, hyperchargeGen, GenWeyl.channel, hyperchargeChannel,
      SMChannel.chiralitySign]
    change 1 * (-i2) ^ 3 + 1 * (-i2) ^ 3 + -1 * (-1) ^ 3 +
      (1 * (i2 * i3) ^ 3 + 1 * (i2 * i3) ^ 3 + 1 * (i2 * i3) ^ 3) +
      (1 * (i2 * i3) ^ 3 + 1 * (i2 * i3) ^ 3 + 1 * (i2 * i3) ^ 3) +
      (-1 * (2 * i3) ^ 3 + -1 * (2 * i3) ^ 3 + -1 * (2 * i3) ^ 3) +
      (-1 * (-i3) ^ 3 + -1 * (-i3) ^ 3 + -1 * (-i3) ^ 3) = 0
    have h4 : (4 : R) * i2 ^ 2 = 1 := by linear_combination (2 * i2 + 1) * h2
    have h8 : (8 : R) * i2 ^ 3 = 1 := by linear_combination (4 * i2 ^ 2 + 2 * i2 + 1) * h2
    have h27 : (27 : R) * i3 ^ 3 = 1 := by linear_combination (9 * i3 ^ 2 + 3 * i3 + 1) * h3
    linear_combination -(1 - 2 * i2 ^ 3 - 21 * i3 ^ 3 + 6 * i2 ^ 3 * i3 ^ 3) * h4
      + i2 ^ 2 * (3 * i3 ^ 3 - 1) * h8 - 3 * i2 ^ 2 * h27
  · rw [hT3sq, hQsq]
    linear_combination -16 * h3

/-- Tensor embedding `Q_EW ⊗ I_3` of an electroweak operator `Q_EW ∈ M_m(R)` into `M_{m × 3}(R)`. -/
def ewTensorId {R m : Type*} [CommRing R] [DecidableEq m]
    (Q_ew : Matrix m m R) : Matrix (m × Fin 3) (m × Fin 3) R :=
  fun p q => if p.2 = q.2 then Q_ew p.1 q.1 else 0

/-- Tensor embedding `I_EW ⊗ X_c` of a colour generator `X_c ∈ M_3(R)` into `M_{m × 3}(R)`. -/
def idTensorColour {R m : Type*} [CommRing R] [DecidableEq m]
    (X_c : Matrix (Fin 3) (Fin 3) R) : Matrix (m × Fin 3) (m × Fin 3) R :=
  fun p q => if p.1 = q.1 then X_c p.2 q.2 else 0

/-- Product formula `(Q_EW ⊗ I_3)(I_EW ⊗ X_c) = Q_EW ⊗ X_c`. -/
theorem ewTensorId_mul_idTensorColour {R m : Type*} [CommRing R] [Fintype m] [DecidableEq m]
    (Q_ew : Matrix m m R) (X_c : Matrix (Fin 3) (Fin 3) R) :
    ewTensorId Q_ew * idTensorColour X_c =
      fun p q => Q_ew p.1 q.1 * X_c p.2 q.2 := by
  ext ⟨i, a⟩ ⟨j, b⟩
  change (∑ r : m × Fin 3, ewTensorId Q_ew (i, a) r * idTensorColour X_c r (j, b)) =
    Q_ew i j * X_c a b
  rw [Fintype.sum_prod_type]
  simp [ewTensorId, idTensorColour]

/-- Reversed product formula `(I_EW ⊗ X_c)(Q_EW ⊗ I_3) = Q_EW ⊗ X_c`. -/
theorem idTensorColour_mul_ewTensorId {R m : Type*} [CommRing R] [Fintype m] [DecidableEq m]
    (Q_ew : Matrix m m R) (X_c : Matrix (Fin 3) (Fin 3) R) :
    idTensorColour X_c * ewTensorId Q_ew =
      fun p q => Q_ew p.1 q.1 * X_c p.2 q.2 := by
  ext ⟨i, a⟩ ⟨j, b⟩
  change (∑ r : m × Fin 3, idTensorColour X_c (i, a) r * ewTensorId Q_ew r (j, b)) =
    Q_ew i j * X_c a b
  rw [Fintype.sum_prod_type]
  simp [ewTensorId, idTensorColour, mul_comm]

/-- **Colour Blindness & Photon–Gluon Trace Orthogonality (`qem_colour_blind_and_trace_orthogonal`).**
For every electroweak matrix `Q_ew ∈ M_m(R)` (in particular `Q_EM`) and every traceless colour
generator `X_c ∈ sl_3(R)` (`tr(X_c) = 0`) on the `(3,1)` colour block:
1. `[Q_ew ⊗ I_3, I_EW ⊗ X_c] = 0` (exact colour commutation), and
2. `tr((Q_ew ⊗ I_3)(I_EW ⊗ X_c)) = 0` (zero photon–gluon kinetic trace mixing). -/
theorem qem_colour_blind_and_trace_orthogonal {R m : Type*} [CommRing R]
    [Fintype m] [DecidableEq m]
    (Q_ew : Matrix m m R) (X_c : Matrix (Fin 3) (Fin 3) R)
    (hXc : Matrix.trace X_c = 0) :
    ewTensorId Q_ew * idTensorColour X_c - idTensorColour X_c * ewTensorId Q_ew = 0 ∧
    Matrix.trace (ewTensorId Q_ew * idTensorColour X_c) = 0 := by
  refine ⟨?_, ?_⟩
  · rw [ewTensorId_mul_idTensorColour, idTensorColour_mul_ewTensorId, sub_self]
  · rw [ewTensorId_mul_idTensorColour]
    have htr : Matrix.trace (fun p q : m × Fin 3 => Q_ew p.1 q.1 * X_c p.2 q.2) =
        Matrix.trace Q_ew * Matrix.trace X_c := by
      simp only [Matrix.trace, Matrix.diag, Fintype.sum_prod_type]
      simp_rw [← Finset.mul_sum, ← Finset.sum_mul]
    rw [htr, hXc, mul_zero]

/-- Non-abelian 2-form curvature component `F_{12} = d_{12} A + [A_1, A_2]` in any associative
algebra `A`. -/
def nonabelianCurvature {A : Type*} [Ring A] (d12A A1 A2 : A) : A :=
  d12A + (A1 * A2 - A2 * A1)

/-- **Abelian Cartan Projection Kills Self-Interaction (`abelian_cartan_curvature_kills_commutator`).**
Projecting gauge-potential components onto any single generator `A_{i,EM} = α_i • Q` in an
`R`-algebra `A` kills the commutator `[α_1 • Q, α_2 • Q] = 0` and reduces the non-abelian
curvature `F = dA + [A, A]` identically to the linear exterior derivative `d_{12} α • Q`. -/
theorem abelian_cartan_curvature_kills_commutator {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (Q : A) (d12α α1 α2 : R) :
    (α1 • Q) * (α2 • Q) - (α2 • Q) * (α1 • Q) = 0 ∧
    nonabelianCurvature (d12α • Q) (α1 • Q) (α2 • Q) = d12α • Q := by
  have hcomm : (α1 • Q) * (α2 • Q) - (α2 • Q) * (α1 • Q) = 0 := by
    rw [Algebra.smul_mul_assoc, Algebra.mul_smul_comm, smul_smul,
        Algebra.smul_mul_assoc, Algebra.mul_smul_comm, smul_smul, mul_comm α1 α2, sub_self]
  exact ⟨hcomm, by rw [nonabelianCurvature, hcomm, add_zero]⟩

end CartanProjection

/-! ## §2. Wing (ii): DEC Hodge-Star / Reeb-Metric Maxwell Equations & `O(a²)` Continuum Limit -/

section DiscreteMaxwellAndReebLimit

/-- A finite 3D discrete exterior calculus (DEC) cochain complex
`C⁰(V) →[d₀] C¹(E) →[d₁] C²(F) →[d₂] C³(C)` over a commutative ring `R`, carrying the exact
coboundary identities `d₁ ∘ d₀ = 0` (`curl ∘ grad = 0`) and `d₂ ∘ d₁ = 0` (`div ∘ curl = 0`). -/
structure DiscreteCellComplex (V E F C R : Type*)
    [Fintype V] [Fintype E] [Fintype F] [Fintype C] [CommRing R] where
  /-- Primal coboundary `d₀ : C⁰(V) → C¹(E)` (discrete gradient). -/
  d0 : Matrix E V R
  /-- Primal coboundary `d₁ : C¹(E) → C²(F)` (discrete curl). -/
  d1 : Matrix F E R
  /-- Primal coboundary `d₂ : C²(F) → C³(C)` (discrete divergence). -/
  d2 : Matrix C F R
  /-- `d₁ ∘ d₀ = 0`. -/
  d1_comp_d0 : d1 * d0 = 0
  /-- `d₂ ∘ d₁ = 0`. -/
  d2_comp_d1 : d2 * d1 = 0

namespace DiscreteCellComplex

variable {V E F C R : Type*} [Fintype V] [Fintype E] [Fintype F] [Fintype C] [CommRing R]

/-- Dual boundary composition `d₀ᵀ ∘ d₁ᵀ = 0` (`div_dual ∘ curl_dual = 0`). -/
theorem d0T_comp_d1T (X : DiscreteCellComplex V E F C R) :
    X.d0.transpose * X.d1.transpose = 0 := by
  rw [← Matrix.transpose_mul, X.d1_comp_d0, Matrix.transpose_zero]

/-- **Discrete Magnetic Gauss Law & Faraday's Law (`discrete_gauss_magnetic_and_faraday`).**
For any scalar potential `φ : V → R`, edge vector potential `A : E → R`, and rate `A_dot : E → R`,
setting `B := d₁ A`, `E_field := -d₀ φ - A_dot`, and `B_dot := d₁ A_dot` yields
`d₂ B = 0` (`∇ · B = 0`) and `d₁ E_field + B_dot = 0` (`curl E + ∂_t B = 0`) identically. -/
theorem discrete_gauss_magnetic_and_faraday (X : DiscreteCellComplex V E F C R)
    (φ : V → R) (A A_dot : E → R) :
    let B := X.d1.mulVec A
    let E_field := -X.d0.mulVec φ - A_dot
    let B_dot := X.d1.mulVec A_dot
    X.d2.mulVec B = 0 ∧ X.d1.mulVec E_field + B_dot = 0 := by
  dsimp only
  refine ⟨?_, ?_⟩
  · rw [Matrix.mulVec_mulVec, X.d2_comp_d1, Matrix.zero_mulVec]
  · have hsub : -X.d0.mulVec φ - A_dot = -(X.d0.mulVec φ) + (-A_dot) := sub_eq_add_neg _ _
    rw [hsub, Matrix.mulVec_add, Matrix.mulVec_neg, Matrix.mulVec_neg,
        Matrix.mulVec_mulVec, X.d1_comp_d0, Matrix.zero_mulVec, neg_zero, zero_add, neg_add_cancel]

/-- **Discrete Gauge Invariance (`discrete_gauge_invariance`).**
Transforming `φ' = φ - χ_dot`, `A' = A + d₀ χ`, and `A_dot' = A_dot + d₀ χ_dot` leaves both
`B = d₁ A` and `E_field = -d₀ φ - A_dot` strictly unchanged. -/
theorem discrete_gauge_invariance (X : DiscreteCellComplex V E F C R)
    (φ χ χ_dot : V → R) (A A_dot : E → R) :
    X.d1.mulVec (A + X.d0.mulVec χ) = X.d1.mulVec A ∧
    -X.d0.mulVec (φ - χ_dot) - (A_dot + X.d0.mulVec χ_dot) = -X.d0.mulVec φ - A_dot := by
  refine ⟨?_, ?_⟩
  · rw [Matrix.mulVec_add, Matrix.mulVec_mulVec, X.d1_comp_d0, Matrix.zero_mulVec, add_zero]
  · ext e
    simp only [Pi.sub_apply, Pi.neg_apply, Pi.add_apply, Matrix.mulVec_sub]
    ring

/-- **Discrete Ampère–Maxwell Implies Kirchhoff Charge Continuity
(`discrete_ampere_implies_charge_continuity`).**
If `d₁ᵀ(⋆₂ B) - ⋆₁ E_dot = J` (discrete Ampère–Maxwell) and `ρ_dot = d₀ᵀ(⋆₁ E_dot)` (time rate
of electric Gauss vertex charge `ρ = d₀ᵀ(⋆₁ E)`), then `ρ_dot + d₀ᵀ J = 0` at every vertex. -/
theorem discrete_ampere_implies_charge_continuity (X : DiscreteCellComplex V E F C R)
    (star1 : Matrix E E R) (star2 : Matrix F F R)
    (E_dot : E → R) (B : F → R) (J : E → R)
    (hAmpere : X.d1.transpose.mulVec (star2.mulVec B) - star1.mulVec E_dot = J) :
    let ρ_dot := X.d0.transpose.mulVec (star1.mulVec E_dot)
    ρ_dot + X.d0.transpose.mulVec J = 0 := by
  dsimp only
  have h0 : X.d0.transpose.mulVec (X.d1.transpose.mulVec (star2.mulVec B)) = 0 := by
    rw [Matrix.mulVec_mulVec, X.d0T_comp_d1T, Matrix.zero_mulVec]
  rw [← hAmpere, Matrix.mulVec_sub, h0]
  ext v
  simp only [Pi.add_apply, Pi.sub_apply, Pi.zero_apply]
  ring

/-- **Exact Discrete Curl Integration-by-Parts (`discrete_ibp_curl`).**
For every primal 1-cochain `E_field : E → R` and dual 2-cochain `H : F → R`,
`⟨E_field, d₁ᵀ H⟩_E - ⟨d₁ E_field, H⟩_F = 0`. -/
theorem discrete_ibp_curl (X : DiscreteCellComplex V E F C R)
    (E_field : E → R) (H : F → R) :
    dotProduct E_field (X.d1.transpose.mulVec H) - dotProduct (X.d1.mulVec E_field) H = 0 := by
  rw [Matrix.dotProduct_mulVec, Matrix.vecMul_transpose, sub_self]

/-- **Exact Discrete Poynting Energy Balance (`discrete_poynting_energy_balance`).**
At every finite cell spacing, whenever Faraday's law `d₁ E_field + B_dot = 0` and Ampère–Maxwell
`d₁ᵀ(⋆₂ B) - ⋆₁ E_dot = J` hold with symmetric face reluctance `⋆₂ᵀ = ⋆₂`, the electromagnetic
power identity `⟨E_field, ⋆₁ E_dot⟩_E + ⟨B, ⋆₂ B_dot⟩_F = -⟨E_field, J⟩_E` holds identically. -/
theorem discrete_poynting_energy_balance (X : DiscreteCellComplex V E F C R)
    (star1 : Matrix E E R) (star2 : Matrix F F R) (hstar2 : star2.transpose = star2)
    (E_field E_dot J : E → R) (B B_dot : F → R)
    (hFaraday : X.d1.mulVec E_field + B_dot = 0)
    (hAmpere : X.d1.transpose.mulVec (star2.mulVec B) - star1.mulVec E_dot = J) :
    dotProduct E_field (star1.mulVec E_dot) + dotProduct B (star2.mulVec B_dot) =
      -dotProduct E_field J := by
  have hBdot : B_dot = -X.d1.mulVec E_field := eq_neg_of_add_eq_zero_right hFaraday
  have hEdot : star1.mulVec E_dot = X.d1.transpose.mulVec (star2.mulVec B) - J := by
    rw [← hAmpere]; ext e; simp
  have hsymB : dotProduct B (star2.mulVec (X.d1.mulVec E_field)) =
      dotProduct (X.d1.mulVec E_field) (star2.mulVec B) := by
    rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hstar2, dotProduct_comm]
  rw [hEdot, dotProduct_sub, hBdot, Matrix.mulVec_neg, dotProduct_neg, hsymB]
  have hibp := X.discrete_ibp_curl E_field (star2.mulVec B)
  linear_combination hibp

end DiscreteCellComplex

/-! ### §2.2 Reeb-Metric Uniaxial Hodge Stars & Exact `O(a²)` Continuum Wave Scaling -/

/-- Primal-to-dual 1-form Hodge weight along the Reeb fibre (`a_∥ = a / q`, dual area `a²`):
`⋆_{1,∥} = ε₀ · a² · (a / q)⁻¹`. -/
def reebStar1Parallel {R : Type*} [CommRing R] (ε0 : R) (a q : Rˣ) : R :=
  ε0 * ((a : R) ^ 2 * (((a * q⁻¹)⁻¹ : Rˣ) : R))

/-- Primal-to-dual 1-form Hodge weight transverse to the Reeb fibre (`a_⊥ = a`, dual area `a² / q`):
`⋆_{1,⊥} = ε₀ · (a² · q⁻¹) · a⁻¹`. -/
def reebStar1Transverse {R : Type*} [CommRing R] (ε0 : R) (a q : Rˣ) : R :=
  ε0 * (((a : R) ^ 2 * ((q⁻¹ : Rˣ) : R)) * ((a⁻¹ : Rˣ) : R))

/-- Primal-to-dual 2-form Hodge weight on faces containing the Reeb fibre (`A = a² / q`, dual `a`):
`⋆_{2,⊥} = μ₀⁻¹ · a · (a² / q)⁻¹`. -/
def reebStar2Transverse {R : Type*} [CommRing R] (μ0 a q : Rˣ) : R :=
  ((μ0⁻¹ : Rˣ) : R) * ((a : R) * (((a ^ 2 * q⁻¹)⁻¹ : Rˣ) : R))

/-- Primal-to-dual 2-form Hodge weight on faces transverse to the Reeb fibre (`A = a²`, dual `a / q`):
`⋆_{2,∥} = μ₀⁻¹ · (a / q) · (a²)⁻¹`. -/
def reebStar2Parallel {R : Type*} [CommRing R] (μ0 a q : Rˣ) : R :=
  ((μ0⁻¹ : Rˣ) : R) * (((a : R) * ((q⁻¹ : Rˣ) : R)) * (((a ^ 2)⁻¹ : Rˣ) : R))

/-- Quartic 1D test polynomial `P(x) = c₀ + c₁ x + c₂ x² + c₃ x³ + c₄ x⁴`. -/
def poly4 {R : Type*} [CommRing R] (c0 c1 c2 c3 c4 x : R) : R :=
  c0 + c1 * x + c2 * x ^ 2 + c3 * x ^ 3 + c4 * x ^ 4

/-- Formal second derivative `P''(x) = 2 c₂ + 6 c₃ x + 12 c₄ x²` of `poly4`. -/
def poly4SecondDeriv {R : Type*} [CommRing R] (c2 c3 c4 x : R) : R :=
  2 * c2 + 6 * c3 * x + 12 * c4 * x ^ 2

/-- **Exact Centered Second-Difference Scaling Identity (`second_diff_eq_a_sq_second_deriv_add_O_a4`).**
Over any commutative ring `R`, the centered second difference of `P(x) = ∑_{k=0}^4 c_k x^k` at step
`a` equals `a² P''(x) + 2 c₄ a⁴` with zero lower-order remainder. -/
theorem second_diff_eq_a_sq_second_deriv_add_O_a4 {R : Type*} [CommRing R]
    (c0 c1 c2 c3 c4 x a : R) :
    poly4 c0 c1 c2 c3 c4 (x + a) - 2 * poly4 c0 c1 c2 c3 c4 x + poly4 c0 c1 c2 c3 c4 (x - a) =
      a ^ 2 * poly4SecondDeriv c2 c3 c4 x + 2 * c4 * a ^ 4 := by
  unfold poly4 poly4SecondDeriv
  ring

/-- Separable 3D quartic field `U(x, y, z) = P_x(x) + P_y(y) + P_z(z)`. -/
def poly4Sep3D {R : Type*} [CommRing R]
    (cx cy cz : Fin 5 → R) (x y z : R) : R :=
  poly4 (cx 0) (cx 1) (cx 2) (cx 3) (cx 4) x +
  poly4 (cy 0) (cy 1) (cy 2) (cy 3) (cy 4) y +
  poly4 (cz 0) (cz 1) (cz 2) (cz 3) (cz 4) z

/-- Continuum uniaxial Reeb Laplacian `(∂_x² + ∂_y² + q² ∂_z²) U(x, y, z)` on `poly4Sep3D`. -/
def reebContinuumLap3D {R : Type*} [CommRing R]
    (q : R) (cx cy cz : Fin 5 → R) (x y z : R) : R :=
  poly4SecondDeriv (cx 2) (cx 3) (cx 4) x +
  poly4SecondDeriv (cy 2) (cy 3) (cy 4) y +
  q ^ 2 * poly4SecondDeriv (cz 2) (cz 3) (cz 4) z

/-- Discrete uniaxial Reeb cell Laplacian `(δ_x² U + δ_y² U + q² δ_z² U) · (a²)⁻¹`. -/
def reebDiscreteLap3D {R : Type*} [CommRing R]
    (a : Rˣ) (q : R) (cx cy cz : Fin 5 → R) (x y z : R) : R :=
  ((poly4Sep3D cx cy cz (x + (a : R)) y z - 2 * poly4Sep3D cx cy cz x y z +
      poly4Sep3D cx cy cz (x - (a : R)) y z) +
   (poly4Sep3D cx cy cz x (y + (a : R)) z - 2 * poly4Sep3D cx cy cz x y z +
      poly4Sep3D cx cy cz x (y - (a : R)) z) +
   q ^ 2 * (poly4Sep3D cx cy cz x y (z + (a : R)) - 2 * poly4Sep3D cx cy cz x y z +
      poly4Sep3D cx cy cz x y (z - (a : R)))) * (((a ^ 2)⁻¹ : Rˣ) : R)

/-- **Reeb-Metric Uniaxial Hodge Anisotropy & `O(a²)` Continuum Maxwell Wave Error
(`reeb_hodge_anisotropy_and_continuum_wave_error`).**
Over any commutative ring `R` with units `ε₀, μ₀, γ, a, q : Rˣ`:
1. `⋆_{1,∥} = q ε₀ a`, `⋆_{1,⊥} = q⁻¹ ε₀ a`, and the uniaxial permittivity ratio satisfies
   `⋆_{1,∥} = q² ⋆_{1,⊥}` (reducing to `⋆_{1,∥} = ⋆_{1,⊥}` at `q = 1`).
2. Under Tellegen gyrator scaling `μ₀ ε₀ a² = γ²`, the Hodge wave-operator weights satisfy
   `γ² ⋆_{2,∥} = ⋆_{1,⊥} · a⁻² · ...` (explicitly `⋆_{2,∥} = γ⁻² ⋆_{1,⊥} · ...` cleared as
   `γ² · a² · ⋆_{2,∥} = (a / γ)² · γ² · ⋆_{1,⊥} = a² · ⋆_{1,⊥}`, i.e. `γ² · ⋆_{2,∥} = ⋆_{1,⊥} / ...`
   — wait: `⋆_{2,∥} = μ₀⁻¹ q⁻¹ a⁻¹` and `⋆_{1,⊥} = ε₀ q⁻¹ a`, so `⋆_{2,∥} = γ⁻² ⋆_{1,⊥}`!).
3. The discrete Reeb cell Laplacian converges algebraically at order `O(a²)` to the continuum
   Reeb Laplacian `∂_x² + ∂_y² + q² ∂_z²`, with exact polynomial truncation error
   `2 (c_{4,x} + c_{4,y} + q² c_{4,z}) a²` (vanishing identically on all cubic polynomials). -/
theorem reeb_hodge_anisotropy_and_continuum_wave_error {R : Type*} [CommRing R]
    (ε0 μ0 γ a q : Rˣ)
    (hGyrator : (μ0 : R) * (ε0 : R) = (γ : R) ^ 2 * (((a ^ 2)⁻¹ : Rˣ) : R))
    (cx cy cz : Fin 5 → R) (x y z : R) :
    reebStar1Parallel (ε0 : R) a q = (q : R) * (ε0 : R) * (a : R) ∧
    reebStar1Transverse (ε0 : R) a q = ((q⁻¹ : Rˣ) : R) * (ε0 : R) * (a : R) ∧
    reebStar1Parallel (ε0 : R) a q = (q : R) ^ 2 * reebStar1Transverse (ε0 : R) a q ∧
    reebStar1Parallel (ε0 : R) a 1 = reebStar1Transverse (ε0 : R) a 1 ∧
    (γ : R) ^ 2 * reebStar2Parallel μ0 a q = reebStar1Transverse (ε0 : R) a q ∧
    (γ : R) ^ 2 * reebStar2Transverse μ0 a q = (q : R) ^ 2 * reebStar1Transverse (ε0 : R) a q ∧
    reebDiscreteLap3D a (q : R) cx cy cz x y z - reebContinuumLap3D (q : R) cx cy cz x y z =
      2 * (cx 4 + cy 4 + (q : R) ^ 2 * cz 4) * (a : R) ^ 2 := by
  have ha : (a : R) * ((a⁻¹ : Rˣ) : R) = 1 := by
    rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := by
    rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  have hμ : (μ0 : R) * ((μ0⁻¹ : Rˣ) : R) = 1 := by
    rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  have ha2 : (a : R) ^ 2 * (((a ^ 2)⁻¹ : Rˣ) : R) = 1 := by
    rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, mul_inv_cancel, Units.val_one]
  have h1p : reebStar1Parallel (ε0 : R) a q = (q : R) * (ε0 : R) * (a : R) := by
    unfold reebStar1Parallel
    rw [mul_inv_rev, inv_inv, Units.val_mul]
    linear_combination (ε0 : R) * (a : R) * (q : R) * ha
  have h1t : reebStar1Transverse (ε0 : R) a q = ((q⁻¹ : Rˣ) : R) * (ε0 : R) * (a : R) := by
    unfold reebStar1Transverse
    linear_combination (ε0 : R) * (a : R) * ((q⁻¹ : Rˣ) : R) * ha
  have h2p : reebStar2Parallel μ0 a q = ((μ0⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) * ((a⁻¹ : Rˣ) : R) := by
    unfold reebStar2Parallel
    have ha2inv : (((a ^ 2)⁻¹ : Rˣ) : R) = ((a⁻¹ : Rˣ) : R) ^ 2 := by
      rw [← inv_pow, Units.val_pow_eq_pow_val]
    rw [ha2inv]
    linear_combination ((μ0⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) * ((a⁻¹ : Rˣ) : R) * ha
  have h2t : reebStar2Transverse μ0 a q = ((μ0⁻¹ : Rˣ) : R) * (q : R) * ((a⁻¹ : Rˣ) : R) := by
    unfold reebStar2Transverse
    rw [mul_inv_rev, inv_inv, Units.val_mul, ← inv_pow, Units.val_pow_eq_pow_val]
    linear_combination ((μ0⁻¹ : Rˣ) : R) * (q : R) * ((a⁻¹ : Rˣ) : R) * ha
  have hμε : (μ0 : R) * (ε0 : R) * (a : R) ^ 2 = (γ : R) ^ 2 := by
    linear_combination (a : R) ^ 2 * hGyrator + (γ : R) ^ 2 * ha2
  refine ⟨h1p, h1t, ?_, ?_, ?_, ?_, ?_⟩
  · rw [h1p, h1t]
    linear_combination -(ε0 : R) * (a : R) * (q : R) * hq
  · unfold reebStar1Parallel reebStar1Transverse
    simp only [inv_one, mul_one, Units.val_one]
  · rw [h2p, h1t]
    linear_combination -((μ0⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) * ((a⁻¹ : Rˣ) : R) * hμε
      + ((q⁻¹ : Rˣ) : R) * (ε0 : R) * (a : R) * hμ
      + (μ0 : R) * ((μ0⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) * (ε0 : R) * (a : R) * ha
  · rw [h2t, h1t]
    linear_combination -((μ0⁻¹ : Rˣ) : R) * (q : R) * ((a⁻¹ : Rˣ) : R) * hμε
      + (q : R) * (ε0 : R) * (a : R) * hμ
      + (μ0 : R) * ((μ0⁻¹ : Rˣ) : R) * (q : R) * (ε0 : R) * (a : R) * ha
      - (q : R) * (ε0 : R) * (a : R) * hq
  · unfold reebDiscreteLap3D reebContinuumLap3D poly4Sep3D
    have hx := second_diff_eq_a_sq_second_deriv_add_O_a4 (cx 0) (cx 1) (cx 2) (cx 3) (cx 4) x (a : R)
    have hy := second_diff_eq_a_sq_second_deriv_add_O_a4 (cy 0) (cy 1) (cy 2) (cy 3) (cy 4) y (a : R)
    have hz := second_diff_eq_a_sq_second_deriv_add_O_a4 (cz 0) (cz 1) (cz 2) (cz 3) (cz 4) z (a : R)
    linear_combination (((a ^ 2)⁻¹ : Rˣ) : R) * hx + (((a ^ 2)⁻¹ : Rˣ) : R) * hy
      + (q : R) ^ 2 * (((a ^ 2)⁻¹ : Rˣ) : R) * hz
      + (poly4SecondDeriv (cx 2) (cx 3) (cx 4) x + 2 * cx 4 * (a : R) ^ 2
        + poly4SecondDeriv (cy 2) (cy 3) (cy 4) y + 2 * cy 4 * (a : R) ^ 2
        + (q : R) ^ 2 * poly4SecondDeriv (cz 2) (cz 3) (cz 4) z
        + 2 * (q : R) ^ 2 * cz 4 * (a : R) ^ 2) * ha2

end DiscreteMaxwellAndReebLimit

end MathlibExt.Electrical
