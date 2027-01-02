import QOU.Transcendental.MassTheory.RootHalfTurn.ExistsGeneric
import QOU.Transcendental.MassTheory.RootHalfTurn.KzBraidRepEq
import HeckeTemperleyLieb.BraidThreeTensorCube

/-!
# A criterion for a faithful Knizhnik-Zamolodchikov representation of `B₃`

Let `F : H₃(q) → A` be the algebra map through which the Knizhnik-Zamolodchikov representation of `B₃`
factors, for any complete normed algebra `A`. Suppose that `F h = 1` forces `h` to act as the
identity on `V^{⊗3}`, where `σ_j` acts by `Ř_{j,j+1}`. If `q` is generic, the representation is injective,
because a braid that acts trivially on `V^{⊗3}` is trivial (`eq_one_of_strandBraid`).

Archimedean step: T1 faithful_of_cube
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open _root_.KZHolonomy QOU.Mass.BraidPullback QOU.MathlibExt.Braid
open QOU.SchurWeyl QOU.HeckeTemperleyLieb QOU.IwahoriHecke.TensorEmbed

/-- **The criterion.** -/
theorem faithful_of_cube {A : Type} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
    (ρ : Equiv.Perm (Fin 3) →* A) (κ : ℂ) (q : ℂˣ)
    {Q Qi : ℂ} (hQ : (q : ℂ) = Q) (hQi : ((q⁻¹ : ℂˣ) : ℂ) = Qi)
    (hq : Function.Injective (LaurentPolynomial.eval₂ (Int.castRingHom ℂ) q))
    (F : Hecke ℂ Q Qi 2 →* A) (J : Hecke ℂ Q Qi 2 →* BraidThreeTensorCube.E ℂ)
    (hF : ∀ j, F (Hecke.σ ℂ _ _ 2 j) = kzBraidRep ρ κ 0 (σ j))
    (hJ : ∀ j, J (Hecke.σ ℂ _ _ 2 j) = (strandBraid Q Qi j).toLin')
    (hFJ : ∀ h, F h = 1 → J h = 1) : Function.Injective (kzBraidRep ρ κ 0) := by
  subst hQ hQi
  rw [injective_iff_map_eq_one]
  intro b hb
  have h1 : (Units.map F).comp (toHecke q.mul_inv 2) = kzBraidRep ρ κ 0 := by
    refine PresentedGroup.ext fun j => Units.ext ?_
    change F (toHecke q.mul_inv 2 (σ j)) = _
    rw [toHecke_σ, hF]; rfl
  have h2 : F (toHecke q.mul_inv 2 b) = 1 :=
    (congrArg Units.val (DFunLike.congr_fun h1 b)).trans (by rw [hb]; rfl)
  refine BraidThreeTensorCube.eq_one_of_strandBraid q hq (θ := (Units.map J).comp (toHecke q.mul_inv 2))
    (fun j => ?_) (Units.ext (hFJ _ h2))
  change J (toHecke q.mul_inv 2 (σ j)) = _
  rw [toHecke_σ, hJ]

end QOU.Mass.RootHalfTurn
