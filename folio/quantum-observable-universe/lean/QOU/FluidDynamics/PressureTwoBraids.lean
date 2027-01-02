import Mathlib.Algebra.Ring.Int.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Quantum pressure with only two braids

Companion of `docs/audits/2027-01-02-pressure-with-two-braids.md`.

Over a commutative ring `R`, with no division. A unit is a pair `u, u'` with
`u * u' = 1`; the pressure of `u` is `P u u' = u + u' - 2`
(`rem:braided-monodromy-pressure`).

* one crossing, on its two eigenvalues `q` and `-q⁻¹`: the pressure depends on
  the state; a full turn has pressure `h² = (q - q⁻¹)²` on both;
* a unit `u`: `P u u' = P u' u` and `(u - u')² = P (P + 4)`;
* the line with its dual: a chain over `ℤ` with every vertex of degree two.
  The amplitude `λⁿ` is source-free everywhere exactly for the shunt
  `P λ λ'`, which is `0` at `λ = 1`;
* with no shunt, a unit charge has the response `C - |n|` (up to the factor
  two, no division), so the grounding constant `C` is free and a grounded
  chain of radius `N + 1` gives `N + 1`; for that kernel a neutral pair has
  the finite energy `2|m|`;
* with the shunt `P λ λ'` on the chain over `ℤ`, the response is
  `c` with `c * (λ - λ') = 1`.
-/

namespace QOU.FluidDynamics.PressureTwoBraids

variable {R : Type*} [CommRing R]

/-- The pressure of a unit `u` with inverse `u'`. -/
def P (u u' : R) : R := u + u' - 2

theorem P_one : P (1 : R) 1 = 0 := by unfold P; ring

theorem P_symm (u u' : R) : P u u' = P u' u := by unfold P; ring

/-- `(u - u')² = P (P + 4)` for a unit. -/
theorem sq_sub_eq (u u' : R) (h : u * u' = 1) :
    (u - u') ^ 2 = P u u' * (P u u' + 4) := by
  unfold P; linear_combination (-4 : R) * h

/-- One crossing on its symmetric eigenvalue `q`: `q · P = (q - 1)²`. -/
theorem crossing_symmetric (q t : R) (h : q * t = 1) :
    q * P q t = (q - 1) ^ 2 := by
  unfold P; linear_combination h

/-- One crossing on its antisymmetric eigenvalue `-q⁻¹`: `q · P = -(q + 1)²`. -/
theorem crossing_antisymmetric (q t : R) (h : q * t = 1) :
    q * P (-t) (-q) = -(q + 1) ^ 2 := by
  unfold P; linear_combination (-1 : R) * h

/-- A full turn on the symmetric eigenvalue: `P (q²) = (q - q⁻¹)²`. -/
theorem full_turn_symmetric (q t : R) (h : q * t = 1) :
    P (q ^ 2) (t ^ 2) = (q - t) ^ 2 := by
  unfold P; linear_combination (2 : R) * h

/-- A full turn on the antisymmetric eigenvalue: the same value. -/
theorem full_turn_antisymmetric (q t : R) (h : q * t = 1) :
    P ((-t) ^ 2) ((-q) ^ 2) = (q - t) ^ 2 := by
  unfold P; linear_combination (2 : R) * h

/-- The two eigenvalues of one crossing give different pressures unless
`2 (q² + 1) = 0`: their difference times `q` is `2 (q² + 1)`. -/
theorem crossing_states_differ (q t : R) (h : q * t = 1) :
    q * P q t - q * P (-t) (-q) = 2 * (q ^ 2 + 1) := by
  rw [crossing_symmetric q t h, crossing_antisymmetric q t h]; ring

/-! ## The line with its dual: a chain over `ℤ` -/

/-- The operator `L + m²` on the chain over `ℤ`, every vertex of degree two. -/
def chainOp (m2 : R) (a : ℤ → R) (n : ℤ) : R :=
  2 * a n - a (n - 1) - a (n + 1) + m2 * a n

/-- On an amplitude obeying the fusion rule of `X = L ⊕ L*`, the operator is
multiplication by `2 + m² - d_X`. -/
theorem chain_fusion_defect (m2 dX : R) (a : ℤ → R)
    (hfus : ∀ n, a (n - 1) + a (n + 1) = dX * a n) (n : ℤ) :
    chainOp m2 a n = (2 + m2 - dX) * a n := by
  unfold chainOp; linear_combination (-1 : R) * hfus n

/-- The amplitude `λⁿ`, written with `λ'` for negative `n`. -/
def powZ (l l' : R) (n : ℤ) : R := if 0 ≤ n then l ^ n.natAbs else l' ^ n.natAbs

theorem powZ_nat (l l' : R) (k : ℕ) : powZ l l' (k : ℤ) = l ^ k := by
  unfold powZ; simp

theorem powZ_neg (l l' : R) (k : ℕ) : powZ l l' (-((k : ℤ) + 1)) = l' ^ (k + 1) := by
  unfold powZ
  have h1 : ¬ (0 : ℤ) ≤ -((k : ℤ) + 1) := by omega
  have h2 : (-((k : ℤ) + 1)).natAbs = k + 1 := by omega
  simp only [h1, h2, ite_false]

/-- `powZ` obeys the fusion rule of `X = L ⊕ L*` with `d_X = λ + λ'`. -/
theorem powZ_fusion (l l' : R) (h : l * l' = 1) (n : ℤ) :
    powZ l l' (n - 1) + powZ l l' (n + 1) = (l + l') * powZ l l' n := by
  rcases lt_trichotomy n 0 with hn | hn | hn
  · obtain ⟨k, rfl⟩ : ∃ k : ℕ, n = -((k : ℤ) + 1) := ⟨n.natAbs - 1, by omega⟩
    have e1 : -((k : ℤ) + 1) - 1 = -(((k + 1 : ℕ) : ℤ) + 1) := by omega
    rw [e1, powZ_neg, powZ_neg]
    rcases k with _ | k
    · have e2 : -(((0 : ℕ) : ℤ) + 1) + 1 = ((0 : ℕ) : ℤ) := by omega
      rw [e2, powZ_nat]; linear_combination (-1 : R) * h
    · have e2 : -(((k + 1 : ℕ) : ℤ) + 1) + 1 = -((k : ℤ) + 1) := by omega
      rw [e2, powZ_neg]; linear_combination (-(l' ^ (k + 1))) * h
  · subst hn
    have e1 : (0 : ℤ) - 1 = -(((0 : ℕ) : ℤ) + 1) := by omega
    have e2 : (0 : ℤ) + 1 = ((1 : ℕ) : ℤ) := by omega
    have e0 : (0 : ℤ) = ((0 : ℕ) : ℤ) := by omega
    rw [e1, e2, powZ_neg, powZ_nat, e0, powZ_nat]; ring
  · obtain ⟨k, rfl⟩ : ∃ k : ℕ, n = (k : ℤ) + 1 := ⟨n.natAbs - 1, by omega⟩
    have e1 : (k : ℤ) + 1 - 1 = ((k : ℕ) : ℤ) := by omega
    have e2 : (k : ℤ) + 1 + 1 = ((k + 2 : ℕ) : ℤ) := by omega
    have e0 : (k : ℤ) + 1 = ((k + 1 : ℕ) : ℤ) := by omega
    rw [e1, e2, e0, powZ_nat, powZ_nat, powZ_nat]
    linear_combination (-(l ^ k)) * h

theorem chain_source_free (l l' : R) (h : l * l' = 1) (n : ℤ) :
    chainOp (P l l') (powZ l l') n = 0 := by
  rw [chain_fusion_defect (P l l') (l + l') (powZ l l') (powZ_fusion l l' h) n]
  unfold P; ring

/-- At `λ = 1` the forced shunt of the line with its dual is zero. -/
theorem line_shunt_zero : P (1 : R) 1 = 0 := P_one

/-- The forced shunt is unique where the amplitude is not a zero divisor. -/
theorem chain_shunt_unique (m2 dX : R) (a : ℤ → R)
    (hfus : ∀ n, a (n - 1) + a (n + 1) = dX * a n) (n : ℤ)
    (hnz : ∀ r : R, r * a n = 0 → r = 0) (hsf : chainOp m2 a n = 0) :
    m2 = dX - 2 := by
  rw [chain_fusion_defect m2 dX a hfus n] at hsf
  have := hnz _ hsf; linear_combination this

/-! ## Responses to a unit charge -/

/-- Twice the response with no shunt: `C - |n|`. -/
def noShunt (C : R) (n : ℤ) : R := C - (n.natAbs : R)

theorem noShunt_at_zero (C : R) : chainOp 0 (noShunt C) 0 = 2 := by
  unfold chainOp noShunt; norm_num; ring

theorem noShunt_away (C : R) (n : ℤ) (hn : n ≠ 0) : chainOp 0 (noShunt C) n = 0 := by
  unfold chainOp noShunt
  rcases lt_trichotomy n 0 with hn' | hn' | hn'
  · obtain ⟨k, rfl⟩ : ∃ k : ℕ, n = -((k : ℤ) + 1) := ⟨n.natAbs - 1, by omega⟩
    have a1 : (-((k : ℤ) + 1) - 1).natAbs = k + 2 := by omega
    have a0 : (-((k : ℤ) + 1)).natAbs = k + 1 := by omega
    have a2 : (-((k : ℤ) + 1) + 1).natAbs = k := by omega
    rw [a1, a0, a2]; push_cast; ring
  · exact absurd hn' hn
  · obtain ⟨k, rfl⟩ : ∃ k : ℕ, n = (k : ℤ) + 1 := ⟨n.natAbs - 1, by omega⟩
    have a1 : ((k : ℤ) + 1 + 1).natAbs = k + 2 := by omega
    have a0 : ((k : ℤ) + 1).natAbs = k + 1 := by omega
    have a2 : ((k : ℤ) + 1 - 1).natAbs = k := by omega
    rw [a1, a0, a2]; push_cast; ring

/-- Grounded at distance `N + 1` (the value there is `0`), twice the response at
the charge is `N + 1`: it grows with the size of the graph. -/
theorem grounded_response (N : ℕ) :
    noShunt ((N + 1 : ℕ) : R) ((N + 1 : ℕ) : ℤ) = 0 ∧
      noShunt ((N + 1 : ℕ) : R) 0 = ((N + 1 : ℕ) : R) := by
  have e : (((N + 1 : ℕ) : ℤ)).natAbs = N + 1 := by omega
  unfold noShunt; rw [e]; simp

/-- A neutral pair, `+1` at `0` and `-1` at `m`: twice its energy is `2|m|`
for the kernel `C - |x - y|`, whatever `C` is. -/
theorem dipole_energy (C : R) (m : ℤ) :
    noShunt C 0 + noShunt C 0 - 2 * noShunt C m = 2 * (m.natAbs : R) := by
  unfold noShunt; simp; ring

/-- With the shunt `P λ λ'` on the chain over `ℤ`, the profile `c λ'^{|n|}`
answers a unit charge at `0` when `c (λ - λ') = 1`. -/
def shunted (l' c : R) (n : ℤ) : R := c * l' ^ n.natAbs

theorem shunted_at_zero (l l' c : R) :
    chainOp (P l l') (shunted l' c) 0 = c * (l - l') := by
  unfold chainOp shunted P; norm_num; ring

theorem shunted_away (l l' c : R) (h : l * l' = 1) (n : ℤ) (hn : n ≠ 0) :
    chainOp (P l l') (shunted l' c) n = 0 := by
  unfold chainOp shunted P
  rcases lt_trichotomy n 0 with hn' | hn' | hn'
  · obtain ⟨k, rfl⟩ : ∃ k : ℕ, n = -((k : ℤ) + 1) := ⟨n.natAbs - 1, by omega⟩
    have a1 : (-((k : ℤ) + 1) - 1).natAbs = k + 2 := by omega
    have a0 : (-((k : ℤ) + 1)).natAbs = k + 1 := by omega
    have a2 : (-((k : ℤ) + 1) + 1).natAbs = k := by omega
    rw [a1, a0, a2]; linear_combination (c * l' ^ k) * h
  · exact absurd hn' hn
  · obtain ⟨k, rfl⟩ : ∃ k : ℕ, n = (k : ℤ) + 1 := ⟨n.natAbs - 1, by omega⟩
    have a1 : ((k : ℤ) + 1 + 1).natAbs = k + 2 := by omega
    have a0 : ((k : ℤ) + 1).natAbs = k + 1 := by omega
    have a2 : ((k : ℤ) + 1 - 1).natAbs = k := by omega
    rw [a1, a0, a2]; linear_combination (c * l' ^ k) * h

end QOU.FluidDynamics.PressureTwoBraids
