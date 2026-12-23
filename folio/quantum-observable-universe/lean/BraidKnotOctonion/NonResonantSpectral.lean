import QOU.BraidsAndKnots.FuchsianFormal
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Non-resonance of a spectral residue

If `M = Σ_j μ_j e_j` for a finite family of orthogonal idempotents with `Σ_j e_j = 1`, the
indicial operator `X ↦ kX − (MX − XM)` acts on the Peirce block `e_i X e_j` by
`k − μ_i + μ_j`. So `M` is non-resonant as soon as every `k − μ_i + μ_j`, `k ≥ 1`, is a unit,
and the inverse is `Y ↦ Σ_{i,j} (k − μ_i + μ_j)⁻¹ e_i Y e_j`. Over any commutative ring.
-/

set_option autoImplicit false

open Finset QOU.KZ.FuchsianFormal

namespace QOU.KZ.FuchsianFormal

variable {K R : Type*} [CommRing K] [Ring R] [Algebra K R] {ι : Type*} [Fintype ι]
  [DecidableEq ι] {e : ι → R} (μ : ι → K)

theorem spectral_mul_e (hee : ∀ i j, e i * e j = if i = j then e j else 0) (i : ι) :
    (∑ l, μ l • e l) * e i = μ i • e i := by
  simp only [Finset.sum_mul, smul_mul_assoc, hee, smul_ite, smul_zero, Finset.sum_ite_eq',
    Finset.mem_univ, if_true]

theorem e_mul_spectral (hee : ∀ i j, e i * e j = if i = j then e j else 0) (i : ι) :
    e i * (∑ l, μ l • e l) = μ i • e i := by
  simp only [Finset.mul_sum, mul_smul_comm, hee]
  rw [Finset.sum_eq_single i (fun b _ hb => by rw [if_neg (Ne.symm hb), smul_zero])
    (fun h => absurd (Finset.mem_univ i) h), if_pos rfl]

theorem e_indicial_e (hee : ∀ i j, e i * e j = if i = j then e j else 0) (k : ℕ) (i j : ι)
    (X : R) :
    e i * indicial (∑ l, μ l • e l) k X * e j = ((k : K) - μ i + μ j) • (e i * X * e j) := by
  have h1 : e i * (k : R) = (k : R) * e i := (Nat.cast_commute k (e i)).symm.eq
  simp only [indicial, ad, mul_sub, sub_mul, ← mul_assoc, e_mul_spectral μ hee, h1]
  simp only [mul_assoc, spectral_mul_e μ hee, mul_smul_comm, smul_mul_assoc]
  rw [show ((k : R) * (e i * (X * e j))) = (k : K) • (e i * (X * e j)) by
    rw [Algebra.smul_def, map_natCast]]
  module

/-- **Non-resonance of a spectral residue.** -/
theorem nonResonant_spectral (he1 : ∑ j, e j = 1)
    (hee : ∀ i j, e i * e j = if i = j then e j else 0)
    (hu : ∀ k : ℕ, 0 < k → ∀ i j, IsUnit ((k : K) - μ i + μ j)) :
    NonResonant (∑ l, μ l • e l) := by
  intro k hk
  set M := ∑ l, μ l • e l
  have hsplit : ∀ X : R, X = ∑ i, ∑ j, e i * X * e j := by
    intro X
    simp only [← Finset.sum_mul, ← Finset.mul_sum, he1, one_mul, mul_one]
  set inv : R → R := fun Y => ∑ i, ∑ j, ((hu k hk i j).unit⁻¹ : Kˣ).val • (e i * Y * e j)
  have hblk : ∀ (i j : ι) (Y : R), e i * (e i * Y * e j) * e j = e i * Y * e j := by
    intro i j Y
    rw [show e i * (e i * Y * e j) * e j = (e i * e i) * Y * (e j * e j) by noncomm_ring,
      hee, hee, if_pos rfl, if_pos rfl]
  have hoff : ∀ (i j a b : ι) (Y : R), (a ≠ i ∨ b ≠ j) → e a * (e i * Y * e j) * e b = 0 := by
    intro i j a b Y h
    rcases h with h | h
    · rw [show e a * (e i * Y * e j) * e b = (e a * e i) * Y * e j * e b by noncomm_ring, hee,
        if_neg h]
      simp
    · rw [show e a * (e i * Y * e j) * e b = e a * e i * Y * (e j * e b) by noncomm_ring, hee j b,
        if_neg (Ne.symm h)]
      simp
  have hind_lin : ∀ (c : K) (X : R), indicial M k (c • X) = c • indicial M k X := by
    intro c X
    simp only [indicial, ad, mul_smul_comm, smul_mul_assoc, smul_sub]
  have hind_add : ∀ X Y : R, indicial M k (X + Y) = indicial M k X + indicial M k Y := by
    intro X Y; simp only [indicial, ad, mul_add, add_mul]; abel
  have hind_sum : ∀ (s : Finset ι) (f : ι → R),
      indicial M k (∑ x ∈ s, f x) = ∑ x ∈ s, indicial M k (f x) := by
    intro s f
    induction s using Finset.induction_on with
    | empty => simp [indicial, ad]
    | insert a s ha ih => rw [Finset.sum_insert ha, Finset.sum_insert ha, hind_add, ih]
  have hEI : ∀ (i j : ι) (X : R),
      e i * indicial M k X * e j = ((k : K) - μ i + μ j) • (e i * X * e j) :=
    e_indicial_e μ hee k
  -- `indicial` on a block
  have hind_blk : ∀ (i j : ι) (Y : R),
      indicial M k (e i * Y * e j) = ((k : K) - μ i + μ j) • (e i * Y * e j) := by
    intro i j Y
    rw [hsplit (indicial M k (e i * Y * e j))]
    rw [Finset.sum_eq_single i, Finset.sum_eq_single j]
    · rw [hEI, hblk]
    · intro b _ hb
      rw [hEI, hoff i j i b Y (Or.inr hb), smul_zero]
    · intro h; exact absurd (Finset.mem_univ j) h
    · intro a _ ha
      refine Finset.sum_eq_zero fun b _ => ?_
      rw [hEI, hoff i j a b Y (Or.inl ha), smul_zero]
    · intro h; exact absurd (Finset.mem_univ i) h
  have hright : ∀ Y, indicial M k (inv Y) = Y := by
    intro Y
    simp only [inv, hind_sum, hind_lin, hind_blk, smul_smul]
    conv_rhs => rw [hsplit Y]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [IsUnit.val_inv_mul, one_smul]
  have hleft : ∀ X, inv (indicial M k X) = X := by
    intro X
    simp only [inv, hEI, smul_smul]
    conv_rhs => rw [hsplit X]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [IsUnit.val_inv_mul, one_smul]
  exact ⟨fun X Y h => by rw [← hleft X, h, hleft], fun Y => ⟨inv Y, hright Y⟩⟩

end QOU.KZ.FuchsianFormal
