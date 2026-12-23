import QOU.Transcendental.HyperbolicVolume.MaxVolume.ExistsInjectiveSuperset
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `vol_idealTet_le_of_injective`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `vol_idealTet_le_of_injective`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

theorem vol_idealTet_le_of_injective {w : Fin 4 → Option ℂ} (hw : Function.Injective w) :
    H3.vol (idealTet w) ≤ ENNReal.ofReal (blochD ωReg) := by
  by_cases hn : ∃ i, w i = none
  · obtain ⟨i, hi⟩ := hn
    rw [← idealTet_perm w (Equiv.swap 0 i)]
    set u := w ∘ Equiv.swap 0 i
    have hu : Function.Injective u := hw.comp (Equiv.injective _)
    have h0 : u 0 = none := by simp [u, hi]
    have hs : ∀ k : Fin 4, k ≠ 0 → ∃ a, u k = some a := fun k hk =>
      Option.ne_none_iff_exists'.1 (fun h => hk (hu (h.trans h0.symm)))
    obtain ⟨a, ha⟩ := hs 1 (by decide)
    obtain ⟨b, hb⟩ := hs 2 (by decide)
    obtain ⟨c, hc⟩ := hs 3 (by decide)
    have hab : a ≠ b := fun h => absurd (hu (ha.trans (h ▸ hb.symm))) (by decide)
    have heq : u = ![none, some a, some b, some c] := by
      funext k; fin_cases k <;> simp [h0, ha, hb, hc]
    rw [heq, vol_idealTet_infty hab]
    exact ENNReal.ofReal_le_ofReal (abs_blochD_le _)
  · push_neg at hn
    have hs : ∀ k, ∃ a, w k = some a := fun k => Option.ne_none_iff_exists'.1 (hn k)
    obtain ⟨a, ha⟩ := hs 0
    obtain ⟨b, hb⟩ := hs 1
    obtain ⟨c, hc⟩ := hs 2
    obtain ⟨d, hd⟩ := hs 3
    have hne : ∀ {k l : Fin 4} {p q : ℂ}, k ≠ l → w k = some p → w l = some q → p ≠ q :=
      fun hkl hp hq hpq => hkl (hw (hp.trans (hpq ▸ hq.symm)))
    have heq : w = ![some a, some b, some c, some d] := by
      funext k; fin_cases k <;> simp [ha, hb, hc, hd]
    rw [heq, vol_idealTet (hne (by decide) ha hb) (hne (by decide) ha hd)
      (hne (by decide) hb hd) (hne (by decide) hc hd)]
    exact ENNReal.ofReal_le_ofReal (abs_blochD_le _)

end QOU.HyperbolicVolume
