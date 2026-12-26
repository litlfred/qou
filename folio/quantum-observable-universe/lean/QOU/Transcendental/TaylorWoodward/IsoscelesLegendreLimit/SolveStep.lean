/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesLegendreLimit.LegStep

set_option autoImplicit false

/-!
# Isosceles symbols with a fixed first label tend to Legendre polynomials: `solve_step`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

variable {ι : Type*} {l : Filter ι}

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

/-- the recurrence solved for the last value -/
theorem solve_step (H : IsoSeq l h n A B F f a b) (j : ℕ) : ∀ᶠ i in l,
    (2 * (Real.sinh ((2 * ((j + 1 : ℕ) : ℝ) + 1) * h i) / h i) *
      (iN (h i) ((2 * ((j + 1 : ℕ) : ℝ) + 1) * h i, isoP (h i) (A i) (B i) (F i)) *
        (isoU (h i) (n i) (j + 1) / isoU (h i) (n i) 0)) -
      (Real.sinh ((2 * ((j + 1 : ℕ) : ℝ) + 1) * h i) / h i - Real.sinh (h i) / h i) *
        (iG ((2 * ((j + 1 : ℕ) : ℝ) + 1 - 1) * h i, isoP (h i) (A i) (B i) (F i)) *
          (isoU (h i) (n i) j / isoU (h i) (n i) 0))) /
      ((Real.sinh ((2 * ((j + 1 : ℕ) : ℝ) + 1) * h i) / h i + Real.sinh (h i) / h i) *
        iG ((2 * ((j + 1 : ℕ) : ℝ) + 1 + 1) * h i, isoP (h i) (A i) (B i) (F i))) =
    isoU (h i) (n i) (j + 2) / isoU (h i) (n i) 0 := by
  have dm := H.mem_dom
  have big := (tendsto_label H.pos H.lim H.ha H.a0 (j + 2)).and (tendsto_label H.pos H.lim H.hb H.b0 (j + 2))
  filter_upwards [big, H.ne_zero, (H.tendsto_pt (2 * ((j + 1 : ℕ) : ℝ) + 1 + 1)).eventually (isOpen_isoDom.mem_nhds dm)]
    with i ⟨b1, b2⟩ hi hd
  have q := iso_rec (H.pos i) (H.iso i) (H.symm i) (H.even i) b1 b2
  have hp := H.pos i
  unfold IRec at q
  have e1 : shift (pt (h i) (isoP (h i) (A i) (B i) (F i)) (j + 1)) (h i) =
      ((2 * ((j + 1 : ℕ) : ℝ) + 1 + 1) * h i, isoP (h i) (A i) (B i) (F i)) := by
    simp only [shift, pt, Prod.mk.injEq, and_true]; ring
  have e2 : shift (pt (h i) (isoP (h i) (A i) (B i) (F i)) (j + 1)) (-h i) =
      ((2 * ((j + 1 : ℕ) : ℝ) + 1 - 1) * h i, isoP (h i) (A i) (B i) (F i)) := by
    simp only [shift, pt, Prod.mk.injEq, and_true]; ring
  rw [e1, e2] at q
  unfold pt at q
  dsimp only at q
  have gp := iG_pos hd
  have sp : 0 < Real.sinh ((2 * ((j + 1 : ℕ) : ℝ) + 1) * h i) + Real.sinh (h i) :=
    add_pos (Real.sinh_pos_iff.2 (by positivity)) (Real.sinh_pos_iff.2 hp)
  show _ = isoU (h i) (n i) (j + 2) / isoU (h i) (n i) 0
  rw [show Real.sinh ((2 * ((j + 1 : ℕ) : ℝ) + 1) * h i) / h i + Real.sinh (h i) / h i =
    (Real.sinh ((2 * ((j + 1 : ℕ) : ℝ) + 1) * h i) + Real.sinh (h i)) / h i by rw [add_div],
    div_eq_div_iff (mul_pos (div_pos sp hp) gp).ne' hi]
  generalize iG ((2 * ((j + 1 : ℕ) : ℝ) + 1 + 1) * h i, isoP (h i) (A i) (B i) (F i)) = G₁ at *
  generalize iG ((2 * ((j + 1 : ℕ) : ℝ) + 1 - 1) * h i, isoP (h i) (A i) (B i) (F i)) = G₂ at *
  field_simp
  linear_combination -q

end IsoSeq

end

end QOU.TaylorWoodward
