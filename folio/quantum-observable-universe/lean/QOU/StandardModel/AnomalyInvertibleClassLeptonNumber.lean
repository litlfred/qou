/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic
import QOU.StandardModel.HyperchargeZ16Count

/-!
# Anomaly freedom as an invertible-theory class, and a state → `L` map from the `ℤ/16` route

Beans `qou-kl39` (no state → `L` map), `qou-x4qm` (generation count); audit rows 5 and 6 of
`docs/coordination/2026-12-07-open-questions-literature-leads.md`. Companion of
`HyperchargeZ16Count` (the `ℤ/16` count), `OddExteriorAnomalyFreedom` (matter = `Λ^even K⁵`) and
`AnomalyFreeHyperchargeUniqueness` (the forced hypercharge pattern).

## Background (cited, not formalised here)

* The anomaly of a chiral theory is a deformation class of a reflection-positive invertible field
  theory one dimension up (Freed–Hopkins, *Reflection positivity and invertible topological
  phases*, Geom. Topol. 25 (2021) 1165, arXiv 1604.06527). Stacking theories tensors the
  invertible theories, so the class of a disjoint union of fermion contents is the **sum** of the
  classes. Here a class is an element of an abelian group `A` (for `Spin-ℤ/4` symmetry,
  `A = ℤ/16`, García-Etxebarria–Montero, JHEP 08 (2019) 003, arXiv 1808.00009).
* With `ℤ/4 ⊂ U(1)_X`, `X = 5(B − L) − 4Y`, one generation without the neutral singlet has class
  `−1 ∈ ℤ/16`; `N` generations with `k` neutral singlets have class `k − N`
  (J. Wang, arXiv 2006.16996, eq. (4.36)).

## Results

1. `AnomalyTheory`, `anomaly_add`, `anomaly_nsmul` — a theory assigns each state its class; the
   class of a content (a multiset of states) is additive under stacking.
2. `FrameworkContentAnomalyFree` — **conjecture class, no instance**: the chiral content the
   framework produces has vanishing class. The map from the axioms to that content is the open
   input; it is a parameter here, never a definition.
3. `singlets_eq_generations` — under the class for the `ℤ/16` theory, `N` generations with `k`
   neutral singlets need `k ≡ N (mod 16)`. Anomaly freedom ties the singlet count to the
   generation count; it does **not** fix `N`.
4. The state → `L` map. On the six multiplets of `Λ^even(V ⊕ W*)`, read each by its colour count
   `c` and weak count `a`:
   * `xDeg_shift_unique` — the degree grading `k = c + a` has a unique affine shift with vanishing
     mixed-gravitational anomaly, `s = 5/2`; so `X = 5 − 2k` is forced, and `xDeg_eq_X` shows it
     is the `X` of `HyperchargeZ16Count`.
   * `ySlot_eq_hyp` — the slot charge `a/2 − c/3` is the forced hypercharge at `Y_Q = 1/6`.
   * `quark_blind_iff` — among maps `L = B − (αX + βY)` with `B` the colour-centre lift, the
     condition `L = 0` on the three quark multiplets holds **iff** `α = 1/5`, `β = 4/5`. So
     `B − L = (X + 4Y)/5` is forced by quark blindness, not chosen.
   * `bMinusL_eq_bl` — this recovers the `B − L` column that `HyperchargeZ16Count` took as a
     named choice.
   * `lmap_values` — `L = 0, 0, 0, 1, −1, −1` on `Q, u^c, d^c, L, e^c, ν^c`: integral, zero on
     quarks, `±1` on leptons.
   * `lCount_conj` — on all twelve count pairs, `(c, a) ↦ (3 − c, 2 − a)` (complement = the
     conjugate half `Λ^odd`) negates `X`, `Y`, `B` and `L`.
   * `bl_linear`, `bl_cubic`, `bl_linear_without_singlet` — `U(1)_{B−L}` is anomaly-free on the 16
     states and not on the 15 without `ν^c`.
5. `km_phase_count`, `km_phase_pos_iff` — the Kobayashi–Maskawa count
   `N² − N(N−1)/2 − (2N − 1) = (N−1)(N−2)/2` and its positivity iff `N ≥ 3` (arithmetic only;
   that this is the dimension of the rephasing quotient is cited, not formalised).

## Honest scope

Conditional on matter = `Λ^even(V ⊕ W*)` (N35) and on a bridge from braid words to the basis
states of that module, which is open. `L` is a function on the module, not on the skein module,
so `LeptonNumberGradingObstruction` does not apply to it. It does not say where the empty-word
neutrino's `L` comes from (owner, 2026-12-04, kept open). At `Y_Q = −1/6` the same formula is not
integral (probe P8); the sign moves together with `β ↦ −β`, so the sign of `Y` stays open. No
measured value enters.
-/

namespace QOU.StandardModel.AnomalyLeptonNumber

open QOU.StandardModel.HyperchargeZ16 Mult

/-! ### 1–3. The anomaly class -/

/-- An anomaly theory: each state contributes a class in the abelian group `A`. -/
structure AnomalyTheory (St A : Type*) [AddCommGroup A] where
  contrib : St → A

variable {St A : Type*} [AddCommGroup A]

/-- The class of a content (a multiset of states). -/
def AnomalyTheory.anomaly (T : AnomalyTheory St A) (c : Multiset St) : A :=
  (c.map T.contrib).sum

theorem anomaly_add (T : AnomalyTheory St A) (c d : Multiset St) :
    T.anomaly (c + d) = T.anomaly c + T.anomaly d := by
  simp [AnomalyTheory.anomaly]

theorem anomaly_nsmul (T : AnomalyTheory St A) (n : ℕ) (c : Multiset St) :
    T.anomaly (n • c) = n • T.anomaly c := by
  induction n with
  | zero => simp [AnomalyTheory.anomaly]
  | succ n ih => rw [succ_nsmul, anomaly_add, ih, succ_nsmul]

/-- **Conjecture (no instance).** The chiral content `content` that the framework's axioms
produce has vanishing anomaly class for `T`. -/
class FrameworkContentAnomalyFree (T : AnomalyTheory St A) (content : Multiset St) : Prop where
  vanishes : T.anomaly content = 0

/-- The `ℤ/16` theory: a multiplet contributes its number of states times `±1` by its `ℤ/4`
charge (`HyperchargeZ16Count.nu`). -/
def z16 : AnomalyTheory Mult (ZMod 16) where
  contrib m := (mult m : ZMod 16) *
    (if Xint m % 4 = 1 then 1 else if Xint m % 4 = 3 then -1 else 0)

/-- `N` generations without the singlet, plus `k` neutral singlets. -/
def genContent (N k : ℕ) : Multiset Mult :=
  N • (Finset.univ.erase nuc).val + k • ({nuc} : Multiset Mult)

theorem z16_genContent (N k : ℕ) : z16.anomaly (genContent N k) = (k : ZMod 16) - N := by
  have h1 : z16.anomaly (Finset.univ.erase nuc).val = -1 := by decide
  have h2 : z16.anomaly ({nuc} : Multiset Mult) = 1 := by decide
  rw [genContent, anomaly_add, anomaly_nsmul, anomaly_nsmul, h1, h2]
  simp [nsmul_eq_mul]; ring

theorem singlets_eq_generations (N k : ℕ)
    [h : FrameworkContentAnomalyFree z16 (genContent N k)] : (k : ZMod 16) = N := by
  have := h.vanishes
  rw [z16_genContent] at this
  exact sub_eq_zero.mp this

/-! ### 4. The state → `L` map on `Λ^even(V ⊕ W*)` -/

/-- Colour count `c = |S ∩ W*|`. -/
def colour : Mult → ℕ
  | Q => 1 | uc => 2 | dc => 2 | L => 3 | ec => 0 | nuc => 0

/-- Weak count `a = |S ∩ V|`. -/
def weak : Mult → ℕ
  | Q => 1 | uc => 0 | dc => 2 | L => 1 | ec => 2 | nuc => 0

theorem mult_eq_choose (m : Mult) : mult m = (3).choose (colour m) * (2).choose (weak m) := by
  cases m <;> decide

/-- Sum over the 16 states. -/
def stateSum (f : Mult → ℚ) : ℚ := ∑ m, (mult m : ℚ) * f m

theorem univ_eq : (Finset.univ : Finset Mult) = {Q, uc, dc, L, ec, nuc} := by decide

theorem stateSum_eq (f : Mult → ℚ) :
    stateSum f = 6 * f Q + 3 * f uc + 3 * f dc + 2 * f L + f ec + f nuc := by
  simp [stateSum, univ_eq, mult]; ring

/-- The degree grading, shifted by `s`. -/
def degShift (s : ℚ) (m : Mult) : ℚ := (colour m + weak m : ℚ) - s

theorem xDeg_shift_unique (s : ℚ) : stateSum (degShift s) = 0 ↔ s = 5 / 2 := by
  rw [stateSum_eq]; simp [degShift, colour, weak]; constructor <;> intro h <;> linarith

/-- `X = −2 (k − 5/2) = 5 − 2k`. -/
def xDeg (m : Mult) : ℚ := -2 * degShift (5 / 2) m

theorem xDeg_eq_X (m : Mult) : xDeg m = X m := by
  cases m <;> norm_num [xDeg, degShift, colour, weak, X, bl, hyp]

/-- Slot hypercharge: `1/2` per weak slot, `−1/3` per colour slot. -/
def ySlot (m : Mult) : ℚ := (weak m : ℚ) / 2 - (colour m : ℚ) / 3

theorem ySlot_eq_hyp (m : Mult) : ySlot m = hyp m := by
  cases m <;> norm_num [ySlot, colour, weak, hyp]

/-- The colour-centre lift: the representative of `c/3 mod 1` in `(−1/2, 1/2]`. -/
def bCol (c : ℕ) : ℚ := if c % 3 = 1 then 1 / 3 else if c % 3 = 2 then -1 / 3 else 0

theorem quark_blind_iff (α β : ℚ) :
    (∀ m ∈ ({Q, uc, dc} : Finset Mult), bCol (colour m) - (α * xDeg m + β * ySlot m) = 0) ↔
      α = 1 / 5 ∧ β = 4 / 5 := by
  constructor
  · intro h
    have h1 := h Q (by decide); have h2 := h uc (by decide); have h3 := h dc (by decide)
    norm_num [bCol, colour, weak, xDeg, degShift, ySlot] at h1 h2 h3
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩ m hm
    simp only [Finset.mem_insert, Finset.mem_singleton] at hm
    rcases hm with rfl | rfl | rfl <;> norm_num [bCol, colour, weak, xDeg, degShift, ySlot]

/-- `B − L = (X + 4Y)/5`. -/
def bMinusL (m : Mult) : ℚ := (xDeg m + 4 * ySlot m) / 5

theorem bMinusL_eq_bl (m : Mult) : bMinusL m = bl m := by
  cases m <;> norm_num [bMinusL, xDeg, degShift, ySlot, colour, weak, bl]

/-- The state → `L` map. -/
def lmap (m : Mult) : ℚ := bCol (colour m) - bMinusL m

theorem lmap_values :
    lmap Q = 0 ∧ lmap uc = 0 ∧ lmap dc = 0 ∧ lmap L = 1 ∧ lmap ec = -1 ∧ lmap nuc = -1 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    norm_num [lmap, bMinusL, bCol, xDeg, degShift, ySlot, colour, weak]

theorem lmap_integral (m : Mult) : ∃ n : ℤ, lmap m = n := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := lmap_values
  cases m
  exacts [⟨0, by simp [h1]⟩, ⟨0, by simp [h2]⟩, ⟨0, by simp [h3]⟩, ⟨1, by simp [h4]⟩,
    ⟨-1, by simp [h5]⟩, ⟨-1, by simp [h6]⟩]

/-- `L` on a count pair `(c, a)`, `c ≤ 3`, `a ≤ 2`, covering both halves `Λ^even` and `Λ^odd`. -/
def xCount (c a : ℕ) : ℚ := 5 - 2 * ((c : ℚ) + a)
def yCount (c a : ℕ) : ℚ := (a : ℚ) / 2 - (c : ℚ) / 3
def lCount (c a : ℕ) : ℚ := bCol c - (xCount c a + 4 * yCount c a) / 5

theorem lCount_conj (c : Fin 4) (a : Fin 3) :
    xCount (3 - c) (2 - a) = -xCount c a ∧ yCount (3 - c) (2 - a) = -yCount c a ∧
      bCol (3 - c) = -bCol c ∧ lCount (3 - c) (2 - a) = -lCount c a := by
  fin_cases c <;> fin_cases a <;> norm_num [xCount, yCount, lCount, bCol]

theorem bl_linear : stateSum bl = 0 := by rw [stateSum_eq]; norm_num [bl]

theorem bl_cubic : stateSum (fun m => bl m ^ 3) = 0 := by rw [stateSum_eq]; norm_num [bl]

theorem bl_linear_without_singlet : stateSum bl - bl nuc = -1 := by
  rw [stateSum_eq]; norm_num [bl]

/-! ### 5. Kobayashi–Maskawa phase count (arithmetic) -/

theorem km_phase_count (N : ℚ) :
    N ^ 2 - N * (N - 1) / 2 - (2 * N - 1) = (N - 1) * (N - 2) / 2 := by ring

theorem km_phase_pos_iff (N : ℕ) (hN : 1 ≤ N) :
    0 < ((N : ℚ) - 1) * ((N : ℚ) - 2) / 2 ↔ 3 ≤ N := by
  constructor
  · intro h
    by_contra hlt
    interval_cases N <;> norm_num at h
  · intro h
    have : (3 : ℚ) ≤ N := by exact_mod_cast h
    have h1 : (0 : ℚ) < N - 1 := by linarith
    have h2 : (0 : ℚ) < N - 2 := by linarith
    exact div_pos (mul_pos h1 h2) two_pos

end QOU.StandardModel.AnomalyLeptonNumber
