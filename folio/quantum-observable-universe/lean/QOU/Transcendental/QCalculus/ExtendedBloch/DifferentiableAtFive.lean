import QOU.Transcendental.QCalculus.ExtendedBloch.IsOpenGood

/-!
# Analytic continuation of the lifted five-term sum: `differentiableAt_five`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

theorem differentiableAt_five {e : ℂ × ℂ} (h : Good e.1 e.2) (i : Fin 5) :
    DifferentiableAt ℂ (fun e : ℂ × ℂ => five e.1 e.2 i) e := by
  obtain ⟨hx, -, hy, hy1, -⟩ := h.ne
  have hy2 := inv_ne hy hy1
  have d1 : DifferentiableAt ℂ (fun e : ℂ × ℂ => e.1) e := differentiableAt_fst
  have d2 : DifferentiableAt ℂ (fun e : ℂ × ℂ => e.2) e := differentiableAt_snd
  fin_cases i
  · exact d1
  · exact d2
  · change DifferentiableAt ℂ (fun e : ℂ × ℂ => e.2 / e.1) e
    fun_prop (disch := assumption)
  · change DifferentiableAt ℂ (fun e : ℂ × ℂ => (1 - e.1⁻¹) / (1 - e.2⁻¹)) e
    fun_prop (disch := assumption)
  · change DifferentiableAt ℂ (fun e : ℂ × ℂ => (1 - e.1) / (1 - e.2)) e
    fun_prop (disch := assumption)

end ExtendedBloch
