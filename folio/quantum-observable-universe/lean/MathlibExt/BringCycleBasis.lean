import MathlibExt.BringMirrorCohomology
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.LinearAlgebra.Basis.Basic

/-!
# No basis of the cohomology of Bring's surface is permuted up to sign by a 5-cycle

* `prime_eq_zero_of_signed_basis`: let `g` be an endomorphism of a module over a commutative ring
  `R`, let `p` be an odd prime with `1 + g + ⋯ + g^(p-1) = 0`, and let `b` be a finite basis whose
  number of elements is not divisible by `p`. If `g` permutes `b` up to sign, then `p = 0` in `R`.
* `sum_h1Rep_F`: the face rotation `F`, a 5-cycle in `S₅`, satisfies `1 + F + ⋯ + F⁴ = 0` on
  `H¹(Bring; R)`. In other words the order-5 symmetry fixes no class except zero.
* `no_signed_basis_h1`: so no basis of `H¹(Bring; R)` with eight elements is permuted up to sign
  by `F`. In particular the eight cycles of a homology basis cannot be chosen symmetrically.

The idea is a count. A permutation of eight things whose fifth power is the identity moves them in
groups of five, so it fixes at least three of them. A basis vector fixed up to sign by `g` is fixed
exactly, because the order of `g` is odd, and a fixed vector is killed by `5 = 1 + 1 + 1 + 1 + 1`.
-/

set_option autoImplicit false

namespace MathlibExt.BringCycleBasis

open Finset

section General

variable {R M ι : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- Coefficients with respect to a basis can be compared. -/
theorem coeff_eq_of_smul_eq (b : Module.Basis ι R M) {i : ι} {c d : R} (h : c • b i = d • b i) :
    c = d := by
  have h' := congrArg (fun x => b.repr x i) h
  simpa using h'

/-- **A symmetry without fixed vectors permutes no basis up to sign.** If `p` is an odd prime,
`1 + g + ⋯ + g^(p-1) = 0`, and `g` permutes up to sign a basis whose number of elements is not
divisible by `p`, then `p = 0` in the ring of coefficients. -/
theorem prime_eq_zero_of_signed_basis [Fintype ι] {p : ℕ} [hp : Fact p.Prime] (hodd : Odd p)
    (hι : ¬ p ∣ Fintype.card ι) (b : Module.Basis ι R M) (g : Module.End R M)
    (hg : ∑ k ∈ range p, g ^ k = 0) (hb : ∀ i, ∃ j, g (b i) = b j ∨ g (b i) = -b j) :
    (p : R) = 0 := by
  rcases subsingleton_or_nontrivial R with hR | hR
  · exact Subsingleton.elim _ _
  have hgp : g ^ p = 1 := by
    have h := mul_geom_sum g p
    rw [hg, mul_zero] at h
    exact (sub_eq_zero.1 h.symm)
  choose σ hσ using hb
  have hiter : ∀ (n : ℕ) (i : ι), ∃ c : R, c * c = 1 ∧ (g ^ n) (b i) = c • b (σ^[n] i) := by
    intro n
    induction n with
    | zero => exact fun i => ⟨1, by simp, by simp⟩
    | succ n ih =>
      intro i
      obtain ⟨c, hc, h⟩ := ih (σ i)
      rw [Function.iterate_succ_apply, pow_succ, Module.End.mul_apply]
      rcases hσ i with e | e
      · exact ⟨c, hc, by rw [e, h]⟩
      · exact ⟨-c, by rw [neg_mul_neg, hc], by rw [e, map_neg, h, neg_smul]⟩
  have hσp : ∀ i, σ^[p] i = i := by
    intro i
    obtain ⟨c, hc, h⟩ := hiter p i
    rw [hgp, Module.End.one_apply] at h
    by_contra hne
    have h' := congrArg (fun x => b.repr x i) h
    simp [Finsupp.single_eq_of_ne (Ne.symm hne)] at h'
  have hinj : Function.Injective σ := by
    intro i j hij
    obtain ⟨n, hn⟩ : ∃ n, p = n + 1 := ⟨p - 1, (Nat.succ_pred_prime hp.out).symm⟩
    rw [← hσp i, ← hσp j, hn, Function.iterate_succ_apply, Function.iterate_succ_apply, hij]
  let τ : Equiv.Perm ι := Equiv.ofBijective σ (Finite.injective_iff_bijective.1 hinj)
  have hτ : τ ^ p ^ 1 = 1 := by
    ext i
    rw [pow_one, Equiv.Perm.coe_pow]
    exact hσp i
  obtain ⟨i, hi⟩ := Equiv.Perm.exists_fixed_point_of_prime hι hτ
  replace hi : σ i = i := hi
  obtain ⟨c, hc, hgi⟩ := hiter 1 i
  rw [pow_one, Function.iterate_one, hi] at hgi
  have hpow : ∀ n : ℕ, (g ^ n) (b i) = c ^ n • b i := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ', Module.End.mul_apply, ih, map_smul, hgi, smul_smul, pow_succ]
  have hc1 : c = 1 := by
    obtain ⟨m, hm⟩ := hodd
    have h : (1 : R) • b i = c ^ p • b i := by rw [← hpow, hgp, one_smul, Module.End.one_apply]
    have h' := coeff_eq_of_smul_eq b h
    rw [hm, pow_succ, pow_mul, sq, hc, one_pow, one_mul] at h'
    exact h'.symm
  have h0 : (p : R) • b i = (0 : R) • b i := by
    have h := LinearMap.congr_fun hg (b i)
    rw [LinearMap.sum_apply] at h
    simpa [hpow, hc1, Nat.cast_smul_eq_nsmul] using h
  exact coeff_eq_of_smul_eq b h0

end General

open QOU.BringsSurface.BringH1Standard MathlibExt.BringMirrorCohomology

variable {R : Type*} [CommRing R]

theorem sgnR_F_pow (k : ℕ) : sgnR (R := R) (F ^ k) = 1 := by
  have h : Equiv.Perm.sign F = 1 := by decide
  simp [sgnR, map_pow, h]

theorem sum_stdR_F (i j : Fin 4) : ∑ k ∈ range 5, stdR (R := R) (F ^ k) i j = 0 := by
  have h : ∀ i j : Fin 4, ∑ k ∈ range 5, (((if (F ^ k) j.castSucc = i.castSucc then 1 else 0)
      - if (F ^ k) (Fin.last 4) = i.castSucc then 1 else 0 : ℤ)) = 0 := by decide
  have h' := congrArg (Int.cast : ℤ → R) (h i j)
  simp only [Int.cast_sum, Int.cast_sub, Int.cast_ite, Int.cast_one, Int.cast_zero] at h'
  simpa only [stdR_apply] using h'

/-- **The order-5 symmetry fixes no class except zero**: `1 + F + F² + F³ + F⁴ = 0` on
`H¹(Bring; R)`. -/
theorem sum_h1Rep_F {inv30 : R} (h30 : (30 : R) * inv30 = 1) :
    ∑ k ∈ range 5, h1Rep (R := R) F ^ k = 0 := by
  refine LinearMap.ext fun x => (h1Equiv inv30 h30).injective ?_
  rw [LinearMap.sum_apply, map_sum, LinearMap.zero_apply, map_zero]
  funext a
  rw [Finset.sum_apply]
  simp only [← map_pow, h1Equiv_equivariant, tgt_apply, sgnR_F_pow, one_mul]
  rw [Finset.sum_comm]
  simp only [← Finset.sum_mul, sum_stdR_F, zero_mul, Finset.sum_const_zero, Pi.zero_apply]

/-- **No eight classes that form a basis of `H¹(Bring; R)` are permuted up to sign by the order-5
symmetry.** Here `R` is any nonzero commutative ring in which `30` is a unit. -/
theorem no_signed_basis_h1 [Nontrivial R] {inv30 : R} (h30 : (30 : R) * inv30 = 1)
    (b : Module.Basis (Fin 8) R (H1 R)) :
    ¬ ∀ i, ∃ j, h1Rep (R := R) F (b i) = b j ∨ h1Rep (R := R) F (b i) = -b j := by
  intro hb
  haveI : Fact (Nat.Prime 5) := ⟨by norm_num⟩
  have h5 := prime_eq_zero_of_signed_basis (p := 5) (by decide) (by decide) b _ (sum_h1Rep_F h30) hb
  push_cast at h5
  exact one_ne_zero (α := R) (by linear_combination -h30 + 6 * inv30 * h5)

end MathlibExt.BringCycleBasis
