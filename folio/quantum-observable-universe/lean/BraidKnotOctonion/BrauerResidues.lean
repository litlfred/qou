import MathlibExt.KZHolonomy.EquivariantResidues
import MathlibExt.KZHolonomy.FlatnessGeneral
import BraidKnotOctonion.BrauerTwoStrandSpectral

/-!
# KZ residues from a representation of the Brauer algebra

A representation of the Brauer algebra on `n + 2` strands is a representation `P` of the symmetric
group and an element `E`, the contraction of the strands `0`, `1`, with the relations `IsBrauer`.
The contraction of the strands `a ≠ b` is `K_ab = P(π) E P(π)⁻¹` for any `π` with `π 0 = a`,
`π 1 = b` (`pairOp_eq`). The residues

  `Ω_ab = ½ (P(a b) - K_ab)`

satisfy the 4T relations and are permuted by `P` (`brauerRes_fourT`, `brauerRes_equivariant`). For
the flip and the contraction of a symmetric or alternating form these are the split Casimir
operators of `so(N)` and `sp(N)`. Any commutative ring in which `2` is a unit.
-/

set_option autoImplicit false

namespace QOU.KohnoBCD

open Equiv KZHolonomy.General

variable {k A : Type*} [CommRing k] [Ring A] [Algebra k A] {n : ℕ}

/-- The relations of the Brauer algebra, for the permutations and the contraction of the strands
`0`, `1`. -/
structure IsBrauer (P : Perm (Fin (n + 2)) →* A) (E : A) (ε nN : k) : Prop where
  εε : ε * ε = 1
  stab : ∀ π : Perm (Fin (n + 2)), π 0 = 0 → π 1 = 1 → Commute (P π) E
  pe : P (swap 0 1) * E = ε • E
  ep : E * P (swap 0 1) = ε • E
  ee : E * E = nN • E
  far : ∀ π : Perm (Fin (n + 2)), π 0 ≠ 0 → π 0 ≠ 1 → π 1 ≠ 0 → π 1 ≠ 1 →
    Commute E (P π * E * P π⁻¹)
  left : ∀ π : Perm (Fin (n + 2)), π 0 = 0 → π 1 ≠ 1 →
    E * (P π * E * P π⁻¹) = E * P (swap 1 (π 1))
  right : ∀ π : Perm (Fin (n + 2)), π 0 = 0 → π 1 ≠ 1 →
    (P π * E * P π⁻¹) * E = P (swap 1 (π 1)) * E

/-- A permutation with `0 ↦ a`, `1 ↦ b`, if `a ≠ b`. -/
def pairPerm (a b : Fin (n + 2)) : Perm (Fin (n + 2)) := swap (swap 0 a 1) b * swap 0 a

lemma pairPerm_one (a b : Fin (n + 2)) : pairPerm a b 1 = b := by
  rw [pairPerm, Perm.mul_apply, swap_apply_left]

lemma pairPerm_zero {a b : Fin (n + 2)} (h : a ≠ b) : pairPerm a b 0 = a := by
  rw [pairPerm, Perm.mul_apply, swap_apply_left, swap_apply_of_ne_of_ne _ h]
  intro e
  have : swap 0 a 0 = swap 0 a 1 := by rw [swap_apply_left]; exact e
  exact absurd ((swap 0 a).injective this) (by simp)

/-- The contraction of the strands `a`, `b`; it is `0` for `a = b`. -/
def pairOp (P : Perm (Fin (n + 2)) →* A) (E : A) (a b : Fin (n + 2)) : A :=
  if a = b then 0 else P (pairPerm a b) * E * P (pairPerm a b)⁻¹

/-- The residues `½ (P(a b) - K_ab)`. -/
def brauerRes (P : Perm (Fin (n + 2)) →* A) (E : A) (i2 : k) (a b : Fin (n + 2)) : A :=
  i2 • (P (swap a b) - pairOp P E a b)

variable {P : Perm (Fin (n + 2)) →* A} {E : A} {ε nN i2 : k}

lemma inv_mul_P (π : Perm (Fin (n + 2))) : P π⁻¹ * P π = 1 := by
  rw [← map_mul, inv_mul_cancel, map_one]

lemma P_mul_inv (π : Perm (Fin (n + 2))) : P π * P π⁻¹ = 1 := by
  rw [← map_mul, mul_inv_cancel, map_one]

lemma P_conj_swap (π : Perm (Fin (n + 2))) (a b : Fin (n + 2)) :
    P π * P (swap a b) * P π⁻¹ = P (swap (π a) (π b)) := by
  rw [← map_mul, ← map_mul, swap_apply_apply]

namespace IsBrauer

variable (h : IsBrauer P E ε nN)
include h

lemma conj_eq {π τ : Perm (Fin (n + 2))} (h0 : π 0 = τ 0) (h1 : π 1 = τ 1) :
    P π * E * P π⁻¹ = P τ * E * P τ⁻¹ := by
  have hs := h.stab (τ⁻¹ * π) (by rw [Perm.mul_apply, h0, Perm.inv_def, Equiv.symm_apply_apply])
    (by rw [Perm.mul_apply, h1, Perm.inv_def, Equiv.symm_apply_apply])
  have e : P π = P τ * P (τ⁻¹ * π) := by rw [← map_mul, mul_inv_cancel_left]
  have e' : P π⁻¹ = P (τ⁻¹ * π)⁻¹ * P τ⁻¹ := by rw [← map_mul, mul_inv_rev, inv_inv,
    mul_assoc, mul_inv_cancel, mul_one]
  rw [e, e', mul_assoc (P τ), hs.eq]
  calc P τ * (E * P (τ⁻¹ * π)) * (P (τ⁻¹ * π)⁻¹ * P τ⁻¹)
      = P τ * E * (P (τ⁻¹ * π) * P (τ⁻¹ * π)⁻¹) * P τ⁻¹ := by simp only [mul_assoc]
    _ = _ := by rw [P_mul_inv, mul_one]

/-- `K_ab = P(π) E P(π)⁻¹` for any `π` with `0 ↦ a`, `1 ↦ b`. -/
theorem pairOp_eq (π : Perm (Fin (n + 2))) : pairOp P E (π 0) (π 1) = P π * E * P π⁻¹ := by
  have hne : π 0 ≠ π 1 := fun e => absurd (π.injective e) (by simp)
  rw [pairOp, if_neg hne]
  exact h.conj_eq (pairPerm_zero hne) (pairPerm_one _ _)

lemma pairOp_zero_one : pairOp P E 0 1 = E := by
  have := h.pairOp_eq 1
  rwa [Perm.one_apply, Perm.one_apply, inv_one, map_one, one_mul, mul_one] at this

/-- The contractions are permuted by `P`. -/
theorem conj_pairOp (π : Perm (Fin (n + 2))) (a b : Fin (n + 2)) :
    P π * pairOp P E a b * P π⁻¹ = pairOp P E (π a) (π b) := by
  by_cases hab : a = b
  · subst hab
    rw [pairOp, pairOp, if_pos rfl, if_pos rfl, mul_zero, zero_mul]
  · have e := h.pairOp_eq (pairPerm a b)
    have e' := h.pairOp_eq (π * pairPerm a b)
    rw [pairPerm_zero hab, pairPerm_one] at e
    rw [Perm.mul_apply, Perm.mul_apply, pairPerm_zero hab, pairPerm_one] at e'
    rw [e, e', mul_inv_rev, map_mul, map_mul]
    simp only [mul_assoc]

theorem pairOp_symm (a b : Fin (n + 2)) : pairOp P E a b = pairOp P E b a := by
  by_cases hab : a = b
  · rw [hab]
  have key : pairOp P E 1 0 = pairOp P E 0 1 := by
    have := h.conj_pairOp (swap 0 1) 0 1
    rw [swap_apply_left, swap_apply_right, h.pairOp_zero_one, h.pe, swap_inv, smul_mul_assoc, h.ep,
      smul_smul, h.εε, one_smul] at this
    rw [h.pairOp_zero_one]; exact this.symm
  have e := h.conj_pairOp (pairPerm a b) 0 1
  have e' := h.conj_pairOp (pairPerm a b) 1 0
  rw [pairPerm_zero hab, pairPerm_one] at e e'
  rw [← e, ← e', key]

/-- Strands `0, 1` and a third one. -/
lemma three {d : Fin (n + 2)} (h0 : d ≠ 0) (h1 : d ≠ 1) :
    E * pairOp P E 0 d = E * P (swap 1 d) ∧ pairOp P E 0 d * E = P (swap 1 d) * E ∧
      E * pairOp P E 1 d = E * P (swap 0 d) ∧ pairOp P E 1 d * E = P (swap 0 d) * E := by
  have e0 : (swap 1 d) 0 = 0 := swap_apply_of_ne_of_ne (by simp) h0.symm
  have e1 : (swap 1 d) 1 = d := swap_apply_left _ _
  have hp := h.pairOp_eq (swap 1 d)
  have hl := h.left (swap 1 d) e0 (by rwa [e1])
  have hr := h.right (swap 1 d) e0 (by rwa [e1])
  rw [← hp, e0, e1] at hl hr
  have s0 : swap (0 : Fin (n + 2)) 1 d = d := swap_apply_of_ne_of_ne h0 h1
  have c := h.conj_pairOp (swap 0 1) 0 d
  have c' := P_conj_swap (P := P) (swap 0 1) 1 d
  rw [swap_apply_left, s0] at c
  rw [swap_apply_right, s0] at c'
  refine ⟨hl, hr, ?_, ?_⟩
  · have : E * P (swap 0 1) * (pairOp P E 0 d) * P (swap 0 1)⁻¹ =
        E * P (swap 0 1) * P (swap 1 d) * P (swap 0 1)⁻¹ := by
      rw [h.ep, smul_mul_assoc, smul_mul_assoc, hl, smul_mul_assoc, smul_mul_assoc]
    rwa [mul_assoc, mul_assoc, ← mul_assoc (P (swap 0 1)), c, mul_assoc, mul_assoc,
      ← mul_assoc (P (swap 0 1)), c'] at this
  · have i : P (swap 0 1)⁻¹ * E = ε • E := by rw [swap_inv, h.pe]
    have : P (swap 0 1) * pairOp P E 0 d * (P (swap 0 1)⁻¹ * E) =
        P (swap 0 1) * P (swap 1 d) * (P (swap 0 1)⁻¹ * E) := by
      rw [i, mul_smul_comm, mul_smul_comm, mul_assoc, hr, mul_assoc]
    rwa [← mul_assoc, c, ← mul_assoc, c'] at this

/-- **The residues of a representation of the Brauer algebra are permuted by `P`.** -/
theorem brauerRes_equivariant (i2 : k) : Equivariant P (brauerRes P E i2) where
  comm π a b := by
    have e : P π * (P (swap a b) - pairOp P E a b) * P π⁻¹ =
        P (swap (π a) (π b)) - pairOp P E (π a) (π b) := by
      rw [mul_sub, sub_mul, P_conj_swap, h.conj_pairOp]
    rw [brauerRes, brauerRes, ← e, mul_smul_comm, smul_mul_assoc, mul_assoc _ (P π⁻¹), inv_mul_P,
      mul_one]

/-- **The 4T relations for the residues of a representation of the Brauer algebra.** -/
theorem brauerRes_fourT (i2 : k) : FourT (brauerRes P E i2) := by
  have hq := h.brauerRes_equivariant i2
  have conj (π) (a b) : P π * brauerRes P E i2 a b * P π⁻¹ = brauerRes P E i2 (π a) (π b) := by
    rw [hq.comm, mul_assoc, P_mul_inv, mul_one]
  -- commuting is invariant under conjugation
  have cj (π : Perm (Fin (n + 2))) {x y : A} (hxy : Commute x y) :
      Commute (P π * x * P π⁻¹) (P π * y * P π⁻¹) := by
    have m (x y : A) : P π * x * P π⁻¹ * (P π * y * P π⁻¹) = P π * (x * y) * P π⁻¹ := by
      calc _ = P π * x * (P π⁻¹ * P π) * y * P π⁻¹ := by simp only [mul_assoc]
        _ = _ := by rw [inv_mul_P, mul_one]; simp only [mul_assoc]
    rw [Commute, SemiconjBy, m, m, hxy.eq]
  have diag (a : Fin (n + 2)) (x : A) : Commute (brauerRes P E i2 a a) x := by
    rw [brauerRes, pairOp, if_pos rfl, swap_self, sub_zero]
    exact ((map_one P).symm ▸ Commute.one_left x : Commute (P 1) x).smul_left i2
  refine ⟨fun a b => by rw [brauerRes, brauerRes, swap_comm, h.pairOp_symm], ?_, ?_⟩
  · intro a b c d hac had hbc hbd
    by_cases hab : a = b
    · rw [hab]; exact diag b _
    by_cases hcd : c = d
    · rw [hcd]; exact (diag d _).symm
    obtain ⟨c', rfl⟩ := (pairPerm a b).surjective c
    obtain ⟨d', rfl⟩ := (pairPerm a b).surjective d
    have key : Commute (brauerRes P E i2 0 1) (brauerRes P E i2 c' d') := by
      have c0 : c' ≠ 0 := fun e => hac (by rw [e, pairPerm_zero hab])
      have c1 : c' ≠ 1 := fun e => hbc (by rw [e, pairPerm_one])
      have d0 : d' ≠ 0 := fun e => had (by rw [e, pairPerm_zero hab])
      have d1 : d' ≠ 1 := fun e => hbd (by rw [e, pairPerm_one])
      have hcd' : c' ≠ d' := fun e => hcd (by rw [e])
      have a1 : Commute (P (swap 0 1)) (brauerRes P E i2 c' d') := by
        have := hq.comm (swap 0 1) c' d'
        rwa [swap_apply_of_ne_of_ne c0 c1, swap_apply_of_ne_of_ne d0 d1] at this
      have a2 : Commute E (brauerRes P E i2 c' d') := by
        have f := h.far (pairPerm c' d')
        rw [pairPerm_zero hcd', pairPerm_one] at f
        have g := h.stab (swap c' d') (swap_apply_of_ne_of_ne c0.symm d0.symm)
          (swap_apply_of_ne_of_ne c1.symm d1.symm)
        rw [brauerRes, pairOp, if_neg hcd']
        exact (g.symm.sub_right (f c0 c1 d0 d1)).smul_right i2
      rw [brauerRes, h.pairOp_zero_one]
      exact (a1.sub_left a2).smul_left i2
    have := cj (pairPerm a b) key
    rwa [conj, conj, pairPerm_zero hab, pairPerm_one] at this
  · intro a b d hab hbd had
    obtain ⟨d', rfl⟩ := (pairPerm a b).surjective d
    have d0 : d' ≠ 0 := fun e => had (by rw [e, pairPerm_zero hab])
    have d1 : d' ≠ 1 := fun e => hbd (by rw [e, pairPerm_one])
    have key : Commute (brauerRes P E i2 0 1)
        (brauerRes P E i2 0 d' + brauerRes P E i2 1 d') := by
      have a1 : Commute (P (swap 0 1)) (brauerRes P E i2 0 d' + brauerRes P E i2 1 d') := by
        have u := hq.comm (swap 0 1) 0 d'
        have v := hq.comm (swap 0 1) 1 d'
        rw [swap_apply_of_ne_of_ne d0 d1] at u v
        rw [swap_apply_left] at u
        rw [swap_apply_right] at v
        rw [Commute, SemiconjBy, mul_add, add_mul, u, v, add_comm]
      obtain ⟨x, y, z, w⟩ := h.three d0 d1
      have a2 : Commute E (brauerRes P E i2 0 d' + brauerRes P E i2 1 d') := by
        rw [Commute, SemiconjBy, brauerRes, brauerRes, ← smul_add, mul_smul_comm, smul_mul_assoc]
        congr 1
        rw [mul_add, mul_sub, mul_sub, x, z, add_mul, sub_mul, sub_mul, y, w]
        abel
      rw [brauerRes, h.pairOp_zero_one]
      exact (a1.sub_left a2).smul_left i2
    have := cj (pairPerm a b) key
    rwa [mul_add, add_mul, conj, conj, conj, pairPerm_zero hab, pairPerm_one] at this

end IsBrauer

end QOU.KohnoBCD
