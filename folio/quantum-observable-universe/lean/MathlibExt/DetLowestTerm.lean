import MathlibExt.LowestTermRecurrence
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.RingTheory.Ideal.Span
import Mathlib.Tactic.LinearCombination

/-!
# The lowest term of a determinant

If every entry of a square matrix has lowest term `c i j · X^(a i + b j + w i j)` (after a common
factor `X^K`), then the lowest term of the determinant is `det C₀ · X^(Σ a + Σ b)`, where `C₀`
keeps `c i j` on the entries with `w i j = 0` and puts `0` elsewhere. Step 3 of
`docs/audits/2027-01-01-verma-cube-bad-q-algebraic-units.md`. Ring-first.
-/

namespace MathlibExt.LowestTerm

open Matrix

variable {A : Type*} [CommRing A] {X : A}

/-- Reduction modulo `X`: two elements with the same image in `A ⧸ (X)` differ by a multiple of `X`. -/
theorem hasLead_zero_of_quot {f : A} {c : ℤ}
    (h : Ideal.Quotient.mk (Ideal.span {X}) f = Ideal.Quotient.mk (Ideal.span {X}) (c : A)) :
    HasLead X f 0 c := by
  rw [Ideal.Quotient.eq, Ideal.mem_span_singleton'] at h
  obtain ⟨g, hg⟩ := h
  exact ⟨g, by rw [pow_zero, one_mul]; linear_combination -hg⟩

theorem det_lead {k : ℕ} (M : Matrix (Fin k) (Fin k) A) (a b : Fin k → ℕ)
    (w : Fin k → Fin k → ℕ) (c : Fin k → Fin k → ℤ) (K : ℕ)
    (hM : ∀ i j, HasLead X (X ^ K * M i j) (a i + b j + w i j) (c i j)) :
    HasLead X (X ^ (K * k) * M.det) (∑ i, a i + ∑ j, b j)
      (Matrix.of fun i j => if w i j = 0 then c i j else 0).det := by
  classical
  choose g hg using hM
  set C0 : Matrix (Fin k) (Fin k) ℤ := Matrix.of fun i j => if w i j = 0 then c i j else 0 with hC0
  -- the normalised matrix N with N i j = C0 i j + X * G i j
  set N : Matrix (Fin k) (Fin k) A :=
    Matrix.of fun i j => X ^ w i j * ((c i j : A) + X * g i j) with hN
  have hscale : X ^ K • M = Matrix.diagonal (fun i => X ^ a i) * N * Matrix.diagonal (fun j => X ^ b j) := by
    ext i j
    simp only [Matrix.smul_apply, smul_eq_mul, Matrix.mul_diagonal, Matrix.diagonal_mul, hN,
      Matrix.of_apply]
    rw [hg i j, pow_add, pow_add]; ring
  have hdet : X ^ (K * k) * M.det = (∏ i, X ^ a i) * N.det * ∏ j, X ^ b j := by
    have := congrArg Matrix.det hscale
    rw [Matrix.det_smul, Fintype.card_fin, Matrix.det_mul, Matrix.det_mul, Matrix.det_diagonal,
      Matrix.det_diagonal, ← pow_mul] at this
    rw [this]
  -- det N ≡ det C0 modulo X
  set f := Ideal.Quotient.mk (Ideal.span {X})
  have hfX : f X = 0 := Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mem_span_singleton_self X)
  have hentry : f.mapMatrix N = f.mapMatrix (C0.map (Int.castRingHom A)) := by
    ext i j
    simp only [RingHom.mapMatrix_apply, Matrix.map_apply, hN, hC0, Matrix.of_apply]
    rcases Nat.eq_zero_or_pos (w i j) with h0 | hpos
    · simp [h0, map_add, map_mul, hfX]
    · obtain ⟨r, hr⟩ : ∃ r, w i j = r + 1 := ⟨w i j - 1, by omega⟩
      simp [hr, pow_succ, map_mul, hfX]
  have hN0 : HasLead X N.det 0 C0.det := by
    apply hasLead_zero_of_quot
    have e1 : f N.det = (f.mapMatrix N).det := RingHom.map_det f N
    have e2 : (Int.castRingHom A) C0.det = (C0.map (Int.castRingHom A)).det :=
      RingHom.map_det (Int.castRingHom A) C0
    have e3 : f (C0.map (Int.castRingHom A)).det = (f.mapMatrix (C0.map (Int.castRingHom A))).det :=
      RingHom.map_det f _
    change f N.det = f ((Int.castRingHom A) C0.det)
    rw [e1, hentry, e2, e3]
  obtain ⟨h, hh⟩ := hN0
  refine ⟨h, ?_⟩
  rw [hdet, hh, pow_add, Finset.prod_pow_eq_pow_sum, Finset.prod_pow_eq_pow_sum]
  ring

end MathlibExt.LowestTerm
