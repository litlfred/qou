import BraidKnotOctonion.AlphaShiftTorus.FullTwistValuation
import BraidKnotOctonion.SeminormalContentCasimir

/-!
# `QOU.Nuclear.UqSU4CasimirFromFullTwist` — the A9 Casimir pinned by the full twist

## Why a restatement

`UqSU4CasimirOfYoungShape` (A9) asks that a candidate Casimir `casimir : List ℕ → R` have, on shapes
of equal size, differences equal to twice the Jucys–Murphy content differences.  Nothing in that
class mentions an operator, so it constrains `casimir` only up to a function of the size, and
`QContentPowerSum.uqSU4_instance_twice_jm` shows that `casimir := 2 · jmContent` satisfies it at
every `q`.  The class carries no hypothesis about U_q(su4): it is vacuous as stated.

This file states the premise the other way round.  `casimir` is tied to an **operator**: the full
twist `Δ² = γ^{n}` of the braid group `B_n`, acting in the Hecke algebra `H_n(q)`.  The class
`UqSU4CasimirOfFullTwist` asks that on the Wedderburn block of every shape `λ ⊢ n` with at most four
rows the full twist be the scalar `q^{casimir λ − 4n}`.

## What is proved

* `wedderburn_fullTwist` — under `heckeWedderburn : H_n(q) ≃ ∏_{λ ⊢ n} M_{d_λ}(K)` the full twist
  is the tuple of scalars `q^{2 c(λ)}`, `c(λ) = Σ_{cells} (col − row)`, on **every** block.  This is
  `FullTwistValuation.seminormalRep_gamma_pow` (Ram 4.1 on every seminormal block, plus
  `L₀L₁⋯L_{n−1} = Δ²` from the braid relations alone) read through the Wedderburn isomorphism.
* `casimirGL4_instance` — the class has an instance: the classical `gl₄` Casimir
  `⟨λ, λ + 2ρ⟩ = 4|λ| + 2c(λ)` (`casimirGL4`).
* `casimir_eq_casimirGL4` — **and only that one**: at a `q` that is not a root of unity, any
  `casimir` in the class equals `casimirGL4` on every shape with at most four rows.  So the class
  pins `casimir`; `not_instance_shift` records that a shifted candidate fails.
* `casimirGL4_diff` — the pinned Casimir has the classical form of the old A9 field: on shapes of
  equal size its differences are twice the content differences.

## The ribbon reading (cited, not formalised here)

In a ribbon category the full twist on `V^{⊗n}` acts on the `λ`-isotypic block by `θ_λ θ_V^{−n}`
(balancing; the corpus statement is `prop:full-twist-twists`, open PR #13396).  For `U_q(gl_N)` the
ribbon element acts on the irreducible of highest weight `λ` by `q^{⟨λ, λ+2ρ⟩}` (Drinfeld 1990;
Reshetikhin–Turaev 1990), and `⟨ε₁, ε₁+2ρ⟩ = N`.  With Jimbo–Schur–Weyl duality the two routes give
`q^{⟨λ,λ+2ρ⟩ − N|λ|} = q^{2c(λ)}`, the scalar proved here on the Hecke side.  The class below is
the Hecke-side statement; identifying the Hecke full twist with the `U_q(gl₄)` ribbon twist on
`V^{⊗n}`, `V = K⁴`, is the cited step.

Base ring (§7c): a field of characteristic zero, because the seminormal matrices divide by
`[d]_q` and `heckeWedderburn` needs `CharZero`; `q ≠ 0` not a root of unity (Ram 4.1's genericity).
No ordering, no `ℝ`, no measured value.

Refs: [wigner1937]; [ram1997] Theorem 4.1; [drinfeld1990]; [reshetikhin-turaev1990].
-/

namespace QOU.Nuclear.UqSU4CasimirFromFullTwist

open QOU.SchurWeyl QOU.SchurWeyl.TableauCells QOU.SchurWeyl.SeminormalRep
open QOU.BraidKnot.TorusFullTwist

variable {K : Type*} [Field K] [CharZero K]

/-- The classical `gl₄` Casimir eigenvalue `⟨λ, λ + 2ρ⟩ = 4|λ| + 2 c(λ)` of a Young diagram, with
`c(λ)` the content sum.  (`UqSU4CasimirContentIdentity.glCasimir_eq` is the same identity written
over the row lengths.) -/
def casimirGL4 (μ : YoungDiagram) : ℤ :=
  4 * (μ.cells.card : ℤ) + ∑ c ∈ μ.cells, 2 * cellContent c

/-- **The full twist on every Wedderburn block.**  Under `heckeWedderburn`, `Δ² = γ^{m+1}` of
`H_{m+1}(q)` is the scalar `q^{2c(λ)}` on the block of `λ ⊢ m+1`. -/
theorem wedderburn_fullTwist (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (m : ℕ) (lam : Nat.Partition (m + 1)) :
    heckeWedderburn q hq0 hq2 m (gamma q m ^ (m + 1)) lam
      = (q ^ (∑ c ∈ (QOU.Mathlib.partitionShape lam).cells, 2 * cellContent c)) • 1 := by
  show heckeProduct q hq0 hq2 m (gamma q m ^ (m + 1)) lam = _
  rw [map_pow, Pi.pow_apply, heckeProduct_apply]
  exact seminormalRep_gamma_pow q m hq0 hq2 (partitionShape_card_succ lam)

/-- **The restated A9 premise.**  `casimir` is a `U_q(su₄)` Casimir pinned by the full twist: on the
Wedderburn block of every shape `λ ⊢ n` with at most four rows, the full twist `Δ²` of `B_n` acts on
`H_n(q)` by `q^{casimir λ − 4n}`.  The shift `4n = n·⟨ε₁, ε₁+2ρ⟩` is the `θ_V^{−n}` of the ribbon
reading (module docstring). -/
class UqSU4CasimirOfFullTwist (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (casimir : YoungDiagram → ℤ) : Prop where
  twist_eigen : ∀ (m : ℕ) (lam : Nat.Partition (m + 1)),
    lam.parts.card ≤ 4 →
      heckeWedderburn q hq0 hq2 m (gamma q m ^ (m + 1)) lam
        = (q ^ (casimir (QOU.Mathlib.partitionShape lam) - 4 * ((m : ℤ) + 1))) • 1

/-- **The class has an instance**: the classical Casimir `⟨λ, λ+2ρ⟩`. -/
theorem casimirGL4_instance (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) :
    UqSU4CasimirOfFullTwist q hq0 hq2 casimirGL4 where
  twist_eigen m lam _ := by
    rw [wedderburn_fullTwist]
    congr 2
    rw [casimirGL4, partitionShape_card_succ lam]
    push_cast
    ring

omit [CharZero K] in
/-- At a `q` that is not a root of unity, integer powers of `q` are injective. -/
theorem zpow_injective_of_notRootOfUnity {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) {a b : ℤ} (h : q ^ a = q ^ b) : a = b := by
  have h1 : q ^ (a - b) = 1 := by
    rw [zpow_sub₀ hq0, h, div_self (zpow_ne_zero b hq0)]
  have hn : (a - b).natAbs = 0 := by
    cases hm : (a - b).natAbs with
    | zero => rfl
    | succ n =>
        exfalso
        apply hq2 (n + 1) (Nat.succ_pos n)
        rcases Int.natAbs_eq (a - b) with he | he
        · rw [← zpow_natCast, ← hm, ← he, h1]
        · have h2 : q ^ (-((a - b).natAbs : ℤ)) = 1 := by rw [← he, h1]
          rw [zpow_neg, inv_eq_one, hm] at h2
          rw [← zpow_natCast, h2]
  have := Int.natAbs_eq_zero.mp hn
  omega

/-- **The class pins `casimir`.**  Any `casimir` in the class equals the classical `⟨λ, λ+2ρ⟩` on every
shape with at most four rows. -/
theorem casimir_eq_casimirGL4 {q : K} {hq0 : q ≠ 0} {hq2 : GenericParameter.NotRootOfUnity q}
    {casimir : YoungDiagram → ℤ} (hc : UqSU4CasimirOfFullTwist q hq0 hq2 casimir)
    (m : ℕ) (lam : Nat.Partition (m + 1))
    (hrows : lam.parts.card ≤ 4) :
    casimir (QOU.Mathlib.partitionShape lam) = casimirGL4 (QOU.Mathlib.partitionShape lam) := by
  have h1 := hc.twist_eigen m lam hrows
  have h2 := (casimirGL4_instance q hq0 hq2).twist_eigen m lam hrows
  rw [h1] at h2
  obtain ⟨T⟩ : Nonempty (QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape lam)) :=
    inferInstance
  have h3 := congrFun (congrFun h2 T) T
  simp only [Matrix.smul_apply, Matrix.one_apply_eq, smul_eq_mul, mul_one] at h3
  have h4 := zpow_injective_of_notRootOfUnity hq0 hq2 h3
  omega

/-- **Non-vacuity, the failing side.**  A candidate shifted by a nonzero constant is not in the
class (tested on the one-box shape `(1)`, which has one row). -/
theorem not_instance_shift (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (k : ℤ) (hk : k ≠ 0) :
    ¬ UqSU4CasimirOfFullTwist q hq0 hq2 (fun μ => casimirGL4 μ + k) := by
  intro hc
  let lam : Nat.Partition (0 + 1) := Nat.Partition.indiscrete 1
  have hrows : lam.parts.card ≤ 4 := by
    simp [lam, Nat.Partition.indiscrete]
  have h := casimir_eq_casimirGL4 hc 0 lam hrows
  simp only at h
  exact hk (by omega)

/-- **The pinned Casimir has the classical A9 form.**  On diagrams with the same number of cells the
differences of `⟨λ, λ+2ρ⟩` are twice the differences of the content sums: the old field
`casimir_diff_eq_two_jm` read at `q = 1`. -/
theorem casimirGL4_diff (μ ν : YoungDiagram) (h : μ.cells.card = ν.cells.card) :
    casimirGL4 μ - casimirGL4 ν
      = 2 * (∑ c ∈ μ.cells, cellContent c - ∑ c ∈ ν.cells, cellContent c) := by
  rw [casimirGL4, casimirGL4, h, ← Finset.mul_sum, ← Finset.mul_sum]
  ring

/-- **Package** (`prop:uqsu4-casimir-from-full-twist`).  (1) The full twist of `H_{m+1}(q)` is the
scalar `q^{2c(λ)}` on every Wedderburn block; (2) the classical Casimir `⟨λ, λ+2ρ⟩` is in the
pinned class; (3) every member of the class equals it on shapes with at most four rows. -/
theorem uqSU4_casimir_from_full_twist (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) :
    (∀ (m : ℕ) (lam : Nat.Partition (m + 1)),
      heckeWedderburn q hq0 hq2 m (gamma q m ^ (m + 1)) lam
        = (q ^ (∑ c ∈ (QOU.Mathlib.partitionShape lam).cells, 2 * cellContent c)) • 1) ∧
    UqSU4CasimirOfFullTwist q hq0 hq2 casimirGL4 ∧
    (∀ casimir : YoungDiagram → ℤ, UqSU4CasimirOfFullTwist q hq0 hq2 casimir →
      ∀ (m : ℕ) (lam : Nat.Partition (m + 1)), lam.parts.card ≤ 4 →
        casimir (QOU.Mathlib.partitionShape lam) = casimirGL4 (QOU.Mathlib.partitionShape lam)) :=
  ⟨wedderburn_fullTwist q hq0 hq2, casimirGL4_instance q hq0 hq2,
    fun _ hc m lam hr => casimir_eq_casimirGL4 hc m lam hr⟩

end QOU.Nuclear.UqSU4CasimirFromFullTwist
