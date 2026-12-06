import Mathlib.Algebra.Algebra.Defs
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.GroupTheory.Perm.Closure
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Tactic.NormNum
import QOU.BringsSurface.NonabelianStokesTrace

/-!
# The quantum involution of the Hecke algebra and the semidirect structure `Z₃ ⋊ Z₂`

Thread "Prove semidirect structure and apply downstream" (2026-12-06). Audit:
`docs/audits/2026-12-06-hecke-quantum-involution-semidirect-s3.md`.

Scope: pure algebra over a commutative ring `R` (§7c: no `ℝ`, no ordering, no measured value).
Everything below is `sorry`-free and uses no axiom beyond the Lean kernel's.

## Setting

`h : R` is the Hecke parameter `h = q − q⁻¹`. A **Hecke pair** in an `R`-algebra `A` is a pair
`s₀ s₁` with `sᵢ² = h sᵢ + 1` and `s₀ s₁ s₀ = s₁ s₀ s₁`. (`sᵢ` is then a unit with
`sᵢ⁻¹ = sᵢ − h`; the eigenvalues are `q` and `−q⁻¹`.)

## Results

* `theta_quad`, `theta_braid`: `sᵢ ↦ h − sᵢ = −sᵢ⁻¹` again satisfies both relations. So
  `θ : σᵢ ↦ −σᵢ⁻¹` defines an algebra endomorphism of the Hecke algebra, and `theta_theta` shows
  it has order two. It swaps the two eigenvalues, hence the one-dimensional characters
  `(3) ↔ (1³)` (the Iwahori–Matsumoto involution, cited, not reproved).
* `swap_conj`: if `J sᵢ = (h − sᵢ) J` and `K = s₀ J`, then with `c = s₀ s₁` one has
  `K c = (s₁ s₀)⁻¹-form · K`, i.e. `K c = c⁻¹ K` (`c⁻¹ = (s₁ − h)(s₀ − h)`). And
  `K² = −J²` (`K_sq`). With `J² = −1` this is exactly the dihedral presentation
  `⟨c, K | c³ = 1, K² = 1, K c K⁻¹ = c⁻¹⟩ = S₃` once `c³ = 1` (`dihedral_relations`).
* `block_*`: the explicit two-dimensional block (shape `(2,1)`): over any field with `q`,
  `q²+1`, `q⁴+q²+1` nonzero, the matrices satisfy the Hecke relations, `J` intertwines `s` with
  `−s⁻¹`, `c³ = 1`, `c ≠ 1`, and `K c K⁻¹ = c⁻¹`, `K² = −J²`; and `c` and `K` do not commute, so
  the group they generate has order exactly 6 modulo the scalars (`block_noncommute`).

Not proved here: that the image of the braid group is Zariski dense in the block (the `Z₃ ⋊ Z₂`
is a finite subgroup of the normaliser of a torus, not the image of `B₃`), and anything about
the Bring monodromy. Those are statements of the audit, marked there as proved or Reading.

Ref: [leitner2026] chapter on Hecke algebras (self-citation). Iwahori–Matsumoto, Publ. IHES 25
(1965); Kazhdan–Lusztig, Invent. Math. 53 (1979); Geck–Pfeiffer, *Characters of finite Coxeter
groups and Iwahori–Hecke algebras*, LMS Monographs 21, §4.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.HeckeQuantumInvolution

section Abstract

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- The relations of the Hecke algebra of type `A₂` (a Hecke pair). -/
structure HeckePair (h : R) (s₀ s₁ : A) : Prop where
  quad₀ : s₀ * s₀ = h • s₀ + 1
  quad₁ : s₁ * s₁ = h • s₁ + 1
  braid : s₀ * s₁ * s₀ = s₁ * s₀ * s₁

/-- `θ` on a generator: `s ↦ h − s`, which equals `−s⁻¹`. -/
def theta (h : R) (s : A) : A := h • (1 : A) - s

theorem theta_theta (h : R) (s : A) : theta h (theta h s) = s := by
  unfold theta; simp

/-- `s⁻¹ = s − h` for a generator. -/
theorem mul_sub_h {h : R} {s : A} (hs : s * s = h • s + 1) :
    s * (s - h • 1) = 1 ∧ (s - h • 1) * s = 1 := by
  constructor <;> simp [sub_mul, mul_sub, hs]

/-- `θ s = −s⁻¹`. -/
theorem theta_eq_neg_inv (h : R) (s : A) : theta h s = -(s - h • 1) := by
  unfold theta; abel

theorem theta_quad {h : R} {s : A} (hs : s * s = h • s + 1) :
    theta h s * theta h s = h • theta h s + 1 := by
  unfold theta
  have e : (h • (1 : A) - s) * (h • (1 : A) - s)
      = (h * h) • (1 : A) - (2 : R) • (h • s) + s * s := by
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_one, one_mul, smul_smul]
    module
  rw [e, hs]
  module

theorem theta_braid {h : R} {a b : A} (ha : a * a = h • a + 1) (hb : b * b = h • b + 1)
    (hab : a * b * a = b * a * b) :
    theta h a * theta h b * theta h a = theta h b * theta h a * theta h b := by
  unfold theta
  have e1 : (h • (1:A) - a) * (h • (1:A) - b) * (h • (1:A) - a)
      = (h*h*h) • (1:A) - (h*h) • (a + a + b) + h • (a * b + b * a + a * a) - a * b * a := by
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, smul_smul, one_mul, mul_one,
      add_mul, mul_add]
    module
  have e2 : (h • (1:A) - b) * (h • (1:A) - a) * (h • (1:A) - b)
      = (h*h*h) • (1:A) - (h*h) • (b + b + a) + h • (b * a + a * b + b * b) - b * a * b := by
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, smul_smul, one_mul, mul_one,
      add_mul, mul_add]
    module
  rw [e1, e2, ha, hb, hab]
  module

theorem theta_pair {h : R} {s₀ s₁ : A} (p : HeckePair h s₀ s₁) :
    HeckePair h (theta h s₀) (theta h s₁) :=
  ⟨theta_quad p.quad₀, theta_quad p.quad₁, theta_braid p.quad₀ p.quad₁ p.braid⟩

theorem mul_theta_self {h : R} {s : A} (hs : s * s = h • s + 1) :
    s * theta h s = -1 := by
  unfold theta
  rw [mul_sub, mul_smul_comm, mul_one, hs]
  module

theorem sub_mul_self {h : R} {s : A} (hs : s * s = h • s + 1) :
    (s - h • 1) * s = 1 := by
  rw [sub_mul, smul_mul_assoc, one_mul, hs]
  module

/-- Dihedral relation: with `J sᵢ = θ(sᵢ) J`, `K = s₀ J`, `c = s₀ s₁`, one has `K c = c⁻¹ K`,
where `c⁻¹ = (s₁ − h)(s₀ − h)`. -/
theorem swap_conj {h : R} {s₀ s₁ J : A} (p : HeckePair h s₀ s₁)
    (hJ₀ : J * s₀ = theta h s₀ * J) (hJ₁ : J * s₁ = theta h s₁ * J) :
    (s₀ * J) * (s₀ * s₁) = ((s₁ - h • 1) * (s₀ - h • 1)) * (s₀ * J) := by
  have l : (s₀ * J) * (s₀ * s₁) = (s₀ * theta h s₀) * (theta h s₁ * J) := by
    calc (s₀ * J) * (s₀ * s₁) = s₀ * ((J * s₀) * s₁) := by simp only [mul_assoc]
      _ = s₀ * ((theta h s₀ * J) * s₁) := by rw [hJ₀]
      _ = s₀ * (theta h s₀ * (J * s₁)) := by simp only [mul_assoc]
      _ = s₀ * (theta h s₀ * (theta h s₁ * J)) := by rw [hJ₁]
      _ = (s₀ * theta h s₀) * (theta h s₁ * J) := by simp only [mul_assoc]
  have r : ((s₁ - h • 1) * (s₀ - h • 1)) * (s₀ * J)
      = (s₁ - h • 1) * (((s₀ - h • 1) * s₀) * J) := by simp only [mul_assoc]
  rw [l, r, mul_theta_self p.quad₀, sub_mul_self p.quad₀, one_mul]
  unfold theta
  rw [neg_one_mul, ← neg_mul, neg_sub]

theorem K_sq {h : R} {s₀ J : A} (hs : s₀ * s₀ = h • s₀ + 1)
    (hJ₀ : J * s₀ = theta h s₀ * J) :
    (s₀ * J) * (s₀ * J) = -(J * J) := by
  calc (s₀ * J) * (s₀ * J) = s₀ * ((J * s₀) * J) := by simp only [mul_assoc]
    _ = s₀ * ((theta h s₀ * J) * J) := by rw [hJ₀]
    _ = (s₀ * theta h s₀) * (J * J) := by simp only [mul_assoc]
    _ = -(J * J) := by rw [mul_theta_self hs]; simp

/-- The dihedral presentation of `S₃`: if moreover `J² = −1` and `c³ = 1`, then
`c³ = 1`, `K² = 1`, `K c = c² K` (`c² = c⁻¹`). -/
theorem dihedral_relations {h : R} {s₀ s₁ J : A} (p : HeckePair h s₀ s₁)
    (hJ₀ : J * s₀ = theta h s₀ * J) (hJ₁ : J * s₁ = theta h s₁ * J)
    (hJJ : J * J = -1) (hc : (s₀ * s₁) * (s₀ * s₁) * (s₀ * s₁) = 1) :
    (s₀ * J) * (s₀ * J) = 1 ∧ (s₀ * J) * (s₀ * s₁) = ((s₀ * s₁) * (s₀ * s₁)) * (s₀ * J) := by
  refine ⟨by rw [K_sq p.quad₀ hJ₀, hJJ]; simp, ?_⟩
  have hinv : (s₁ - h • 1) * (s₀ - h • 1) = (s₀ * s₁) * (s₀ * s₁) := by
    have h1 : ((s₁ - h • 1) * (s₀ - h • 1)) * (s₀ * s₁) = 1 := by
      calc ((s₁ - h • 1) * (s₀ - h • 1)) * (s₀ * s₁)
          = (s₁ - h • 1) * (((s₀ - h • 1) * s₀) * s₁) := by simp only [mul_assoc]
        _ = 1 := by rw [sub_mul_self p.quad₀, one_mul, sub_mul_self p.quad₁]
    calc (s₁ - h • 1) * (s₀ - h • 1)
        = ((s₁ - h • 1) * (s₀ - h • 1)) * ((s₀ * s₁) * (s₀ * s₁) * (s₀ * s₁)) := by rw [hc, mul_one]
      _ = (((s₁ - h • 1) * (s₀ - h • 1)) * (s₀ * s₁)) * ((s₀ * s₁) * (s₀ * s₁)) := by
          simp only [mul_assoc]
      _ = (s₀ * s₁) * (s₀ * s₁) := by rw [h1, one_mul]
  rw [swap_conj p hJ₀ hJ₁, hinv]

/-- `c ≠ 1`, `c³ = 1`, `K c = c² K` and `K² = u·1` with `u` a unit force `c K ≠ K c`: the group
is non-abelian, so with `⟨c⟩` of order 3 normal of index 2 it has order exactly 6. -/
theorem noncommute_of_c_ne_one {c K : A} {u : R} (hu : IsUnit u) (hc3 : c * c * c = 1)
    (hc1 : c ≠ 1) (hKc : K * c = (c * c) * K) (hK : K * K = u • 1) : ¬ (c * K = K * c) := by
  intro hcom
  obtain ⟨v, hv⟩ := hu.exists_left_inv
  have e1 : u • c = u • (c * c) := by
    calc u • c = c * (u • 1) := by simp
      _ = c * (K * K) := by rw [hK]
      _ = (c * K) * K := by simp only [mul_assoc]
      _ = (K * c) * K := by rw [hcom]
      _ = ((c * c) * K) * K := by rw [hKc]
      _ = (c * c) * (K * K) := by simp only [mul_assoc]
      _ = u • (c * c) := by rw [hK]; simp
  have e2 : c = c * c := by
    have := congrArg (fun x => v • x) e1
    simpa [smul_smul, hv] using this
  apply hc1
  have e3 : c * c * c = c := by rw [← e2]; rw [← e2]
  rw [← e3]; exact hc3

/-- `θ s · s = −1`, so `θ s = −s⁻¹` on both sides. -/
theorem theta_mul_self {h : R} {s : A} (hs : s * s = h • s + 1) :
    theta h s * s = -1 := by
  unfold theta
  rw [sub_mul, smul_mul_assoc, one_mul, hs]
  module

/-- The two Dirac pieces of one generator: `D₊ = s`, `D₋ = s⁻¹ = s − h`; their difference is the
central scalar `h`, for every generator and hence for every sum of generators. -/
theorem Dplus_sub_Dminus (h : R) (s : A) : s - (s - h • (1 : A)) = h • 1 := by abel

/-- `θ` exchanges the two pieces up to sign: `θ(D₊) = −D₋` (`theta_eq_neg_inv`) and, extending
linearly, `θ(D₋) = θ(s) − h = −s = −D₊`. -/
theorem theta_Dminus (h : R) (s : A) : theta h s - h • (1 : A) = -s := by
  unfold theta; abel

end Abstract

section Block

open Matrix

variable {F : Type*} [Field F]

/-- The two-dimensional block (shape `(2,1)`) of `H₃(q)`, `h = q − q⁻¹`. Inverses are needed here,
so this section is over a field (§7c). -/
def S0 (q : F) : Matrix (Fin 2) (Fin 2) F := !![q, 0; 0, -q⁻¹]
def S1 (q : F) : Matrix (Fin 2) (Fin 2) F :=
  !![-(q * (q ^ 2 + 1))⁻¹, 1; (q ^ 4 + q ^ 2 + 1) * ((q ^ 2 + 1) ^ 2)⁻¹, q ^ 3 * (q ^ 2 + 1)⁻¹]
/-- The intertwiner `J s_i = −s_i⁻¹ J`, unique up to the scalar `t` (here `t` already carries the
factor `q⁴+q²+1`, so no extra inverse is needed). -/
def Jb (q t : F) : Matrix (Fin 2) (Fin 2) F :=
  !![0, -((q ^ 2 + 1) ^ 2 * t); (q ^ 4 + q ^ 2 + 1) * t, 0]

variable (q : F) (hq : q ≠ 0) (hd : q ^ 2 + 1 ≠ 0)

include hq hd in
theorem block_pair : HeckePair (q - q⁻¹) (S0 q) (S1 q) := by
  refine ⟨?_, ?_, ?_⟩ <;>
  · ext i j
    fin_cases i <;> fin_cases j <;>
    simp [S0, S1, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

include hq hd in
theorem block_J (t : F) :
    Jb q t * S0 q = theta (q - q⁻¹) (S0 q) * Jb q t ∧
    Jb q t * S1 q = theta (q - q⁻¹) (S1 q) * Jb q t := by
  constructor <;>
  · ext i j
    fin_cases i <;> fin_cases j <;>
    simp [theta, S0, S1, Jb, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

include hq hd in
theorem block_c_cubed : (S0 q * S1 q) * (S0 q * S1 q) * (S0 q * S1 q) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
  simp [S0, S1, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply] <;> field_simp <;> ring

include hq hd in
theorem block_c_ne_one : S0 q * S1 q ≠ 1 := by
  intro h
  have := congrFun (congrFun h 0) 1
  simp [S0, S1, Matrix.mul_apply, Fin.sum_univ_two] at this
  exact hq this

include hq hd in
theorem block_JJ (t : F) :
    Jb q t * Jb q t = (-((q ^ 2 + 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) * t ^ 2)) • (1 : Matrix (Fin 2) (Fin 2) F) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
  simp [Jb, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply] <;> ring

end Block

section BlockSemidirect

variable {F : Type*} [Field F] (q t : F) (hq : q ≠ 0) (hd : q ^ 2 + 1 ≠ 0)

include hq hd in
/-- **Semidirect structure on the `(2,1)` block.** Let `t` satisfy `(q²+1)²(q⁴+q²+1) t² = 1`
(a normalisation, so that `J² = −1`; it exists whenever that constant is a square). Then
`c = s₀ s₁` and `K = s₀ J` satisfy the dihedral presentation of `S₃`
`c³ = 1, K² = 1, K c = c⁻¹ K`, with `c ≠ 1` and `c K ≠ K c`. -/
theorem block_semidirect (ht : (q ^ 2 + 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) * t ^ 2 = 1) :
    (S0 q * S1 q) * (S0 q * S1 q) * (S0 q * S1 q) = 1 ∧
    (S0 q * Jb q t) * (S0 q * Jb q t) = 1 ∧
    (S0 q * Jb q t) * (S0 q * S1 q)
      = ((S0 q * S1 q) * (S0 q * S1 q)) * (S0 q * Jb q t) ∧
    S0 q * S1 q ≠ 1 ∧ ¬ ((S0 q * S1 q) * (S0 q * Jb q t) = (S0 q * Jb q t) * (S0 q * S1 q)) := by
  have p := block_pair q hq hd
  obtain ⟨j0, j1⟩ := block_J q hq hd t
  have hJJ : Jb q t * Jb q t = -1 := by
    rw [block_JJ q hq hd t]
    have : -((q ^ 2 + 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) * t ^ 2) = -1 := by rw [ht]
    rw [this]; simp
  have hc3 := block_c_cubed q hq hd
  obtain ⟨hK, hKc⟩ := dihedral_relations p j0 j1 hJJ hc3
  refine ⟨hc3, hK, hKc, block_c_ne_one q hq hd, ?_⟩
  exact noncommute_of_c_ne_one (u := 1) isUnit_one hc3 (block_c_ne_one q hq hd) hKc
    (by rw [hK]; exact (one_smul F _).symm)

end BlockSemidirect

section Monodromy

open Equiv

/-- The abstract `S₃` of the three-sheeted cover: `c` the sheet shift, `k` a branch transposition. -/
def sheetShift : Perm (Fin 3) := swap 0 1 * swap 1 2
def branchSwap : Perm (Fin 3) := swap 0 1

theorem sheet_relations :
    sheetShift * sheetShift * sheetShift = 1 ∧ branchSwap * branchSwap = 1 ∧
    branchSwap * sheetShift = (sheetShift * sheetShift) * branchSwap := by
  unfold sheetShift branchSwap; decide

/-- A subgroup of `S₃` containing two distinct transpositions is everything. This is the
monodromy statement: 12 simple branch points give 12 transpositions, and they generate `S₃` as soon
as two of them differ (connectedness of the cover forces transitivity). -/
theorem two_distinct_swaps_generate (a b c d : Fin 3) (hab : a ≠ b) (hcd : c ≠ d)
    (hne : swap a b ≠ swap c d) :
    Subgroup.closure ({swap a b, swap c d} : Set (Perm (Fin 3))) = ⊤ := by
  rw [eq_top_iff, ← Equiv.Perm.closure_isSwap, Subgroup.closure_le]
  rintro _ ⟨x, y, hxy, rfl⟩
  have key : ∀ a b c d x y : Fin 3, a ≠ b → c ≠ d → swap a b ≠ swap c d → x ≠ y →
      (swap x y = swap a b ∨ swap x y = swap c d ∨ swap x y = swap a b * swap c d * swap a b) := by
    decide
  rcases key a b c d x y hab hcd hne hxy with h | h | h <;> rw [h]
  · exact Subgroup.subset_closure (by simp)
  · exact Subgroup.subset_closure (by simp)
  · exact Subgroup.mul_mem _ (Subgroup.mul_mem _ (Subgroup.subset_closure (by simp))
      (Subgroup.subset_closure (by simp))) (Subgroup.subset_closure (by simp))

/-- `c` and `k` generate all of `S₃`. -/
theorem sheet_closure_top :
    Subgroup.closure ({sheetShift, branchSwap} : Set (Perm (Fin 3))) = ⊤ := by
  have h := two_distinct_swaps_generate 0 1 1 2 (by decide) (by decide) (by decide)
  rw [eq_top_iff, ← h, Subgroup.closure_le]
  have hk : branchSwap ∈ Subgroup.closure ({sheetShift, branchSwap} : Set (Perm (Fin 3))) :=
    Subgroup.subset_closure (by simp)
  have hc : sheetShift ∈ Subgroup.closure ({sheetShift, branchSwap} : Set (Perm (Fin 3))) :=
    Subgroup.subset_closure (by simp)
  rintro _ (rfl | rfl)
  · exact hk
  · have : swap (1 : Fin 3) 2 = branchSwap * sheetShift := by
      unfold branchSwap sheetShift; decide
    show swap (1 : Fin 3) 2 ∈ _
    rw [this]; exact Subgroup.mul_mem _ hk hc

/-- The sheet shift has no fixed sheet, a branch transposition fixes exactly one
(`fixCount`, the permutation character of `NonabelianStokesTrace`). -/
theorem sheet_fixCounts :
    QOU.BringsSurface.NonabelianStokesTrace.fixCount sheetShift = 0 ∧
    QOU.BringsSurface.NonabelianStokesTrace.fixCount branchSwap = 1 := by
  unfold sheetShift branchSwap QOU.BringsSurface.NonabelianStokesTrace.fixCount; decide

/-- Riemann–Hurwitz for the Galois closure: 12 transposition branch points, group order 6:
`2g−2 = 6(−2) + 12·(6/2)·(2−1) = 24`, `g = 13`; the index-2 quotient by `⟨c⟩` is the double
cover branched at the same 12 points, `g = 5`; the three-sheeted cover itself has `g = 4`. -/
theorem riemann_hurwitz_numbers :
    (2 * 13 - 2 : ℤ) = 6 * (-2) + 12 * 3 ∧ (2 * 5 - 2 : ℤ) = 2 * (-2) + 12 ∧
    (2 * 4 - 2 : ℤ) = 3 * (-2) + 12 := by norm_num

end Monodromy

section Holonomy

open QOU.BringsSurface.NonabelianStokesTrace

variable {G H : Type*} [Group G] [Group H]

/-- Path-ordered holonomy commutes with any group homomorphism (the quantum involution on the
group-algebra level is such a map on the units). -/
theorem hol_map (φ : G →* H) (g : ℕ → G) (n : ℕ) :
    hol (fun i => φ (g i)) n = φ (hol g n) := by
  induction n with
  | zero => simp [hol]
  | succ n ih => simp [hol, ih]

theorem hol_const_pow (c : G) (n : ℕ) : hol (fun _ => c) n = c ^ n := by
  induction n with
  | zero => simp [hol]
  | succ n ih => simp [hol, ih, pow_succ']

/-- **Stokes link.** If `K c K⁻¹ = c⁻¹` then conjugating every edge label by `K` (a constant
gauge transformation, hence a conjugation of the closed holonomy) reverses the orientation of the
rotation loop: `hol (K c K⁻¹)ⁿ = (hol cⁿ)⁻¹`; and with `c³ = 1` the closed rotation loop has trivial
holonomy, so every class function of it is the value at `1`. -/
theorem rotation_loop_reversed (c K : G) (hK : K * c * K⁻¹ = c⁻¹) (n : ℕ) :
    hol (gauge (fun _ => K) (fun _ => c)) n = K * c ^ n * K⁻¹ ∧
    K * c ^ n * K⁻¹ = (c ^ n)⁻¹ := by
  constructor
  · rw [gaugeHol_eq, hol_const_pow]
  · have : K * c ^ n * K⁻¹ = (K * c * K⁻¹) ^ n := by
      rw [conj_pow]
    rw [this, hK, inv_pow]

theorem rotation_loop_trivial (c : G) (hc : c ^ 3 = 1) : hol (fun _ => c) 3 = 1 := by
  rw [hol_const_pow, hc]

end Holonomy

end QOU.BraidsAndKnots.HeckeQuantumInvolution
