/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Algebra.Subalgebra.Lattice
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Tactic.LinearCombination

/-!
# The circle shared by Bring's surface and the Podleś spheres (bean `qou-geou`)

Audit: `docs/audits/2026-12-27-hbar-and-q-on-the-shared-circle.md`.
Everything is over a commutative ring; operators on `Rⁿ` are given as maps
of functions `Fin n → R`, and `linear` says that they are linear.
`q` is a unit, `ζ` a unit, `n` the number of states, `c` the Podleś parameter.

1. `forced_root` : if `A` depends only on a rotation of order `m`, the relation `x A = q² A x`
   forces `(q²)^m = 1`.
2. `podles_*`, `rot_*` : for every unit `q` and every `n` there are operators on `Rⁿ` that satisfy
   the Podleś relations and commute as they should with a rotation by any `ζ`.
   The sphere parameter is then `c = -s(1 - s)` with `s (1 + q^(2n)) = 1`.
3. `param_eq` : that `c` satisfies `c (1 + q^(2n))² = -q^(2n)`.
4. `match_both_poles`, `ramified_kills`, `match_through_ramified`, `even_and_linear` :
   the first-order comparison.
-/

namespace QOU.QuantumGroup.BringSharedCircle

section Forced
variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

theorem pow_rel {u : R} {x A : E} (h : x * A = u • (A * x)) (m : ℕ) :
    x ^ m * A = u ^ m • (A * x ^ m) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [pow_succ', mul_assoc, ih, mul_smul_comm, ← mul_assoc, h, smul_mul_assoc, smul_smul,
      mul_assoc, ← pow_succ', ← pow_succ]

/-- `ρ` rotates `x` by `ζ` with `ζ^m = 1`, and `A` is built from `ρ` alone.  Then the Podleś
relation `x A = u A x` (with `u = q²`) forces `u^m = 1`, up to the factor `A x^m`. -/
theorem forced_root {u ζ : R} {m : ℕ} (hζ : ζ ^ m = 1) {x ρ A : E}
    (hρ : x * ρ = ζ • (ρ * x)) (hA : A ∈ Algebra.adjoin R {ρ}) (h : x * A = u • (A * x)) :
    (u ^ m - 1) • (A * x ^ m) = 0 := by
  have hc : Commute (x ^ m) ρ := by
    have := pow_rel hρ m
    rwa [hζ, one_smul] at this
  have h2 := pow_rel h m
  have hcA : Commute (x ^ m) A := by
    clear h h2
    induction hA using Algebra.adjoin_induction with
    | mem y hy => rw [Set.mem_singleton_iff.1 hy]; exact hc
    | algebraMap r => exact (Algebra.commutes r (x ^ m)).symm
    | add a b _ _ ha hb => exact ha.add_right hb
    | mul a b _ _ ha hb => exact ha.mul_right hb
  rw [hcA.eq] at h2
  rw [sub_smul, one_smul, ← h2, sub_self]
end Forced

section Model
variable {R : Type*} [CommRing R] (q ζ : Rˣ) (n : ℕ) (s : R)

/-- `A` has eigenvalues `s, s q², …, s q^(2(n-1))`. -/
def A (f : Fin n → R) : Fin n → R := fun k => s * (q : R) ^ (2 * k.1) * f k

/-- The rotation, with eigenvalues `1, ζ, …, ζ^(n-1)`. -/
def rot (f : Fin n → R) : Fin n → R := fun k => (ζ : R) ^ k.1 * f k

/-- The raising operator `e_k ↦ e_(k+1)`. -/
def y (f : Fin n → R) : Fin n → R := fun k =>
  if _h : 0 < k.1 then f ⟨k.1 - 1, by omega⟩ else 0

/-- The lowering operator `e_(k+1) ↦ (c + a - a²) e_k`, `a = s q^(2(k+1))`, `c = -s(1-s)`. -/
def x (f : Fin n → R) : Fin n → R := fun k =>
  if h : k.1 + 1 < n then
    (-(s * (1 - s)) + s * (q : R) ^ (2 * (k.1 + 1)) - (s * (q : R) ^ (2 * (k.1 + 1))) ^ 2)
      * f ⟨k.1 + 1, h⟩ else 0

/-- All four operators are linear over `R`. -/
theorem linear (r : R) (f g : Fin n → R) :
    A q n s (r • f + g) = r • A q n s f + A q n s g ∧
    rot ζ n (r • f + g) = r • rot ζ n f + rot ζ n g ∧
    y n (r • f + g) = r • y n f + y n g ∧
    x q n s (r • f + g) = r • x q n s f + x q n s g := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> funext k
  · simp [A]; ring
  · simp [rot]; ring
  · by_cases h : 0 < k.1 <;> simp [y, h]
  · by_cases h : k.1 + 1 < n <;> simp [x, h]; ring

theorem podles_xA (f : Fin n → R) :
    x q n s (A q n s f) = (q : R) ^ 2 • A q n s (x q n s f) := by
  funext k
  by_cases h : k.1 + 1 < n <;> simp [x, A, h]
  ring

theorem podles_Ay (f : Fin n → R) :
    A q n s (y n f) = (q : R) ^ 2 • y n (A q n s f) := by
  funext k
  by_cases h : 0 < k.1
  · obtain ⟨j, hj⟩ : ∃ j, k.1 = j + 1 := ⟨k.1 - 1, by omega⟩
    simp [y, A, hj]; ring
  · simp [y, A, h]

theorem podles_yx (f : Fin n → R) :
    y n (x q n s f) = (-(s * (1 - s))) • f + A q n s f - A q n s (A q n s f) := by
  funext k
  by_cases h : 0 < k.1
  · obtain ⟨j, hj⟩ : ∃ j, k.1 = j + 1 := ⟨k.1 - 1, by omega⟩
    have hk : (⟨j + 1, by omega⟩ : Fin n) = k := Fin.ext hj.symm
    have hn : j + 1 < n := by omega
    simp [y, x, A, hj, hn, hk]; ring
  · have h0 : k.1 = 0 := by omega
    simp [y, A, h0]; ring

/-- The last relation needs the size condition `s (1 + q^(2n)) = 1`. -/
theorem podles_xy (hs : s * (1 + (q : R) ^ (2 * n)) = 1) (f : Fin n → R) :
    x q n s (y n f) = (-(s * (1 - s))) • f + (q : R) ^ 2 • A q n s f
      - (q : R) ^ 4 • A q n s (A q n s f) := by
  funext k
  by_cases h : k.1 + 1 < n
  · simp [y, x, A, h]; ring
  · have hk : n = k.1 + 1 := by omega
    have hs' : s * (1 + (q : R) ^ (2 * (k.1 + 1))) = 1 := by rw [← hk]; exact hs
    simp [x, A, h]
    linear_combination (s * (q : R) ^ (2 * (k.1 + 1)) - s) * f k * hs'

theorem rot_comm_A (f : Fin n → R) : rot ζ n (A q n s f) = A q n s (rot ζ n f) := by
  funext k; simp [rot, A]; ring

theorem rot_y (f : Fin n → R) : rot ζ n (y n f) = (ζ : R) • y n (rot ζ n f) := by
  funext k
  by_cases h : 0 < k.1
  · obtain ⟨j, hj⟩ : ∃ j, k.1 = j + 1 := ⟨k.1 - 1, by omega⟩
    simp [y, rot, hj]; ring
  · simp [y, rot, h]

theorem rot_x (f : Fin n → R) : x q n s (rot ζ n f) = (ζ : R) • rot ζ n (x q n s f) := by
  funext k
  by_cases h : k.1 + 1 < n <;> simp [x, rot, h]
  ring

/-- The sphere parameter `c = -s(1-s)` as a function of `q` and `n`. -/
theorem param_eq (hs : s * (1 + (q : R) ^ (2 * n)) = 1) :
    (-(s * (1 - s))) * (1 + (q : R) ^ (2 * n)) ^ 2 = -(q : R) ^ (2 * n) := by
  linear_combination (s * (1 + (q : R) ^ (2 * n)) + 1 - (1 + (q : R) ^ (2 * n))) * hs

/-- The standard sphere `c = 0` is never reached by a nonzero finite model. -/
theorem standard_excluded (hs : s * (1 + (q : R) ^ (2 * n)) = 1) (hc : -(s * (1 - s)) = 0) :
    Subsingleton R := by
  have h := param_eq q n s hs
  rw [hc, zero_mul] at h
  have hu : IsUnit ((q : R) ^ (2 * n)) := q.isUnit.pow _
  have h0 : (q : R) ^ (2 * n) = 0 := by linear_combination h
  rw [h0] at hu
  exact subsingleton_of_zero_eq_one (isUnit_zero_iff.1 hu)
end Model

section FirstOrder
variable {R : Type*} [CommRing R]

/-- The bracket is `(a + b x₃)` times the round one.  If the same `ħ J` is matched at the two poles
`x₃ = ±1`, which the half-turn exchanges, the axis term `b` vanishes. -/
theorem match_both_poles {ħ J a b : R} (h2 : IsLeftRegular (2 : R))
    (hN : ħ * J = a + b) (hS : ħ * J = a - b) : b = 0 :=
  h2 (show 2 * b = 2 * 0 by linear_combination hS - hN)

/-- A derivation, followed by evaluation at a point where `s` vanishes, kills `s² u`. -/
theorem ramified_kills {S : Type*} [CommRing S] [Algebra R S] (D : Derivation R S S)
    (ev : S →+* R) {s : S} (hs : ev s = 0) (u : S) : ev (D (s ^ 2 * u)) = 0 := by
  simp [Derivation.leibniz, pow_two, hs]

/-- One pole has a ramified and an unramified point of Bring above it.  The first forces the bracket
`a + b` to vanish there, the second then forces `ħ J = 0`. -/
theorem match_through_ramified {ħ J a b : R} (hJ : IsRightRegular J)
    (hram : a + b = 0) (hunram : ħ * J = a + b) : ħ = 0 :=
  hJ (show ħ * J = 0 * J by rw [hunram, hram, zero_mul])

/-- `ħ = k l` to first order (`l = log q`), and unchanged when `q` becomes `1/q`: then `k l = 0`. -/
theorem even_and_linear {k l : R} (h2 : IsLeftRegular (2 : R)) (h : k * l = k * (-l)) :
    k * l = 0 :=
  h2 (show 2 * (k * l) = 2 * 0 by linear_combination h)
end FirstOrder
end QOU.QuantumGroup.BringSharedCircle
