import Mathlib.Tactic

/-!
# Anomaly freedom cannot fix the hypercharge scale; the neutral line as the least faithful glue

Named choice N42 (electric charge vanishes on one line of `V`; equivalently `6 y_Q = ±1`, and the
diagonal `ℤ/6` glue is isotropic at level one), milestone `qou-nt00`, bean `qou-v42n`.
Audit: `docs/audits/2026-12-07-n-table-colour-flavour.md`.

## 1. Scope-(a) negative: no perturbative anomaly condition sees the scale

The four perturbative anomaly conditions on one generation (`QOU.StandardModel.
AnomalyFreeHypercharge`, restated locally so the file is self-contained) are homogeneous in the
five charges. `anomalyFree_smul` / `anomalyFree_smul_iff`: rescaling every charge by `s` (by a
unit `s`) preserves anomaly freedom. `neutral_lepton_not_scale_invariant`: over `ℚ` the solution
at `y_Q = 1/6` has a neutral lepton and its double, still anomaly-free, does not. So no argument
built from the perturbative anomaly conditions alone derives N42 (Geng–Marshak 1989,
Minahan–Ramond–Warner 1990 already state that anomaly freedom fixes the ratios only).

## 2. Reading: the neutral line is the least faithful integral glue

On `5 = W ⊕ V` take the primitive integral hypercharge `Y' = (2,2,2,-3,-3)` (the generator of the
centre of `S(U(3) × U(2))`) and the charge `Q_n = T₃ + (n/6) Y'`, `n ∈ ℤ`. Writing `6 Q_n`:

* on the two lines of `V`: `3 t - 3 n`, `t = ±1`; on `W`: `2 n`.
* `V_integral_iff`: `Q_n` is integral on both lines of `V` (colour singlets) iff `n` is odd;
* `W_fractional_iff`: `Q_n` is non-integral on `W` (the `ℤ/3` of colour is glued, not split off)
  iff `3 ∤ n`;
* `neutral_iff`: `Q_n` vanishes on a line of `V` iff `n = ± 1`;
* `neutral_iff_least`: among `n` with both properties (`n` prime to `6`), the neutral line holds
  exactly for the least `|n|`.

So N42 is equivalent to "the hypercharge circle is glued with the least faithful winding", the
arithmetic content of the level-one `ℤ/6` glue (`HyperchargeWittClass.glue_iff`). The
counterexample of bean `qou-v42n` (`y_V = 3/2`, integral singlets without a neutral line) is
`n = 3`, which is excluded by `W_fractional_iff`; `n = 5` is the first faithful glue without a
neutral line, so minimality is the remaining input. Integer arithmetic; no measured value.
-/

set_option autoImplicit false

namespace QOU.StandardModel.HyperchargeScaleNotAnomalyFixed

section Scale

variable {K : Type*} [CommRing K]

/-- Five abelian charges on one generation `(Q, u^c, d^c, L, e^c)`. -/
structure Charges (K : Type*) where
  yQ : K
  yu : K
  yd : K
  yL : K
  ye : K

/-- The four perturbative anomaly conditions (`SU(3)²U(1)`, `SU(2)²U(1)`, gravitational, cubic). -/
def AnomalyFree (c : Charges K) : Prop :=
  2 * c.yQ + c.yu + c.yd = 0 ∧ 3 * c.yQ + c.yL = 0 ∧
    6 * c.yQ + 3 * c.yu + 3 * c.yd + 2 * c.yL + c.ye = 0 ∧
      6 * c.yQ ^ 3 + 3 * c.yu ^ 3 + 3 * c.yd ^ 3 + 2 * c.yL ^ 3 + c.ye ^ 3 = 0

/-- Rescale every charge by `s`. -/
def scale (s : K) (c : Charges K) : Charges K :=
  ⟨s * c.yQ, s * c.yu, s * c.yd, s * c.yL, s * c.ye⟩

theorem anomalyFree_smul (s : K) (c : Charges K) (h : AnomalyFree c) :
    AnomalyFree (scale s c) := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [scale]
  · linear_combination s * h1
  · linear_combination s * h2
  · linear_combination s * h3
  · linear_combination s ^ 3 * h4

theorem anomalyFree_smul_iff (s : Kˣ) (c : Charges K) :
    AnomalyFree (scale (s : K) c) ↔ AnomalyFree c := by
  refine ⟨fun h => ?_, anomalyFree_smul _ c⟩
  have := anomalyFree_smul ((s⁻¹ : Kˣ) : K) _ h
  have hc : scale ((s⁻¹ : Kˣ) : K) (scale (s : K) c) = c := by
    cases c; simp only [scale, ← mul_assoc, Units.inv_mul, one_mul]
  rwa [hc] at this

/-- The lepton doublet `L` has a member of zero charge `T₃ + Y`, `T₃ = ±1/2`. -/
def NeutralLepton (c : Charges ℚ) : Prop := c.yL = 1 / 2 ∨ c.yL = -1 / 2

/-- The chiral solution at `y_Q = 1/6`. -/
def sm : Charges ℚ := ⟨1 / 6, -2 / 3, 1 / 3, -1 / 2, 1⟩

/-- **Anomaly freedom does not fix the scale.** `sm` is anomaly-free with a neutral lepton; its
double is anomaly-free without one. -/
theorem neutral_lepton_not_scale_invariant :
    AnomalyFree sm ∧ NeutralLepton sm ∧ AnomalyFree (scale 2 sm) ∧ ¬ NeutralLepton (scale 2 sm) := by
  refine ⟨?_, ?_, anomalyFree_smul 2 sm ?_, ?_⟩
  · refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [sm]
  · right; norm_num [sm]
  · refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [sm]
  · simp only [NeutralLepton, scale, sm]; norm_num

end Scale

section Glue

/-- `6 Q_n` on the line of `V` with `T₃ = t/2`. -/
def sixQV (t n : ℤ) : ℤ := 3 * t - 3 * n

/-- `6 Q_n` on `W`. -/
def sixQW (n : ℤ) : ℤ := 2 * n

theorem V_integral_iff (n : ℤ) :
    ((6 : ℤ) ∣ sixQV 1 n ∧ (6 : ℤ) ∣ sixQV (-1) n) ↔ Odd n := by
  unfold sixQV
  constructor
  · rintro ⟨⟨k, hk⟩, -⟩
    exact ⟨-k, by omega⟩
  · rintro ⟨k, rfl⟩
    exact ⟨⟨-k, by ring⟩, ⟨-k - 1, by ring⟩⟩

theorem W_fractional_iff (n : ℤ) : ¬ (6 : ℤ) ∣ sixQW n ↔ ¬ (3 : ℤ) ∣ n := by
  unfold sixQW
  constructor
  · intro h ⟨k, hk⟩; exact h ⟨k, by rw [hk]; ring⟩
  · intro h ⟨k, hk⟩; exact h ⟨k, by omega⟩

theorem neutral_iff (n : ℤ) : (sixQV 1 n = 0 ∨ sixQV (-1) n = 0) ↔ (n = 1 ∨ n = -1) := by
  unfold sixQV; omega

/-- Faithful integral glue: `n` odd and prime to `3`. -/
def Faithful (n : ℤ) : Prop := Odd n ∧ ¬ (3 : ℤ) ∣ n

/-- **The neutral line is the least faithful glue.** For faithful `n`, `Q_n` has a neutral line of
`V` iff `|n|` is least among faithful windings. -/
theorem neutral_iff_least (n : ℤ) (hn : Faithful n) :
    (sixQV 1 n = 0 ∨ sixQV (-1) n = 0) ↔ ∀ m : ℤ, Faithful m → n.natAbs ≤ m.natAbs := by
  rw [neutral_iff]
  constructor
  · rintro (rfl | rfl) m ⟨⟨k, hk⟩, -⟩ <;> omega
  · intro h
    have h1 := h 1 ⟨⟨0, by norm_num⟩, by norm_num⟩
    obtain ⟨⟨k, hk⟩, -⟩ := hn
    have h1' : n.natAbs ≤ 1 := by simpa using h1
    omega

/-- `n = 3` (bean `qou-v42n`'s `y_V = 3/2`) is integral on `V` but not faithful; `n = 5` is
faithful without a neutral line. -/
theorem three_not_faithful_five_not_neutral :
    ¬ Faithful 3 ∧ Faithful 5 ∧ ¬ (sixQV 1 5 = 0 ∨ sixQV (-1) 5 = 0) := by
  refine ⟨fun h => h.2 ⟨1, by norm_num⟩, ⟨⟨2, by norm_num⟩, by omega⟩, ?_⟩
  unfold sixQV; omega

end Glue

end QOU.StandardModel.HyperchargeScaleNotAnomalyFixed
