/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Core.LawvereCut
import QOU.Core.StagedSurrealLawvereCut

/-!
# Concave Hermite–Hadamard Prefix Telescoping & Multi-Window `StagedCut` Squeeze

Purely ordered-field and rational infrastructure (`0 sorry`, `0` custom axioms, `0 ℝ`, `0 Coev`,
outside `QOU/Transcendental/`) unifying single-window and multi-window Schwarz–Christoffel
Riemann-sum volume squeezes without any turning-point split:

1. **§1 — Turning-Point-Free Hermite–Hadamard Prefix Telescoping (`hermiteHadamard_prefixSum_bounds`):**
   Over any strict ordered field `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`, whenever a
   primitive `G : K → K` and density `g : K → K` satisfy:
   - the cellwise midpoint upper bound `G((j + 1/2)h) - G((j - 1/2)h) ≤ h * g(j*h)` for `1 ≤ j ≤ k`,
   - the cellwise trapezoid lower bound `h * (g(j*h) + g((j + 1)*h)) / 2 ≤ G((j + 1)*h) - G(j*h)`
     for `1 ≤ j ≤ k - 1`,
   telescoping across `j = 1..k` (`1 ≤ k ≤ N - 1`, `h = L / N`) yields **with zero turning-point split**:
   $$G\bigl((k + \tfrac{1}{2})h\bigr) - G\bigl(\tfrac{1}{2}h\bigr)
     \;\le\; h \sum_{j=1}^k g(j h)
     \;\le\; G(k h) - G(h) + \frac{h}{2}\bigl(g(h) + g(k h)\bigr).$$

2. **§2 — Unified Multi-Window Linear-Combination Squeeze (`scLinearComb_squeeze`):**
   Evaluates arbitrary integer-weighted multi-window combinations `ws : List (ℤ × ℕ)` of prefix
   sums against primitive values with sharp sign-sensitive asymmetric error propagation
   (`scAsymLowerErr`, `scAsymUpperErr`), instantiating in one reusable theorem:
   - `figureEightWeights k = [(2, k)]` for $4_1$ (upper error purely `2 * εHi`, zero `εLo`!), and
   - `borromeanWeights N l = [(8, l), (-2, N - 1), (-2, 2*l + 1 - N)]` for $\mathcal{B}_3$
     (upper error `8 * εHi + 4 * εLo`, lower error `8 * εLo + 4 * εHi`).

3. **§3 — Constructive Rational `StagedCut` Constructor (`mkSCVolumeStagedCut`, `0 ℝ`, `0 Coev`):**
   Turns any cross-stage-compatible rational Hermite–Hadamard bracket sequence `(rawLo, rawHi : ℕ → ℚ)`
   into a nested `QOU.Core.StagedSurrealLawvereCut.StagedCut` via running `sup'` / `inf'` with
   verified interval width domination `width N ≤ rawHi N - rawLo N`.

-- Ref: [lawvere1973] Lawvere, Rend. Sem. Mat. Fis. Milano 43 (1973) 135-166
-- Ref: [murakami-murakami2001] https://doi.org/10.1007/BF02392716
-- Ref: [garoufalidis-le-2011] https://doi.org/10.2140/gt.2011.15.2135
-/

set_option autoImplicit false

namespace QOU.Core.ConcaveHermiteHadamardStagedCut

open scoped BigOperators
open QOU.Core.LawvereCut
open QOU.Core.StagedSurrealLawvereCut

/-! ## §1. Turning-Point-Free Hermite–Hadamard Prefix Telescoping -/

section CommRingDefs

variable {K : Type*} [CommRing K]

/-- Interior grid prefix sum `S(k) = ∑_{j=1}^k g(j * h)` over `K`. -/
def prefixGridSum (g : K → K) (h : K) (k : ℕ) : K :=
  ∑ j ∈ Finset.Icc 1 k, g ((j : K) * h)

@[simp]
theorem prefixGridSum_zero (g : K → K) (h : K) : prefixGridSum g h 0 = 0 := by
  unfold prefixGridSum
  rw [Finset.Icc_eq_empty_of_lt (by omega : (0 : ℕ) < 1), Finset.sum_empty]

@[simp]
theorem prefixGridSum_one (g : K → K) (h : K) : prefixGridSum g h 1 = g h := by
  unfold prefixGridSum
  rw [Finset.Icc_self, Finset.sum_singleton, Nat.cast_one, one_mul]

theorem prefixGridSum_succ (g : K → K) (h : K) (k : ℕ) :
    prefixGridSum g h (k + 1) = prefixGridSum g h k + g (((k + 1 : ℕ) : K) * h) := by
  unfold prefixGridSum
  exact Finset.sum_Icc_succ_top (by omega : 1 ≤ k + 1) (fun j : ℕ => g ((j : K) * h))

/-- Discrete multi-window linear combination `∑_{(w, k) ∈ ws} w * (h * prefixGridSum g h k)`. -/
def scDiscreteComb (g : K → K) (h : K) : List (ℤ × ℕ) → K
  | [] => 0
  | (w, k) :: ws => (w : K) * (h * prefixGridSum g h k) + scDiscreteComb g h ws

/-- Continuum primitive multi-window linear combination `∑_{(w, k) ∈ ws} w * G(k * h)`. -/
def scPrimitiveComb (G : K → K) (h : K) : List (ℤ × ℕ) → K
  | [] => 0
  | (w, k) :: ws => (w : K) * G ((k : K) * h) + scPrimitiveComb G h ws

/-- Sign-sensitive asymmetric lower slack for `scDiscreteComb - scPrimitiveComb`. -/
def scAsymLowerErr (εLo εHi : K) : List (ℤ × ℕ) → K
  | [] => 0
  | (w, _) :: ws =>
      (if 0 ≤ w then (w : K) * εLo else ((-w : ℤ) : K) * εHi) + scAsymLowerErr εLo εHi ws

/-- Sign-sensitive asymmetric upper slack for `scDiscreteComb - scPrimitiveComb`. -/
def scAsymUpperErr (εLo εHi : K) : List (ℤ × ℕ) → K
  | [] => 0
  | (w, _) :: ws =>
      (if 0 ≤ w then (w : K) * εHi else ((-w : ℤ) : K) * εLo) + scAsymUpperErr εLo εHi ws

/-- Canonical single-window weight list `[(+2, k)]` for the figure-eight knot $4_1$. -/
def figureEightWeights (k : ℕ) : List (ℤ × ℕ) := [(2, k)]

/-- Canonical three-window weight list `[(+8, l), (-2, N - 1), (-2, 2*l + 1 - N)]` for the
Borromean rings $\mathcal{B}_3$. -/
def borromeanWeights (N l : ℕ) : List (ℤ × ℕ) :=
  [(8, l), (-2, N - 1), (-2, 2 * l + 1 - N)]

@[simp]
theorem scDiscreteComb_figureEight (g : K → K) (h : K) (k : ℕ) :
    scDiscreteComb g h (figureEightWeights k) = 2 * (h * prefixGridSum g h k) := by
  simp [figureEightWeights, scDiscreteComb]

@[simp]
theorem scPrimitiveComb_figureEight (G : K → K) (h : K) (k : ℕ) :
    scPrimitiveComb G h (figureEightWeights k) = 2 * G ((k : K) * h) := by
  simp [figureEightWeights, scPrimitiveComb]

@[simp]
theorem scAsymUpperErr_figureEight (εLo εHi : K) (k : ℕ) :
    scAsymUpperErr εLo εHi (figureEightWeights k) = 2 * εHi := by
  simp [figureEightWeights, scAsymUpperErr]

@[simp]
theorem scAsymLowerErr_figureEight (εLo εHi : K) (k : ℕ) :
    scAsymLowerErr εLo εHi (figureEightWeights k) = 2 * εLo := by
  simp [figureEightWeights, scAsymLowerErr]

theorem scDiscreteComb_borromean (g : K → K) (h : K) (N l : ℕ) :
    scDiscreteComb g h (borromeanWeights N l) =
      8 * (h * prefixGridSum g h l) - 2 * (h * prefixGridSum g h (N - 1)) -
        2 * (h * prefixGridSum g h (2 * l + 1 - N)) := by
  simp [borromeanWeights, scDiscreteComb]
  ring

theorem scPrimitiveComb_borromean (G : K → K) (h : K) (N l : ℕ) :
    scPrimitiveComb G h (borromeanWeights N l) =
      8 * G ((l : K) * h) - 2 * G (((N - 1 : ℕ) : K) * h) -
        2 * G (((2 * l + 1 - N : ℕ) : K) * h) := by
  simp [borromeanWeights, scPrimitiveComb]
  ring

theorem scAsymUpperErr_borromean (εLo εHi : K) (N l : ℕ) :
    scAsymUpperErr εLo εHi (borromeanWeights N l) = 8 * εHi + 4 * εLo := by
  simp [borromeanWeights, scAsymUpperErr]
  ring

theorem scAsymLowerErr_borromean (εLo εHi : K) (N l : ℕ) :
    scAsymLowerErr εLo εHi (borromeanWeights N l) = 8 * εLo + 4 * εHi := by
  simp [borromeanWeights, scAsymLowerErr]
  ring

end CommRingDefs

section OrderedRingTelescoping

variable {K : Type*} [CommRing K] [Invertible (2 : K)] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Midpoint Telescoping Lower Bound on `h * prefixGridSum`:**
Summing the cellwise midpoint upper bound `G((j + ⅟2)h) - G((j - ⅟2)h) ≤ h * g(j*h)` across
`j = 1..k` telescopes cleanly to `G((k + ⅟2)h) - G((⅟2)h) ≤ h * prefixGridSum g h k` with
zero turning-point split. -/
theorem midpoint_telescoping_lower (G g : K → K) (h : K) {k : ℕ} (hk : 1 ≤ k)
    (hmid : ∀ j ∈ Finset.Icc 1 k,
      G (((j : K) + ⅟2) * h) - G (((j : K) - ⅟2) * h) ≤ h * g ((j : K) * h)) :
    G (((k : K) + ⅟2) * h) - G ((⅟2 : K) * h) ≤ h * prefixGridSum g h k := by
  have h2 : (2 : K) * ⅟2 = 1 := mul_invOf_self 2
  induction k, hk using Nat.le_induction with
  | base =>
    have h1 := hmid 1 (Finset.mem_Icc.mpr ⟨le_rfl, le_rfl⟩)
    rw [prefixGridSum_one]
    have hsub : (((1 : ℕ) : K) - ⅟2) * h = (⅟2 : K) * h := by
      push_cast; linear_combination -h * h2
    have hmul : ((1 : ℕ) : K) * h = h := by push_cast; ring
    rw [hsub, hmul] at h1
    exact h1
  | succ m hm ih =>
    have ih' := ih fun j hj =>
      hmid j (Finset.mem_Icc.mpr ⟨(Finset.mem_Icc.mp hj).1,
        le_trans (Finset.mem_Icc.mp hj).2 (Nat.le_succ m)⟩)
    have htop := hmid (m + 1) (Finset.mem_Icc.mpr ⟨by omega, le_rfl⟩)
    have hlink : (((m + 1 : ℕ) : K) - ⅟2) * h = ((m : K) + ⅟2) * h := by
      push_cast; linear_combination -h * h2
    rw [hlink] at htop
    rw [prefixGridSum_succ, mul_add]
    linarith

/-- **Trapezoid Telescoping Upper Bound on `h * prefixGridSum`:**
Summing the cellwise trapezoid lower bound `⅟2 * (h * (g(j*h) + g((j + 1)*h))) ≤ G((j + 1)*h) - G(j*h)`
across `j = 1..(k - 1)` telescopes cleanly to
`h * prefixGridSum g h k ≤ G(k*h) - G(h) + ⅟2 * (h * (g(h) + g(k*h)))` with zero turning-point split. -/
theorem trapezoid_telescoping_upper (G g : K → K) (h : K) {k : ℕ} (hk : 1 ≤ k)
    (htrap : ∀ j ∈ Finset.Icc 1 (k - 1),
      ⅟2 * (h * (g ((j : K) * h) + g (((j : K) + 1) * h))) ≤
        G (((j : K) + 1) * h) - G ((j : K) * h)) :
    h * prefixGridSum g h k ≤
      G ((k : K) * h) - G h + ⅟2 * (h * (g h + g ((k : K) * h))) := by
  have h2 : (2 : K) * ⅟2 = 1 := mul_invOf_self 2
  induction k, hk using Nat.le_induction with
  | base =>
    rw [prefixGridSum_one, Nat.cast_one, one_mul]
    have hhalf : ⅟2 * (h * (g h + g h)) = h * g h := by linear_combination h * g h * h2
    linarith
  | succ m hm ih =>
    have ih' := ih fun j hj => by
      have hj' := Finset.mem_Icc.mp hj
      exact htrap j (Finset.mem_Icc.mpr ⟨hj'.1, by omega⟩)
    have htop := htrap m (Finset.mem_Icc.mpr ⟨hm, by omega⟩)
    rw [prefixGridSum_succ, mul_add]
    have hcast : ((m + 1 : ℕ) : K) = (m : K) + 1 := by push_cast; ring
    rw [hcast]
    have hhalf : ⅟2 * (h * (g h + g ((m : K) * h))) + h * g (((m : K) + 1) * h) =
        ⅟2 * (h * (g ((m : K) * h) + g (((m : K) + 1) * h))) +
          ⅟2 * (h * (g h + g (((m : K) + 1) * h))) := by
      linear_combination -h * g (((m : K) + 1) * h) * h2
    linarith

/-- **Hermite–Hadamard Prefix-Sum Sandwich (`hermiteHadamard_prefixSum_bounds`):**
Over any strict ordered commutative ring `K` with `Invertible (2 : K)`, for `1 ≤ k ≤ N - 1` and
step `h = L * Ring.inverse N`, cellwise midpoint and trapezoid inequalities simultaneously sandwich
`h * prefixGridSum g h k` across the entire domain with **zero turning-point split**. -/
theorem hermiteHadamard_prefixSum_bounds (G g : K → K) {L : K} {N k : ℕ}
    (hk1 : 1 ≤ k) (_hkN : k ≤ N - 1)
    (hmid : ∀ j ∈ Finset.Icc 1 k,
      G (((j : K) + ⅟2) * (L * Ring.inverse (N : K))) -
          G (((j : K) - ⅟2) * (L * Ring.inverse (N : K))) ≤
        (L * Ring.inverse (N : K)) * g ((j : K) * (L * Ring.inverse (N : K))))
    (htrap : ∀ j ∈ Finset.Icc 1 (k - 1),
      ⅟2 * ((L * Ring.inverse (N : K)) *
          (g ((j : K) * (L * Ring.inverse (N : K))) +
            g (((j : K) + 1) * (L * Ring.inverse (N : K))))) ≤
        G (((j : K) + 1) * (L * Ring.inverse (N : K))) -
          G ((j : K) * (L * Ring.inverse (N : K)))) :
    G (((k : K) + ⅟2) * (L * Ring.inverse (N : K))) -
        G ((⅟2 : K) * (L * Ring.inverse (N : K))) ≤
        (L * Ring.inverse (N : K)) * prefixGridSum g (L * Ring.inverse (N : K)) k ∧
      (L * Ring.inverse (N : K)) * prefixGridSum g (L * Ring.inverse (N : K)) k ≤
        G ((k : K) * (L * Ring.inverse (N : K))) - G (L * Ring.inverse (N : K)) +
          ⅟2 * ((L * Ring.inverse (N : K)) *
            (g (L * Ring.inverse (N : K)) + g ((k : K) * (L * Ring.inverse (N : K))))) :=
  ⟨midpoint_telescoping_lower G g (L * Ring.inverse (N : K)) hk1 hmid,
    trapezoid_telescoping_upper G g (L * Ring.inverse (N : K)) hk1 htrap⟩

/-- Uniform slack form covering **all** `0 ≤ k ≤ N - 1` (including the `k = 0` boundary index needed
by `borromeanWeights` when `2*l + 1 = N`, provided `G 0 = 0` and `0 ≤ εLo, 0 ≤ εHi`). -/
theorem hermiteHadamard_prefixSum_slack_bounds (G g : K → K) (h εLo εHi : K) {N k : ℕ}
    (hkN : k ≤ N - 1) (hG0 : G 0 = 0) (hLo0 : 0 ≤ εLo) (hHi0 : 0 ≤ εHi)
    (hmid : ∀ j ∈ Finset.Icc 1 (N - 1),
      G (((j : K) + ⅟2) * h) - G (((j : K) - ⅟2) * h) ≤ h * g ((j : K) * h))
    (htrap : ∀ j ∈ Finset.Icc 1 (N - 2),
      ⅟2 * (h * (g ((j : K) * h) + g (((j : K) + 1) * h))) ≤
        G (((j : K) + 1) * h) - G ((j : K) * h))
    (hlo_tail : ∀ m ∈ Finset.Icc 1 (N - 1),
      -εLo ≤ G (((m : K) + ⅟2) * h) - G ((m : K) * h) - G ((⅟2 : K) * h))
    (hhi_tail : ∀ m ∈ Finset.Icc 1 (N - 1),
      -G h + ⅟2 * (h * (g h + g ((m : K) * h))) ≤ εHi) :
    -εLo ≤ h * prefixGridSum g h k - G ((k : K) * h) ∧
      h * prefixGridSum g h k - G ((k : K) * h) ≤ εHi := by
  rcases Nat.eq_zero_or_pos k with rfl | hk1
  · simp [hG0, hLo0, hHi0]
  · have hmem : k ∈ Finset.Icc 1 (N - 1) := Finset.mem_Icc.mpr ⟨hk1, hkN⟩
    have hmid_k : ∀ j ∈ Finset.Icc 1 k,
        G (((j : K) + ⅟2) * h) - G (((j : K) - ⅟2) * h) ≤ h * g ((j : K) * h) :=
      fun j hj => hmid j (Finset.mem_Icc.mpr ⟨(Finset.mem_Icc.mp hj).1,
        le_trans (Finset.mem_Icc.mp hj).2 hkN⟩)
    have htrap_k : ∀ j ∈ Finset.Icc 1 (k - 1),
        ⅟2 * (h * (g ((j : K) * h) + g (((j : K) + 1) * h))) ≤
          G (((j : K) + 1) * h) - G ((j : K) * h) :=
      fun j hj => htrap j (Finset.mem_Icc.mpr ⟨(Finset.mem_Icc.mp hj).1,
        le_trans (Finset.mem_Icc.mp hj).2 (Nat.sub_le_sub_right hkN 1)⟩)
    have h1 := midpoint_telescoping_lower G g h hk1 hmid_k
    have h2 := trapezoid_telescoping_upper G g h hk1 htrap_k
    have h3 := hlo_tail k hmem
    have h4 := hhi_tail k hmem
    constructor <;> linarith

end OrderedRingTelescoping

/-! ## §2. Unified Multi-Window Linear-Combination Squeeze (`scLinearComb_squeeze`) -/

section OrderedRingCombSqueeze

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem scAsymLowerErr_nonneg {εLo εHi : K} (hLo : 0 ≤ εLo) (hHi : 0 ≤ εHi) :
    ∀ ws : List (ℤ × ℕ), 0 ≤ scAsymLowerErr εLo εHi ws
  | [] => le_rfl
  | (w, _) :: ws => by
    simp only [scAsymLowerErr]
    refine add_nonneg ?_ (scAsymLowerErr_nonneg hLo hHi ws)
    split_ifs with hw
    · exact mul_nonneg (Int.cast_nonneg hw) hLo
    · have hw' : 0 ≤ -w := by omega
      exact mul_nonneg (Int.cast_nonneg hw') hHi

theorem scAsymUpperErr_nonneg {εLo εHi : K} (hLo : 0 ≤ εLo) (hHi : 0 ≤ εHi) :
    ∀ ws : List (ℤ × ℕ), 0 ≤ scAsymUpperErr εLo εHi ws
  | [] => le_rfl
  | (w, _) :: ws => by
    simp only [scAsymUpperErr]
    refine add_nonneg ?_ (scAsymUpperErr_nonneg hLo hHi ws)
    split_ifs with hw
    · exact mul_nonneg (Int.cast_nonneg hw) hHi
    · have hw' : 0 ≤ -w := by omega
      exact mul_nonneg (Int.cast_nonneg hw') hLo

/-- **Unified Multi-Window Linear-Combination Squeeze (`scLinearComb_squeeze`):**
Propagates two-sided prefix-sum slack `(-εLo, +εHi)` across any weighted list `ws : List (ℤ × ℕ)`,
handling positive and negative window weights simultaneously in one induction. -/
theorem scLinearComb_squeeze (G g : K → K) (h εLo εHi : K)
    (ws : List (ℤ × ℕ))
    (hwin : ∀ p ∈ ws, -εLo ≤ h * prefixGridSum g h p.2 - G ((p.2 : K) * h) ∧
      h * prefixGridSum g h p.2 - G ((p.2 : K) * h) ≤ εHi) :
    -scAsymLowerErr εLo εHi ws ≤ scDiscreteComb g h ws - scPrimitiveComb G h ws ∧
      scDiscreteComb g h ws - scPrimitiveComb G h ws ≤ scAsymUpperErr εLo εHi ws := by
  induction ws with
  | nil => simp [scAsymLowerErr, scAsymUpperErr, scDiscreteComb, scPrimitiveComb]
  | cons wk tail ih =>
    rcases wk with ⟨w, k⟩
    obtain ⟨hk_lo, hk_hi⟩ := hwin (w, k) List.mem_cons_self
    obtain ⟨ih_lo, ih_hi⟩ := ih fun p hp => hwin p (List.mem_cons_of_mem _ hp)
    simp only [scDiscreteComb, scPrimitiveComb, scAsymLowerErr, scAsymUpperErr]
    set d : K := h * prefixGridSum g h k - G ((k : K) * h)
    set dt : K := scDiscreteComb g h tail - scPrimitiveComb G h tail
    have hsplit : ((w : K) * (h * prefixGridSum g h k) + scDiscreteComb g h tail) -
        ((w : K) * G ((k : K) * h) + scPrimitiveComb G h tail) = (w : K) * d + dt := by
      dsimp [d, dt]; ring
    rw [hsplit]
    split_ifs with hw
    · have hwK : (0 : K) ≤ (w : K) := Int.cast_nonneg hw
      have h1 : -(w : K) * εLo ≤ (w : K) * d := by
        have := mul_le_mul_of_nonneg_left hk_lo hwK
        linarith
      have h2 : (w : K) * d ≤ (w : K) * εHi := mul_le_mul_of_nonneg_left hk_hi hwK
      constructor <;> linarith
    · have hw_neg : 0 ≤ -w := by omega
      have hnwK : (0 : K) ≤ -(w : K) := by
        have : (0 : K) ≤ ((-w : ℤ) : K) := Int.cast_nonneg hw_neg
        rwa [Int.cast_neg] at this
      rw [Int.cast_neg]
      have h1 : -(-(w : K) * εHi) ≤ (w : K) * d := by
        have := mul_le_mul_of_nonneg_left hk_hi hnwK
        linarith
      have h2 : (w : K) * d ≤ -(w : K) * εLo := by
        have := mul_le_mul_of_nonneg_left hk_lo hnwK
        linarith
      constructor <;> linarith

end OrderedRingCombSqueeze

/-! ## §3. Constructive Rational `StagedCut` Constructor (`mkSCVolumeStagedCut`, `0 ℝ`, `0 Coev`) -/

section RationalStagedCut

/-- Running rational lower envelope `max_{0 ≤ m ≤ N} rawLo m` (monotone in `N`). -/
def runningStageLo (rawLo : ℕ → ℚ) (N : ℕ) : ℚ :=
  (Finset.range (N + 1)).sup' ⟨0, Finset.mem_range.mpr (Nat.zero_lt_succ N)⟩ rawLo

/-- Running rational upper envelope `min_{0 ≤ m ≤ N} rawHi m` (antitone in `N`). -/
def runningStageHi (rawHi : ℕ → ℚ) (N : ℕ) : ℚ :=
  (Finset.range (N + 1)).inf' ⟨0, Finset.mem_range.mpr (Nat.zero_lt_succ N)⟩ rawHi

theorem rawLo_le_runningStageLo (rawLo : ℕ → ℚ) (N : ℕ) :
    rawLo N ≤ runningStageLo rawLo N :=
  Finset.le_sup' rawLo (Finset.mem_range.mpr (Nat.lt_succ_self N))

theorem runningStageHi_le_rawHi (rawHi : ℕ → ℚ) (N : ℕ) :
    runningStageHi rawHi N ≤ rawHi N :=
  Finset.inf'_le rawHi (Finset.mem_range.mpr (Nat.lt_succ_self N))

theorem runningStageLo_mono (rawLo : ℕ → ℚ) : Monotone (runningStageLo rawLo) := by
  intro M N hMN
  unfold runningStageLo
  exact Finset.sup'_mono rawLo (Finset.range_mono (Nat.add_le_add_right hMN 1))
    ⟨0, Finset.mem_range.mpr (Nat.zero_lt_succ M)⟩

theorem runningStageHi_anti (rawHi : ℕ → ℚ) : Antitone (runningStageHi rawHi) := by
  intro M N hMN
  unfold runningStageHi
  exact Finset.inf'_mono rawHi (Finset.range_mono (Nat.add_le_add_right hMN 1))
    ⟨0, Finset.mem_range.mpr (Nat.zero_lt_succ M)⟩

set_option backward.isDefEq.respectTransparency false in
theorem runningStageLo_le_runningStageHi {rawLo rawHi : ℕ → ℚ}
    (hcross : ∀ M N : ℕ, rawLo M ≤ rawHi N) (N : ℕ) :
    runningStageLo rawLo N ≤ runningStageHi rawHi N := by
  unfold runningStageLo runningStageHi
  rw [Finset.sup'_le_iff]
  intro m _hm
  rw [Finset.le_inf'_iff]
  intro n _hn
  exact hcross m n

/-- **Constructive Schwarz–Christoffel Volume `StagedCut` Constructor (`0 ℝ`, `0 Coev`):**
Packages any cross-stage-sound rational Hermite–Hadamard squeeze tower `(rawLo, rawHi : ℕ → ℚ)`
(such as rational grid envelopes of `scDiscreteComb` for `figureEightWeights` or `borromeanWeights`)
into a genuine `StagedCut` over `ℚ`. -/
def mkSCVolumeStagedCut (rawLo rawHi : ℕ → ℚ)
    (hcross : ∀ M N : ℕ, rawLo M ≤ rawHi N)
    (birthday algDegree stageHeight : ℕ → ℕ) : StagedCut where
  cut N := Cut.ofInterval (runningStageLo rawLo N) (runningStageHi rawHi N)
    (runningStageLo_le_runningStageHi hcross N)
  lo := runningStageLo rawLo
  hi := runningStageHi rawHi
  lo_mem _N := le_rfl
  hi_mem _N := le_rfl
  lo_mono := runningStageLo_mono rawLo
  hi_anti := runningStageHi_anti rawHi
  birthday := birthday
  algDegree := algDegree
  stageHeight := stageHeight

/-- The nested `StagedCut` width at stage `N` is bounded above by the raw Hermite–Hadamard
stage bracket width `rawHi N - rawLo N`. -/
theorem mkSCVolumeStagedCut_width_le (rawLo rawHi : ℕ → ℚ)
    (hcross : ∀ M N : ℕ, rawLo M ≤ rawHi N)
    (birthday algDegree stageHeight : ℕ → ℕ) (N : ℕ) :
    (mkSCVolumeStagedCut rawLo rawHi hcross birthday algDegree stageHeight).width N ≤
      rawHi N - rawLo N := by
  unfold StagedCut.width mkSCVolumeStagedCut
  dsimp only
  have h1 := rawLo_le_runningStageLo rawLo N
  have h2 := runningStageHi_le_rawHi rawHi N
  linarith

set_option backward.isDefEq.respectTransparency false in
/-- Any rational observable `v : ℚ` enclosed by every raw Hermite–Hadamard stage bracket
`[rawLo N, rawHi N]` automatically induces cross-stage soundness and lies in `InAllStages` of
`mkSCVolumeStagedCut`. -/
theorem mkSCVolumeStagedCut_inAllStages_of_encloses {rawLo rawHi : ℕ → ℚ} {v : ℚ}
    (hlo : ∀ N, rawLo N ≤ v) (hhi : ∀ N, v ≤ rawHi N)
    (birthday algDegree stageHeight : ℕ → ℕ) :
    (mkSCVolumeStagedCut rawLo rawHi (fun M N => le_trans (hlo M) (hhi N))
      birthday algDegree stageHeight).InAllStages v := by
  intro N
  unfold mkSCVolumeStagedCut
  dsimp only
  constructor
  · unfold runningStageLo
    rw [Finset.sup'_le_iff]
    intro m _hm
    exact hlo m
  · unfold runningStageHi
    rw [Finset.le_inf'_iff]
    intro n _hn
    exact hhi n

end RationalStagedCut

end QOU.Core.ConcaveHermiteHadamardStagedCut
