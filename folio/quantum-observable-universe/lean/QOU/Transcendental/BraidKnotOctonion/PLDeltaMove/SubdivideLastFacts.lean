import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.ApexSegNeZero

/-!
# `PLDeltaMove`, step 7 of 12: `subdivideLast_facts`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaMove` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 subdivideLast_facts
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {a b c : E} {ρ : ℝ}
namespace Polygon
variable (P : Polygon ℝ E)

/-- What simplicity of the subdivided polygon says about `a`, `b`, `c`. -/
lemma subdivideLast_facts (c : E) (hQ : (P.subdivideLast c).IsSimple) :
    c ≠ P.v (Fin.last P.n) ∧ c ≠ P.v 0 ∧
      segment ℝ (P.v (Fin.last P.n)) c ∩ segment ℝ c (P.v 0) ⊆ {c} := by
  refine ⟨fun h => ?_, fun h => ?_, ?_⟩
  · have := hQ.1 (show (P.subdivideLast c).v (Fin.last (P.n + 1)) =
      (P.subdivideLast c).v (Fin.last P.n).castSucc by
        rw [subdivideLast_v_last, subdivideLast_v_castSucc, h])
    exact (Fin.castSucc_lt_last _).ne' this
  · have := hQ.1 (show (P.subdivideLast c).v (Fin.last (P.n + 1)) =
      (P.subdivideLast c).v (0 : Fin (P.n + 1)).castSucc by
        rw [subdivideLast_v_last, subdivideLast_v_castSucc, h])
    exact (Fin.castSucc_lt_last _).ne' this
  · have h3 := hQ.2 (Fin.last P.n).castSucc (Fin.last (P.n + 1)) (Fin.castSucc_lt_last _).ne
    rw [if_pos (P.subdivideLast_next_castSucc_last c).symm, subdivideLast_edge_castSucc_last,
      subdivideLast_edge_last, subdivideLast_v_last] at h3
    exact h3.le
end Polygon
end QOU.MathlibExt.PL
