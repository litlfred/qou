import Mathlib.GroupTheory.FreeGroup.Reduce

/-!
# The Borromean word carries a genuinely three-strand invariant: Milnor's `μ̄(123) = 1`

Issue #11236, survey row A4 (`docs/audits/2026-12-04-strand-tracking-and-braided-laws-literature.md`).

The corpus's Borromean word is `β_Bor = (σ₀σ₁⁻¹)³` on three strands. It is a pure braid
(`BraidedStrandAction.borromean_isPure`). This file computes, by finite evaluation, the two
pieces of data that say which strands are linked to which.

**Method (cited).** A braid acts on the free group `F₃ = ⟨x₀, x₁, x₂⟩` by the Artin
automorphisms
`σᵢ : xᵢ ↦ xᵢ xᵢ₊₁ xᵢ⁻¹, xᵢ₊₁ ↦ xᵢ`, and `σᵢ⁻¹ : xᵢ ↦ xᵢ₊₁, xᵢ₊₁ ↦ xᵢ₊₁⁻¹ xᵢ xᵢ₊₁`
(other generators fixed). For a pure braid each generator goes to a conjugate,
`β(x_k) = λ_k x_k λ_k⁻¹`, and `λ_k` is the longitude of the `k`-th component of the closure.
Milnor's invariants of the closure are the Magnus-expansion coefficients of the longitudes:
`μ(i j k)` is the coefficient of `X_i X_j` in `M(λ_k)`, with `M(x_g) = 1 + X_g`
(Milnor 1957; for pure braids and string links, Habegger–Lin 1990). The coefficient of a single
`X_i` in `M(λ_k)` is the linking number of components `i` and `k`. When every linking number is 0,
`μ(i j k)` has no indeterminacy, so `μ̄(i j k) = μ(i j k)` is an integer.

For a monomial in **distinct** generators, the Magnus coefficient of a word is the signed count of
its subsequences that spell the monomial: `M(x_g^{±1}) = 1 ± X_g + (terms in X_g²)`, and a
monomial in distinct letters never uses an `X_g²` term. That count is `distinctCoeff` below. It
is the same for a word and for its free reduction, and it ignores letters of other generators, so
the right-multiplication ambiguity `λ_k ↦ λ_k x_k^m` does not change `μ(i j k)` for `i, j ≠ k`.

**What is proved here (finite computation, sorry-free).**
* `bor_artin_k`: the Artin image of each generator under `β_Bor` is an explicit conjugate
  `λ_k x_k λ_k⁻¹` (checked by evaluation in `F₃`).
* `bor_linking_zero`: all six pairwise linking coefficients vanish, so no pair of strands links.
* `bor_mu_triple`: `μ(120) = μ(201) = μ(012) = 1`, with the opposite order giving `−1`.
  This is Milnor's `μ̄(123) = 1` (0-indexed), cyclically symmetric as Milnor's theory requires.

**Reading.** Pairwise data (linking numbers) are all zero, while the triple invariant is a unit.
So the Borromean word carries an interaction that no decomposition into two-strand data sees.
This is the remainder that Part 3 of `two-particle-sufficiency` points to. That sentence is
interpretation; the theorems are about words in `F₃`.

-- Ref: [milnor1957] (Milnor invariants μ̄ via Magnus expansion of longitudes)
-- Ref: [habegger-lin1990] §1 (Artin action, longitudes and μ̄ for pure braids / string links)
-/

namespace QOU.HeckeTemperleyLieb.BorromeanMilnorTriple

open FreeGroup

/-- The free group on the three strands. -/
abbrev F3 := FreeGroup (Fin 3)

/-- Artin action of `σ₀`. -/
def artinσ₀ : F3 →* F3 :=
  FreeGroup.lift fun g => match g with
    | 0 => of 0 * of 1 * (of 0)⁻¹
    | 1 => of 0
    | 2 => of 2

/-- Artin action of `σ₁⁻¹`. -/
def artinσ₁inv : F3 →* F3 :=
  FreeGroup.lift fun g => match g with
    | 0 => of 0
    | 1 => of 2
    | 2 => (of 2)⁻¹ * of 1 * of 2

/-- Artin action of one period `σ₀σ₁⁻¹`: apply `σ₁⁻¹` first, then `σ₀`. -/
def artinPeriod : F3 →* F3 := artinσ₀.comp artinσ₁inv

/-- Artin action of the Borromean word `β_Bor = (σ₀σ₁⁻¹)³`. -/
def artinBor : F3 →* F3 := artinPeriod.comp (artinPeriod.comp artinPeriod)

/-- The longitudes, read off the Artin images (computed, then checked below). -/
def lam0 : F3 := of 0 * of 1 * (of 0)⁻¹ * of 2 * of 0 * (of 1)⁻¹ * (of 0)⁻¹ * (of 2)⁻¹
def lam1 : F3 := (of 2)⁻¹ * (of 0)⁻¹ * of 2 * of 0
def lam2 : F3 := (of 2)⁻¹ * (of 0)⁻¹ * of 2 * of 0 * (of 1)⁻¹ * (of 0)⁻¹ * (of 2)⁻¹ * of 0 *
  of 2 * of 0 * of 1 * (of 0)⁻¹

theorem bor_artin_0 : artinBor (of 0) = lam0 * of 0 * lam0⁻¹ := by decide
theorem bor_artin_1 : artinBor (of 1) = lam1 * of 1 * lam1⁻¹ := by decide
theorem bor_artin_2 : artinBor (of 2) = lam2 * of 2 * lam2⁻¹ := by decide

/-- Signed count of the subsequences of a word that spell `idx`. For `idx` with distinct
entries this is the Magnus coefficient of `X_{idx₀} ⋯ X_{idx_k}` (see the module docstring). -/
def distinctCoeff : List (Fin 3) → List (Fin 3 × Bool) → ℤ
  | [], _ => 1
  | _ :: _, [] => 0
  | i :: is, (g, b) :: w =>
      (if g = i then (if b then 1 else -1) * distinctCoeff is w else 0) +
        distinctCoeff (i :: is) w

/-- The Magnus coefficient of a group element, read on its reduced word. -/
def coeff (idx : List (Fin 3)) (x : F3) : ℤ := distinctCoeff idx x.toWord

/-- **No pair of strands links.** Every pairwise linking coefficient of the closure is zero. -/
theorem bor_linking_zero :
    coeff [1] lam0 = 0 ∧ coeff [2] lam0 = 0 ∧
    coeff [0] lam1 = 0 ∧ coeff [2] lam1 = 0 ∧
    coeff [0] lam2 = 0 ∧ coeff [1] lam2 = 0 := by
  decide

/-- **Milnor's triple invariant is a unit.** `μ(120) = μ(201) = μ(012) = 1` (cyclic symmetry), and
the reversed orders give `−1`. With the linking numbers zero this is `μ̄(123) = 1` (1-indexed). -/
theorem bor_mu_triple :
    coeff [1, 2] lam0 = 1 ∧ coeff [2, 1] lam0 = -1 ∧
    coeff [2, 0] lam1 = 1 ∧ coeff [0, 2] lam1 = -1 ∧
    coeff [0, 1] lam2 = 1 ∧ coeff [1, 0] lam2 = -1 := by
  decide

end QOU.HeckeTemperleyLieb.BorromeanMilnorTriple
