/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring

/-!
# Finite $N$-Step $q_0$-Filtration Renormalization Product (`M2` Route 2 / Derivation D3b)

Pure `[CommRing R]` formalization (zero `ℝ`, zero `ℂ`, zero `Field`, zero `Matrix`, zero `sorry`,
zero continuum limit) of the finite $N$-step renormalization product `∏_{k=0}^{N-1} r_k` arising
in the finite-filtration beta-decay / cutoff-independence mechanism:

1. **Cutoff-Split Invariance (§1):** For any sequence of step factors `r : ℕ → R`,
   `renormProd r (N₁ + N₂) = renormProd r N₁ * windowProd r N₁ N₂` (`renormProd_add`), and any
   three-stage split `N₁ + N₂ + N₃` is strictly associative (`renormProd_split_assoc`), proving
   that the finite-$N$ renormalized factor is independent of intermediate cutoff placement.

2. **Division-Free Telescoping (§2):** Whenever step factors satisfy the filtration ratio recurrence
   `w k * r k = w (k + 1)` over `[CommRing R]`, `w 0 * renormProd r N = w N`
   (`renormProd_telescope`), and on any shifted window `[a, a + b]`,
   `w a * windowProd r a b = w (a + b)` (`windowProd_telescope`).

3. **Constant-Step & Multiplicative Dressing Factorization (§3):**
   - `renormProd_const`: `renormProd (fun _ => c) N = c ^ N`.
   - `renormProd_mul`: `renormProd (fun k => r₀ k * r₁ k) N = renormProd r₀ N * renormProd r₁ N`.
   - `renormProd_one_add_sub_one`: exact non-perturbative finite-step defect identity
     `renormProd (fun k => 1 + δ k) N - 1 = ∑ k ∈ Finset.range N, renormProd (fun j => 1 + δ j) k * δ k`.

4. **Finite-Step Rate Factorization (§4):** For bare kernel `Γ₀ : R` and renormalized finite-$N$
   rate `finiteRate Γ₀ r N := Γ₀ * renormProd r N`, splitting `N = N₁ + N₂` gives
   `finiteRate Γ₀ r (N₁ + N₂) = finiteRate Γ₀ r N₁ * windowProd r N₁ N₂`
   (`finiteRate_split_invariant`), and under telescoping `w 0 * finiteRate Γ₀ r N = Γ₀ * w N`
   (`finiteRate_telescope`).
-/

set_option autoImplicit false

namespace QOU.Nuclear.FiniteFiltrationBetaDecay

open scoped BigOperators

section RenormProduct

variable {R : Type*} [CommRing R]

/-- Cumulative `N`-step finite-filtration renormalization product `∏_{k=0}^{N-1} r_k`. -/
def renormProd (r : ℕ → R) (N : ℕ) : R :=
  ∏ k ∈ Finset.range N, r k

/-- Shifted window renormalization product `∏_{k=0}^{b-1} r_{a + k}` over steps `[a, a + b)`. -/
def windowProd (r : ℕ → R) (a b : ℕ) : R :=
  ∏ k ∈ Finset.range b, r (a + k)

@[simp]
theorem renormProd_zero (r : ℕ → R) : renormProd r 0 = 1 := by
  simp [renormProd]

@[simp]
theorem windowProd_zero (r : ℕ → R) (a : ℕ) : windowProd r a 0 = 1 := by
  simp [windowProd]

theorem renormProd_succ (r : ℕ → R) (N : ℕ) :
    renormProd r (N + 1) = renormProd r N * r N := by
  simp [renormProd, Finset.prod_range_succ]

theorem windowProd_succ (r : ℕ → R) (a b : ℕ) :
    windowProd r a (b + 1) = windowProd r a b * r (a + b) := by
  simp [windowProd, Finset.prod_range_succ]

theorem windowProd_zero_left (r : ℕ → R) (N : ℕ) :
    windowProd r 0 N = renormProd r N := by
  simp [windowProd, renormProd]

/-- **Exact cutoff-split invariance (`N = N₁ + N₂`):** splitting the `N`-step filtration at any
intermediate cutoff `N₁` factorizes `renormProd` into the prefix and shifted tail products. -/
theorem renormProd_add (r : ℕ → R) (N₁ N₂ : ℕ) :
    renormProd r (N₁ + N₂) = renormProd r N₁ * windowProd r N₁ N₂ := by
  simpa [renormProd, windowProd] using Finset.prod_range_add r N₁ N₂

/-- **Window composition (`windowProd`):** consecutive cutoff windows compose multiplicatively. -/
theorem windowProd_add (r : ℕ → R) (a b c : ℕ) :
    windowProd r a (b + c) = windowProd r a b * windowProd r (a + b) c := by
  unfold windowProd
  rw [Finset.prod_range_add]
  congr 1
  apply Finset.prod_congr rfl
  intro k _
  rw [Nat.add_assoc]

/-- **Exact multi-stage cutoff-split associativity (`N = N₁ + N₂ + N₃`):** any two parenthesizations
of a three-stage cutoff split agree identically with `renormProd r (N₁ + N₂ + N₃)`. -/
theorem renormProd_split_assoc (r : ℕ → R) (N₁ N₂ N₃ : ℕ) :
    (renormProd r N₁ * windowProd r N₁ N₂) * windowProd r (N₁ + N₂) N₃ =
      renormProd r (N₁ + N₂ + N₃) ∧
    renormProd r N₁ * (windowProd r N₁ N₂ * windowProd r (N₁ + N₂) N₃) =
      renormProd r (N₁ + N₂ + N₃) := by
  constructor
  · rw [← renormProd_add, ← renormProd_add]
  · rw [← windowProd_add, ← renormProd_add, Nat.add_assoc]

/-- **Division-free window telescoping:** if `w k * r k = w (k + 1)` for all `k`, then
`w a * windowProd r a b = w (a + b)` over any commutative ring `R`. -/
theorem windowProd_telescope (w r : ℕ → R) (h : ∀ k, w k * r k = w (k + 1)) (a b : ℕ) :
    w a * windowProd r a b = w (a + b) := by
  induction b with
  | zero => simp [windowProd]
  | succ b ih =>
    rw [windowProd_succ, ← mul_assoc, ih, h (a + b), Nat.add_assoc]

/-- **Division-free filtration telescoping:** `w 0 * renormProd r N = w N`. -/
theorem renormProd_telescope (w r : ℕ → R) (h : ∀ k, w k * r k = w (k + 1)) (N : ℕ) :
    w 0 * renormProd r N = w N := by
  simpa [windowProd_zero_left] using windowProd_telescope w r h 0 N

/-- **Constant-step filtration:** a uniform step factor `c` produces `c ^ N`. -/
theorem renormProd_const (c : R) (N : ℕ) :
    renormProd (fun _ => c) N = c ^ N := by
  simp [renormProd, Finset.prod_const, Finset.card_range]

/-- **Multiplicative factorization of dressed step factors:**
`renormProd (r₀ · r₁) N = renormProd r₀ N * renormProd r₁ N`. -/
theorem renormProd_mul (r₀ r₁ : ℕ → R) (N : ℕ) :
    renormProd (fun k => r₀ k * r₁ k) N = renormProd r₀ N * renormProd r₁ N := by
  simp [renormProd, Finset.prod_mul_distrib]

/-- **Exact finite-step radiative defect identity:** for arbitrary perturbations `δ : ℕ → R`,
`∏_{k=0}^{N-1} (1 + δ_k) - 1 = ∑_{k=0}^{N-1} (∏_{j=0}^{k-1} (1 + δ_j)) · δ_k`. -/
theorem renormProd_one_add_sub_one (δ : ℕ → R) (N : ℕ) :
    renormProd (fun k => 1 + δ k) N - 1 =
      ∑ k ∈ Finset.range N, renormProd (fun j => 1 + δ j) k * δ k := by
  induction N with
  | zero => simp [renormProd]
  | succ N ih =>
    rw [renormProd_succ, Finset.sum_range_succ, ← ih]
    ring

/-- Bare decay kernel `Γ₀` dressed by the finite `N`-step filtration renormalization product. -/
def finiteRate (Γ₀ : R) (r : ℕ → R) (N : ℕ) : R :=
  Γ₀ * renormProd r N

/-- **Finite-step rate cutoff-split invariance:** `Γ(N₁ + N₂) = Γ(N₁) * windowProd r N₁ N₂`. -/
theorem finiteRate_split_invariant (Γ₀ : R) (r : ℕ → R) (N₁ N₂ : ℕ) :
    finiteRate Γ₀ r (N₁ + N₂) = finiteRate Γ₀ r N₁ * windowProd r N₁ N₂ := by
  unfold finiteRate
  rw [renormProd_add, mul_assoc]

/-- **Finite-step rate telescoping:** `w 0 * Γ(N) = Γ₀ * w N` with zero continuum limit. -/
theorem finiteRate_telescope (Γ₀ : R) (w r : ℕ → R) (h : ∀ k, w k * r k = w (k + 1)) (N : ℕ) :
    w 0 * finiteRate Γ₀ r N = Γ₀ * w N := by
  unfold finiteRate
  calc
    w 0 * (Γ₀ * renormProd r N) = Γ₀ * (w 0 * renormProd r N) := by ring
    _ = Γ₀ * w N := by rw [renormProd_telescope w r h N]

end RenormProduct

end QOU.Nuclear.FiniteFiltrationBetaDecay
