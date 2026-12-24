import MathlibExt.KZHolonomy.EquivariantResidues
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Fintype.Pi

/-!
# Permutations inside the blocks, and the symmetric corner

Step 2b of the higher-spin Drinfeld–Kohno plan
(`docs/audits/2026-12-20-drinfeld-kohno-higher-spin-plan.md`, bean `qou-86jb`).

The spin-`j` KZ system lives on `m` blocks of `bl = 2j` strands, and its residues are the block
residues `B(P, Q) = Σ_{i,j} Ω_{(P,i),(Q,j)}` (`blockSum`). Spin `j` itself is the symmetric part
of each block: the image of the symmetriser of the strands inside each block. This file proves
the algebra that keeps the KZ system on that part.

* `innerPerm τ`: permute the strands of block `P` by `τ P`, `(P, i) ↦ (P, τ P i)`.
* `blockSum_innerPerm_comm`: an in-block permutation commutes with every block residue, when the
  strand residues are equivariant. The sum over the strands of a block does not see their order.
* `blockPerm_innerPerm`: moving whole blocks by `π` turns `innerPerm τ` into
  `innerPerm (τ ∘ π⁻¹)`.
* `innerSym ρ = Σ_τ ρ(innerPerm τ)`, the symmetriser of every block at once, with no division.
  `innerSym_mul_self`: `innerSym² = (bl!)^m · innerSym`, so where `(bl!)^m` is a unit (over a
  `ℚ`-algebra) `innerSym/(bl!)^m` is an idempotent. `innerSym_comm_blockSum` and
  `innerSym_comm_blockPerm`: it commutes with every block residue and every block permutation.
* `MonoidHom.commute_of_closure_eq_top`: a homomorphism into the units commutes with `u` once its
  values on a generating set do.

With these, the spin-`j` braid representation commutes with `innerSym`
(`kzBraidRepBlock_comm_innerSym`), so it maps the image of `innerSym` to itself.

Any commutative ring `k`; no division, no analysis, no measured values.
-/

set_option autoImplicit false

open Finset

namespace KZHolonomy.General

variable {k : Type*} [CommRing k] {R : Type*} [Ring R] [Algebra k R]
variable {m bl : ℕ}

/-- Permute the strands inside each block: `(P, i) ↦ (P, τ P i)`. -/
def innerPerm (τ : Fin m → Equiv.Perm (Fin bl)) : Equiv.Perm (Fin m × Fin bl) where
  toFun x := (x.1, τ x.1 x.2)
  invFun x := (x.1, (τ x.1).symm x.2)
  left_inv x := by simp
  right_inv x := by simp

@[simp] theorem innerPerm_apply (τ : Fin m → Equiv.Perm (Fin bl)) (x : Fin m × Fin bl) :
    innerPerm τ x = (x.1, τ x.1 x.2) := rfl

/-- **An in-block permutation commutes with every block residue.** -/
theorem blockSum_innerPerm_comm {ρ : Equiv.Perm (Fin m × Fin bl) →* R}
    {Ω : Fin m × Fin bl → Fin m × Fin bl → R} (hΩ : Equivariant ρ Ω)
    (τ : Fin m → Equiv.Perm (Fin bl)) (P Q : Fin m) :
    ρ (innerPerm τ) * blockSum Ω P Q = blockSum Ω P Q * ρ (innerPerm τ) := by
  simp only [blockSum, Finset.mul_sum, Finset.sum_mul, hΩ.comm, innerPerm_apply]
  refine (Equiv.sum_comp (τ P)
    (fun i => ∑ j, Ω (P, i) (Q, τ Q j) * ρ (innerPerm τ))).trans ?_
  exact Finset.sum_congr rfl fun i _ =>
    Equiv.sum_comp (τ Q) (fun j => Ω (P, i) (Q, j) * ρ (innerPerm τ))

/-- Moving whole blocks by `π` conjugates `innerPerm τ` to `innerPerm (τ ∘ π⁻¹)`. -/
theorem blockPerm_innerPerm (π : Equiv.Perm (Fin m)) (τ : Fin m → Equiv.Perm (Fin bl)) :
    (blockPerm (bl := bl) π) * innerPerm τ = innerPerm (fun P => τ (π⁻¹ P)) * blockPerm π := by
  ext x <;> simp [blockPerm, Equiv.Perm.mul_apply]

/-- The symmetriser of every block at once, without the normalising `1/(bl!)^m`. -/
def innerSym (ρ : Equiv.Perm (Fin m × Fin bl) →* R) : R :=
  ∑ τ : Fin m → Equiv.Perm (Fin bl), ρ (innerPerm τ)

theorem innerPerm_mul (τ τ' : Fin m → Equiv.Perm (Fin bl)) :
    innerPerm τ * innerPerm τ' = innerPerm (τ * τ') := by
  ext x <;> simp [Equiv.Perm.mul_apply]

/-- `innerSym² = (bl!)^m · innerSym`: `innerSym / (bl!)^m` is idempotent wherever `(bl!)^m` is a
unit. -/
theorem innerSym_mul_self (ρ : Equiv.Perm (Fin m × Fin bl) →* R) :
    innerSym ρ * innerSym ρ = ((bl.factorial ^ m : ℕ) : R) * innerSym ρ := by
  simp only [innerSym, Finset.sum_mul, Finset.mul_sum, ← map_mul, innerPerm_mul]
  rw [Finset.sum_congr rfl fun τ _ => Fintype.sum_equiv (Equiv.mulRight τ)
    (fun τ' => ρ (innerPerm (τ' * τ))) (fun τ' => ρ (innerPerm τ')) (fun _ => rfl),
    Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← Finset.mul_sum]
  simp [Fintype.card_pi, Fintype.card_perm]

/-- `innerSym` commutes with every block residue. -/
theorem innerSym_comm_blockSum {ρ : Equiv.Perm (Fin m × Fin bl) →* R}
    {Ω : Fin m × Fin bl → Fin m × Fin bl → R} (hΩ : Equivariant ρ Ω) (P Q : Fin m) :
    innerSym ρ * blockSum Ω P Q = blockSum Ω P Q * innerSym ρ := by
  simp only [innerSym, Finset.sum_mul, Finset.mul_sum, blockSum_innerPerm_comm hΩ]

/-- `innerSym` commutes with every block permutation. -/
theorem innerSym_comm_blockPerm (ρ : Equiv.Perm (Fin m × Fin bl) →* R)
    (π : Equiv.Perm (Fin m)) :
    ρ (blockPerm π) * innerSym ρ = innerSym ρ * ρ (blockPerm π) := by
  simp only [innerSym, Finset.sum_mul, Finset.mul_sum, ← map_mul, blockPerm_innerPerm]
  exact Fintype.sum_equiv (Equiv.arrowCongr π (Equiv.refl _)) _ _ fun τ => rfl

end KZHolonomy.General

/-- A homomorphism into the units commutes with `u` everywhere once it does on a generating set. -/
theorem MonoidHom.commute_of_closure_eq_top {G M : Type*} [Group G] [Monoid M] (f : G →* Mˣ)
    {s : Set G} (hs : Subgroup.closure s = ⊤) {u : M} (h : ∀ x ∈ s, Commute u (f x : M))
    (g : G) : Commute u (f g : M) := by
  let S : Subgroup G :=
    { carrier := {g | Commute u (f g : M)}
      mul_mem' := fun {a b} ha hb => by
        simp only [Set.mem_setOf_eq, map_mul, Units.val_mul] at ha hb ⊢
        exact ha.mul_right hb
      one_mem' := by simp only [Set.mem_setOf_eq, map_one, Units.val_one]; exact Commute.one_right u
      inv_mem' := fun {a} ha => by
        simp only [Set.mem_setOf_eq, map_inv] at ha ⊢
        exact ha.units_inv_right }
  have hS : Subgroup.closure s ≤ S := (Subgroup.closure_le S).2 h
  exact hS (hs ▸ Subgroup.mem_top g)
