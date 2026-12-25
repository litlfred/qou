/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesAsymptotics.IGZero

set_option autoImplicit false

/-!
# The asymptotics of the symbols of isosceles tetrahedra: `tendsto_first`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

variable {ι : Type*} {l : Filter ι}

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

/-- the sign -/
def sgn (A B F : ι → ℕ) (i : ι) : ℝ := (-1) ^ ((A i + F i + B i) / 2)

theorem tendsto_first (H : IsoSeq l h n A B F f a b) :
    Tendsto (fun i => sgn A B F i * isoU (h i) (n i) 0 / h i) l (𝓝 (√(Real.sinh a * Real.sinh b))⁻¹) := by
  have T := ((triangle H.pos H.lim H.ha H.hb H.hf H.t1).and (triangle H.pos H.lim H.hb H.ha H.hf H.t2)).and
    (triangle H.pos H.lim H.hf H.ha H.hb H.t3)
  have sa := Real.sinh_pos_iff.2 H.a0
  have sb := Real.sinh_pos_iff.2 H.b0
  have k : ∀ {u : ι → ℝ} {z : ℝ}, Tendsto u l (𝓝 z) → Tendsto (fun i => Real.sinh (u i)) l (𝓝 (Real.sinh z)) :=
    fun t => (Real.continuous_sinh.tendsto _).comp t
  have S : Tendsto (fun i => Real.sinh (h i) / h i) l (𝓝 1) := by simpa using tendsto_sinh_div H.pos H.lim 1
  have q := S.mul (((k H.ha).mul (k H.hb)).sqrt.inv₀ (Real.sqrt_pos.2 (mul_pos sa sb)).ne')
  rw [one_mul] at q
  refine q.congr' ?_
  filter_upwards [T] with i ⟨⟨t1, t2⟩, t3⟩
  rw [iso_zero (H.pos i) (H.iso i) (H.even i) (by omega) (by omega) (by omega)]
  have : sgn A B F i * sgn A B F i = 1 := by rw [sgn, ← mul_pow]; norm_num
  rw [show (-1 : ℝ) ^ ((A i + F i + B i) / 2) = sgn A B F i from rfl]
  linear_combination (-(Real.sinh (h i) / h i *
    (√(Real.sinh (len (h i) (A i)) * Real.sinh (len (h i) (B i))))⁻¹)) * this

end IsoSeq

end

end QOU.TaylorWoodward
