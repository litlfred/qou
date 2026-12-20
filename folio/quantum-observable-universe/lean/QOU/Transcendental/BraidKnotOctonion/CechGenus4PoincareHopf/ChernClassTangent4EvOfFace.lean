import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.IsRealLiftTangent4
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `chernClass_tangent4_ev_of_face`. Statement and proof unchanged. -/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.Genus4
open CechGerbe

/-- Exact evaluation of the Čech first Chern 2-cochain on every nonempty triple `(i, j, k)` inside a
face `f`. -/
theorem chernClass_tangent4_ev_of_face (f : Fin 50) {i j k : Fin 19}
    (hi : i ∈ face4 f) (hj : j ∈ face4 f) (hk : k ∈ face4 f)
    {T : Opens Surf} (a : T ⟶ U4 i) (b : T ⟶ U4 j) (c : T ⟶ U4 k) :
    (chernClass tangentCocycle4 tangentRealLift4 isRealLift_tangent4).ev i j k a b c =
      (ContinuousMap.const T (Multiplicative.ofAdd (tripleChernOnFace f i j k)) :
        C(T, Multiplicative ℤ)) := by
  apply (expExtension Surf).injective (op T)
  unfold chernClass
  rw [(expExtension Surf).ι_obstruction tangentCocycle4 tangentRealLift4 isRealLift_tangent4
    i j k a b c]
  apply ContinuousMap.ext
  intro x
  apply Multiplicative.toAdd.injective
  change (tauFn i j x.1.1 * twoPi + tauFn j k x.1.1 * twoPi) - tauFn i k x.1.1 * twoPi =
    Multiplicative.toAdd (intToReal (Multiplicative.ofAdd (tripleChernOnFace f i j k)))
  rw [intToReal_ofAdd_eq_mul_twoPi]
  have htri := tauFn_cob_any_triple_of_face f hi hj hk x.1 (a.le x.2) (b.le x.2) (c.le x.2)
  calc (tauFn i j x.1.1 * twoPi + tauFn j k x.1.1 * twoPi) - tauFn i k x.1.1 * twoPi
      = (tauFn i j x.1.1 + tauFn j k x.1.1 - tauFn i k x.1.1) * twoPi := by ring
    _ = (tripleChernOnFace f i j k : ℝ) * twoPi := by rw [htri]

end CentralExtension.Cech.Genus4
