import BraidKnotOctonion.SL2JetEveryItem
import MathlibExt.TangentTowerPolynomial
import MathlibExt.TangentGroupSemidirect

/-!
# The brane tower of `SL₂`

`A₀ = O R` and `Aₙ₊₁ = T(Aₙ)`, over a nonzero commutative ring `R`. `levels`: the differentials of `Aₙ` are free of rank `3 · 2ⁿ`, so
`Aₙ₊₁` is a polynomial algebra over `Aₙ` in `3 · 2ⁿ` variables and `Aₙ` one over `A₀` in `3 (2ⁿ − 1)` variables; no step is onto; and the
points of `Aₙ₊₁` are the points of `Aₙ` over the dual numbers, as groups and naturally, so `Aₙ` represents the `n`-th tangent group.
-/

set_option autoImplicit false

open scoped KaehlerDifferential

namespace QOU.BraidKnot.SL2BraneTower

open SL2Coordinate hiding tower
open MathlibExt.TangentTowerPolynomial TangentAlgebra MathlibExt.AffineGroupPoints

universe u w

/-- The Hopf algebra `O R`. -/
noncomputable def hopfO (R : Type u) [CommRing R] : CommHopf.{u, u} R := ⟨O R⟩

theorem levels (R : Type u) [CommRing R] [Nontrivial R] (n : ℕ) :
    Module.Free (tower (hopfO R) n).carrier (Ω[(tower (hopfO R) n).carrier⁄R]) ∧
    Module.finrank (tower (hopfO R) n).carrier (Ω[(tower (hopfO R) n).carrier⁄R]) = 3 * 2 ^ n ∧
    Nonempty (TangentAlgebra R (tower (hopfO R) n).carrier ≃ₐ[(tower (hopfO R) n).carrier]
      MvPolynomial (Fin (3 * 2 ^ n)) (tower (hopfO R) n).carrier) ∧
    (∃ Φ : MvPolynomial (Fin (3 * (2 ^ n - 1))) (O R) ≃ₐ[R] (tower (hopfO R) n).carrier,
      ∀ a, Φ (MvPolynomial.C a) = ascent (hopfO R) n a) ∧
    ¬Function.Surjective (towerIncl (hopfO R) n) ∧
    ∃ Θ : ∀ (B : Type w) [CommRing B] [Algebra R B],
        Pts R (tower (hopfO R) (n + 1)).carrier B ≃* Pts R (tower (hopfO R) n).carrier (DualNumber B),
      (∀ (B : Type w) [CommRing B] [Algebra R B] (F : Pts R (tower (hopfO R) (n + 1)).carrier B) a,
        ((Θ B F).toAlgHom a).fst = F.toAlgHom (towerIncl (hopfO R) n a) ∧
        ((Θ B F).toAlgHom a).snd = F.toAlgHom (diff R (A := (tower (hopfO R) n).carrier) a)) ∧
      ∀ (B B' : Type w) [CommRing B] [Algebra R B] [CommRing B'] [Algebra R B'] (φ : B →ₐ[R] B')
        (F : Pts R (tower (hopfO R) (n + 1)).carrier B) a,
        ((Θ B' (φ.comp F.toAlgHom)).toAlgHom a).fst = φ ((Θ B F).toAlgHom a).fst ∧
        ((Θ B' (φ.comp F.toAlgHom)).toAlgHom a).snd = φ ((Θ B F).toAlgHom a).snd := by
  obtain ⟨⟨b⟩, Φ, hΦ⟩ := tower_items (hopfO R) formBasis n
  haveI : Nontrivial (O R) := (ev (1 : SL2 R)).toRingHom.domain_nontrivial
  haveI : Nontrivial (tower (hopfO R) n).carrier := by
    haveI : Nontrivial (MvPolynomial (Fin (3 * (2 ^ n - 1))) (hopfO R).carrier) := inferInstanceAs (Nontrivial (MvPolynomial _ (O R)))
    exact Φ.injective.nontrivial
  exact ⟨.of_basis b, by rw [Module.finrank_eq_card_basis b, Fintype.card_fin], ⟨tangentPoly b⟩, ⟨Φ, hΦ⟩,
    incl_not_surjective b ⟨0, by positivity⟩, fun B _ _ => TangentGroup.pointsEquiv R _ B,
      fun _ _ _ F a => ⟨TangentGroup.fst_toDual F.toAlgHom a, TangentGroup.snd_toDual F.toAlgHom a⟩,
      fun _ _ _ _ _ _ φ F a => ⟨(TangentGroup.fst_toDual (φ.comp F.toAlgHom) a).trans
          (congrArg φ (TangentGroup.fst_toDual F.toAlgHom a).symm),
        (TangentGroup.snd_toDual (φ.comp F.toAlgHom) a).trans
          (congrArg φ (TangentGroup.snd_toDual F.toAlgHom a).symm)⟩⟩

end QOU.BraidKnot.SL2BraneTower
