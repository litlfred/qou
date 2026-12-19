import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Algebra.Algebra.Hom
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

/-!
# QOU.BraidKnot.ShellSchurWeylSelfDuality

`prop:shell-schur-weyl-self-duality`.

Transposition of partitions comes from the algebra automorphism `#` of the Iwahori–Hecke
algebra `H_n(q) = Hecke K q qi n` (relation `σ_i² = (q − qi)σ_i + q·qi`), `σ_i ↦ h − σ_i`
with `h = q − qi`; when `q·qi = 1` this is `σ_i ↦ −σ_i⁻¹`.

* `hashGen_quadratic`, `hashGen_braid`, `hashGen_commute`: `h − σ` again satisfies the Hecke
  quadratic, the braid relation and far commutation;
* `hash`: the algebra endomorphism of `H_n(q)` they define (universal property `Hecke.lift`);
* `hash_hash`: `# ∘ # = id`, because `h − (h − σ_i) = σ_i`; so `hashEquiv` is an automorphism;
* `linearIndependent_of_orthogonal_idempotents`: nonzero orthogonal idempotents are linearly
  independent over `K` when `A` has no zero `K`-divisors;
* `fixed_iff_coeff_symm`: if an algebra map permutes a linearly independent family by an
  involution `τ`, then `Σ x_λ e_λ` is fixed iff `x_λ = x_{τ λ}`;
* `shell_schur_weyl_self_duality`: the statement of the block. The cited input
  `#e_λ = e_{λ*}` (the twist `(S^λ)^# ≅ (S^{λ*})^⊛` in the split semisimple case) is the
  explicit hypothesis `hcited`; it is not proved here.
-- Ref: [mathas1999] Iwahori–Hecke algebras and Schur algebras, Ch. 3
-- Ref: [dipper-james1986]
-/

namespace QOU.BraidKnot.ShellSchurWeylSelfDuality

section Generator
variable {k A : Type*} [CommRing k] [Ring A] [Algebra k A]

/-- The image of a Hecke generator under `#`: `σ ↦ h − σ`. -/
def hashGen (h : k) (a : A) : A := algebraMap k A h - a

theorem hashGen_quadratic (h c : k) (a : A) (ha : a * a = h • a + c • 1) :
    hashGen h a * hashGen h a = h • hashGen h a + c • 1 := by
  simp only [hashGen, Algebra.algebraMap_eq_smul_one]
  rw [sub_mul, mul_sub, mul_sub, ha]
  simp only [smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul, smul_sub]
  abel

theorem hashGen_braid (h c : k) (a b : A) (ha : a * a = h • a + c • 1)
    (hb : b * b = h • b + c • 1) (hab : a * b * a = b * a * b) :
    hashGen h a * hashGen h b * hashGen h a
      = hashGen h b * hashGen h a * hashGen h b := by
  simp only [hashGen, Algebra.algebraMap_eq_smul_one]
  have key : ((h • (1 : A)) - a) * (h • 1 - b) * (h • 1 - a)
      - (h • 1 - b) * (h • 1 - a) * (h • 1 - b)
      = (h * h) • (b - a) + h • (a * a - b * b) - (a * b * a - b * a * b) := by
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
      smul_smul, smul_sub]
    noncomm_ring
  rw [ha, hb, hab] at key
  rw [← sub_eq_zero, key]
  simp only [add_sub_add_right_eq_sub, ← smul_sub, smul_smul, sub_self]
  rw [sub_zero, ← smul_add]; simp

theorem hashGen_commute (h : k) (a b : A) (hab : a * b = b * a) :
    hashGen h a * hashGen h b = hashGen h b * hashGen h a := by
  simp only [hashGen, Algebra.algebraMap_eq_smul_one, sub_mul, mul_sub, smul_mul_assoc,
    mul_smul_comm, one_mul, mul_one, smul_sub, hab]
  abel

theorem hashGen_hashGen (h : k) (a : A) : hashGen h (hashGen h a) = a := by
  simp [hashGen]
end Generator

section HashAutomorphism
open QOU.SchurWeyl

variable (K : Type*) [CommRing K] (q qi : K) (n : ℕ)

/-- **The automorphism `#` of `H_n(q)`** on generators: `σ_i ↦ (q − qi) − σ_i`, extended by
the universal property of the Hecke algebra. -/
noncomputable def hash : Hecke K q qi n →ₐ[K] Hecke K q qi n :=
  Hecke.lift K q qi n (fun i => hashGen (q - qi) (Hecke.σ K q qi n i))
    (fun i => hashGen_quadratic _ _ _ (Hecke.σ_quadratic K q qi n i))
    (fun i hi => hashGen_braid _ _ _ _ (Hecke.σ_quadratic K q qi n i)
      (Hecke.σ_quadratic K q qi n _) (Hecke.σ_braid K q qi n i hi))
    (fun i j hij => hashGen_commute _ _ _ (Hecke.σ_commute K q qi n i j hij))

@[simp] theorem hash_σ (i : Fin n) :
    hash K q qi n (Hecke.σ K q qi n i) = algebraMap K _ (q - qi) - Hecke.σ K q qi n i :=
  Hecke.lift_σ K q qi n _ _ _ _ i

/-- **`# ∘ # = id`.** On a generator, `h − (h − σ_i) = σ_i`. -/
theorem hash_hash : (hash K q qi n).comp (hash K q qi n) = AlgHom.id K _ := by
  apply Hecke.hom_ext
  intro i
  simp only [AlgHom.comp_apply, hash_σ, map_sub, AlgHom.commutes, AlgHom.id_apply]
  abel

/-- `#` as an algebra automorphism of `H_n(q)` (it is its own inverse). -/
noncomputable def hashEquiv : Hecke K q qi n ≃ₐ[K] Hecke K q qi n :=
  AlgEquiv.ofAlgHom (hash K q qi n) (hash K q qi n) (hash_hash K q qi n) (hash_hash K q qi n)

end HashAutomorphism

section Fixed
variable {k A ι : Type*} [CommRing k] [Ring A] [Algebra k A] [Fintype ι]

/-- Nonzero pairwise orthogonal idempotents are linearly independent, when `A` has no zero
`k`-divisors (for instance `k` a field). -/
theorem linearIndependent_of_orthogonal_idempotents [DecidableEq ι] [NoZeroSMulDivisors k A]
    (e : ι → A) (hmul : ∀ i j, e i * e j = if i = j then e i else 0) (hne : ∀ i, e i ≠ 0) :
    LinearIndependent k e := by
  rw [Fintype.linearIndependent_iff]
  intro g hg j
  have h1 : (∑ i, g i • e i) * e j = g j • e j := by
    rw [Finset.sum_mul]
    simp only [smul_mul_assoc, hmul]
    simp
  rw [hg, zero_mul] at h1
  exact (eq_zero_or_eq_zero_of_smul_eq_zero h1.symm).resolve_right (hne j)

theorem fixed_iff_coeff_symm (φ : A →ₐ[k] A) (e : ι → A) (he : LinearIndependent k e)
    (τ : ι ≃ ι) (hτ : ∀ i, τ (τ i) = i) (hφ : ∀ i, φ (e i) = e (τ i)) (x : ι → k) :
    φ (∑ i, x i • e i) = ∑ i, x i • e i ↔ ∀ i, x i = x (τ i) := by
  have hmap : φ (∑ i, x i • e i) = ∑ j, x (τ j) • e j := by
    rw [map_sum]
    simp only [map_smul, hφ]
    exact Fintype.sum_equiv τ _ _ fun i => by rw [hτ]
  rw [hmap]
  constructor
  · intro hfix
    have h0 : ∑ j, (x (τ j) - x j) • e j = 0 := by
      simp only [sub_smul, Finset.sum_sub_distrib, hfix, sub_self]
    intro i
    have := Fintype.linearIndependent_iff.mp he _ h0 i
    exact (sub_eq_zero.mp this).symm
  · intro hx
    exact Finset.sum_congr rfl fun j _ => by rw [← hx j]
end Fixed

section Main
open QOU.SchurWeyl

/-- **`prop:shell-schur-weyl-self-duality`.** Over any commutative ring `K`:

1. `σ_i ↦ (q − qi) − σ_i` defines an algebra endomorphism `#` of `H_n(q)` with `# ∘ # = id`;
2. for a linearly independent family `e_λ` (indexed by a finite set with an involution
   `λ ↦ λ*`) and the **cited** input `#e_λ = e_{λ*}` (hypothesis `hcited`),
   `#(Σ x_λ e_λ) = Σ x_λ e_λ ↔ ∀ λ, x_λ = x_{λ*}`. -/
theorem shell_schur_weyl_self_duality (K : Type*) [CommRing K] (q qi : K) (n : ℕ) :
    (∀ i, hash K q qi n (Hecke.σ K q qi n i) = algebraMap K _ (q - qi) - Hecke.σ K q qi n i) ∧
    (hash K q qi n).comp (hash K q qi n) = AlgHom.id K _ ∧
    (∀ {ι : Type*} [Fintype ι] (e : ι → Hecke K q qi n), LinearIndependent K e →
      ∀ (star : ι ≃ ι), (∀ l, star (star l) = l) →
      ∀ (_hcited : ∀ l, hash K q qi n (e l) = e (star l)) (x : ι → K),
        hash K q qi n (∑ l, x l • e l) = ∑ l, x l • e l ↔ ∀ l, x l = x (star l)) :=
  ⟨hash_σ K q qi n, hash_hash K q qi n,
    fun e he star hstar hcited x =>
      fixed_iff_coeff_symm (hash K q qi n) e he star hstar hcited x⟩

end Main
end QOU.BraidKnot.ShellSchurWeylSelfDuality
