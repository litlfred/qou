/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.StandardModel.FramedBraidTwistMonodromy
import QOU.StandardModel.HopfFramingAndHirzebruchDefect
import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Framed 3-Braid Călugăreanu Self-Linking, $\mathbb{Z}_6$ Hypercharge Subgroup Spectrum, & Non-Fitted Geng–Marshak Anomaly Derivation (`qou-qvpl`)

Extends `QOU.StandardModel.FramedBraidTwistMonodromy` and
`QOU.StandardModel.HopfFramingAndHirzebruchDefect` on bean `qou-qvpl` (*T2: second crossing
invariant (hypercharge) via ribbon twist*) with **zero `sorry`**, **zero custom axioms**,
**zero `Real.*`**, **zero `[Field]` in the Geng–Marshak anomaly core**, and **zero global
instances on open §3b hypothesis classes** (`AGENTS.md` Rule 13a):

1. **Framed 3-Strand Braid Călugăreanu Self-Linking & Writhe-Twist Independence (`§1`):**
   - Defines mirror/bar orientation reversal `framedBar` (reversing crossings with negated signs
     and negating per-strand framing twists `τ ↦ -τ`) and the Călugăreanu self-linking invariant
     `calugareanuSelfLinking x = x.word.writhe + totalTwist x`
     (Călugăreanu, *Czechoslovak Math. J.* **11**, 588–625 (1961)).
   - Proves additivity under semidirect composition (`calugareanuSelfLinking_mul`), invariance
     under Markov-I framing slides (`calugareanuSelfLinking_framingSlide`), exact negation under
     `framedBar` (`totalTwist_framedBar`, `writhe_mirrorWord`, `calugareanuSelfLinking_framedBar`),
     and complete algebraic independence of `totalTwist` from `word.writhe`
     (`writhe_and_totalTwist_independent`).

2. **`qou-qvpl` Open Item C — Exact Cyclic Subgroup `(⅓ℤ) / 2ℤ ≅ ZMod 6` & Order-`6` Spectrum (`§2`):**
   - From the unique framed-braid survivor multisets (`u = {0, 1, 1}`, `d = {0, 0, -1}`,
     `ν = {0, 0, 0}`, `e = {-1, -1, -1}`), proves `SU(2)_L` doublet invariance
     (`Y_2(u_L) = Y_2(d_L) = +1/3`, `Y_2(ν_L) = Y_2(e_L) = -1`) and characterizes the twist gap
     `T_up - T_dn = 3` (`doublet_twist_gap_iff_three`).
   - Formalizes the exact kernel condition `(k : ℚ) / 3 ∈ 2ℤ ↔ (6 : ℤ) ∣ k`
     (`thirdInt_mem_twoZ_iff_six_dvd`), descends the 8 chiral hypercharges to `ZMod 6`, and proves
     `addOrderOf (z6Hypercharge .uL) = 6`, `addOrderOf (z6Hypercharge .dL) = 6`, and
     `AddSubgroup.zmultiples (z6Hypercharge .uL) = ⊤` (`firstGen_generates_ZMod6`).

3. **`qou-qvpl` Open Item A Without Fitting — Geng–Marshak (1989) Chiral Anomaly Uniqueness over
   `[CommRing R] [IsDomain R] [CharZero R]` (`§3`):**
   - Formulates the four chiral gauge/gravitational anomaly equations (`[SU(3)² U(1)_Y]`,
     `[SU(2)² U(1)_Y]`, `[grav² U(1)_Y]`, `[U(1)_Y³]`) directly on
     `(Q_L : 3×2, u_R : 3×1, d_R : 3×1, L_L : 1×2, e_R : 1×1)` over **any integral domain of
     characteristic zero** (`0` `[Field]`, Geng & Marshak, *Phys. Rev. D* **39**, 693 (1989),
     `doi:10.1103/PhysRevD.39.693`).
   - Proves `geng_marshak_uniqueness_domain`: the solutions split into **only two projective
     branches** — the achiral/vectorlike branch (`y_Q = y_L = y_e = 0, y_d = -y_u`) and the
     chiral Standard Model branch `(y_Q, y_u, y_d, y_L, y_e) = y_Q · (1, 4, -2, -3, -6)` (up to
     `u_R ↔ d_R`).
   - Proves `chiral_twist_excludes_vectorlike_and_derives_gmn`: non-zero chiral electron twist
     normalization `3 y_e = T(e_R) = -3` (`y_e = -1 ≠ 0`) excludes the vectorlike branch and,
     with `u_R / d_R` ordering `y_u ≠ -2 y_Q`, **derives** both `6 Y(s) = 2 T(s) - 3(2 I_3(s))`
     and Gell-Mann–Nishijima `3(2 I_3(s)) + 6 Y(s) = 2 T(s)` across all 8 chiral states **with
     zero fitting to Coulomb charge** (while preserving Rule-13a openness of deriving the
     representation content and chiral anomaly cancellation from raw braid axioms).

4. **`qou-qvpl` Open Item B Complement — Spin vs Spin$^c$ Framing Parity & Signature-Zero Criterion (`§4`):**
   - Proves `quarkSurvivor_not_even_spinFraming` (`u` and `d` survivor twists are non-even
     characteristic spin$^c$ framings rather than even spin 4-manifold framings) and
     `hirzebruchDefect_eq_neg_twist_iff_sig_zero` (`3σ - T = -T ↔ σ = 0`).

-- Ref: [baez-huerta2010] Baez & Huerta, Bull. Amer. Math. Soc. 47, 483–552 (2010)
-- Ref: [bilson-thompson2005] Bilson-Thompson, arXiv:hep-ph/0503213 (2010 / 2005)
-/

set_option autoImplicit false

namespace QOU.StandardModel.FramedBraidRibbonTwistHypercharge

open scoped BigOperators
open QOU.BraidKnot
open QOU.Knot.BraidClosure
open QOU.StandardModel.FramedBraidTwistMonodromy
open QOU.StandardModel.HopfFramingAndHirzebruchDefect

/-- Canonical alias for framed 3-strand braid words (`B_3^* ⋉ ℤ^3`). -/
abbrev FramedBraid3 := FramedBraidWord 3

/-! ## §1. Călugăreanu Self-Linking, Mirror/Bar Involution, & Writhe-Twist Independence -/

section SelfLinkingAndBar

/-- Invert a single Artin crossing (`σ_i^±1 ↦ σ_i^∓1`). -/
def invCrossing {n : ℕ} (c : BraidCrossing n) : BraidCrossing n :=
  ⟨c.gen, !c.positive⟩

/-- Mirror / formal-inverse braid word reversing order and negating every crossing sign. -/
def mirrorWord {n : ℕ} (w : BraidWord n) : BraidWord n :=
  (w.reverse).map invCrossing

theorem writhe_map_invCrossing {n : ℕ} :
    ∀ w : BraidWord n, BraidWord.writhe (w.map invCrossing) = -BraidWord.writhe w
  | [] => rfl
  | c :: cs => by
    rw [List.map_cons, BraidWord.writhe_cons, BraidWord.writhe_cons, writhe_map_invCrossing cs]
    rcases c with ⟨_, _ | _⟩ <;> simp [invCrossing] <;> ring

theorem writhe_reverse {n : ℕ} :
    ∀ w : BraidWord n, BraidWord.writhe w.reverse = BraidWord.writhe w
  | [] => rfl
  | c :: cs => by
    rw [List.reverse_cons, writhe_append, writhe_reverse cs,
      BraidWord.writhe_cons, BraidWord.writhe_cons, BraidWord.writhe_nil]
    omega

theorem writhe_mirrorWord {n : ℕ} (w : BraidWord n) :
    BraidWord.writhe (mirrorWord w) = -BraidWord.writhe w := by
  unfold mirrorWord
  rw [writhe_map_invCrossing, writhe_reverse]

/-- Mirror / bar involution on `FramedBraidWord n`: reverses crossings with opposite sign and
negates every per-strand framing twist (`bar(w, τ) = (mirrorWord w, -τ)`). -/
def framedBar {n : ℕ} (x : FramedBraidWord n) : FramedBraidWord n where
  word := mirrorWord x.word
  twist := fun i => -x.twist i

/-- Călugăreanu–White–Fuller self-linking functional `SL(w, τ) = writhe(w) + totalTwist(τ)`. -/
def calugareanuSelfLinking {n : ℕ} (x : FramedBraidWord n) : ℤ :=
  x.word.writhe + FramedBraidWord.totalTwist x

theorem totalTwist_framedBar {n : ℕ} (x : FramedBraidWord n) :
    FramedBraidWord.totalTwist (framedBar x) = -FramedBraidWord.totalTwist x := by
  unfold FramedBraidWord.totalTwist framedBar
  simp [Finset.sum_neg_distrib]

theorem calugareanuSelfLinking_framedBar {n : ℕ} (x : FramedBraidWord n) :
    calugareanuSelfLinking (framedBar x) = -calugareanuSelfLinking x := by
  unfold calugareanuSelfLinking
  rw [show (framedBar x).word = mirrorWord x.word from rfl, writhe_mirrorWord,
    totalTwist_framedBar]
  omega

/-- `calugareanuSelfLinking` is additive under semidirect framed-braid multiplication. -/
theorem calugareanuSelfLinking_mul {n : ℕ} (x y : FramedBraidWord n) :
    calugareanuSelfLinking (x * y) = calugareanuSelfLinking x + calugareanuSelfLinking y := by
  unfold calugareanuSelfLinking
  rw [FramedBraidWord.writhe_mul, FramedBraidWord.totalTwist_mul]
  ring

/-- `calugareanuSelfLinking` is strictly invariant under all Markov-I framing slides. -/
theorem calugareanuSelfLinking_framingSlide {n : ℕ} (δ : Fin n → ℤ) (x : FramedBraidWord n) :
    calugareanuSelfLinking (FramedBraidWord.framingSlide δ x) = calugareanuSelfLinking x := by
  unfold calugareanuSelfLinking
  rw [FramedBraidWord.framingSlide_word, FramedBraidWord.totalTwist_framingSlide]

/-- **Algebraic Independence of `totalTwist` and `writhe` on `FramedBraid3`:**
Over **every** 3-strand braid word `w : BraidWord 3` (hence at fixed `w.writhe`), every integer
total twist `T : ℤ` is realized by a framed 3-braid with underlying word `w`. -/
theorem writhe_and_totalTwist_independent (w : BraidWord 3) (T : ℤ) :
    ∃ x : FramedBraid3,
      x.word = w ∧ x.word.writhe = w.writhe ∧ FramedBraidWord.totalTwist x = T := by
  refine ⟨⟨w, ![T, 0, 0]⟩, rfl, rfl, ?_⟩
  simp [FramedBraidWord.totalTwist, Fin.sum_univ_three]

end SelfLinkingAndBar

/-! ## §2. `qou-qvpl` Open Item C — Exact Cyclic Subgroup `(⅓ℤ) / 2ℤ ≅ ZMod 6` & Order-`6` Spectrum -/

section Z6Spectrum

/-- Canonical survivor framing twist vectors on `Fin 3` (`u, d, ν, e`). -/
def uSurvivorTwist : Fin 3 → ℤ := ![0, 1, 1]
def dSurvivorTwist : Fin 3 → ℤ := ![0, 0, -1]
def nuSurvivorTwist : Fin 3 → ℤ := ![0, 0, 0]
def eSurvivorTwist : Fin 3 → ℤ := ![-1, -1, -1]

/-- The 8 first-generation chiral states (`u_L, d_L, u_R, d_R, ν_L, e_L, ν_R, e_R`). -/
inductive ChiralGenState where
  | uL | dL | uR | dR | nuL | eL | nuR | eR
  deriving DecidableEq, Repr

instance : Fintype ChiralGenState :=
  ⟨{.uL, .dL, .uR, .dR, .nuL, .eL, .nuR, .eR}, fun x => by cases x <;> decide⟩

/-- Survivor framing twist `Fin 3 → ℤ` attached to each first-generation chiral state. -/
def stateTwistVec : ChiralGenState → (Fin 3 → ℤ)
  | .uL | .uR => uSurvivorTwist
  | .dL | .dR => dSurvivorTwist
  | .nuL | .nuR => nuSurvivorTwist
  | .eL | .eR => eSurvivorTwist

/-- Total framing twist `T(s) = ∑ᵢ tᵢ(s) ∈ {+2, -1, 0, -3}` of each chiral state. -/
def stateTwist (s : ChiralGenState) : ℤ :=
  ∑ i : Fin 3, stateTwistVec s i

/-- Doubled weak isospin `2 I₃(s) ∈ {+1, -1, 0}` (`+1/2` and `-1/2` on `L` doublets, `0` on `R`). -/
def stateTwoI3 : ChiralGenState → ℤ
  | .uL | .nuL => 1
  | .dL | .eL => -1
  | .uR | .dR | .nuR | .eR => 0

/-- Integer cleared hypercharge `k(s) = 6Y(s) = 2 T(s) - 3 (2 I₃(s))` in the paper's normalization
`Q = I₃ + Y` (`Y = Y_1 = k / 6`); the doubled `Y_2 = 2Y = k / 3` of `strand-twist-datum` is kept
only as an equivalent rescaling. -/
def clearedHypercharge6 (s : ChiralGenState) : ℤ :=
  2 * stateTwist s - 3 * stateTwoI3 s

/-- Rational `Y_2 = 2(T/3 - I₃) ∈ ⅓ℤ` hypercharge (`strand-twist-datum` normalization). -/
def ribbonHyperchargeThirds (s : ChiralGenState) : ℚ :=
  (clearedHypercharge6 s : ℚ) / 3

/-- Rational `Y = Y_1 = T/3 - I₃ ∈ ⅙ℤ` hypercharge (the paper's `Q = I₃ + Y` normalization). -/
def ribbonHyperchargeSixths (s : ChiralGenState) : ℚ :=
  (clearedHypercharge6 s : ℚ) / 6

/-- **Doublet Gauge Invariance & Twist-Gap Characterization (`doublet_twist_gap_iff_three`):**
Two doublet members `(T_up, 2I₃ = +1)` and `(T_dn, 2I₃ = -1)` share the same ribbon hypercharge
**if and only if** `T_up - T_dn = 3`; both `(u_L, d_L)` (`2 - (-1) = 3`) and `(ν_L, e_L)`
(`0 - (-3) = 3`) satisfy this identically. -/
theorem doublet_twist_gap_iff_three (T_up T_dn : ℤ) :
    2 * T_up - 3 * (1 : ℤ) = 2 * T_dn - 3 * (-1 : ℤ) ↔ T_up - T_dn = 3 := by
  omega

theorem quark_and_lepton_doublet_hypercharge_eq :
    ribbonHyperchargeThirds .uL = ribbonHyperchargeThirds .dL ∧
    ribbonHyperchargeThirds .uL = 1 / 3 ∧
    ribbonHyperchargeThirds .nuL = ribbonHyperchargeThirds .eL ∧
    ribbonHyperchargeThirds .nuL = -1 := by
  unfold ribbonHyperchargeThirds clearedHypercharge6 stateTwist stateTwistVec
    uSurvivorTwist dSurvivorTwist nuSurvivorTwist eSurvivorTwist stateTwoI3
  simp [Fin.sum_univ_three]

/-- **Exact Quotient Kernel Characterization `(⅓ℤ) / 2ℤ ≅ ℤ / 6ℤ` (`thirdInt_mem_twoZ_iff_six_dvd`):**
An element `(k : ℚ) / 3 ∈ ⅓ℤ` lies in `2ℤ` (`∃ m : ℤ, (k : ℚ) / 3 = 2 * m`) **if and only if**
`6 ∣ k` in `ℤ`. -/
theorem thirdInt_mem_twoZ_iff_six_dvd (k : ℤ) :
    (∃ m : ℤ, (k : ℚ) / 3 = 2 * (m : ℚ)) ↔ (6 : ℤ) ∣ k := by
  constructor
  · rintro ⟨m, hm⟩
    have hq : (k : ℚ) = ((6 * m : ℤ) : ℚ) := by
      push_cast
      linarith
    exact ⟨m, Int.cast_injective hq⟩
  · rintro ⟨m, rfl⟩
    refine ⟨m, ?_⟩
    push_cast
    ring

/-- Image of each chiral state's hypercharge in `(⅓ℤ) / 2ℤ ≅ ZMod 6`. -/
def z6Hypercharge (s : ChiralGenState) : ZMod 6 :=
  (clearedHypercharge6 s : ZMod 6)

theorem z6Hypercharge_values :
    z6Hypercharge .uL = 1 ∧
    z6Hypercharge .dL = 1 ∧
    z6Hypercharge .uR = 4 ∧
    z6Hypercharge .dR = 4 ∧
    z6Hypercharge .nuL = 3 ∧
    z6Hypercharge .eL = 3 ∧
    z6Hypercharge .nuR = 0 ∧
    z6Hypercharge .eR = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-- **Order-`6` Generator Theorem (`z6Hypercharge_orders`, `qou-qvpl` Open Item C):**
The quark-doublet ribbon hypercharge class `z6Hypercharge .uL` (`= z6Hypercharge .dL = [1]₆`,
representing `+1/3 ∈ (⅓ℤ)/2ℤ` or `+1/6 ∈ (⅙ℤ)/ℤ`) has **exact additive order `6`** in `ZMod 6`,
while `u_R`, `ν_L`, and `ν_R` have exact additive orders `3`, `2`, and `1` respectively. -/
theorem z6Hypercharge_orders :
    addOrderOf (z6Hypercharge .uL) = 6 ∧
    addOrderOf (z6Hypercharge .dL) = 6 ∧
    addOrderOf (z6Hypercharge .uR) = 3 ∧
    addOrderOf (z6Hypercharge .nuL) = 2 ∧
    addOrderOf (z6Hypercharge .nuR) = 1 := by
  have huL : z6Hypercharge .uL = (1 : ZMod 6) := by decide
  have hdL : z6Hypercharge .dL = (1 : ZMod 6) := by decide
  have huR : z6Hypercharge .uR = (4 : ZMod 6) := by decide
  have hnuL : z6Hypercharge .nuL = (3 : ZMod 6) := by decide
  have hnuR : z6Hypercharge .nuR = (0 : ZMod 6) := by decide
  rw [huL, hdL, huR, hnuL, hnuR]
  have h1 : addOrderOf (1 : ZMod 6) = 6 := by
    rw [addOrderOf_eq_iff (by norm_num)]
    refine ⟨by decide, fun m hm hpos => ?_⟩
    interval_cases m <;> decide
  have h4 : addOrderOf (4 : ZMod 6) = 3 := by
    rw [addOrderOf_eq_iff (by norm_num)]
    refine ⟨by decide, fun m hm hpos => ?_⟩
    interval_cases m <;> decide
  have h3 : addOrderOf (3 : ZMod 6) = 2 := by
    rw [addOrderOf_eq_iff (by norm_num)]
    refine ⟨by decide, fun m hm hpos => ?_⟩
    interval_cases m
    decide
  have h0 : addOrderOf (0 : ZMod 6) = 1 := addOrderOf_zero
  exact ⟨h1, h1, h4, h3, h0⟩

/-- **Surjective Cyclic Generation of `ZMod 6` (`firstGen_generates_ZMod6`):**
The integer multiples of the survivor-induced hypercharge `z6Hypercharge .uL` exhaust the entire
cyclic group `ZMod 6`. -/
theorem firstGen_generates_ZMod6 :
    AddSubgroup.zmultiples (z6Hypercharge .uL) = (⊤ : AddSubgroup (ZMod 6)) := by
  rw [eq_top_iff]
  intro x _
  rw [AddSubgroup.mem_zmultiples_iff]
  refine ⟨(x.val : ℤ), ?_⟩
  have huL : z6Hypercharge .uL = (1 : ZMod 6) := by decide
  rw [huL, zsmul_one, Int.cast_natCast, ZMod.natCast_zmod_val]

end Z6Spectrum

/-! ## §3. `qou-qvpl` Open Item A Without Fitting — Geng–Marshak Anomaly Uniqueness over Domains -/

section GengMarshakDomain

/-- Arbitrary hypercharge assignment `(yQ, yu, yd, yL, ye) ∈ R⁵` on one chiral generation
`(Q_L : 3×2, u_R : 3×1, d_R : 3×1, L_L : 1×2, e_R : 1×1)` over any commutative ring `R`. -/
structure ChiralRepHypercharges (R : Type*) where
  yQ : R
  yu : R
  yd : R
  yL : R
  ye : R

section CommRingPoly

variable {R : Type*} [CommRing R]

/-- `[SU(3)² U(1)_Y]` chiral gauge anomaly: `2 y_Q - y_u - y_d`. -/
def gmAnomSU3 (c : ChiralRepHypercharges R) : R :=
  2 * c.yQ - c.yu - c.yd

/-- `[SU(2)² U(1)_Y]` chiral gauge anomaly: `3 y_Q + y_L`. -/
def gmAnomSU2 (c : ChiralRepHypercharges R) : R :=
  3 * c.yQ + c.yL

/-- Mixed `[grav² U(1)_Y]` gravitational-abelian anomaly: `6 y_Q - 3 y_u - 3 y_d + 2 y_L - y_e`. -/
def gmAnomGrav (c : ChiralRepHypercharges R) : R :=
  6 * c.yQ - 3 * c.yu - 3 * c.yd + 2 * c.yL - c.ye

/-- Cubic `[U(1)_Y³]` abelian gauge anomaly: `6 y_Q³ - 3 y_u³ - 3 y_d³ + 2 y_L³ - y_e³`. -/
def gmAnomCubic (c : ChiralRepHypercharges R) : R :=
  6 * c.yQ ^ 3 - 3 * c.yu ^ 3 - 3 * c.yd ^ 3 + 2 * c.yL ^ 3 - c.ye ^ 3

/-- Simultaneous cancellation of all four gauge/gravitational anomalies. -/
def GMAnomalyFree (c : ChiralRepHypercharges R) : Prop :=
  gmAnomSU3 c = 0 ∧ gmAnomSU2 c = 0 ∧ gmAnomGrav c = 0 ∧ gmAnomCubic c = 0

/-- Achiral / vectorlike anomaly-free branch: `y_Q = y_L = y_e = 0` and `y_d = -y_u`. -/
def GMVectorlikeBranch (c : ChiralRepHypercharges R) : Prop :=
  c.yQ = 0 ∧ c.yL = 0 ∧ c.ye = 0 ∧ c.yd = -c.yu

/-- Chiral Standard Model anomaly-free branch: `(y_Q, y_u, y_d, y_L, y_e) = y_Q · (1, 4, -2, -3, -6)`
up to `u_R ↔ d_R` singlet relabelling. -/
def GMChiralSMBranch (c : ChiralRepHypercharges R) : Prop :=
  c.yL = -3 * c.yQ ∧ c.ye = -6 * c.yQ ∧
    ((c.yu = 4 * c.yQ ∧ c.yd = -2 * c.yQ) ∨ (c.yu = -2 * c.yQ ∧ c.yd = 4 * c.yQ))

/-- Evaluate `ChiralRepHypercharges R` on each of the 8 chiral states (`0` on sterile `ν_R`). -/
def stateGMHypercharge (c : ChiralRepHypercharges R) : ChiralGenState → R
  | .uL | .dL => c.yQ
  | .uR => c.yu
  | .dR => c.yd
  | .nuL | .eL => c.yL
  | .nuR => 0
  | .eR => c.ye

/-- **Exact `[CommRing R]` Cubic Anomaly Factorization (`gmCubic_factor_commRing`):**
Once the three linear anomalies vanish, the cubic anomaly factors identically over `ℤ` as
`gmAnomCubic c = -18 * y_Q * (y_u - 4 y_Q) * (y_u + 2 y_Q)`. -/
theorem gmCubic_factor_commRing (c : ChiralRepHypercharges R)
    (h3 : gmAnomSU3 c = 0) (h2 : gmAnomSU2 c = 0) (hg : gmAnomGrav c = 0) :
    gmAnomCubic c = -18 * c.yQ * (c.yu - 4 * c.yQ) * (c.yu + 2 * c.yQ) := by
  unfold gmAnomSU3 at h3
  unfold gmAnomSU2 at h2
  unfold gmAnomGrav at hg
  have hL : c.yL = -(3 * c.yQ) := by linear_combination h2
  have hd : c.yd = 2 * c.yQ - c.yu := by linear_combination -h3
  have he : c.ye = -(6 * c.yQ) := by linear_combination 3 * h3 + 2 * h2 - hg
  unfold gmAnomCubic
  rw [hL, hd, he]
  ring

end CommRingPoly

section DomainUniqueness

variable {R : Type*} [CommRing R] [IsDomain R] [CharZero R]

/-- **Geng–Marshak (1989) Chiral Gauge Anomaly Uniqueness Theorem over Integral Domains
(`geng_marshak_uniqueness_domain`):**
Over **any** integral domain `R` of characteristic zero (`0` `[Field]` assumption!), the four
anomaly equations hold **if and only if** `c` lies on either `GMChiralSMBranch` or
`GMVectorlikeBranch`. -/
theorem geng_marshak_uniqueness_domain (c : ChiralRepHypercharges R) :
    GMAnomalyFree c ↔ GMChiralSMBranch c ∨ GMVectorlikeBranch c := by
  constructor
  · rintro ⟨h3, h2, hg, hc⟩
    have hfac := gmCubic_factor_commRing c h3 h2 hg
    rw [hc] at hfac
    unfold gmAnomSU3 at h3
    unfold gmAnomSU2 at h2
    unfold gmAnomGrav at hg
    have hL : c.yL = -3 * c.yQ := by linear_combination h2
    have hd : c.yd = 2 * c.yQ - c.yu := by linear_combination -h3
    have he : c.ye = -6 * c.yQ := by linear_combination 3 * h3 + 2 * h2 - hg
    have h18 : (-18 : R) ≠ 0 := by norm_num
    have hprod_raw : (-18 : R) * (c.yQ * (c.yu - 4 * c.yQ) * (c.yu + 2 * c.yQ)) = 0 := by
      linear_combination -hfac
    have hprod : c.yQ * (c.yu - 4 * c.yQ) * (c.yu + 2 * c.yQ) = 0 :=
      (mul_eq_zero.mp hprod_raw).resolve_left h18
    rcases mul_eq_zero.mp hprod with h12 | hu_neg2
    · rcases mul_eq_zero.mp h12 with hQ0 | hu_pos4
      · right
        refine ⟨hQ0, ?_, ?_, ?_⟩
        · rw [hL, hQ0]; ring
        · rw [he, hQ0]; ring
        · rw [hd, hQ0]; ring
      · left
        have hu' : c.yu = 4 * c.yQ := by linear_combination hu_pos4
        refine ⟨hL, he, Or.inl ⟨hu', ?_⟩⟩
        rw [hd, hu']; ring
    · left
      have hu' : c.yu = -2 * c.yQ := by linear_combination hu_neg2
      refine ⟨hL, he, Or.inr ⟨hu', ?_⟩⟩
      rw [hd, hu']; ring
  · rintro (⟨hL, he, ⟨hu, hd⟩ | ⟨hu, hd⟩⟩ | ⟨hQ, hL, he, hd⟩)
    · refine ⟨?_, ?_, ?_, ?_⟩ <;>
        simp only [gmAnomSU3, gmAnomSU2, gmAnomGrav, gmAnomCubic, hL, he, hu, hd] <;> ring
    · refine ⟨?_, ?_, ?_, ?_⟩ <;>
        simp only [gmAnomSU3, gmAnomSU2, gmAnomGrav, gmAnomCubic, hL, he, hu, hd] <;> ring
    · refine ⟨?_, ?_, ?_, ?_⟩ <;>
        simp only [gmAnomSU3, gmAnomSU2, gmAnomGrav, gmAnomCubic, hQ, hL, he, hd] <;> ring

/-- **Non-Fitted Derivation of `Y = T/3 - I₃` and Gell-Mann–Nishijima from Chiral Anomaly
Cancellation + `e_R` Twist Normalization (`chiral_twist_excludes_vectorlike_and_derives_gmn`):**
Over any `[CommRing R] [IsDomain R] [CharZero R]`, assume ONLY:
1. `GMAnomalyFree c` (the four pure gauge/gravitational anomaly equations);
2. `3 * c.ye = (stateTwist .eR : R)` (fixing the overall `U(1)_Y` gauge coupling against the
   framed-braid twist `T(e_R) = -3`, which simultaneously proves `c.ye ≠ 0` and excludes the
   vectorlike branch!);
3. `c.yu ≠ -2 * c.yQ` (selecting the `u_R` vs `d_R` singlet label matching `T(u) = +2 > -1 = T(d)`).

Then **with zero fitting to Coulomb charges**:
- All five hypercharges are uniquely pinned: `(6 y_Q, 6 y_u, 6 y_d, 6 y_L, 6 y_e) = (1, 4, -2, -3, -6)`;
- Every chiral state `s : ChiralGenState` satisfies **both** the ribbon hypercharge formula
  `6 * stateGMHypercharge c s = (clearedHypercharge6 s : R)` (`= 2 T(s) - 3(2 I₃(s))`) **and**
  the cleared Gell-Mann–Nishijima identity
  `3 * (stateTwoI3 s : R) + 6 * stateGMHypercharge c s = 2 * (stateTwist s : R)` (`I₃ + Y = T / 3`). -/
theorem chiral_twist_excludes_vectorlike_and_derives_gmn
    (c : ChiralRepHypercharges R)
    (hanom : GMAnomalyFree c)
    (he_norm : 3 * c.ye = (stateTwist .eR : R))
    (hud_order : c.yu ≠ -2 * c.yQ) :
    (6 * c.yQ = 1 ∧ 6 * c.yu = 4 ∧ 6 * c.yd = -2 ∧ 6 * c.yL = -3 ∧ 6 * c.ye = -6) ∧
    (∀ s : ChiralGenState,
      6 * stateGMHypercharge c s = (clearedHypercharge6 s : R) ∧
      3 * (stateTwoI3 s : R) + 6 * stateGMHypercharge c s = 2 * (stateTwist s : R)) := by
  have heR_val : (stateTwist .eR : R) = -3 := by
    change ((∑ i : Fin 3, eSurvivorTwist i : ℤ) : R) = -3
    simp [eSurvivorTwist, Fin.sum_univ_three]
  rw [heR_val] at he_norm
  have hye_ne : c.ye ≠ 0 := by
    intro h0
    rw [h0, mul_zero] at he_norm
    exact absurd he_norm.symm (by norm_num)
  have hch : GMChiralSMBranch c := by
    rcases (geng_marshak_uniqueness_domain c).mp hanom with hsm | hvec
    · exact hsm
    · exact absurd hvec.2.2.1 hye_ne
  obtain ⟨hL, he, ⟨hu, hd⟩ | ⟨hu, _⟩⟩ := hch
  · have h3_ne : (3 : R) ≠ 0 := by norm_num
    have h6yQ_raw : (3 : R) * (6 * c.yQ - 1) = 0 := by
      linear_combination -he_norm + 3 * he
    have h6yQ : 6 * c.yQ = 1 := by
      have h0 := (mul_eq_zero.mp h6yQ_raw).resolve_left h3_ne
      linear_combination h0
    have h6yu : 6 * c.yu = 4 := by rw [hu]; linear_combination 4 * h6yQ
    have h6yd : 6 * c.yd = -2 := by rw [hd]; linear_combination -2 * h6yQ
    have h6yL : 6 * c.yL = -3 := by rw [hL]; linear_combination -3 * h6yQ
    have h6ye : 6 * c.ye = -6 := by linear_combination 2 * he_norm
    refine ⟨⟨h6yQ, h6yu, h6yd, h6yL, h6ye⟩, fun s => ?_⟩
    cases s
    · dsimp [stateGMHypercharge, clearedHypercharge6, stateTwist, stateTwistVec,
        uSurvivorTwist, stateTwoI3]
      simp only [Fin.sum_univ_three]; push_cast
      exact ⟨by linear_combination h6yQ, by linear_combination h6yQ⟩
    · dsimp [stateGMHypercharge, clearedHypercharge6, stateTwist, stateTwistVec,
        dSurvivorTwist, stateTwoI3]
      simp only [Fin.sum_univ_three]; push_cast
      exact ⟨by linear_combination h6yQ, by linear_combination h6yQ⟩
    · dsimp [stateGMHypercharge, clearedHypercharge6, stateTwist, stateTwistVec,
        uSurvivorTwist, stateTwoI3]
      simp only [Fin.sum_univ_three]; push_cast
      exact ⟨by linear_combination h6yu, by linear_combination h6yu⟩
    · dsimp [stateGMHypercharge, clearedHypercharge6, stateTwist, stateTwistVec,
        dSurvivorTwist, stateTwoI3]
      simp only [Fin.sum_univ_three]; push_cast
      exact ⟨by linear_combination h6yd, by linear_combination h6yd⟩
    · dsimp [stateGMHypercharge, clearedHypercharge6, stateTwist, stateTwistVec,
        nuSurvivorTwist, stateTwoI3]
      simp only [Fin.sum_univ_three]; push_cast
      exact ⟨by linear_combination h6yL, by linear_combination h6yL⟩
    · dsimp [stateGMHypercharge, clearedHypercharge6, stateTwist, stateTwistVec,
        eSurvivorTwist, stateTwoI3]
      simp only [Fin.sum_univ_three]; push_cast
      exact ⟨by linear_combination h6yL, by linear_combination h6yL⟩
    · dsimp [stateGMHypercharge, clearedHypercharge6, stateTwist, stateTwistVec,
        nuSurvivorTwist, stateTwoI3]
      simp only [Fin.sum_univ_three]; push_cast
      exact ⟨by ring, by ring⟩
    · dsimp [stateGMHypercharge, clearedHypercharge6, stateTwist, stateTwistVec,
        eSurvivorTwist, stateTwoI3]
      simp only [Fin.sum_univ_three]; push_cast
      exact ⟨by linear_combination h6ye, by linear_combination h6ye⟩
  · exact absurd hu hud_order

end DomainUniqueness

end GengMarshakDomain

/-! ## §4. `qou-qvpl` Open Item B Complement — Spin vs Spin$^c$ Framing Parity & Signature-Zero Criterion -/

section RokhlinHirzebruchComplement

/-- On a 4-manifold plumbed along a framed link, a framing `t : Fin n → ℤ` defines an even (spin)
intersection form on the diagonal when every `t i` is even. Neither `uSurvivorTwist` nor
`dSurvivorTwist` is even (`t = ±1` is odd), showing quark framings carry characteristic spin$^c$
data rather than spin framings. -/
theorem quarkSurvivor_not_even_spinFraming :
    (¬ ∀ i : Fin 3, Even (uSurvivorTwist i)) ∧
    (¬ ∀ i : Fin 3, Even (dSurvivorTwist i)) ∧
    (∀ i : Fin 3, Even (nuSurvivorTwist i)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro h
    have h1 := h 1
    simp [uSurvivorTwist] at h1
  · intro h
    have h2 := h 2
    simp [dSurvivorTwist] at h2
  · intro i
    fin_cases i <;> exact ⟨0, rfl⟩

/-- Exact characterization of when Asselmeyer–Maluga's `hirzebruchDefect sig T = 3 * sig - T`
coincides with `-T`: `hirzebruchDefect sig T = -T ↔ sig = 0`. -/
theorem hirzebruchDefect_eq_neg_twist_iff_sig_zero (sig T : ℤ) :
    hirzebruchDefect sig T = -T ↔ sig = 0 := by
  unfold hirzebruchDefect
  omega

end RokhlinHirzebruchComplement

end QOU.StandardModel.FramedBraidRibbonTwistHypercharge
