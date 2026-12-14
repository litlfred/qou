import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# The discriminant of a configuration: relabelling-invariant, nonzero exactly off the diagonal,
# homogeneous of degree `n(n − 1)`

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §3, §4 (bean `qou-xp08`, open item 4).

For `x : Fin n → R` over a commutative ring put
`offDiagDisc x = ∏_{i ≠ j} (x i − x j)`, the product over ordered pairs of distinct labels
(`= (−1)^{n(n−1)/2} ∏_{i<j} (x i − x j)²`, the classical discriminant up to sign).

* `offDiagDisc_perm`: it does not depend on the labelling, so it is a function on unordered
  configurations.
* `offDiagDisc_ne_zero_iff`: over a domain it is nonzero exactly when `x` is injective, so on
  configurations of distinct points it takes values in `R \ {0}`.
* `offDiagDisc_smul`: `offDiagDisc (c • x) = c ^ (n * (n − 1)) * offDiagDisc x`.

Read over `ℂ`: the discriminant maps `Conf_n(ℂ)/S_n` to `ℂ^×`, and the loop rotating a
configuration once about the origin goes to a loop winding `n(n − 1)` times around `0`, the
length of the full twist `Δ² = (σ₁ ⋯ σ_{n−1})^n`. Each half-twist `σᵢ` winds once (not proved
here: it needs a winding number, which Mathlib does not have). Algebraic statements only.
-/

namespace QOU.Core.ConfigurationDiscriminant

open Finset

variable {R : Type*} [CommRing R] {n : ℕ}

/-- `∏_{i ≠ j} (x i − x j)`, over ordered pairs of distinct labels. -/
def offDiagDisc (x : Fin n → R) : R := ∏ p ∈ (univ : Finset (Fin n)).offDiag, (x p.1 - x p.2)

/-- Relabelling the points does not change the discriminant. -/
theorem offDiagDisc_perm (x : Fin n → R) (σ : Equiv.Perm (Fin n)) :
    offDiagDisc (x ∘ σ) = offDiagDisc x := by
  unfold offDiagDisc
  refine Finset.prod_nbij' (fun p => (σ p.1, σ p.2)) (fun p => (σ.symm p.1, σ.symm p.2))
    ?_ ?_ ?_ ?_ ?_ <;> simp [Finset.mem_offDiag]

/-- Over a domain the discriminant is nonzero exactly on configurations of distinct points. -/
theorem offDiagDisc_ne_zero_iff [IsDomain R] (x : Fin n → R) :
    offDiagDisc x ≠ 0 ↔ Function.Injective x := by
  unfold offDiagDisc
  rw [Finset.prod_ne_zero_iff]
  constructor
  · intro h i j hij
    by_contra hne
    exact h (i, j) (by simp [Finset.mem_offDiag, hne]) (sub_eq_zero.mpr hij)
  · rintro hx ⟨i, j⟩ hp
    simp only [Finset.mem_offDiag, Finset.mem_univ, true_and] at hp
    exact sub_ne_zero.mpr (hx.ne hp)

/-- Scaling every point by `c` scales the discriminant by `c ^ (n (n − 1))`. -/
theorem offDiagDisc_smul (c : R) (x : Fin n → R) :
    offDiagDisc (fun i => c * x i) = c ^ (n * (n - 1)) * offDiagDisc x := by
  unfold offDiagDisc
  have hcard : ((univ : Finset (Fin n)).offDiag).card = n * (n - 1) := by
    rw [Finset.offDiag_card, Finset.card_univ, Fintype.card_fin, Nat.mul_sub_one]
  simp_rw [← mul_sub]
  rw [Finset.prod_mul_distrib, Finset.prod_const, hcard]

end QOU.Core.ConfigurationDiscriminant
