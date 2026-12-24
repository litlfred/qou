import Mathlib.Data.Sym.Card
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic
import QOU.Core.VolumeFormDegree
import QOU.EightfoldWay.OctetWeightDegeneracy

/-!
# Octet, decuplet and first-order Gell-Mann–Okubo from the flavour fundamental `W`

Bean `qou-3oi0` (the full flavour decuplet, unblocked by the owner's answer to `qou-j3w6`,
2026-11-27, option A: the flavour fundamental `W` is an **axiom datum** with `Λ³W ≅ 𝟙`,
see `QOU.Core.FlavouredQuantumObservableUniverse`).  Stability epic, sibling S1.

## Reading after the 2026-12-05 owner ruling

The owner ruled that the axiom datum `W` is the **colour** fundamental and that the flavour
triple `u, d, s` is derived (two weights of `V` plus the generation-two down strand), so flavour
`SU(3)` is approximate (Greenberg 1964 `[greenberg1964]`). Items 2–6 below are weight and
matrix arithmetic on three labelled weights and hold verbatim for the derived triple; they are
the approximate-flavour statements. Item 1 ties the count `10` to `Λ³W ≅ 𝟙`, which is now the
colour volume form, so it counts the monomials of `Sym³` of the colour triple, not the baryon
decuplet. Identifier names are unchanged pending an owner decision on renaming.

## Tier

Everything here is tier **standard**: it is true of the defining representation of any
`SU(3)` and is not evidence for the framework.  It is a consequence of the *extended* axioms
(the postulated `W`), not of the single-fibre substrate.  What it adds over the earlier
arithmetic (`10 = 10`, `27 = 10 + 16 + 1`) is that the multiplets are read off **from `W`**:

1. `symCube_card_of_flavour_volume` — at a fibre where `Λ³W ≅ 𝟙` reads `C(n,3) = 1`, the
   symmetric cube of `W` has exactly `10` monomial basis vectors (`Sym (Fin n) 3`), and
   `adjoint_card_of_flavour_volume` — `End₀ W` has dimension `8`.
2. `symCube_weights_perm_decuplet` — the weights of the ten monomials of `Sym³ W`, with the
   quark weights `u, d, s`, are **exactly** the decuplet weights of
   `OctetWeightDegeneracy.decupletWeights` (as a multiset), `sss ↦ Ω⁻` included.
3. `tensorCube_weights_perm` — the weight multiset of `W^{⊗3}` (27 states) is
   decuplet + octet + octet + singlet.  Since the decuplet and singlet multisets are fixed
   by (2) and `Λ³`, the octet's weights, **with `(0,0)` twice** (`Λ`, `Σ⁰`), are forced.
4. `adjoint_weights_perm_octet` — the weights of `W ⊗ W^∨` are the octet's plus one
   `(0,0)` (the singlet): the meson octet and the baryon octet carry the same weights.
5. `isospin_symCube_weights_perm_delta` — restricted to `{u, d}` (`N = 2`) the symmetric
   cube gives only the four `Δ` weights: `Σ*, Ξ*, Ω⁻` need the third flavour.
6. `firstOrder_gmo_adjoint` — **GMO at operator level**: on `End W` with trace pairing, for
   the general first-order spurion operator
   `M_T(A) = α A + β (T A + A T) + γ (T A − A T)` with isospin-symmetric
   `T = diag(t, t, t_s)`, the squared-mass expectations satisfy
   `4 m_K = 3 m_η + m_π` (`K` averaged with `K̄`, which removes the `C`-odd `γ` term).
   No `(I, Y)` ansatz is assumed: the ansatz is what the operator produces.
   `secondOrder_gmo_defect` — adding the second-order spurion `ε T A T` moves
   `4 m_K − 3 m_η − m_π` by `−2 ε (t − t_s)²`: the sign is the sign of `ε`, which nothing
   here fixes.

## Conventions

Weights are `(2I₃, 3Y)` for a quark, so every entry is an integer: `u = (1, 1)`,
`d = (−1, 1)`, `s = (0, −2)`.  Baryon weights are compared with the file
`OctetWeightDegeneracy`'s `(2I₃, Y)` through `scale3 (a, b) = (a, 3b)`.  Generic
`[CommRing K]`: no `ℝ`, no measured value, no `sorry`.

-- Ref: [gellmann1962] Gell-Mann, Phys. Rev. 125 (1962) 1067
-- Ref: [okubo1962] Okubo, Prog. Theor. Phys. 27 (1962) 949
-/

/-! ## Naming note (owner ruling 2026-12-05, card option B)

Identifiers here say "flavour" (`flavourObj`, `flavourVolumeIso`, `Flavoured…`, `Flavour…`) for
historical reasons. The object `W` they name is the **colour** fundamental: the one rank-three axiom
datum with `Λ³W ≅ 𝟙`. The flavour triple `u, d, s` is derived (two weights of `V` plus the
generation-two down strand) and flavour `SU(3)` is approximate. Read every "flavour" identifier in this
file as "the rank-three colour object `W`". The names stay until the eightfold results are re-based on
the derived flavour triple (`docs/audits/2026-12-05-colour-vs-flavour-w.md`); the reader-facing term is
now "colour fundamental". No statement in this file changes.
-/

namespace QOU.Eightfold.FlavourFundamentalMultiplets

open QOU.Eightfold.OctetWeightDegeneracy
open QOU.QuantumObservableUniverse.VolumeFormDegree

/-! ## 1. Dimensions read off from the flavour volume form -/

/-- At a fibre where the flavour volume form reads `C(n,3) = 1`, `Sym³` of the fibre has a
monomial basis of exactly `10` elements. -/
theorem symCube_card_of_flavour_volume {n : ℕ} (h : extPowerDim n 3 = 1) :
    Fintype.card (Sym (Fin n) 3) = 10 := by
  have hn : n = 3 := degree_three_forces_rank_three h
  subst hn
  rw [Sym.card_sym_eq_choose]
  rfl

/-- `End₀ W` (traceless endomorphisms, the adjoint) has dimension `n² − 1 = 8`. -/
theorem adjoint_card_of_flavour_volume {n : ℕ} (h : extPowerDim n 3 = 1) :
    Fintype.card (Fin n × Fin n) - 1 = 8 := by
  have hn : n = 3 := degree_three_forces_rank_three h
  subst hn
  rfl

/-- At the single-fibre `N = 2` the symmetric cube has `4` monomials (the `Δ` quartet). -/
theorem symCube_card_of_rank_two {n : ℕ} (h : extPowerDim n 2 = 1) :
    Fintype.card (Sym (Fin n) 3) = 4 := by
  have hn : n = 2 := degree_two_forces_rank_two h
  subst hn
  rw [Sym.card_sym_eq_choose]
  rfl

/-! ## 2. Weights -/

/-- Quark weights `(2I₃, 3Y)`: `u = (1, 1)`, `d = (−1, 1)`, `s = (0, −2)`. -/
def quarkWeight : Fin 3 → Weight
  | 0 => (1, 1)
  | 1 => (-1, 1)
  | 2 => (0, -2)

/-- The quark weights sum to zero: the weight of `Λ³W` is trivial (the singlet). -/
theorem quarkWeight_sum : quarkWeight 0 + quarkWeight 1 + quarkWeight 2 = (0, 0) := by
  decide

/-- Weight of a three-quark state. -/
def tripleWeight (i j k : Fin 3) : Weight := quarkWeight i + quarkWeight j + quarkWeight k

/-- Rescale a baryon weight `(2I₃, Y)` to `(2I₃, 3Y)`. -/
def scale3 (w : Weight) : Weight := (w.1, 3 * w.2)

/-- All `27` ordered triples: the weight basis of `W^{⊗3}`. -/
def allTriples : List (Fin 3 × Fin 3 × Fin 3) :=
  (List.finRange 3).flatMap fun i => (List.finRange 3).flatMap fun j =>
    (List.finRange 3).map fun k => (i, j, k)

/-- Nondecreasing triples `i ≤ j ≤ k`: the monomial basis of `Sym³ W`. -/
def symTriples : List (Fin 3 × Fin 3 × Fin 3) :=
  allTriples.filter fun t => t.1 ≤ t.2.1 ∧ t.2.1 ≤ t.2.2

/-- Weight of a triple. -/
def weightOf (t : Fin 3 × Fin 3 × Fin 3) : Weight := tripleWeight t.1 t.2.1 t.2.2

theorem allTriples_length : allTriples.length = 27 := by decide

theorem symTriples_length : symTriples.length = 10 := by decide

/-- **The weights of `Sym³ W` are exactly the decuplet weights.** -/
theorem symCube_weights_perm_decuplet :
    (symTriples.map weightOf).Perm (decupletWeights.map scale3) := by
  decide

/-- `Ω⁻ = sss` is the unique monomial of `Sym³ W` at the decuplet weight `(0, −2)`. -/
theorem omega_minus_is_sss :
    symTriples.filter (fun t => weightOf t = scale3 (0, -2)) = [(2, 2, 2)] := by
  decide

/-- The singlet weight: `(0, 0)`, the weight of `Λ³W`. -/
def singletWeights : List Weight := [(0, 0)]

/-- **`W^{⊗3}` = decuplet + octet + octet + singlet at the level of weights.**  The two
`(0,0)` entries of each octet are `Λ` and `Σ⁰`. -/
theorem tensorCube_weights_perm :
    (allTriples.map weightOf).Perm
      ((decupletWeights ++ octetWeights ++ octetWeights ++ singletWeights).map scale3) := by
  decide

/-- Ordered pairs `(i, j)`: the weight basis of `W ⊗ W^∨` (quark `i`, antiquark `j`). -/
def allPairs : List (Fin 3 × Fin 3) :=
  (List.finRange 3).flatMap fun i => (List.finRange 3).map fun j => (i, j)

/-- Weight of quark `i` with antiquark `j`. -/
def pairWeight (p : Fin 3 × Fin 3) : Weight := quarkWeight p.1 - quarkWeight p.2

/-- **`W ⊗ W^∨` = octet + singlet at the level of weights**: the meson octet carries the
same weights as the baryon octet (both are the adjoint). -/
theorem adjoint_weights_perm_octet :
    (allPairs.map pairWeight).Perm ((octetWeights ++ singletWeights).map scale3) := by
  decide

/-- The zero weight has multiplicity `3` in `W ⊗ W^∨`: `π⁰`, `η₈` and the singlet `η₁`. -/
theorem adjoint_zero_weight_count :
    (allPairs.map pairWeight).count (0, 0) = 3 := by
  decide

/-! ## 3. What `N = 2` cannot see -/

/-- Nondecreasing triples in the isospin flavours `{u, d}` only. -/
def isospinSymTriples : List (Fin 3 × Fin 3 × Fin 3) :=
  symTriples.filter fun t => t.1 ≠ 2 ∧ t.2.1 ≠ 2 ∧ t.2.2 ≠ 2

/-- The `Δ` quartet weights `Δ⁺⁺, Δ⁺, Δ⁰, Δ⁻` in `(2I₃, Y)`. -/
def deltaWeights : List Weight := [(3, 1), (1, 1), (-1, 1), (-3, 1)]

/-- **With two flavours the symmetric cube is the `Δ` quartet only.** -/
theorem isospin_symCube_weights_perm_delta :
    (isospinSymTriples.map weightOf).Perm (deltaWeights.map scale3) := by
  decide

/-- The decuplet minus the `Δ` quartet is `Σ*, Ξ*, Ω⁻`, which all carry `s`. -/
theorem strange_decuplet_members_carry_s :
    ∀ t ∈ symTriples, t ∉ isospinSymTriples → (t.1 = 2 ∨ t.2.1 = 2 ∨ t.2.2 = 2) := by
  decide

/-! ## 4. Gell-Mann–Okubo at operator level on `End W` -/

section GMO

variable {K : Type*} [CommRing K]

open Matrix

/-- Isospin-symmetric first-order spurion `T = diag(t, t, t_s)`. -/
def spurion (t ts : K) : Matrix (Fin 3) (Fin 3) K := Matrix.diagonal ![t, t, ts]

/-- The general first-order operator on `End W`: identity, anticommutator and commutator
with the spurion. -/
def firstOrderOp (α β γ t ts : K) (A : Matrix (Fin 3) (Fin 3) K) : Matrix (Fin 3) (Fin 3) K :=
  α • A + β • (spurion t ts * A + A * spurion t ts) + γ • (spurion t ts * A - A * spurion t ts)

/-- Unnormalised expectation `tr(Aᵀ M A)` (real basis, trace pairing). -/
def expect (M : Matrix (Fin 3) (Fin 3) K → Matrix (Fin 3) (Fin 3) K)
    (A : Matrix (Fin 3) (Fin 3) K) : K :=
  (Aᵀ * M A).trace

/-- `π⁺ = u d̄`. -/
def piPlus : Matrix (Fin 3) (Fin 3) K := Matrix.single 0 1 1
/-- `K⁺ = u s̄`. -/
def kPlus : Matrix (Fin 3) (Fin 3) K := Matrix.single 0 2 1
/-- `K⁻ = s ū`. -/
def kMinus : Matrix (Fin 3) (Fin 3) K := Matrix.single 2 0 1
/-- `η₈ ∝ diag(1, 1, −2)` (norm `6`). -/
def eta8 : Matrix (Fin 3) (Fin 3) K := Matrix.diagonal ![1, 1, -2]

theorem expect_piPlus (α β γ t ts : K) :
    expect (firstOrderOp α β γ t ts) piPlus = α + 2 * β * t := by
  simp [expect, firstOrderOp, piPlus, spurion, Matrix.trace, Fin.sum_univ_three,
    Matrix.mul_apply, Matrix.single, Matrix.diagonal]
  ring

theorem expect_kPlus (α β γ t ts : K) :
    expect (firstOrderOp α β γ t ts) kPlus = α + β * (t + ts) + γ * (t - ts) := by
  simp [expect, firstOrderOp, kPlus, spurion, Matrix.trace, Fin.sum_univ_three,
    Matrix.mul_apply, Matrix.single, Matrix.diagonal]
  ring

theorem expect_kMinus (α β γ t ts : K) :
    expect (firstOrderOp α β γ t ts) kMinus = α + β * (t + ts) - γ * (t - ts) := by
  simp [expect, firstOrderOp, kMinus, spurion, Matrix.trace, Fin.sum_univ_three,
    Matrix.mul_apply, Matrix.single, Matrix.diagonal]
  ring

theorem expect_eta8 (α β γ t ts : K) :
    expect (firstOrderOp α β γ t ts) eta8 = 6 * α + β * (4 * t + 8 * ts) := by
  simp [expect, firstOrderOp, eta8, spurion, Matrix.trace, Fin.sum_univ_three,
    Matrix.mul_apply, Matrix.diagonal]
  ring

/-- **First-order GMO at operator level.**  With `m(A) = tr(Aᵀ M A) / tr(Aᵀ A)`
(norms `1, 1, 1, 6`) and `m_K = (m_{K⁺} + m_{K⁻}) / 2`, the relation `4 m_K = 3 m_η + m_π`
reads, denominators cleared, as below.  It holds for **every** `α, β, γ, t, t_s`: the
breaking strength `β`, the `C`-odd `γ` and the spurion values all cancel. -/
theorem firstOrder_gmo_adjoint (α β γ t ts : K) :
    4 * (expect (firstOrderOp α β γ t ts) kPlus + expect (firstOrderOp α β γ t ts) kMinus)
      = expect (firstOrderOp α β γ t ts) eta8 + 2 * expect (firstOrderOp α β γ t ts) piPlus := by
  rw [expect_kPlus, expect_kMinus, expect_eta8, expect_piPlus]
  ring

/-- The first-order operator plus the second-order spurion term `ε T A T`. -/
def secondOrderOp (α β γ ε t ts : K) (A : Matrix (Fin 3) (Fin 3) K) :
    Matrix (Fin 3) (Fin 3) K :=
  firstOrderOp α β γ t ts A + ε • (spurion t ts * A * spurion t ts)

/-- **Second-order GMO defect.**  The term `ε T A T` moves the cleared GMO combination by
`−4 ε (t − t_s)²` (that is `−2 ε (t − t_s)²` in `4 m_K − 3 m_η − m_π`).  Its sign is the sign
of `ε`; nothing in this file fixes `ε`, so this is a shape, not a prediction. -/
theorem secondOrder_gmo_defect (α β γ ε t ts : K) :
    4 * (expect (secondOrderOp α β γ ε t ts) kPlus + expect (secondOrderOp α β γ ε t ts) kMinus)
      - (expect (secondOrderOp α β γ ε t ts) eta8
          + 2 * expect (secondOrderOp α β γ ε t ts) piPlus)
      = -4 * ε * (t - ts) ^ 2 := by
  simp [expect, secondOrderOp, firstOrderOp, kPlus, kMinus, eta8, piPlus, spurion,
    Matrix.trace, Fin.sum_univ_three, Matrix.mul_apply, Matrix.single, Matrix.diagonal]
  ring

end GMO

end QOU.Eightfold.FlavourFundamentalMultiplets
