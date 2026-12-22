import HeckeTemperleyLieb.DemazureCharacter
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
# The Demazure-fiber functional

`prop:demazure-fiber-markov-trace`. At `x_i = q^i` (`i = 0, …, n`) the Demazure character of the
longest permutation is the sum of `q^{|T|}` over the semistandard tableaux `T` of shape `λ` with
entries in `{0, …, n}`. It is positive for `q > 0`, so the functional `T(λ; w)` with
`T(λ; w) · D_{w₀}(λ) = y · D_w(λ)` is unique, and `T(λ; w₀) = y`.

The base ring is any ordered commutative ring; the quotient is stated without dividing.
-/

set_option autoImplicit false

namespace Demazure

open MvPolynomial QOU.Hecke.SymmetricCoxeter

variable {n : ℕ} {R : Type*} [CommRing R]

/-- The Demazure character `D_w(λ)` at `x_i = q^i`. -/
noncomputable def principal (w : Equiv.Perm (Fin (n + 1))) (μ : YoungDiagram) (q : R) : R :=
  aeval (fun i : Fin (n + 1) => q ^ (i : ℕ)) (demChar w μ)

/-- The sum of the entries of a tableau. -/
def entrySum {μ : YoungDiagram} (T : SemistandardYoungTableau μ) : ℕ :=
  ∑ c ∈ μ.cells, T c.1 c.2

/-- `D_{w₀}(λ)` at the principal specialisation is the sum of `q^{|T|}`. -/
theorem principal_longest (μ : YoungDiagram) (hμ : μ.colLen 0 ≤ n + 1) (q : R) :
    principal (longest n) μ q = ∑ T ∈ tableaux μ (n + 1), q ^ entrySum T := by
  rw [principal, demChar_longest μ hμ fun k => q ^ k]
  exact Finset.sum_congr rfl fun T _ => Finset.prod_pow_eq_pow_sum _ _ _

/-- A shape with at most `N` rows has a tableau with entries below `N`: fill row `i` with `i`. -/
theorem tableaux_nonempty (μ : YoungDiagram) (N : ℕ) (hμ : μ.colLen 0 ≤ N) :
    (tableaux μ N).Nonempty :=
  ⟨SemistandardYoungTableau.highestWeight μ, mem_tableaux.2 fun i j h => by
    rw [SemistandardYoungTableau.highestWeight_apply, if_pos h]
    exact (YoungDiagram.mem_iff_lt_colLen.1 h).trans_le ((μ.colLen_anti 0 j j.zero_le).trans hμ)⟩

/-- **`prop:demazure-fiber-markov-trace`.** The product of the Demazure operators along a reduced
word depends only on the permutation. For a shape with at most `n + 1` rows and `q > 0`:

* `D_{w₀}(λ)` at any `x` is the sum of `x^T` over the semistandard tableaux of shape `λ` with
  entries in `{0, …, n}`;
* at `x_i = q^i` the denominator `D_{w₀}(λ)` is the sum of `q^{|T|}` over semistandard tableaux, and is positive;
* the functional `t = y · D_w(λ) / D_{w₀}(λ)`, that is `t · D_{w₀}(λ) = y · D_w(λ)`, takes at most
  one value for each `w`;
* at `w = w₀` it is `y`. -/
theorem fiber_trace [LinearOrder R] [IsStrictOrderedRing R] (μ : YoungDiagram)
    (hμ : μ.colLen 0 ≤ n + 1) {q : R} (hq : 0 < q) (y : R) :
    (∀ (u v : List (Fin n)), (permCoxeterSystem n).IsReduced u → (permCoxeterSystem n).IsReduced v →
        (permCoxeterSystem n).wordProd u = (permCoxeterSystem n).wordProd v →
        ∀ f, demWord u f = demWord v f) ∧
      (∀ x : ℕ → R, aeval (fun i : Fin (n + 1) => x i) (demChar (longest n) μ) =
        ∑ T ∈ tableaux μ (n + 1), ∏ c ∈ μ.cells, x (T c.1 c.2)) ∧
      principal (longest n) μ q = ∑ T ∈ tableaux μ (n + 1), q ^ entrySum T ∧
      0 < principal (longest n) μ q ∧
      (∀ (w : Equiv.Perm (Fin (n + 1))) (t t' : R),
        t * principal (longest n) μ q = y * principal w μ q →
        t' * principal (longest n) μ q = y * principal w μ q → t = t') ∧
      ∀ t : R, t * principal (longest n) μ q = y * principal (longest n) μ q ↔ t = y := by
  have h := principal_longest μ hμ q
  have hpos : 0 < principal (longest n) μ q := by
    rw [h]
    exact Finset.sum_pos (fun T _ => pow_pos hq _) (tableaux_nonempty μ _ hμ)
  exact ⟨fun u v hu hv huv f => demWord_eq hu hv huv f, demChar_longest μ hμ, h, hpos, fun w t t' h1 h2 => mul_right_cancel₀ hpos.ne' (h1.trans h2.symm),
    fun t => ⟨fun ht => mul_right_cancel₀ hpos.ne' ht, fun ht => by rw [ht]⟩⟩

end Demazure
