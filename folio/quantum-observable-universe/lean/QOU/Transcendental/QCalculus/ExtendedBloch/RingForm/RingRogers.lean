import QOU.Transcendental.QCalculus.ExtendedBloch.RingForm.ComplexLog

/-!
# The Rogers dilogarithm on the extended Bloch group over a ring

The transcription functor is one step here: put `R = E = ℂ` and `exp` in the ring construction. The Rogers
dilogarithm is then a homomorphism to `ℂ/π²ℤ`, because it satisfies the lifted five-term relation for
coherent logarithms (`altSum_logs`).

Archimedean step: T3 altRogers_coherent

-- Ref: [neumann2004] Neumann, Extended Bloch group and the Cheeger-Chern-Simons class, Geom. Topol. 8 (2004) 413-474, §2.
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex QOU.Core.ExtendedBlochRing

/-- The Rogers dilogarithm of a flattening. Neumann's second coordinate is `−log (1 − z)`. -/
noncomputable def flatRogers (t : Flat complexLog) : CModPiSq := rog (t.z, t.e, -t.f)

/-- **The lifted five-term relation of the Rogers dilogarithm**, in the form of the ring construction. -/
theorem altRogers_coherent {x y : ℂ} (L : Coherent complexLog x y) :
    (alt fun i => flatRogers (L.flat i)) = 0 := by
  obtain ⟨h0, ha⟩ := isLog_complexLog_iff.1 L.ha
  obtain ⟨h1, hb⟩ := isLog_complexLog_iff.1 L.hb
  obtain ⟨h2, hc⟩ := isLog_complexLog_iff.1 L.hc
  obtain ⟨h3, hd⟩ := isLog_complexLog_iff.1 L.hd
  obtain ⟨h4, hg⟩ := isLog_complexLog_iff.1 L.hg
  have hG : Good x y := ⟨sub_ne_zero.1 h4, h0, fun h => h1 (sub_eq_zero.2 h.symm), h2,
    fun h => h3 (sub_eq_zero.2 h.symm)⟩
  have h := altSum_logs hG ha hb hc hd hg
  rw [← h]
  simp only [alt, flatRogers, Coherent.flat, altSum, liftOfLogs, five, Matrix.cons_val,
    Ring.inverse_eq_inv', div_eq_mul_inv]

/-- **The Rogers dilogarithm on the extended pre-Bloch group of `(ℂ, ℂ, exp)`.** -/
noncomputable def ringRogers : ExtPre complexLog →+ CModPiSq := ExtPre.lift flatRogers altRogers_coherent

end ExtendedBloch
