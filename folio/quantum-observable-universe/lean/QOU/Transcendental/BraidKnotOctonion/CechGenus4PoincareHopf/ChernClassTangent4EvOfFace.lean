import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.IsRealLiftTangent4
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `chernClass_tangent_ev_of_face`, stated for any valid `TriSurface`. -/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.TriSurface

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF) [NeZero nF] [hS : S.Valid]

open CechGerbe

/-! ## §3. Exact Evaluation of `chernClass`, `S.deg_chern_tangentCocycle = -6`, and Kummer `n ∣ 6` -/

/-- Exact evaluation of the Čech first Chern 2-cochain on every nonempty triple `(i, j, k)` inside a
face `f`. -/
theorem chernClass_tangent_ev_of_face (f : Fin nF) {i j k : Fin nV}
    (hi : i ∈ S.face f) (hj : j ∈ S.face f) (hk : k ∈ S.face f)
    {T : Opens S.Surf} (a : T ⟶ S.openStar i) (b : T ⟶ S.openStar j) (c : T ⟶ S.openStar k) :
    (chernClass S.tangentCocycle S.tangentRealLift S.isRealLift_tangent).ev i j k a b c =
      (ContinuousMap.const T (Multiplicative.ofAdd (S.tripleChernOnFace f i j k)) :
        C(T, Multiplicative ℤ)) := by
  apply (expExtension S.Surf).injective (op T)
  unfold chernClass
  rw [(expExtension S.Surf).ι_obstruction S.tangentCocycle S.tangentRealLift S.isRealLift_tangent
    i j k a b c]
  apply ContinuousMap.ext
  intro x
  apply Multiplicative.toAdd.injective
  change (S.tauFn i j x.1.1 * twoPi + S.tauFn j k x.1.1 * twoPi) - S.tauFn i k x.1.1 * twoPi =
    Multiplicative.toAdd (intToReal (Multiplicative.ofAdd (S.tripleChernOnFace f i j k)))
  rw [intToReal_ofAdd_eq_mul_twoPi]
  have htri := S.tauFn_cob_any_triple_of_face f hi hj hk x.1 (a.le x.2) (b.le x.2) (c.le x.2)
  calc (S.tauFn i j x.1.1 * twoPi + S.tauFn j k x.1.1 * twoPi) - S.tauFn i k x.1.1 * twoPi
      = (S.tauFn i j x.1.1 + S.tauFn j k x.1.1 - S.tauFn i k x.1.1) * twoPi := by ring
    _ = (S.tripleChernOnFace f i j k : ℝ) * twoPi := by rw [htri]

end CentralExtension.Cech.TriSurface
