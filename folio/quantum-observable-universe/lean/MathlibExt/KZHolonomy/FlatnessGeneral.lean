import MathlibExt.KZHolonomy.GaudinCommute
import Mathlib.Tactic.Abel

/-!
# Flatness of the KZ form for any residues with the 4T relations

Step 2a of the higher-spin Drinfeld–Kohno plan
(`docs/audits/2026-12-20-drinfeld-kohno-higher-spin-plan.md`, bean `qou-86jb`).

`KZHolonomy.kzOp_commute` (`MathlibExt/KZHolonomy/GaudinCommute.lean`) proves that the KZ
operators commute, `[ω(u), ω(v)] = 0`, for residues `ρ(s_ab) − c` coming from a representation of
the symmetric group, using the permutation identity `(a b)(b d) = (b d)(d a)`. The spin-`j`
residues are not of that form (`QOU.Core.KZClusterResidues`). This file proves the same
statement for **any** family `Ω_ab` that is symmetric and satisfies the infinitesimal pure braid
(4T) relations. This is the sufficiency direction of Kohno's flatness criterion (4T implies
flatness); the converse is not formalised here:

* disjoint pairs commute, `[Ω_ab, Ω_cd] = 0`;
* `[Ω_ab, Ω_ad + Ω_bd] = 0` for distinct `a, b, d`.

The statement is ring-first. The scalars `k` form any commutative ring, and the two weight
families `x_ab`, `y_ab` (the values of `d log(z_a − z_b)` on two tangent vectors) enter only
through the identities they satisfy (`Arnold`): symmetry, vanishing on the diagonal, and the
Arnold relation. The one extra hypothesis is that `6` is a non-zero-divisor on `R`. It is an
artefact of the symmetrisation used in the proof, not a mathematical requirement: grouping
the terms by unordered triple gives the vanishing over any ring, which is not done here.
`kzOpOf_dlog_commute` (in `AlgebraicCurvatureAndBraidPerm`) specialises to
`x_ab = (u_a − u_b)/(z_a − z_b)` over a field of characteristic zero.

## Proof

The commutator `[ω(x), ω(y)]` is `Σ x_ab y_cd [Ω_ab, Ω_cd]`. Terms with disjoint or equal pairs
vanish, so only pairs sharing one index remain, and they collect into
`S = Σ_{a,b,d} x_ab y_bd K(a,b,d)` with `K(a,b,d) = [Ω_ab, Ω_bd]` (`kzOpOf_commute`, using
`sum_four` of `GaudinCommute`). The 4T relation makes `K` invariant under the rotation
`(a,b,d) ↦ (d,a,b)` (`K_cyc`), and symmetry makes it odd under the reversal
`(a,b,d) ↦ (d,b,a)` (`K_rev`). Reversal gives `2S = Σ coefW(a,b,d) K(a,b,d)`; summing the three
rotations gives `3 · 2S = Σ (coefW(a,b,d) + coefW(b,d,a) + coefW(d,a,b)) K(a,b,d)`, and that
bracket is the Arnold relation, `0`. So `6S = 0`, hence `S = 0`.

No analysis, no division, no measured values.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987), §1 (integrability of `Σ Ω_ab d log(z_a − z_b)`).
-- Ref: [kassel1995] Kassel, *Quantum groups*, XIX.2.
-/

set_option autoImplicit false

open Finset

namespace KZHolonomy.General

open KZHolonomy

variable {k : Type*} [CommRing k] {R : Type*} [Ring R] [Algebra k R] {n : ℕ}

/-- The KZ operator for arbitrary residues and weights: `Σ_{a,b} x_ab • Ω_ab`. -/
def kzOpOf (Ω : Fin n → Fin n → R) (x : Fin n → Fin n → k) : R :=
  ∑ a, ∑ b, x a b • Ω a b

/-- The 4T hypotheses: symmetry, disjoint commutation, and `[Ω_ab, Ω_ad + Ω_bd] = 0`. -/
structure FourT (Ω : Fin n → Fin n → R) : Prop where
  symm : ∀ a b, Ω a b = Ω b a
  disj : ∀ a b c d, a ≠ c → a ≠ d → b ≠ c → b ≠ d → Commute (Ω a b) (Ω c d)
  tri : ∀ a b d, a ≠ b → b ≠ d → a ≠ d → Commute (Ω a b) (Ω a d + Ω b d)

/-- The Arnold coefficient of the ordered triple `(a, b, d)`. -/
def coefW (x y : Fin n → Fin n → k) (a b d : Fin n) : k :=
  x a b * y b d - x d b * y b a

/-- The identities of the weights `d log(z_a − z_b)` that flatness uses. -/
structure Arnold (x y : Fin n → Fin n → k) : Prop where
  symm_x : ∀ a b, x a b = x b a
  symm_y : ∀ a b, y a b = y b a
  diag_x : ∀ a, x a a = 0
  diag_y : ∀ a, y a a = 0
  triple : ∀ a b d, a ≠ b → b ≠ d → a ≠ d →
    coefW x y a b d + coefW x y b d a + coefW x y d a b = 0

variable (Ω : Fin n → Fin n → R)

/-- A single term of the commutator. -/
def commTermOf (x y : Fin n → Fin n → k) (a b c d : Fin n) : R :=
  (x a b * y c d) • (Ω a b * Ω c d - Ω c d * Ω a b)

/-- `K(a,b,d) = [Ω_ab, Ω_bd]`. -/
def K (a b d : Fin n) : R := Ω a b * Ω b d - Ω b d * Ω a b

variable {Ω}

omit [CommRing k] [Algebra k R] in
theorem K_rev (hΩ : FourT Ω) (a b d : Fin n) : K Ω d b a = -K Ω a b d := by
  simp only [K, hΩ.symm d b, hΩ.symm b a]; abel

omit [CommRing k] [Algebra k R] in
theorem K_cyc (hΩ : FourT Ω) {a b d : Fin n} (hab : a ≠ b) (hbd : b ≠ d) (had : a ≠ d) :
    K Ω d a b = K Ω a b d := by
  have h := (hΩ.tri a b d hab hbd had).eq
  simp only [K, hΩ.symm d a]
  rw [mul_add, add_mul] at h
  rw [sub_eq_sub_iff_add_eq_add, ← h, add_comm]

variable {x y : Fin n → Fin n → k}

theorem commTermOf_swap₁ (hΩ : FourT Ω) (hw : Arnold x y) (a b c d : Fin n) :
    commTermOf Ω x y a b c d = commTermOf Ω x y b a c d := by
  simp only [commTermOf, hw.symm_x a b, hΩ.symm a b]

theorem commTermOf_swap₂ (hΩ : FourT Ω) (hw : Arnold x y) (a b c d : Fin n) :
    commTermOf Ω x y a b c d = commTermOf Ω x y a b d c := by
  simp only [commTermOf, hw.symm_y c d, hΩ.symm c d]

theorem commTermOf_split (hΩ : FourT Ω) (hw : Arnold x y) (a b c d : Fin n) :
    commTermOf Ω x y a b c d =
      (if c = b then commTermOf Ω x y a b c d else 0) +
        (if c = a then commTermOf Ω x y a b c d else 0) +
        (if d = a then commTermOf Ω x y a b c d else 0) +
        (if d = b then commTermOf Ω x y a b c d else 0) := by
  by_cases hab : a = b
  · subst hab; simp [commTermOf, hw.diag_x]
  by_cases hcd : c = d
  · subst hcd; simp [commTermOf, hw.diag_y]
  have hT : ∀ (h : c = b ∧ d = a ∨ c = a ∧ d = b ∨ (c ≠ a ∧ c ≠ b ∧ d ≠ a ∧ d ≠ b)),
      commTermOf Ω x y a b c d = 0 := by
    intro h
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨h1, h2, h3, h4⟩
    · simp [commTermOf, hΩ.symm c d]
    · simp [commTermOf]
    · simp only [commTermOf]
      rw [(hΩ.disj a b c d (Ne.symm h1) (Ne.symm h3) (Ne.symm h2) (Ne.symm h4)).eq, sub_self,
        smul_zero]
  by_cases h : c = b ∧ d = a ∨ c = a ∧ d = b ∨ (c ≠ a ∧ c ≠ b ∧ d ≠ a ∧ d ≠ b)
  · rw [hT h]; simp
  · split_ifs <;> subst_vars <;> simp_all

theorem kzOpOf_sub (x y : Fin n → Fin n → k) :
    kzOpOf Ω x * kzOpOf Ω y - kzOpOf Ω y * kzOpOf Ω x =
      ∑ a, ∑ b, ∑ c, ∑ d, commTermOf Ω x y a b c d := by
  have h1 : kzOpOf Ω x * kzOpOf Ω y = ∑ a, ∑ b, ∑ c, ∑ d,
      (x a b * y c d) • (Ω a b * Ω c d) := by
    simp only [kzOpOf, Finset.sum_mul, Finset.mul_sum, smul_mul_smul_comm]
    exact sum4_swap (fun a b c d => (x a b * y c d) • (Ω a b * Ω c d))
  have h2 : kzOpOf Ω y * kzOpOf Ω x = ∑ a, ∑ b, ∑ c, ∑ d,
      (x a b * y c d) • (Ω c d * Ω a b) := by
    simp only [kzOpOf, Finset.sum_mul, Finset.mul_sum, smul_mul_smul_comm]
    simp only [mul_comm (y _ _)]
  rw [h1, h2]
  simp only [commTermOf, smul_sub, Finset.sum_sub_distrib]

/-- **The diagonal sum vanishes**: `Σ_{a,b,d} x_ab y_bd [Ω_ab, Ω_bd] = 0`, when `6` is a
non-zero-divisor on `R` (a hypothesis of this proof, not of the statement's truth). -/
theorem diag_sum_zero (hΩ : FourT Ω) (hw : Arnold x y) (h6 : IsSMulRegular R (6 : k)) :
    ∑ a, ∑ b, ∑ d, commTermOf Ω x y a b b d = 0 := by
  set S := ∑ a, ∑ b, ∑ d, commTermOf Ω x y a b b d
  have hS' : S = ∑ a, ∑ b, ∑ d, (x a b * y b d) • K Ω a b d := rfl
  -- reversal: `2S = Σ coefW · K`
  have h2 : S + S = ∑ a, ∑ b, ∑ d, coefW x y a b d • K Ω a b d := by
    conv_lhs => arg 2; rw [hS', sum_rev]
    rw [hS', ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun b _ => ?_
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun d _ => ?_
    simp only [K_rev hΩ a b d, coefW, smul_neg, sub_eq_add_neg, add_smul, neg_smul]
  -- rotation: the three rotations of each triple cancel by the Arnold relation
  set T := ∑ a, ∑ b, ∑ d, coefW x y a b d • K Ω a b d
  have hcyc : ∀ a b d : Fin n, coefW x y a b d • K Ω a b d + coefW x y b d a • K Ω b d a +
      coefW x y d a b • K Ω d a b = 0 := by
    intro a b d
    by_cases hab : a = b
    · subst hab; simp [coefW, hw.diag_x, hw.diag_y]
    by_cases hbd : b = d
    · subst hbd; simp [coefW, hw.diag_x, hw.diag_y]
    by_cases had : a = d
    · subst had; simp [coefW, hw.diag_x, hw.diag_y]
    have e1 : K Ω b d a = K Ω a b d :=
      (K_cyc hΩ (a := b) (b := d) (d := a) hbd (Ne.symm had) (Ne.symm hab)).symm
    have e2 : K Ω d a b = K Ω a b d := K_cyc hΩ hab hbd had
    rw [e1, e2, ← add_smul, ← add_smul, hw.triple a b d hab hbd had, zero_smul]
  have h3 : T + T + T = 0 := by
    have e1 := sum_cyc (fun a b d => coefW x y a b d • K Ω a b d)
    have e2 := sum_cyc (fun a b d => coefW x y b d a • K Ω b d a)
    (try simp only at e1 e2)
    calc T + T + T
        = ∑ a, ∑ b, ∑ d, coefW x y a b d • K Ω a b d +
            ∑ a, ∑ b, ∑ d, coefW x y b d a • K Ω b d a +
            ∑ a, ∑ b, ∑ d, coefW x y d a b • K Ω d a b := by rw [← e2, ← e1]
      _ = 0 := by simp only [← Finset.sum_add_distrib, hcyc, Finset.sum_const_zero]
  have h6S : (6 : k) • S = (6 : k) • 0 := by
    have : (6 : k) • S = (S + S) + (S + S) + (S + S) := by
      rw [show (6 : k) = 1 + 1 + 1 + 1 + 1 + 1 by norm_num]; simp only [add_smul, one_smul]; abel
    rw [this, h2, h3, smul_zero]
  exact h6 h6S

/-- **4T implies flatness** (sufficiency in Kohno's criterion): for residues with the 4T relations and weights with the
Arnold identities, the KZ operators commute. -/
theorem kzOpOf_commute (hΩ : FourT Ω) (hw : Arnold x y) (h6 : IsSMulRegular R (6 : k)) :
    kzOpOf Ω x * kzOpOf Ω y = kzOpOf Ω y * kzOpOf Ω x := by
  rw [← sub_eq_zero, kzOpOf_sub]
  rw [Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    sum_four _ a b (fun c d => commTermOf_split hΩ hw a b c d)]
  simp only [Finset.sum_add_distrib]
  have hS := diag_sum_zero hΩ hw h6
  have h2 : ∑ a, ∑ b, ∑ d, commTermOf Ω x y a b a d = 0 := by
    rw [Finset.sum_comm, ← hS]
    exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
      Finset.sum_congr rfl fun d _ => commTermOf_swap₁ hΩ hw b a b d
  have h3 : ∑ a, ∑ b, ∑ c, commTermOf Ω x y a b c a = 0 := by
    rw [← h2]
    exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
      Finset.sum_congr rfl fun c _ => commTermOf_swap₂ hΩ hw a b c a
  have h4 : ∑ a, ∑ b, ∑ c, commTermOf Ω x y a b c b = 0 := by
    rw [← hS]
    exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
      Finset.sum_congr rfl fun c _ => commTermOf_swap₂ hΩ hw a b c b
  rw [hS, h2, h3, h4]
  simp

end KZHolonomy.General
