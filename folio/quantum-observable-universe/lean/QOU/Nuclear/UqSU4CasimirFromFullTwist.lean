import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Group.Int.Units
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring

/-!
# `QOU.Nuclear.UqSU4CasimirFromFullTwist` — the A9 Casimir pinned by the full twist

## Why a restatement

`UqSU4CasimirOfYoungShape` (A9) asks that a candidate Casimir `casimir : List ℕ → R` have, on shapes
of equal size, differences equal to twice the Jucys–Murphy content differences.  It constrains
`casimir` only up to a function of the size, and `QContentPowerSum.uqSU4_instance_twice_jm` shows
that `casimir := 2 · jmContent` satisfies it at every `q`.  The class carries no hypothesis about
`U_q(su₄)`: it is vacuous as stated.

This file ties the Casimir to the **eigenvalue of the full twist** instead.  For a Young diagram
`λ` with `n` cells and content sum `c(λ) = Σ (col − row)`, the full twist `Δ²` of `B_n` acts on the
Wedderburn block of `λ` in the Hecke algebra `H_n(q)` by the scalar

    twistScalar q λ = q^{2 c(λ)}.

That operator statement is `BraidKnot.TorusFullTwist.seminormalRep_gamma_pow` (over a field, `q`
not a root of unity: Ram 4.1 on every seminormal module plus `L₀L₁⋯L_{n−1} = Δ²` from the braid
relations; the seminormal modules are the Wedderburn blocks, `heckeWedderburn`), and
`BraidKnot.TorusFullTwist.seminormalRep_gamma_pow_exponent_unique` says the exponent is forced.  The
field step lives there, under that file's one field binder; everything here is over a commutative
ring with `q` a unit (§7c).

## What is proved

* `UqSU4CasimirOfFullTwist q casimir` — the restated A9 premise: on every diagram with at most four
  rows, `q^{casimir λ − 4|λ|} = twistScalar q λ`.
* `casimirGL4_instance` — the classical `gl₄` Casimir `⟨λ, λ+2ρ⟩ = 4|λ| + 2c(λ)` is an instance.
* `casimir_eq_casimirGL4` — **and the only one** when no positive power of `q` is `1`: the class pins
  `casimir`.  `not_instance_shift` records that a shifted candidate fails.
* `casimirGL4_diff` — the pinned Casimir has the classical form of the old A9 field: on diagrams of
  equal size its differences are twice the content differences.

## The ribbon reading (cited, not formalised here)

In a ribbon category the full twist on `V^{⊗n}` acts on the `λ`-isotypic block by `θ_λ θ_V^{−n}`
(balancing; the corpus statement is `prop:full-twist-twists`, open PR #13396).  For `U_q(gl_N)` the
ribbon element acts on the irreducible of highest weight `λ` by `q^{⟨λ, λ+2ρ⟩}` (Drinfeld 1990;
Reshetikhin–Turaev 1990), and `⟨ε₁, ε₁+2ρ⟩ = N`.  Through Jimbo's Schur–Weyl duality the two give
`q^{⟨λ,λ+2ρ⟩ − N|λ|} = q^{2c(λ)}`, the Hecke-side scalar.  That identification is cited.

No division, no order, no `ℝ`, no measured value.

Refs: [wigner1937]; [ram1997] (3.20), Theorem 3.22; [jimbo1986]; [drinfeld1990]; [reshetikhin-turaev1990].
-/

namespace QOU.Nuclear.UqSU4CasimirFromFullTwist

variable {R : Type*} [CommRing R]

/-- Content sum `c(λ) = Σ_{(i,j) ∈ λ} (j − i)` of a Young diagram. -/
def contentSum (μ : YoungDiagram) : ℤ :=
  ∑ c ∈ μ.cells, ((c.2 : ℤ) - (c.1 : ℤ))

/-- The classical `gl₄` Casimir eigenvalue `⟨λ, λ + 2ρ⟩ = 4|λ| + 2 c(λ)`.
(`UqSU4CasimirContentIdentity.glCasimir_eq` is the same identity over the row lengths.) -/
def casimirGL4 (μ : YoungDiagram) : ℤ :=
  4 * (μ.cells.card : ℤ) + 2 * contentSum μ

/-- The full-twist eigenvalue on the block of `λ`: `q^{2c(λ)}`, a unit.  Over a field of
characteristic zero this is the scalar of `Δ²` on the Wedderburn block of `λ`
(`BraidKnot.TorusFullTwist.seminormalRep_gamma_pow`). -/
def twistScalar (q : Rˣ) (μ : YoungDiagram) : R :=
  ((q ^ (2 * contentSum μ) : Rˣ) : R)

/-- **The restated A9 premise.**  `casimir` is a `U_q(su₄)` Casimir pinned by the full twist: on every
diagram with at most four rows, `q^{casimir λ − 4|λ|}` is the full-twist eigenvalue.  The shift
`4|λ| = |λ|·⟨ε₁, ε₁+2ρ⟩` is the `θ_V^{−n}` of the ribbon reading. -/
class UqSU4CasimirOfFullTwist (q : Rˣ) (casimir : YoungDiagram → ℤ) : Prop where
  twist_eigen : ∀ μ : YoungDiagram, μ.rowLens.length ≤ 4 →
    ((q ^ (casimir μ - 4 * (μ.cells.card : ℤ)) : Rˣ) : R) = twistScalar q μ

/-- **The class has an instance**: the classical Casimir `⟨λ, λ+2ρ⟩`. -/
theorem casimirGL4_instance (q : Rˣ) : UqSU4CasimirOfFullTwist q casimirGL4 where
  twist_eigen μ _ := by
    unfold twistScalar casimirGL4
    congr 2
    ring

/-- No positive power of `q` is `1` (the genericity of Ram 4.1), stated in the ring. -/
def NotRootOfUnity (q : Rˣ) : Prop := ∀ n : ℕ, 0 < n → (q : R) ^ n ≠ 1

/-- At a `q` that is not a root of unity, integer powers of `q` are injective. -/
theorem zpow_injective {q : Rˣ} (hq : NotRootOfUnity q) {a b : ℤ}
    (h : ((q ^ a : Rˣ) : R) = ((q ^ b : Rˣ) : R)) : a = b := by
  have hu : q ^ a = q ^ b := Units.ext h
  have h1 : q ^ (a - b) = 1 := by rw [zpow_sub, hu, mul_inv_cancel]
  have hn : (a - b).natAbs = 0 := by
    cases hm : (a - b).natAbs with
    | zero => rfl
    | succ n =>
        exfalso
        apply hq (n + 1) (Nat.succ_pos n)
        have hpow : q ^ (n + 1) = 1 := by
          rcases Int.natAbs_eq (a - b) with he | he
          · rw [← zpow_natCast, ← hm, ← he, h1]
          · have h2 : q ^ (-((a - b).natAbs : ℤ)) = 1 := by rw [← he, h1]
            rw [zpow_neg, inv_eq_one, hm] at h2
            rw [← zpow_natCast, h2]
        rw [← Units.val_pow_eq_pow_val, hpow, Units.val_one]
  have := Int.natAbs_eq_zero.mp hn
  omega

/-- **The class pins `casimir`.**  Any `casimir` in the class equals the classical `⟨λ, λ+2ρ⟩` on every
diagram with at most four rows. -/
theorem casimir_eq_casimirGL4 {q : Rˣ} (hq : NotRootOfUnity q) {casimir : YoungDiagram → ℤ}
    (hc : UqSU4CasimirOfFullTwist q casimir) (μ : YoungDiagram) (hrows : μ.rowLens.length ≤ 4) :
    casimir μ = casimirGL4 μ := by
  have h1 := hc.twist_eigen μ hrows
  have h2 := (casimirGL4_instance q).twist_eigen μ hrows
  have h3 := zpow_injective hq (h1.trans h2.symm)
  omega

/-- **Non-vacuity, the failing side.**  A candidate shifted by a nonzero constant is not in the
class (tested on the empty diagram). -/
theorem not_instance_shift {q : Rˣ} (hq : NotRootOfUnity q) (k : ℤ) (hk : k ≠ 0) :
    ¬ UqSU4CasimirOfFullTwist q (fun μ => casimirGL4 μ + k) := by
  intro hc
  have hrows : (⊥ : YoungDiagram).rowLens.length ≤ 4 := by
    simp only [YoungDiagram.rowLens, List.length_map, List.length_range]
    have : (⊥ : YoungDiagram).colLen 0 = 0 := by
      rw [YoungDiagram.colLen_eq_card, Finset.card_eq_zero]
      ext x
      simp [YoungDiagram.mem_col_iff]
    omega
  have h := casimir_eq_casimirGL4 hq hc ⊥ hrows
  exact hk (by simpa using h)

/-- **The pinned Casimir has the classical A9 form.**  On diagrams with the same number of cells the
differences of `⟨λ, λ+2ρ⟩` are twice the differences of the content sums: the old field
`casimir_diff_eq_two_jm` read at `q = 1`. -/
theorem casimirGL4_diff (μ ν : YoungDiagram) (h : μ.cells.card = ν.cells.card) :
    casimirGL4 μ - casimirGL4 ν = 2 * (contentSum μ - contentSum ν) := by
  rw [casimirGL4, casimirGL4, h]
  ring

/-- **Package** (`prop:uqsu4-casimir-from-full-twist`).  The classical Casimir `⟨λ, λ+2ρ⟩` is in the
pinned class, every member of the class equals it on diagrams with at most four rows, and it obeys
the classical difference law. -/
theorem uqSU4_casimir_from_full_twist (q : Rˣ) (hq : NotRootOfUnity q) :
    UqSU4CasimirOfFullTwist q casimirGL4 ∧
    (∀ casimir : YoungDiagram → ℤ, UqSU4CasimirOfFullTwist q casimir →
      ∀ μ : YoungDiagram, μ.rowLens.length ≤ 4 → casimir μ = casimirGL4 μ) ∧
    (∀ μ ν : YoungDiagram, μ.cells.card = ν.cells.card →
      casimirGL4 μ - casimirGL4 ν = 2 * (contentSum μ - contentSum ν)) :=
  ⟨casimirGL4_instance q, fun _ hc μ hr => casimir_eq_casimirGL4 hq hc μ hr, casimirGL4_diff⟩

end QOU.Nuclear.UqSU4CasimirFromFullTwist
