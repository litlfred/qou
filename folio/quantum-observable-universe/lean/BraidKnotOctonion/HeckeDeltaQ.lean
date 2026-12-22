import BraidKnotOctonion.HeckeFrobeniusFormula
import BraidKnotOctonion.HeckeProductSurjective

/-!
# The `δ_q`-decoration of the Hecke algebra

`δ_q : H_n(q) → R^{Par(n)}`, `δ_q(b) = (χ_λ(b))_{λ ⊢ n}`, where `χ_λ` is the trace of the seminormal
representation of shape `λ`. Strands are counted by `n + 1`, so `Hecke R q qi n` is `H_{n+1}(q)`.

Over a commutative ring in which `q` and the `1 − q^m`, `m ≠ 0`, are units, `deltaQ_frobenius` says
that on blocks of consecutive generators the components of `δ_q` are the coefficients of
`∏_i q̃_{μ_i}` in the Schur polynomials. That `δ_q` is onto with the commutators as its kernel is
proved in `HeckeCharacterTable` (`deltaQ_surjective`, `ker_deltaQ`, `existsUnique_trace_eq`).

LaTeX label: `def:delta-q-decoration`

-- Ref: [hoefsmit1974] the seminormal representations; [wenzl1988] §2, Cor. 2.3.
-- Ref: [ram1991-frobenius-formula] Thm. 4.14.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HeckeDeltaQ

open Finset QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.HeckeFrobenius
open QOU.SchurWeyl.SeminormalRep QOU.Mathlib.RSSYTSchur

variable {R : Type*} [CommRing R] {q : R} (qi : R) (hqi : q * qi = 1) (hq : GenericUnits q) (n : ℕ)

/-- **The `δ_q`-decoration** `b ↦ (χ_λ(b))_λ`. -/
noncomputable def deltaQ : Hecke R q qi n →ₗ[R] (Nat.Partition (n + 1) → R) :=
  LinearMap.pi fun lam => LinearMap.trace R (StandardYoungTableau (partitionShape lam) → R) ∘ₗ
    (seminormalRepEndOf q qi hqi hq n (partitionShape_card_succ lam)).toLinearMap

theorem deltaQ_apply (x : Hecke R q qi n) (lam : Nat.Partition (n + 1)) :
    deltaQ qi hqi hq n x lam = character qi hqi hq n (partitionShape_card_succ lam) x := rfl

theorem deltaQ_mul_comm (x y : Hecke R q qi n) :
    deltaQ qi hqi hq n (x * y) = deltaQ qi hqi hq n (y * x) := by
  funext lam
  rw [deltaQ_apply, deltaQ_apply, character, character, map_mul (seminormalRepEndOf _ _ _ _ _ _),
    map_mul (seminormalRepEndOf _ _ _ _ _ _), LinearMap.trace_mul_comm]

/-- **The components of `δ_q` on blocks of consecutive generators** (`frobenius_formula_blocks`). -/
theorem deltaQ_frobenius (left : ℕ → Bool) (l : List ℕ) (hl : size l = n + 1) {N : ℕ}
    (x : Fin N → R) :
    ∑ lam, deltaQ qi hqi hq n (word q qi left (bits l) n) lam * bsum (partitionShape lam) N x =
      (l.map fun m => ramPoly q qi (m + 1) x).prod := by
  rw [← frobenius_formula_blocks qi hqi hq left l n hl x,
    ← Equiv.sum_comp (partitionShapeEquiv (n + 1))]
  rfl

end QOU.SchurWeyl.HeckeDeltaQ
