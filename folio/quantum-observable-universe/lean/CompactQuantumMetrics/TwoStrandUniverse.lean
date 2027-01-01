import MathlibExt.FundamentalStrand
import QOU.Core.FlavouredQuantumObservableUniverse
import QOU.Core.FibreRankChirality

/-!
# CompactQuantumMetrics.TwoStrandUniverse — a universe of finite rank with two fundamental strands

`TwoStrandUniverse` is the finite-rank form of `def:flavoured-quantum-observable-universe`: a quantum
observable universe whose object `V` is a fundamental strand of degree two, with a second fundamental
strand `W` of degree three, bigger than `V`. Degree three is assumed.

* `rank_three`: `W` has rank three and is not its own antistrand.
* `toFlavoured`: if every nonzero coform on `W` is one half of a pairing, as for a simple `W`, the data are those
  of `FlavouredQuantumObservableUniverse`, the structure that the colour results use.
-/

set_option autoImplicit false

namespace QOU

open CategoryTheory MonoidalCategory _root_.MathlibExt _root_.MathlibExt.CriticalPoint

universe u v w

/-- **A quantum observable universe with two fundamental strands**, `V` of degree two and `W` of
degree three, bigger than `V`. -/
structure TwoStrandUniverse (R : Type w) [CommRing R]
    extends QuantumObservableUniverse.{u, v, w} R where
  strandV : FundamentalStrand (𝟭 C) fibreFunctor fundamentalObj
  strandV_degree : strandV.degree = 2
  /-- The second strand `W`. **Postulated.** -/
  second : BiggerStrand (𝟭 C) fibreFunctor fundamentalObj

namespace TwoStrandUniverse

variable {R : Type w} [CommRing R] (U : TwoStrandUniverse.{u, v, w} R)

attribute [local instance] QuantumUniverse.catInst QuantumUniverse.monInst
  QuantumUniverse.preInst QuantumUniverse.linInst QuantumUniverse.braidedInst
  QuantumUniverse.balancedInst QuantumUniverse.fibreMonoidal

/-- **The object `V` of an observable universe is a fundamental strand of degree two**, if two strands
of `V` are chiral and the fibre has rank at most two. -/
noncomputable def strandOfChiral (Q : QuantumObservableUniverse.{u, v, w} R) (hχ : Q.TwoStrandChiral) {n : ℕ}
    (hn : n ≤ 2) (b : Module.Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj)) :
    FundamentalStrand (𝟭 Q.C) Q.fibreFunctor Q.fundamentalObj where
  form := .ofSnakes (Y := Q.fundamentalObj) Q.exteriorSquareProj Q.exteriorSquare_epi Q.volumeIso Q.coform
    ⟨Q.coform_snake_left, Q.coform_snake_right⟩
  turn := ⟨Q.twistScalar, Q.twistScalarInv, Q.twistScalar_mul_inv, by
    rw [mul_comm]; exact Q.twistScalar_mul_inv⟩
  crossing := -Q.twistScalarInv
  vacuum :=
    haveI := VacuumAlgebra.isNoetherianRing_of_vac _ Q.vacuumNoetherian
    noetherianVacuum_of_degree_two _ rfl hn b
  antisymmetric :=
    { turn := Q.twist_fundamental
      crossing := by
        intro x hx
        obtain rfl := List.mem_singleton.1 hx
        exact Q.exteriorSquare_antisym
      normalised := by
        change (- -Q.twistScalarInv) ^ 1 * Q.twistScalar = 1
        rw [neg_neg, pow_one, mul_comm, Q.twistScalar_mul_inv]
      regular := fun h => absurd h (lt_irrefl 0) }
  chirality := fun h => hχ (by
    change Q.fibreFunctor.map ((β_ Q.fundamentalObj Q.fundamentalObj).hom ≫
      (β_ Q.fundamentalObj Q.fundamentalObj).hom) = 𝟙 _ at h
    calc _ = Q.fibreFunctor.map ((β_ Q.fundamentalObj Q.fundamentalObj).hom ≫
          (β_ Q.fundamentalObj Q.fundamentalObj).hom) ≫
          Q.fibreFunctor.map (β_ Q.fundamentalObj Q.fundamentalObj).inv := by
            rw [← Functor.map_comp, Category.assoc, Iso.hom_inv_id, Category.comp_id]
      _ = _ := by rw [h, Category.id_comp])

/-- **Rank three is a result**: `W`, of degree three, has rank three and is not its own
antistrand. -/
theorem rank_three : U.second.lower = 2 ∧ U.second.strand.degree = 3 ∧ U.second.rank = 3 ∧
    ∀ e c, ¬ Snakes (Y := U.second.obj) e c :=
  BiggerStrand.degree_three _ _ U.strandV U.strandV_degree U.second

theorem assoc_three {C : Type u} [Category.{v} C] {A₁ A₂ A₃ A₄ A₅ : C} {f : A₁ ⟶ A₂} {g : A₂ ⟶ A₃}
    {k : A₃ ⟶ A₄} {π : A₄ ⟶ A₅} {z : A₁ ⟶ A₅} (h : (f ≫ g ≫ k) ≫ π = z) : f ≫ g ≫ k ≫ π = z := by
  simpa only [Category.assoc] using h

/-- The data of `FlavouredQuantumObservableUniverse`, if every nonzero coform on `W` belongs to a
pairing. -/
noncomputable def toFlavoured
    (hW : ∀ c : 𝟙_ U.C ⟶ U.second.obj ⊗ U.second.obj, c ≠ 0 → ∃ e, Snakes e c) :
    FlavouredQuantumObservableUniverse.{u, v} R := by
  have h3 := U.rank_three
  have hs : Subsingleton (𝟙_ U.C ⟶ U.second.obj ⊗ U.second.obj) := by
    refine ⟨fun f g => ?_⟩
    have h0 : ∀ c : 𝟙_ U.C ⟶ U.second.obj ⊗ U.second.obj, c = 0 := fun c => by
      by_contra hc
      obtain ⟨e, he⟩ := hW c hc
      exact h3.2.2.2 e c he
    rw [h0 f, h0 g]
  replace h3 := h3.2.1
  clear hW
  revert h3 hs
  obtain ⟨Q, SV, dV, ⟨W, ⟨⟨i, L, π, hπ, vol, cf, -⟩, t, c, -, ⟨ht, hc, -, hr⟩, -⟩, -, -, -, -, -⟩⟩ := U
  intro hs h3
  obtain rfl : i = 1 := by
    have : i + 2 = 3 := h3
    omega
  exact
    { toQuantumObservableUniverse := Q
      flavourObj := W
      exteriorCube := L
      exteriorCubeProj := π
      exteriorCube_epi := hπ
      flavourVolumeIso := vol
      flavour_not_selfDual := hs
      flavourTwistScalar := t
      twist_flavour := ht
      flavourBraidScalar := c
      exteriorCube_antisym₁ := hc _ (List.mem_cons_of_mem _ (List.mem_cons_self ..))
      exteriorCube_antisym₂ := assoc_three (hc _ (List.mem_cons_self ..))
      flavourBraid_regular := hr one_pos }

end TwoStrandUniverse

end QOU
