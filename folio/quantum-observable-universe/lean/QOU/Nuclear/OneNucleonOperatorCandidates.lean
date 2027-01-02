import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-!
# Which one-nucleon operators built from the paper's structures give the nuclear closures

Thread "Derive the 12 in the proton mass formula", 2027-01-02. Audit:
`docs/audits/2027-01-02-one-nucleon-operator-candidates.md`.

A level of one nucleon in the oscillator is `(N, l, up)`: shell `N`, orbital angular momentum `l`, and
`up = true` for `j = l + 1/2`. `ls2` is `2 l·s`. `Closes e` says that filling the levels of shells `0` to
`7` in the order of `e` closes after `2, 8, 20, 28, 50, 82, 126` nucleons: the first three closures are
the full shells `0`, `0..1`, `0..2`, the last four are the full shells `0..N-1` together with the top level
`(N, N, up)` of shell `N`, for `N = 3, 4, 5, 6`. It is the ordering part of the magic ladder only; the
size of the gaps is not asked. No measured value enters.

**Products of twists and gradings.** The grading of the quantum plane, the ribbon twist on `L`, on `S`
or on `J`, and the double braiding of `L` with `S` act on a level by a power of `q`. A product of them
acts by `q ^ x` with `x = k N + a l (l + 1) + b (2 l·s)` plus a constant, where `k, a, b` are integers
(`expo`); the twist on `J` is `a = b`. For real `q > 1` the map `x ↦ q ^ x` is strictly increasing, so the
order of the eigenvalues is the order of the exponents (`closes_comp_strictMono`), whatever `q` is.
* `step_ge_eleven`: if the exponents give the seven closures and `k > 0`, then `k ≥ 11`, in units where every
  operator acts by an integer power of `q`. The gradings of the paper raise the exponent by `1` or `2` per shell,
  so a product that works needs the eleventh or a higher power of the grading. This is a bound on `k`, not on the
  ratio `k / |b|`: `(21, 0, -2)` and `(81, -1, -9)` also work.
* `closes_eleven`: `k = 11, a = 0, b = -1` does give them. Shells from `8` on have exponent at least `80`, above
  the largest exponent `61` filled at 126, so the restriction to shells `0` to `7` loses nothing here.

**The q-deformed oscillator.** The `u_q(3) ⊃ so_q(3)` oscillator of Raychev, Roussev, Lo Iudice and
Terziev (1998), with its q-orbit term at the same `q` and a classical spin-orbit term `κ·2 l·s` of any
strength, has, with `p = q²` and after multiplying by the positive number `(p² - 1) p⁷`, the energy
`oscEnergy p κ N l s` on a level with `2 l·s = s`. (Their own spin-orbit term is q-deformed; it is not
treated here.)
* `osc_no_closure`: for `1.113 ≤ p ≤ 2` no strength `κ`, of either sign, puts `2p_(1/2)` of shell 5 below
  both `0i_(11/2)` and `0j_(15/2)`, which the closure at 126 needs. So for `1.055 ≤ q ≤ 1.414` the
  q-orbit oscillator with a classical spin-orbit term does not give the closure at 126 at any strength.
-/

set_option autoImplicit false

namespace QOU.Nuclear.OneNucleonOperatorCandidates

/-- A level `(N, l, up)`; `up` means `j = l + 1/2`. -/
abbrev Level := ℕ × ℕ × Bool

/-- `2 l·s`: `l` for `j = l + 1/2`, `-(l + 1)` for `j = l - 1/2`. -/
def ls2 : Level → ℤ
  | (_, l, true) => l
  | (_, l, false) => -((l : ℤ) + 1)

/-- The levels of shells `0` to `7`. -/
def levels : List Level :=
  (List.range 8).flatMap fun N =>
    ((List.range (N + 1)).filter fun l => (N - l) % 2 = 0).flatMap fun l =>
      if l = 0 then [(N, 0, true)] else [(N, l, true), (N, l, false)]

/-- The levels filled at closure `c`: full shells `0..c` for `c ≤ 2`; full shells `0..c-1` and the top
level of shell `c` for `c ≥ 3`. -/
def inside : ℕ → Level → Bool
  | c, (N, l, up) => if c ≤ 2 then decide (N ≤ c) else (decide (N + 1 ≤ c) || (N == c && l == c && up))

/-- The states at each closure are `2, 8, 20, 28, 50, 82, 126`. -/
theorem closure_states :
    [0, 1, 2, 3, 4, 5, 6].map (fun c => ((levels.filter (inside c)).map fun x =>
      if x.2.2 then 2 * x.2.1 + 2 else 2 * x.2.1).sum) = [2, 8, 20, 28, 50, 82, 126] := by
  decide

/-- Filling in the order of `e` gives the seven closures. -/
def Closes {α : Type*} [LT α] (e : Level → α) : Prop :=
  ∀ c ∈ [0, 1, 2, 3, 4, 5, 6], ∀ x ∈ levels, ∀ y ∈ levels,
    inside c x = true → inside c y = false → e x < e y

/-- A strictly increasing function of the energy gives the same closures. -/
theorem closes_comp_strictMono {α β : Type*} [LinearOrder α] [Preorder β] {f : α → β} (hf : StrictMono f)
    (e : Level → α) : Closes (f ∘ e) ↔ Closes e := by
  unfold Closes
  simp only [Function.comp_apply, hf.lt_iff_lt]

/-- The exponent of `q` of a product of gradings and twists. -/
def expo (k a b : ℤ) (x : Level) : ℤ :=
  k * x.1 + a * ((x.2.1 : ℤ) * (x.2.1 + 1)) + b * ls2 x

/-- The shell step is at least eleven twist steps. -/
theorem step_ge_eleven {k a b : ℤ} (hk : 0 < k) (h : Closes (expo k a b)) : 11 ≤ k := by
  have h0 := h 1 (by decide) (1, 1, false) (by decide) (5, 1, true) (by decide) rfl rfl
  have h1 := h 0 (by decide) (0, 0, true) (by decide) (1, 1, true) (by decide) rfl rfl
  have h2 := h 1 (by decide) (1, 1, true) (by decide) (3, 1, false) (by decide) rfl rfl
  have h3 := h 3 (by decide) (3, 3, true) (by decide) (3, 3, false) (by decide) rfl rfl
  have h4 := h 1 (by decide) (1, 1, false) (by decide) (3, 1, true) (by decide) rfl rfl
  have h5 := h 1 (by decide) (1, 1, false) (by decide) (2, 0, true) (by decide) rfl rfl
  have h6 := h 4 (by decide) (3, 3, false) (by decide) (5, 3, true) (by decide) rfl rfl
  have h7 := h 1 (by decide) (1, 1, true) (by decide) (2, 2, true) (by decide) rfl rfl
  have h8 := h 1 (by decide) (1, 1, false) (by decide) (2, 2, true) (by decide) rfl rfl
  have h9 := h 6 (by decide) (5, 5, false) (by decide) (7, 5, true) (by decide) rfl rfl
  have h10 := h 2 (by decide) (2, 2, false) (by decide) (3, 3, true) (by decide) rfl rfl
  have h11 := h 4 (by decide) (3, 3, false) (by decide) (4, 2, false) (by decide) rfl rfl
  have h12 := h 6 (by decide) (5, 3, false) (by decide) (6, 4, true) (by decide) rfl rfl
  have h13 := h 2 (by decide) (2, 2, false) (by decide) (3, 1, true) (by decide) rfl rfl
  have h14 := h 6 (by decide) (5, 5, false) (by decide) (6, 4, true) (by decide) rfl rfl
  simp only [expo, ls2] at *
  push_cast at *
  omega

/-- Eleven is reached: shell step `11`, one inverse double braiding, no orbital twist. -/
theorem closes_eleven : Closes (expo 11 0 (-1)) := by
  unfold Closes
  decide

section QOscillator

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The q-oscillator energy with spin-orbit strength `κ`, in `p = q²`, multiplied by `(p² - 1) p⁷`:
`(p² - 1) p⁷ ([N]_q q^(N+1) - q (q - q⁻¹) [l]_q [l+1]_q / [2]_q) - κ s`, with `s = 2 l·s`. -/
def oscEnergy (p κ : R) (N l : ℕ) (s : ℤ) : R :=
  p ^ 8 * (p + 1) * (p ^ N - 1) - p ^ (8 - l) * (p ^ l - 1) * (p ^ (l + 1) - 1) - κ * s

/-- The polynomial that decides the closure at 126. -/
def obstruction (p : R) : R := 5*p^12-5*p^11-9*p^10-5*p^9-9*p^8+9*p^7-9*p^6+9*p^5+5*p^4+9*p^3+5*p^2+9*p+5

theorem obstruction_neg {p : R} (h1 : 1113 ≤ 1000 * p) (h2 : p ≤ 2) : obstruction p < 0 := by
  set u : R := 1000 * p - 1113 with hu'
  set v : R := 2000 - 1000 * p with hv'
  have hu : 0 ≤ u := by rw [hu']; linarith
  have hv : 0 ≤ v := by rw [hv']; linarith
  have m0 : 0 ≤ (20573730816399283230093839687930595 : R) * (u ^ 0 * v ^ 12) := mul_nonneg (by norm_num) (mul_nonneg (pow_nonneg hu _) (pow_nonneg hv _))
  have m1 : 0 ≤ (250457417034187267926652960985224245000 : R) * (u ^ 1 * v ^ 11) := mul_nonneg (by norm_num) (mul_nonneg (pow_nonneg hu _) (pow_nonneg hv _))
  have m2 : 0 ≤ (3744813477731557780647693597811351000000 : R) * (u ^ 2 * v ^ 10) := mul_nonneg (by norm_num) (mul_nonneg (pow_nonneg hu _) (pow_nonneg hv _))
  have m3 : 0 ≤ (25510082102483062892918507959405000000000 : R) * (u ^ 3 * v ^ 9) := mul_nonneg (by norm_num) (mul_nonneg (pow_nonneg hu _) (pow_nonneg hv _))
  have m4 : 0 ≤ (104231700399208866814731465799000000000000 : R) * (u ^ 4 * v ^ 8) := mul_nonneg (by norm_num) (mul_nonneg (pow_nonneg hu _) (pow_nonneg hv _))
  have m5 : 0 ≤ (282983108244443390617544975000000000000000 : R) * (u ^ 5 * v ^ 7) := mul_nonneg (by norm_num) (mul_nonneg (pow_nonneg hu _) (pow_nonneg hv _))
  have m6 : 0 ≤ (533983598519507574608179000000000000000000 : R) * (u ^ 6 * v ^ 6) := mul_nonneg (by norm_num) (mul_nonneg (pow_nonneg hu _) (pow_nonneg hv _))
  have m7 : 0 ≤ (710901528893077389863000000000000000000000 : R) * (u ^ 7 * v ^ 5) := mul_nonneg (by norm_num) (mul_nonneg (pow_nonneg hu _) (pow_nonneg hv _))
  have m8 : 0 ≤ (662639147937569725000000000000000000000000 : R) * (u ^ 8 * v ^ 4) := mul_nonneg (by norm_num) (mul_nonneg (pow_nonneg hu _) (pow_nonneg hv _))
  have m9 : 0 ≤ (418625549794383000000000000000000000000000 : R) * (u ^ 9 * v ^ 3) := mul_nonneg (by norm_num) (mul_nonneg (pow_nonneg hu _) (pow_nonneg hv _))
  have m10 : 0 ≤ (166978814629000000000000000000000000000000 : R) * (u ^ 10 * v ^ 2) := mul_nonneg (by norm_num) (mul_nonneg (pow_nonneg hu _) (pow_nonneg hv _))
  have m11 : 0 ≤ (36089455000000000000000000000000000000000 : R) * (u ^ 11 * v ^ 1) := mul_nonneg (by norm_num) (mul_nonneg (pow_nonneg hu _) (pow_nonneg hv _))
  have m12 : 0 ≤ (2780900000000000000000000000000000000000 : R) * (u ^ 12 * v ^ 0) := mul_nonneg (by norm_num) (mul_nonneg (pow_nonneg hu _) (pow_nonneg hv _))
  have key : (887000 : R) ^ 12 * obstruction p =
      -((20573730816399283230093839687930595 : R) * (u ^ 0 * v ^ 12) + (250457417034187267926652960985224245000 : R) * (u ^ 1 * v ^ 11) + (3744813477731557780647693597811351000000 : R) * (u ^ 2 * v ^ 10) + (25510082102483062892918507959405000000000 : R) * (u ^ 3 * v ^ 9) + (104231700399208866814731465799000000000000 : R) * (u ^ 4 * v ^ 8) + (282983108244443390617544975000000000000000 : R) * (u ^ 5 * v ^ 7) + (533983598519507574608179000000000000000000 : R) * (u ^ 6 * v ^ 6) + (710901528893077389863000000000000000000000 : R) * (u ^ 7 * v ^ 5) + (662639147937569725000000000000000000000000 : R) * (u ^ 8 * v ^ 4) + (418625549794383000000000000000000000000000 : R) * (u ^ 9 * v ^ 3) + (166978814629000000000000000000000000000000 : R) * (u ^ 10 * v ^ 2) + (36089455000000000000000000000000000000000 : R) * (u ^ 11 * v ^ 1) + (2780900000000000000000000000000000000000 : R) * (u ^ 12 * v ^ 0)) - 100000000000000000000000000000000000 * 887 ^ 12 := by
    rw [hu', hv', obstruction]; ring
  have hpos : (0 : R) < 887000 ^ 12 := by positivity
  by_contra hc
  push Not at hc
  have : 0 ≤ (887000 : R) ^ 12 * obstruction p := mul_nonneg hpos.le hc
  linarith

/-- For `1.113 ≤ p ≤ 2` no spin-orbit strength gives the closure at 126. -/
theorem osc_no_closure {p : R} (h1 : 1113 ≤ 1000 * p) (h2 : p ≤ 2) (κ : R) :
    ¬ (oscEnergy p κ 5 1 (-2) < oscEnergy p κ 6 6 (-7) ∧
      oscEnergy p κ 5 1 (-2) < oscEnergy p κ 7 7 7) := by
  rintro ⟨hA, hB⟩
  have hp : (1 : R) < p := by linarith
  have hp0 : (0 : R) < p := by linarith
  have hsum : 0 < 9 * (oscEnergy p κ 6 6 (-7) - oscEnergy p κ 5 1 (-2)) +
      5 * (oscEnergy p κ 7 7 7 - oscEnergy p κ 5 1 (-2)) := by linarith
  have hG : 9 * (oscEnergy p κ 6 6 (-7) - oscEnergy p κ 5 1 (-2)) +
      5 * (oscEnergy p κ 7 7 7 - oscEnergy p κ 5 1 (-2)) = p * (p ^ 2 - 1) * obstruction p := by
    simp only [oscEnergy, obstruction]; push_cast; ring
  have hf : 0 < p * (p ^ 2 - 1) := mul_pos hp0 (by nlinarith)
  have := mul_neg_of_pos_of_neg hf (obstruction_neg h1 h2)
  linarith

end QOscillator

end QOU.Nuclear.OneNucleonOperatorCandidates
