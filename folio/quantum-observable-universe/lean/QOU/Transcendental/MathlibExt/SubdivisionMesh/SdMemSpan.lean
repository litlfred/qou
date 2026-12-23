import QOU.Transcendental.MathlibExt.SubdivisionMesh.CentreSub

/-!
# SubdivisionMesh: `sd_mem_span`

* `sd_mem_span`

Archimedean step: T3 `sd_mem_span`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace TopCat

variable {k : Type u} [Ring k] {m n l : ℕ}

theorem sd_mem_span (v : Fin (m + 1) → simplex.{u} n) (δ : ℝ)
    (h : ∀ a b i, coord (v a) i - coord (v b) i ≤ δ) :
    SSet.indiscrete.sd k (centre n) m (SSet.single v) ∈ Submodule.span k
      (SSet.single '' {w : Fin (m + 1) → simplex.{u} n | Fine v (m / (m + 1) * δ) w}) := by
  have hδ : 0 ≤ δ := by simpa using h 0 0 0
  induction m generalizing δ with
  | zero =>
    refine Submodule.subset_span ⟨v, ⟨fun a b i => ?_, fun a i c => ⟨fun h => h a, fun h => h a⟩⟩, rfl⟩
    rw [Subsingleton.elim (α := Fin 1) a b, sub_self]; simp
  | succ m ih =>
    rw [SSet.indiscrete.sd_single, SSet.chains_d_single, map_sum, map_sum]
    refine Submodule.sum_mem _ fun p _ => ?_
    rw [map_zsmul, map_zsmul]
    refine zsmul_mem ?_ _
    have hf := ih (v ∘ p.succAbove) δ (fun a b i => h _ _ i) hδ
    have := Submodule.mem_map_of_mem (f := (SSet.indiscrete.cone (centre n (m + 1) v)).h k m) hf
    rw [Submodule.map_span] at this
    refine Submodule.span_mono ?_ this
    rintro _ ⟨_, ⟨w, hw, rfl⟩, rfl⟩
    refine ⟨_, ⟨?_, ?_⟩, (SSet.Cone.h_single _ _).symm⟩
    · have hc := centre_sub v h
      have mono : (m : ℝ) / (m + 1) * δ ≤ ((m + 1 : ℕ) : ℝ) / ((m + 1 : ℕ) + 1) * δ := by
        refine mul_le_mul_of_nonneg_right ?_ hδ
        push_cast
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        nlinarith
      intro a b i
      induction a using Fin.cases with
      | zero =>
        induction b using Fin.cases with
        | zero => exact (sub_self _).trans_le (by positivity)
        | succ b =>
          have := ((hw.2 b i (coord (centre n (m + 1) v) i - ((m + 1 : ℕ) : ℝ) /
            ((m + 1 : ℕ) + 1) * δ)).2 fun j => by
              have := (hc (p.succAbove j) i).2
              change _ ≤ coord (v (p.succAbove j)) i
              linarith)
          change coord (centre n (m + 1) v) i - coord (w b) i ≤ _
          linarith
      | succ a =>
        induction b using Fin.cases with
        | zero =>
          have := ((hw.2 a i (coord (centre n (m + 1) v) i + ((m + 1 : ℕ) : ℝ) /
            ((m + 1 : ℕ) + 1) * δ)).1 fun j => by
              have := (hc (p.succAbove j) i).1
              change coord (v (p.succAbove j)) i ≤ _
              linarith)
          change coord (w a) i - coord (centre n (m + 1) v) i ≤ _
          linarith
        | succ b => exact (hw.1 a b i).trans mono
    · intro a i c
      induction a using Fin.cases with
      | zero =>
        change (_ → coord (centre n (m + 1) v) i ≤ c) ∧ (_ → c ≤ coord (centre n (m + 1) v) i)
        rw [centre, coord_comb]
        exact ⟨sum_coord_mul_le _ _ _, le_sum_coord_mul _ _ _⟩
      | succ a => exact ⟨fun h => (hw.2 a i c).1 fun j => h _, fun h => (hw.2 a i c).2 fun j => h _⟩

end TopCat
