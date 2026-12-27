import QOU.Transcendental.MassTheory.BlochWignerPositive.LobSumPos

/-!
# `BlochWignerPositive`, step 6 of 9: `blochD_pos`

Split from `QOU.Transcendental.MassTheory.BlochWignerPositive` so that each module carries one archimedean step
(per-theorem strangler, bean qou-tnz8). The overview is in the root file, which holds
the three regulator statements and imports this chain. Names and namespaces are unchanged.

Archimedean step: T3 blochD_pos
-/

namespace QOU.Archimedean.BlochWignerPositive

open Real QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.FiveTermProof
open QOU.Archimedean.NahmBlochBridge QOU.Archimedean.LeptonBundleNahm QOU.Archimedean.NeumannZagierBloch
open QOU.Archimedean.NahmRegulator QOU.Archimedean.LeptonBundleRegulator

noncomputable section

/-- **`D(z) > 0` on the upper half plane.** -/
theorem blochD_pos {z : ℂ} (hz : 0 < z.im) : 0 < blochD z := by
  rw [blochD_eq_lob hz]
  obtain ⟨h2, h3⟩ := tet_im_pos z hz
  obtain ⟨a0, aπ⟩ := arg_mem_Ioo_of_im_pos z hz
  obtain ⟨b0, bπ⟩ := arg_mem_Ioo_of_im_pos _ h2
  obtain ⟨c0, cπ⟩ := arg_mem_Ioo_of_im_pos _ h3
  have hsum := tetAngles_sum_eq_pi z hz
  unfold BlochWigner_lob
  unfold tetAngle₁ tetAngle₂ tetAngle₃ at *
  have hc : (1 - 1 / z).arg = π - (z.arg + (1 / (1 - z)).arg) := by linarith
  rw [hc, Lob_pi_sub]
  have := lob_add_sub_pos b0 bπ a0 (by linarith)
  linarith

end

end QOU.Archimedean.BlochWignerPositive
