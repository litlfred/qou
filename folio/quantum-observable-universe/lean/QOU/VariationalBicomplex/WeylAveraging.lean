import QOU.VariationalBicomplex.HelmholtzFromComplement
import Mathlib.LinearAlgebra.Projection
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# Weyl's averaging trick builds an inner-derivation averaging

`h2_vanishes_of_averaging` needs an `InnerAveraging`: an `R`-linear projection of
`End(L)` onto the inner derivations that commutes with the adjoint action. The
Haar averaging of a coaction projects onto invariants, not onto the inner
derivations, so it is not that projection itself. What it supplies is Weyl's
trick (Weyl's unitary trick, as in Hochschild–Mostow): average ANY linear
projection `p₀` onto the inner derivations over the group,
`π = ∫ g ↦ g ∘ p₀ ∘ g⁻¹`.

The integral is used only through three properties: it is normalised on
constants, left-invariant, and compatible with composing by fixed maps. These
are the properties of a normalised Haar integral (the core asks `∫ ∘ η`
invertible, and the rescaled integral is normalised: `avg_rescaled_idem`).

Proved here, with no ordering and no value of `q`:
* `weylProj_comp_p0`, `p0_comp_weylProj`: `π` fixes the range of `p₀` and maps into it.
* `weylProj_equivariant`: `π` commutes with every `ρ g`.
* `exists_inner_projection`: a projection `p₀` exists whenever the inner derivations have a
  complement, over any commutative ring (always, over a field; any dimension).
* `hstab_of_preserves`: the stability premise holds when each `ρ g` preserves the
  inner derivations (true for conjugation by Lie automorphisms).
* `innerAveraging_of_weyl`: these give an `InnerAveraging`, hence `H² = 0`
  (`h2_vanishes_of_weyl`), CONDITIONAL on the premise `hbicomm` that every
  `G`-equivariant endomorphism of `End(L)` commutes with the adjoint action of
  each `x : L`. That premise says the Lie action is the infinitesimal form of
  the group action; it is NOT derived here.

Every proof is complete and uses no axiom beyond Mathlib's.
-/

namespace QOU.VariationalBicomplex

section Weyl

variable {R M G : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Group G]
  (ρ : G →* Module.End R M) (I : (G → Module.End R M) → Module.End R M)
  (p₀ : Module.End R M)

/-- Weyl's average of `p₀`: `π = ∫ g ↦ ρ g ∘ p₀ ∘ ρ g⁻¹`. -/
def weylProj : Module.End R M := I fun g => ρ g * p₀ * ρ g⁻¹

variable {ρ I p₀}

lemma rho_inv_mul (g : G) : ρ g⁻¹ * ρ g = 1 := by
  rw [← map_mul, inv_mul_cancel, map_one]

lemma rho_mul_inv (g : G) : ρ g * ρ g⁻¹ = 1 := by
  rw [← map_mul, mul_inv_cancel, map_one]

/-- **`π` fixes the range of `p₀`.** -/
theorem weylProj_comp_p0
    (hnorm : ∀ f, I (fun _ => f) = f)
    (hcomp : ∀ a b F, I (fun g => a * F g * b) = a * I F * b)
    (hstab : ∀ g, p₀ * ρ g * p₀ = ρ g * p₀) :
    weylProj ρ I p₀ * p₀ = p₀ := by
  have h : ∀ g : G, ρ g * p₀ * ρ g⁻¹ * p₀ = p₀ := fun g => by
    calc ρ g * p₀ * ρ g⁻¹ * p₀ = ρ g * (p₀ * ρ g⁻¹ * p₀) := by simp only [mul_assoc]
      _ = ρ g * (ρ g⁻¹ * p₀) := by rw [hstab g⁻¹]
      _ = p₀ := by rw [← mul_assoc, rho_mul_inv, one_mul]
  have := hcomp 1 p₀ (fun g => ρ g * p₀ * ρ g⁻¹)
  simp only [one_mul] at this
  rw [weylProj, ← this]
  simp only [h, hnorm]

/-- **`π` maps into the range of `p₀`.** -/
theorem p0_comp_weylProj
    (hcomp : ∀ a b F, I (fun g => a * F g * b) = a * I F * b)
    (hstab : ∀ g, p₀ * ρ g * p₀ = ρ g * p₀) :
    p₀ * weylProj ρ I p₀ = weylProj ρ I p₀ := by
  have := hcomp p₀ 1 (fun g => ρ g * p₀ * ρ g⁻¹)
  simp only [mul_one] at this
  rw [weylProj, ← this]
  congr 1; funext g
  rw [← mul_assoc, ← mul_assoc, hstab g]

/-- **`π` is `G`-equivariant.** -/
theorem weylProj_equivariant
    (hleft : ∀ F h, I (fun g => F (h * g)) = I F)
    (hcomp : ∀ a b F, I (fun g => a * F g * b) = a * I F * b) (h : G) :
    ρ h * weylProj ρ I p₀ = weylProj ρ I p₀ * ρ h := by
  have e : ρ h * weylProj ρ I p₀ * ρ h⁻¹ = weylProj ρ I p₀ := by
    rw [weylProj, ← hcomp, ← hleft (fun g => ρ g * p₀ * ρ g⁻¹) h]
    congr 1; funext g
    rw [map_mul, mul_inv_rev, map_mul]; simp only [mul_assoc]
  calc ρ h * weylProj ρ I p₀
      = ρ h * weylProj ρ I p₀ * (ρ h⁻¹ * ρ h) := by rw [rho_inv_mul, mul_one]
    _ = weylProj ρ I p₀ * ρ h := by rw [← mul_assoc, e]

end Weyl

section Inner

variable {R L G : Type*} [CommRing R] [LieRing L] [LieAlgebra R L] [Group G]

/-- A function `w : L → L` with its linearity, bundled as an element of `End(L)`. -/
def IsLinearEndo.toLin {w : L → L} (hw : IsLinearEndo R w) : L →ₗ[R] L where
  toFun := w
  map_add' := hw.1
  map_smul' := hw.2

@[simp] lemma IsLinearEndo.coe_toLin {w : L → L} (hw : IsLinearEndo R w) :
    ⇑hw.toLin = w := rfl

/-- `[ad x, w]` on `End(L)`, bundled: the linear map whose function is `adActL x w`. -/
def adActLin (x : L) (w : L →ₗ[R] L) : L →ₗ[R] L :=
  (isLinearEndo_adActL (R := R) x (w := ⇑w) ⟨w.map_add, w.map_smul⟩).toLin

@[simp] lemma coe_adActLin (x : L) (w : L →ₗ[R] L) : ⇑(adActLin x w) = adActL x ⇑w := rfl

variable (ρ : G →* Module.End R (L →ₗ[R] L)) (I : (G → Module.End R (L →ₗ[R] L)) →
    Module.End R (L →ₗ[R] L)) (p₀ : Module.End R (L →ₗ[R] L))

/-- **Weyl's trick gives an inner-derivation averaging** (conditional on `hbicomm`).
The averaging `π` is `weylProj` read on a linear endomorphism given as a function
with its linearity. -/
def innerAveraging_of_weyl
    (hnorm : ∀ f, I (fun _ => f) = f)
    (hleft : ∀ F h, I (fun g => F (h * g)) = I F)
    (hcomp : ∀ a b F, I (fun g => a * F g * b) = a * I F * b)
    (hstab : ∀ g, p₀ * ρ g * p₀ = ρ g * p₀)
    (hrange : ∀ w, IsInnerDerivation (p₀ w))
    (hfix : ∀ w : L →ₗ[R] L, IsInnerDerivation w → p₀ w = w)
    (hbicomm : ∀ T : Module.End R (L →ₗ[R] L), (∀ g, ρ g * T = T * ρ g) →
      ∀ x w, T (adActLin x w) = adActLin x (T w)) :
    InnerAveraging R L where
  π w hw := weylProj ρ I p₀ hw.toLin
  add v w hv hw := by
    have e : (hv.add hw).toLin = hv.toLin + hw.toLin := LinearMap.ext fun _ => rfl
    rw [e, map_add]; rfl
  smul r w hw := by
    have e : (hw.smul r).toLin = r • hw.toLin := LinearMap.ext fun _ => rfl
    rw [e, map_smul]; rfl
  inner w hw := by
    have := congrArg (fun T => T hw.toLin) (p0_comp_weylProj hcomp hstab)
    simp only [Module.End.mul_apply] at this
    rw [← this]; exact hrange _
  fix w hw hinn := by
    have := congrArg (fun T => T hw.toLin) (weylProj_comp_p0 hnorm hcomp hstab)
    simp only [Module.End.mul_apply] at this
    rw [hfix hw.toLin hinn] at this; rw [this]; rfl
  equiv x w hw := by
    have e : (isLinearEndo_adActL x hw).toLin = adActLin x hw.toLin := LinearMap.ext fun _ => rfl
    show ⇑(weylProj ρ I p₀ (isLinearEndo_adActL x hw).toLin) = _
    rw [e, hbicomm _ (weylProj_equivariant hleft hcomp) x hw.toLin, coe_adActLin]

/-- **`H² = 0` from Weyl's averaging**, conditional on `hbicomm`. -/
theorem h2_vanishes_of_weyl (B : L → L → R) (hB : IsBilinear B) (Binv : (L → R) → L)
    (hleft' : ∀ x, Binv (B x) = x) (hright : ∀ f, IsLinearFunctional f → B (Binv f) = f)
    (hinv : IsAdInvariant B) (hsym : ∀ x y, B x y = B y x)
    (hobs : AdObservable L)
    (hnorm : ∀ f, I (fun _ => f) = f)
    (hleft : ∀ F h, I (fun g => F (h * g)) = I F)
    (hcomp : ∀ a b F, I (fun g => a * F g * b) = a * I F * b)
    (hstab : ∀ g, p₀ * ρ g * p₀ = ρ g * p₀)
    (hrange : ∀ w, IsInnerDerivation (p₀ w))
    (hfix : ∀ w : L →ₗ[R] L, IsInnerDerivation w → p₀ w = w)
    (hbicomm : ∀ T : Module.End R (L →ₗ[R] L), (∀ g, ρ g * T = T * ρ g) →
      ∀ x w, T (adActLin x w) = adActLin x (T w)) :
    ∀ ω : L → L → R, IsBilinear ω → IsAltCocycle2 ω → IsCoboundary2 ω :=
  h2_vanishes_of_averaging B hB Binv hleft' hright hinv hsym
    (innerAveraging_of_weyl ρ I p₀ hnorm hleft hcomp hstab hrange hfix hbicomm) hobs

end Inner

/-- **Stability from preservation.** If every `ρ g` sends inner derivations to
inner derivations, and `p₀` fixes inner derivations and lands in them, then
`p₀ ∘ ρ g ∘ p₀ = ρ g ∘ p₀`. -/
theorem hstab_of_preserves {R L G : Type*} [CommRing R] [LieRing L] [LieAlgebra R L] [Group G]
    (ρ : G →* Module.End R (L →ₗ[R] L)) (p₀ : Module.End R (L →ₗ[R] L))
    (hrange : ∀ w, IsInnerDerivation (p₀ w))
    (hfix : ∀ w : L →ₗ[R] L, IsInnerDerivation w → p₀ w = w)
    (hpres : ∀ (g : G) (w : L →ₗ[R] L), IsInnerDerivation w → IsInnerDerivation (ρ g w))
    (g : G) :
    p₀ * ρ g * p₀ = ρ g * p₀ := by
  ext w : 1
  simp only [Module.End.mul_apply]
  exact hfix _ (hpres g _ (hrange w))

section Complement

variable {K L : Type*} [CommRing K] [LieRing L] [LieAlgebra K L]

/-- The adjoint map `z ↦ ⁅z, ·⁆`, as a linear map. -/
def adLin : L →ₗ[K] (L →ₗ[K] L) :=
  LinearMap.mk₂ K (fun z x => ⁅z, x⁆) (fun _ _ _ => add_lie _ _ _) (fun _ _ _ => smul_lie _ _ _)
    (fun _ _ _ => lie_add _ _ _) (fun _ _ _ => lie_smul _ _ _)

/-- The inner derivations, as a submodule of `End(L)`. -/
def innerDerivations : Submodule K (L →ₗ[K] L) :=
  LinearMap.range (adLin (K := K) (L := L))

lemma mem_innerDerivations_iff (w : L →ₗ[K] L) :
    w ∈ innerDerivations (K := K) (L := L) ↔ IsInnerDerivation w := by
  constructor
  · rintro ⟨z, rfl⟩; exact ⟨z, fun x => by simp [adLin]⟩
  · rintro ⟨z, hz⟩; exact ⟨z, by ext x; simp [adLin, hz]⟩

/-- **The projection `p₀` exists once the inner derivations have a complement.**
Over any commutative ring, a complementary submodule `Q` of the inner derivations in
`End(L)` gives a linear projection onto them that fixes them; no dimension hypothesis
is needed. Over a field a complement always exists (`Submodule.exists_isCompl`). -/
theorem exists_inner_projection
    (hc : ∃ Q : Submodule K (L →ₗ[K] L), IsCompl (innerDerivations (K := K) (L := L)) Q) :
    ∃ p₀ : Module.End K (L →ₗ[K] L), (∀ w, IsInnerDerivation (p₀ w)) ∧
      ∀ w : L →ₗ[K] L, IsInnerDerivation w → p₀ w = w := by
  obtain ⟨Q, hQ⟩ := hc
  refine ⟨(innerDerivations (K := K) (L := L)).subtype ∘ₗ
      Submodule.linearProjOfIsCompl _ Q hQ, fun w => ?_, fun w hw => ?_⟩
  · exact (mem_innerDerivations_iff _).1 (Submodule.coe_mem _)
  · have hw' := (mem_innerDerivations_iff w).2 hw
    exact congrArg Subtype.val (Submodule.linearProjOfIsCompl_apply_left hQ ⟨w, hw'⟩)

end Complement

end QOU.VariationalBicomplex
