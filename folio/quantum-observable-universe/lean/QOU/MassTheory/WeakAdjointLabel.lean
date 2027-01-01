import QOU.MassTheory.LabelledMassTrace
import QOU.Observations.LeptonTwoColourTorus

/-!
# QOU.MassTheory.WeakAdjointLabel

The weak label `V ⊗ V*` of the `W`/`Z` boson strands in the labelled mass trace
(`def:labelled-mass-trace`, named choice N30), and the separation it gives of `W` from `μ` and
of `Z` from `τ` (bean `qou-wp3y`).

**The label.** For `U_q(sl₂)`, `V* ≅ V`, and Clebsch–Gordan gives `V ⊗ V* ≅ V₂ ⊕ V₀`. A strand
coloured by `V ⊗ V*` is its blackboard 2-cable, and the Reshetikhin–Turaev trace is additive in
each component's colour, so a `V ⊗ V*`-coloured link evaluates as the sum over the summands
`V₂, V₀` of each component (`weakColours .adjointCable = [2, 0]`).

**The words.** `W = σ₁⁴` and `Z = σ₁⁶` are 2-strand words with boson labels; `μ = σ₁⁴σ₂⁻¹` and
`τ = σ₁⁶σ₂⁻¹` are 3-strand words with lepton labels `V`. Both pairs close to the same links,
`T(2,4)` and `T(2,6)`, so the unlabelled mass of `def:mass-identity` cannot separate them
(`MesonElectronSeparatingInvariants`). With the labels, `W` and `Z` are `T(2,2k)` with both
components coloured `V ⊗ V*`, while `μ` and `τ` are `T(2,2k)` coloured `V, V` (the Markov
destabilisation of the 3-strand lepton words keeps the label `V`; checked in sympy, not in Lean,
as in `LeptonTwoColourTorus`). The two-colour trace of `T(2,2k)` is the Rosso–Jones formula,
cited there and not reproved.

**The separator.** The `h²` coefficient of `log(J/U)` (`J` the framed trace, `U` the unlink value,
`q = e^h` read formally) is the second cumulant difference. It is unchanged by any monomial
normalisation `q^m J` (that moves only the `h¹` term) and by dividing by the unlink value. This
file proves, for every `k`:

* `boson_kappa_one`: the boson multiset has no `h¹` term, and `boson_count`: it has `16` terms;
* `boson_kappa_two`: the `V ⊗ V*` value is `6 k²`, and `lepton_kappa_two`: the `V` value is
  `3 k²/2`; so the boson reads as a lepton of linking number `2k` (`boson_reads_double_lk`);
* `W_ne_mu`, `Z_ne_tau` (`k = 2, 3`), and `boson_ne_lepton` for every `k ≥ 1`.

Everything is over `ℚ`; no measured value and no `exp` enter.
Ledger: `docs/audits/2026-12-04-mass-tower-unknowns-ledger.md` (meson/electron, option (e)).
**Ground ring**: `ℚ`.
-/

namespace QOU.MassTheory.WeakAdjointLabel

open QOU.Observations.LeptonTwoColourTorus
open QOU.MassTheory.LabelledMassTrace

/-- The `sl₂` summands (doubled spins) of a weak label: `V ↦ V₁`, `V ⊗ V* ↦ V₂ ⊕ V₀`. -/
def weakColours : WeakLabel → List ℕ
  | .fund => [1]
  | .flavour => [1]
  | .adjointCable => [2, 0]

theorem boson_weak_colours : weakColours boson.weak = [2, 0] := rfl
theorem lepton_weak_colours : weakColours lepton.weak = [1] := rfl

/-- Power sums of the exponent multiset of `T(2,2k)` with both components coloured
`V ⊗ V* = V₂ ⊕ V₀`: the four summand pairs `(V₂,V₂)`, `(V₂,V₀)` twice, `(V₀,V₀)`.
In the conventions of `LeptonTwoColourTorus`, colours `(a, b) = (b + d, b)`. -/
def SX (r k : ℕ) : ℚ := S r 2 0 k + 2 * S r 0 2 k + S r 0 0 k

/-- The unlink multiset for the same colouring. -/
def UX (r : ℕ) : ℚ := U r 2 0 + 2 * U r 0 2 + U r 0 0

/-- The boson trace has `dim (V ⊗ V*)² = 16` terms. -/
theorem boson_count (k : ℕ) : SX 0 k = 16 := by
  simp only [SX, S_zero]; norm_num

/-- No `h¹` term, for the boson colouring as for the lepton one. -/
theorem boson_kappa_one (k : ℕ) : SX 1 k = UX 1 := by
  simp only [SX, UX, S_one, U_one]

/-- A summand pair with a trivial colour carries no `h²` term. -/
theorem trivial_colour_kappa_two (d k : ℕ) : S 2 0 d k - U 2 0 d = 0 := by
  have h := kappa_two 0 d k
  have h0 : S 0 0 d k ≠ 0 := by rw [S_zero]; positivity
  simp only [cas, Nat.cast_zero, zero_mul, mul_zero, zero_div] at h
  rcases div_eq_zero_iff.mp h with h1 | h1
  · rcases div_eq_zero_iff.mp h1 with h2 | h2
    · exact h2
    · exact absurd h2 h0
  · norm_num at h1

/-- **The boson's `h²` coefficient is `6 k²`.** -/
theorem boson_kappa_two (k : ℕ) : (SX 2 k - UX 2) / SX 0 k / 2 = 6 * (k : ℚ) ^ 2 := by
  have h22 := kappa_two 2 0 k
  have h0 : S 0 2 0 k ≠ 0 := by rw [S_zero]; positivity
  have e : SX 2 k - UX 2 = S 2 2 0 k - U 2 2 0 := by
    have a := trivial_colour_kappa_two 2 k
    have b := trivial_colour_kappa_two 0 k
    simp only [SX, UX]; linarith
  rw [e, boson_count]
  rw [div_div, div_eq_iff (mul_ne_zero h0 two_ne_zero)] at h22
  rw [h22, S_zero]; simp only [cas]; push_cast; ring

/-- **The lepton's `h²` coefficient is `3 k²/2`** (`kappa_two` at `a = b = 1`). -/
theorem lepton_kappa_two (k : ℕ) : (S 2 1 0 k - U 2 1 0) / S 0 1 0 k / 2 = 3 * (k : ℚ) ^ 2 / 2 := by
  rw [kappa_two]; simp only [cas]; push_cast; ring

/-- The boson on `T(2,2k)` has the `h²` coefficient of a lepton of linking number `2k`. -/
theorem boson_reads_double_lk (k : ℕ) :
    (SX 2 k - UX 2) / SX 0 k / 2 = (S 2 1 0 (2 * k) - U 2 1 0) / S 0 1 0 (2 * k) / 2 := by
  rw [boson_kappa_two, lepton_kappa_two]; push_cast; ring

/-- **The labelled trace separates every boson word from its lepton partner** (`k ≥ 1`). -/
theorem boson_ne_lepton (k : ℕ) (hk : 1 ≤ k) :
    (SX 2 k - UX 2) / SX 0 k / 2 ≠ (S 2 1 0 k - U 2 1 0) / S 0 1 0 k / 2 := by
  rw [boson_kappa_two, lepton_kappa_two]
  have : (0 : ℚ) < (k : ℚ) ^ 2 := by positivity
  intro h; linarith

/-- `W = σ₁⁴` (boson labels) and `μ = σ₁⁴σ₂⁻¹` (lepton labels), both closing to `T(2,4)`:
`h²` coefficients `24` and `6`. -/
theorem W_ne_mu :
    (SX 2 2 - UX 2) / SX 0 2 / 2 = 24 ∧ (S 2 1 0 2 - U 2 1 0) / S 0 1 0 2 / 2 = 6 := by
  constructor
  · rw [boson_kappa_two]; norm_num
  · rw [lepton_kappa_two]; norm_num

/-- `Z = σ₁⁶` and `τ = σ₁⁶σ₂⁻¹`, both closing to `T(2,6)`: `h²` coefficients `54` and `27/2`. -/
theorem Z_ne_tau :
    (SX 2 3 - UX 2) / SX 0 3 / 2 = 54 ∧ (S 2 1 0 3 - U 2 1 0) / S 0 1 0 3 / 2 = 27 / 2 := by
  constructor
  · rw [boson_kappa_two]; norm_num
  · rw [lepton_kappa_two]; norm_num

end QOU.MassTheory.WeakAdjointLabel
