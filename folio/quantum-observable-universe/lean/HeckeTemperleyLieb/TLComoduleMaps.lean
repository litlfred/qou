import HeckeTemperleyLieb.TLRectFibreBasis
import HeckeTemperleyLieb.KaroubiTLEquivalence

/-!
# The Temperley–Lieb diagrams and the comodule maps, every item

`temperley_lieb_comodule_maps_every_item` puts into one statement: the diagram maps are a basis of the module of comodule maps between
tensor powers of the fundamental comodule of quantum `SL₂`, whose rank is a Catalan number or zero, and the Temperley–Lieb category and
its idempotent completion are equivalent to those of the tensor powers. The coefficients form any commutative ring and `q` is any unit.
-/

set_option autoImplicit false

universe u

namespace QOU.HeckeTemperleyLieb.TLRectFibre

open CategoryTheory CategoryTheory.Idempotents RTL QOU.HeckeTemperleyLieb.TLRect Coproduct

/-- **Every item of `prop:temperley-lieb-comodule-maps`.** `K` is a commutative ring, `q` a unit, `p = q⁻¹` and `δ = -(q + q⁻¹)`.
(1) The maps `ρ(d)` of the diagrams `d : n → m` are linearly independent and span the module of comodule maps, which is free; its rank
is the Catalan number `C_k = binom (2 k, k) / (k + 1)` if `n + m = 2 k`, and it is zero if `n + m` is odd. (2) `n ↦ V^{⊗n}`, `f ↦ ρ(f)`
(the functor `rhoC`) is an equivalence from the Temperley–Lieb category to the category of the `V^{⊗n}` and their
comodule maps, and the induced functor of the idempotent completions is an equivalence. -/
theorem temperley_lieb_comodule_maps_every_item {K : Type u} [CommRing K] {q δ : K} (hq : IsUnit q)
    (hδ : δ = -(q + Ring.inverse q)) {p : Kˣ} (hp : (p : K) = Ring.inverse q) :
    (∀ n m : ℕ, LinearIndependent K (rhoL q : TLDiagram n m → _) ∧
      ∃ C : Submodule K (((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)),
        (∀ F, F ∈ C ↔ IsComod (QOU.AlgebraicSubstrate.OqSU2 K p) (oqMatrix p) F) ∧
        C = Submodule.span K (Set.range (rhoL q : TLDiagram n m → _)) ∧ Module.Free K C ∧
        (∀ k, n + m = 2 * k → (Nontrivial K → Module.finrank K C = catalan k) ∧ catalan k = (2 * k).choose k / (k + 1)) ∧
        (Odd (n + m) → C = ⊥)) ∧
    (∀ X, ((rhoC hq hδ hp).obj X).n = X.n) ∧ (∀ {X Y : TLCat K δ} (f : X ⟶ Y), ((rhoC hq hδ hp).map f).1 = rhoM q f) ∧
      (rhoC hq hδ hp).IsEquivalence ∧ (karoubiMap (rhoC hq hδ hp)).IsEquivalence := by
  refine ⟨fun n m => ?_, fun _ => rfl, fun _ => rfl, rhoC_isEquivalence hq hδ hp, ?_⟩
  · obtain ⟨h1, h2⟩ := comodMaps_basis hq hp n m
    have b := Module.Basis.span h1
    refine ⟨h1, _, fun F => (h2 F).symm, rfl, .of_basis b, fun k hk => ⟨fun _ => ?_, ?_⟩, fun ho => ?_⟩
    · rw [Module.finrank_eq_card_basis b, card_general, if_pos (by omega), hk, Nat.mul_div_cancel_left k two_pos]
    · rw [catalan_eq_centralBinom_div, Nat.centralBinom_eq_two_mul_choose]
    · have : IsEmpty (TLDiagram n m) := Fintype.card_eq_zero_iff.1 (by
        rw [card_general, if_neg (by have := Nat.odd_iff.1 ho; omega)])
      rw [Set.range_eq_empty, Submodule.span_empty]
  · haveI := rhoC_isEquivalence hq hδ hp
    exact {}

end QOU.HeckeTemperleyLieb.TLRectFibre
