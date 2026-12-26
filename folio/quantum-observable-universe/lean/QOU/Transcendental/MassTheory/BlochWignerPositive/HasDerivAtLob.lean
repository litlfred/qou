import QOU.Transcendental.MassTheory.BlochWignerPositive.ContinuousLob

/-!
# `BlochWignerPositive`, step 2 of 9: `hasDerivAt_Lob`

Split from `QOU.Transcendental.MassTheory.BlochWignerPositive` so that each module carries one archimedean step
(per-theorem strangler, bean qou-tnz8). The overview is in the root file, which holds
the three regulator statements and imports this chain. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_Lob
-/

namespace QOU.Archimedean.BlochWignerPositive

open Real QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.FiveTermProof
open QOU.Archimedean.NahmBlochBridge QOU.Archimedean.LeptonBundleNahm QOU.Archimedean.NeumannZagierBloch
open QOU.Archimedean.NahmRegulator QOU.Archimedean.LeptonBundleRegulator

noncomputable section

theorem hasDerivAt_Lob {t : ℝ} (h0 : 0 < t) (hπ : t < π) :
    HasDerivAt Lob (-Real.log (2 * Real.sin t)) t := by
  have h := QOU.Knot.hasDerivAt_Cl_2_series (θ := 2 * t) (by linarith) (by linarith)
  have h2 : HasDerivAt (fun s : ℝ => 2 * s) 2 t := by
    simpa using (hasDerivAt_id t).const_mul (2 : ℝ)
  have h3 := (h.comp t h2).div_const 2
  have hfun : Lob = fun s => Cl_2 (2 * s) / 2 := rfl
  rw [hfun]
  convert h3 using 1
  all_goals try (funext w; rfl)
  rw [show 2 * t / 2 = t by ring]
  ring

end

end QOU.Archimedean.BlochWignerPositive
