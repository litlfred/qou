import BraidKnotOctonion.SU2TannakaDual
import QOU.Transcendental.BraidKnotOctonion.FrobeniusPairingSU2
import QOU.Transcendental.Representations.SU2Irreducibles.IntertwinersSpan

/-!
# The Tannaka dual of the continuous representations of `SU(2)` is `SU(2)`

`SU(2)` is the group `S3` of unit quaternions, and `quat` is its isomorphism with the unitary matrices of determinant one. A
`Family ContinuousRep` is a linear map `γ_W` for each continuous representation `W` of finite dimension, natural in `W`, with
`γ_{W ⊗ W'} = γ_W ⊗ γ_{W'}` and `γ_ℂ = 1`. The algebra is in `BraidKnotOctonion/SU2TannakaDual.lean` and
`MathlibExt/TannakaFamilies.lean`.

Archimedean step: T3 `tannaka_dual_every_item`
-/

set_option autoImplicit false

open TensorProduct

namespace QOU.BraidKnot.SU2Tannaka

open SU2PeterWeyl MathlibExt.TannakaFamilies

universe u

/-- The continuous representations of `SU(2)` of finite dimension. -/
def ContinuousRep (W : Type) [AddCommGroup W] [Module ℂ W] (ρ : Representation ℂ S3 W) : Prop :=
  FiniteDimensional ℂ W ∧ ∀ (l : Module.Dual ℂ W) (w : W), Continuous (co ρ l w)

/-- **The Tannaka dual of the representations of `SU(2)`, every item.** -/
theorem tannaka_dual_every_item :
    (-- `S3` is `SU(2)`
    (∀ p, quat p ∈ SL2.unitary ℂ) ∧ (∀ u ∈ SL2.unitary ℂ, ∃! p, quat p = u) ∧
    -- `V = ℂ²` is one of the representations, and its coefficients generate those of all of them
    ∃ hV : ContinuousRep _ (V quat), (∀ (W : Type) [AddCommGroup W] [Module ℂ W] (ρ : Representation ℂ S3 W),
      ContinuousRep W ρ ↔ FiniteDimensional ℂ W ∧ ∀ l w, co ρ l w ∈ coord quat) ∧
    -- determined by the value on `V`
    (∀ γ γ' : Family ContinuousRep, γ.app (V quat) (hV) = γ'.app (V quat) (hV) →
      ∀ (W : Type) [AddCommGroup W] [Module ℂ W] (ρ : Representation ℂ S3 W) (h : ContinuousRep W ρ), γ.app ρ h = γ'.app ρ h) ∧
    -- the values on `V` are the elements of `SL₂(ℂ)`
    (∀ γ : Family ContinuousRep, ∃ g : SL2 ℂ, γ.app (V quat) (hV) = SL2.repV 1 g) ∧
    (∀ g : SL2 ℂ, ∃ γ : Family ContinuousRep, γ.app (V quat) (hV) = SL2.repV 1 g) ∧
    -- the unitary ones are the elements of `SU(2)`
    (∀ x : S3, ∃ γ : Family ContinuousRep, ∀ (W : Type) [AddCommGroup W] [Module ℂ W] (ρ : Representation ℂ S3 W) (h :
        ContinuousRep W ρ), γ.app ρ h = ρ x) ∧
    ∀ γ : Family ContinuousRep, (∀ v w : Fin 2 → ℂ, ∑ i, star (γ.app (V quat) (hV) v i) * γ.app (V quat) (hV) w i = ∑ i, star (v i) * w i) ↔
      ∃ x : S3, ∀ (W : Type) [AddCommGroup W] [Module ℂ W] (ρ : Representation ℂ S3 W) (h : ContinuousRep W ρ), γ.app ρ h = ρ x) ∧
    -- ANY MONOID `G`, ANY COMMUTATIVE RING `R`, ANY CLASS `P` of representations that contains the trivial one, `σ`, the modules `Eⁿ` of
    -- the polynomials of degree at most `n` in the coefficients of `σ`, and the products `Eᵐ ⊗ Eⁿ`: a family on `P` is determined by its
    -- value on `σ`, on every finitely generated `W` in `P` that linear functionals separate and whose coefficients are polynomials in
    -- those of `σ`
    ∀ (R G V : Type u) [CommRing R] [Monoid G] [AddCommGroup V] [Module R V] (σ : Representation R G V)
      (P : ∀ (W : Type u) [AddCommGroup W] [Module R W], Representation R G W → Prop), P R (Representation.trivial R G R) →
      ∀ hσ : P V σ, (∀ n, P _ (polyRep σ n)) →
      (∀ m n, P ((E σ ^ m : Submodule R (G → R)) ⊗[R] (E σ ^ n : Submodule R (G → R))) ((polyRep σ m).tprod (polyRep σ n))) →
      ∀ γ γ' : Family P, γ.app σ hσ = γ'.app σ hσ →
      ∀ (W : Type u) [AddCommGroup W] [Module R W] [Module.Finite R W] (ρ : Representation R G W) (hW : P W ρ),
        (∀ l w, co ρ l w ∈ Algebra.adjoin R {f | ∃ l v, f = co σ l v}) → (∀ w : W, (∀ l : Module.Dual R W, l w = 0) → w = 0) →
        γ.app ρ hW = γ'.app ρ hW := by
  refine ⟨?_, fun R G V _ _ _ _ σ P h1 hσ hE hT γ γ' h W _ _ _ ρ hW hc hs => family_ext σ h1 hσ hE hT γ γ' h ρ hW hc hs⟩
  letI : MeasurableSpace S3 := borel S3
  haveI : BorelSpace S3 := ⟨rfl⟩
  obtain ⟨-, -, -, ⟨μ, ⟨m1, m2⟩, -⟩, k⟩ := frobenius_pairing_every_item
  have Hc : ∀ f ∈ coord quat, Continuous f := fun f hf => ((k μ).1 f hf).1
  have H : QOU.SU2.IsSU2 quat := ⟨quat_mem, quat_surj, quat_injective, Hc _ (al_mem quat), Hc _ (be_mem quat)⟩
  have hP : @ContinuousRep = @Pc S3 _ quat := by
    funext W i j ρ
    refine propext ⟨fun h => ?_, fun h => ⟨h.1, fun l w => Hc _ (h.2 l w)⟩⟩
    haveI := h.1
    exact Pc_of_spanned quat_mem ρ fun φ hφ => H.intertwiners_span ρ h.2 φ hφ
  have hV : ContinuousRep _ (V quat) := by rw [hP]; exact Pc_V quat_mem
  obtain ⟨M, -, -, -, -⟩ := haar_mean μ
  obtain ⟨P, hP'⟩ := (k μ).2.2.2.1
  obtain ⟨h1, h2⟩ := fun_items P quat_mem quat_surj hP' M
  exact ⟨quat_mem, fun u hu => (quat_surj u hu).imp fun p hp => ⟨hp, fun r hr => quat_injective (hr.trans hp.symm)⟩, hV,
    fun W _ _ ρ => by rw [hP]; rfl, tannaka_of_eq _ hP hV quat_mem quat_surj h1 h2⟩

end QOU.BraidKnot.SU2Tannaka
