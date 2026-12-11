import Mathlib.Tactic

/-!
# M_tower F14b(2): torsion / chirality of Hecke words, formalised before the numerics

Probe-side Lean for `computations/probes/mtower/f14b2_torsion_probe.py` (bean `qou-5a9z`, register
`briefs/f14b2_torsion_register.md`). Owner rule (2026-12-01, owner-rulings #10604): formalise first.

A Hecke letter `s_g + d` with `d = c·h` is stored as `(c, g)`, so `s_g + d = α σ_g + β σ_g⁻¹` with `β = −c`,
`α = 1 + c`. Every letter in scope has `c ∈ {0, −½, −1}` (`σ`, the midpoint, `σ⁻¹`).

* `mirror` (letterwise `c ↦ −1 − c`, i.e. `α σ + β σ⁻¹ ↦ β σ + α σ⁻¹`) is an involution, commutes with
  concatenation and with the strand shift used for split unions, and fixes the midpoint letter.
* The Hecke writhe `wr W = Σ (α − β) = Σ (1 + 2c)` is additive under concatenation and odd under the mirror.
* For any invariant `J` on words: the chirality `T J W = J W − J (mirror W)` is odd under the mirror and zero
  on mirror-symmetric words; the relative chirality `tRel` is odd, lies in `[−1, 1]`, and is zero when the two
  values agree.
* Under a split union (`W ++ shift m V`), `T` is NOT additive (a multiplicative invariant makes it bilinear);
  the log-chirality `ln (J W / J (mirror W))` IS additive whenever `J` is multiplicative under split union and
  positive (`logChi_split`). The same lemma covers `R̂`-chirality, since `R̂` is multiplicative there too.

The signature is not formalised here; on words with midpoint letters it is undefined (they are not braids).
-/

namespace QOU.MTowerF14b

/-- A Hecke letter: `(c, g)` stands for `s_g + c·h`. -/
abbrev Letter := ℚ × ℕ
abbrev Word := List Letter

def mirrorL (x : Letter) : Letter := (-1 - x.1, x.2)
def mirror (W : Word) : Word := W.map mirrorL
def shift (m : ℕ) (W : Word) : Word := W.map (fun x => (x.1, x.2 + m))

@[simp] theorem mirrorL_mirrorL (x : Letter) : mirrorL (mirrorL x) = x := by
  obtain ⟨c, g⟩ := x
  simp [mirrorL]

@[simp] theorem mirror_mirror (W : Word) : mirror (mirror W) = W := by
  simp [mirror, List.map_map, Function.comp_def]

theorem mirror_append (W V : Word) : mirror (W ++ V) = mirror W ++ mirror V := by
  simp [mirror]

theorem mirror_shift (m : ℕ) (W : Word) : mirror (shift m W) = shift m (mirror W) := by
  simp [mirror, shift, mirrorL, List.map_map, Function.comp_def]

/-- The midpoint letter `s_g − h/2 = ½ σ_g + ½ σ_g⁻¹` is its own mirror. -/
theorem mirrorL_midpoint (g : ℕ) : mirrorL ((-1 / 2 : ℚ), g) = ((-1 / 2 : ℚ), g) := by
  simp [mirrorL]; norm_num

/-- Hecke writhe `Σ (α − β) = Σ (1 + 2c)`; equals the writhe on pure letters `c ∈ {0, −1}`. -/
def wr (W : Word) : ℚ := (W.map (fun x => 1 + 2 * x.1)).sum

theorem wr_append (W V : Word) : wr (W ++ V) = wr W + wr V := by
  simp [wr]

theorem wr_mirror (W : Word) : wr (mirror W) = -wr W := by
  induction W with
  | nil => simp [wr, mirror]
  | cons x W ih =>
    simp only [wr, mirror, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih]; simp [mirrorL]; ring

theorem wr_shift (m : ℕ) (W : Word) : wr (shift m W) = wr W := by
  simp [wr, shift, List.map_map, Function.comp_def]

/-- Chirality of an invariant `J`: `T J W = J W − J (W̄)`. -/
def T (J : Word → ℝ) (W : Word) : ℝ := J W - J (mirror W)

theorem T_mirror (J : Word → ℝ) (W : Word) : T J (mirror W) = -T J W := by
  simp [T]

theorem T_eq_zero_of_amphichiral (J : Word → ℝ) (W : Word) (h : mirror W = W) : T J W = 0 := by
  simp [T, h]

/-- Relative chirality `t = T / (|J W| + |J W̄|)` (zero by convention when both values vanish). -/
noncomputable def tRel (J : Word → ℝ) (W : Word) : ℝ := T J W / (|J W| + |J (mirror W)|)

theorem tRel_mirror (J : Word → ℝ) (W : Word) : tRel J (mirror W) = -tRel J W := by
  simp only [tRel, T_mirror, mirror_mirror, neg_div]
  rw [add_comm]

theorem abs_tRel_le_one (J : Word → ℝ) (W : Word) : |tRel J W| ≤ 1 := by
  unfold tRel T
  rw [abs_div]
  rcases (add_nonneg (abs_nonneg (J W)) (abs_nonneg (J (mirror W)))).eq_or_lt with h | h
  · rw [← h]; simp
  · rw [abs_of_pos h, div_le_one h]
    exact abs_sub _ _

theorem tRel_eq_zero_of_eq (J : Word → ℝ) (W : Word) (h : J W = J (mirror W)) : tRel J W = 0 := by
  simp [tRel, T, h]

/-- `T` is bilinear, not additive, under a multiplicative split union:
`T(W ⊔ V) = J W · T V + T W · J V̄`. -/
theorem T_split (J : Word → ℝ) (m : ℕ)
    (hmul : ∀ W V : Word, J (W ++ shift m V) = J W * J V) (W V : Word) :
    T J (W ++ shift m V) = J W * T J V + T J W * J (mirror V) := by
  simp only [T, mirror_append, mirror_shift, hmul]
  ring

/-- Log-chirality `ln (J W / J W̄)`. -/
noncomputable def logChi (J : Word → ℝ) (W : Word) : ℝ := Real.log (J W / J (mirror W))

theorem logChi_mirror (J : Word → ℝ) (W : Word) : logChi J (mirror W) = -logChi J W := by
  simp only [logChi, mirror_mirror]
  rw [← Real.log_inv, inv_div]

/-- Additivity of the log-chirality under a split union, for a positive invariant that is multiplicative
under split union (the coloured trace `J_k` and `R̂_k` both are). -/
theorem logChi_split (J : Word → ℝ) (m : ℕ) (hpos : ∀ W, 0 < J W)
    (hmul : ∀ W V : Word, J (W ++ shift m V) = J W * J V) (W V : Word) :
    logChi J (W ++ shift m V) = logChi J W + logChi J V := by
  have h1 := hpos W
  have h2 := hpos V
  have h3 := hpos (mirror W)
  have h4 := hpos (mirror V)
  simp only [logChi, mirror_append, mirror_shift, hmul]
  rw [← Real.log_mul (by positivity) (by positivity)]
  congr 1
  field_simp

end QOU.MTowerF14b
