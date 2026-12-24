import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Tactic

/-!
# QOU.BraidKnot.Chi21GarsideZero

**The α₃-break structural prune.**

This file *derives* — from the explicit `2`-dimensional Hoefsmit seminormal
representation of the two braid generators — the fact that the
`(2,1)` Hecke character of the Garside (half-twist) element
`σ₁σ₂σ₁ ∈ B₃` vanishes:

  `χ^{(2,1)}(σ₁σ₂σ₁) = tr ρ_{(2,1)}(σ₁σ₂σ₁) = 0`.

Contrast with
[`ChiLambdaW0SignWeighting.lean`](ChiLambdaW0SignWeighting.lean),
which records `χ_{(2,1)}(w₀) = 0` as a *constant* imported from `S₃`
character theory.  Here the value is obtained by forming the concrete
seminormal endomorphisms `ρ_{(2,1)}(σ₁)`, `ρ_{(2,1)}(σ₂)` over any
commutative ring `[CommRing R]` with unit axial-distance denominators,
composing to get `ρ_{(2,1)}(σ₁σ₂σ₁)`, and computing its trace.

## The `(2,1)` seminormal representation of `H₃(q)`

The irrep `(2,1) ⊢ 3` is `2`-dimensional, with basis the two standard
Young tableaux of shape `(2,1)`:

    t₁ = 1 2 / 3 ,   t₂ = 1 3 / 2 .

Contents `c = col − row`:  cell `(1,1)↦0`, `(1,2)↦1`, `(2,1)↦−1`.
The Hoefsmit seminormal form
([`mass-theory/hoefsmit-seminormal-form.md`](../../../mass-theory/hoefsmit-seminormal-form.md),
\[hoefsmit1974\], \[wenzl1988\]) sets, for a generator `σ_i` and tableau
`s` with axial distance `ρ = c(s,i+1) − c(s,i)`,

    ρ_λ(σ_i)_{s,s}  = a_ρ := (q − q⁻¹) / (1 − q^{−2ρ}),
    ρ_λ(σ_i)_{s,sᵢ} = b   := √(a_ρ · a_{−ρ} + 1)   (when sᵢ is standard),
    ρ_λ(σ_i)_{s,s'} = 0    otherwise.

* `σ₁` (swap entries `1,2`) is **diagonal** on `{t₁,t₂}`:
  on `t₁` the distance is `c(2)−c(1)=1−0=1`, on `t₂` it is
  `c(2)−c(1)=−1−0=−1`, and neither swap is standard.  Hence
  `ρ(σ₁) = diag(a₁, a₋₁)`.
* `σ₂` (swap entries `2,3`) mixes `t₁ ↔ t₂`:
  on `t₁` the distance is `c(3)−c(2)=−1−1=−2`, on `t₂` it is
  `c(3)−c(2)=1−(−1)=2`; the swap `t₁ ↔ t₂` **is** standard.

The off-diagonal entry `b` is carried as a **free parameter** — it
never enters the trace of `ρ(σ₁)·ρ(σ₂)·ρ(σ₁)`, so the vanishing is
independent of the seminormal square root:

    tr(D · M · D) = a₁²·a₋₂ + a₋₁²·a₂ .

With `s := q²`, `a₁²·a₋₂ = −s²/((s−1)³(s+1)) = −a₋₁²·a₂`, so the two
summands cancel identically over any commutative ring.

-- Ref: [hoefsmit1974] P.N. Hoefsmit, "Representations of Hecke algebras
     of finite groups with BN-pairs of classical type", PhD thesis, 1974.
-- Ref: [wenzl1988] https://doi.org/10.1007/BF01404457
-- Ref: [leitner2026] mass-theory/hoefsmit-seminormal-form.md (prop:hoefsmit-seminormal-form);
     probe computations/probes/probe_9b_alphak_structure.py
-/

namespace QOU.BraidKnot

variable {R : Type*} [CommRing R]

/-- The Hoefsmit seminormal diagonal entries `a_ρ = (q − q⁻¹)/(1 − q^{−2ρ})`
    over `[CommRing R]`, expressed via units `(q d2 d4 : Rˣ)` with
    `(d2 : R) = 1 − q²` and `(d4 : R) = 1 − q⁴` (since
    `1 − q⁻² = −(1 − q²)·q⁻²` and `1 − q⁻⁴ = −(1 − q⁴)·q⁻⁴`). -/
def a1 (q d2 : Rˣ) : R := -((q : R) - (↑q⁻¹ : R)) * (q : R) ^ 2 * (↑d2⁻¹ : R)   -- ρ = 1
def aNeg1 (q d2 : Rˣ) : R := ((q : R) - (↑q⁻¹ : R)) * (↑d2⁻¹ : R)                -- ρ = −1
def a2 (q d4 : Rˣ) : R := -((q : R) - (↑q⁻¹ : R)) * (q : R) ^ 4 * (↑d4⁻¹ : R)   -- ρ = 2
def aNeg2 (q d4 : Rˣ) : R := ((q : R) - (↑q⁻¹ : R)) * (↑d4⁻¹ : R)                -- ρ = −2

/-- Defining denominator relation for `a₁`: `a₁ · (1 − q⁻²) = q − q⁻¹`. -/
theorem a1_mul_denom (q d2 : Rˣ) (hd2 : (d2 : R) = 1 - (q : R) ^ 2) :
    a1 q d2 * (1 - (↑q⁻¹ : R) ^ 2) = (q : R) - (↑q⁻¹ : R) := by
  unfold a1
  have h1 : (1 : R) - (↑q⁻¹ : R) ^ 2 = -(d2 : R) * (↑q⁻¹ : R) ^ 2 + (1 - (q : R) ^ 2 * (↑q⁻¹ : R) ^ 2) := by
    rw [hd2]; ring
  have hq2 : (q : R) ^ 2 * (↑q⁻¹ : R) ^ 2 = 1 := by
    calc (q : R) ^ 2 * (↑q⁻¹ : R) ^ 2 = ((q : R) * (↑q⁻¹ : R)) ^ 2 := by ring
      _ = 1 := by rw [q.mul_inv, one_pow]
  rw [h1, hq2, sub_self, add_zero]
  calc -((q : R) - (↑q⁻¹ : R)) * (q : R) ^ 2 * (↑d2⁻¹ : R) * (-(d2 : R) * (↑q⁻¹ : R) ^ 2)
      = ((q : R) - (↑q⁻¹ : R)) * ((q : R) ^ 2 * (↑q⁻¹ : R) ^ 2) * ((d2 : R) * (↑d2⁻¹ : R)) := by ring
    _ = (q : R) - (↑q⁻¹ : R) := by rw [hq2, d2.mul_inv, mul_one, mul_one]

/-- Defining denominator relation for `a₋₁`: `a₋₁ · (1 − q²) = q − q⁻¹`. -/
theorem aNeg1_mul_denom (q d2 : Rˣ) (hd2 : (d2 : R) = 1 - (q : R) ^ 2) :
    aNeg1 q d2 * (1 - (q : R) ^ 2) = (q : R) - (↑q⁻¹ : R) := by
  unfold aNeg1
  rw [← hd2, mul_assoc, d2.inv_mul, mul_one]

/-- Defining denominator relation for `a₂`: `a₂ · (1 − q⁻⁴) = q − q⁻¹`. -/
theorem a2_mul_denom (q d4 : Rˣ) (hd4 : (d4 : R) = 1 - (q : R) ^ 4) :
    a2 q d4 * (1 - (↑q⁻¹ : R) ^ 4) = (q : R) - (↑q⁻¹ : R) := by
  unfold a2
  have h1 : (1 : R) - (↑q⁻¹ : R) ^ 4 = -(d4 : R) * (↑q⁻¹ : R) ^ 4 + (1 - (q : R) ^ 4 * (↑q⁻¹ : R) ^ 4) := by
    rw [hd4]; ring
  have hq4 : (q : R) ^ 4 * (↑q⁻¹ : R) ^ 4 = 1 := by
    calc (q : R) ^ 4 * (↑q⁻¹ : R) ^ 4 = ((q : R) * (↑q⁻¹ : R)) ^ 4 := by ring
      _ = 1 := by rw [q.mul_inv, one_pow]
  rw [h1, hq4, sub_self, add_zero]
  calc -((q : R) - (↑q⁻¹ : R)) * (q : R) ^ 4 * (↑d4⁻¹ : R) * (-(d4 : R) * (↑q⁻¹ : R) ^ 4)
      = ((q : R) - (↑q⁻¹ : R)) * ((q : R) ^ 4 * (↑q⁻¹ : R) ^ 4) * ((d4 : R) * (↑d4⁻¹ : R)) := by ring
    _ = (q : R) - (↑q⁻¹ : R) := by rw [hq4, d4.mul_inv, mul_one, mul_one]

/-- Defining denominator relation for `a₋₂`: `a₋₂ · (1 − q⁴) = q − q⁻¹`. -/
theorem aNeg2_mul_denom (q d4 : Rˣ) (hd4 : (d4 : R) = 1 - (q : R) ^ 4) :
    aNeg2 q d4 * (1 - (q : R) ^ 4) = (q : R) - (↑q⁻¹ : R) := by
  unfold aNeg2
  rw [← hd4, mul_assoc, d4.inv_mul, mul_one]

/-- `ρ_{(2,1)}(σ₁)` — diagonal endomorphism on the standard-tableau basis `{t₁, t₂}`. -/
def rhoSigma1 (q d2 : Rˣ) : Module.End R (Fin 2 → R) where
  toFun v
    | 0 => a1 q d2 * v 0
    | 1 => aNeg1 q d2 * v 1
  map_add' u v := by ext i; fin_cases i <;> simp [mul_add]
  map_smul' c v := by ext i; fin_cases i <;> simp [mul_left_comm]

/-- `ρ_{(2,1)}(σ₂)` — the `t₁ ↔ t₂` mixing endomorphism; `b` is the
    (undetermined) seminormal off-diagonal amplitude. -/
def rhoSigma2 (q d4 : Rˣ) (b : R) : Module.End R (Fin 2 → R) where
  toFun v
    | 0 => aNeg2 q d4 * v 0 + b * v 1
    | 1 => b * v 0 + a2 q d4 * v 1
  map_add' u v := by ext i; fin_cases i <;> simp <;> ring
  map_smul' c v := by ext i; fin_cases i <;> simp <;> ring

/-- `ρ_{(2,1)}(σ₁σ₂σ₁)`, the seminormal representation of the Garside
    (half-twist) element `Δ = σ₁σ₂σ₁ ∈ B₃`, evaluated in the `(2,1)` block. -/
def rhoGarside (q d2 d4 : Rˣ) (b : R) : Module.End R (Fin 2 → R) :=
  rhoSigma1 q d2 * rhoSigma2 q d4 b * rhoSigma1 q d2

/-- Trace of an endomorphism on the rank-2 free module `Fin 2 → R`. -/
def endTrace2 (f : Module.End R (Fin 2 → R)) : R :=
  f (fun | 0 => 1 | 1 => 0) 0 + f (fun | 0 => 0 | 1 => 1) 1

/-- **α₃-break structural prune.**  The `(2,1)` Hecke character of the
    Garside half-twist `σ₁σ₂σ₁` vanishes over any commutative ring,
    derived from the explicit `2`-dimensional Hoefsmit seminormal
    endomorphisms:

      `χ^{(2,1)}(σ₁σ₂σ₁) = tr ρ_{(2,1)}(σ₁σ₂σ₁) = a₁²·a₋₂ + a₋₁²·a₂ = 0`.

    The off-diagonal seminormal amplitude `b` is arbitrary — it does not
    enter the trace. -/
-- Ref: [leitner2026] mass-theory/hoefsmit-seminormal-form.md; probe probe_9b_alphak_structure.py
theorem chi21_garside_zero (q d2 d4 : Rˣ) (b : R) :
    endTrace2 (rhoGarside q d2 d4 b) = 0 := by
  have htr : endTrace2 (rhoGarside q d2 d4 b)
      = a1 q d2 ^ 2 * aNeg2 q d4 + aNeg1 q d2 ^ 2 * a2 q d4 := by
    simp [endTrace2, rhoGarside, rhoSigma1, rhoSigma2, Module.End.mul_apply]
    ring
  rw [htr, a1, aNeg1, a2, aNeg2]
  ring

end QOU.BraidKnot
