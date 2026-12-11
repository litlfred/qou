import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Tactic

/-!
# The closure of a braid word: components, period, rotor geometry, Seifert count

Front F7 (epic qou-mfx2, owner paste row P14/P15, 2026-11-30: "make sure all the results are lean
proved"). A braid word on `n` strands is a list of letters `σ_i^{±1}`, `i < n − 1`. Everything here
is combinatorics or algebra; no topology is formalised.

* `strandPerm`: the permutation `π_W` of the strand positions, the product of the adjacent swaps
  `(i, i+1)` read left to right. The sign of a letter does not change the permutation.
* `componentLengths`, `numComponents`: the closure components of `W` are the cycles of `π_W`
  (fixed points included). Their lengths `ℓ_c` sum to `n` (`sum_componentLengths`).
* `period_iff`: the configuration of strand positions recurs after `m` full traversals exactly when
  `lcm ℓ_c ∣ m` (`lcm_componentLengths`: `lcm ℓ_c = orderOf π_W`).
* `rotor_pair_dist`: a crossing pair turned about its midpoint by an angle with cosine `c` and sine
  `s`, `c² + s² = 1`, stays at squared distance `a₀²`, over any commutative ring.
* `spectator_clear`: a spectator at signed offset `d` from the midpoint of the turning pair, with
  `|d| ≥ 3a₀/2`, stays at squared distance at least `a₀²` from both rotor points, over any
  strictly ordered commutative ring (written with `h = a₀/2`, as `rotor_pair_dist` is).
* `seifert_genus`: for the surface of `n` disks and `L` bands (Seifert's surface of the closed
  braid, `χ = n − L`) with `C` boundary components, `2 − 2g − C = n − L` gives
  `2g = L − n − C + 2`. That Seifert's algorithm produces this surface is cited, not formalised.
* `three_strand_period`: on three strands the period is 1, 2 or 3 revolutions.
* `odd_word_two_components`: every word of odd length in `B₃` closes to exactly two components,
  so its braid Seifert surface has genus `(L − 3)/2`; for `L = 11` this is `4`. The value depends
  only on `L`, not on which nucleon word is taken (`nucleon_words_genus_four`).
-/

namespace QOU.BraidsAndKnots.BraidClosure

open Equiv Equiv.Perm

/-- A letter `σ_i^{±1}` of a braid word on `n` strands: the generator index `i : Fin (n-1)`, read as
the swap of positions `i` and `i+1` in `Fin n`, and its sign (`true` = positive crossing). -/
structure Letter (n : ℕ) where
  i : Fin n
  j : Fin n
  adj : j.val = i.val + 1
  pos : Bool

/-- The transposition of a letter. -/
def Letter.swap {n : ℕ} (a : Letter n) : Perm (Fin n) := Equiv.swap a.i a.j

/-- The strand permutation `π_W` of a word, letters applied left to right. -/
def strandPerm {n : ℕ} : List (Letter n) → Perm (Fin n)
  | [] => 1
  | a :: w => strandPerm w * a.swap

/-- The lengths `ℓ_c` of the closure components (cycles of `π_W`, fixed points included). -/
def componentLengths {n : ℕ} (W : List (Letter n)) : Multiset ℕ :=
  (strandPerm W).partition.parts

/-- The number `C` of closure components. -/
def numComponents {n : ℕ} (W : List (Letter n)) : ℕ := (componentLengths W).card

theorem sum_componentLengths {n : ℕ} (W : List (Letter n)) :
    (componentLengths W).sum = n := by
  simpa using (strandPerm W).partition.parts_sum

/-- **The period is the lcm of the component lengths.** -/
theorem lcm_componentLengths {n : ℕ} (W : List (Letter n)) :
    (componentLengths W).lcm = orderOf (strandPerm W) := by
  rw [componentLengths, parts_partition, Multiset.lcm_add, lcm_cycleType]
  have h1 : (Multiset.replicate (Fintype.card (Fin n) - (strandPerm W).support.card) 1).lcm = 1 :=
    Nat.dvd_one.1 (Multiset.lcm_dvd.2 fun b hb => by rw [Multiset.eq_of_mem_replicate hb])
  rw [h1]
  simp

/-- The strand positions recur after `m` traversals exactly when `lcm ℓ_c ∣ m`. -/
theorem period_iff {n : ℕ} (W : List (Letter n)) (m : ℕ) :
    strandPerm W ^ m = 1 ↔ (componentLengths W).lcm ∣ m := by
  rw [lcm_componentLengths, orderOf_dvd_iff_pow_eq_one]

/-! ## The rotor geometry -/

section Rotor

variable {R : Type*} [CommRing R]

/-- **The crossing pair keeps its distance.** The two rotor points `m ± (a₀/2)(c, s)` are at
squared distance `a₀²` whenever `c² + s² = 1`. (Written with `h = a₀/2`.) -/
theorem rotor_pair_dist (mx my h c s : R) (hcs : c ^ 2 + s ^ 2 = 1) :
    ((mx + h * c) - (mx - h * c)) ^ 2 + ((my + h * s) - (my - h * s)) ^ 2 = (2 * h) ^ 2 := by
  linear_combination (4 * h ^ 2) * hcs

end Rotor

section Spectator

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Spectators clear the crossing.** Written with `h = a₀/2` as in `rotor_pair_dist`: a
spectator on the strand line at signed offset `d` from the pair's midpoint, with `|d| ≥ 3h`
(that is, `3a₀/2`), is at squared distance at least `(2h)² = a₀²` from either rotor point
`(± h c, ± h s)`, for every `c, s` with `c² + s² = 1`. -/
theorem spectator_clear (d c s h : K) (hh : 0 ≤ h) (hcs : c ^ 2 + s ^ 2 = 1)
    (hd : 3 * h ≤ |d|) (ε : K) (hε : ε = 1 ∨ ε = -1) :
    (2 * h) ^ 2 ≤ (d - ε * h * c) ^ 2 + (ε * h * s) ^ 2 := by
  have hε2 : ε ^ 2 = 1 := by rcases hε with h | h <;> simp [h]
  have hec : (ε * c) ^ 2 + (ε * s) ^ 2 = 1 := by
    rw [mul_pow, mul_pow, hε2, one_mul, one_mul]; exact hcs
  have key : (d - ε * h * c) ^ 2 + (ε * h * s) ^ 2 = d ^ 2 - 2 * h * (d * (ε * c)) + h ^ 2 := by
    linear_combination h ^ 2 * hec
  rw [key]
  have h2 : d ^ 2 = |d| ^ 2 := (sq_abs d).symm
  have hsq : (d * (ε * c)) ^ 2 ≤ |d| ^ 2 := by
    rw [mul_pow, ← h2]
    have : (ε * c) ^ 2 ≤ 1 := by nlinarith [sq_nonneg (ε * s)]
    nlinarith [sq_nonneg d]
  have h1 : d * (ε * c) ≤ |d| := (abs_le_of_sq_le_sq' hsq (abs_nonneg d)).2
  have h3 : 2 * h * (d * (ε * c)) ≤ 2 * h * |d| := by nlinarith
  nlinarith [h1, h2, hd, h3, abs_nonneg d]

end Spectator

/-! ## Seifert's surface of a closed braid: the count -/

/-- **Genus of the braid Seifert surface.** If the surface has `χ = n − L` (`n` disks, `L` bands)
and `C` boundary components, then `χ = 2 − 2g − C` gives `2g = L − n − C + 2`. -/
theorem seifert_genus (n L C g : ℤ) (hχ : (n - L) = 2 - 2 * g - C) :
    2 * g = L - n - C + 2 := by
  linarith

/-! ## Three strands -/

/-- `σ₀` (positions 0, 1) and `σ₁` (positions 1, 2) in `B₃`, with a sign. -/
def s0 (p : Bool) : Letter 3 := ⟨0, 1, rfl, p⟩
def s1 (p : Bool) : Letter 3 := ⟨1, 2, rfl, p⟩

/-- The four lift words of the proton recorded in the F6b probe
(`computations/probes/mtower/f6b_link_id_probe.out.txt`), each with 11 letters. -/
def protonWords : List (List (Letter 3)) :=
  [ [s0 true, s1 false, s0 true, s1 false, s0 true, s1 false, s0 true, s0 true, s1 true, s0 true,
      s0 true],
    [s0 true, s1 false, s0 true, s1 false, s0 true, s1 false, s0 true, s0 true, s1 false, s0 true,
      s0 true],
    [s0 true, s1 false, s0 true, s1 false, s0 true, s1 false, s0 true, s0 false, s1 true, s0 true,
      s0 true],
    [s0 true, s1 false, s0 true, s1 false, s0 true, s1 false, s0 true, s0 false, s1 false, s0 true,
      s0 true] ]

theorem sign_strandPerm {n : ℕ} (W : List (Letter n)) :
    sign (strandPerm W) = (-1) ^ W.length := by
  induction W with
  | nil => simp [strandPerm]
  | cons a w ih =>
    have hij : a.i ≠ a.j := by
      intro h; have := a.adj; rw [h] at this; omega
    simp [strandPerm, Letter.swap, sign_swap hij, ih, pow_succ]

/-- An odd permutation of three points is a transposition: it has exactly two cycles. -/
theorem parts_card_of_sign_neg (σ : Perm (Fin 3)) (h : sign σ = -1) :
    σ.partition.parts.card = 2 := by
  revert σ; decide

/-- **Every odd-length word in `B₃` closes to two components.** -/
theorem odd_word_two_components (W : List (Letter 3)) (hW : Odd W.length) :
    numComponents W = 2 := by
  apply parts_card_of_sign_neg
  rw [sign_strandPerm, hW.neg_one_pow]

/-- **The 11-crossing nucleon words.** Each proton lift word has 11 letters and two closure
components, so its braid Seifert surface has `χ = 3 − 11 = −8` and genus `4`. -/
theorem nucleon_words_genus_four :
    ∀ W ∈ protonWords, W.length = 11 ∧ numComponents W = 2 ∧
      ∀ g : ℤ, (3 - 11 : ℤ) = 2 - 2 * g - 2 → g = 4 := by
  intro W hW
  have hlen : W.length = 11 := by
    simp only [protonWords, List.mem_cons, List.mem_nil_iff, or_false] at hW
    rcases hW with rfl | rfl | rfl | rfl <;> rfl
  refine ⟨hlen, odd_word_two_components W (by rw [hlen]; decide), fun g hg => by linarith⟩

/-- **Three strands: the period is 1, 2 or 3 revolutions.** Every element of `S₃` satisfies
`σ² = 1` or `σ³ = 1`, so `lcm ℓ_c = orderOf π_W ∈ {1, 2, 3}`. -/
theorem three_strand_period (W : List (Letter 3)) :
    (componentLengths W).lcm = 1 ∨ (componentLengths W).lcm = 2 ∨
      (componentLengths W).lcm = 3 := by
  rw [lcm_componentLengths]
  have h : ∀ σ : Perm (Fin 3), σ ^ 2 = 1 ∨ σ ^ 3 = 1 := by decide
  have hpos : 0 < orderOf (strandPerm W) := orderOf_pos _
  generalize hk : orderOf (strandPerm W) = k at hpos
  rcases h (strandPerm W) with h | h
  · have hd : k ∣ 2 := hk ▸ orderOf_dvd_of_pow_eq_one h
    have := Nat.le_of_dvd (by norm_num) hd
    interval_cases k <;> simp_all
  · have hd : k ∣ 3 := hk ▸ orderOf_dvd_of_pow_eq_one h
    have := Nat.le_of_dvd (by norm_num) hd
    interval_cases k <;> simp_all

/-! ## The proposition, items 1–4 together -/

/-- **Odd words in `B₃`: genus `(L − 3)/2`.** An odd-length word on three strands closes to two
components, so the count `χ = 3 − L = 2 − 2g − C` of `seifert_genus` gives `2g = L − 3`. -/
theorem odd_word_genus (W : List (Letter 3)) (hW : Odd W.length) (g : ℤ)
    (hχ : (3 - W.length : ℤ) = 2 - 2 * g - numComponents W) :
    2 * g = W.length - 3 := by
  rw [odd_word_two_components W hW] at hχ
  push_cast at hχ
  linarith

/-- **The proposition `prop:braid-closure-geometry`, items 1–4.**
1. the cycle lengths of `π_W` sum to `n`, their lcm is the order of `π_W`, and the positions recur
   after `m` traversals iff that lcm divides `m`;
2. the rotor pair keeps squared distance `a₀² = (2h)²`, over any commutative ring, and a spectator
   at offset `|d| ≥ 3h` keeps squared distance at least `(2h)²` from both rotor points, over any
   strictly ordered commutative ring;
3. `χ = n − L = 2 − 2g − C` gives `2g = L − n − C + 2`;
4. on three strands the period is 1, 2 or 3 revolutions, and an odd word closes to two components
   with braid-Seifert genus `(L − 3)/2`.
The identification of closure components with cycles of `π_W` (`componentLengths` is defined that
way) and Seifert's `χ = n − L` (a hypothesis of item 3) are cited, not formalised. -/
theorem braid_closure_geometry :
    (∀ {n : ℕ} (W : List (Letter n)),
        (componentLengths W).sum = n ∧
        (componentLengths W).lcm = orderOf (strandPerm W) ∧
        ∀ m : ℕ, strandPerm W ^ m = 1 ↔ (componentLengths W).lcm ∣ m) ∧
    (∀ {R : Type} [CommRing R] (mx my h c s : R), c ^ 2 + s ^ 2 = 1 →
        ((mx + h * c) - (mx - h * c)) ^ 2 + ((my + h * s) - (my - h * s)) ^ 2 = (2 * h) ^ 2) ∧
    (∀ {K : Type} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (d c s h ε : K),
        0 ≤ h → c ^ 2 + s ^ 2 = 1 → 3 * h ≤ |d| → (ε = 1 ∨ ε = -1) →
        (2 * h) ^ 2 ≤ (d - ε * h * c) ^ 2 + (ε * h * s) ^ 2) ∧
    (∀ n L C g : ℤ, n - L = 2 - 2 * g - C → 2 * g = L - n - C + 2) ∧
    (∀ W : List (Letter 3),
        ((componentLengths W).lcm = 1 ∨ (componentLengths W).lcm = 2 ∨
          (componentLengths W).lcm = 3) ∧
        (Odd W.length → numComponents W = 2 ∧
          ∀ g : ℤ, (3 - W.length : ℤ) = 2 - 2 * g - numComponents W →
            2 * g = W.length - 3)) :=
  ⟨fun W => ⟨sum_componentLengths W, lcm_componentLengths W, period_iff W⟩,
   fun mx my h c s hcs => rotor_pair_dist mx my h c s hcs,
   fun d c s h ε hh hcs hd hε => spectator_clear d c s h hh hcs hd ε hε,
   fun n L C g hχ => seifert_genus n L C g hχ,
   fun W => ⟨three_strand_period W, fun hW =>
     ⟨odd_word_two_components W hW, fun g hg => odd_word_genus W hW g hg⟩⟩⟩

end QOU.BraidsAndKnots.BraidClosure
