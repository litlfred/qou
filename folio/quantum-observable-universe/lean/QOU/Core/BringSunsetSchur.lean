import MathlibExt.InvariantTrilinearSchur
import QOU.Core.BringSpectralSunset

/-!
# The sunset selection rule from invariance and Schur's lemma

Bean `qou-kmno`, for `prop:bring-spectral-sunset-selection`. The selection rule `(S)` (the field
`TypedCut.selection`) is derived from two facts about the triple integral `T(u, v, w) = ∫ u v w`:
it is invariant under `S₅` and under the reflection, and the eigenmodes lie in isotypic pieces and
are reflection eigenvectors. The representation theory (Schur's lemma in averaging form, over a
commutative ring in which `|G|` and `2` are units) is `MathlibExt/InvariantTrilinearSchur.lean`;
here it is instantiated with the `S₅` multiplicity table `N = tripleMult`.

* `bring_selection`: for a typed Schur datum with table `N`, `C_{abc} = 0` on every forbidden
  typed triple (`allowedParity = false`).
* `toTypedCut`: such a datum with a finite cut and weights is a `TypedCut` whose selection field is
  `bring_selection`, proved, not assumed.
* `spectral_sunset_statement_of_schur`: the statement of the block over a commutative ring.

Both hypotheses below are proved for the integral itself in
`QOU/Transcendental/BringsSurface/BringSunsetIntegral.lean` (bean `qou-vyjx`).

What stays a hypothesis here: the invariance of the integral (analytic: isometries preserve the area
form), and, for each of the `200` type triples with `N = 0`, that `ρ_a ⊗ ρ_b ⊗ ρ_c` has no nonzero
invariants (the field `no_invariants`): the character formula `dim (ρ_a ⊗ ρ_b ⊗ ρ_c)^{S₅} = N`
(`serre1977` §2.3; Mathlib's `FDRep.average_char_eq_finrank_invariants` over a field).
-/

namespace QOU.Core.BringSunsetSchur

open MathlibExt.InvariantTrilinearSchur QOU.Brings.TripleSelection
  QOU.Transcendental.Brings.SpectralSunset

variable {Λ R G : Type} [CommRing R] [Group G] [Fintype G]

/-- **The selection rule (S), proved.** -/
theorem bring_selection (D : SchurTypedDatum (Fin 7) Λ R G tripleMult) (a b c : Λ)
    (h : allowedParity (D.type a) (D.type b) (D.type c) (D.parity a) (D.parity b) (D.parity c)
      = false) : D.C a b c = 0 := by
  unfold allowedParity at h
  rcases Bool.and_eq_false_iff.1 h with hN | hp
  · exact D.selection a b c (Or.inl (by simpa using hN))
  · exact D.selection a b c (Or.inr hp)

/-- The `TypedCut` of a Schur datum on a finite cut with weights: its selection field is
`bring_selection`. -/
def toTypedCut (D : SchurTypedDatum (Fin 7) Λ R G tripleMult) (cut : Finset Λ) (w : Λ → R) :
    TypedCut Λ R where
  cut := cut
  weight := w
  type := D.type
  parity := D.parity
  C := D.C
  selection := bring_selection D

/-- **`prop:bring-spectral-sunset-selection`, over a commutative ring.** For every typed Schur datum (an invariant triple
form, modes in isotypic pieces and reflection eigenvectors, and no invariants on the type triples
with `N = 0`), the selection rule holds, and on every finite cut the sunset is the sum over
allowed typed triples and regroups by type with every forbidden partial sunset zero; `572` typed
triples are allowed, `200` of the `343` type triples have `N = 0`, `0 ≤ N ≤ 2`, and
`N([2,1³]³) = 0`. -/
theorem spectral_sunset_statement_of_schur [DecidableEq Λ] :
    (∀ (D : SchurTypedDatum (Fin 7) Λ R G tripleMult) (cut : Finset Λ) (w : Λ → R),
      (∀ a b c, (toTypedCut D cut w).allowed a b c = false → D.C a b c = 0)
      ∧ (toTypedCut D cut w).sunset = ∑ a ∈ cut, ∑ b ∈ cut, ∑ c ∈ cut,
          (if (toTypedCut D cut w).allowed a b c then (toTypedCut D cut w).term a b c else 0)
      ∧ (toTypedCut D cut w).sunset = ∑ ta : Fin 7 × Bool, ∑ tb : Fin 7 × Bool,
          ∑ tc : Fin 7 × Bool, (toTypedCut D cut w).partial ta.1 tb.1 tc.1 ta.2 tb.2 tc.2
      ∧ ∀ (ta tb tc : Fin 7) (pa pb pc : Bool), allowedParity ta tb tc pa pb pc = false →
          (toTypedCut D cut w).partial ta tb tc pa pb pc = 0)
    ∧ ((triples.flatMap fun t => [false, true].flatMap fun pa => [false, true].flatMap fun pb =>
        [false, true].map fun pc => allowedParity t.1 t.2.1 t.2.2 pa pb pc).filter id).length = 572
    ∧ ((triples.filter (fun t => tripleMult t.1 t.2.1 t.2.2 = 0)).length = 200
        ∧ triples.length = 343)
    ∧ (∀ a b c : Fin 7, 0 ≤ tripleMult a b c ∧ tripleMult a b c ≤ 2)
    ∧ tripleMult 3 3 3 = 0 :=
  ⟨fun D _ _ => ⟨bring_selection D, sunset_eq_allowed _, sunset_by_type _,
      partial_forbidden _⟩,
    allowed_parity_count, forbidden_count, tripleMult_nonneg_le_two, holomorphic_cubic_forbidden⟩

end QOU.Core.BringSunsetSchur
