/-
Copyright (c) 2026 Quantum Observable Universe. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization
-/
import Mathlib.Algebra.Algebra.Defs
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring

/-!
# Quasi-spin seniority and the odd–even staggering of the pairing Hamiltonian

Racah's seniority (1943), in Kerman's quasi-spin form (1961): on one shell with `Ω` pair
slots, the pair creation operator `S₊`, the pair annihilation operator `S₋` and the number
operator `N̂` satisfy

* `[S₋, S₊] = Ω − N̂` (the quasi-spin commutator `[S₊, S₋] = 2 S₀` with `2 S₀ = N̂ − Ω`), and
* `[N̂, S₊] = 2 S₊` (a pair adds two particles).

A state `φ` of seniority `v` is one with no pair to remove, `S₋ φ = 0`, and `v` particles,
`N̂ φ = v φ`. This file derives, from these two relations alone, over any commutative ring, inside any associative algebra of operators:

1. `number_iterate`: `S₊ᵏ φ` has `v + 2k` particles;
2. `lower_iterate_succ`: `S₋ S₊ᵏ⁺¹ φ = (k+1)(Ω − v − k) · S₊ᵏ φ`;
3. `pairing_eigen`: the pairing Hamiltonian `H = −G S₊ S₋` has `S₊ᵏ φ` as eigenvector with
   eigenvalue `pairingEnergy G Ω v k = −G k (Ω − v − k + 1)`, Racah's seniority formula;
4. `pairing_staggering`: the three-point odd–even difference of these energies at an odd
   particle number `2M + 1` (seniority 1 between two seniority-0 neighbours) is
   `E(2M) + E(2M+2) − 2E(2M+1) = −G Ω`, for every filling `M`. So the odd–even gap
   `Δ⁽³⁾ = G Ω / 2` is the same at every filling of the shell.

Item 4 fixes the *shape* of the pairing gap on one shell: `Δ = G Ω / 2`, the pair strength
times half the shell capacity. It does not fix `G`; that is the coefficient this file leaves
open (bean `qou-r6r0`, docs/audits/2026-12-11-derived-pairing-gap.md).

Ring-first: `R` is any commutative ring and the operators live in any `R`-algebra `E` (the
operator algebra of the shell); a state is an element `φ ∈ E` read in the left regular
representation, so no vector space, no division and no `ℝ` enter (stage `T2`).
-/

set_option autoImplicit false

namespace QOU.Nuclear.QuasiSpinSeniorityStaggering

variable {R : Type*} [CommRing R] {E : Type*} [Ring E] [Algebra R E]

/-- Racah's seniority energy of `k` pairs on top of a seniority-`v` state, on a shell with
`Ω` pair slots and pair strength `G`. -/
def pairingEnergy (G Ω v : R) (k : ℕ) : R := -G * (k : R) * (Ω - v - (k : R) + 1)

/-- A pair adds two particles: `S₊ᵏ φ` has `v + 2k` particles. -/
theorem number_iterate (Sp N : E) (hN : N * Sp = Sp * N + (2 : R) • Sp)
    (v : R) (φ : E) (hNφ : N * φ = v • φ) (k : ℕ) :
    N * (Sp ^ k * φ) = (v + 2 * (k : R)) • (Sp ^ k * φ) := by
  induction k with
  | zero => simp [hNφ]
  | succ k ih =>
    rw [pow_succ', mul_assoc, ← mul_assoc N, hN, add_mul, mul_assoc, ih, mul_smul_comm,
      smul_mul_assoc]
    push_cast
    module

/-- The lowering step: removing a pair from `S₊ᵏ⁺¹ φ` gives `(k+1)(Ω − v − k) · S₊ᵏ φ`. -/
theorem lower_iterate_succ (Sp Sm N : E) (Ω : R)
    (hcomm : Sm * Sp = Sp * Sm + (algebraMap R E Ω - N))
    (hN : N * Sp = Sp * N + (2 : R) • Sp)
    (v : R) (φ : E) (hφ : Sm * φ = 0) (hNφ : N * φ = v • φ) (k : ℕ) :
    Sm * (Sp ^ (k + 1) * φ) = (((k : R) + 1) * (Ω - v - (k : R))) • (Sp ^ k * φ) := by
  induction k with
  | zero =>
    rw [pow_one, pow_zero, one_mul, ← mul_assoc, hcomm, add_mul, mul_assoc, hφ, mul_zero,
      zero_add, sub_mul, hNφ, ← Algebra.smul_def]
    push_cast
    module
  | succ k ih =>
    rw [pow_succ' Sp (k + 1), mul_assoc, ← mul_assoc Sm, hcomm, add_mul, mul_assoc, ih,
      mul_smul_comm, sub_mul, number_iterate Sp N hN v φ hNφ (k + 1), ← Algebra.smul_def,
      ← mul_assoc, ← pow_succ']
    push_cast
    module

/-- **Racah's seniority formula, derived from the quasi-spin relations.** The pairing
Hamiltonian `H = −G S₊ S₋` acts on `S₊ᵏ φ` by `pairingEnergy G Ω v k`. -/
theorem pairing_eigen (Sp Sm N : E) (G Ω : R)
    (hcomm : Sm * Sp = Sp * Sm + (algebraMap R E Ω - N))
    (hN : N * Sp = Sp * N + (2 : R) • Sp)
    (v : R) (φ : E) (hφ : Sm * φ = 0) (hNφ : N * φ = v • φ) (k : ℕ) :
    -G • (Sp * Sm * (Sp ^ k * φ)) = pairingEnergy G Ω v k • (Sp ^ k * φ) := by
  cases k with
  | zero => simp [pairingEnergy, mul_assoc, hφ]
  | succ k =>
    rw [mul_assoc, lower_iterate_succ Sp Sm N Ω hcomm hN v φ hφ hNφ k, mul_smul_comm,
      ← mul_assoc, ← pow_succ', smul_smul, pairingEnergy]
    congr 1
    push_cast
    ring

/-- **Odd–even staggering on one shell.** With `m` pairs at seniority 0 on either side of
the odd system (`m` pairs and one unpaired particle, seniority 1), the three-point second
difference of Racah's energies is `−G Ω`, whatever `m` is. -/
theorem pairing_staggering (G Ω : R) (m : ℕ) :
    pairingEnergy G Ω 0 m + pairingEnergy G Ω 0 (m + 1) - 2 * pairingEnergy G Ω 1 m
      = -(G * Ω) := by
  simp only [pairingEnergy]
  push_cast
  ring

/-- **The shape of the pairing gap, bundled.** Under the quasi-spin relations, the
seniority-0 states `S₊ᵐ φ₀`, `S₊ᵐ⁺¹ φ₀` and the seniority-1 state `S₊ᵐ φ₁` are eigenvectors
of `H = −G S₊ S₋` with Racah's energies, and twice the three-point odd–even gap is `G Ω`,
independent of the filling `m`. -/
theorem quasi_spin_pairing_gap_package (Sp Sm N : E) (G Ω : R)
    (hcomm : Sm * Sp = Sp * Sm + (algebraMap R E Ω - N))
    (hN : N * Sp = Sp * N + (2 : R) • Sp)
    (φ₀ φ₁ : E) (h₀ : Sm * φ₀ = 0) (hN₀ : N * φ₀ = (0 : R) • φ₀)
    (h₁ : Sm * φ₁ = 0) (hN₁ : N * φ₁ = (1 : R) • φ₁) (m : ℕ) :
    -G • (Sp * Sm * (Sp ^ m * φ₀)) = pairingEnergy G Ω 0 m • (Sp ^ m * φ₀) ∧
    -G • (Sp * Sm * (Sp ^ (m + 1) * φ₀)) = pairingEnergy G Ω 0 (m + 1) • (Sp ^ (m + 1) * φ₀) ∧
    -G • (Sp * Sm * (Sp ^ m * φ₁)) = pairingEnergy G Ω 1 m • (Sp ^ m * φ₁) ∧
    -(pairingEnergy G Ω 0 m + pairingEnergy G Ω 0 (m + 1) - 2 * pairingEnergy G Ω 1 m)
      = G * Ω :=
  ⟨pairing_eigen Sp Sm N G Ω hcomm hN 0 φ₀ h₀ hN₀ m,
    pairing_eigen Sp Sm N G Ω hcomm hN 0 φ₀ h₀ hN₀ (m + 1),
    pairing_eigen Sp Sm N G Ω hcomm hN 1 φ₁ h₁ hN₁ m,
    by rw [pairing_staggering]; ring⟩

end QOU.Nuclear.QuasiSpinSeniorityStaggering
