import Mathlib.Tactic
import QOU.StandardModel.OddExteriorAnomalyFreedom
import QOU.StandardModel.HyperchargeScaleNotAnomalyFixed
import QOU.StandardModel.NeutralLineWindingCentreBlind

/-!
# One neutral particle is independent of the other charge conditions

Bean `qou-v42n`. Audit: `docs/audits/2026-12-23-neutral-particle-independence.md`.

The electric charges of one generation follow from the generating object `5 = W ⊕ V` once one
particle is known to be neutral. Earlier files show, one condition at a time, that the anomaly
equations, integrality on colour singlets, and the level-one glue do not supply that particle. This
file treats the conditions together.

Charges are integers, multiplied by six. `w` is the charge of each of the three lines of `W`, and
`a`, `b` are the charges of the two lines of `V`.

## What is proved

* `listed_iff`: the four conditions of `Listed` (isospin step, volume forms, integral colour
  singlets, fractional colour) hold exactly on the family of faithful windings `n`, so the
  complete list of solutions is known.
* `listed_consequences`: on every solution the linear, cubic and mixed anomaly sums vanish, the
  level-one `ℤ/6` glue is isotropic, beta decay conserves charge, and the atom `uud` plus charged
  lepton is neutral.
* `neutral_forms`: on a solution, these are equivalent: a neutral line of `V`; a neutral nucleon;
  a neutral doublet lepton; a non-zero vector of `V` fixed by the charge (a Higgs doublet vacuum);
  the charged singlet `Λ²V` being the conjugate of a doublet lepton; a doublet lepton of unit
  charge.
* `neutral_particle_independent`: some solution has a neutral particle and some solution has none.
* `infinitely_many_without`: every winding `6k + 5` with `k ≥ 0` is a solution without one.

## Scope

Independence is from the conditions named here, not from every sentence of the paper. The empty
wedge `Λ⁰` (the right-handed neutrino) is neutral on every solution and does not help; "neutral
particle" below always means a nucleon or a member of the lepton doublet. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.StandardModel.NeutralParticleIndependence

open QOU.StandardModel.HyperchargeWitt
open QOU.StandardModel.HyperchargeScaleNotAnomalyFixed
open QOU.StandardModel.NeutralLineWindingCentreBlind

/-- The conditions on six times the charges of the lines of `5 = W ⊕ V`, other than a neutral
particle. -/
structure Listed (w a b : ℤ) : Prop where
  /-- The two lines of `V` differ by one unit of charge (weak isospin). -/
  isospin : a - b = 6
  /-- The volume forms of `W` and `V` make the charge of all five lines zero. -/
  volume : 3 * w + a + b = 0
  /-- Colour singlets have integral charge. -/
  integral_a : (6 : ℤ) ∣ a
  /-- Colour singlets have integral charge. -/
  integral_b : (6 : ℤ) ∣ b
  /-- A single colour line has fractional charge. -/
  fractional : ¬ (6 : ℤ) ∣ w

/-- **All solutions.** The listed conditions hold exactly at the faithful windings. -/
theorem listed_iff (w a b : ℤ) :
    Listed w a b ↔ ∃ n, Faithful n ∧ w = sixQW n ∧ a = sixQV 1 n ∧ b = sixQV (-1) n := by
  constructor
  · rintro ⟨hi, hv, ha, hb, hw⟩
    have h2 : w = sixQW (w / 2) := by unfold sixQW; omega
    have ha' : a = sixQV 1 (w / 2) := by unfold sixQV; omega
    have hb' : b = sixQV (-1) (w / 2) := by unfold sixQV; omega
    exact ⟨w / 2, ⟨(V_integral_iff _).mp ⟨ha' ▸ ha, hb' ▸ hb⟩,
      (W_fractional_iff _).mp (h2 ▸ hw)⟩, h2, ha', hb'⟩
  · rintro ⟨n, ⟨hodd, h3⟩, rfl, rfl, rfl⟩
    obtain ⟨ha, hb⟩ := (V_integral_iff n).mpr hodd
    exact ⟨by unfold sixQV; ring, by unfold sixQW sixQV; ring, ha, hb, (W_fractional_iff n).mpr h3⟩

/-- Six times the up quark charge, `W ⊗ V` in `Λ²5`. -/
def up (w a : ℤ) : ℤ := w + a

/-- Six times the down quark charge. -/
def down (w b : ℤ) : ℤ := w + b

/-- Six times the charge of the doublet lepton `Λ³W ⊗ (line of V)`; `k` is the charge of the
line. -/
def lepton (w k : ℤ) : ℤ := 3 * w + k

/-- The charges of the five lines. -/
def lines (w a b : ℤ) (i : Fin 5) : ℤ :=
  if i = 0 then a else if i = 1 then b else w

theorem sum_lines (w a b : ℤ) : ∑ i, lines w a b i = 3 * w + a + b := by
  have h : ∑ i, lines w a b i = a + b + w + w + w := by
    rw [Fin.sum_univ_five]; rfl
  rw [h]; ring

/-- **What holds on every solution.** Linear and cubic anomaly sums over the sixteen states, the
mixed sums with colour and with weak isospin, the level-one glue, beta decay `d → u + e + ν̄`, and
neutrality of the atom made of `uud` and the charged lepton. -/
theorem listed_consequences {w a b : ℤ} (h : Listed w a b) :
    (∑ S ∈ OddExterior.evenSubsets, OddExterior.stateCharge (lines w a b) S = 0) ∧
    (∑ S ∈ OddExterior.evenSubsets, OddExterior.stateCharge (lines w a b) S ^ 3 = 0) ∧
    (up w a + down w b + 2 * w + (2 * w + a + b) = 0) ∧
    (3 * (up w a + down w b) + (lepton w a + lepton w b) = 0) ∧
    (∃ n, w = sixQW n ∧ Isotropic (qf 1) (diagFamily (label n))) ∧
    (down w b = up w a + lepton w b - lepton w a) ∧
    (2 * up w a + down w b + lepton w b = 0) := by
  have hv := h.volume
  have htr : ∑ i, lines w a b i = 0 := by rw [sum_lines]; exact hv
  refine ⟨OddExterior.evenExterior_linear _ htr, OddExterior.evenExterior_cubic _ htr,
    ?_, ?_, ?_, ?_, ?_⟩
  · unfold up down; linear_combination 2 * hv
  · unfold up down lepton; linear_combination 4 * hv
  · obtain ⟨n, ⟨⟨k, hk⟩, h3⟩, hw, -, -⟩ := (listed_iff w a b).mp h
    exact ⟨n, hw, (glue_at_winding_iff n).mpr (by omega)⟩
  · unfold up down lepton; ring
  · unfold up down lepton; linear_combination 2 * hv

/-- A nucleon (`uud` or `udd`) is neutral. -/
def NeutralNucleon (w a b : ℤ) : Prop :=
  2 * up w a + down w b = 0 ∨ up w a + 2 * down w b = 0

/-- A member of the lepton doublet is neutral. -/
def NeutralLepton (w a b : ℤ) : Prop := lepton w a = 0 ∨ lepton w b = 0

/-- The charge fixes a non-zero vector `(x, y)` of `V`: a Higgs doublet vacuum that leaves the
charge unbroken. -/
def ChargedVacuumFixed (a b : ℤ) : Prop := ∃ x y : ℤ, (x ≠ 0 ∨ y ≠ 0) ∧ a * x = 0 ∧ b * y = 0

theorem vacuum_iff (a b : ℤ) : ChargedVacuumFixed a b ↔ (a = 0 ∨ b = 0) := by
  constructor
  · rintro ⟨x, y, hx | hy, h1, h2⟩
    · exact Or.inl ((mul_eq_zero.mp h1).resolve_right hx)
    · exact Or.inr ((mul_eq_zero.mp h2).resolve_right hy)
  · rintro (rfl | rfl)
    · exact ⟨1, 0, Or.inl one_ne_zero, by ring, by ring⟩
    · exact ⟨0, 1, Or.inr one_ne_zero, by ring, by ring⟩

/-- **The equivalent forms of the missing input.** On a solution, each of these is the same
statement as a neutral line of `V`. -/
theorem neutral_forms {w a b : ℤ} (h : Listed w a b) :
    (NeutralNucleon w a b ↔ (a = 0 ∨ b = 0)) ∧
    (NeutralLepton w a b ↔ (a = 0 ∨ b = 0)) ∧
    (ChargedVacuumFixed a b ↔ (a = 0 ∨ b = 0)) ∧
    ((lepton w a + (a + b) = 0 ∨ lepton w b + (a + b) = 0) ↔ (a = 0 ∨ b = 0)) ∧
    ((lepton w a = 6 ∨ lepton w a = -6 ∨ lepton w b = 6 ∨ lepton w b = -6) ↔
      (a = 0 ∨ b = 0)) := by
  obtain ⟨hi, hv, ha, hb, hw⟩ := h
  refine ⟨?_, ?_, vacuum_iff a b, ?_, ?_⟩
  · unfold NeutralNucleon up down; omega
  · unfold NeutralLepton lepton; omega
  · unfold lepton; omega
  · unfold lepton; omega

/-- A solution at winding `n` has a neutral line of `V` exactly when `n = 1` or `n = -1`. -/
theorem listed_at {n : ℤ} (hn : Faithful n) :
    Listed (sixQW n) (sixQV 1 n) (sixQV (-1) n) ∧
      (NeutralNucleon (sixQW n) (sixQV 1 n) (sixQV (-1) n) ↔ (n = 1 ∨ n = -1)) := by
  have h : Listed (sixQW n) (sixQV 1 n) (sixQV (-1) n) :=
    (listed_iff _ _ _).mpr ⟨n, hn, rfl, rfl, rfl⟩
  exact ⟨h, (neutral_forms h).1.trans (neutral_iff n)⟩

/-- **Solutions without a neutral particle.** Every winding `6k + 5`, `k ≥ 0`, is one. -/
theorem infinitely_many_without (k : ℕ) :
    Listed (sixQW (6 * k + 5)) (sixQV 1 (6 * k + 5)) (sixQV (-1) (6 * k + 5)) ∧
      ¬ NeutralNucleon (sixQW (6 * k + 5)) (sixQV 1 (6 * k + 5)) (sixQV (-1) (6 * k + 5)) ∧
      ¬ NeutralLepton (sixQW (6 * k + 5)) (sixQV 1 (6 * k + 5)) (sixQV (-1) (6 * k + 5)) := by
  have hf : Faithful (6 * (k : ℤ) + 5) := ⟨⟨3 * k + 2, by ring⟩, by omega⟩
  obtain ⟨h, hiff⟩ := listed_at hf
  have hno : ¬ NeutralNucleon (sixQW (6 * k + 5)) (sixQV 1 (6 * k + 5))
      (sixQV (-1) (6 * k + 5)) := fun hc => by
    rcases hiff.mp hc with h1 | h1 <;> omega
  exact ⟨h, hno, fun hl => hno ((neutral_forms h).1.mpr ((neutral_forms h).2.1.mp hl))⟩

/-- **Independence.** The listed conditions, and with them everything in `listed_consequences`,
neither prove nor refute that some nucleon or doublet lepton is neutral. -/
theorem neutral_particle_independent :
    (∃ w a b, Listed w a b ∧ NeutralNucleon w a b ∧ NeutralLepton w a b) ∧
      (∃ w a b, Listed w a b ∧ ¬ NeutralNucleon w a b ∧ ¬ NeutralLepton w a b) := by
  refine ⟨?_, ⟨_, _, _, infinitely_many_without 0⟩⟩
  obtain ⟨h, hiff⟩ := listed_at (n := -1) ⟨⟨-1, by norm_num⟩, by omega⟩
  have hN := hiff.mpr (Or.inr rfl)
  exact ⟨_, _, _, h, hN, (neutral_forms h).2.1.mpr ((neutral_forms h).1.mp hN)⟩

/-- **The Gell-Mann–Nishijima coefficient.** With baryon number one third per quark, `Q = T₃ + B/2`
on the quark doublet (up to the overall sign convention) is the statement that a nucleon is
neutral: writing the coefficient `1/2` in that formula supplies the missing input. -/
theorem gell_mann_nishijima_iff {w a b : ℤ} (h : Listed w a b) :
    ((up w a = 4 ∧ down w b = -2) ∨ (up w a = 2 ∧ down w b = -4)) ↔ NeutralNucleon w a b := by
  obtain ⟨hi, hv, -, -, -⟩ := h
  unfold NeutralNucleon up down; omega

end QOU.StandardModel.NeutralParticleIndependence
