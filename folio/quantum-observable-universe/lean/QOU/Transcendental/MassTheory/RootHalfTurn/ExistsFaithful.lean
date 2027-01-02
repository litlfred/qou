import QOU.Transcendental.MassTheory.RootHalfTurn.ExistsGeneric
import QOU.Transcendental.MassTheory.RootHalfTurn.KzBraidRepEq
import QOU.Transcendental.MassTheory.KohnoAssembly.JimboRepSigma
import HeckeTemperleyLieb.BraidThreeTensorCube

/-!
# A faithful Knizhnik-Zamolodchikov representation of `B₃`

For a transcendental `q = e^t` the monodromy of the Knizhnik-Zamolodchikov connection on `(ℂ²)^{⊗3}`
is conjugate to `σ_j ↦ Ř_{j,j+1}` (`kz_conj_jimbo_hecke`), and a braid that acts trivially there is
trivial (`BraidThreeTensorCube.eq_one_of_strandBraid`). So this representation of `B₃` is injective.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987), Theorem 1.2.8.

Archimedean step: T1 exists_faithful
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.KohnoAssembly _root_.KZHolonomy QOU.Mass.BraidPullback QOU.MathlibExt.Braid
open QOU.SchurWeyl QOU.HeckeTemperleyLieb
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-- **Some Knizhnik-Zamolodchikov representation of `B₃` is faithful.** -/
theorem exists_faithful : ∃ (A : Type) (_ : NormedRing A) (_ : NormedAlgebra ℂ A)
    (_ : CompleteSpace A) (ρ : Equiv.Perm (Fin 3) →* A) (κ : ℂ),
    Function.Injective (kzBraidRep ρ κ 0) := by
  obtain ⟨t, ht, q, hq, hinj⟩ := exists_generic
  suffices key : Function.Injective (kzBraidRep (permRep (R := ℂ) (k := 2 + 1)) (kappa t) 0) from
    ⟨_, inferInstance, inferInstance, inferInstance, _, _, key⟩
  rw [injective_iff_map_eq_one]
  intro b hb
  have hq0 : qOf t ≠ 0 := hq ▸ q.ne_zero
  have hqi : qOf t * (qOf t)⁻¹ = 1 := mul_inv_cancel₀ hq0
  obtain ⟨U, hU⟩ := kz_conj_jimbo_hecke (m := 2) 0 ht
  have h1 : (Units.map (kzHeckeRep 2 0 t : Hecke ℂ (qOf t) (qOf t)⁻¹ 2 →* _)).comp
      (toHecke hqi 2) = kzBraidRep (permRep (R := ℂ) (k := 2 + 1)) (kappa t) 0 := by
    refine PresentedGroup.ext fun j => Units.ext ?_
    change kzHeckeRep 2 0 t (toHecke hqi 2 (σ j)) = _
    rw [toHecke_σ, kzHeckeRep_σ, kzScale, mul_zero, Complex.exp_zero, one_smul]
    rfl
  have h2 : kzHeckeRep 2 0 t (toHecke hqi 2 b) = 1 := by
    have := congrArg Units.val (DFunLike.congr_fun h1 b)
    rw [hb] at this
    exact this
  have h3 : jimboRep (qOf t) (qOf_ne_zero t) 2 (toHecke hqi 2 b) = 1 := by
    have := hU (toHecke hqi 2 b)
    rw [h2, mul_one] at this
    exact (Units.mul_left_inj U).mp (this.symm.trans (one_mul _).symm)
  let θ : BraidGroup 2 →* (BraidThreeTensorCube.E ℂ)ˣ :=
    (Units.map ((Matrix.toLinAlgEquiv' : _ ≃ₐ[ℂ] _).toMonoidHom.comp
      (jimboRep (qOf t) (qOf_ne_zero t) 2 : Hecke ℂ (qOf t) (qOf t)⁻¹ 2 →* _))).comp (toHecke hqi 2)
  refine BraidThreeTensorCube.eq_one_of_strandBraid q hinj (θ := θ) (fun j => ?_) (Units.ext ?_)
  · change Matrix.toLinAlgEquiv' (jimboRep (qOf t) (qOf_ne_zero t) 2 (toHecke hqi 2 (σ j))) = _
    rw [toHecke_σ, jimboRep_σ, Units.val_inv_eq_inv_val, hq]
    rfl
  · change Matrix.toLinAlgEquiv' (jimboRep (qOf t) (qOf_ne_zero t) 2 (toHecke hqi 2 b)) = _
    rw [h3, map_one]; rfl

end QOU.Mass.RootHalfTurn
