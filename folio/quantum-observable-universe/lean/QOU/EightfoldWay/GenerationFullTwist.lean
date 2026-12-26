import QOU.EightfoldWay.GenerationTowerLevel
import Mathlib.Tactic.Linarith

/-!
# A quark's generation as full twists

Owner answer, 2026-12-24: generations are full twists, as for leptons (N5). The word of the kaon
stays `σ₀²` (ruling of 2026-12-14), so the twists are a label: the strand of generation `g` makes `g`
full twists with a partner strand, and the partner is closed. No measured value appears here.
`M g = tr (σ₀ ^ (2 g))` is the trace of the lepton ladder.

* `tr_label`: the label multiplies the trace of *every* word by the same factor `M g`. It does not
  see the rest of the hadron.
* `meson_label`: a meson with labels `a` and `b` has trace `M a * M 1 * M b`.
* `word_or_label`: twisting the meson word itself gives the same kaon-to-pion ratio, `M 2 : M 1`.
* `labels_factorise`: exchanging labels between two mesons keeps the product of the traces.
* `one_factor`: two hadrons change by the same factor under down to strange.
* `ratio_lt`: `M 2 < (h² + 2) M 1` in every ordered ring.
* `clasp_transitive`: the clasp `σ₁^a σ₂^(-b) σ₁ σ₂⁻¹` with even `a`, `b` permutes its three strands
  cyclically, so it closes to a knot and not to two constituents.

That the mass reads the label through the closed partner is an assumption of this file.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.GenerationFullTwist

open QOU.MathlibExt.OcneanuTrace

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- The trace of `g` full twists on two strands. -/
def M (T : MarkovTrace R A) (g : ℕ) : R := T.tr (T.g 0 ^ (2 * g))

/-- A power of a crossing is a combination of `1` and the crossing, the same on every pair. -/
def coeff (h : R) : ℕ → R × R
  | 0 => (1, 0)
  | m + 1 => ((coeff h m).2, (coeff h m).1 + h * (coeff h m).2)

theorem pow_eq_coeff {h : R} {s : A} (hs : s * s = h • s + 1) (m : ℕ) :
    s ^ m = (coeff h m).1 • (1 : A) + (coeff h m).2 • s := by
  induction m with
  | zero => simp [coeff]
  | succ m ih =>
    rw [pow_succ, ih, add_mul, smul_mul_assoc, smul_mul_assoc, one_mul, hs]
    simp only [coeff, smul_add, add_smul, smul_smul, mul_comm h]
    abel

variable (T : MarkovTrace R A) {h : R} (hquad : ∀ n, T.g n * T.g n = h • T.g n + 1)
include hquad

theorem tr_mul_pow (n m : ℕ) {x : A} (hx : x ∈ T.H n) :
    T.tr (x * T.g n ^ m) = ((coeff h m).1 + (coeff h m).2 * T.z) * T.tr x := by
  rw [pow_eq_coeff (hquad n), mul_add, mul_smul_comm, mul_smul_comm, mul_one, map_add, map_smul,
    map_smul, T.markov n x hx, smul_eq_mul, smul_eq_mul]
  ring

/-- **The label is one factor, whatever the word is.** -/
theorem tr_label (n g : ℕ) {x : A} (hx : x ∈ T.H n) :
    T.tr (x * T.g n ^ (2 * g)) = M T g * T.tr x := by
  have h0 := tr_mul_pow T hquad 0 (2 * g) (one_mem (T.H 0))
  rw [one_mul, T.tr_one, mul_one] at h0
  rw [tr_mul_pow T hquad n _ hx, M, h0]

/-- **A meson with labels `a` and `b`.** Strands: partner, quark, antiquark, partner. -/
theorem meson_label (a b : ℕ) :
    T.tr (T.g 0 ^ (2 * a) * T.g 1 ^ (2 * 1) * T.g 2 ^ (2 * b)) = M T a * M T 1 * M T b := by
  have h0 : T.g 0 ^ (2 * a) ∈ T.H 1 := pow_mem (T.g_mem 0) _
  have h1 : T.g 0 ^ (2 * a) * T.g 1 ^ (2 * 1) ∈ T.H 2 :=
    mul_mem (T.H_mono (Nat.le_succ 1) h0) (pow_mem (T.g_mem 1) _)
  rw [tr_label T hquad 2 b h1, tr_label T hquad 1 1 h0, ← M]
  ring

/-- **Label or word: the same kaon-to-pion ratio.** -/
theorem word_or_label :
    T.tr (T.g 0 ^ (2 * 1) * T.g 1 ^ (2 * 1) * T.g 2 ^ (2 * 2)) * T.tr (T.g 0 ^ (2 * 1)) =
      T.tr (T.g 0 ^ (2 * 1) * T.g 1 ^ (2 * 1) * T.g 2 ^ (2 * 1)) * T.tr (T.g 0 ^ (2 * 2)) := by
  rw [meson_label T hquad, meson_label T hquad, ← M, ← M]
  ring

/-- **Exchanging labels between two mesons keeps the product.** -/
theorem labels_factorise (a b c d : ℕ) :
    T.tr (T.g 0 ^ (2 * a) * T.g 1 ^ (2 * 1) * T.g 2 ^ (2 * b)) *
        T.tr (T.g 0 ^ (2 * c) * T.g 1 ^ (2 * 1) * T.g 2 ^ (2 * d)) =
      T.tr (T.g 0 ^ (2 * a) * T.g 1 ^ (2 * 1) * T.g 2 ^ (2 * d)) *
        T.tr (T.g 0 ^ (2 * c) * T.g 1 ^ (2 * 1) * T.g 2 ^ (2 * b)) := by
  simp only [meson_label T hquad]
  ring

/-- **One factor for all hadrons.** Changing the label from `a` to `b` changes the traces of any two
words `x`, `y`, on any numbers of strands, in the same ratio. -/
theorem one_factor (n m a b : ℕ) {x y : A} (hx : x ∈ T.H n) (hy : y ∈ T.H m) :
    T.tr (x * T.g n ^ (2 * b)) * T.tr (y * T.g m ^ (2 * a)) =
      T.tr (x * T.g n ^ (2 * a)) * T.tr (y * T.g m ^ (2 * b)) := by
  simp only [tr_label T hquad _ _ hx, tr_label T hquad _ _ hy]
  ring

theorem M_two : M T 2 = (h ^ 2 + 2) * M T 1 - 1 := by
  have := GenerationTowerLevel.twist_ladder T (hquad 0) 0
  simpa [M, T.tr_one] using this

omit hquad in
/-- **The ratio is bounded.** -/
theorem ratio_lt {K B : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [Ring B]
    [Algebra K B] (S : MarkovTrace K B) {k : K} (hS : ∀ n, S.g n * S.g n = k • S.g n + 1) :
    M S 2 < (k ^ 2 + 2) * M S 1 := by
  rw [M_two S hS]; linarith

omit hquad in
/-- **The clasp closes to a knot.** -/
theorem clasp_transitive (a b : ℕ) (i j : Fin 3) :
    ∃ k : Fin 3, ((Equiv.swap (0 : Fin 3) 1 ^ (2 * a) * Equiv.swap (1 : Fin 3) 2 ^ (2 * b) *
      Equiv.swap (0 : Fin 3) 1 * Equiv.swap (1 : Fin 3) 2) ^ (k : ℕ)) i = j := by
  have e1 : Equiv.swap (0 : Fin 3) 1 ^ 2 = 1 := by decide
  have e2 : Equiv.swap (1 : Fin 3) 2 ^ 2 = 1 := by decide
  rw [pow_mul, pow_mul, e1, e2, one_pow, one_pow, one_mul, one_mul]
  revert i j
  decide

end QOU.EightfoldWay.GenerationFullTwist
