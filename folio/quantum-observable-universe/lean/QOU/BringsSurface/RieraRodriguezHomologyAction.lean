import MathlibExt.StableRankCyclotomic
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Int.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Block

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Riera–Rodríguez: the integral `S₅` action on `H₁(Bring, ℤ)`

Faithful formalisation of the matrices and relations stated in

  G. Riera, R. E. Rodríguez, *The period matrix of Bring's curve*,
  Pacific J. Math. 154 (1992), pp. 179–200 — journal pp. 181–182 (PDF pp. 4–5).

-- Ref: [riera-rodriguez-1992] Pacific J. Math. 154 (1992) 179–200, pp. 181–182

The paper fixes a homology basis `α₁, …, α₈` of `H₁(B, ℤ)` (B = Bring's curve,
genus 4), gives the intersection matrix `C` (p. 181) and the matrices `A`, `B`
through which the automorphisms `α` (order 5) and `β` (order 2) act (p. 182),
and states:

  `Cᵀ = −C`, `det C = 1`, `AᵀCA = C`, `BᵀCB = C`, `A⁵ = I`, `B² = I`, `(AB)⁴ = I`,

"so that they give an integer valued representation of the group `S₅`". It also
states the 4×4 matrices `a`, `b` of the irreducible `χ₆` with `a⁵ = b² = (ab)⁴ = I`
(display (1), p. 182), and the presentation relation `(BA⁻²BA²)² = 1` (p. 181),
which we check in the form `(B·A³·B·A²)² = I`, since `A⁻² = A³` when `A⁵ = I`.

Transcription: entries were read from the page images (PDF pp. 4–5 rendered at
200 dpi), not from the extracted text, whose matrix columns are scrambled. All
relations the paper states hold for the transcribed matrices, which is strong
evidence that no entry was misread. Every statement below is a finite integer
computation, decided by `decide`. The round-trip verdict and the generalisation
(the Bring probe's harmonic 1-cochains carry `2·χ₆`) are recorded in bean
`qou-sscx`.
-/

namespace QOU.BringsSurface.RieraRodriguez

/-- The intersection matrix `C` of the basis `α₁…α₈` (p. 181). -/
def C : Matrix (Fin 8) (Fin 8) ℤ :=
  !![ 0,  1, -1,  1, -1,  0,  1, -1;
     -1,  0,  1, -1,  1,  0,  0,  0;
      1, -1,  0,  1, -1,  1, -1,  0;
     -1,  1, -1,  0,  1, -1,  1,  0;
      1, -1,  1, -1,  0,  1, -1,  1;
      0,  0, -1,  1, -1,  0,  1, -1;
     -1,  0,  1, -1,  1, -1,  0,  1;
      1,  0,  0,  0, -1,  1, -1,  0]

/-- The action of the order-5 automorphism `α` on `H₁(B, ℤ)` (p. 182). -/
def A : Matrix (Fin 8) (Fin 8) ℤ :=
  !![0, 0, 0, 0, 0, 0, -1,  0;
     0, 0, 0, 0, 0, 0,  0, -1;
     1, 0, 0, 0, 0, 0, -1,  0;
     0, 1, 0, 0, 0, 0,  0, -1;
     0, 0, 1, 0, 0, 0, -1,  0;
     0, 0, 0, 1, 0, 0,  0, -1;
     0, 0, 0, 0, 1, 0, -1,  0;
     0, 0, 0, 0, 0, 1,  0, -1]

/-- The action of the order-2 automorphism `β` on `H₁(B, ℤ)` (p. 182). -/
def B : Matrix (Fin 8) (Fin 8) ℤ :=
  !![-1, 1, 0, -1, 1, 0,  0,  0;
      0, 0, 0, -1, 1, 0,  0,  0;
      0, 0, 0, -1, 0, 1,  0,  0;
      0, 0, 0, -1, 0, 0,  0,  0;
      0, 1, 0, -1, 0, 0,  0,  0;
      0, 0, 1, -1, 0, 0,  0,  0;
      0, 0, 1, -1, 0, 1, -1,  0;
      0, 0, 0,  0, 0, 0,  0, -1]

/-- The irreducible representation `χ₆` of `S₅`: generator images (display (1), p. 182). -/
def a : Matrix (Fin 4) (Fin 4) ℤ :=
  !![ 0,  0,  0,  1;
     -1,  0,  0, -1;
      0, -1,  0,  1;
      0,  0, -1, -1]

def b : Matrix (Fin 4) (Fin 4) ℤ :=
  !![ 1,  0,  0,  0;
     -1, -1,  0,  0;
      1,  0, -1,  0;
     -1,  0,  0, -1]

theorem C_antisymm : C.transpose = -C := by decide

/-- Determinant certificate (computed by integer elimination with ±1 pivots):
`C` with rows permuted by `σ = (0 1)(2 3)(4 5)(6 7)` factors as `L * U`, with `L`
unit lower-triangular and `U` upper-triangular with diagonal `(-1, 1, …, -1, 1)`. -/
def σC : Equiv.Perm (Fin 8) :=
  Equiv.swap 0 1 * Equiv.swap 2 3 * Equiv.swap 4 5 * Equiv.swap 6 7

def LC : Matrix (Fin 8) (Fin 8) ℤ :=
  !![ 1,  0,  0,  0, 0,  0, 0, 0;
      0,  1,  0,  0, 0,  0, 0, 0;
      1,  1,  1,  0, 0,  0, 0, 0;
     -1, -1,  0,  1, 0,  0, 0, 0;
      0,  0,  1,  1, 1,  0, 0, 0;
     -1, -1, -1, -1, 0,  1, 0, 0;
     -1,  0, -1, -1, 0,  1, 1, 0;
      1,  0,  0,  0, 0, -1, 0, 1]

def UC : Matrix (Fin 8) (Fin 8) ℤ :=
  !![-1, 0,  1, -1,  1,  0,  0,  0;
      0, 1, -1,  1, -1,  0,  1, -1;
      0, 0, -1,  0,  1, -1,  0,  1;
      0, 0,  0,  1, -1,  1,  0, -1;
      0, 0,  0,  0, -1,  0,  1, -1;
      0, 0,  0,  0,  0,  1,  0,  0;
      0, 0,  0,  0,  0,  0, -1,  0;
      0, 0,  0,  0,  0,  0,  0,  1]

theorem C_permuted_eq_LU : C.submatrix σC id = LC * UC := by decide

/-- The generic step: a row permutation of even sign factoring as `L * U` with
`det L = det U = 1` forces `det M = 1`. -/
theorem det_eq_one_of_perm_LU {n : Type*} [Fintype n] [DecidableEq n]
    {M L U : Matrix n n ℤ} {σ : Equiv.Perm n}
    (hσ : Equiv.Perm.sign σ = 1) (hLU : M.submatrix σ id = L * U)
    (hL : L.det = 1) (hU : U.det = 1) : M.det = 1 := by
  have h := Matrix.det_permute σ M
  rw [hLU, Matrix.det_mul, hL, hU, hσ] at h
  simpa using h.symm

theorem LC_det : LC.det = 1 := by
  rw [Matrix.det_of_lowerTriangular LC (by intro i j h; revert i j h; decide)]
  decide

theorem UC_det : UC.det = 1 := by
  rw [Matrix.det_of_upperTriangular (by intro i j h; revert i j h; decide)]
  decide

theorem σC_sign : Equiv.Perm.sign σC = 1 := by
  simp [σC, Equiv.Perm.sign_mul]

theorem C_det : C.det = 1 :=
  det_eq_one_of_perm_LU σC_sign C_permuted_eq_LU LC_det UC_det

theorem A_preserves_C : A.transpose * C * A = C := by decide

theorem B_preserves_C : B.transpose * C * B = C := by decide

theorem A_pow_five : A ^ 5 = 1 := by decide

theorem B_sq : B ^ 2 = 1 := by decide

theorem AB_pow_four : (A * B) ^ 4 = 1 := by decide

/-- The fourth presentation relation `(BA⁻²BA²)² = 1` (p. 181), written with
`A³ = A⁻²`. -/
theorem presentation_rel : (B * A ^ 3 * B * A ^ 2) ^ 2 = 1 := by decide

/-- The automorphism `A` of order 5 has no invariant homology: its powers sum to zero. -/
theorem A_geom_sum (j l : Fin 8) : ∑ m ∈ Finset.range 5, (A ^ m) j l = 0 := by
  revert j l; decide

/-- The rank of a sublattice of `H₁(Bring, ℤ) ^ k` that is stable under the automorphism `A` of
order 5 is divisible by 4. -/
theorem four_dvd_finrank_of_stable {k : ℕ} (L : AddSubgroup (Fin k → Fin 8 → ℤ))
    (hL : ∀ x ∈ L, (fun i => A.mulVec (x i)) ∈ L) : 4 ∣ Module.finrank ℤ L := by
  let c : Module.End ℤ (Fin k → Fin 8 → ℤ) := LinearMap.compLeft A.mulVecLin (Fin k)
  have hc0 : ∀ x i, c x i = A.mulVec (x i) := fun _ _ => rfl
  have hpow : ∀ (n : ℕ) (x : Fin k → Fin 8 → ℤ), (c ^ n) x = fun i => (A ^ n).mulVec (x i) := by
    intro n
    induction n with
    | zero => intro x; funext i; simp
    | succ n ih =>
      intro x
      funext i
      rw [pow_succ', pow_succ', Module.End.mul_apply, ih]
      simp only [hc0]
      simp
  have hc : ∑ i ∈ Finset.range 5, c ^ i = 0 := by
    refine LinearMap.ext fun x => funext fun i => ?_
    funext j
    simp only [LinearMap.sum_apply, Finset.sum_apply, hpow]
    change ∑ m ∈ Finset.range 5, ∑ l, (A ^ m) j l * x i l = 0
    rw [Finset.sum_comm]
    simp only [← Finset.sum_mul, A_geom_sum, zero_mul, Finset.sum_const_zero]
  have hL' : ∀ x ∈ AddSubgroup.toIntSubmodule L, c x ∈ AddSubgroup.toIntSubmodule L := hL
  haveI : Fact (Nat.Prime 5) := ⟨by decide⟩
  refine Module.End.sub_one_dvd_finrank_int_of_geom_sum_eq_zero (p := 5) (c.restrict hL') ?_
  refine LinearMap.ext fun x => Subtype.ext ?_
  have h := LinearMap.congr_fun hc (x : Fin k → Fin 8 → ℤ)
  simp only [LinearMap.sum_apply] at h
  simp only [LinearMap.sum_apply, AddSubmonoidClass.coe_finset_sum]
  exact h

/-- The magic numbers 2, 50, 82 and 126 are not ranks of such sublattices. -/
theorem finrank_ne_magic_of_stable {k : ℕ} (L : AddSubgroup (Fin k → Fin 8 → ℤ))
    (hL : ∀ x ∈ L, (fun i => A.mulVec (x i)) ∈ L) {n : ℕ} (hn : n ∈ [2, 50, 82, 126]) :
    Module.finrank ℤ L ≠ n := by
  rintro rfl
  have h := four_dvd_finrank_of_stable L hL
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hn
  omega

theorem a_pow_five : a ^ 5 = 1 := by decide

theorem b_sq : b ^ 2 = 1 := by decide

theorem ab_pow_four : (a * b) ^ 4 = 1 := by decide

/-- Character check behind "twice the irreducible `χ₆`": on the generators and
their product, the trace of the 8-dimensional action is twice the trace of `χ₆`. -/
theorem trace_twice_chi6 :
    A.trace = 2 * a.trace ∧ B.trace = 2 * b.trace ∧ (A * B).trace = 2 * (a * b).trace := by
  decide

end QOU.BringsSurface.RieraRodriguez
