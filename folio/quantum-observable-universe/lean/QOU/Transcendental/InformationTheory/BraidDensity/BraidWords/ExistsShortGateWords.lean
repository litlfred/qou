import QOU.Transcendental.InformationTheory.BraidDensity.JonesRepresentation
import QOU.Transcendental.SolovayKitaev.BracketWords

/-!
# exists short gate words

With all off-diagonal units, the special unitary elements are approximated by short words in the
braid generators and their inverses.

One step of `BraidWords.lean`.

Archimedean step: T3 `exists_short_gate_words`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

universe u

section General

variable {V : Type u} [Fintype V] [DecidableEq V] (B : Braiding V)

/-- With all off-diagonal units, the special unitary elements are approximated by short words in the
braid generators and their inverses. -/
theorem exists_short_gate_words {n : ℕ} (hU : ∀ c, OffDiag (tanSpan B) (n + 1) c) :
    ∃ C d : ℕ, ∀ g ∈ SU B (n + 1), ∀ k : ℕ, ∃ l : List (Fin n × Bool), l.length ≤ C * (k + 1) ^ d ∧
      ‖(g : Lev B.toData (n + 1)) -
        (wordProd (gate B n) l : unitary (Lev B.toData (n + 1)))‖ ≤ (1 / 2) ^ k := by
  rw [← Cl_eq_SU hU]
  let N : ℕ := ∑ c, Module.finrank ℂ (EuclideanSpace ℂ (P B.toData (n + 1) c))
  refine exists_short_words_of_brackets (gate B n)
    (K₀ := ⁅Grp B (n + 1), Grp B (n + 1)⁆) ?_ rfl (s := 1 / (N + 2)) (by positivity) fun g hg hs => ?_
  · exact Subgroup.commutator_le.2 fun x hx y hy => mul_mem (mul_mem (mul_mem hx hy) (inv_mem hx))
      (inv_mem hy)
  have hg' : g ∈ SU B (n + 1) := Cl_le_SU B (n + 1) hg
  have hc : ∀ (Z : Lev B.toData (n + 1)) c, ‖Z c‖ ≤ ‖Z‖ := fun Z c => norm_le_pi_norm Z c
  let ev : ∀ c, Lev B.toData (n + 1) →⋆ₐ[ℂ] (EuclideanSpace ℂ (P B.toData (n + 1) c) →L[ℂ]
      EuclideanSpace ℂ (P B.toData (n + 1) c)) := fun c => Pi.evalStarAlgHom ℂ _ c
  have hsm : ∀ c, (Module.finrank ℂ (EuclideanSpace ℂ (P B.toData (n + 1) c)) + 2) *
      ‖(g : Lev B.toData (n + 1)) c - 1‖ ≤ 1 := by
    intro c
    have h1 : ‖(g : Lev B.toData (n + 1)) c - 1‖ ≤ 1 / (N + 2) :=
      (hc ((g : Lev B.toData (n + 1)) - 1) c).trans hs
    have h2 : (Module.finrank ℂ (EuclideanSpace ℂ (P B.toData (n + 1) c)) : ℝ) ≤ N := by
      exact_mod_cast single_le_sum (f := fun c => Module.finrank ℂ
        (EuclideanSpace ℂ (P B.toData (n + 1) c))) (fun _ _ => Nat.zero_le _) (mem_univ c)
    calc _ ≤ ((N : ℝ) + 2) * (1 / (N + 2)) := by gcongr
      _ = 1 := by field_simp
  choose X h1 h2 h3 h4 using fun c => exists_skew_near_one (Unitary.map_mem (ev c) g.2)
    ((LinearMap.det_conj (ev c g).toLinearMap (WithLp.linearEquiv 2 ℂ (P B.toData (n + 1) c → ℂ))).symm.trans (hg' c))
    (hsm c)
  obtain ⟨m1, m2⟩ := mem_tangent_of_trace hU (Y := (X : Lev B.toData (n + 1))) (funext h1) fun c =>
    (LinearMap.trace_conj' (X c).toLinearMap (WithLp.linearEquiv 2 ℂ (P B.toData (n + 1) c → ℂ))).trans (h2 c)
  refine ⟨X, m1, m2, ?_, ?_⟩
  · refine (pi_norm_le_iff_of_nonneg (by positivity)).2 fun c => (h3 c).trans ?_
    exact mul_le_mul_of_nonneg_left (hc ((g : Lev B.toData (n + 1)) - 1) c) two_pos.le
  · refine (pi_norm_le_iff_of_nonneg (by positivity)).2 fun c => (h4 c).trans ?_
    have := hc ((g : Lev B.toData (n + 1)) - 1) c
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) this 2) (by norm_num)

end General

end QOU.PathTower
