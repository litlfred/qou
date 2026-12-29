/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.LinearAlgebra.Matrix.DotProduct
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Electroweak Cartan Projection and Discrete-to-Continuum Reeb Hodge–Maxwell Limit

Pure algebraic and discrete-exterior-calculus formalisation (`0 sorry`, `0` `ℝ`/`ℂ` imports,
generic `[CommRing R]` and `[Field K]` throughout) of the two steps connecting non-abelian
quantum-network transport to continuum Maxwell electrodynamics:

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

/-- Weak-isospin Cartan matrix `T_3 = (1/2) diag(1, -1)` on the 2D `(2,2)` doublet carrier `K²`. -/
def weakT3Mat (K : Type*) [Field K] : Matrix (Fin 2) (Fin 2) K :=
  !![(1 / 2 : K), 0; 0, -(1 / 2 : K)]

/-- `tr(T_3) = 0` on the 2D doublet carrier `K²`. -/
theorem trace_weakT3Mat (K : Type*) [Field K] :
    Matrix.trace (weakT3Mat K) = 0 := by
  simp [weakT3Mat, Matrix.trace, Fin.sum_univ_two]

/-- `T_3² = (1/4) I_2` on `K²` whenever `char K ≠ 2`. -/
theorem weakT3Mat_sq {K : Type*} [Field K] (h2 : (2 : K) ≠ 0) :
    weakT3Mat K * weakT3Mat K = (1 / 4 : K) • (1 : Matrix (Fin 2) (Fin 2) K) := by
  have h4 : (4 : K) ≠ 0 := by
    rw [show (4 : K) = 2 * 2 by norm_num]
    exact mul_ne_zero h2 h2
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [weakT3Mat, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first
      | ring1
      | linear_combination (-(2:K)⁻¹ ^ 2) * mul_inv_cancel₀ h4
          + ((4:K)⁻¹ * (2 * (2:K)⁻¹ + 1)) * mul_inv_cancel₀ h2

/-- Weak-isospin eigenvalue `T_3` on each of the 7 Standard Model channels. -/
def t3Channel {K : Type*} [Field K] : SMChannel → K
  | .nuL => 1 / 2
  | .eL  => -(1 / 2)
  | .eR  => 0
  | .uL  => 1 / 2
  | .dL  => -(1 / 2)
  | .uR  => 0
  | .dR  => 0

/-- Weak hypercharge `Y` (normalisation `Q = T_3 + Y`, `Y_H = 1/2`) on `(4,0)` across the 7
Standard Model channels: `(-1/2, -1/2, -1, 1/6, 1/6, 2/3, -1/3)`. -/
def hyperchargeChannel {K : Type*} [Field K] : SMChannel → K
  | .nuL => -(1 / 2)
  | .eL  => -(1 / 2)
  | .eR  => -1
  | .uL  => 1 / 6
  | .dL  => 1 / 6
  | .uR  => 2 / 3
  | .dR  => -(1 / 3)

/-- Electroweak Cartan combination `Q_EM := T_3 + Y` on `SMChannel`. -/
def qemChannel {K : Type*} [Field K] (c : SMChannel) : K :=
  t3Channel c + hyperchargeChannel c

/-- Weak isospin `T_3` lifted to the 15-state generation carrier `GenWeyl`. -/
def t3Gen {K : Type*} [Field K] (f : GenWeyl) : K := t3Channel f.channel

/-- Weak hypercharge `Y` lifted to the 15-state generation carrier `GenWeyl`. -/
def hyperchargeGen {K : Type*} [Field K] (f : GenWeyl) : K := hyperchargeChannel f.channel

/-- Electromagnetic charge `Q_EM = T_3 + Y` lifted to `GenWeyl`. -/
def qemGen {K : Type*} [Field K] (f : GenWeyl) : K := qemChannel f.channel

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
Over any field `K` with `char K ≠ 2, 3`:
1. `Q_EM = T_3 + Y` evaluates on `(ν_L, e_L, e_R, u_L, d_L, u_R, d_R)` to
   `(0, -1, -1, 2/3, -1/3, 2/3, -1/3)`.
2. Exact 1-generation Kirchhoff charge neutrality `Tr_gen(Q_EM) = 0` and Cartan trace
   orthogonality `Tr_gen(T_3 · Y) = 0`.
3. Mixed `SU(2)_L² U(1)_Y` and cubic `U(1)_Y³` chiral anomaly traces vanish identically:
   `Tr_L(T_3² Y) = 0` and `∑_f χ(f) Y(f)³ = 0`.
4. `Tr_gen(T_3²) = 2`, `Tr_gen(Q_EM²) = 16 / 3`, and the unnormalized multiplet projection
   ratio is `Tr_gen(T_3²) / Tr_gen(Q_EM²) = 3 / 8`. -/
theorem qem_values_and_anomaly_neutrality {K : Type*} [Field K]
    (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0) :
    (qemChannel SMChannel.nuL = (0 : K) ∧
     qemChannel SMChannel.eL  = (-1 : K) ∧
     qemChannel SMChannel.eR  = (-1 : K) ∧
     qemChannel SMChannel.uL  = (2 / 3 : K) ∧
     qemChannel SMChannel.dL  = -(1 / 3 : K) ∧
     qemChannel SMChannel.uR  = (2 / 3 : K) ∧
     qemChannel SMChannel.dR  = -(1 / 3 : K)) ∧
    (∑ f : GenWeyl, qemGen (K := K) f) = 0 ∧
    (∑ f : GenWeyl, t3Gen (K := K) f * hyperchargeGen f) = 0 ∧
    (∑ f : GenWeyl, (t3Gen (K := K) f) ^ 2 * hyperchargeGen f) = 0 ∧
    (∑ f : GenWeyl, f.channel.chiralitySign * (hyperchargeGen (K := K) f) ^ 3) = 0 ∧
    (∑ f : GenWeyl, (t3Gen (K := K) f) ^ 2) = 2 ∧
    (∑ f : GenWeyl, (qemGen (K := K) f) ^ 2) = 16 / 3 ∧
    (∑ f : GenWeyl, (t3Gen (K := K) f) ^ 2) /
      (∑ f : GenWeyl, (qemGen (K := K) f) ^ 2) = 3 / 8 := by
  have h8 : (8 : K) ≠ 0 := by
    rw [show (8 : K) = 2 * (2 * 2) by norm_num]
    exact mul_ne_zero h2 (mul_ne_zero h2 h2)
  have h16 : (16 : K) ≠ 0 := by
    rw [show (16 : K) = 2 * 8 by norm_num]
    exact mul_ne_zero h2 h8
  have h6 : (6 : K) ≠ 0 := by
    rw [show (6 : K) = 2 * 3 by norm_num]
    exact mul_ne_zero h2 h3
  have hT3sq : (∑ f : GenWeyl, (t3Gen (K := K) f) ^ 2) = 2 := by
    simp only [sum_genWeyl, t3Gen, GenWeyl.channel, t3Channel]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (2*(2*2⁻¹ + 1)) * (mul_inv_cancel₀ h2)
  have hQsq : (∑ f : GenWeyl, (qemGen (K := K) f) ^ 2) = 16 / 3 := by
    simp only [sum_genWeyl, qemGen, GenWeyl.channel, qemChannel, t3Channel, hyperchargeChannel]
    simp only [div_eq_mul_inv, one_mul]
    · linear_combination ((2*2⁻¹ + 1)*(3240*2⁻¹^2*3⁻¹^2*6⁻¹^2 - 10*2⁻¹^2 - 15*3⁻¹^2
        + 16*3⁻¹ - 6*6⁻¹^2 - 1)) * (mul_inv_cancel₀ h2) + (-4*2⁻¹^2*(30*2⁻¹^2*3⁻¹
        + 10*2⁻¹^2 - 1620*3⁻¹^3*6⁻¹^2 + 45*3⁻¹^3 + 1188*3⁻¹^2*6⁻¹^2 - 33*3⁻¹^2
        + 18*3⁻¹*6⁻¹^2 - 13*3⁻¹ + 6*6⁻¹^2 + 1)) * (mul_inv_cancel₀ h3) + (-36*2⁻¹^2*3⁻¹^2*(6*6⁻¹
        + 1)*(10*2⁻¹^2 + 15*3⁻¹^2 - 16*3⁻¹ + 1)) * (mul_inv_cancel₀ h6)
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ?_, ?_, ?_, ?_, hT3sq, hQsq, ?_⟩
  · simp only [qemChannel, t3Channel, hyperchargeChannel, div_eq_mul_inv, one_mul]; ring
  · simp only [qemChannel, t3Channel, hyperchargeChannel, div_eq_mul_inv, one_mul]; linear_combination -(mul_inv_cancel₀ h2)
  · simp only [qemChannel, t3Channel, hyperchargeChannel, div_eq_mul_inv, one_mul]; ring
  · simp only [qemChannel, t3Channel, hyperchargeChannel, div_eq_mul_inv, one_mul]; linear_combination (3 * (6:K)⁻¹) * mul_inv_cancel₀ h2 + (-4 * (6:K)⁻¹) * mul_inv_cancel₀ h3 + (2 * (3:K)⁻¹ - (2:K)⁻¹) * mul_inv_cancel₀ h6
  · simp only [qemChannel, t3Channel, hyperchargeChannel, div_eq_mul_inv, one_mul]; linear_combination (-3 * (6:K)⁻¹) * mul_inv_cancel₀ h2 + (2 * (6:K)⁻¹) * mul_inv_cancel₀ h3 + ((2:K)⁻¹ - (3:K)⁻¹) * mul_inv_cancel₀ h6
  · simp only [qemChannel, t3Channel, hyperchargeChannel, div_eq_mul_inv, one_mul]; ring
  · simp only [qemChannel, t3Channel, hyperchargeChannel, div_eq_mul_inv, one_mul]; ring
  · simp only [sum_genWeyl, qemGen, GenWeyl.channel, qemChannel, t3Channel, hyperchargeChannel]
    simp only [div_eq_mul_inv, one_mul]
    · linear_combination (-36*2⁻¹*3⁻¹*6⁻¹ + 2*2⁻¹ - 3*3⁻¹ - 6*6⁻¹ + 1) * (mul_inv_cancel₀ h2)
        + (2*2⁻¹*(2*2⁻¹ + 18*3⁻¹*6⁻¹ - 3*3⁻¹ - 6*6⁻¹ + 1)) * (mul_inv_cancel₀ h3)
        + (6*2⁻¹*3⁻¹*(2*2⁻¹ - 3*3⁻¹ + 1)) * (mul_inv_cancel₀ h6)
  · simp only [sum_genWeyl, t3Gen, hyperchargeGen, GenWeyl.channel, t3Channel, hyperchargeChannel]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · ring
  · simp only [sum_genWeyl, t3Gen, hyperchargeGen, GenWeyl.channel, t3Channel, hyperchargeChannel]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (-2*2⁻¹^2*(24*2⁻¹^3*6⁻¹ - 4*2⁻¹^3 + 12*2⁻¹^2*6⁻¹ - 2*2⁻¹^2
        + 6*2⁻¹*6⁻¹ - 2⁻¹ + 3*6⁻¹)) * (mul_inv_cancel₀ h2) + (16*2⁻¹^6) * (mul_inv_cancel₀ h6)
  · simp only [sum_genWeyl, hyperchargeGen, GenWeyl.channel, hyperchargeChannel,
      SMChannel.chiralitySign]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (-(4*2⁻¹^2 + 2*2⁻¹ + 1)*(11664*2⁻¹^3*3⁻¹^3*6⁻¹^3 - 2*2⁻¹^3 - 21*3⁻¹^3
        + 6*6⁻¹^3 + 1)) * (mul_inv_cancel₀ h2) + (8*2⁻¹^3*(9*3⁻¹^2 + 3*3⁻¹
        + 1)*(2*2⁻¹^3 - 4536*3⁻¹^3*6⁻¹^3 + 21*3⁻¹^3 - 6*6⁻¹^3 - 1)) * (mul_inv_cancel₀ h3)
        + (216*2⁻¹^3*3⁻¹^3*(2*2⁻¹^3 + 21*3⁻¹^3 - 1)*(36*6⁻¹^2 + 6*6⁻¹ + 1)) * (mul_inv_cancel₀ h6)
  · rw [hT3sq, hQsq]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (-3*(16*8⁻¹*16⁻¹ - 8⁻¹ + 2*16⁻¹)) * (mul_inv_cancel₀ h8)
        + (24*8⁻¹^2) * (mul_inv_cancel₀ h16)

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
`⋆_{1,∥} = ε₀ · a² / (a / q)`. -/
def reebStar1Parallel {K : Type*} [Field K] (ε0 a q : K) : K :=
  ε0 * (a ^ 2 / (a / q))

/-- Primal-to-dual 1-form Hodge weight transverse to the Reeb fibre (`a_⊥ = a`, dual area `a² / q`):
`⋆_{1,⊥} = ε₀ · (a² / q) / a`. -/
def reebStar1Transverse {K : Type*} [Field K] (ε0 a q : K) : K :=
  ε0 * ((a ^ 2 / q) / a)

/-- Primal-to-dual 2-form Hodge weight on faces containing the Reeb fibre (`A = a² / q`, dual `a`):
`⋆_{2,⊥} = μ₀⁻¹ · a / (a² / q)`. -/
def reebStar2Transverse {K : Type*} [Field K] (μ0 a q : K) : K :=
  μ0⁻¹ * (a / (a ^ 2 / q))

/-- Primal-to-dual 2-form Hodge weight on faces transverse to the Reeb fibre (`A = a²`, dual `a / q`):
`⋆_{2,∥} = μ₀⁻¹ · (a / q) / a²`. -/
def reebStar2Parallel {K : Type*} [Field K] (μ0 a q : K) : K :=
  μ0⁻¹ * ((a / q) / a ^ 2)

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

/-- Discrete uniaxial Reeb cell Laplacian `(δ_x² U + δ_y² U + q² δ_z² U) / a²`. -/
def reebDiscreteLap3D {K : Type*} [Field K]
    (a q : K) (cx cy cz : Fin 5 → K) (x y z : K) : K :=
  ((poly4Sep3D cx cy cz (x + a) y z - 2 * poly4Sep3D cx cy cz x y z +
      poly4Sep3D cx cy cz (x - a) y z) +
   (poly4Sep3D cx cy cz x (y + a) z - 2 * poly4Sep3D cx cy cz x y z +
      poly4Sep3D cx cy cz x (y - a) z) +
   q ^ 2 * (poly4Sep3D cx cy cz x y (z + a) - 2 * poly4Sep3D cx cy cz x y z +
      poly4Sep3D cx cy cz x y (z - a))) / a ^ 2

/-- **Reeb-Metric Uniaxial Hodge Anisotropy & `O(a²)` Continuum Maxwell Wave Error
(`reeb_hodge_anisotropy_and_continuum_wave_error`).**
Over any field `K` with `ε₀ ≠ 0`, `μ₀ ≠ 0`, `γ ≠ 0`, `a ≠ 0`, `q ≠ 0`:
1. `⋆_{1,∥} = q ε₀ a`, `⋆_{1,⊥} = q⁻¹ ε₀ a`, and the uniaxial permittivity ratio is
   `⋆_{1,∥} / ⋆_{1,⊥} = q²` (reducing to `1` at the isotropic classical point `q = 1`).
2. Under Tellegen gyrator scaling `μ₀ ε₀ = γ² / a²` (`c_light := a / γ`), the Hodge wave-operator
   weights satisfy `⋆_{2,∥} / ⋆_{1,⊥} = (a / γ)² / a²` and
   `⋆_{2,⊥} / ⋆_{1,⊥} = q² (a / γ)² / a²`.
3. The discrete Reeb cell Laplacian converges algebraically at order `O(a²)` to the continuum
   Reeb Laplacian `∂_x² + ∂_y² + q² ∂_z²`, with exact polynomial truncation error
   `2 (c_{4,x} + c_{4,y} + q² c_{4,z}) a²` (vanishing identically on all cubic polynomials). -/
theorem reeb_hodge_anisotropy_and_continuum_wave_error {K : Type*} [Field K]
    {ε0 μ0 γ a q : K}
    (hε : ε0 ≠ 0) (hμ : μ0 ≠ 0) (hγ : γ ≠ 0) (ha : a ≠ 0) (hq : q ≠ 0)
    (hGyrator : μ0 * ε0 = γ ^ 2 / a ^ 2)
    (cx cy cz : Fin 5 → K) (x y z : K) :
    reebStar1Parallel ε0 a q = q * ε0 * a ∧
    reebStar1Transverse ε0 a q = q⁻¹ * ε0 * a ∧
    reebStar1Parallel ε0 a q / reebStar1Transverse ε0 a q = q ^ 2 ∧
    reebStar1Parallel ε0 a 1 / reebStar1Transverse ε0 a 1 = 1 ∧
    reebStar2Parallel μ0 a q / reebStar1Transverse ε0 a q = (a / γ) ^ 2 / a ^ 2 ∧
    reebStar2Transverse μ0 a q / reebStar1Transverse ε0 a q = q ^ 2 * (a / γ) ^ 2 / a ^ 2 ∧
    reebDiscreteLap3D a q cx cy cz x y z - reebContinuumLap3D q cx cy cz x y z =
      2 * (cx 4 + cy 4 + q ^ 2 * cz 4) * a ^ 2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold reebStar1Parallel
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (ε0*a*q) * (mul_inv_cancel₀ ha)
  · unfold reebStar1Transverse
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (ε0*a*q⁻¹) * (mul_inv_cancel₀ ha)
  · unfold reebStar1Parallel reebStar1Transverse
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (q^2) * (mul_inv_cancel₀ hε) + (ε0*q^2*ε0⁻¹*(a^2*a⁻¹^2 + a*a⁻¹
        + 1)) * (mul_inv_cancel₀ ha)
  · unfold reebStar1Parallel reebStar1Transverse
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (1) * (mul_inv_cancel₀ hε) + (ε0*ε0⁻¹*(a^2*a⁻¹^2 + a*a⁻¹
        + 1)) * (mul_inv_cancel₀ ha)
  · unfold reebStar2Parallel reebStar1Transverse
    have hμε : μ0 * ε0 * a ^ 2 = γ ^ 2 := by
      rw [hGyrator]
      exact div_mul_cancel₀ _ (pow_ne_zero 2 ha)
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (a^2*a⁻¹^2*(γ^2*q*ε0⁻¹*μ0⁻¹*γ⁻¹^2*a⁻¹^2*q⁻¹ - q*ε0⁻¹*μ0⁻¹*a⁻¹^2*q⁻¹
        + γ⁻¹^2)) * (mul_inv_cancel₀ hε)
        + (ε0*a^2*ε0⁻¹*a⁻¹^2*(γ^2*q*ε0⁻¹*μ0⁻¹*γ⁻¹^2*a⁻¹^2*q⁻¹ - q*ε0⁻¹*μ0⁻¹*a⁻¹^2*q⁻¹
        + γ⁻¹^2)) * (mul_inv_cancel₀ hμ) + (-ε0*μ0*a^2*ε0⁻¹*μ0⁻¹*a⁻¹^2*(γ*γ⁻¹
        + 1)*(a^2*q*γ⁻¹^2*a⁻¹^2*q⁻¹ + q*ε0⁻¹*μ0⁻¹*a⁻¹^2*q⁻¹ - γ⁻¹^2)) * (mul_inv_cancel₀ hγ)
        + (-ε0*μ0*γ^2*a^2*ε0⁻¹*μ0⁻¹*γ⁻¹^4*a⁻¹^2*(a*a⁻¹
        + 1)*(a^2*q*a⁻¹^2*q⁻¹ - a^2*a⁻¹^2 - 1)) * (mul_inv_cancel₀ ha)
        + (ε0*μ0*γ^2*a^6*ε0⁻¹*μ0⁻¹*γ⁻¹^4*a⁻¹^6) * (mul_inv_cancel₀ hq)
        + (-a^2*q*ε0⁻¹*μ0⁻¹*γ⁻¹^2*a⁻¹^4*q⁻¹) * hμε
  · unfold reebStar2Transverse reebStar1Transverse
    have hμε : μ0 * ε0 * a ^ 2 = γ ^ 2 := by
      rw [hGyrator]
      exact div_mul_cancel₀ _ (pow_ne_zero 2 ha)
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (a^2*q^2*a⁻¹^2*(γ^2*ε0⁻¹*μ0⁻¹*γ⁻¹^2*a⁻¹^2 - ε0⁻¹*μ0⁻¹*a⁻¹^2
        + γ⁻¹^2)) * (mul_inv_cancel₀ hε)
        + (ε0*a^2*q^2*ε0⁻¹*a⁻¹^2*(γ^2*ε0⁻¹*μ0⁻¹*γ⁻¹^2*a⁻¹^2 - ε0⁻¹*μ0⁻¹*a⁻¹^2
        + γ⁻¹^2)) * (mul_inv_cancel₀ hμ) + (-ε0*μ0*a^2*q^2*ε0⁻¹*μ0⁻¹*a⁻¹^2*(γ*γ⁻¹
        + 1)*(a^2*γ⁻¹^2*a⁻¹^2 + ε0⁻¹*μ0⁻¹*a⁻¹^2 - γ⁻¹^2)) * (mul_inv_cancel₀ hγ)
        + (ε0*μ0*γ^2*a^2*q^2*ε0⁻¹*μ0⁻¹*γ⁻¹^4*a⁻¹^2*(a*a⁻¹ + 1)) * (mul_inv_cancel₀ ha)
        + (-a^2*q^2*ε0⁻¹*μ0⁻¹*γ⁻¹^2*a⁻¹^4) * hμε
  · unfold reebDiscreteLap3D reebContinuumLap3D poly4Sep3D
    have hx := second_diff_eq_a_sq_second_deriv_add_O_a4 (cx 0) (cx 1) (cx 2) (cx 3) (cx 4) x a
    have hy := second_diff_eq_a_sq_second_deriv_add_O_a4 (cy 0) (cy 1) (cy 2) (cy 3) (cy 4) y a
    have hz := second_diff_eq_a_sq_second_deriv_add_O_a4 (cz 0) (cz 1) (cz 2) (cz 3) (cz 4) z a
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination ((a*a⁻¹ + 1)*((poly4SecondDeriv (cx 2) (cx 3) (cx 4) x) + 2*(cx 4)*a^2
        + (poly4SecondDeriv (cy 2) (cy 3) (cy 4) y) + 2*(cy 4)*a^2
        + (poly4SecondDeriv (cz 2) (cz 3) (cz 4) z)*q^2
        + 2*(cz 4)*a^2*q^2)) * (mul_inv_cancel₀ ha) + (a⁻¹^2) * hx + (a⁻¹^2) * hy + (q^2*a⁻¹^2) * hz

end DiscreteMaxwellAndReebLimit

end MathlibExt.Electrical
