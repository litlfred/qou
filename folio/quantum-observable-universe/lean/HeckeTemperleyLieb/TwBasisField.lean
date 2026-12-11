import HeckeTemperleyLieb.HeckeDimension
import HeckeTemperleyLieb.TwIndependent
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions

/-!
# QOU.Hecke.TwBasisField — over a field, the `T_w` ARE a basis

The end of the type-`A` route (bean `qou-twwf`).  Two independent halves meet:

* `QOU.Hecke.HeckeDimension.exists_spanning_finset` — `H_n(q)` is spanned by at
  most `(n+1)!` elements, so `dim_K H_n(q) ≤ (n+1)!`;
* `QOU.Hecke.TwBasis.orbitMap_surjective` — the action on `T_1` is onto the free
  module of rank `(n+1)!`, so `dim_K H_n(q) ≥ (n+1)!`.

Equal finite dimension turns the surjection into an isomorphism, which is
exactly the hypothesis `QOU.Hecke.TwBasis.basisTw` was left carrying.

## What is proved

* `finrank_eq_factorial` — `dim_K H_n(q) = (n+1)!`.
* `orbitMap_injective` — the hypothesis of `basisTw`, discharged.
* `basisTwOfField` — **the `T_w` are a basis of `H_n(q)`**, unconditionally.

## Over any commutative ring
Only the dimension count (`finrank_*`) uses a field.  The basis itself does not:
`orbitMap_injective` replaces the dimension squeeze by Orzech's theorem (Mathlib
`OrzechProperty`, true for every commutative ring: a surjection from a submodule of a
finitely generated module onto the module is injective), so `basisTwOfField` holds over
any commutative ring, e.g. `ℤ[q, q⁻¹]`.

Matsumoto's theorem is never used; see `QOU.Hecke.TwIndependent` for why the
choice of reduced word does not matter.
-/

namespace QOU.Hecke.TwBasis

open QOU.Hecke.IwahoriHecke

section FieldDim

variable (K : Type*) [Field K] (q : K) (n : ℕ)

instance instFiniteIwahoriHecke : Module.Finite K (QOU.Hecke.IwahoriHecke K q n) := by
  obtain ⟨s, _, hspan⟩ := exists_spanning_finset K q n
  exact ⟨⟨s, hspan⟩⟩

theorem finrank_le_factorial :
    Module.finrank K (QOU.Hecke.IwahoriHecke K q n) ≤ Nat.factorial (n + 1) := by
  obtain ⟨s, hcard, hspan⟩ := exists_spanning_finset K q n
  calc Module.finrank K (QOU.Hecke.IwahoriHecke K q n)
      = Module.finrank K (Submodule.span K (s : Set (QOU.Hecke.IwahoriHecke K q n))) := by
        rw [hspan, finrank_top]
    _ ≤ s.card := finrank_span_finset_le_card s
    _ ≤ Nat.factorial (n + 1) := hcard

theorem finrank_finsupp_perm :
    Module.finrank K (Equiv.Perm (Fin (n + 1)) →₀ K) = Nat.factorial (n + 1) := by
  rw [Module.finrank_finsupp_self, Fintype.card_perm, Fintype.card_fin]

theorem factorial_le_finrank :
    Nat.factorial (n + 1) ≤ Module.finrank K (QOU.Hecke.IwahoriHecke K q n) := by
  have hrange : LinearMap.range (orbitMap K q n) = ⊤ :=
    LinearMap.range_eq_top.mpr (orbitMap_surjective K q n)
  calc Nat.factorial (n + 1)
      = Module.finrank K (Equiv.Perm (Fin (n + 1)) →₀ K) :=
        (finrank_finsupp_perm K n).symm
    _ = Module.finrank K (LinearMap.range (orbitMap K q n)) := by rw [hrange, finrank_top]
    _ ≤ Module.finrank K (QOU.Hecke.IwahoriHecke K q n) := LinearMap.finrank_range_le _

/-- **`dim_K H_n(q) = (n+1)!`.** -/
theorem finrank_eq_factorial :
    Module.finrank K (QOU.Hecke.IwahoriHecke K q n) = Nat.factorial (n + 1) :=
  le_antisymm (finrank_le_factorial K q n) (factorial_le_finrank K q n)

end FieldDim

section CommRingBasis

variable (K : Type*) [CommRing K] (q : K) (n : ℕ)

/-- **The action on `T_1` is faithful**, over any commutative ring — the hypothesis `basisTw`
was carrying.  The spanning set `s` (at most `(n+1)!` elements) gives a surjection
`L : K^s → H_n(q)`, and `orbitMap ∘ L : K^s → K^{S_{n+1}}` is onto.  Since `|s| ≤ (n+1)!`,
`K^s` embeds in `K^{S_{n+1}}`, so by Orzech's theorem (a surjection from a submodule of a
finitely generated module onto the module is injective, true over every commutative ring)
`orbitMap ∘ L` is injective, and hence so is `orbitMap`.  No dimension count, no field. -/
theorem orbitMap_injective : Function.Injective (orbitMap K q n) := by
  obtain ⟨s, hcard, hspan⟩ := exists_spanning_finset K q n
  let L : (s →₀ K) →ₗ[K] QOU.Hecke.IwahoriHecke K q n :=
    Finsupp.linearCombination K (fun x : s => (x : QOU.Hecke.IwahoriHecke K q n))
  have hL : Function.Surjective L := by
    rw [← LinearMap.range_eq_top, Finsupp.range_linearCombination, Subtype.range_coe_subtype]
    simpa using hspan
  have hle : Fintype.card s ≤ Fintype.card (Equiv.Perm (Fin (n + 1))) := by
    simpa [Fintype.card_perm, Fintype.card_fin] using hcard
  obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le hle
  have hf := OrzechProperty.injective_of_surjective_of_injective
    (Finsupp.lmapDomain K K e) (orbitMap K q n ∘ₗ L) (Finsupp.mapDomain_injective e.injective)
    ((orbitMap_surjective K q n).comp hL)
  intro x y hxy
  obtain ⟨u, rfl⟩ := hL x
  obtain ⟨v, rfl⟩ := hL y
  exact congrArg L (hf hxy)

/-- **The `T_w` are a basis of `H_n(q)`**, over any commutative ring, with no hypothesis and
    no appeal to Matsumoto's theorem.  (The name predates the generalisation from a field.) -/
noncomputable def basisTwOfField :
    Module.Basis (Equiv.Perm (Fin (n + 1))) K (QOU.Hecke.IwahoriHecke K q n) :=
  basisTw K q n (orbitMap_injective K q n)

@[simp] theorem coe_basisTwOfField : ⇑(basisTwOfField K q n) = Tw K q n :=
  coe_basisTw K q n _

end CommRingBasis

end QOU.Hecke.TwBasis
