import MathlibExt.KZHolonomy.InnerSymAbsorb
import MathlibExt.KZHolonomy.BlockStrands

/-!
# The in-block residues and permutations act on the symmetric corner by scalars

With `m + 1` blocks of `k + 1` strands, `ρ` a representation of the permutations of the strands,
`e = u · innerSym ρ` the normalised block symmetriser (`u = algebraMap w`):

* `innerHom_eq_innerPerm`: a permutation of block `a` is the in-block permutation that is `τ` on
  block `a` and the identity elsewhere;
* `innerHom_mul_innerSymNorm`, `innerSymNorm_mul_innerHom`: those fix `e` on either side;
* `resid_mul_innerSymNorm`, `innerSymNorm_mul_resid`: the residue `ρ(s_{(a,s),(a,t)}) − c` of two
  strands of one block (equal strands allowed) acts on `e` as `1 − c`, on either side.
-/

namespace KZHolonomy.General

variable {k : Type*} [CommRing k] {R : Type*} [Ring R] [Algebra k R] {m n : ℕ}

theorem innerHom_eq_innerPerm (a : Fin (m + 1)) (τ : Equiv.Perm (Fin (n + 1))) :
    innerHom a τ = innerPerm (Function.update 1 a τ) := by
  ext p : 1
  rw [innerHom_apply, innerPerm_apply]
  by_cases h : p.1 = a
  · subst h; simp
  · simp [h, Function.update_of_ne h]

variable (ρ : Equiv.Perm (Fin (m + 1) × Fin (n + 1)) →* R) (w : k)

theorem innerHom_mul_innerSymNorm (a : Fin (m + 1)) (τ : Equiv.Perm (Fin (n + 1))) :
    ρ (innerHom a τ) * innerSymNorm ρ (algebraMap k R w) = innerSymNorm ρ (algebraMap k R w) := by
  rw [innerSymNorm, ← mul_assoc, ← (Algebra.commute_algebraMap_left w _).eq, mul_assoc,
    innerHom_eq_innerPerm, innerPerm_mul_innerSym]

theorem innerSymNorm_mul_innerHom (a : Fin (m + 1)) (τ : Equiv.Perm (Fin (n + 1))) :
    innerSymNorm ρ (algebraMap k R w) * ρ (innerHom a τ) = innerSymNorm ρ (algebraMap k R w) := by
  rw [innerSymNorm, mul_assoc, innerHom_eq_innerPerm, innerSym_mul_innerPerm]

theorem swap_mul_innerSymNorm (a : Fin (m + 1)) (s t : Fin (n + 1)) :
    ρ (Equiv.swap (a, s) (a, t)) * innerSymNorm ρ (algebraMap k R w) =
      innerSymNorm ρ (algebraMap k R w) := by
  rw [swap_eq_innerPerm, ← innerHom_eq_innerPerm]
  exact innerHom_mul_innerSymNorm ρ w a _

theorem innerSymNorm_mul_swap (a : Fin (m + 1)) (s t : Fin (n + 1)) :
    innerSymNorm ρ (algebraMap k R w) * ρ (Equiv.swap (a, s) (a, t)) =
      innerSymNorm ρ (algebraMap k R w) := by
  rw [swap_eq_innerPerm, ← innerHom_eq_innerPerm]
  exact innerSymNorm_mul_innerHom ρ w a _

/-- **An in-block residue acts on the symmetric corner as `1 − c`.** -/
theorem resid_mul_innerSymNorm (c : k) (a : Fin (m + 1)) (s t : Fin (n + 1)) :
    (ρ (Equiv.swap (a, s) (a, t)) - algebraMap k R c) * innerSymNorm ρ (algebraMap k R w) =
      (1 - c) • innerSymNorm ρ (algebraMap k R w) := by
  rw [sub_mul, swap_mul_innerSymNorm, sub_smul, one_smul, Algebra.smul_def]

theorem innerSymNorm_mul_resid (c : k) (a : Fin (m + 1)) (s t : Fin (n + 1)) :
    innerSymNorm ρ (algebraMap k R w) * (ρ (Equiv.swap (a, s) (a, t)) - algebraMap k R c) =
      (1 - c) • innerSymNorm ρ (algebraMap k R w) := by
  rw [mul_sub, innerSymNorm_mul_swap, sub_smul, one_smul, Algebra.smul_def,
    (Algebra.commute_algebraMap_left c _).eq]

end KZHolonomy.General
