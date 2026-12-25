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

/-- The adjoint action of `x` on an endomorphism `w`: `[ad x, w]`. -/
def adAct (x : L) (w : L → L) : L → L := fun y => ⁅x, w y⁆ - w ⁅x, y⁆

/-- For a derivation `w`, the commutator `[ad x, w]` is the inner derivation `ad(-w x)`. -/
lemma adAct_of_derivation {w : L → L} (hw : IsLieDerivation w) (x y : L) :
    adAct x w y = ⁅-w x, y⁆ := by
  simp only [adAct, hw x y, neg_lie]
  abel

/-- **A derivation in an `ad`-stable complement to the inner derivations is
zero, once the centre is trivial.**

`W` is a predicate for the complement, on endomorphisms written as plain
functions `L → L`. The hypotheses say:
* `hstable`: for `w ∈ W` and every `x`, the commutator `[ad x, w]` is again
  (the function of) an element of `W`;
* `hdisj`: an inner derivation in `W` is zero;
* `hobs`: observability, `Hom(1, Ad) = 0`, that is, trivial centre.
No linearity of `w` is used. -/
theorem derivation_in_complement_eq_zero
    (W : (L → L) → Prop)
    (hobs : AdObservable L)
    (hstable : ∀ w x, W w → ∃ v, W v ∧ ∀ y, v y = adAct x w y)
    (hdisj : ∀ v, W v → IsInnerDerivation v → v = 0)
    {w : L → L} (hW : W w) (hw : IsLieDerivation w) : w = 0 := by
  funext x
  obtain ⟨v, hvW, hv⟩ := hstable w x hW
  have hinner : IsInnerDerivation v :=
    ⟨-w x, fun y => by rw [hv y, adAct_of_derivation hw]⟩
  have hv0 := hdisj v hvW hinner
  have hcentral : ∀ y : L, ⁅y, -w x⁆ = 0 := by
    intro y
    have h1 : ⁅-w x, y⁆ = 0 := by
      rw [← adAct_of_derivation hw, ← hv y, hv0, Pi.zero_apply]
    rw [← lie_skew, h1, neg_zero]
  have := hobs (-w x) hcentral
  simpa using this

/-- **Observability plus an `ad`-stable complement forces every derivation that
splits as inner plus complement to be inner.** With complete reducibility every
derivation splits this way, so every derivation, in particular every Haar-skew
one, is inner, and `HelmholtzSkewDerivations` then gives `H² = 0`. -/
theorem inner_of_observable_of_complement
    (W : (L → L) → Prop)
    (hobs : AdObservable L)
    (hstable : ∀ w x, W w → ∃ v, W v ∧ ∀ y, v y = adAct x w y)
    (hdisj : ∀ v, W v → IsInnerDerivation v → v = 0)
    {D w : L → L} (z : L) (hW : W w) (hw : IsLieDerivation w)
    (hD : ∀ y, D y = ⁅z, y⁆ + w y) : IsInnerDerivation D := by
  have h0 := derivation_in_complement_eq_zero W hobs hstable hdisj hW hw
  exact ⟨z, fun y => by rw [hD y, h0, Pi.zero_apply, add_zero]⟩

/-! ## An averaging projection supplies the complement

A normalised Haar integral acts on any representation by averaging, and the
average is a projection onto the invariant part that commutes with the action
(the Reynolds operator). On the derivations this is the hypothesis below: an
`R`-linear projection `π` onto the inner derivations that commutes with
`[ad x, ·]`. Its kernel is the complement `W`. Endomorphisms of `L` are plain
functions with their linearity as a hypothesis, and `π` is a function on them
that takes that hypothesis as an argument. -/

/-- `[ad x, w]` for an endomorphism `w`; linear when `w` is (`isLinearEndo_adActL`). -/
def adActL (x : L) (w : L → L) : L → L := adAct x w

lemma adActL_apply (x : L) (w : L → L) (y : L) : adActL x w y = adAct x w y := rfl

lemma adActL_zero (x : L) : adActL x (0 : L → L) = 0 := by
  funext y; simp [adActL_apply, adAct]

/-- `[ad x, w]` is linear when `w` is. -/
lemma isLinearEndo_adActL (x : L) {w : L → L} (hw : IsLinearEndo R w) :
    IsLinearEndo R (adActL x w) :=
  ⟨fun a b => by simp only [adActL_apply, adAct, hw.1, lie_add]; abel,
    fun c a => by simp only [adActL_apply, adAct, hw.2, lie_smul, smul_sub]⟩

/-- An inner derivation is linear. -/
lemma IsInnerDerivation.isLinearEndo {v : L → L} (h : IsInnerDerivation v) :
    IsLinearEndo R v := by
  obtain ⟨z, hz⟩ := h
  exact ⟨fun a b => by rw [hz, hz, hz, lie_add], fun c a => by rw [hz, hz, lie_smul]⟩

/-- An inner derivation is a derivation (Jacobi). -/
lemma isLieDerivation_of_inner {v : L → L} (h : IsInnerDerivation v) :
    IsLieDerivation v := by
  obtain ⟨z, hz⟩ := h
  intro x y
  rw [hz, hz, hz, leibniz_lie]

/-- An averaging operator on derivations: an `R`-linear map `π`, defined on the
linear endomorphisms of `L`, onto the inner derivations, that fixes them and
commutes with the adjoint action. -/
structure InnerAveraging (R L : Type*) [CommRing R] [LieRing L] [LieAlgebra R L] where
  π : (w : L → L) → IsLinearEndo R w → (L → L)
  add : ∀ v w (hv : IsLinearEndo R v) (hw : IsLinearEndo R w),
    π (v + w) (hv.add hw) = π v hv + π w hw
  smul : ∀ (r : R) w (hw : IsLinearEndo R w), π (r • w) (hw.smul r) = r • π w hw
  inner : ∀ w hw, IsInnerDerivation (π w hw)
  fix : ∀ w hw, IsInnerDerivation w → π w hw = w
  equiv : ∀ x w (hw : IsLinearEndo R w),
    π (adActL x w) (isLinearEndo_adActL x hw) = adActL x (π w hw)

namespace InnerAveraging

variable (P : InnerAveraging R L)

lemma congr {v w : L → L} (h : v = w) (hv : IsLinearEndo R v) (hw : IsLinearEndo R w) :
    P.π v hv = P.π w hw := by
  subst h; rfl

lemma sub (v w : L → L) (hv : IsLinearEndo R v) (hw : IsLinearEndo R w) :
    P.π (v - w) (hv.sub hw) = P.π v hv - P.π w hw := by
  have h := P.add (v - w) w (hv.sub hw) hw
  rw [P.congr (sub_add_cancel v w) _ hv] at h
  rw [h, add_sub_cancel_right]

end InnerAveraging

/-- **Observability plus an averaging projection onto the inner derivations
makes every linear derivation inner.** -/
theorem every_derivation_inner_of_averaging (P : InnerAveraging R L)
    (hobs : AdObservable L) {D : L → L} (hDlin : IsLinearEndo R D) (hD : IsLieDerivation D) :
    IsInnerDerivation D := by
  let W : (L → L) → Prop := fun w => ∃ hw : IsLinearEndo R w, P.π w hw = 0
  have hstable : ∀ w x, W w → ∃ v, W v ∧ ∀ y, v y = adAct x w y := by
    rintro w x ⟨hw, h0⟩
    refine ⟨adActL x w, ⟨isLinearEndo_adActL x hw, ?_⟩, fun y => rfl⟩
    rw [P.equiv x w hw, h0, adActL_zero]
  have hdisj : ∀ v, W v → IsInnerDerivation v → v = 0 := by
    rintro v ⟨hv, h0⟩ hinn
    rw [← P.fix v hv hinn]; exact h0
  obtain ⟨z, hz⟩ := P.inner D hDlin
  have hπlin : IsLinearEndo R (P.π D hDlin) := (P.inner D hDlin).isLinearEndo
  have hWw : W (D - P.π D hDlin) := by
    refine ⟨hDlin.sub hπlin, ?_⟩
    rw [P.sub D _ hDlin hπlin, P.fix _ hπlin (P.inner D hDlin), sub_self]
  have hwder : IsLieDerivation (D - P.π D hDlin) := by
    have hp := isLieDerivation_of_inner (P.inner D hDlin)
    intro x y
    simp only [Pi.sub_apply, hD x y, hp x y, sub_lie, lie_sub]
    abel
  exact inner_of_observable_of_complement W hobs hstable hdisj z hWw hwder
    (fun y => by rw [Pi.sub_apply, hz y]; abel)

/-- **Helmholtz from averaging.** For a symmetric invariant non-degenerate
pairing `B` (a bilinear form with an explicit inverse `Binv`), observability plus
an averaging projection onto the inner derivations make every alternating
bilinear 2-cocycle a coboundary. -/
theorem h2_vanishes_of_averaging (B : L → L → R) (hB : IsBilinear B) (Binv : (L → R) → L)
    (hleft : ∀ x, Binv (B x) = x) (hright : ∀ f, IsLinearFunctional f → B (Binv f) = f)
    (hinv : IsAdInvariant B) (hsym : ∀ x y, B x y = B y x)
    (P : InnerAveraging R L) (hobs : AdObservable L) :
    ∀ ω : L → L → R, IsBilinear ω → IsAltCocycle2 ω → IsCoboundary2 ω :=
  (h2_vanishes_iff_skew_derivations_inner B hB Binv hleft hright hinv hsym).2
    fun _ hDlin hD _ => every_derivation_inner_of_averaging P hobs hDlin hD

end QOU.VariationalBicomplex
