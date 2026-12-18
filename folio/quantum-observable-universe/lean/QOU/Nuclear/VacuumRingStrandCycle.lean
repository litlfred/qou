/-
Copyright (c) 2026 QOU authors. Released under CC BY 4.0.

# Strand tree versus strand cycle in the vacuum ring, smallest case (three strands)

Bonds are Temperley–Lieb cup–caps `e = q − σ` (owner ruling 2026-12-07), so the braid generator
is `σ₁ = q − e₁` and its inverse is `σ₁⁻¹ = q⁻¹ − e₁`. We work in any `R`-algebra `A` that carries
two cup–caps `e₀, e₁` with the Temperley–Lieb relations used below, loop value `d = q + q⁻¹`
[Goodman–de la Harpe–Jones, *Coxeter graphs and towers of algebras*, §2.8; Jones 1983].

We prove, ring-first and basis-free:

* `σ₁ σ₁⁻¹ = 1` from `e₁² = d e₁` and `q q⁻¹ = 1`;
* the strand **cycle** `e₀ e₁ (σ₁ e₀ σ₁⁻¹)` reduces to `q⁻¹ e₀ e₁ − q⁻² e₀`, and its mirror
  `e₀ e₁ (σ₁⁻¹ e₀ σ₁)` to `q e₀ e₁ − q² e₀`;
* for any additive, `R`-homogeneous trace `τ` with the Markov property `τ(e₀) = d τ(e₀ e₁)`, the cycle has
  `τ = −q⁻³ τ(e₀ e₁)` and the mirror `τ = −q³ τ(e₀ e₁)`, where `e₀ e₁` is the strand **tree**.

So closing the cycle adds no factor `d⁻¹`; it multiplies the tree by `−q^{∓3}`. This is the
`n = 3` case of the nine-strand probe
`computations/probes/port_cap_channel_weighted/tl_strand_graph_test.py`. It is a finite check,
not the general rule for strand graphs, which stays open.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace QOU.Nuclear.VacuumRingStrandCycle

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
variable (q qi : R) (e₀ e₁ : A)

/-- Loop value `d = [2]_q`. -/
def loopD : R := q + qi

/-- `σ₁ = q − e₁`. -/
def sig : A := q • (1 : A) - e₁

/-- `σ₁⁻¹ = q⁻¹ − e₁`. -/
def sigInv : A := qi • (1 : A) - e₁

theorem sig_mul_sigInv (hq : q * qi = 1) (h1 : e₁ * e₁ = loopD q qi • e₁) :
    sig q e₁ * sigInv qi e₁ = 1 := by
  simp only [sig, sigInv, sub_mul, mul_sub, one_mul, mul_one,
    smul_mul_assoc, mul_smul_comm, h1, loopD, add_smul]
  rw [smul_sub, smul_smul, mul_comm qi q, hq, one_smul]
  abel

/-- `e₁ σ₁ = −q⁻¹ e₁`. -/
theorem e1_sig (h1 : e₁ * e₁ = loopD q qi • e₁) :
    e₁ * sig q e₁ = -(qi • e₁) := by
  simp only [sig, mul_sub, mul_smul_comm, mul_one, h1, loopD, add_smul]
  abel

/-- `e₁ σ₁⁻¹ = −q e₁`. -/
theorem e1_sigInv (h1 : e₁ * e₁ = loopD q qi • e₁) :
    e₁ * sigInv qi e₁ = -(q • e₁) := by
  simp only [sigInv, mul_sub, mul_smul_comm, mul_one, h1, loopD, add_smul]
  abel

/-- The strand cycle, positive band, reduces to `q⁻¹ e₀ e₁ − q⁻² e₀`. -/
theorem cycle_pos (h1 : e₁ * e₁ = loopD q qi • e₁)
    (h010 : e₀ * e₁ * e₀ = e₀) :
    e₀ * e₁ * (sig q e₁ * e₀ * sigInv qi e₁) = qi • (e₀ * e₁) - (qi * qi) • e₀ := by
  have h : e₀ * e₁ * (sig q e₁ * e₀ * sigInv qi e₁)
      = e₀ * (e₁ * sig q e₁) * e₀ * sigInv qi e₁ := by simp only [mul_assoc]
  rw [h, e1_sig q qi e₁ h1]
  simp only [mul_neg, neg_mul, mul_smul_comm, smul_mul_assoc, h010, sigInv,
    mul_smul, sub_eq_add_neg]
  simp only [mul_add, mul_smul_comm, mul_one, mul_neg, smul_add, smul_neg, smul_smul]
  abel

/-- The strand cycle, negative band, reduces to `q e₀ e₁ − q² e₀`. -/
theorem cycle_neg (h1 : e₁ * e₁ = loopD q qi • e₁)
    (h010 : e₀ * e₁ * e₀ = e₀) :
    e₀ * e₁ * (sigInv qi e₁ * e₀ * sig q e₁) = q • (e₀ * e₁) - (q * q) • e₀ := by
  have h : e₀ * e₁ * (sigInv qi e₁ * e₀ * sig q e₁)
      = e₀ * (e₁ * sigInv qi e₁) * e₀ * sig q e₁ := by simp only [mul_assoc]
  rw [h, e1_sigInv q qi e₁ h1]
  simp only [mul_neg, neg_mul, mul_smul_comm, smul_mul_assoc, h010, sig,
    mul_smul, sub_eq_add_neg]
  simp only [mul_add, mul_smul_comm, mul_one, mul_neg, smul_add, smul_neg, smul_smul]
  abel

/-- Markov trace of the cycle, positive band: `τ = −q⁻³ τ(e₀ e₁)`. -/
theorem trace_cycle_pos (τ : A →+ R) (hτ : ∀ (c : R) (x : A), τ (c • x) = c * τ x)
    (hq : q * qi = 1)
    (h1 : e₁ * e₁ = loopD q qi • e₁) (h010 : e₀ * e₁ * e₀ = e₀)
    (hM : τ e₀ = loopD q qi * τ (e₀ * e₁)) :
    τ (e₀ * e₁ * (sig q e₁ * e₀ * sigInv qi e₁)) = -(qi ^ 3) * τ (e₀ * e₁) := by
  rw [cycle_pos q qi e₀ e₁ h1 h010, map_sub, hτ, hτ, hM, loopD]
  linear_combination (-(qi * τ (e₀ * e₁))) * hq

/-- Markov trace of the cycle, negative band: `τ = −q³ τ(e₀ e₁)`. -/
theorem trace_cycle_neg (τ : A →+ R) (hτ : ∀ (c : R) (x : A), τ (c • x) = c * τ x)
    (hq : q * qi = 1)
    (h1 : e₁ * e₁ = loopD q qi • e₁) (h010 : e₀ * e₁ * e₀ = e₀)
    (hM : τ e₀ = loopD q qi * τ (e₀ * e₁)) :
    τ (e₀ * e₁ * (sigInv qi e₁ * e₀ * sig q e₁)) = -(q ^ 3) * τ (e₀ * e₁) := by
  rw [cycle_neg q qi e₀ e₁ h1 h010, map_sub, hτ, hτ, hM, loopD]
  linear_combination (-(q * τ (e₀ * e₁))) * hq

end QOU.Nuclear.VacuumRingStrandCycle
