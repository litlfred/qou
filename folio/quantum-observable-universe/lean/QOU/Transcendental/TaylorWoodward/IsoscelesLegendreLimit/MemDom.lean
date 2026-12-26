/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesRecurrence
import QOU.Transcendental.TaylorWoodward.LaplaceHeine

set_option autoImplicit false

/-!
# Isosceles symbols with a fixed first label tend to Legendre polynomials
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

variable {ι : Type*} {l : Filter ι}

/-- labels with isosceles faces whose lengths converge to those of a nondegenerate triangle `f, a, b` -/
structure IsoSeq (l : Filter ι) (h : ι → ℝ) (n : ι → Fin 4 → Fin 4 → ℕ) (A B F : ι → ℕ) (f a b : ℝ) : Prop where
  pos : ∀ i, 0 < h i
  lim : Tendsto h l (𝓝 0)
  iso : ∀ i, Iso (n i) (A i) (B i) (F i)
  symm : ∀ i a b, n i a b = n i b a
  even : ∀ i, Even (A i + F i + B i)
  hf : Tendsto (fun i => len (h i) (F i)) l (𝓝 f)
  ha : Tendsto (fun i => len (h i) (A i)) l (𝓝 a)
  hb : Tendsto (fun i => len (h i) (B i)) l (𝓝 b)
  f0 : 0 < f
  a0 : 0 < a
  b0 : 0 < b
  t1 : a < b + f
  t2 : b < a + f
  t3 : f < a + b

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

/-- a flat isosceles tetrahedron is in the domain -/
theorem mem_dom (H : IsoSeq l h n A B F f a b) : ((0, (f, a, b)) : IsoSpace) ∈ isoDom := by
  have sa := Real.sinh_pos_iff.2 H.a0
  have sb := Real.sinh_pos_iff.2 H.b0
  have e : iD ((0, (f, a, b)) : IsoSpace) = (2 * (Real.sinh a * Real.sinh b)) ^ 2 := by
    unfold iD
    dsimp only
    rw [Real.cosh_zero, Real.cosh_sq a, Real.cosh_sq b]; ring
  have p : 0 < Real.sinh a * Real.sinh b := mul_pos sa sb
  have c1 : Real.cosh f < Real.cosh (a + b) := by
    rw [Real.cosh_lt_cosh, abs_of_pos H.f0, abs_of_pos (add_pos H.a0 H.b0)]; exact H.t3
  have c2 : Real.cosh (a - b) < Real.cosh f := by
    rw [Real.cosh_lt_cosh, abs_of_pos H.f0, abs_lt]; constructor <;> linarith [H.t1, H.t2]
  rw [Real.cosh_add] at c1
  rw [Real.cosh_sub] at c2
  refine ⟨by rw [e]; positivity, ?_⟩
  rw [e, sq_lt_sq, abs_of_pos (show 0 < 2 * (Real.sinh a * Real.sinh b) by linarith)]
  unfold iN
  dsimp only
  rw [Real.cosh_zero, abs_lt]
  constructor <;> linarith

end IsoSeq

end

end QOU.TaylorWoodward
