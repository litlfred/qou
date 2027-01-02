import QOU.Transcendental.MassTheory.KohnoAssemblyGL
import QOU.Transcendental.MassTheory.RootHalfTurn.FaithfulOfCube
import QOU.Transcendental.MassTheory.KohnoAssembly.JimboRepSigma
import QOU.Transcendental.MassTheory.KohnoAssembly.KzConjJimboHecke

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
open QOU.SchurWeyl QOU.HeckeTemperleyLieb QOU.Mass.KohnoAssemblyGL

attribute [local instance] matNNormedRing matNNormedAlgebra

/-- **Some Knizhnik-Zamolodchikov representation of `B₃` is faithful.** -/
theorem exists_faithful : ∃ (A : Type) (_ : NormedRing A) (_ : NormedAlgebra ℂ A)
    (_ : CompleteSpace A) (ρ : Equiv.Perm (Fin 3) →* A) (κ : ℂ),
    Function.Injective (kzBraidRep ρ κ 0) := by
  obtain ⟨t, ht, q, hq, hinj⟩ := exists_generic
  have hqi : (qOf t)⁻¹ = ((q⁻¹ : ℂˣ) : ℂ) := by rw [Units.val_inv_eq_inv_val, hq]
  obtain ⟨U, hU⟩ := kz_conj_jimbo_hecke (m := 2) 0 ht
  have hσ := kzHeckeRep_σ (m := 2) 0 t
  simp only [kzScale, mul_zero, Complex.exp_zero, one_smul] at hσ
  let J : Hecke ℂ (qOf t) (qOf t)⁻¹ 2 →* BraidThreeTensorCube.E ℂ :=
    { toFun := fun h => (jimboRep (qOf t) (qOf_ne_zero t) 2 h).toLin'
      map_one' := by rw [map_one]; exact LinearMap.ext fun v => by simp
      map_mul' := fun h h' => by rw [map_mul]; exact LinearMap.ext fun v => by simp }
  refine ⟨MatN 2 2, inferInstance, inferInstance, inferInstance, _, _, faithful_of_cube (A := MatN 2 2)
    (permRep (R := ℂ) (k := 2 + 1)) (kappa t) q hq hqi.symm hinj
    (kzHeckeRep 2 0 t : _ →* _) J hσ (fun j => ?_) fun h h1 => ?_⟩
  · change (jimboRep _ _ 2 _).toLin' = _
    rw [jimboRep_σ]
  · have h2 : jimboRep (qOf t) (qOf_ne_zero t) 2 h = 1 := by
      have := hU h
      rw [show kzHeckeRep 2 0 t h = 1 from h1, mul_one] at this
      exact (Units.mul_left_inj U).mp (this.symm.trans (one_mul _).symm)
    change (jimboRep _ _ 2 h).toLin' = _
    rw [h2]; exact LinearMap.ext fun v => by simp

end QOU.Mass.RootHalfTurn
