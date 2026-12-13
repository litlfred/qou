import Mathlib.Algebra.Lie.Basic
import QOU.VariationalBicomplex.HelmholtzSkewDerivations

/-!
# Observability plus an invariant complement gives Helmholtz

`HelmholtzSkewDerivations` reduces the degree-two (Helmholtz) condition to the
statement that every Haar-skew derivation is inner. This file shows where that
statement comes from.

Suppose the inner derivations have a complement `W` that is stable under the
adjoint action `w ↦ [ad x, w]`. Complete reducibility supplies such a
complement, and a normalised Haar integral (a cosemisimple aether, Sweedler)
supplies complete reducibility. Then observability (trivial centre) forces every
derivation to be inner.

The proof has one step. For `w ∈ W` one has `[ad x, w] = ad(-w x)`, which is
inner and lies in `W`, so it is zero. Hence `w x` is central, so `w x = 0` by
observability.

Rigidity and a non-degenerate pairing alone do not supply `W`:
`HelmholtzDegreeTwo` exhibits a rigid model with an outer Haar-skew derivation.

Every proof is complete and uses no axiom beyond Mathlib's.
-/

namespace QOU.VariationalBicomplex

variable {R L : Type*} [CommRing R] [LieRing L] [LieAlgebra R L]

/-- The adjoint action of `x` on a linear endomorphism `w`: `[ad x, w]`. -/
def adAct (x : L) (w : L →ₗ[R] L) : L → L := fun y => ⁅x, w y⁆ - w ⁅x, y⁆

/-- For a derivation `w`, the commutator `[ad x, w]` is the inner derivation `ad(-w x)`. -/
lemma adAct_of_derivation {w : L →ₗ[R] L} (hw : IsLieDerivation w) (x y : L) :
    adAct x w y = ⁅-w x, y⁆ := by
  simp only [adAct, hw x y, neg_lie]
  abel

/-- **A derivation in an `ad`-stable complement to the inner derivations is
zero, once the centre is trivial.**

`W` is a predicate for the complement. The hypotheses say:
* `hstable`: for `w ∈ W` and every `x`, the commutator `[ad x, w]` is again
  (the function of) an element of `W`;
* `hdisj`: an inner derivation in `W` is zero;
* `hobs`: observability, `Hom(1, Ad) = 0`, that is, trivial centre. -/
theorem derivation_in_complement_eq_zero
    (W : (L →ₗ[R] L) → Prop)
    (hobs : AdObservable L)
    (hstable : ∀ w x, W w → ∃ v, W v ∧ ∀ y, v y = adAct x w y)
    (hdisj : ∀ v, W v → IsInnerDerivation v → v = 0)
    {w : L →ₗ[R] L} (hW : W w) (hw : IsLieDerivation w) : w = 0 := by
  ext x
  obtain ⟨v, hvW, hv⟩ := hstable w x hW
  have hinner : IsInnerDerivation v :=
    ⟨-w x, fun y => by rw [hv y, adAct_of_derivation hw]⟩
  have hv0 := hdisj v hvW hinner
  have hcentral : ∀ y : L, ⁅y, -w x⁆ = 0 := by
    intro y
    have h1 : ⁅-w x, y⁆ = 0 := by
      rw [← adAct_of_derivation hw, ← hv y, hv0, LinearMap.zero_apply]
    rw [← lie_skew, h1, neg_zero]
  have := hobs (-w x) hcentral
  simpa using this

/-- **Observability plus an `ad`-stable complement forces every derivation that
splits as inner plus complement to be inner.** With complete reducibility every
derivation splits this way, so every derivation, in particular every Haar-skew
one, is inner, and `HelmholtzSkewDerivations` then gives `H² = 0`. -/
theorem inner_of_observable_of_complement
    (W : (L →ₗ[R] L) → Prop)
    (hobs : AdObservable L)
    (hstable : ∀ w x, W w → ∃ v, W v ∧ ∀ y, v y = adAct x w y)
    (hdisj : ∀ v, W v → IsInnerDerivation v → v = 0)
    {D w : L →ₗ[R] L} (z : L) (hW : W w) (hw : IsLieDerivation w)
    (hD : ∀ y, D y = ⁅z, y⁆ + w y) : IsInnerDerivation D := by
  have h0 := derivation_in_complement_eq_zero W hobs hstable hdisj hW hw
  exact ⟨z, fun y => by rw [hD y, h0, LinearMap.zero_apply, add_zero]⟩

/-! ## An averaging projection supplies the complement

A normalised Haar integral acts on any representation by averaging, and the
average is a projection onto the invariant part that commutes with the action
(the Reynolds operator). On the derivations this is the hypothesis below: an
`R`-linear projection `π` onto the inner derivations that commutes with
`[ad x, ·]`. Its kernel is the complement `W`. -/

/-- `[ad x, w]` as a linear map. -/
def adActL (x : L) (w : L →ₗ[R] L) : L →ₗ[R] L where
  toFun := adAct x w
  map_add' a b := by simp only [adAct, map_add, lie_add]; abel
  map_smul' c a := by simp only [adAct, map_smul, lie_smul, RingHom.id_apply, smul_sub]

lemma adActL_apply (x : L) (w : L →ₗ[R] L) (y : L) : adActL x w y = adAct x w y := rfl

lemma adActL_zero (x : L) : adActL x (0 : L →ₗ[R] L) = 0 := by
  ext y; simp [adActL_apply, adAct]

/-- An inner derivation is a derivation (Jacobi). -/
lemma isLieDerivation_of_inner {v : L →ₗ[R] L} (h : IsInnerDerivation v) :
    IsLieDerivation v := by
  obtain ⟨z, hz⟩ := h
  intro x y
  rw [hz, hz, hz, leibniz_lie]

/-- An averaging operator on derivations: an `R`-linear map onto the inner
derivations that fixes them and commutes with the adjoint action. -/
structure InnerAveraging (R L : Type*) [CommRing R] [LieRing L] [LieAlgebra R L] where
  π : (L →ₗ[R] L) →ₗ[R] (L →ₗ[R] L)
  inner : ∀ w, IsInnerDerivation (π w)
  fix : ∀ w, IsInnerDerivation w → π w = w
  equiv : ∀ x w, π (adActL x w) = adActL x (π w)

/-- **Observability plus an averaging projection onto the inner derivations
makes every derivation inner.** -/
theorem every_derivation_inner_of_averaging (P : InnerAveraging R L)
    (hobs : AdObservable L) {D : L →ₗ[R] L} (hD : IsLieDerivation D) :
    IsInnerDerivation D := by
  let W : (L →ₗ[R] L) → Prop := fun w => P.π w = 0
  have hstable : ∀ w x, W w → ∃ v, W v ∧ ∀ y, v y = adAct x w y := by
    intro w x hw
    refine ⟨adActL x w, ?_, fun y => rfl⟩
    show P.π (adActL x w) = 0
    rw [P.equiv, show P.π w = 0 from hw, adActL_zero]
  have hdisj : ∀ v, W v → IsInnerDerivation v → v = 0 := by
    intro v hv hinn
    rw [← P.fix v hinn]; exact hv
  obtain ⟨z, hz⟩ := P.inner D
  have hWw : W (D - P.π D) := by
    show P.π (D - P.π D) = 0
    rw [map_sub, P.fix _ (P.inner D), sub_self]
  have hwder : IsLieDerivation (D - P.π D) := by
    have hp := isLieDerivation_of_inner (P.inner D)
    intro x y
    simp only [LinearMap.sub_apply, hD x y, hp x y, sub_lie, lie_sub]
    abel
  exact inner_of_observable_of_complement W hobs hstable hdisj z hWw hwder
    (fun y => by rw [LinearMap.sub_apply, hz y]; abel)

/-- **Helmholtz from averaging.** For a symmetric invariant non-degenerate
pairing `B`, observability plus an averaging projection onto the inner
derivations make every alternating 2-cocycle a coboundary. -/
theorem h2_vanishes_of_averaging (B : L ≃ₗ[R] Module.Dual R L)
    (hinv : IsAdInvariant (B : L →ₗ[R] Module.Dual R L)) (hsym : ∀ x y, B x y = B y x)
    (P : InnerAveraging R L) (hobs : AdObservable L) :
    ∀ ω : L →ₗ[R] Module.Dual R L, IsAltCocycle2 ω → IsCoboundary2 ω :=
  (h2_vanishes_iff_skew_derivations_inner B hinv hsym).2
    fun _ hD _ => every_derivation_inner_of_averaging P hobs hD

end QOU.VariationalBicomplex
