import QOU.Core.SphereRotate
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleField
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivMulInv
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivConst
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldSwap.SphereCoeffConjInv

/-!
# `tr_conj`

Archimedean step: T1 tr_conj
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm QOU.Core.SphereForm

theorem tr_conj {R : Type*} [CommRing R] {a b c d : R} (h : a * d - b * c = 1) (x y : Fin 3 → R) :
    tr (conj a b c d x) (conj a b c d y) = tr x y := by
  have e : tr (conj a b c d x) (conj a b c d y) = (a * d - b * c) ^ 2 * tr x y := by
    simp only [tr, conj, vec_zero, vec_one, vec_two]; ring
  rw [e, h, one_pow, one_mul]

end QOU.HyperbolicVolume.Neumann
