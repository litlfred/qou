import MathlibExt.Sl2HighestWeight
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.FiniteDimensional.Defs

/-!
# Finite-dimensional simple `sl₂`-modules over a field of characteristic zero

Over a field `K` of characteristic zero, every nonzero finite-dimensional `sl₂`-module `M`
(`MathlibExt.Sl2Modules`) has `e` and `f` nilpotent and contains a highest-weight vector of
weight `N ∈ ℕ`; if `M` is simple it is isomorphic to `V(N)`, with `N + 1 = dim M`. This is the
`q = 1` classification of [kassel1995, Ch. V].

A field is needed: simplicity and the eigenvalue argument are statements about vector spaces.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11, §11.1
-/

namespace Sl2Mod

variable {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M]

namespace Rep

variable (ρ : Rep R M)

/-- `[h, eᵏ] = 2k eᵏ`. -/
lemma h_mul_e_pow (k : ℕ) : ρ.h * ρ.e ^ k - ρ.e ^ k * ρ.h = (2 * k : R) • ρ.e ^ k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have he : ρ.h * ρ.e = ρ.e * ρ.h + (2 : R) • ρ.e := by rw [← ρ.he]; abel
    have ih' : ρ.h * ρ.e ^ k = ρ.e ^ k * ρ.h + (2 * k : R) • ρ.e ^ k := by rw [← ih]; abel
    rw [pow_succ', ← mul_assoc, he, add_mul, mul_assoc, ih', mul_add, ← mul_assoc,
      ← pow_succ', smul_mul_assoc, mul_smul_comm, ← pow_succ']
    push_cast
    module

/-- The structure with the roles of `e` and `f` exchanged and `h` negated. -/
def symm : Rep R M where
  e := ρ.f
  f := ρ.e
  h := -ρ.h
  ef := by rw [← neg_sub, ρ.ef]
  he := by rw [neg_mul, mul_neg, sub_neg_eq_add, neg_add_eq_sub, ← neg_sub, ρ.hf, neg_neg]
  hf := by rw [neg_mul, mul_neg, sub_neg_eq_add, neg_add_eq_sub, ← neg_sub, ρ.he]

/-- `P_r(h) = h (h − 1) ⋯ (h − r + 1)`. -/
def hPoly : ℕ → Module.End R M
  | 0 => 1
  | r + 1 => hPoly r * (ρ.h - (r : R) • 1)

lemma e_h_of_e (x : M) (hx : ρ.e x = 0) : ρ.e (ρ.h x) = 0 := by
  have := ρ.he_apply x
  rw [hx, map_zero, smul_zero, zero_add] at this
  exact this.symm

lemma e_hsub_of_e (x : M) (hx : ρ.e x = 0) (c : R) : ρ.e ((ρ.h - c • 1) x) = 0 := by
  simp [ρ.e_h_of_e x hx, hx]

/-- For `e x = 0`: `e fˡ⁺¹ x = (l+1) fˡ (h − l) x`. -/
lemma e_f_pow_succ_op (x : M) (hx : ρ.e x = 0) (l : ℕ) :
    ρ.e ((ρ.f ^ (l + 1)) x) = ((l : R) + 1) • (ρ.f ^ l) ((ρ.h - (l : R) • 1) x) := by
  induction l with
  | zero => simp [ρ.ef_apply, hx]
  | succ l ih =>
    have hfh : ∀ (k : ℕ) (y : M), ρ.h ((ρ.f ^ k) y) = (ρ.f ^ k) ((ρ.h - (2 * k : R) • 1) y) := by
      intro k y
      induction k generalizing y with
      | zero => simp
      | succ k ihk =>
        rw [pow_succ', Module.End.mul_apply, ρ.hf_apply, ihk]
        simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply,
          Module.End.one_apply, Module.End.mul_apply]
        push_cast
        module
    rw [pow_succ', Module.End.mul_apply, ρ.ef_apply, ih, map_smul, hfh,
      ← Module.End.mul_apply ρ.f, ← pow_succ']
    simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.one_apply]
    push_cast
    module

/-- For `e x = 0`: `eʳ fʳ x = r! · P_r(h) x`. -/
lemma e_pow_f_pow (r : ℕ) : ∀ x : M, ρ.e x = 0 →
    (ρ.e ^ r) ((ρ.f ^ r) x) = (r.factorial : R) • ρ.hPoly r x := by
  induction r with
  | zero => intro x _; simp [hPoly]
  | succ r ih =>
    intro x hx
    rw [pow_succ, Module.End.mul_apply, ρ.e_f_pow_succ_op x hx, map_smul,
      ih _ (ρ.e_hsub_of_e x hx _), smul_smul, hPoly, Module.End.mul_apply, Nat.factorial_succ]
    push_cast; ring_nf

lemma exists_eigen_of_hPoly (r : ℕ) : ∀ x : M, x ≠ 0 → ρ.e x = 0 → ρ.hPoly r x = 0 →
    ∃ j : ℕ, j < r ∧ ∃ y : M, y ≠ 0 ∧ ρ.e y = 0 ∧ ρ.h y = (j : R) • y := by
  induction r with
  | zero => intro x hx _ h; simp [hPoly] at h; exact absurd h hx
  | succ r ih =>
    intro x hx hex h
    rw [hPoly, Module.End.mul_apply] at h
    by_cases h0 : (ρ.h - (r : R) • 1) x = 0
    · refine ⟨r, by omega, x, hx, hex, ?_⟩
      simpa [sub_eq_zero] using h0
    · obtain ⟨j, hj, y, hy⟩ := ih _ h0 (ρ.e_hsub_of_e x hex _) h
      exact ⟨j, by omega, y, hy⟩

end Rep

section Field

variable {K : Type*} [Field K] [CharZero K] {V : Type*} [AddCommGroup V] [Module K V]
  [FiniteDimensional K V]

/-- In a finite-dimensional `sl₂`-module over a field of characteristic zero, `e` is nilpotent:
the powers `eᵏ` are eigenvectors of `ad h` with the distinct eigenvalues `2k`. -/
theorem Rep.isNilpotent_e (ρ : Rep K V) : IsNilpotent ρ.e := by
  by_contra hne
  have hx : ∀ k : ℕ, ρ.e ^ k ≠ 0 := fun k hk => hne ⟨k, hk⟩
  set D := Module.finrank K (Module.End K V)
  let T : Module.End K (Module.End K V) := LinearMap.mulLeft K ρ.h - LinearMap.mulRight K ρ.h
  have hT : ∀ k : ℕ, T (ρ.e ^ k) = (2 * k : K) • ρ.e ^ k := fun k => by
    simpa [T] using ρ.h_mul_e_pow k
  have hli : LinearIndependent K fun i : Fin (D + 1) => ρ.e ^ (i.val + 1) := by
    rw [linearIndependent_iff']
    intro s g hg i hi
    have h0 := eq_zero_of_sum_eigen T (fun i : Fin (D + 1) => (2 * ((i.val + 1 : ℕ) : K))) s
      (fun a _ b _ hab => by
        refine Ne.isUnit ?_
        intro h
        apply hab
        have : ((a.val + 1 : ℕ) : K) = ((b.val + 1 : ℕ) : K) := by linear_combination h / 2
        exact Fin.ext (by have := Nat.cast_injective this; omega))
      (fun i => g i • ρ.e ^ (i.val + 1))
      (fun i _ => by rw [map_smul, hT, smul_comm]) hg i hi
    exact (smul_eq_zero.mp h0).resolve_right (hx _)
  have := hli.fintype_card_le_finrank
  simp [D] at this

theorem Rep.isNilpotent_f (ρ : Rep K V) : IsNilpotent ρ.f := ρ.symm.isNilpotent_e

end Field

end Sl2Mod
