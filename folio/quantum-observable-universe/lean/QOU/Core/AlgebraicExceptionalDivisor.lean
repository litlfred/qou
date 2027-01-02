/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Ring.Units
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Algebraic Exceptional Divisor over an Arbitrary Commutative Ring

Pure `[CommRing R]` formalization backing `def:exceptional-divisor` (`\mathcal{S}_V := \mathbb{P}(V)
= \operatorname{Proj}\operatorname{Sym}_R(V^\vee) \cong \mathbb{P}^1_R` for a rank-2 free module
`V`, together with its Killing null conic, Segre quadric cone, and Podleś quantum projective line
`\mathcal{O}_q(\mathbb{P}^1_R) = \mathcal{O}_q(\mathrm{SL}_{2,R})^{R^\times}`):

1. **Veronese & Killing null conic (`veronese_on_conic`, `chevalley_on_killing_null_conic`,
   `nilpotent_square_zero`):** Over every commutative ring `R`, the Veronese map
   `(u, v) ↦ (u², u·v, v²)` satisfies `x₀·x₂ - x₁² = 0` and scales homogeneously of degree `2`,
   and the `2 × 2` nilpotent matrix `N(u, v)` is traceless, determinant-zero, and square-zero.
   In Chevalley/Killing coordinates `(h, e, f) = (2uv, u², -v²)`, it lies on the Killing null
   conic `h² + 4ef = 0` (which identifies with the Veronese conic when `2` is invertible in `R`;
   when `2 = 0`, `h = 2uv` vanishes and the Chevalley map is not an embedding).
2. **Segre quadric cone (`segre_det_zero`, `segre_bihomog`):** The Segre map
   `((u₁, v₁), (u₂, v₂)) ↦ (u₁u₂, u₁v₂, v₁u₂, v₁v₂)` satisfies `ad - bc = 0` identically over
   `[CommRing R]` and scales bihomogeneously of bidegree `(1, 1)`.
3. **Diagonal torus (`Rˣ`) invariance & quantum projective line (`torusAct_xMinus`,
   `torusAct_xPlus`, `torusAct_z0`, `torusAct_z1`, `torusAct_qDet`, `podles_quadric_rel`):**
   Over any `[CommRing R]`, `q : Rˣ`, and associative `R`-algebra `A`, the Podleś quantum
   projective line `\mathcal{O}_q(\mathbb{P}^1_R) = \mathcal{O}_q(\mathrm{SL}_{2,R})^{R^\times}`
   is a `q`-deformation of the coordinate algebra of `\mathbb{P}^1_R` (reducing to the
   commutative classical algebra at `q = 1`). Under the diagonal `Rˣ`-action with weights
   `(u, u⁻¹)` on `(α, δ)` and `(u, u⁻¹)` on `(β, γ)`, the weight-0 generators `x₋ = αγ`,
   `x₊ = βδ`, `z₀ = αδ`, `z₁ = βγ` and the quantum determinant `det_q = αδ - q·βγ` are strictly
   `Rˣ`-invariant. Under the `\mathcal{O}_q(\mathrm{SL}_{2,R})` relations, they satisfy the exact
   Podleś quantum projective line relations `x₋·z₁ = q²·z₁·x₋`, `z₁·x₊ = q²·x₊·z₁`, and
   `x₋·x₊ = q²·z₁·(1 + q·z₁)`.
-/

set_option autoImplicit false

namespace QOU.Core.AlgebraicExceptionalDivisor

section VeroneseAndKilling

variable {R : Type*} [CommRing R]

/-- The degree-2 Veronese map `V → Sym²(V)` in coordinates `(u, v) ↦ (u², uv, v²)`. -/
def veronese (u v : R) : R × R × R :=
  (u ^ 2, u * v, v ^ 2)

/-- The Veronese image lies on the quadratic conic `x₀·x₂ - x₁² = 0` over any commutative ring. -/
theorem veronese_on_conic (u v : R) :
    (veronese u v).1 * (veronese u v).2.2 - (veronese u v).2.1 ^ 2 = 0 := by
  unfold veronese
  ring

/-- The Veronese map scales homogeneously of degree `2` under `(u, v) ↦ (λu, λv)`. -/
theorem veronese_homog (lam u v : R) :
    veronese (lam * u) (lam * v) =
      (lam ^ 2 * (veronese u v).1, lam ^ 2 * (veronese u v).2.1, lam ^ 2 * (veronese u v).2.2) := by
  unfold veronese
  refine Prod.ext (by ring) (Prod.ext (by ring) (by ring))

/-- Chevalley/Killing coordinates `(h, e, f) = (2uv, u², -v²)` on `Ad(V) = sl₂(R)`.
Identifies with the Veronese conic when `2` is invertible in `R` (collapses `h = 0` when `2 = 0`). -/
def chevalleyFromSpinor (u v : R) : R × R × R :=
  (2 * u * v, u ^ 2, -(v ^ 2))

/-- The `sl₂` Killing quadratic form `h² + 4ef` (up to an overall constant factor). -/
def killingForm (h e f : R) : R :=
  h ^ 2 + 4 * e * f

/-- The spinor-to-Chevalley map lands on the Killing null conic `h² + 4ef = 0`. -/
theorem chevalley_on_killing_null_conic (u v : R) :
    killingForm (chevalleyFromSpinor u v).1 (chevalleyFromSpinor u v).2.1
      (chevalleyFromSpinor u v).2.2 = 0 := by
  unfold chevalleyFromSpinor killingForm
  ring

/-- The spinor-to-Chevalley map scales homogeneously of degree `2`. -/
theorem chevalley_homog (lam u v : R) :
    chevalleyFromSpinor (lam * u) (lam * v) =
      (lam ^ 2 * (chevalleyFromSpinor u v).1,
       lam ^ 2 * (chevalleyFromSpinor u v).2.1,
       lam ^ 2 * (chevalleyFromSpinor u v).2.2) := by
  unfold chevalleyFromSpinor
  refine Prod.ext (by ring) (Prod.ext (by ring) (by ring))

/-- The trace-zero, determinant-zero `2 × 2` nilpotent endomorphism `N(u, v)` attached to `(u, v)`. -/
structure NilpotentEnd2 (R : Type*) where
  /-- Upper-left entry `uv`. -/
  a11 : R
  /-- Upper-right entry `u²`. -/
  a12 : R
  /-- Lower-left entry `-v²`. -/
  a21 : R
  /-- Lower-right entry `-uv`. -/
  a22 : R

/-- Construct the nilpotent matrix `N(u, v) = [[uv, u²], [-v², -uv]]` from spinor `(u, v)`. -/
def nilpotentFromSpinor (u v : R) : NilpotentEnd2 R :=
  ⟨u * v, u ^ 2, -(v ^ 2), -(u * v)⟩

/-- `N(u, v)` is traceless: `tr(N(u, v)) = 0`. -/
theorem nilpotent_trace_zero (u v : R) :
    (nilpotentFromSpinor u v).a11 + (nilpotentFromSpinor u v).a22 = 0 := by
  unfold nilpotentFromSpinor
  ring

/-- `N(u, v)` has determinant zero: `det(N(u, v)) = 0`. -/
theorem nilpotent_det_zero (u v : R) :
    (nilpotentFromSpinor u v).a11 * (nilpotentFromSpinor u v).a22 -
      (nilpotentFromSpinor u v).a12 * (nilpotentFromSpinor u v).a21 = 0 := by
  unfold nilpotentFromSpinor
  ring

/-- `N(u, v)` squares to zero in all four matrix entries over any commutative ring. -/
theorem nilpotent_square_zero (u v : R) :
    let m := nilpotentFromSpinor u v
    m.a11 * m.a11 + m.a12 * m.a21 = 0 ∧
    m.a11 * m.a12 + m.a12 * m.a22 = 0 ∧
    m.a21 * m.a11 + m.a22 * m.a21 = 0 ∧
    m.a21 * m.a12 + m.a22 * m.a22 = 0 := by
  dsimp [nilpotentFromSpinor]
  exact ⟨by ring, by ring, by ring, by ring⟩

end VeroneseAndKilling

section SegreQuadric

variable {R : Type*} [CommRing R]

/-- The Segre map `((u₁, v₁), (u₂, v₂)) ↦ (u₁u₂, u₁v₂, v₁u₂, v₁v₂)` into `2 × 2` matrices. -/
def segre (u₁ v₁ u₂ v₂ : R) : R × R × R × R :=
  (u₁ * u₂, u₁ * v₂, v₁ * u₂, v₁ * v₂)

/-- The Segre image lies on the determinant-zero quadric cone `ad - bc = 0`. -/
theorem segre_det_zero (u₁ v₁ u₂ v₂ : R) :
    let s := segre u₁ v₁ u₂ v₂
    s.1 * s.2.2.2 - s.2.1 * s.2.2.1 = 0 := by
  dsimp [segre]
  ring

/-- The Segre map is bihomogeneous of bidegree `(1, 1)`. -/
theorem segre_bihomog (l₁ l₂ u₁ v₁ u₂ v₂ : R) :
    segre (l₁ * u₁) (l₁ * v₁) (l₂ * u₂) (l₂ * v₂) =
      ((l₁ * l₂) * (segre u₁ v₁ u₂ v₂).1,
       (l₁ * l₂) * (segre u₁ v₁ u₂ v₂).2.1,
       (l₁ * l₂) * (segre u₁ v₁ u₂ v₂).2.2.1,
       (l₁ * l₂) * (segre u₁ v₁ u₂ v₂).2.2.2) := by
  unfold segre
  refine Prod.ext (by ring) (Prod.ext (by ring) (Prod.ext (by ring) (by ring)))

end SegreQuadric

section QuantumProjectiveLine

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- Generator quadruple `(α, β, γ, δ)` in an associative `R`-algebra `A` representing
`O_q(SL_{2,R})`. -/
structure SL2Generators (A : Type*) where
  /-- Matrix entry `α`. -/
  alpha : A
  /-- Matrix entry `β`. -/
  beta : A
  /-- Matrix entry `γ`. -/
  gamma : A
  /-- Matrix entry `δ`. -/
  delta : A

/-- Diagonal `Rˣ`-torus action assigning character weights `(u, u⁻¹)` to `(α, δ)` and
`(u, u⁻¹)` to `(β, γ)`. -/
def torusAct (u : Rˣ) (g : SL2Generators A) : SL2Generators A :=
  { alpha := (u : R) • g.alpha
    beta := (u : R) • g.beta
    gamma := ((u⁻¹ : Rˣ) : R) • g.gamma
    delta := ((u⁻¹ : Rˣ) : R) • g.delta }

/-- Weight-0 generator `x₋ = α·γ` of `O_q(P¹_R) = O_q(SL_{2,R})^{Rˣ}`. -/
def xMinus (g : SL2Generators A) : A := g.alpha * g.gamma

/-- Weight-0 generator `x₊ = β·δ` of `O_q(P¹_R) = O_q(SL_{2,R})^{Rˣ}`. -/
def xPlus (g : SL2Generators A) : A := g.beta * g.delta

/-- Weight-0 generator `z₀ = α·δ` of `O_q(P¹_R) = O_q(SL_{2,R})^{Rˣ}`. -/
def z0 (g : SL2Generators A) : A := g.alpha * g.delta

/-- Weight-0 generator `z₁ = β·γ` of `O_q(P¹_R) = O_q(SL_{2,R})^{Rˣ}`. -/
def z1 (g : SL2Generators A) : A := g.beta * g.gamma

/-- The quantum determinant `det_q = α·δ - q·(β·γ)` for `q ∈ Rˣ`. -/
def qDet (q : Rˣ) (g : SL2Generators A) : A :=
  z0 g - (q : R) • z1 g

/-- `x₋ = α·γ` is strictly invariant under the diagonal `Rˣ`-torus action. -/
theorem torusAct_xMinus (u : Rˣ) (g : SL2Generators A) :
    xMinus (torusAct u g) = xMinus g := by
  simp only [xMinus, torusAct, Algebra.smul_mul_assoc, Algebra.mul_smul_comm, smul_smul,
    Units.inv_mul, one_smul]

/-- `x₊ = β·δ` is strictly invariant under the diagonal `Rˣ`-torus action. -/
theorem torusAct_xPlus (u : Rˣ) (g : SL2Generators A) :
    xPlus (torusAct u g) = xPlus g := by
  simp only [xPlus, torusAct, Algebra.smul_mul_assoc, Algebra.mul_smul_comm, smul_smul,
    Units.inv_mul, one_smul]

/-- `z₀ = α·δ` is strictly invariant under the diagonal `Rˣ`-torus action. -/
theorem torusAct_z0 (u : Rˣ) (g : SL2Generators A) :
    z0 (torusAct u g) = z0 g := by
  simp only [z0, torusAct, Algebra.smul_mul_assoc, Algebra.mul_smul_comm, smul_smul,
    Units.inv_mul, one_smul]

/-- `z₁ = β·γ` is strictly invariant under the diagonal `Rˣ`-torus action. -/
theorem torusAct_z1 (u : Rˣ) (g : SL2Generators A) :
    z1 (torusAct u g) = z1 g := by
  simp only [z1, torusAct, Algebra.smul_mul_assoc, Algebra.mul_smul_comm, smul_smul,
    Units.inv_mul, one_smul]

/-- The quantum determinant `det_q = α·δ - q·(β·γ)` is strictly invariant under `Rˣ`. -/
theorem torusAct_qDet (q u : Rˣ) (g : SL2Generators A) :
    qDet q (torusAct u g) = qDet q g := by
  simp only [qDet, torusAct_z0, torusAct_z1]

/-- The diagonal torus action is a group action: `(u·v)` acts as `u` after `v`. -/
theorem torusAct_mul (u v : Rˣ) (g : SL2Generators A) :
    torusAct (u * v) g = torusAct u (torusAct v g) := by
  cases g with
  | mk a b c d =>
    simp only [torusAct, smul_smul, mul_inv_rev, Units.val_mul, mul_comm ((v⁻¹ : Rˣ) : R)]

/-- The defining `O_q(SL_{2,R})` relations on a generator quadruple `(α, β, γ, δ)` in `A`. -/
structure QuantumSL2Rel (q : Rˣ) (g : SL2Generators A) : Prop where
  /-- `αβ = q·βα`. -/
  ab : g.alpha * g.beta = (q : R) • (g.beta * g.alpha)
  /-- `αγ = q·γα`. -/
  ac : g.alpha * g.gamma = (q : R) • (g.gamma * g.alpha)
  /-- `βδ = q·δβ`. -/
  bd : g.beta * g.delta = (q : R) • (g.delta * g.beta)
  /-- `γδ = q·δγ`. -/
  cd : g.gamma * g.delta = (q : R) • (g.delta * g.gamma)
  /-- `βγ = γβ`. -/
  bc : g.beta * g.gamma = g.gamma * g.beta
  /-- `αδ - q·βγ = 1`. -/
  det : qDet q g = 1

/-- In `O_q(P¹_R)`, `x₋·z₁ = q²·(z₁·x₋)`. -/
theorem podles_xMinus_z1 (q : Rˣ) (g : SL2Generators A) (h : QuantumSL2Rel q g) :
    xMinus g * z1 g = ((q : R) ^ 2) • (z1 g * xMinus g) := by
  unfold xMinus z1
  calc
    (g.alpha * g.gamma) * (g.beta * g.gamma)
        = g.alpha * (g.gamma * g.beta) * g.gamma := by simp only [mul_assoc]
    _   = g.alpha * (g.beta * g.gamma) * g.gamma := by rw [← h.bc]
    _   = (g.alpha * g.beta) * (g.gamma * g.gamma) := by simp only [mul_assoc]
    _   = ((q : R) • (g.beta * g.alpha)) * (g.gamma * g.gamma) := by rw [h.ab]
    _   = (q : R) • (g.beta * (g.alpha * g.gamma) * g.gamma) := by
            simp only [Algebra.smul_mul_assoc, mul_assoc]
    _   = (q : R) • (g.beta * ((q : R) • (g.gamma * g.alpha)) * g.gamma) := by rw [h.ac]
    _   = ((q : R) ^ 2) • ((g.beta * g.gamma) * (g.alpha * g.gamma)) := by
            simp only [Algebra.mul_smul_comm, Algebra.smul_mul_assoc, smul_smul, pow_two, mul_assoc]

/-- In `O_q(P¹_R)`, `z₁·x₊ = q²·(x₊·z₁)`. -/
theorem podles_z1_xPlus (q : Rˣ) (g : SL2Generators A) (h : QuantumSL2Rel q g) :
    z1 g * xPlus g = ((q : R) ^ 2) • (xPlus g * z1 g) := by
  unfold xPlus z1
  calc
    (g.beta * g.gamma) * (g.beta * g.delta)
        = g.beta * (g.gamma * g.beta) * g.delta := by simp only [mul_assoc]
    _   = g.beta * (g.beta * g.gamma) * g.delta := by rw [← h.bc]
    _   = g.beta * g.beta * (g.gamma * g.delta) := by simp only [mul_assoc]
    _   = g.beta * g.beta * ((q : R) • (g.delta * g.gamma)) := by rw [h.cd]
    _   = (q : R) • (g.beta * (g.beta * g.delta) * g.gamma) := by
            simp only [Algebra.mul_smul_comm, mul_assoc]
    _   = (q : R) • (g.beta * ((q : R) • (g.delta * g.beta)) * g.gamma) := by rw [h.bd]
    _   = ((q : R) ^ 2) • ((g.beta * g.delta) * (g.beta * g.gamma)) := by
            simp only [Algebra.mul_smul_comm, Algebra.smul_mul_assoc, smul_smul, pow_two, mul_assoc]

/-- In `O_q(P¹_R)`, `x₋·x₊ = q²·(z₁·(1 + q·z₁))` (the Podleś quantum projective line relation). -/
theorem podles_quadric_rel (q : Rˣ) (g : SL2Generators A) (h : QuantumSL2Rel q g) :
    xMinus g * xPlus g = ((q : R) ^ 2) • (z1 g * (1 + (q : R) • z1 g)) := by
  have hz0 : z0 g = 1 + (q : R) • z1 g := by
    have hd : z0 g - (q : R) • z1 g = 1 := h.det
    exact eq_add_of_sub_eq hd
  rw [← hz0]
  unfold xMinus xPlus z1 z0
  calc
    (g.alpha * g.gamma) * (g.beta * g.delta)
        = g.alpha * (g.gamma * g.beta) * g.delta := by simp only [mul_assoc]
    _   = g.alpha * (g.beta * g.gamma) * g.delta := by rw [← h.bc]
    _   = (g.alpha * g.beta) * (g.gamma * g.delta) := by simp only [mul_assoc]
    _   = ((q : R) • (g.beta * g.alpha)) * (g.gamma * g.delta) := by rw [h.ab]
    _   = (q : R) • (g.beta * (g.alpha * g.gamma) * g.delta) := by
            simp only [Algebra.smul_mul_assoc, mul_assoc]
    _   = (q : R) • (g.beta * ((q : R) • (g.gamma * g.alpha)) * g.delta) := by rw [h.ac]
    _   = ((q : R) ^ 2) • ((g.beta * g.gamma) * (g.alpha * g.delta)) := by
            simp only [Algebra.mul_smul_comm, Algebra.smul_mul_assoc, smul_smul, pow_two, mul_assoc]

/-- Combined packaging of all `[CommRing R]` algebraic exceptional-divisor invariants for
`def:exceptional-divisor`: Veronese conic, Killing null conic, Segre quadric cone, and diagonal
`Rˣ`-invariance of the quantum projective line generators. -/
theorem algebraic_exceptional_divisor_invariants
    (u v u₁ v₁ u₂ v₂ : R) (q t : Rˣ) (g : SL2Generators A) :
    ((veronese u v).1 * (veronese u v).2.2 - (veronese u v).2.1 ^ 2 = 0) ∧
    (killingForm (chevalleyFromSpinor u v).1 (chevalleyFromSpinor u v).2.1
      (chevalleyFromSpinor u v).2.2 = 0) ∧
    ((segre u₁ v₁ u₂ v₂).1 * (segre u₁ v₁ u₂ v₂).2.2.2 -
      (segre u₁ v₁ u₂ v₂).2.1 * (segre u₁ v₁ u₂ v₂).2.2.1 = 0) ∧
    (xMinus (torusAct t g) = xMinus g ∧
     xPlus (torusAct t g) = xPlus g ∧
     z0 (torusAct t g) = z0 g ∧
     z1 (torusAct t g) = z1 g ∧
     qDet q (torusAct t g) = qDet q g) :=
  ⟨veronese_on_conic u v,
   chevalley_on_killing_null_conic u v,
   segre_det_zero u₁ v₁ u₂ v₂,
   ⟨torusAct_xMinus t g, torusAct_xPlus t g, torusAct_z0 t g, torusAct_z1 t g,
    torusAct_qDet q t g⟩⟩

end QuantumProjectiveLine

end QOU.Core.AlgebraicExceptionalDivisor
