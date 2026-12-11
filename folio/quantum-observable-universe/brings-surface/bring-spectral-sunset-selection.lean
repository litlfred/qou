import QOU.Core.BringSpectralSunsetStatement
import QOU.BringsSurface.BringSchurSelection

/-!
# `prop:bring-spectral-sunset-selection` — bundled statement (2026-12-11)

LaTeX label: `prop:bring-spectral-sunset-selection`

Owner card tap 2026-12-11, verbatim option "All 9 (Recommended)": hypothesis (S) is weakened from
the selection rule itself to the representation-theoretic input that the typed eigenspaces carry
the `S₅ × C₂` characters, and the selection rule is derived. `spectral_sunset_selection_full`
collects

* `spectral_sunset_statement`: for any typed cut whose triple products obey the selection rule,
  with weights and triple products in any commutative ring, the sunset equals its allowed part and
  the sum of the `14³` partial sunsets, forbidden partials vanish; and the counts `572`, `200` of
  `343`, `0 ≤ N ≤ 2`, `N([2,1³]³) = 0`;
* `SchurTypedCut.selection`: for a `SchurTypedCut` (a group acting on a commutative algebra of
  functions by algebra automorphisms preserving the integral, typed subspaces stable with
  representations whose character average vanishes, or which a group element acts on by signs of
  product `−1`, on every forbidden typed triple), `∫ φ_a φ_b φ_c = 0` on every forbidden triple;
* `schur_sunset_by_type`: the sunset regrouping for the integrals `∫ φ_a φ_b φ_c` on such a cut.

Cited, not formalised: that the isometry group `S₅ × ⟨c⟩` of Bring's surface acts on `L²(B)` in
this way (Mathlib has no Riemannian surface `B`). No `sorry`, no axiom beyond the standard three.
-/

set_option autoImplicit false

universe u v w x

namespace QOU.Brings.SchurSelection

open QOU.Brings.TripleSelection QOU.Transcendental.Brings.SpectralSunset

/-- **Resolving declaration of `prop:bring-spectral-sunset-selection`.** -/
theorem spectral_sunset_selection_full :
    (∀ (Λ : Type u) (K : Type v) [CommRing K] [DecidableEq Λ],
      type_of% (spectral_sunset_statement (Λ := Λ) (K := K))) ∧
    (∀ (Λ : Type u) (k : Type v) (G : Type w) (A : Type x) [CommRing k] [IsDomain k] [CharZero k]
      [Group G] [Fintype G] [Invertible (Fintype.card G : k)] [CommRing A] [Algebra k A]
      [DecidableEq Λ] (D : SchurTypedCut Λ k G A),
      (∀ a b c : Λ, allowedParity (D.type a) (D.type b) (D.type c) (D.parity a) (D.parity b)
          (D.parity c) = false → D.I (D.φ a * D.φ b * D.φ c) = 0) ∧
      type_of% (schur_sunset_by_type D)) :=
  ⟨fun _ _ _ _ => spectral_sunset_statement,
    fun _ _ _ _ _ _ _ _ _ _ _ _ _ D => ⟨fun a b c h => D.selection a b c h, schur_sunset_by_type D⟩⟩

end QOU.Brings.SchurSelection
