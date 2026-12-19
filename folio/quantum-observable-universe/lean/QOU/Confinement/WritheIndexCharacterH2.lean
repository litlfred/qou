import Mathlib.Tactic
import QOU.Core.QStep

/-!
# Excitation in `H₂(q)`: what the Gröbner–Shirshov normal form keeps

Owner question (2026-11-21): is an excited electron a non-reduced word?

`H₂(q)` has Gröbner–Shirshov basis `{σ² → h·σ + 1}` with `h = q − q⁻¹`, so every element has
the unique normal form `b + a·σ`. We represent it as the pair `(b, a)` and reduce a signed
braid word `w` (letters `σ`, `σ⁻¹`, encoded `true`, `false`) left to right; `σ⁻¹ = σ − h`.

Results (all over a generic commutative ring `R`, `q : Rˣ`):

* `chi_nf` — the index character `χ(b + aσ) = b + q·a` (the one-dimensional representation
  `σ ↦ q`) of the normal form of **any** signed word equals `((q ^ writhe w : Rˣ) : R)`. The
  normal form forgets how many rewrites were made, but `χ` of it recovers the writhe exactly.
  So the corpus's shell reading `n = (w − 1)/2` (`hydrogen-orbitals.md`) is a function of the
  normal form: `χ(NF) = q^(2n+1)`.
* `chi_nf_append_two` — two added positive crossings multiply `χ` by `q²`.
* `nf_pow_a`, `nf_pow_b` — closed form of `NF(σ^m) = b_m + a_m σ`:
  `(q + q⁻¹)·a_m = q^m − (−q⁻¹)^m`, `(q + q⁻¹)·b_m = q⁻¹·q^m + q·(−q⁻¹)^m`.
  Every power `σ^m`, `m ≥ 2`, is non-reduced, the trefoil `σ³` included; the normal form stays
  in `span{1, σ}` and the excitation level appears only as the `q`-degree of the coefficients.
-/

namespace QOU.Excitation

variable {R : Type*} [CommRing R]

/-- The element `b + a·σ` of `H₂(q)` in Gröbner–Shirshov normal form. -/
@[ext] structure H2 (R : Type*) where
  b : R
  a : R

/-- `h = q − q⁻¹`. -/
def hh (q : Rˣ) : R := QStep.stepTwo (q : R) (↑q⁻¹ : R)

/-- Right multiplication by `σ`, using `σ² = h·σ + 1`:
`(b + aσ)·σ = a + (b + h·a)σ`. -/
def mulS (q : Rˣ) (x : H2 R) : H2 R := ⟨x.a, x.b + hh q * x.a⟩

/-- Right multiplication by `σ⁻¹ = σ − h`: `(b + aσ)·σ⁻¹ = (a − h·b) + bσ`. -/
def mulSinv (q : Rˣ) (x : H2 R) : H2 R := ⟨x.a - hh q * x.b, x.b⟩

/-- One letter: `true` = `σ`, `false` = `σ⁻¹`. -/
def step (q : Rˣ) (x : H2 R) (l : Bool) : H2 R := if l then mulS q x else mulSinv q x

/-- Normal form of a signed word, reduced left to right from `1`. -/
def nf (q : Rˣ) (w : List Bool) : H2 R := w.foldl (step q) ⟨1, 0⟩

/-- Writhe of a signed word. -/
def writhe : List Bool → ℤ
  | [] => 0
  | l :: w => (if l then 1 else -1) + writhe w

/-- Index character `σ ↦ q`, read off the normal form. -/
def chi (q : Rˣ) (x : H2 R) : R := x.b + (q : R) * x.a

theorem chi_mulS (q : Rˣ) (x : H2 R) : chi q (mulS q x) = (q : R) * chi q x := by
  simp only [chi, mulS, hh, QStep.stepTwo]
  linear_combination (-x.a) * q.mul_inv

theorem chi_mulSinv (q : Rˣ) (x : H2 R) : chi q (mulSinv q x) = (↑q⁻¹ : R) * chi q x := by
  simp only [chi, mulSinv, hh, QStep.stepTwo]
  linear_combination (-x.a) * q.mul_inv

theorem writhe_append (w v : List Bool) : writhe (w ++ v) = writhe w + writhe v := by
  induction w with
  | nil => simp [writhe]
  | cons l w ih => simp [writhe, ih]; ring

theorem chi_foldl (q : Rˣ) (w : List Bool) (x : H2 R) :
    chi q (w.foldl (step q) x) = chi q x * ((q ^ writhe w : Rˣ) : R) := by
  induction w generalizing x with
  | nil => simp [writhe]
  | cons l w ih =>
    rw [List.foldl_cons, ih]
    cases l
    · simp only [step, Bool.false_eq_true, if_false, writhe]
      rw [chi_mulSinv q, zpow_add, Units.val_mul]
      simp
      ring
    · simp only [step, if_true, writhe]
      rw [chi_mulS q, zpow_add, Units.val_mul]
      simp
      ring

/-- **The normal form remembers the writhe.** For every signed word `w`,
`χ(NF(w)) = q ^ writhe(w)`. -/
theorem chi_nf (q : Rˣ) (w : List Bool) : chi q (nf q w) = ((q ^ writhe w : Rˣ) : R) := by
  unfold nf; rw [chi_foldl q]; simp [chi]

/-- Two added positive crossings (the corpus's `w → w + 2` per shell) multiply `χ` by `q²`. -/
theorem chi_nf_append_two (q : Rˣ) (w : List Bool) :
    chi q (nf q (w ++ [true, true])) = (q : R) ^ 2 * chi q (nf q w) := by
  rw [chi_nf q, chi_nf q, writhe_append]
  simp only [writhe]
  rw [zpow_add, Units.val_mul]
  norm_num
  have hq2 : ((q ^ (2 : ℤ) : Rˣ) : R) = (q : R) ^ 2 := by
    rw [show (2 : ℤ) = 1 + 1 by rfl, zpow_add, zpow_one, Units.val_mul, sq]
  try rw [hq2]
  ring

theorem nf_replicate_succ (q : Rˣ) (m : ℕ) :
    nf q (List.replicate (m + 1) true) = mulS q (nf q (List.replicate m true)) := by
  simp [nf, List.replicate_succ', List.foldl_append, step]

/-- Closed form of the normal form of `σ^m`, both coefficients at once. -/
theorem nf_pow (q : Rˣ) (m : ℕ) :
    ((q : R) + (↑q⁻¹ : R)) * (nf q (List.replicate m true)).a =
      (q : R) ^ m - (-(↑q⁻¹ : R)) ^ m ∧
    ((q : R) + (↑q⁻¹ : R)) * (nf q (List.replicate m true)).b =
      (↑q⁻¹ : R) * (q : R) ^ m + (q : R) * (-(↑q⁻¹ : R)) ^ m := by
  induction m with
  | zero => simp [nf]; ring
  | succ m ih =>
    obtain ⟨ha, hb⟩ := ih
    have hqi : (q : R) * (↑q⁻¹ : R) = 1 := q.mul_inv
    rw [nf_replicate_succ]
    simp only [mulS, hh, QStep.stepTwo]
    constructor
    · rw [mul_add, hb,
          show ((q : R) + (↑q⁻¹ : R)) * (((q : R) - (↑q⁻¹ : R)) * (nf q (List.replicate m true)).a)
            = ((q : R) - (↑q⁻¹ : R)) * (((q : R) + (↑q⁻¹ : R)) * (nf q (List.replicate m true)).a)
            by ring, ha]
      ring
    · rw [ha]
      linear_combination (-((q : R) ^ m - (-(↑q⁻¹ : R)) ^ m)) * hqi

theorem nf_pow_a (q : Rˣ) (m : ℕ) :
    ((q : R) + (↑q⁻¹ : R)) * (nf q (List.replicate m true)).a =
      (q : R) ^ m - (-(↑q⁻¹ : R)) ^ m := (nf_pow q m).1

theorem nf_pow_b (q : Rˣ) (m : ℕ) :
    ((q : R) + (↑q⁻¹ : R)) * (nf q (List.replicate m true)).b =
      (↑q⁻¹ : R) * (q : R) ^ m + (q : R) * (-(↑q⁻¹ : R)) ^ m :=
  (nf_pow q m).2

/-- The ground-state trefoil `σ³` is already non-reduced: `NF(σ³) = h + (h² + 1)σ`. -/
theorem nf_trefoil (q : Rˣ) :
    nf q [true, true, true] = ⟨hh q, hh q * hh q + 1⟩ := by
  simp [nf, step, mulS]; ring

end QOU.Excitation
