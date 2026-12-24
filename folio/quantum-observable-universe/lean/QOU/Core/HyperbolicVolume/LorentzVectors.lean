import QOU.Core.HyperbolicVolume.Coordinates
import QOU.Core.HyperbolicVolume.HoroForm

/-!
# Vectors of the Lorentz model

Coordinates in which the form is `-(x² + p q + y²)`, and two facts about vectors that pair with others
in a prescribed way.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

theorem Bf_add_left (X Y Z : ℝ × ℂ × ℝ) : Bf (X + Y) Z = Bf X Z + Bf Y Z := by
  simp only [Bf, Prod.fst_add, Prod.snd_add, Complex.add_re, Complex.add_im]; ring

/-- The vector with the coordinates `x, p, q, y`; the form is `-(x² + p q + y²)`. -/
noncomputable def vec (x p q y : ℝ) : ℝ × ℂ × ℝ :=
  (x + (q - p) / 2, ⟨(p + q) / 2, y⟩, -x + (q - p) / 2)

theorem Bf_vec (x p q y x' p' q' y' : ℝ) :
    Bf (vec x p q y) (vec x' p' q' y') = -(x * x' + (p * q' + q * p') / 2 + y * y') := by
  simp only [Bf, vec]; ring

theorem eq_zero_of_Bf {Z : ℝ × ℂ × ℝ} (h : ∀ Y, Bf Z Y = 0) : Z = 0 := by
  have h1 := h (0, 0, 1)
  have h2 := h (1, 0, 0)
  have h3 := h (0, 1, 0)
  have h4 := h (0, Complex.I, 0)
  simp only [Bf, Complex.zero_re, Complex.zero_im, Complex.one_re, Complex.one_im, Complex.I_re,
    Complex.I_im] at h1 h2 h3 h4
  refine prod_ext ?_ ?_ ?_ ?_
  · show Z.1 = 0; linarith
  · show Z.2.1.re = 0; linarith
  · show Z.2.1.im = 0; linarith
  · show Z.2.2 = 0; linarith

theorem causal_of_Bf_pos {X M : ℝ × ℂ × ℝ} (hX : 0 ≤ Q X) (hM : Causal M) (h : 0 < Bf X M) :
    Causal X := by
  have hq := hX
  rw [Q_eq] at hq
  have hp : 0 ≤ X.1 * X.2.2 := by nlinarith [sq_nonneg X.2.1.re, sq_nonneg X.2.1.im]
  rcases mul_nonneg_iff.1 hp with h' | h'
  · exact ⟨hX, h'.1, h'.2⟩
  · exfalso
    have hn : Causal ((-1 : ℝ) • X) := ⟨by rw [Q_smul]; linarith, by simpa using h'.1,
      by simpa using h'.2⟩
    have := Bf_nonneg hn hM
    rw [Bf_smul_left] at this
    linarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
