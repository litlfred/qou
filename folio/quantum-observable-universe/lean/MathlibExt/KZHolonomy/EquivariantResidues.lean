import MathlibExt.KZHolonomy.BlockFourT

/-!
# Equivariant residue families

Step 2a of the higher-spin Drinfeld–Kohno plan
(`docs/audits/2026-12-20-drinfeld-kohno-higher-spin-plan.md`, bean `qou-86jb`).

The KZ holonomy representation of the braid group (`QOU.Transcendental.HeckeTemperleyLieb.
KZHolonomy.BraidRep`) uses a representation `P` of the symmetric group twice: its
transpositions give the residues `Ω_ab = P(s_ab) − c`, and `P(σ)` moves the fibre over a
permuted configuration back. Only the second use needs `P`; the first only needs the residues
to be permuted along with the points,

    `P(π) Ω_ab = Ω_{π a, π b} P(π)`        (`Equivariant P Ω`).

This file states that condition, proves that the KZ operator `General.kzOpOf` is then
equivariant for any weights (`kzOpOf_equivariant`), and gives the two instances that matter:
the permutation residues (`permResid_equivariant`) and the block residues of a cabled
representation, permuted by whole blocks (`blockSum_equivariant`).

Any commutative ring `k`; no division, no analysis, no measured values.
-/

set_option autoImplicit false

open Finset

namespace KZHolonomy.General

variable {k : Type*} [CommRing k] {R : Type*} [Ring R] [Algebra k R]

/-- The residues are permuted with the points: `P(π) Ω_ab = Ω_{π a, π b} P(π)`. -/
structure Equivariant {ι : Type*} (P : Equiv.Perm ι →* R) (Ω : ι → ι → R) : Prop where
  comm : ∀ π a b, P π * Ω a b = Ω (π a) (π b) * P π

/-- **Equivariance of the KZ operator**: `P(π) · Σ x_{πa,πb} Ω_ab = (Σ x_ab Ω_ab) · P(π)`. -/
theorem kzOpOf_equivariant {n : ℕ} {P : Equiv.Perm (Fin n) →* R} {Ω : Fin n → Fin n → R}
    (hP : Equivariant P Ω) (x : Fin n → Fin n → k) (π : Equiv.Perm (Fin n)) :
    P π * kzOpOf Ω (fun a b => x (π a) (π b)) = kzOpOf Ω x * P π := by
  simp only [kzOpOf, Finset.mul_sum, Finset.sum_mul]
  conv_rhs => rw [← Equiv.sum_comp π]
  refine Finset.sum_congr rfl fun a _ => ?_
  conv_rhs => rw [← Equiv.sum_comp π]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [mul_smul_comm, smul_mul_assoc, hP.comm]

variable {ι : Type*} [DecidableEq ι]

/-- The permutation residues `ρ(s_ab) − c` are equivariant for `ρ`. -/
theorem permResid_equivariant (ρ : Equiv.Perm ι →* R) (c : k) :
    Equivariant ρ (fun a b => ρ (Equiv.swap a b) - algebraMap k R c) where
  comm π a b := by
    rw [mul_sub, sub_mul, (Algebra.commutes c (ρ π)).symm, ← map_mul,
      Equiv.mul_swap_eq_swap_mul, map_mul]

variable {m bl : ℕ}

/-- Permuting whole blocks: `π` acts on strands by `(P, i) ↦ (π P, i)`. -/
def blockPerm : Equiv.Perm (Fin m) →* Equiv.Perm (Fin m × Fin bl) where
  toFun π := Equiv.prodCongr π (Equiv.refl _)
  map_one' := by ext <;> rfl
  map_mul' _ _ := by ext <;> rfl

/-- The block residues are equivariant for block permutations, when the strand residues are
equivariant for the strand action. -/
theorem blockSum_equivariant {ρ : Equiv.Perm (Fin m × Fin bl) →* R}
    {Ω : Fin m × Fin bl → Fin m × Fin bl → R} (hΩ : Equivariant ρ Ω) :
    Equivariant (ρ.comp blockPerm) (blockSum Ω) where
  comm π P Q := by
    simp only [blockSum, MonoidHom.comp_apply, Finset.mul_sum, Finset.sum_mul, hΩ.comm]
    rfl

end KZHolonomy.General
