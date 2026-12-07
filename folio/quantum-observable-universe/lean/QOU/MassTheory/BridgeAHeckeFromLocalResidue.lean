import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.NoncommRing

/-!
# Bridge A: the Hecke quadratic needs only a local residue, not P2

Audit: `docs/audits/2026-12-07-bridge-a-hecke-from-local-residue.md`.

Bridge A (audit `2026-11-15-bridge-a2-lagrangian-kz.md`) asks for three postulates on the
`n`-body connection `∇` on `V^{⊗n}` over `Conf_n`: P1 (the base), P2 (Arnold class: constant
pair residues, including the triple-collision condition for `n ≥ 4`) and P3 (the pair residue is
`α + βP`). Given all three, `∇ = ∇_KZ` and Drinfeld–Kohno gives Jimbo's `Ř`.

The masses consume less than that. They use the Markov trace on the Hecke algebra, so what they
need from Bridge A is that the monodromy generators satisfy the **Hecke presentation**
(`HeckeMonodromy`: quadratic, braid, far commutation). This file proves the algebraic half of
the following reduction:

1. **Braid and far-commutation relations are topology.** A flat `S_n`-equivariant connection on
   `Conf_n` is a local system on `Conf_n / S_n`, whose fundamental group is `B_n`. So the
   half-monodromies `τ_i` satisfy the braid relations with no condition on the residues. (Written;
   this is Artin's presentation of `π₁(Conf_n/S_n)`, cited, not formalised here.)
2. **The quadratic is local.** Near a generic point of the diagonal `z_i = z_{i+1}`, if `∇` has
   a logarithmic pole with non-resonant residue `R`, there is a local holomorphic gauge in which
   `∇ = d + R₀ dlog(z_i − z_{i+1})` with `R₀` constant (Levelt; Deligne 1970, II.1), and it can
   be chosen equivariant for the swap. The half-monodromy is then conjugate to `P · exp(πi R₀)`.
   (Written, cited.) If `R₀ = α + βP` with `P² = 1`, then `exp(πi R₀) = a + bP` with
   `a ± b = e^{πi(α±β)}`. The theorems below take it from there: `P (a + bP)` satisfies
   `(τ − (a+b))(τ + (a−b)) = 0` (`halfMonodromy_quad`); conjugation keeps that
   (`conj_quad`); and dividing by the scalar `c = e^{πiα}` gives the Hecke quadratic with
   `q = e^{πiβ}` (`hecke_quad_of_eigen`). The integer condition `α ∈ ℤ` of the 2026-11-15 audit
   is not needed: `c` is a character of `B_n`, absorbed by the writhe normalisation.

What is **not** used: constancy of the residue along the diagonal, the triple-collision
condition (c), Reeb invariance, regularity at infinity, and Drinfeld–Kohno. Those are needed only
for the stronger statement `∇ = ∇_KZ` in a given frame, which no scored statement consumes.

What is still used: P1 (the action defines a flat equivariant connection on `Conf_n`), a
logarithmic pole at one generic point of each diagonal, and there a pair-local residue `α + βP`
with `2β ∉ ℤ ∖ {0}` (non-resonance). The eigenvalues and the conjugacy class of the residue are
then the same at every point of the diagonal (`TripleCollisionResidueConstant`), so one point is
enough.

Everything here is pure algebra over a field; no measured value enters.
-/

namespace QOU.MassTheory.BridgeAHeckeFromLocalResidue

variable {K : Type*} [Field K] {A : Type*} [Ring A] [Algebra K A]

local notation "⟪" x "⟫" => algebraMap K A x

/-- **The half-monodromy of a two-eigenvalue residue is quadratic.** If `P² = 1` and the local
exponential of the residue is `a + bP`, then `τ = P (a + bP)` satisfies
`(τ − (a + b))(τ + (a − b)) = 0`: it acts by `a + b` on the `P = 1` part and by `−(a − b)` on the
`P = −1` part. -/
theorem halfMonodromy_quad (P : A) (hP : P * P = 1) (a b : K) :
    (P * (⟪a⟫ + b • P) - ⟪a + b⟫) * (P * (⟪a⟫ + b • P) + ⟪a - b⟫) = 0 := by
  have e1 : P * (⟪a⟫ + b • P) - ⟪a + b⟫ = a • (P - 1) := by
    simp only [Algebra.algebraMap_eq_smul_one, mul_add, mul_smul_comm, mul_one, hP, add_smul,
      smul_sub]
    abel
  have e2 : P * (⟪a⟫ + b • P) + ⟪a - b⟫ = a • (P + 1) := by
    simp only [Algebra.algebraMap_eq_smul_one, mul_add, mul_smul_comm, mul_one, hP, sub_smul,
      smul_add]
    abel
  have e3 : (P - 1) * (P + 1) = 0 := by
    calc (P - 1) * (P + 1) = P * P - 1 := by noncomm_ring
      _ = 0 := by rw [hP, sub_self]
  rw [e1, e2, smul_mul_smul_comm, e3, smul_zero]

/-- **Conjugation keeps the quadratic.** The half-monodromy along a path from another base
point is a conjugate `u τ u⁻¹`; scalars are central, so the same quadratic holds. -/
theorem conj_quad (u : Aˣ) (τ : A) (c d : K) (h : (τ - ⟪c⟫) * (τ + ⟪d⟫) = 0) :
    ((u : A) * τ * ↑u⁻¹ - ⟪c⟫) * ((u : A) * τ * ↑u⁻¹ + ⟪d⟫) = 0 := by
  have hc : (u : A) * τ * ↑u⁻¹ - ⟪c⟫ = (u : A) * (τ - ⟪c⟫) * ↑u⁻¹ := by
    rw [mul_sub, sub_mul, ← Algebra.commutes, mul_assoc (⟪c⟫), Units.mul_inv, mul_one]
  have hd : (u : A) * τ * ↑u⁻¹ + ⟪d⟫ = (u : A) * (τ + ⟪d⟫) * ↑u⁻¹ := by
    rw [mul_add, add_mul, ← Algebra.commutes, mul_assoc (⟪d⟫), Units.mul_inv, mul_one]
  rw [hc, hd]
  calc (u : A) * (τ - ⟪c⟫) * ↑u⁻¹ * ((u : A) * (τ + ⟪d⟫) * ↑u⁻¹)
      = (u : A) * ((τ - ⟪c⟫) * (↑u⁻¹ * (u : A)) * (τ + ⟪d⟫)) * ↑u⁻¹ := by noncomm_ring
    _ = 0 := by rw [Units.inv_mul, mul_one, h, mul_zero, zero_mul]

/-- **Normalising by the scalar character gives the Hecke quadratic.** If `x` has eigenvalues
`c q` and `−c q⁻¹` in the sense `(x − cq)(x + cq⁻¹) = 0`, with `c ≠ 0` and `q ≠ 0`, then
`σ = c⁻¹ x` satisfies `σ² = (q − q⁻¹) σ + 1`, the shape of the field `HeckeMonodromy.quad`. -/
theorem hecke_quad_of_eigen (x : A) (c q : K) (hc : c ≠ 0) (hq : q ≠ 0)
    (h : (x - ⟪c * q⟫) * (x + ⟪c * q⁻¹⟫) = 0) :
    (c⁻¹ • x) * (c⁻¹ • x) = (q - q⁻¹) • (c⁻¹ • x) + 1 := by
  set σ := c⁻¹ • x with hσ
  have h1 : x - ⟪c * q⟫ = c • (σ - q • 1) := by
    rw [smul_sub, smul_smul, smul_smul, mul_inv_cancel₀ hc, one_smul,
      Algebra.algebraMap_eq_smul_one]
  have h2 : x + ⟪c * q⁻¹⟫ = c • (σ + q⁻¹ • 1) := by
    rw [smul_add, smul_smul, smul_smul, mul_inv_cancel₀ hc, one_smul,
      Algebra.algebraMap_eq_smul_one]
  rw [h1, h2, smul_mul_smul_comm] at h
  have h3 : (σ - q • 1) * (σ + q⁻¹ • 1) = 0 := by
    have := congrArg (fun y : A => (c * c)⁻¹ • y) h
    simpa only [smul_smul, inv_mul_cancel₀ (mul_ne_zero hc hc), one_smul, smul_zero] using this
  have h4 : (σ - q • 1) * (σ + q⁻¹ • 1) = σ * σ + q⁻¹ • σ - q • σ - (1 : A) := by
    simp only [sub_mul, mul_add, mul_smul_comm, smul_mul_assoc, mul_one, one_mul, smul_sub,
      smul_smul, inv_mul_cancel₀ hq, one_smul]
    abel
  rw [h4] at h3
  rw [sub_smul]
  have h5 : σ * σ - ((q • σ - q⁻¹ • σ) + 1) = 0 := by
    rw [← h3]
    abel
  exact sub_eq_zero.mp h5

end QOU.MassTheory.BridgeAHeckeFromLocalResidue
