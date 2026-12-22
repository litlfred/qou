/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.KZHolonomy.GaudinCommute
import MathlibExt.KZHolonomy.FlatnessGeneral
import Mathlib.Algebra.Ring.Invertible
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing

/-!
# Algebraic Curvature Cancellation, Infinitesimal Braid 4T Relations, and Coxeter Cocycle Braids

Pure constructive / algebraic companion to `MathlibExt.KZHolonomy.GaudinCommute`
(owner ruling 2026-11-27, bean `qou-dk7p`), isolating the ring- and monoid-theoretic
core of the Knizhnik–Zamolodchikov connection outside `QOU/Transcendental/` with zero
analytic, normed-space, or real/complex transcendental dependencies:

1. **Symmetric-group equivariance (`gaudinOp_equivariant`, `kzOp_equivariant`,
   `kzOp_comp_perm`):** Over any `[Field k] [Ring R] [Algebra k R]`, permuting configuration
   coordinates and tangent vectors conjugates the Gaudin and KZ connection operators by `ρ(π)`.
2. **Kohno's infinitesimal-braid relations (`kzResidue_disjoint_comm`,
   `kzResidue_fourTerm_right`, `kzResidue_fourTerm_left`):** Over an *arbitrary* commutative
   ring `[CommRing k]` and `[Ring R] [Algebra k R]` (any characteristic, no field division),
   the shifted swap residues `t_{ab} = ρ(s_{ab}) - c` satisfy disjoint commutativity
   `[t_{ab}, t_{de}] = 0` and the four-term (`4T`) relations `[t_{ab}, t_{ad} + t_{bd}] = 0`
   and `[t_{ab} + t_{ad}, t_{bd}] = 0` for distinct indices `a, b, d`.
3. **Algebraic flatness defect identity (`flat_defect_identity`):** Over any
   `[CommRing k] [Ring A] [Algebra k A]`, vanishing curvature `L_{hv} - L_{vh} = b a - a b`
   cancels the linear commutator term in the radial variation defect, leaving a purely
   remainder-plus-quadratic identity.
4. **Abstract `Ψ`-cocycle Artin braid relations (`adjSwapPerm_braid`, `adjSwapPerm_comm`,
   `psi_key_braid`, `psi_key_comm`):** In *any* monoid `[Monoid M]`, any generator family
   `g : Fin m → M` and `ψ : Equiv.Perm (Fin (m + 1)) → M` with `IsUnit (ψ 1)` obeying the
   order-guarded key identity `σ⁻¹ j < σ⁻¹ (j+1) → g j * ψ σ = ψ (s_j σ)` satisfies both
   Artin braid relations `g_i g_{i+1} g_i = g_{i+1} g_i g_{i+1}` and far commutativity
   `g_i g_j = g_j g_i` (`i + 2 ≤ j`).
5. **Split-involution eigenprojections and Hecke quadratic (`involutionEP`, `involutionEM`,
   `involution_split_hecke`):** Over any `[CommRing k] [Invertible (2 : k)] [Ring A] [Algebra k A]`,
   an involution `P² = 1` splits into orthogonal idempotents `e± = ⅟2 • (1 ± P)` and
   `β = q • e₊ - q⁻¹ • e₋` satisfies the Hecke quadratic `β² = (q - q⁻¹) • β + 1` for every
   invertible pair `q * qInv = 1`.
-/

set_option autoImplicit false

namespace KZHolonomy

open Equiv Finset

/-! ## 1. Symmetric-group equivariance of Gaudin and KZ operators over `[Field k]` -/

section Equivariance

variable {k : Type*} [Field k] {R : Type*} [Ring R] [Algebra k R] {n : ℕ}

/-- Permuting coordinates and tangent vectors conjugates `gaudinOp` by `ρ(π)`. -/
theorem gaudinOp_equivariant (ρ : Equiv.Perm (Fin n) →* R) (π : Equiv.Perm (Fin n))
    (z u : Fin n → k) :
    ρ π * gaudinOp ρ (z ∘ π) (u ∘ π) = gaudinOp ρ z u * ρ π := by
  have hsw : ∀ a b : Fin n, ρ π * ρ (Equiv.swap a b) = ρ (Equiv.swap (π a) (π b)) * ρ π := by
    intro a b
    rw [Equiv.swap_apply_apply, ← map_mul, ← map_mul]
    congr 1
    ext x
    simp [Perm.mul_apply]
  simp only [gaudinOp, Finset.mul_sum, Finset.sum_mul]
  conv_rhs => rw [← Equiv.sum_comp π]
  refine Finset.sum_congr rfl fun a _ => ?_
  conv_rhs => rw [← Equiv.sum_comp π]
  refine Finset.sum_congr rfl fun b _ => ?_
  have hd : dlogPair (z ∘ π) (u ∘ π) a b = dlogPair z u (π a) (π b) := rfl
  rw [hd, mul_smul_comm, smul_mul_assoc, hsw]

/-- Permuting coordinates and tangent vectors conjugates `kzOp` by `ρ(π)` over any field `k`. -/
theorem kzOp_equivariant_field (ρ : Equiv.Perm (Fin n) →* R) (c : k) (π : Equiv.Perm (Fin n))
    (z u : Fin n → k) :
    ρ π * kzOp ρ c (z ∘ π) (u ∘ π) = kzOp ρ c z u * ρ π := by
  rw [kzOp_eq, kzOp_eq, mul_sub, sub_mul, gaudinOp_equivariant]
  congr 1
  have hsum : (∑ a : Fin n, ∑ b : Fin n, dlogPair (z ∘ π) (u ∘ π) a b * c) =
      ∑ a : Fin n, ∑ b : Fin n, dlogPair z u a b * c := by
    conv_rhs => rw [← Equiv.sum_comp π]
    refine Finset.sum_congr rfl fun a _ => ?_
    conv_rhs => rw [← Equiv.sum_comp π]
    exact Finset.sum_congr rfl fun b _ => rfl
  rw [hsum, (Algebra.commutes (∑ a : Fin n, ∑ b : Fin n, dlogPair z u a b * c) (ρ π)).symm]

/-- Explicit conjugation formula `kzOp ρ c (z ∘ π) (u ∘ π) = ρ(π)⁻¹ · kzOp ρ c z u · ρ(π)`. -/
theorem kzOp_comp_perm (ρ : Equiv.Perm (Fin n) →* R) (c : k) (π : Equiv.Perm (Fin n))
    (z u : Fin n → k) :
    kzOp ρ c (z ∘ π) (u ∘ π) = ρ π⁻¹ * kzOp ρ c z u * ρ π := by
  have h1 : ρ π⁻¹ * ρ π = 1 := by rw [← map_mul, inv_mul_cancel, map_one]
  rw [mul_assoc, ← kzOp_equivariant_field, ← mul_assoc, h1, one_mul]

/-- The weights `d log(z_a − z_b)` on two tangent vectors satisfy the identities of
`General.Arnold`, for pairwise distinct points. -/
theorem dlogPair_arnold {z : Fin n → k} (hz : Function.Injective z) (u v : Fin n → k) :
    General.Arnold (dlogPair z u) (dlogPair z v) where
  symm_x := dlogPair_comm z u
  symm_y := dlogPair_comm z v
  diag_x := dlogPair_self z u
  diag_y := dlogPair_self z v
  triple _ _ _ hab hbd had := arnold_triple hz u v hab hbd had

/-- On the permutation residues the general operator `General.kzOpOf` is `kzOp`. -/
theorem kzOpOf_dlog_eq_kzOp (ρ : Equiv.Perm (Fin n) →* R) (c : k) (z u : Fin n → k) :
    General.kzOpOf (fun a b => ρ (Equiv.swap a b) - algebraMap k R c) (dlogPair z u) =
      kzOp ρ c z u := rfl

/-- **4T implies flatness of the KZ form** (sufficiency in Kohno's criterion): over a field of characteristic zero, for
pairwise distinct points and any residues `Ω` with the 4T relations, the KZ operators
`Σ w_ab(u) Ω_ab` and `Σ w_ab(v) Ω_ab` commute. -/
theorem kzOpOf_dlog_commute [CharZero k] {Ω : Fin n → Fin n → R} (hΩ : General.FourT Ω)
    {z : Fin n → k} (hz : Function.Injective z) (u v : Fin n → k) :
    General.kzOpOf Ω (dlogPair z u) * General.kzOpOf Ω (dlogPair z v) =
      General.kzOpOf Ω (dlogPair z v) * General.kzOpOf Ω (dlogPair z u) := by
  refine General.kzOpOf_commute hΩ (dlogPair_arnold hz u v) fun a b h => ?_
  have h6 : (6 : k) ≠ 0 := by norm_num
  have := congrArg ((6 : k)⁻¹ • ·) h
  simpa only [smul_smul, inv_mul_cancel₀ h6, one_smul] using this

end Equivariance

/-! ## 2. Infinitesimal-braid `4T` and disjoint-commutation relations over `[CommRing k]` -/

section InfinitesimalBraid

variable {k : Type*} [CommRing k] {R : Type*} [Ring R] [Algebra k R] {n : ℕ}

/-- The shifted transposition residue `t_{ab} = ρ(s_{ab}) - c` over any commutative ring `k`. -/
def kzResidue (ρ : Equiv.Perm (Fin n) →* R) (c : k) (a b : Fin n) : R :=
  ρ (Equiv.swap a b) - algebraMap k R c

theorem kzResidue_symm (ρ : Equiv.Perm (Fin n) →* R) (c : k) (a b : Fin n) :
    kzResidue ρ c a b = kzResidue ρ c b a := by
  simp only [kzResidue, Equiv.swap_comm]

/-- Disjoint infinitesimal-braid generators commute over any commutative ring `k`. -/
theorem kzResidue_disjoint_comm (ρ : Equiv.Perm (Fin n) →* R) (c : k)
    {a b d e : Fin n} (had : a ≠ d) (hae : a ≠ e) (hbd : b ≠ d) (hbe : b ≠ e) :
    Commute (kzResidue ρ c a b) (kzResidue ρ c d e) := by
  have hsw : Commute (ρ (Equiv.swap a b)) (ρ (Equiv.swap d e)) := by
    change ρ (Equiv.swap a b) * ρ (Equiv.swap d e) = ρ (Equiv.swap d e) * ρ (Equiv.swap a b)
    rw [← map_mul, ← map_mul, swap_mul_swap_disj had hae hbd hbe]
  exact Commute.sub_left
    (hsw.sub_right (Algebra.commute_algebraMap_right c _))
    (Algebra.commute_algebraMap_left c _)

/-- Conjugating `(a d)` by `(a b)` for distinct `a, b, d` swaps `a` into `b`, giving
`(a b)(a d) = (b d)(a b)`. -/
lemma swap_mul_swap_shared_left {a b d : Fin n} (hab : a ≠ b) (had : a ≠ d) (hbd : b ≠ d) :
    Equiv.swap a b * Equiv.swap a d = Equiv.swap b d * Equiv.swap a b := by
  ext x
  simp only [Perm.mul_apply, swap_apply_def]
  split_ifs <;> simp_all

/-- **Infinitesimal-braid four-term (`4T`) relation (right sum)** over any `[CommRing k]`:
`[t_{ab}, t_{ad} + t_{bd}] = 0` for pairwise distinct `a, b, d`. -/
theorem kzResidue_fourTerm_right (ρ : Equiv.Perm (Fin n) →* R) (c : k)
    {a b d : Fin n} (hab : a ≠ b) (had : a ≠ d) (hbd : b ≠ d) :
    Commute (kzResidue ρ c a b) (kzResidue ρ c a d + kzResidue ρ c b d) := by
  have h1 : ρ (Equiv.swap a b) * ρ (Equiv.swap a d) =
      ρ (Equiv.swap b d) * ρ (Equiv.swap a b) := by
    rw [← map_mul, ← map_mul, swap_mul_swap_shared_left hab had hbd]
  have h2 : ρ (Equiv.swap a b) * ρ (Equiv.swap b d) =
      ρ (Equiv.swap a d) * ρ (Equiv.swap a b) := by
    rw [← map_mul, ← map_mul, Equiv.swap_comm a b,
      swap_mul_swap_shared_left hab.symm hbd had, Equiv.swap_comm b a]
  have hsum : Commute (ρ (Equiv.swap a b)) (ρ (Equiv.swap a d) + ρ (Equiv.swap b d)) := by
    change ρ (Equiv.swap a b) * (ρ (Equiv.swap a d) + ρ (Equiv.swap b d)) =
      (ρ (Equiv.swap a d) + ρ (Equiv.swap b d)) * ρ (Equiv.swap a b)
    rw [mul_add, add_mul, h1, h2, add_comm]
  have hrhs : kzResidue ρ c a d + kzResidue ρ c b d =
      (ρ (Equiv.swap a d) + ρ (Equiv.swap b d)) - algebraMap k R (c + c) := by
    simp only [kzResidue, map_add]
    abel
  rw [hrhs, kzResidue]
  exact Commute.sub_left
    (hsum.sub_right (Algebra.commute_algebraMap_right (c + c) _))
    (Algebra.commute_algebraMap_left c _)

/-- **Infinitesimal-braid four-term (`4T`) relation (left sum)** over any `[CommRing k]`:
`[t_{ab} + t_{ad}, t_{bd}] = 0` for pairwise distinct `a, b, d`. -/
theorem kzResidue_fourTerm_left (ρ : Equiv.Perm (Fin n) →* R) (c : k)
    {a b d : Fin n} (hab : a ≠ b) (had : a ≠ d) (hbd : b ≠ d) :
    Commute (kzResidue ρ c a b + kzResidue ρ c a d) (kzResidue ρ c b d) := by
  have h := kzResidue_fourTerm_right ρ c hbd hab.symm had.symm
  rw [kzResidue_symm ρ c b a, kzResidue_symm ρ c d a] at h
  exact h.symm

/-- The permutation residues satisfy the hypotheses of `General.kzOpOf_commute`. -/
theorem kzResidue_fourT (ρ : Equiv.Perm (Fin n) →* R) (c : k) :
    General.FourT (kzResidue ρ c) where
  symm := kzResidue_symm ρ c
  disj _ _ _ _ h1 h2 h3 h4 := kzResidue_disjoint_comm ρ c h1 h2 h3 h4
  tri _ _ _ hab hbd had := kzResidue_fourTerm_right ρ c hab had hbd

end InfinitesimalBraid

/-! ## 3. Algebraic curvature-defect cancellation over `[CommRing k]` -/

section DefectIdentity

/-- Algebraic curvature cancellation in radial variation: when `P = a + b + d` and the
curvature vanishes (`Lhv - Lvh = b * a - a * b`), the linear commutator term cancels over
any commutative base ring `k` and associative `k`-algebra `A`. -/
theorem flat_defect_identity {k A : Type*} [CommRing k] [Ring A] [Algebra k A]
    (t : k) (P a b d U W Lhv Lvh Lhh : A) (hP : P = a + b + d)
    (hflat : Lhv - Lvh = b * a - a * b) :
    P * W - a * U - (t • (Lvh * U + b * (a * U)) + (1 : k) • (b * U))
      - P * (W - U - t • (b * U))
      = (d - t • (Lhv + Lhh)) * U + t • ((Lhh + b * b + d * b) * U) := by
  subst hP
  obtain rfl : Lvh = Lhv - (b * a - a * b) := by rw [← hflat]; abel
  simp only [one_smul, add_mul, mul_sub, sub_mul, smul_add, smul_sub, smul_mul_assoc,
    mul_smul_comm, mul_assoc]
  abel

end DefectIdentity

/-! ## 4. Coxeter adjacent swaps and abstract `Ψ`-cocycle Artin braid relations -/

section PsiBraidAlgebra

variable {m : ℕ}

/-- The adjacent transposition `s_j = (j  j+1)` on `m + 1` strands. -/
def adjSwapPerm (j : Fin m) : Equiv.Perm (Fin (m + 1)) := Equiv.swap j.castSucc j.succ

theorem adjSwapPerm_val (j : Fin m) (x : Fin (m + 1)) :
    ((adjSwapPerm j x : Fin (m + 1)) : ℕ) =
      if (x : ℕ) = j then (j : ℕ) + 1 else if (x : ℕ) = (j : ℕ) + 1 then j else x := by
  unfold adjSwapPerm
  rw [Equiv.swap_apply_def]
  split_ifs with h1 h2 h3 h4 h3 h4 <;> simp_all [Fin.ext_iff]

@[simp] theorem adjSwapPerm_inv (j : Fin m) : (adjSwapPerm j)⁻¹ = adjSwapPerm j :=
  Equiv.swap_inv _ _

theorem adjSwapPerm_conj (i : Fin m) (a b : Fin (m + 1)) :
    adjSwapPerm i * Equiv.swap a b * adjSwapPerm i =
      Equiv.swap (adjSwapPerm i a) (adjSwapPerm i b) := by
  rw [Equiv.swap_apply_apply, adjSwapPerm_inv]

theorem adjSwapPerm_braid (i k : Fin m) (hk : (k : ℕ) = i + 1) :
    adjSwapPerm i * adjSwapPerm k * adjSwapPerm i =
      adjSwapPerm k * adjSwapPerm i * adjSwapPerm k := by
  have hci : ((i.castSucc : Fin (m + 1)) : ℕ) = i := rfl
  have hsi : ((i.succ : Fin (m + 1)) : ℕ) = i + 1 := rfl
  have hck : ((k.castSucc : Fin (m + 1)) : ℕ) = k := rfl
  have hsk : ((k.succ : Fin (m + 1)) : ℕ) = k + 1 := rfl
  have e1 : adjSwapPerm i k.castSucc = i.castSucc := by
    rw [Fin.ext_iff, adjSwapPerm_val]; simp only [hck, hci]; split_ifs <;> omega
  have e2 : adjSwapPerm i k.succ = k.succ := by
    rw [Fin.ext_iff, adjSwapPerm_val]; simp only [hsk]; split_ifs <;> omega
  have e3 : adjSwapPerm k i.castSucc = i.castSucc := by
    rw [Fin.ext_iff, adjSwapPerm_val]; simp only [hci]; split_ifs <;> omega
  have e4 : adjSwapPerm k i.succ = k.succ := by
    rw [Fin.ext_iff, adjSwapPerm_val]; simp only [hsi, hsk]; split_ifs <;> omega
  conv_lhs => rw [show adjSwapPerm k = Equiv.swap k.castSucc k.succ from rfl,
    adjSwapPerm_conj, e1, e2]
  conv_rhs => rw [show adjSwapPerm i = Equiv.swap i.castSucc i.succ from rfl,
    adjSwapPerm_conj, e3, e4]

theorem adjSwapPerm_comm (i j : Fin m) (h : (i : ℕ) + 2 ≤ j) :
    adjSwapPerm i * adjSwapPerm j = adjSwapPerm j * adjSwapPerm i := by
  have hci : ((i.castSucc : Fin (m + 1)) : ℕ) = i := rfl
  have hcj : ((j.castSucc : Fin (m + 1)) : ℕ) = j := rfl
  have hsj : ((j.succ : Fin (m + 1)) : ℕ) = j + 1 := rfl
  have e1 : adjSwapPerm i j.castSucc = j.castSucc := by
    rw [Fin.ext_iff, adjSwapPerm_val]; simp only [hcj]; split_ifs <;> omega
  have e2 : adjSwapPerm i j.succ = j.succ := by
    rw [Fin.ext_iff, adjSwapPerm_val]; simp only [hsj]; split_ifs <;> omega
  have key : adjSwapPerm i * adjSwapPerm j * adjSwapPerm i = adjSwapPerm j := by
    conv_lhs => rw [show adjSwapPerm j = Equiv.swap j.castSucc j.succ from rfl,
      adjSwapPerm_conj, e1, e2]
    rfl
  calc adjSwapPerm i * adjSwapPerm j
      = adjSwapPerm i * adjSwapPerm j * adjSwapPerm i * adjSwapPerm i := by
        rw [mul_assoc _ (adjSwapPerm i),
          show adjSwapPerm i * adjSwapPerm i = 1 from Equiv.swap_mul_self _ _, mul_one]
    _ = adjSwapPerm j * adjSwapPerm i := by rw [key]

private lemma order_of_val_perm (j : Fin m) (σ : Equiv.Perm (Fin (m + 1)))
    (h : ((σ⁻¹ j.castSucc : Fin (m + 1)) : ℕ) < ((σ⁻¹ j.succ : Fin (m + 1)) : ℕ)) :
    σ⁻¹ j.castSucc < σ⁻¹ j.succ := h

/-- **Abstract Artin braid relation (`g_i g_{i+1} g_i = g_{i+1} g_i g_{i+1}`)** in any monoid `M`
from the order-guarded `ψ`-cocycle key identity `σ⁻¹ j < σ⁻¹ (j+1) → g j * ψ σ = ψ (s_j σ)`. -/
theorem psi_key_braid {M : Type*} [Monoid M]
    (g : Fin m → M) (ψ : Equiv.Perm (Fin (m + 1)) → M) (hψ1 : IsUnit (ψ 1))
    (hkey : ∀ (j : Fin m) (σ : Equiv.Perm (Fin (m + 1))),
      σ⁻¹ j.castSucc < σ⁻¹ j.succ → g j * ψ σ = ψ (adjSwapPerm j * σ))
    (i k : Fin m) (hk : (k : ℕ) = i + 1) :
    g i * g k * g i = g k * g i * g k := by
  refine hψ1.mul_right_cancel ?_
  have hci : ((i.castSucc : Fin (m + 1)) : ℕ) = i := rfl
  have hsi : ((i.succ : Fin (m + 1)) : ℕ) = i + 1 := rfl
  have hck : ((k.castSucc : Fin (m + 1)) : ℕ) = k := rfl
  have hsk : ((k.succ : Fin (m + 1)) : ℕ) = k + 1 := rfl
  have L1 := hkey i 1 (by simp)
  have L2 := hkey k (adjSwapPerm i * 1) (by
    apply order_of_val_perm
    simp only [mul_one, adjSwapPerm_inv, adjSwapPerm_val, hck, hsk]
    split_ifs <;> omega)
  have L3 := hkey i (adjSwapPerm k * (adjSwapPerm i * 1)) (by
    apply order_of_val_perm
    simp only [mul_one, mul_inv_rev, adjSwapPerm_inv, Equiv.Perm.coe_mul, Function.comp_apply,
      adjSwapPerm_val, hci, hsi]
    split_ifs <;> omega)
  have R1 := hkey k 1 (by simp)
  have R2 := hkey i (adjSwapPerm k * 1) (by
    apply order_of_val_perm
    simp only [mul_one, adjSwapPerm_inv, adjSwapPerm_val, hci, hsi]
    split_ifs <;> omega)
  have R3 := hkey k (adjSwapPerm i * (adjSwapPerm k * 1)) (by
    apply order_of_val_perm
    simp only [mul_one, mul_inv_rev, adjSwapPerm_inv, Equiv.Perm.coe_mul, Function.comp_apply,
      adjSwapPerm_val, hck, hsk]
    split_ifs <;> omega)
  calc g i * g k * g i * ψ 1
      = g i * (g k * (g i * ψ 1)) := by simp only [mul_assoc]
    _ = ψ (adjSwapPerm i * (adjSwapPerm k * (adjSwapPerm i * 1))) := by rw [L1, L2, L3]
    _ = ψ (adjSwapPerm k * (adjSwapPerm i * (adjSwapPerm k * 1))) := by
        simp only [mul_one, ← mul_assoc, adjSwapPerm_braid i k hk]
    _ = g k * (g i * (g k * ψ 1)) := by rw [R1, R2, R3]
    _ = g k * g i * g k * ψ 1 := by simp only [mul_assoc]

/-- **Abstract far commutativity (`g_i g_j = g_j g_i` for `i + 2 ≤ j`)** in any monoid `M`
from the order-guarded `ψ`-cocycle key identity. -/
theorem psi_key_comm {M : Type*} [Monoid M]
    (g : Fin m → M) (ψ : Equiv.Perm (Fin (m + 1)) → M) (hψ1 : IsUnit (ψ 1))
    (hkey : ∀ (j : Fin m) (σ : Equiv.Perm (Fin (m + 1))),
      σ⁻¹ j.castSucc < σ⁻¹ j.succ → g j * ψ σ = ψ (adjSwapPerm j * σ))
    (i j : Fin m) (h : (i : ℕ) + 2 ≤ j) :
    g i * g j = g j * g i := by
  refine hψ1.mul_right_cancel ?_
  have hci : ((i.castSucc : Fin (m + 1)) : ℕ) = i := rfl
  have hsi : ((i.succ : Fin (m + 1)) : ℕ) = i + 1 := rfl
  have hcj : ((j.castSucc : Fin (m + 1)) : ℕ) = j := rfl
  have hsj : ((j.succ : Fin (m + 1)) : ℕ) = j + 1 := rfl
  have L1 := hkey j 1 (by simp)
  have L2 := hkey i (adjSwapPerm j * 1) (by
    apply order_of_val_perm
    simp only [mul_one, adjSwapPerm_inv, adjSwapPerm_val, hci, hsi]
    split_ifs <;> omega)
  have R1 := hkey i 1 (by simp)
  have R2 := hkey j (adjSwapPerm i * 1) (by
    apply order_of_val_perm
    simp only [mul_one, adjSwapPerm_inv, adjSwapPerm_val, hcj, hsj]
    split_ifs <;> omega)
  calc g i * g j * ψ 1
      = g i * (g j * ψ 1) := mul_assoc _ _ _
    _ = ψ (adjSwapPerm i * (adjSwapPerm j * 1)) := by rw [L1, L2]
    _ = ψ (adjSwapPerm j * (adjSwapPerm i * 1)) := by
        simp only [mul_one, adjSwapPerm_comm i j h]
    _ = g j * (g i * ψ 1) := by rw [R1, R2]
    _ = g j * g i * ψ 1 := (mul_assoc _ _ _).symm

end PsiBraidAlgebra

/-! ## 5. Split-involution eigenprojections and Hecke quadratic over `[CommRing k]` -/

section SplitInvolution

variable {k : Type*} [CommRing k] [Invertible (2 : k)] {A : Type*} [Ring A] [Algebra k A]

/-- Positive eigenprojection `e₊ = ⅟2 • (1 + P)` of an involution `P² = 1`. -/
def involutionEP (k : Type*) [CommRing k] [Invertible (2 : k)] {A : Type*} [Ring A] [Algebra k A]
    (P : A) : A :=
  (⅟(2 : k)) • (1 + P)

/-- Negative eigenprojection `e₋ = ⅟2 • (1 - P)` of an involution `P² = 1`. -/
def involutionEM (k : Type*) [CommRing k] [Invertible (2 : k)] {A : Type*} [Ring A] [Algebra k A]
    (P : A) : A :=
  (⅟(2 : k)) • (1 - P)

theorem involutionEP_add_EM (P : A) : involutionEP k P + involutionEM k P = 1 := by
  unfold involutionEP involutionEM
  calc (⅟(2 : k)) • (1 + P) + (⅟(2 : k)) • (1 - P)
      = (⅟(2 : k)) • ((1 + P) + (1 - P)) := (smul_add _ _ _).symm
    _ = (⅟(2 : k)) • ((2 : k) • (1 : A)) := by
        congr 1
        rw [two_smul]
        abel
    _ = (⅟(2 : k) * 2) • (1 : A) := (mul_smul _ _ _).symm
    _ = 1 := by rw [invOf_mul_self, one_smul]

theorem mul_involutionEP_of_sq_eq_one {P : A} (hP : P * P = 1) :
    P * involutionEP k P = involutionEP k P := by
  unfold involutionEP
  rw [mul_smul_comm, mul_add, mul_one, hP, add_comm]

theorem mul_involutionEM_of_sq_eq_one {P : A} (hP : P * P = 1) :
    P * involutionEM k P = -involutionEM k P := by
  unfold involutionEM
  rw [mul_smul_comm, mul_sub, mul_one, hP, ← smul_neg, neg_sub]

theorem involutionEP_mul_self {P : A} (hP : P * P = 1) :
    involutionEP k P * involutionEP k P = involutionEP k P := by
  unfold involutionEP
  have h1 : (1 + P) * (1 + P) = (2 : k) • (1 + P) := by
    rw [add_mul, mul_add, mul_add, one_mul, mul_one, one_mul, hP, two_smul]
    abel
  rw [smul_mul_smul_comm, h1, ← mul_smul, mul_assoc, invOf_mul_self, mul_one]

theorem involutionEM_mul_self {P : A} (hP : P * P = 1) :
    involutionEM k P * involutionEM k P = involutionEM k P := by
  unfold involutionEM
  have h1 : (1 - P) * (1 - P) = (2 : k) • (1 - P) := by
    rw [sub_mul, mul_sub, mul_sub, one_mul, mul_one, one_mul, hP, two_smul]
    abel
  rw [smul_mul_smul_comm, h1, ← mul_smul, mul_assoc, invOf_mul_self, mul_one]

theorem involutionEP_mul_EM {P : A} (hP : P * P = 1) :
    involutionEP k P * involutionEM k P = 0 := by
  unfold involutionEP involutionEM
  have h1 : (1 + P) * (1 - P) = 0 := by
    rw [add_mul, mul_sub, mul_sub, one_mul, mul_one, one_mul, hP]
    abel
  rw [smul_mul_smul_comm, h1, smul_zero]

theorem involutionEM_mul_EP {P : A} (hP : P * P = 1) :
    involutionEM k P * involutionEP k P = 0 := by
  unfold involutionEP involutionEM
  have h1 : (1 - P) * (1 + P) = 0 := by
    rw [sub_mul, mul_add, mul_add, one_mul, mul_one, one_mul, hP]
    abel
  rw [smul_mul_smul_comm, h1, smul_zero]

/-- **Split-involution Hecke quadratic over any `[CommRing k] [Invertible (2 : k)]`:**
for `q * qInv = 1`, `β = q • e₊ - qInv • e₋` satisfies `β² = (q - qInv) • β + 1`. -/
theorem involution_split_hecke {P : A} (hP : P * P = 1) {q qInv : k} (hq : q * qInv = 1) :
    (q • involutionEP k P - qInv • involutionEM k P) *
        (q • involutionEP k P - qInv • involutionEM k P) =
      (q - qInv) • (q • involutionEP k P - qInv • involutionEM k P) + (1 : A) := by
  have he1 := involutionEP_add_EM (k := k) P
  calc (q • involutionEP k P - qInv • involutionEM k P) *
          (q • involutionEP k P - qInv • involutionEM k P)
      = (q * q) • involutionEP k P + (qInv * qInv) • involutionEM k P := by
        simp only [sub_mul, mul_sub, smul_mul_smul_comm, involutionEP_mul_self hP,
          involutionEM_mul_self hP, involutionEP_mul_EM hP, involutionEM_mul_EP hP,
          smul_zero, sub_zero, zero_sub, sub_neg_eq_add]
    _ = ((q - qInv) * q + q * qInv) • involutionEP k P +
          (q * qInv - (q - qInv) * qInv) • involutionEM k P := by
        congr 2 <;> ring
    _ = (q - qInv) • (q • involutionEP k P - qInv • involutionEM k P) +
          (q * qInv) • (involutionEP k P + involutionEM k P) := by
        module
    _ = (q - qInv) • (q • involutionEP k P - qInv • involutionEM k P) + (1 : A) := by
        rw [hq, one_smul, he1]

end SplitInvolution

end KZHolonomy
