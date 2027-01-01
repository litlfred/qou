import HeckeTemperleyLieb.DemazureTableaux

/-!
# Demazure characters as sums over standard column sequences

Backs `prop:demazure-standard-columns`. The first item holds for every list of column lengths, in any
order, and every permutation; the second collects the consequences for a partition.
-/

set_option autoImplicit false

universe u

open MvPolynomial Equiv Demazure
open QOU.Hecke.SymmetricCoxeter QOU.Machinery.CoxeterBruhat

namespace QOU.MassArchimedean.DemazureStandardColumns

/-- **Demazure characters as sums over standard column sequences.** -/
theorem demazure_standard_columns {n : ℕ} (μ : YoungDiagram) (hμ : μ.colLen 0 ≤ n + 1) :
    (∀ (ks : List ℕ) (w : Perm (Fin (n + 1))),
      demPerm w (ks.map fun k => colMon (col 1 k)).prod = ∑ T ∈ std w ks, (T.map colMon).prod) ∧
    (∀ w : Perm (Fin (n + 1)), demChar w μ = ∑ T ∈ std w (cols μ), (T.map colMon).prod) ∧
    (∀ u w : Perm (Fin (n + 1)), BruhatLe (permCoxeterSystem n) u w →
      std u (cols μ) ⊆ std w (cols μ)) ∧
    (∀ w : Perm (Fin (n + 1)), (cols μ).map (col 1) ∈ std w (cols μ)) ∧
    (∀ (R : Type u) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (x : Fin (n + 1) → R),
      (∀ y, 0 < x y) →
        (∀ u w : Perm (Fin (n + 1)), BruhatLe (permCoxeterSystem n) u w →
          0 < ∏ y, x y ^ μ.rowLen y ∧ ∏ y, x y ^ μ.rowLen y ≤ aeval x (demChar u μ) ∧
            aeval x (demChar u μ) ≤ aeval x (demChar w μ)) ∧
        ∀ (w : Perm (Fin (n + 1))) (t : R),
          t * aeval x (demChar (longest n) μ) = aeval x (demChar w μ) → 0 < t ∧ t ≤ 1) ∧
    (∀ w : Perm (Fin (n + 1)), aeval (fun _ => (1 : ℤ)) (demChar w μ) = (std w (cols μ)).card) ∧
    (std (longest n) (cols μ)).card = (tableaux μ (n + 1)).card := by
  obtain ⟨-, h2, h3, -, -, h6, h7⟩ := demazure_share.{0} (R := ℤ) (n := n) μ hμ
  refine ⟨demPerm_prod_colMon, fun w => demChar_eq_sum w μ, h2, h3, fun R _ _ _ x hx => ?_, h6, h7⟩
  obtain ⟨-, -, -, h4, h5, -, -⟩ := demazure_share.{0} (R := R) (n := n) μ hμ
  exact ⟨h4 x hx, h5 x hx⟩

end QOU.MassArchimedean.DemazureStandardColumns
