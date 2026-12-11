import QOU.Transcendental.MassTheory.HyperbolicMobiusAction.Diagonal

/-!
# `HyperbolicMobiusAction`, step 8 of 8: `isVolumeIsometry_poincareExt`

Split from `QOU.Transcendental.MassTheory.HyperbolicMobiusAction` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The algebra is in
`QOU.Core.QuaternionPoincareExtension`; the file's overview is in `HyperbolicMobiusAction.lean`.

Archimedean step: T3 isVolumeIsometry_poincareExt
-/

namespace QOU.Archimedean.HyperbolicMobius

open MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume
open QOU.Core.QuaternionPoincare (cqEmb real_pos_isUnit complex_eq_zero_or_isUnit)

/-- **Every element of `SL(2, ℂ)` acts on `H³` by a volume-preserving homeomorphism onto
its image** (continuous, injective, `hypVolume`-preserving on measurable sets), by
induction along the Bruhat decomposition (`QOU.Core.QuaternionPoincare.det_one_induction`). -/
theorem isVolumeIsometry_poincareExt {g : Matrix (Fin 2) (Fin 2) ℂ} (hg : g.det = 1) :
    IsVolumeIsometry (poincareExt g) := by
  refine QOU.Core.QuaternionPoincare.det_one_induction complex_eq_zero_or_isUnit
    (fun g => IsVolumeIsometry (poincareExt g)) ?_ ?_ ?_ ?_ hg
  · intro g h hg hh hG hH
    exact (hG.comp hH).congr fun p hp => (poincareExt_mul hg hh hp).symm
  · intro s
    show IsVolumeIsometry _
    rw [poincareExt_translation]
    exact isVolumeIsometry_translation s
  · exact isVolumeIsometry_matS.congr fun p hp =>
      (cqEmb.poincareExt_matS (real_pos_isUnit _
        (QOU.Core.UnitSphereInversion.nsq_pos_of_mem (x := p) hp))).symm
  · intro c c' hc
    show IsVolumeIsometry _
    have h : poincareExt (QOU.Core.MobiusDivisionRing.diagonal c c') = diagMap c :=
      cqEmb.poincareExt_diagonal hc
    rw [h]
    exact isVolumeIsometry_diagonal (left_ne_zero_of_mul_eq_one hc)

end QOU.Archimedean.HyperbolicMobius
