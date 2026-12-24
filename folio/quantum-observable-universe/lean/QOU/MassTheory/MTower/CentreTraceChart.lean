import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import QOU.BringsSurface.AtomWordCutTrace

/-!
# The centre chart is the trace chart minus an off-centre energy

Pure algebra; no measured value. Gap B1/B5 of the mass-binding conditionals inventory
(`docs/audits/2026-12-07-mass-binding-conditionals-inventory.md`); audit
`docs/audits/2026-12-07-chart-as-trace.md`.

The production chart of the colour–fidelity tower is
`R̂ᶜ = cᴺ tr(E(W)† E(W)) / tr(W)²`, with `E = E_Z` the trace-preserving conditional expectation onto
the centre (`CentreAveraging`), and the trace chart (`QOU_MTOWER_CHART=herm`) is
`R̂ʰ = cᴺ tr(W† W) / tr(W)²`. Only the second has the form `tr(a′a)/tr(a)²` of the cut law
`ChainChartFactorisation.chart_chain`.

**Abstract setting.** An additive trace `tr : A →+ R`, an additive dagger `s : A →+ A`, and an additive
`E : A →+ A` that preserves the trace, is a bimodule map over its own image
(`E (E x * y) = E x * E y`, `E (x * E y) = E x * E y`) and commutes with the dagger.

* `pythagoras`: `tr(s a · a) = tr(s(E a) · E a) + tr(s(a − E a) · (a − E a))`.
* `chart_gap`: the two charts differ by exactly the off-centre energy:
  `(rʰ − rᶜ) tr(a)² = tr(s(a − E a)(a − E a))`.
* `centre_chart_le`, `chart_eq_iff_central`: if the quadratic form `x ↦ tr(s x · x)` is positive and
  faithful (ordered field) and `tr a ≠ 0`, then `rᶜ ≤ rʰ`, with equality **iff `E a = a`**, i.e. iff the
  word is central. So the centre chart agrees with a trace chart exactly on the central words, and the
  difference functional `a ↦ tr(s a a) − tr(s(E a) E a)` has kernel the centre.

**The production instance.** `blockTr`, `blockAvg`, `blockT` on `Π_J Mat_{d_J}(R)` (weights `w_J`,
`E_Z` the block average, `†` the transpose, which is the production dagger: in the path basis every
`ρ(σ_g)` is symmetric) satisfy every hypothesis (`blockAvg_tr`, `blockAvg_left`, `blockAvg_right`,
`blockAvg_T`), so `block_pythagoras` holds for the production chart verbatim.

**The trace chart has the cut law and ignores idle strands.**

* `rchain_dagger`: for an anti-multiplicative dagger, `rchain (s ∘ a) n = s (chain a n)`.
* `traceChart_chain`: on a braided Markov tower, the trace chart of a chain is the product of the
  piece trace charts (`chart_chain` with `a′ = s ∘ a`).
* `traceChart_idle`: if adding an idle strand is a multiplicative, dagger-compatible map `ι` with
  `tr(ι x) = c tr(x)` (Markov), the normalised trace chart `cᴺ tr(s x x)/tr(x)²` is unchanged.
  The centre chart has no such law (ruling 2026-12-04, `CentreFusionDataProcessing`).
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.CentreTraceChart

open Finset

section Abstract

variable {R : Type*} [CommRing R] {A : Type*} [Ring A]
variable (tr : A →+ R) (E s : A →+ A)

/-- **Pythagoras for the centre projection.** The paired trace of `a` is the paired trace of its
centre part plus the paired trace of its off-centre part. -/
theorem pythagoras (hE : ∀ x, tr (E x) = tr x) (hEl : ∀ x y, E (E x * y) = E x * E y)
    (hEr : ∀ x y, E (x * E y) = E x * E y) (hEs : ∀ x, E (s x) = s (E x)) (a : A) :
    tr (s a * a) = tr (s (E a) * E a) + tr (s (a - E a) * (a - E a)) := by
  have h1 : tr (s a * E a) = tr (s (E a) * E a) := by
    rw [← hE (s a * E a), hEr, hEs]
  have h2 : tr (s (E a) * a) = tr (s (E a) * E a) := by
    rw [← hEs, ← hE (E (s a) * a), hEl, hEs]
  rw [map_sub, sub_mul, mul_sub, mul_sub, map_sub, map_sub, map_sub, h1, h2]
  abel

/-- **The two charts differ by exactly the off-centre energy** (division-free). `rh` is the trace
chart, `rc` the centre chart. -/
theorem chart_gap (hE : ∀ x, tr (E x) = tr x) (hEl : ∀ x y, E (E x * y) = E x * E y)
    (hEr : ∀ x y, E (x * E y) = E x * E y) (hEs : ∀ x, E (s x) = s (E x)) (a : A) (rh rc : R)
    (hh : rh * tr a ^ 2 = tr (s a * a)) (hc : rc * tr a ^ 2 = tr (s (E a) * E a)) :
    (rh - rc) * tr a ^ 2 = tr (s (a - E a) * (a - E a)) := by
  have := pythagoras tr E s hE hEl hEr hEs a
  linear_combination hh - hc + this

/-- **The charts agree exactly on central words.** With a faithful paired form and `tr a ≠ 0`,
`rh = rc` iff `E a = a`. -/
theorem chart_eq_iff_central [NoZeroDivisors R] (hE : ∀ x, tr (E x) = tr x)
    (hEl : ∀ x y, E (E x * y) = E x * E y) (hEr : ∀ x y, E (x * E y) = E x * E y)
    (hEs : ∀ x, E (s x) = s (E x)) (hfaith : ∀ x, tr (s x * x) = 0 → x = 0) (a : A)
    (ha : tr a ≠ 0) (rh rc : R) (hh : rh * tr a ^ 2 = tr (s a * a))
    (hc : rc * tr a ^ 2 = tr (s (E a) * E a)) : rh = rc ↔ E a = a := by
  have hg := chart_gap tr E s hE hEl hEr hEs a rh rc hh hc
  constructor
  · intro h
    rw [h, sub_self, zero_mul] at hg
    exact (sub_eq_zero.1 (hfaith _ hg.symm)).symm
  · intro h
    rw [h, sub_self, map_zero, mul_zero, map_zero] at hg
    have := (mul_eq_zero.1 hg).resolve_right (pow_ne_zero 2 ha)
    exact sub_eq_zero.1 this

/-- **The centre chart never exceeds the trace chart** (positive paired form). -/
theorem centre_chart_le {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    (tr : A →+ F) (hE : ∀ x, tr (E x) = tr x) (hEl : ∀ x y, E (E x * y) = E x * E y)
    (hEr : ∀ x y, E (x * E y) = E x * E y) (hEs : ∀ x, E (s x) = s (E x))
    (hpos : ∀ x, 0 ≤ tr (s x * x)) (a : A) (ha : tr a ≠ 0) (rh rc : F)
    (hh : rh * tr a ^ 2 = tr (s a * a)) (hc : rc * tr a ^ 2 = tr (s (E a) * E a)) : rc ≤ rh := by
  have hg := chart_gap tr E s hE hEl hEr hEs a rh rc hh hc
  have ht : 0 < tr a ^ 2 := by positivity
  by_contra hlt
  push_neg at hlt
  have : (rh - rc) * tr a ^ 2 < 0 := mul_neg_of_neg_of_pos (sub_neg.2 hlt) ht
  have := hpos (a - E a)
  linarith

end Abstract

section Blocks

/-! ### The production instance: block matrices, block average, transpose -/

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] {n : ι → Type*}
  [∀ J, Fintype (n J)] [∀ J, DecidableEq (n J)]

/-- The weighted trace `Σ_J w_J tr_J` on `Π_J Mat_{d_J}`. -/
def blockTr (w : ι → R) : ((J : ι) → Matrix (n J) (n J) R) →+ R :=
  AddMonoidHom.mk' (fun x => ∑ J, w J * (x J).trace) (by
    intro x y; simp [Matrix.trace_add, mul_add, sum_add_distrib])

/-- The centre average `E_Z(x) = ⊕_J (tr_J x_J / d_J) 1_J`. -/
def blockAvg (dinv : ι → R) : ((J : ι) → Matrix (n J) (n J) R) →+ ((J : ι) → Matrix (n J) (n J) R) :=
  AddMonoidHom.mk' (fun x J => ((x J).trace * dinv J) • (1 : Matrix (n J) (n J) R)) (by
    intro x y; funext J; simp [Matrix.trace_add, add_mul, add_smul])

/-- The blockwise transpose (the production dagger in the path basis). -/
def blockT : ((J : ι) → Matrix (n J) (n J) R) →+ ((J : ι) → Matrix (n J) (n J) R) :=
  AddMonoidHom.mk' (fun x J => (x J).transpose) (by intro x y; funext J; simp [Matrix.transpose_add])

theorem blockAvg_tr (w dinv : ι → R) (hd : ∀ J, (Fintype.card (n J) : R) * dinv J = 1)
    (x : (J : ι) → Matrix (n J) (n J) R) : blockTr w (blockAvg dinv x) = blockTr w x := by
  simp only [blockTr, blockAvg, AddMonoidHom.mk'_apply, Matrix.trace_smul, Matrix.trace_one,
    smul_eq_mul]
  refine sum_congr rfl fun J _ => ?_
  linear_combination (w J * (x J).trace) * hd J

omit [Fintype ι] in
theorem blockAvg_left (dinv : ι → R) (x y : (J : ι) → Matrix (n J) (n J) R) :
    blockAvg dinv (blockAvg dinv x * y) = blockAvg dinv x * blockAvg dinv y := by
  funext J
  simp only [blockAvg, AddMonoidHom.mk'_apply, Pi.mul_apply, Matrix.smul_mul, Matrix.mul_smul,
    one_mul, Matrix.trace_smul, smul_eq_mul, smul_smul]
  congr 1; ring

omit [Fintype ι] in
theorem blockAvg_right (dinv : ι → R) (x y : (J : ι) → Matrix (n J) (n J) R) :
    blockAvg dinv (x * blockAvg dinv y) = blockAvg dinv x * blockAvg dinv y := by
  funext J
  simp only [blockAvg, AddMonoidHom.mk'_apply, Pi.mul_apply, Matrix.mul_smul,
    mul_one, Matrix.trace_smul, smul_eq_mul, smul_smul]
  congr 1; ring

omit [Fintype ι] in
theorem blockAvg_T (dinv : ι → R) (x : (J : ι) → Matrix (n J) (n J) R) :
    blockAvg dinv (blockT x) = blockT (blockAvg dinv x) := by
  funext J
  simp [blockAvg, blockT, Matrix.trace_transpose, Matrix.transpose_smul, Matrix.transpose_one]

/-- **Pythagoras for the production centre chart.** On `Π_J Mat_{d_J}` with weights `w`, the
block average and the transpose:
`tr(xᵀx) = tr(E_Z(x)ᵀ E_Z(x)) + tr((x − E_Z x)ᵀ (x − E_Z x))`. -/
theorem block_pythagoras (w dinv : ι → R) (hd : ∀ J, (Fintype.card (n J) : R) * dinv J = 1)
    (x : (J : ι) → Matrix (n J) (n J) R) :
    blockTr w (blockT x * x) = blockTr w (blockT (blockAvg dinv x) * blockAvg dinv x)
      + blockTr w (blockT (x - blockAvg dinv x) * (x - blockAvg dinv x)) :=
  pythagoras (blockTr w) (blockAvg dinv) blockT (blockAvg_tr w dinv hd) (blockAvg_left dinv)
    (blockAvg_right dinv) (blockAvg_T dinv) x

end Blocks

section TraceChart

open QOU.Brings.AtomWordCut QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
  QOU.MathlibExt.HeckeSandwichReduces

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- For an anti-multiplicative dagger, the reversed chain of daggers is the dagger of the chain. -/
theorem rchain_dagger (s : A → A) (hs1 : s 1 = 1) (hsm : ∀ x y, s (x * y) = s y * s x)
    (a : ℕ → A) : ∀ n, rchain (fun k => s (a k)) n = s (chain a n)
  | 0 => by simp [rchain, chain, hs1]
  | n + 1 => by rw [rchain, chain, hsm, rchain_dagger s hs1 hsm a n]

variable (T : MarkovTrace R A) [BraidedTower T]

/-- **The trace chart has the cut law.** With the word dagger `s` (anti-multiplicative, keeping each
piece in its window), the trace chart `tr(s x · x)/tr(x)²` of a chain is the product of the piece
trace charts (division-free). -/
theorem traceChart_chain (s : A → A) (hs1 : s 1 = 1) (hsm : ∀ x y, s (x * y) = s y * s x)
    (c : ℕ → ℕ) (hc : Monotone c) (a : ℕ → A)
    (hlow : ∀ k, a k ∈ T.H (c (k + 1))) (hhigh : ∀ k, a k ∈ shifted T (c k))
    (hlow' : ∀ k, s (a k) ∈ T.H (c (k + 1))) (hhigh' : ∀ k, s (a k) ∈ shifted T (c k))
    (r : ℕ → R) (hr : ∀ k, r k * T.tr (a k) ^ 2 = T.tr (s (a k) * a k)) (n : ℕ) :
    (∏ k ∈ range n, r k) * T.tr (chain a n) ^ 2 = T.tr (s (chain a n) * chain a n) := by
  rw [← rchain_dagger s hs1 hsm a n, chain_tr T c hc a hlow hhigh n,
    chain_paired_tr T c hc a (fun k => s (a k)) hlow hhigh hlow' hhigh' n, ← prod_pow,
    ← prod_mul_distrib]
  exact prod_congr rfl fun k _ => hr k

end TraceChart

section Idle

variable {R : Type*} [CommRing R] {A B : Type*} [Ring A] [Ring B]

/-- **The normalised trace chart ignores an idle strand.** `ι` adds a strand, is multiplicative and
commutes with the dagger, and the trace obeys the Markov law `tr(ι x) = c · tr x` (`c = [k+1]` for
the unnormalised colour-`k` trace). Then `r · tr(x)² = cᴺ tr(s x · x)` implies
`r · tr(ι x)² = cᴺ⁺¹ tr(s(ι x) · ι x)`. -/
theorem traceChart_idle (trA : A → R) (trB : B → R) (sA : A → A) (sB : B → B) (ι : A → B)
    (hι : ∀ x y, ι (x * y) = ι x * ι y) (hs : ∀ x, ι (sA x) = sB (ι x)) (c : R)
    (htr : ∀ x, trB (ι x) = c * trA x) (x : A) (r : R) (N : ℕ)
    (h : r * trA x ^ 2 = c ^ N * trA (sA x * x)) :
    r * trB (ι x) ^ 2 = c ^ (N + 1) * trB (sB (ι x) * ι x) := by
  rw [← hs, ← hι, htr, htr]
  linear_combination c ^ 2 * h

end Idle

end QOU.MassTheory.MTower.CentreTraceChart
