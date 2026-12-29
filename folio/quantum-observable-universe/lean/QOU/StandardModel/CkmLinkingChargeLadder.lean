import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic
import QOU.StandardModel.CkmCyclicSelectionRuleTexture
import QOU.StandardModel.EvenLeptonLadderS5Equivariance

/-!
# The coupling line of the CKM texture is the rung that fails the `S₅` test

Thread "Derive CKM and PMNS mixing" (stability epic, sibling S5, epic bean `qou-m9km`,
2026-12-18). Attack on bean `qou-juqp` (`conj:ckm-three-plus-one-lines`), built on the
even-ladder `S₅` test of `EvenLeptonLadderS5Equivariance` (PR #11313) and on the `C₅`
selection-rule texture of `CkmCyclicSelectionRuleTexture` (PR #15461).

## The question

`conj:ckm-three-plus-one-lines` says that three of the four non-trivial `C₅` lines of
`H^{1,0}(Bring)` carry the three generations, and the fourth is the coupling line. The
dossier (`docs/audits/2026-12-18-sm-conditional-ckm.md`, R6, R10) proves that no symmetry
of Bring's curve marks the fourth line: `N_{S₅}(C₅)/C₅ ≅ (ℤ/5)ˣ` permutes the four lines
simply transitively. It also labels "generation 2" as the middle of the selection path by
convention. Two things are therefore open: which line is the coupling line, and which
generation sits in the middle.

## What this file proves

1. **Ladder = character group (standard arithmetic).** On the even lepton ladder
   `T(2,2k)` the genus bound admits `k = 1, …, 5` (`genus_bound_admits`). A non-trivial
   homomorphism `k ↦ u·k` from linking numbers to `ℤ/5 = Ĉ₅` sends these five rungs
   bijectively onto the five characters of `C₅`: the rungs `k = 1, …, 4` onto the four
   non-trivial characters (the four lines of `H^{1,0}`), and `k = 5` onto the trivial
   character, which has no line in `H^{1,0}` (`Bring/C₅ ≅ ℙ¹`).
   (`ladder_rungs_hit_every_line`, `ladder_rung_five_trivial`.)
2. **Reduction (conditional on one named bridge).** `LinkingChargeBridge`: the `C₅` charge
   of a rung is additive in its linking number and not identically zero. With the existing
   `EquivariantGenerationBridge` (the `S₅` test, which passes exactly `k = 1, 2, 3`):
   * `ThreePlusOneLinesPremise` holds, with the coupling line equal to the rung `k = 4`,
     the one that has a line but fails the `S₅` test (`T(2,8)`, no element of order 8 in
     `S₅`) — `linking_charge_gives_three_plus_one`;
   * the middle of the selection path is generation 2, so the zero of the texture is the
     generation 1–3 entry (`w₁₃ = z₁₃ = 0`), now derived rather than chosen by label —
     `linking_charge_middle_is_generation_two`, `linking_charge_gives_texture`.
3. **The bridge is no stronger than the premise it replaces (standard).** Every
   `ThreePlusOneLinesPremise` configuration with the middle labelled generation 2 is a
   linking-charge ladder `(u, 2u, 3u)` with `u = -d`, up to reversing the two ends
   (`three_plus_one_middle_is_ladder`). So the bridge adds nothing beyond the premise
   except the order of the two ends; what it buys is a reason for the coupling line.
4. **The `S₄` grading of the PMNS drain marks no `C₅` line (standard).** The `S₄`-singlet of
   `V_std = {x ∈ R⁵ | Σ xᵢ = 0}`, `5e₀ − (1,…,1)`, is the sum of the four `C₅` eigenvectors
   with coefficient 1 each (`s4_singlet_is_sum_of_c5_lines`): the two bases are mutually
   unbiased (discrete Fourier transform on `ℤ/5`). So the point stabiliser `S₄` cannot supply
   the mark either, which answers decision 1 of the CKM dossier: the two gradings are not
   just different, they are as far apart as possible.

## Tier

Items 1, 3 and 4 are tier *standard* (true of any `C₅`, any `ℤ/5`). Item 2 is *conditional*
on `LinkingChargeBridge` (zero instances) and `EquivariantGenerationBridge` (zero instances).
No measured value enters any statement; there is no probe and nothing is scored.

Ring-first: `ZMod 5` and an arbitrary `CommRing`; no `ℝ`, no `ℂ`, no `Field`, no proof holes.
-/

set_option autoImplicit false

namespace QOU.StandardModel.CkmLinkingChargeLadder

open QOU.StandardModel.CkmCyclicSelectionRuleTexture
open QOU.StandardModel.EvenLeptonLadderS5Equivariance
open QOU.StandardModel.ComplexSkewCayleyJarlskog
open Equiv

/-! ## §1. The genus-bounded ladder is the character group of `C₅` -/

/-- The `C₅` charge of the rung with linking number `k`, for the homomorphism `1 ↦ u`. -/
def ladderCharge (u : ZMod 5) (k : ℕ) : ZMod 5 := u * (k : ZMod 5)

/-- Rung `k = 5` (`T(2,10)`, genus 4, the last rung the genus bound admits) has the trivial
character, for every `u`. The trivial character has no line in `H^{1,0}(Bring)`. -/
theorem ladder_rung_five_trivial (u : ZMod 5) : ladderCharge u 5 = 0 := by
  unfold ladderCharge; decide +revert

/-- For `u ≠ 0` the rungs `k = 1, 2, 3, 4` carry four distinct non-zero charges. -/
theorem ladder_rungs_distinct_nonzero :
    ∀ u : ZMod 5, u ≠ 0 →
      ladderCharge u 1 ≠ 0 ∧ ladderCharge u 2 ≠ 0 ∧ ladderCharge u 3 ≠ 0 ∧
      ladderCharge u 4 ≠ 0 ∧
      ladderCharge u 1 ≠ ladderCharge u 2 ∧ ladderCharge u 1 ≠ ladderCharge u 3 ∧
      ladderCharge u 1 ≠ ladderCharge u 4 ∧ ladderCharge u 2 ≠ ladderCharge u 3 ∧
      ladderCharge u 2 ≠ ladderCharge u 4 ∧ ladderCharge u 3 ≠ ladderCharge u 4 := by
  unfold ladderCharge; decide

/-- For `u ≠ 0` every non-zero charge (every line of `H^{1,0}`) is the charge of exactly one
rung among `k = 1, 2, 3, 4`. -/
theorem ladder_rungs_hit_every_line :
    ∀ u : ZMod 5, u ≠ 0 → ∀ c : ZMod 5, c ≠ 0 →
      ∃ k : Fin 4, ladderCharge u (k.val + 1) = c ∧
        ∀ k' : Fin 4, ladderCharge u (k'.val + 1) = c → k' = k := by
  unfold ladderCharge; decide

/-- A rung `1 ≤ k ≤ 5` carries a line of `H^{1,0}` (non-zero charge) iff `k ≤ 4`. -/
theorem ladder_rung_has_line_iff (u : ZMod 5) (hu : u ≠ 0) (k : ℕ) (hk1 : 1 ≤ k)
    (hk5 : k ≤ 5) : ladderCharge u k ≠ 0 ↔ k ≤ 4 := by
  interval_cases k <;> revert u <;> unfold ladderCharge <;> decide

/-! ## §2. The bridge and the reduction -/

/-- **`[Conditional]` `LinkingChargeBridge` (zero instances).** Framework premise: the
`C₅`-charge of the carrier `T(2,2k)` is additive in its linking number `k`
(`charge k = k · charge 1`, a homomorphism `ℤ → Ĉ₅`), and the electron's charge
`charge 1` is non-trivial. Generations are jet levels (#9945), so the same index labels the
quark generations; the reading for quarks is part of the premise. -/
class LinkingChargeBridge (charge : ℕ → ZMod 5) : Prop where
  additive : ∀ k : ℕ, charge k = charge 1 * (k : ZMod 5)
  nontrivial : charge 1 ≠ 0

theorem charge_eq_ladder (charge : ℕ → ZMod 5) [h : LinkingChargeBridge charge] (k : ℕ) :
    charge k = ladderCharge (charge 1) k := h.additive k

/-- **Which rungs carry a line but no generation (conditional).** Under the two bridges,
among the genus-admitted rungs `1 ≤ k ≤ 5`, the rungs that carry a line of `H^{1,0}` and
no generation are exactly `k = 4` (`T(2,8)`). -/
theorem coupling_rung_unique (carriesGeneration : ℕ → Prop) (charge : ℕ → ZMod 5)
    [hg : EquivariantGenerationBridge carriesGeneration] [hc : LinkingChargeBridge charge]
    (k : ℕ) (hk1 : 1 ≤ k) (hk5 : k ≤ 5) :
    (charge k ≠ 0 ∧ ¬ carriesGeneration k) ↔ k = 4 := by
  rw [generation_count_three_of_bridge carriesGeneration k hk1, charge_eq_ladder charge k,
    ladder_rung_has_line_iff (charge 1) hc.nontrivial k hk1 hk5]
  omega

/-- **The three-plus-one premise, derived from the ladder (conditional).** Under
`LinkingChargeBridge`, the generation lines `charge 1, charge 2, charge 3` and the coupling
line `charge 4` satisfy `ThreePlusOneLinesPremise` for a spurion of charge `±charge 4`. -/
theorem linking_charge_gives_three_plus_one (charge : ℕ → ZMod 5)
    [hc : LinkingChargeBridge charge] (s : ZMod 5)
    (hs : s = charge 4 ∨ s = -charge 4) :
    ThreePlusOneLinesPremise (charge 1) (charge 2) (charge 3) (charge 4) s := by
  have H := ladder_rungs_distinct_nonzero (charge 1) hc.nontrivial
  simp only [← charge_eq_ladder charge] at H
  obtain ⟨h1, h2, h3, h4, h12, h13, h14, h23, h24, h34⟩ := H
  exact { gen_lines := ⟨h1, h2, h3⟩
          gen_distinct := ⟨h12, h23, h13⟩
          coupling_line := ⟨h4, h14.symm, h24.symm, h34.symm⟩
          coupling_charge := hs }

/-- **Generation 2 is the middle of the path (conditional).** The middle-vertex condition
`q₂ = 3d` of `three_plus_one_gives_common_texture` holds with `q₂ = charge 2`, `d = charge 4`:
it is derived, not a labelling convention. -/
theorem linking_charge_middle_is_generation_two (charge : ℕ → ZMod 5)
    [LinkingChargeBridge charge] : charge 2 = 3 * charge 4 := by
  rw [charge_eq_ladder charge 2, charge_eq_ladder charge 4]
  unfold ladderCharge; generalize charge 1 = u; revert u; decide

/-- **Generations 1 and 3 are not adjacent (conditional).** Their charges differ by `2u`,
which is not `±4u`; so the selection rule kills the 1–3 hop. -/
theorem linking_charge_one_three_not_adjacent (charge : ℕ → ZMod 5)
    [hc : LinkingChargeBridge charge] : ¬ Adj (charge 4) (charge 1) (charge 3) := by
  have hu := hc.nontrivial
  rw [charge_eq_ladder charge 1, charge_eq_ladder charge 3, charge_eq_ladder charge 4]
  unfold ladderCharge Adj; generalize charge 1 = u at hu ⊢; revert u; decide

/-- **The texture, with physical labels (conditional).** Under `LinkingChargeBridge`, every
pair of up/down generators supported on the selection rule of the coupling charge is
nearest-neighbour in the generation order `1 — 2 — 3`: zero diagonal and `w₁₃ = z₁₃ = 0`. -/
theorem linking_charge_gives_texture {R : Type*} [CommRing R] (charge : ℕ → ZMod 5)
    [LinkingChargeBridge charge] (s : ZMod 5) (hs : s = charge 4 ∨ s = -charge 4)
    (du1 du2 du3 : R) (w12 w13 w23 : CkmGauss R)
    (dd1 dd2 dd3 : R) (z12 z13 z23 : CkmGauss R)
    (hu : SelectionSupported s (charge 1) (charge 2) (charge 3) du1 du2 du3 w12 w13 w23)
    (hd : SelectionSupported s (charge 1) (charge 2) (charge 3) dd1 dd2 dd3 z12 z13 z23) :
    skewGeneral3 du1 du2 du3 w12 w13 w23 = skewNearest3 w12 w23 ∧
    skewGeneral3 dd1 dd2 dd3 z12 z13 z23 = skewNearest3 z12 z23 := by
  haveI := linking_charge_gives_three_plus_one charge s hs
  exact three_plus_one_gives_common_texture (charge 1) (charge 2) (charge 3) (charge 4) s
    (linking_charge_middle_is_generation_two charge) du1 du2 du3 w12 w13 w23
    dd1 dd2 dd3 z12 z13 z23 hu hd

/-- Consistency witness (not an instance): `charge k = k` satisfies the bridge. -/
theorem linkingChargeBridge_consistent :
    LinkingChargeBridge (fun k : ℕ => (k : ZMod 5)) :=
  { additive := fun k => by simp
    nontrivial := by decide }

/-! ## §3. The bridge is the premise read through the ladder -/

set_option synthInstance.maxSize 2048

/-- **Converse (standard, `decide`).** Every configuration of `ThreePlusOneLinesPremise` with
the middle labelled generation 2 (`q₂ = 3d`) is a linking-charge ladder with `u = -d`, up to
reversing the two ends: `(q₁, q₂, q₃) = (u, 2u, 3u)` or `(3u, 2u, u)`. -/
theorem three_plus_one_middle_is_ladder :
    ∀ q1 q2 q3 d : ZMod 5, q1 ≠ 0 → q2 ≠ 0 → q3 ≠ 0 → Distinct3 q1 q2 q3 →
      d ≠ 0 → d ≠ q1 → d ≠ q2 → d ≠ q3 → q2 = 3 * d →
      (q1 = -d ∧ q2 = 2 * -d ∧ q3 = 3 * -d) ∨ (q1 = 3 * -d ∧ q2 = 2 * -d ∧ q3 = -d) := by
  unfold Distinct3; decide

/-! ## §4. The `S₄` point grading and the `C₅` lines are mutually unbiased -/

/-- **`S₄` singlet = sum of the four `C₅` lines (standard).** Let `ζ` satisfy
`1 + ζ + ζ² + ζ³ + ζ⁴ = 0` in a commutative ring (so `ζ⁵ = 1`). The `C₅` eigenvector of
charge `k` is `j ↦ ζ^{k j}`. Summing the four non-trivial ones gives `4` at the point `0` and
`-1` elsewhere: the `S₄`-singlet `5e₀ − (1, …, 1)` (stabiliser of the point `0`), each line
with coefficient `1`. -/
theorem s4_singlet_is_sum_of_c5_lines {R : Type*} [CommRing R] (ζ : R)
    (hζ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) (j : Fin 5) :
    (∑ k : Fin 4, ζ ^ ((k.val + 1) * j.val)) = if j = 0 then 4 else -1 := by
  have h5 : ζ ^ 5 = 1 := by linear_combination (ζ - 1) * hζ
  fin_cases j <;> simp [Fin.sum_univ_four] <;>
    first
    | linear_combination hζ
    | linear_combination hζ + (ζ + ζ ^ 3) * h5
    | linear_combination hζ + (ζ + ζ ^ 2 + ζ ^ 4 + ζ ^ 7) * h5
    | linear_combination hζ + (ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 6 + ζ ^ 7 + ζ ^ 11) * h5

/-- **The `C₅` eigenvectors are eigenvectors (standard).** Shifting the point by `1` multiplies
the charge-`k` vector by `ζ^k`. -/
theorem c5_line_eigen {R : Type*} [CommRing R] (ζ : R) (k j : ℕ) :
    ζ ^ (k * (j + 1)) = ζ ^ k * ζ ^ (k * j) := by
  rw [mul_add, mul_one, pow_add, mul_comm]

/-- **The joint stabiliser of a point and of `C₅` permutes the four lines simply transitively
(standard).** The affine maps `x ↦ a x` of `ℤ/5` fixing `0` form `C₄ = S₄ ∩ N_{S₅}(C₅)`; they
send the line of charge `k` to the line of charge `a⁻¹ k`. For any two lines there is exactly
one such `a`: no line is fixed by a non-identity element, so the `S₄` grading marks none. -/
theorem s4_c5_joint_stabiliser_marks_no_line :
    ∀ c c' : ZMod 5, c ≠ 0 → c' ≠ 0 →
      ∃ a : ZMod 5, a ≠ 0 ∧ a * c = c' ∧ ∀ b : ZMod 5, b * c = c' → b = a := by
  decide

end QOU.StandardModel.CkmLinkingChargeLadder
