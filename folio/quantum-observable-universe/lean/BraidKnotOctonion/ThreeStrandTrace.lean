import HeckeTemperleyLieb.MarkovMoveInvariance
import MathlibContrib.LowDimTopology.Braids.BraidHeckeFactor

/-!
# On three strands a two-eigenvalue trace is fixed by three numbers

Let two crossings on three strands satisfy the braid relation and `σ - σ⁻¹ = z`. A trace functional on the algebra they
generate is determined by its values at `1`, `σ₀` and `σ₀ σ₁` (`eq_of_three`).

This is the reduction of `W` to `V` on three strands. The multiplicity space of the mixed part of `W ⊗ W ⊗ W` and that of
`V` in `V ⊗ V ⊗ V` both have rank two, and after the crossings are scaled to the same pair of eigenvalues the three values
agree. So the traces of every three-strand braid agree, up to the scale to the power of the writhe.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.ThreeStrandTrace

open QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor

variable {R : Type*} [CommRing R]

section One

variable {B : Type*} [Ring B] [Algebra R B]

/-- The span of the six words `1, p, q, pq, qp, pqp`. -/
def six (p q : B) : Submodule R B := Submodule.span R {1, p, q, p * q, q * p, p * q * p}

variable {p q : B} {z : R}

theorem six_mul (hb : p * q * p = q * p * q) (hp : p * p = 1 + z • p) (hq : q * q = 1 + z • q) {x : B}
    (hx : x ∈ six (R := R) p q) : x * p ∈ six (R := R) p q ∧ x * q ∈ six (R := R) p q := by
  have m : ∀ y ∈ ({1, p, q, p * q, q * p, p * q * p} : Set B), y ∈ six (R := R) p q := fun y h => Submodule.subset_span h
  have m0 := m 1 (by simp)
  have m1 := m p (by simp)
  have m2 := m q (by simp)
  have m3 := m (p * q) (by simp)
  have m4 := m (q * p) (by simp)
  have m5 := m (p * q * p) (by simp)
  induction hx using Submodule.span_induction with
  | mem x h =>
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at h
    rcases h with rfl | rfl | rfl | rfl | rfl | rfl
    · simpa using ⟨m1, m2⟩
    · exact ⟨by rw [hp]; exact add_mem m0 (Submodule.smul_mem _ _ m1), m3⟩
    · exact ⟨m4, by rw [hq]; exact add_mem m0 (Submodule.smul_mem _ _ m2)⟩
    · refine ⟨m5, ?_⟩
      rw [mul_assoc, hq, mul_add, mul_one, mul_smul_comm]; exact add_mem m1 (Submodule.smul_mem _ _ m3)
    · refine ⟨?_, by rw [← hb]; exact m5⟩
      rw [mul_assoc, hp, mul_add, mul_one, mul_smul_comm]; exact add_mem m2 (Submodule.smul_mem _ _ m4)
    · constructor
      · rw [mul_assoc, hp, mul_add, mul_one, mul_smul_comm]; exact add_mem m3 (Submodule.smul_mem _ _ m5)
      · rw [hb, mul_assoc, hq, mul_add, mul_one, mul_smul_comm, ← hb]; exact add_mem m4 (Submodule.smul_mem _ _ m5)
  | zero => simp
  | add x y _ _ hx hy => rw [add_mul, add_mul]; exact ⟨add_mem hx.1 hy.1, add_mem hx.2 hy.2⟩
  | smul r x _ hx => rw [smul_mul_assoc, smul_mul_assoc]; exact ⟨Submodule.smul_mem _ _ hx.1, Submodule.smul_mem _ _ hx.2⟩

/-- A trace functional that vanishes at `1`, `σ₀` and `σ₀ σ₁` vanishes at every braid. -/
theorem eq_zero_of_three (ρ : BraidGroup 2 →* Bˣ) (hz : ∀ i, (ρ (σ i) : B) - ((ρ (σ i))⁻¹ : Bˣ) = z • 1) (T : B →ₗ[R] R)
    (hT : ∀ x y, T (x * y) = T (y * x)) (h0 : T 1 = 0) (h1 : T (ρ (σ 0)) = 0) (h2 : T (ρ (σ 0) * ρ (σ 1)) = 0)
    (b : BraidGroup 2) : T (ρ b) = 0 := by
  have hb : (ρ (σ 0) : B) * ρ (σ 1) * ρ (σ 0) = ρ (σ 1) * ρ (σ 0) * ρ (σ 1) := by
    have := congrArg (fun g => (ρ g : B)) (σ_braid_rel (0 : Fin 2) (by decide))
    simp only [map_mul, Units.val_mul] at this; exact this
  have hs : ∀ i, (ρ (σ i) : B) * ρ (σ i) = 1 + z • (ρ (σ i) : B) := fun i => by
    have := congrArg (fun x => (ρ (σ i) : B) * x) (hz i)
    simp only [mul_sub, Units.mul_inv, mul_smul_comm, mul_one] at this
    rw [← this]; abel
  have hi : ∀ i, (((ρ (σ i))⁻¹ : Bˣ) : B) = ρ (σ i) - z • 1 := fun i => by rw [← hz i]; abel
  have key : ∀ b : BraidGroup 2, ∀ x ∈ six (R := R) (ρ (σ 0) : B) (ρ (σ 1)),
      x * ρ b ∈ six (R := R) (ρ (σ 0) : B) (ρ (σ 1)) ∧ x * ((ρ b)⁻¹ : Bˣ) ∈ six (R := R) (ρ (σ 0) : B) (ρ (σ 1)) := by
    intro b
    have hmem : b ∈ Subgroup.closure (Set.range (σ : Fin 2 → BraidGroup 2)) := by
      have := PresentedGroup.closure_range_of (braidRelators 2)
      change b ∈ Subgroup.closure (Set.range (PresentedGroup.of (rels := braidRelators 2)))
      rw [this]; trivial
    induction hmem using Subgroup.closure_induction with
    | mem g hg =>
      obtain ⟨i, rfl⟩ := hg
      intro x hx
      have h := six_mul hb (hs 0) (hs 1) hx
      rw [hi, mul_sub, mul_smul_comm, mul_one]
      fin_cases i
      · exact ⟨h.1, sub_mem h.1 (Submodule.smul_mem _ _ hx)⟩
      · exact ⟨h.2, sub_mem h.2 (Submodule.smul_mem _ _ hx)⟩
    | one => intro x hx; simpa using hx
    | mul g g' _ _ hg hg' =>
      intro x hx
      rw [map_mul, mul_inv_rev, Units.val_mul, Units.val_mul, ← mul_assoc, ← mul_assoc]
      exact ⟨(hg' _ (hg x hx).1).1, (hg _ (hg' x hx).2).2⟩
    | inv g _ hg => intro x hx; rw [map_inv, inv_inv]; exact (hg x hx).symm
  have h3 : T (ρ (σ 1)) = 0 := by
    have e : (ρ (σ 1) : B) = ((ρ (σ 0) * ρ (σ 1) : Bˣ) : B) * (ρ (σ 0) * ((ρ (σ 0) * ρ (σ 1))⁻¹ : Bˣ)) := by
      rw [← mul_assoc, Units.eq_mul_inv_iff_mul_eq, Units.val_mul, ← mul_assoc, ← hb]
    rw [e, hT, mul_assoc, Units.inv_mul, mul_one, h1]
  have h4 : T (ρ (σ 1) * ρ (σ 0)) = 0 := by rw [hT, h2]
  have h5 : T (ρ (σ 0) * ρ (σ 1) * ρ (σ 0)) = 0 := by
    rw [hT, ← mul_assoc, hs, add_mul, one_mul, smul_mul_assoc, map_add, map_smul, h3, h2, smul_zero, add_zero]
  have hle : six (R := R) (ρ (σ 0) : B) (ρ (σ 1)) ≤ LinearMap.ker T := by
    rw [six, Submodule.span_le]
    rintro x (rfl | rfl | rfl | rfl | rfl | rfl) <;> assumption
  have := hle ((key b 1 (Submodule.subset_span (by simp))).1)
  rwa [one_mul] at this

end One

/-- **Two trace functionals with the same skein relation agree on every three-strand braid** if they agree at `1`, `σ₀`
and `σ₀ σ₁`. -/
theorem eq_of_three {A A' : Type*} [Ring A] [Algebra R A] [Ring A'] [Algebra R A'] {z : R} (ρ : BraidGroup 2 →* Aˣ)
    (ρ' : BraidGroup 2 →* A'ˣ) (hz : ∀ i, (ρ (σ i) : A) - ((ρ (σ i))⁻¹ : Aˣ) = z • 1)
    (hz' : ∀ i, (ρ' (σ i) : A') - ((ρ' (σ i))⁻¹ : A'ˣ) = z • 1) (T : A →ₗ[R] R) (T' : A' →ₗ[R] R)
    (hT : ∀ x y, T (x * y) = T (y * x)) (hT' : ∀ x y, T' (x * y) = T' (y * x)) (h0 : T 1 = T' 1)
    (h1 : T (ρ (σ 0)) = T' (ρ' (σ 0))) (h2 : T (ρ (σ 0) * ρ (σ 1)) = T' (ρ' (σ 0) * ρ' (σ 1))) (b : BraidGroup 2) :
    T (ρ b) = T' (ρ' b) := by
  have h := eq_zero_of_three (B := A × A') (z := z) (MulEquiv.prodUnits.symm.toMonoidHom.comp (ρ.prod ρ'))
    (fun i => Prod.ext (hz i) (hz' i)) (T.comp (LinearMap.fst R A A') - T'.comp (LinearMap.snd R A A'))
    (fun x y => by simp [hT x.1, hT' x.2]) (by simp [h0]) (sub_eq_zero.2 h1) (sub_eq_zero.2 h2) b
  exact sub_eq_zero.1 h

end BraidKnotOctonion.ThreeStrandTrace
