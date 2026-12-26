import HeckeTemperleyLieb.YoungDiagramKernel
import HeckeTemperleyLieb.YoungDiagramTransposeBridge
import BraidKnotOctonion.YoungDiagramKernelDimPos
import BraidKnotOctonion.IdentityIContentDecomposition
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.Field.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# QOU.BraidsAndKnots.YoungDiagramKernelPincer — algebraic Plancherel-squared moment & hook-spectrum core

Algebraic and combinatorial foundation of the Young-diagram covariance-kernel pincer:
* Plancherel-squared (`θ = 0`) moments `tiltZero`, `tiltNormZero`, `tiltOmegaZero`, `tiltedMeanZero`;
* Pure-arithmetic pincer lemmas `pincer_arith`, `pincer_arith_forces_A2`;
* Hook-square variance identity `covHookSq_eq_omegaVar` and `covHookSq_nonneg`;
* Hook-spectrum signed measure `nuV`, zeroth-moment vanishing `sum_nuV_eq_zero`,
  hook-shape carrier classification (`top_mixedMoment_eq_hookShapes_sum`), and
  second-moment positivity (`sum_sq_nuV_nonneg`).

The `θ`-tilted `Real.exp` / `Real.log` / `HasDerivAt` / `FractionalMomentPositivity`
interpolation lives in `QOU/Transcendental/BraidKnotOctonion/YoungDiagramKernelPincerReal.lean`.

-- Ref: [leitner2026] docs/audits/2026-07-18-deltalambda-covariance-kernel-frontier.md
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer

open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-! ## Plancherel-squared (`θ = 0`) moments -/

/-- Plancherel-squared weight `f²` (the `θ = 0` specialization of the tilted weight). -/
def tiltZero (f : ℕ) : ℝ := (f : ℝ) ^ 2

@[simp]
theorem tiltZero_eq (f : ℕ) : tiltZero f = (f : ℝ) ^ 2 := rfl

/-- Nonnegativity of the Plancherel-squared weight `f²`. -/
theorem tiltZero_nonneg (f : ℕ) : 0 ≤ tiltZero f := sq_nonneg _

/-- Plancherel-squared partition function `Z(0) = Σ_{λ⊢k} f²`. -/
noncomputable def tiltNormZero (k : ℕ) : ℝ :=
  ((partsOf k).map (fun l => tiltZero (sytDim l))).sum

/-- Plancherel-squared `ω₃`-sum `W(0) = Σ_{λ⊢k} f²·ω₃(λ)`. -/
noncomputable def tiltOmegaZero (k : ℕ) : ℝ :=
  ((partsOf k).map (fun l => tiltZero (sytDim l) * (omega3 k l : ℝ))).sum

/-- Plancherel-squared mean `g(0) = E₂[ω₃] = W(0)/Z(0)`. -/
noncomputable def tiltedMeanZero (k : ℕ) : ℝ := tiltOmegaZero k / tiltNormZero k

/-! ## The pure-arithmetic pincer -/

/-- **The pincer, as bare arithmetic**: if the interpolation error of `g1` against the
first-order value `d` is dominated by `−d`, then `g1 ≤ 0`. -/
theorem pincer_arith {g1 d : ℝ} (hR : |g1 - d| ≤ -d) : g1 ≤ 0 := by
  have h := (abs_le.mp hR).2
  linarith

/-- The remainder domination *forces* leg [A2] arithmetically (`|·| ≥ 0` ⇒ `d ≤ 0`) — recorded so
the two legs' logical relationship is explicit: [A3] as stated subsumes [A2]; they remain
separate targets because the attack proves them by different routes. -/
theorem pincer_arith_forces_A2 {g1 d : ℝ} (hR : |g1 - d| ≤ -d) : d ≤ 0 := by
  have h := abs_nonneg (g1 - d)
  linarith


/-- The single-row partition `[k]` is enumerated: `partsOf k` is nonempty for `k ≥ 1`. -/
theorem singleRow_mem_partsOf (k : ℕ) (hk : 1 ≤ k) : [k] ∈ partsOf k := by
  apply mem_partsFuel [k] k k k
  · simp
  · intro x hx
    simp only [List.mem_singleton] at hx
    omega
  · intro x hx
    simp only [List.mem_singleton] at hx
    omega
  · exact List.pairwise_singleton _ k
  · simpa using hk


/-- At `θ = 0` the `ω₃`-sum equals `secondMomentKernel k` cast to `ℝ`. -/
theorem tiltOmegaZero_eq_secondMomentKernel (k : ℕ) :
    tiltOmegaZero k = (secondMomentKernel k : ℝ) := by
  have hcast : ((secondMomentKernel k : ℤ) : ℝ)
      = ((partsOf k).map (fun l => ((sytDim l : ℝ)) ^ 2 * (omega3 k l : ℝ))).sum := by
    unfold secondMomentKernel
    rw [Int.cast_list_sum, List.map_map]
    refine congrArg List.sum (List.map_congr_left fun l _ => ?_)
    simp only [Function.comp_apply]
    push_cast
    ring
  rw [hcast]
  unfold tiltOmegaZero
  refine congrArg List.sum (List.map_congr_left fun l _ => ?_)
  rw [tiltZero_eq]

/-- Vanishing of `secondMomentKernel k` implies `tiltedMeanZero k = 0`. -/
theorem tiltedMeanZero_of_secondMomentKernel_eq_zero (k : ℕ) (h : secondMomentKernel k = 0) :
    tiltedMeanZero k = 0 := by
  unfold tiltedMeanZero
  rw [tiltOmegaZero_eq_secondMomentKernel, h, Int.cast_zero, zero_div]

/-- `tiltedMeanZero k = 0` on `3 ≤ k ≤ 20`. -/
theorem tiltedMeanZero_of_le_twenty (k : ℕ) (hk : 3 ≤ k) (hk' : k ≤ 20) :
    tiltedMeanZero k = 0 :=
  tiltedMeanZero_of_secondMomentKernel_eq_zero k
    (YoungDiagramKernel.secondMomentKernel_eq_zero_of_le_twenty k hk hk')

/-- Finite list sums subtract termwise. -/
theorem list_sum_map_sub {ι : Type*} (L : List ι) (f g : ι → ℝ) :
    (L.map (fun i => f i - g i)).sum = (L.map f).sum - (L.map g).sum := by
  induction L with
  | nil => simp
  | cons a t ih =>
      simp only [List.map_cons, List.sum_cons, ih]
      ring

/-- Constants scale out of finite list sums. -/
theorem list_sum_map_mul_left {ι : Type*} (L : List ι) (c : ℝ) (f : ι → ℝ) :
    (L.map (fun i => c * f i)).sum = c * (L.map f).sum := by
  induction L with
  | nil => simp
  | cons a t ih =>
      simp only [List.map_cons, List.sum_cons, ih]
      ring


/-! ## The second-moment anchor: `Cov₂(Σ_□h², ω₃) = Var₂(ω₃) ≥ 0`

The surviving A2 lead (the moment skeleton) constrains the hook-spectrum covariances
`ν_v = Cov₂(N_v, ω₃)` by exact moments; its second moment is `Σ_v v²·ν_v = Cov₂(Σ_□h², ω₃)`.
The classical identity `Σ_□h² = Σ_□c² + n²` (proved outright in the corpus,
`IdentityI.sumSqHooks_eq_sumSqContents_add_sq`) makes the hook-square statistic a *constant
shift* of `ω₃` on `partsOf k` — so this covariance **is** the variance of `ω₃`, hence
nonnegative. Lean-locks the anchor `Σ_v v²·ν_v = Var₂(ω₃) ≥ 0` of the ν-system. -/

/-- Finite list sums add termwise. -/
theorem list_sum_map_add {ι : Type*} (L : List ι) (f g : ι → ℝ) :
    (L.map (fun i => f i + g i)).sum = (L.map f).sum + (L.map g).sum := by
  induction L with
  | nil => simp
  | cons a t ih =>
      simp only [List.map_cons, List.sum_cons, ih]
      ring

/-- `IdentityI.sumSqContents` is the kernel's `contentSq` (two formalizations of the same
nested sum). -/
theorem sumSqContents_eq_contentSq (l : List ℕ) :
    QOU.BraidKnot.IdentityI.sumSqContents l = contentSq l := by
  unfold QOU.BraidKnot.IdentityI.sumSqContents
  rw [contentSq_eq_finset_sum, list_sum_map_range]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [list_sum_map_range]

/-- **The hook-square statistic is a constant shift of `ω₃`** on enumerated partitions:
`Σ_□h² = ω₃ + C(k,2) + k²` — the corpus identity `Σh² = Σc² + n²` plus `Σc² = ω₃ + C(k,2)`,
with both shift terms constant across `partsOf k`. -/
theorem sumSqHooks_eq_omega3_add (k : ℕ) (l : List ℕ) (hl : l ∈ partsOf k) :
    QOU.BraidKnot.IdentityI.sumSqHooks l
      = omega3 k l + ((k * (k - 1) / 2 : ℕ) : ℤ) + (k : ℤ) ^ 2 := by
  obtain ⟨hsum, _, hsort⟩ := partsOf_facts k l hl
  have h1 := QOU.BraidKnot.IdentityI.sumSqHooks_eq_sumSqContents_add_sq l hsort
  have hsz : QOU.BraidKnot.IdentityI.sz l = k := hsum
  rw [h1, sumSqContents_eq_contentSq, hsz]
  unfold omega3
  ring

/-- Second moment `E₂[ω₃²]`. -/
noncomputable def omegaSqMoment (k : ℕ) : ℝ :=
  ((partsOf k).map (fun l => tiltZero (sytDim l) * (omega3 k l : ℝ) ^ 2)).sum / tiltNormZero k

/-- **The variance `Var₂(ω₃)`** under the Plancherel-squared weight. -/
noncomputable def omegaVar (k : ℕ) : ℝ := omegaSqMoment k - tiltedMeanZero k ^ 2

/-- First hook-square moment `E₂[Σh²]`. -/
noncomputable def hookSqMoment (k : ℕ) : ℝ :=
  ((partsOf k).map (fun l =>
    tiltZero (sytDim l) * (QOU.BraidKnot.IdentityI.sumSqHooks l : ℝ))).sum / tiltNormZero k

/-- Mixed hook-square moment `E₂[Σh²·ω₃]`. -/
noncomputable def hookSqOmegaMoment (k : ℕ) : ℝ :=
  ((partsOf k).map (fun l =>
    tiltZero (sytDim l) * (QOU.BraidKnot.IdentityI.sumSqHooks l : ℝ)
      * (omega3 k l : ℝ))).sum / tiltNormZero k

/-- **The second moment of the ν-system**: `Cov₂(Σ_□h², ω₃)`. -/
noncomputable def covHookSq (k : ℕ) : ℝ :=
  hookSqOmegaMoment k - hookSqMoment k * tiltedMeanZero k

/-- **`Cov₂(Σ_□h², ω₃) = Var₂(ω₃)`** — the constant shift drops from the covariance. -/
theorem covHookSq_eq_omegaVar (k : ℕ) : covHookSq k = omegaVar k := by
  set c : ℝ := ((((k * (k - 1) / 2 : ℕ) : ℤ) + (k : ℤ) ^ 2 : ℤ) : ℝ) with hc
  have hshift : ∀ l ∈ partsOf k,
      (QOU.BraidKnot.IdentityI.sumSqHooks l : ℝ) = (omega3 k l : ℝ) + c := by
    intro l hl
    rw [hc]
    exact_mod_cast congrArg (fun z : ℤ => (z : ℝ))
      (by rw [sumSqHooks_eq_omega3_add k l hl]; ring :
        QOU.BraidKnot.IdentityI.sumSqHooks l
          = omega3 k l + (((k * (k - 1) / 2 : ℕ) : ℤ) + (k : ℤ) ^ 2))
  have hnum1 : ((partsOf k).map (fun l =>
        tiltZero (sytDim l) * (QOU.BraidKnot.IdentityI.sumSqHooks l : ℝ))).sum
      = tiltOmegaZero k + c * tiltNormZero k := by
    rw [List.map_congr_left (fun l hl => by rw [hshift l hl]; ring :
      ∀ l ∈ partsOf k, tiltZero (sytDim l) * (QOU.BraidKnot.IdentityI.sumSqHooks l : ℝ)
        = tiltZero (sytDim l) * (omega3 k l : ℝ) + c * tiltZero (sytDim l))]
    rw [list_sum_map_add, list_sum_map_mul_left]
    rfl
  have hnum2 : ((partsOf k).map (fun l =>
        tiltZero (sytDim l) * (QOU.BraidKnot.IdentityI.sumSqHooks l : ℝ)
          * (omega3 k l : ℝ))).sum
      = ((partsOf k).map (fun l =>
          tiltZero (sytDim l) * (omega3 k l : ℝ) ^ 2)).sum + c * tiltOmegaZero k := by
    rw [List.map_congr_left (fun l hl => by rw [hshift l hl]; ring :
      ∀ l ∈ partsOf k, tiltZero (sytDim l) * (QOU.BraidKnot.IdentityI.sumSqHooks l : ℝ)
          * (omega3 k l : ℝ)
        = tiltZero (sytDim l) * (omega3 k l : ℝ) ^ 2
            + c * (tiltZero (sytDim l) * (omega3 k l : ℝ)))]
    rw [list_sum_map_add, list_sum_map_mul_left]
    rfl
  unfold covHookSq hookSqOmegaMoment hookSqMoment omegaVar omegaSqMoment tiltedMeanZero
  rw [hnum1, hnum2]
  rcases eq_or_ne (tiltNormZero k) 0 with hZ | hZ
  · simp [hZ]
  · linear_combination (-(c * tiltOmegaZero k * (tiltNormZero k)⁻¹)) * mul_inv_cancel₀ hZ


/-- The variance in centered form: `Var₂(ω₃) = E₂[(ω₃ − E₂[ω₃])²]`. -/
theorem omegaVar_eq_centered (k : ℕ) :
    omegaVar k = ((partsOf k).map (fun l =>
      tiltZero (sytDim l) * ((omega3 k l : ℝ) - tiltedMeanZero k) ^ 2)).sum / tiltNormZero k := by
  have hexp : ∀ l ∈ partsOf k,
      tiltZero (sytDim l) * ((omega3 k l : ℝ) - tiltedMeanZero k) ^ 2
        = tiltZero (sytDim l) * (omega3 k l : ℝ) ^ 2
            + ((-(2 * tiltedMeanZero k)) * (tiltZero (sytDim l) * (omega3 k l : ℝ))
              + tiltedMeanZero k ^ 2 * tiltZero (sytDim l)) := by
    intro l _
    ring
  rw [List.map_congr_left hexp, list_sum_map_add, list_sum_map_add,
    list_sum_map_mul_left, list_sum_map_mul_left]
  have hW : ((partsOf k).map (fun l => tiltZero (sytDim l) * (omega3 k l : ℝ))).sum
      = tiltOmegaZero k := rfl
  have hZr : ((partsOf k).map (fun l => tiltZero (sytDim l))).sum = tiltNormZero k := rfl
  rw [hW, hZr]
  unfold omegaVar omegaSqMoment tiltedMeanZero
  rcases eq_or_ne (tiltNormZero k) 0 with hZ | hZ
  · simp [hZ]
  · linear_combination (-(tiltOmegaZero k ^ 2 * (tiltNormZero k)⁻¹ ^ 2)) * mul_inv_cancel₀ hZ

/-- **The second-moment anchor, Lean-locked**: `0 ≤ Cov₂(Σ_□h², ω₃)` — the ν-system's second
moment `Σ_v v²·ν_v` is a variance, hence nonnegative, at every level `k`. (Contrast with the
*zeroth* moment `Σ_v ν_v = 0` and the refuted pointwise sign: the moment skeleton's exact
constraints survive and this one is now machine-checked.) -/
theorem covHookSq_nonneg (k : ℕ) : 0 ≤ covHookSq k := by
  rw [covHookSq_eq_omegaVar, omegaVar_eq_centered]
  apply div_nonneg
  · apply List.sum_nonneg
    intro x hx
    obtain ⟨l, _, rfl⟩ := List.mem_map.mp hx
    exact mul_nonneg (tiltZero_nonneg _) (sq_nonneg _)
  · unfold tiltNormZero
    apply List.sum_nonneg
    intro x hx
    obtain ⟨l, _, rfl⟩ := List.mem_map.mp hx
    exact tiltZero_nonneg _

/-! ## The hook spectrum and the ν-system

The surviving A2 lead works with the **hook spectrum** `N_v(λ) = #{□ ∈ λ : h(□) = v}` and the
signed measure `ν_v = Cov₂(N_v, ω₃)`; A2 is its log-moment sign (`Σ_v ln(v)·ν_v ≥ 0`, cf.
`covLnF_nonpos_iff`), its second moment is the proved `Cov₂(Σh², ω₃) = Var₂(ω₃) ≥ 0`, and its
zeroth moment vanishes. This section defines the spectrum and ν in Lean, proves the **spectral
decomposition** `Σ_v φ(v)·N_v = Σ_□ φ(h(□))` for every `φ` (fiberwise over the cell set), and
locks the **zeroth-moment constraint** `Σ_v ν_v = 0`. Bookkeeping note: sums run over
`v < 2k + 1` via the cheap hook bound `h ≤ λ_i + λ'_j ≤ 2k`; the classical tight bound is
`h ≤ k`, but any range containing all hooks gives the same constraints (empty fibers contribute
`ν_v = 0`). -/

/-- The hook length of a cell, in the kernel's per-cell form `λ_i + λ'_j − j − i − 1`. -/
def hookLen (l : List ℕ) (p : ℕ × ℕ) : ℕ :=
  l.getD p.1 0 + (conj l).getD p.2 0 - p.2 - p.1 - 1

/-- **The hook spectrum** `N_v(λ)`: the number of cells with hook length `v`. -/
noncomputable def hookCount (l : List ℕ) (v : ℕ) : ℕ :=
  ((cells l).filter (fun p => hookLen l p = v)).card

/-- Any single part is at most the size. -/
theorem getD_le_sum (l : List ℕ) (i : ℕ) : l.getD i 0 ≤ l.sum := by
  induction l generalizing i with
  | nil => simp
  | cons a t ih =>
      cases i with
      | zero =>
          rw [List.getD_cons_zero, List.sum_cons]
          exact Nat.le_add_right a t.sum
      | succ i' =>
          rw [List.getD_cons_succ, List.sum_cons]
          exact le_trans (ih i') (Nat.le_add_left _ _)

/-- The cheap hook bound on enumerated partitions: `h(□) ≤ λ_i + λ'_j ≤ 2k`. -/
theorem hookLen_lt_of_mem (k : ℕ) (l : List ℕ) (hl : l ∈ partsOf k) (p : ℕ × ℕ)
    (_ : p ∈ cells l) : hookLen l p < 2 * k + 1 := by
  obtain ⟨hsum, hpos, hsort⟩ := partsOf_facts k l hl
  have h1 : l.getD p.1 0 ≤ k := hsum ▸ getD_le_sum l p.1
  have h2 : (conj l).getD p.2 0 ≤ k := by
    rw [conj_getD l hsort]
    exact le_trans List.countP_le_length (hsum ▸ length_le_sum l hpos)
  unfold hookLen
  omega

/-- **The spectral decomposition of hook statistics**: for every `φ`,
`Σ_v φ(v)·N_v(λ) = Σ_□ φ(h(□))` — fiberwise summation of the cell set over hook values. This is
the exact mechanism by which the ν-system's moments realize the scaffold's hook covariances
(`φ = ln` ↦ `covLnHooks`, `φ = (·)²` ↦ `covHookSq`, `φ = 1` ↦ the zeroth moment below). -/
theorem hookSpectrum_sum (k : ℕ) (l : List ℕ) (hl : l ∈ partsOf k) (φ : ℕ → ℝ) :
    ∑ v ∈ Finset.range (2 * k + 1), φ v * (hookCount l v : ℝ)
      = ∑ p ∈ cells l, φ (hookLen l p) := by
  have h1 : ∀ v ∈ Finset.range (2 * k + 1),
      φ v * (hookCount l v : ℝ)
        = ∑ p ∈ (cells l).filter (fun p => hookLen l p = v), φ (hookLen l p) := by
    intro v _
    rw [Finset.sum_congr rfl (fun p hp => by rw [(Finset.mem_filter.mp hp).2]),
      Finset.sum_const, nsmul_eq_mul]
    unfold hookCount
    ring
  rw [Finset.sum_congr rfl h1]
  exact Finset.sum_fiberwise_of_maps_to
    (fun p hp => Finset.mem_range.mpr (hookLen_lt_of_mem k l hl p hp)) _

/-- Mixed spectrum moment `E₂[N_v·ω₃]`. -/
noncomputable def nuMixedMoment (k v : ℕ) : ℝ :=
  ((partsOf k).map (fun l =>
    tiltZero (sytDim l) * (hookCount l v : ℝ) * (omega3 k l : ℝ))).sum / tiltNormZero k

/-- Spectrum mean `E₂[N_v]`. -/
noncomputable def nuMean (k v : ℕ) : ℝ :=
  ((partsOf k).map (fun l => tiltZero (sytDim l) * (hookCount l v : ℝ))).sum / tiltNormZero k

/-- **The ν-system**: `ν_v = Cov₂(N_v, ω₃)` — the hook-spectrum/content-spread covariances whose
log-moment sign is leg [A2]. -/
noncomputable def nuV (k v : ℕ) : ℝ := nuMixedMoment k v - nuMean k v * tiltedMeanZero k

/-- A `Finset`-indexed family of list sums swaps with the list sum. -/
theorem finset_sum_list_map_sum {ι : Type*} (s : Finset ℕ) (L : List ι) (f : ℕ → ι → ℝ) :
    ∑ v ∈ s, (L.map (f v)).sum = (L.map (fun l => ∑ v ∈ s, f v l)).sum := by
  induction L with
  | nil => simp
  | cons a t ih =>
      simp only [List.map_cons, List.sum_cons, Finset.sum_add_distrib, ih]

/-- The spectrum totals to the size: `Σ_v N_v(λ) = k` (φ = 1 in the spectral decomposition,
plus `|cells| = k`). -/
theorem sum_hookCount (k : ℕ) (l : List ℕ) (hl : l ∈ partsOf k) :
    ∑ v ∈ Finset.range (2 * k + 1), (hookCount l v : ℝ) = (k : ℝ) := by
  have h := hookSpectrum_sum k l hl (fun _ => 1)
  simp only [one_mul] at h
  rw [h, Finset.sum_const, nsmul_eq_mul, mul_one, card_cells l,
    (partsOf_facts k l hl).1]

/-- **The zeroth-moment constraint, Lean-locked**: `Σ_v ν_v = 0` — the spectrum totals to the
constant `k`, and covariance against a constant vanishes. Together with the second moment
(`Σ_v v²·ν_v = Var₂(ω₃) ≥ 0`, via `covHookSq_nonneg`) and the [A2] target
(`Σ_v ln(v)·ν_v ≥ 0 ⇔` leg [A2], via `covLnF_nonpos_iff`), this pins the surviving moment
skeleton's exact shape: a mean-zero signed measure with positive second moment whose log-moment
sign is the open leg. -/
theorem sum_nuV_eq_zero (k : ℕ) : ∑ v ∈ Finset.range (2 * k + 1), nuV k v = 0 := by
  unfold nuV nuMixedMoment nuMean
  rw [Finset.sum_sub_distrib]
  rw [← Finset.sum_div, ← Finset.sum_mul, ← Finset.sum_div]
  rw [finset_sum_list_map_sum, finset_sum_list_map_sum]
  have hω : ((partsOf k).map (fun l => ∑ v ∈ Finset.range (2 * k + 1),
      tiltZero (sytDim l) * (hookCount l v : ℝ) * (omega3 k l : ℝ))).sum
      = (k : ℝ) * tiltOmegaZero k := by
    rw [List.map_congr_left (fun l hl => by
      rw [show (fun v => tiltZero (sytDim l) * (hookCount l v : ℝ) * (omega3 k l : ℝ))
            = (fun v => (tiltZero (sytDim l) * (omega3 k l : ℝ)) * (hookCount l v : ℝ)) from
          funext fun v => by ring, ← Finset.mul_sum, sum_hookCount k l hl] :
      ∀ l ∈ partsOf k, (∑ v ∈ Finset.range (2 * k + 1),
          tiltZero (sytDim l) * (hookCount l v : ℝ) * (omega3 k l : ℝ))
        = tiltZero (sytDim l) * (omega3 k l : ℝ) * (k : ℝ))]
    rw [show (fun l => tiltZero (sytDim l) * (omega3 k l : ℝ) * (k : ℝ))
          = (fun l => (k : ℝ) * (tiltZero (sytDim l) * (omega3 k l : ℝ))) from
        funext fun l => by ring, list_sum_map_mul_left]
    rfl
  have hZ : ((partsOf k).map (fun l => ∑ v ∈ Finset.range (2 * k + 1),
      tiltZero (sytDim l) * (hookCount l v : ℝ))).sum
      = (k : ℝ) * tiltNormZero k := by
    rw [List.map_congr_left (fun l hl => by
      rw [← Finset.mul_sum, sum_hookCount k l hl] :
      ∀ l ∈ partsOf k, (∑ v ∈ Finset.range (2 * k + 1),
          tiltZero (sytDim l) * (hookCount l v : ℝ))
        = tiltZero (sytDim l) * (k : ℝ))]
    rw [show (fun l => tiltZero (sytDim l) * (k : ℝ))
          = (fun l => (k : ℝ) * tiltZero (sytDim l)) from funext fun l => by ring,
      list_sum_map_mul_left]
    rfl
  rw [hω, hZ]
  unfold tiltedMeanZero
  rcases eq_or_ne (tiltNormZero k) 0 with hZ0 | hZ0
  · simp [hZ0]
  · linear_combination (-((k : ℝ) * tiltOmegaZero k * (tiltNormZero k)⁻¹)) * mul_inv_cancel₀ hZ0

/-! ## The spectral links: `Σ v²·ν_v = Cov₂(Σh², ω₃)` and `Σ ln(v)·ν_v = Cov₂(ln ∏h, ω₃)`

The two remaining exact links of the skeleton: instantiating the spectral decomposition at
`φ = (·)²` and `φ = ln` identifies the ν-system's second and log moments with the scaffold's
already-analyzed hook covariances. With them, every constraint and the target itself are
statements **about ν alone**: `Σν_v = 0`, `Σv²ν_v = Var₂(ω₃) ≥ 0`, and [A2] ⇔ `Σln(v)·ν_v ≥ 0`. -/

/-- Hooks are positive on genuine cells (cell bound + its staircase mirror). -/
theorem hookLen_pos (l : List ℕ) (hs : l.Pairwise (· ≥ ·)) (p : ℕ × ℕ) (hp : p ∈ cells l) :
    0 < hookLen l p := by
  rw [mem_cells] at hp
  have hstair : p.1 < l.countP (fun x => decide (p.2 < x)) :=
    (lt_countP_iff l hs p.2 p.1).mpr hp
  unfold hookLen
  rw [conj_getD l hs]
  omega

/-- **The hook is contained in the diagram**: a cell's hook length is at most the size
`n = Σλᵢ`. The hook of `(i,j)` is the disjoint union of its arm `{(i,j′) : j ≤ j′ < λᵢ}` and
its strict leg `{(i′,j) : i < i′ < λ′ⱼ}`, both inside the cell set; counting the union gives
`h(i,j) = (λᵢ − j) + (λ′ⱼ − i − 1) ≤ |cells λ| = n`. This is the first brick of the (TAIL)
carrier method: the extreme case `h = n` forces the hook to *exhaust* the diagram, confining
the carriers of `ν_n` to the hook shapes `(a, 1^{n−a})` — the containment proved here is the
inequality whose equality analysis is that carrier lemma. -/
theorem hookLen_le_sum (l : List ℕ) (hs : l.Pairwise (· ≥ ·)) (p : ℕ × ℕ)
    (hp : p ∈ cells l) : hookLen l p ≤ l.sum := by
  obtain ⟨i, j⟩ := p
  rw [mem_cells] at hp
  have hcol : i < (conj l).getD j 0 := by
    rw [conj_getD l hs]
    exact (lt_countP_iff l hs j i).mpr hp
  have hinj1 : Function.Injective (fun j' : ℕ => (i, j')) := fun a b h => by
    simpa using congrArg Prod.snd h
  have hinj2 : Function.Injective (fun i' : ℕ => (i', j)) := fun a b h => by
    simpa using congrArg Prod.fst h
  have harm : (Finset.Ico j (l.getD i 0)).image (fun j' => (i, j')) ⊆ cells l := by
    intro q hq
    obtain ⟨j', hj', rfl⟩ := Finset.mem_image.mp hq
    rw [mem_cells]
    exact (Finset.mem_Ico.mp hj').2
  have hleg : (Finset.Ioo i ((conj l).getD j 0)).image (fun i' => (i', j)) ⊆ cells l := by
    intro q hq
    obtain ⟨i', hi', rfl⟩ := Finset.mem_image.mp hq
    rw [mem_cells]
    refine (lt_countP_iff l hs j i').mp ?_
    have h2 := (Finset.mem_Ioo.mp hi').2
    rwa [conj_getD l hs] at h2
  have hdisj : Disjoint ((Finset.Ico j (l.getD i 0)).image (fun j' => (i, j')))
      ((Finset.Ioo i ((conj l).getD j 0)).image (fun i' => (i', j))) := by
    rw [Finset.disjoint_left]
    intro q hqa hql
    obtain ⟨j', _, rfl⟩ := Finset.mem_image.mp hqa
    obtain ⟨i', hi', h'⟩ := Finset.mem_image.mp hql
    simp only [Prod.mk.injEq] at h'
    have h1 := (Finset.mem_Ioo.mp hi').1
    omega
  have hcard := Finset.card_le_card (Finset.union_subset harm hleg)
  rw [Finset.card_union_of_disjoint hdisj, card_cells,
      Finset.card_image_of_injective _ hinj1, Finset.card_image_of_injective _ hinj2,
      Nat.card_Ico, Nat.card_Ioo] at hcard
  unfold hookLen
  dsimp only
  omega

/-- The tight hook bound on enumerated partitions: `h(□) ≤ k` (sharpening the cheap `2k`
range bound `hookLen_lt_of_mem`; the classical bound, now proved rather than assumed). -/
theorem hookLen_le_of_mem (k : ℕ) (l : List ℕ) (hl : l ∈ partsOf k) (p : ℕ × ℕ)
    (hp : p ∈ cells l) : hookLen l p ≤ k := by
  obtain ⟨hsum, _, hsort⟩ := partsOf_facts k l hl
  exact hsum ▸ hookLen_le_sum l hsort p hp

/-- **The carrier lemma (equality analysis)**: a hook of maximal length `n = Σλᵢ` forces the
carrier cell to be the corner `(0,0)` and the diagram to be a **hook shape** (every row past the
first has at most one cell, i.e. `λ = (a, 1^c)`). Equality in `hookLen_le_sum`'s containment
means the arm ∪ strict-leg union *is* the cell set; testing the corner against the union pins
`p = (0,0)`, and testing any cell `(i′,1)` with `i′ ≥ 1` (off row 0 and column 0) kills any
non-hook row. This confines the carriers of the top hook statistic `N_n` to the `n` hook shapes
— the Lean form of step 1 of the derived `ν_n` closed form (the (TAIL) first instance). -/
theorem hookShape_of_hookLen_eq_sum (l : List ℕ) (hs : l.Pairwise (· ≥ ·)) (p : ℕ × ℕ)
    (hp : p ∈ cells l) (heq : hookLen l p = l.sum) :
    p = (0, 0) ∧ ∀ i', 1 ≤ i' → l.getD i' 0 ≤ 1 := by
  obtain ⟨i, j⟩ := p
  rw [mem_cells] at hp
  dsimp only at hp
  have hcol : i < (conj l).getD j 0 := by
    rw [conj_getD l hs]
    exact (lt_countP_iff l hs j i).mpr hp
  have hinj1 : Function.Injective (fun j' : ℕ => (i, j')) := fun a b h => by
    simpa using congrArg Prod.snd h
  have hinj2 : Function.Injective (fun i' : ℕ => (i', j)) := fun a b h => by
    simpa using congrArg Prod.fst h
  set armF := (Finset.Ico j (l.getD i 0)).image (fun j' => (i, j')) with harmF
  set legF := (Finset.Ioo i ((conj l).getD j 0)).image (fun i' => (i', j)) with hlegF
  have harm : armF ⊆ cells l := by
    intro q hq
    obtain ⟨j', hj', rfl⟩ := Finset.mem_image.mp hq
    rw [mem_cells]
    exact (Finset.mem_Ico.mp hj').2
  have hleg : legF ⊆ cells l := by
    intro q hq
    obtain ⟨i', hi', rfl⟩ := Finset.mem_image.mp hq
    rw [mem_cells]
    refine (lt_countP_iff l hs j i').mp ?_
    have h2 := (Finset.mem_Ioo.mp hi').2
    rwa [conj_getD l hs] at h2
  have hdisj : Disjoint armF legF := by
    rw [Finset.disjoint_left]
    intro q hqa hql
    obtain ⟨j', _, rfl⟩ := Finset.mem_image.mp hqa
    obtain ⟨i', hi', h'⟩ := Finset.mem_image.mp hql
    simp only [Prod.mk.injEq] at h'
    have h1 := (Finset.mem_Ioo.mp hi').1
    omega
  have hcardU : (armF ∪ legF).card = hookLen l (i, j) := by
    rw [Finset.card_union_of_disjoint hdisj, harmF, hlegF,
        Finset.card_image_of_injective _ hinj1, Finset.card_image_of_injective _ hinj2,
        Nat.card_Ico, Nat.card_Ioo]
    unfold hookLen
    dsimp only
    omega
  have hunion : armF ∪ legF = cells l := by
    refine Finset.eq_of_subset_of_card_le (Finset.union_subset harm hleg) ?_
    rw [hcardU, heq, card_cells]
  have hmem : ∀ a b : ℕ, (a, b) ∈ cells l → (a = i ∧ j ≤ b) ∨ (b = j ∧ i < a) := by
    intro a b hq
    rw [← hunion] at hq
    rcases Finset.mem_union.mp hq with hqa | hql
    · obtain ⟨j', hj', hEq⟩ := Finset.mem_image.mp hqa
      simp only [Prod.mk.injEq] at hEq
      have hlo := (Finset.mem_Ico.mp hj').1
      left; omega
    · obtain ⟨i', hi', hEq⟩ := Finset.mem_image.mp hql
      simp only [Prod.mk.injEq] at hEq
      have hlo := (Finset.mem_Ioo.mp hi').1
      right; omega
  have hilen : i < l.length := by
    by_contra hcon
    rw [List.getD_eq_default _ _ (le_of_not_gt hcon)] at hp
    exact Nat.not_lt_zero j hp
  have hhead : l.getD i 0 ≤ l.getD 0 0 := by
    rw [getD_zero_eq_headD]
    refine mem_le_headD l hs _ ?_
    rw [List.getD_eq_getElem _ _ hilen]
    exact List.getElem_mem hilen
  have h00 : ((0 : ℕ), (0 : ℕ)) ∈ cells l := by
    rw [mem_cells]
    dsimp only
    omega
  have hij0 : i = 0 ∧ j = 0 := by
    rcases hmem 0 0 h00 with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> omega
  obtain ⟨hi0, hj0⟩ := hij0
  refine ⟨by simp only [Prod.mk.injEq]; exact ⟨hi0, hj0⟩, ?_⟩
  intro i' hi'
  by_contra hcon
  push_neg at hcon
  have hc : (i', 1) ∈ cells l := by
    rw [mem_cells]
    exact hcon
  rcases hmem i' 1 hc with ⟨h1, _⟩ | ⟨h1, _⟩ <;> omega

/-- **Converse of the carrier lemma**: on a hook shape (positive parts, at most one cell per row
past the first) the corner's hook exhausts the diagram — `h(0,0) = a + λ′₀ − 1 = a + c = n`.
Together with `hookShape_of_hookLen_eq_sum` this characterizes the carriers of the top hook
statistic `N_n`: they are exactly the corner cells of the `n` hook shapes `(a, 1^{n−a})`. -/
theorem hookLen_corner_of_hookShape (l : List ℕ) (hs : l.Pairwise (· ≥ ·))
    (hpos : ∀ x ∈ l, 0 < x) (hne : l ≠ [])
    (hhook : ∀ i', 1 ≤ i' → l.getD i' 0 ≤ 1) :
    hookLen l (0, 0) = l.sum := by
  have hcount : l.countP (fun x => decide (0 < x)) = l.length :=
    List.countP_eq_length.mpr fun x hx => by simpa using hpos x hx
  have hones : ∀ (t : List ℕ), (∀ x ∈ t, x = 1) → t.sum = t.length := by
    intro t
    induction t with
    | nil => intro _; rfl
    | cons b s ih =>
        intro h
        rw [List.sum_cons, List.length_cons, h b List.mem_cons_self,
            ih (fun x hx => h x (List.mem_cons_of_mem b hx))]
        omega
  obtain ⟨a, t, rfl⟩ : ∃ a t, l = a :: t := by
    cases l with
    | nil => exact absurd rfl hne
    | cons a t => exact ⟨a, t, rfl⟩
  have ht1 : ∀ x ∈ t, x = 1 := by
    intro x hx
    obtain ⟨k, hk, rfl⟩ := List.mem_iff_getElem.mp hx
    have h1 : (a :: t).getD (k + 1) 0 ≤ 1 := hhook (k + 1) (Nat.le_add_left 1 k)
    rw [List.getD_cons_succ, List.getD_eq_getElem _ _ hk] at h1
    have h2 : 0 < t[k] := hpos _ (List.mem_cons_of_mem a hx)
    omega
  unfold hookLen
  dsimp only
  rw [conj_getD _ hs, hcount, List.getD_cons_zero, List.sum_cons, List.length_cons,
      hones t ht1]
  omega

/-- **Carrier confinement, count form (hook shape)**: on a hook shape the top hook statistic is
exactly `N_n = 1` — the corner is the *unique* cell of hook length `n` (existence by
`hookLen_corner_of_hookShape`, uniqueness by the carrier lemma
`hookShape_of_hookLen_eq_sum`). -/
theorem hookCount_sum_of_hookShape (l : List ℕ) (hs : l.Pairwise (· ≥ ·))
    (hpos : ∀ x ∈ l, 0 < x) (hne : l ≠ [])
    (hhook : ∀ i', 1 ≤ i' → l.getD i' 0 ≤ 1) :
    hookCount l l.sum = 1 := by
  have h00cell : ((0 : ℕ), (0 : ℕ)) ∈ cells l := by
    rw [mem_cells]
    dsimp only
    cases l with
    | nil => exact absurd rfl hne
    | cons a t => simpa using hpos a List.mem_cons_self
  unfold hookCount
  rw [Finset.card_eq_one]
  refine ⟨((0 : ℕ), (0 : ℕ)), ?_⟩
  rw [Finset.eq_singleton_iff_unique_mem]
  constructor
  · rw [Finset.mem_filter]
    exact ⟨h00cell, hookLen_corner_of_hookShape l hs hpos hne hhook⟩
  · intro p hp
    rw [Finset.mem_filter] at hp
    exact (hookShape_of_hookLen_eq_sum l hs p hp.1 hp.2).1

/-- **Carrier confinement, count form (non-hook shape)**: off the hook shapes the top hook
statistic vanishes, `N_n = 0` — a cell of hook length `n` would force the hook shape by the
carrier lemma. -/
theorem hookCount_sum_of_not_hookShape (l : List ℕ) (hs : l.Pairwise (· ≥ ·))
    (hnot : ¬ ∀ i', 1 ≤ i' → l.getD i' 0 ≤ 1) :
    hookCount l l.sum = 0 := by
  unfold hookCount
  rw [Finset.card_eq_zero, Finset.eq_empty_iff_forall_notMem]
  intro p hp
  rw [Finset.mem_filter] at hp
  exact hnot (hookShape_of_hookLen_eq_sum l hs p hp.1 hp.2).2

/-- `getD` on a replicate list, in range. -/
theorem getD_replicate_of_lt (x d : ℕ) : ∀ n i, i < n → (List.replicate n x).getD i d = x := by
  intro n
  induction n with
  | zero => intro i h; exact absurd h (Nat.not_lt_zero i)
  | succ n ih =>
      intro i h
      cases i with
      | zero => rw [List.replicate_succ, List.getD_cons_zero]
      | succ i' =>
          rw [List.replicate_succ, List.getD_cons_succ]
          exact ih i' (Nat.lt_of_succ_lt_succ h)

/-- **Content square of a hook shape** `(a, 1^c)`: row 0 contributes the squares of the arm
contents `0, …, a−1`; the column cells `(i,0)`, `1 ≤ i ≤ c`, contribute `(−i)² = i²`. This is
step 2 of the (TAIL) first-instance derivation (`ω₃ = Q(a−1) + Q(c) − C(n,2)` after subtracting
the center term). -/
theorem contentSq_hookShape (a c : ℕ) :
    contentSq (a :: List.replicate c 1)
      = (∑ j ∈ Finset.range a, ((j : ℤ)) ^ 2) + ∑ i ∈ Finset.range c, ((i : ℤ) + 1) ^ 2 := by
  rw [contentSq_eq_finset_sum]
  have hlen : (a :: List.replicate c 1).length = c + 1 := by
    rw [List.length_cons, List.length_replicate]
  rw [hlen, Finset.sum_range_succ']
  rw [add_comm (∑ j ∈ Finset.range a, ((j : ℤ)) ^ 2)]
  congr 1
  refine Finset.sum_congr rfl fun i hi => ?_
  have hgd : (a :: List.replicate c 1).getD (i + 1) 0 = 1 := by
    rw [List.getD_cons_succ]
    exact getD_replicate_of_lt 1 0 c i (Finset.mem_range.mp hi)
  rw [hgd, Finset.sum_range_one]
  push_cast
  ring

/-- Division-free sum of squares: `6·Σ_{j<m} j² = (m−1)·m·(2m−1)` in `ℤ` — the polynomial
evaluation of the hook-shape content data (`Q(m) = Σ_{t≤m} t²` in the audit's notation is
`Σ_{j<m+1} j²` here). -/
theorem six_mul_sum_range_sq (m : ℕ) :
    6 * ∑ j ∈ Finset.range m, ((j : ℤ)) ^ 2 = ((m : ℤ) - 1) * m * (2 * m - 1) := by
  induction m with
  | zero => simp
  | succ m ih =>
      rw [Finset.sum_range_succ, mul_add, ih]
      push_cast
      ring

/-- Hook shapes are weakly decreasing. -/
theorem sorted_hookShape (a c : ℕ) (ha : 1 ≤ a) :
    (a :: List.replicate c 1).Pairwise (· ≥ ·) := by
  rw [List.pairwise_cons]
  refine ⟨fun b hb => le_trans (le_of_eq (List.eq_of_mem_replicate hb)) ha, ?_⟩
  induction c with
  | zero => exact List.Pairwise.nil
  | succ c ih =>
      rw [List.replicate_succ, List.pairwise_cons]
      exact ⟨fun b hb => le_of_eq (List.eq_of_mem_replicate hb), ih⟩

/-- The size of a hook shape is `a + c`. -/
theorem sum_replicate_one : ∀ c : ℕ, (List.replicate c 1).sum = c := by
  intro c
  induction c with
  | zero => rfl
  | succ c ih =>
      rw [List.replicate_succ, List.sum_cons, ih]
      omega

/-- Descending-factor product: `∏_{j<m} (m − j) = m!`. -/
theorem prod_range_sub_eq_factorial : ∀ m : ℕ, (∏ j ∈ Finset.range m, (m - j)) = m.factorial := by
  intro m
  induction m with
  | zero => rfl
  | succ m ih =>
      rw [Finset.prod_range_succ']
      have hshift : (∏ j ∈ Finset.range m, (m + 1 - (j + 1))) = ∏ j ∈ Finset.range m, (m - j) :=
        Finset.prod_congr rfl fun j _ => by omega
      rw [hshift, ih, Nat.factorial_succ, Nat.sub_zero, Nat.mul_comm]

/-- `hookProd` as a nested `Finset.range` product (row-structured form). -/
theorem hookProd_eq_finset_prod (l : List ℕ) :
    hookProd l = ∏ i ∈ Finset.range l.length, ∏ j ∈ Finset.range (l.getD i 0),
      (l.getD i 0 + (conj l).getD j 0 - j - i - 1) := by
  unfold hookProd
  rw [list_prod_map_range]
  exact Finset.prod_congr rfl fun i _ => list_prod_map_range _ _

/-- **Hook product of a hook shape** `(a, 1^c)`: the corner hook is `a + c = n`, the arm hooks
descend `a−1, …, 1`, the leg hooks descend `c, …, 1` — so `∏h = n·(a−1)!·c!`. Step 2 of the
(TAIL) first-instance derivation. -/
theorem hookProd_hookShape (a c : ℕ) (ha : 1 ≤ a) :
    hookProd (a :: List.replicate c 1) = (a + c) * (a - 1).factorial * c.factorial := by
  obtain ⟨b, rfl⟩ : ∃ b, a = b + 1 := ⟨a - 1, by omega⟩
  simp only [Nat.add_sub_cancel]
  have hsorted : ((b + 1) :: List.replicate c 1).Pairwise (· ≥ ·) :=
    sorted_hookShape (b + 1) c (Nat.succ_le_succ (Nat.zero_le b))
  have hcj0 : (conj ((b + 1) :: List.replicate c 1)).getD 0 0 = c + 1 := by
    rw [conj_getD _ hsorted]
    have hall : ∀ x ∈ (b + 1) :: List.replicate c 1, (fun x => decide (0 < x)) x = true := by
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hxr
      · simp
      · rw [List.eq_of_mem_replicate hxr]; decide
    rw [List.countP_eq_length.mpr hall, List.length_cons, List.length_replicate]
  have hcjj : ∀ j, 1 ≤ j → j < b + 1 →
      (conj ((b + 1) :: List.replicate c 1)).getD j 0 = 1 := by
    intro j hj1 hjb
    rw [conj_getD _ hsorted, List.countP_cons]
    have hz : (List.replicate c 1).countP (fun x => decide (j < x)) = 0 := by
      rw [List.countP_eq_zero]
      intro x hx
      rw [List.eq_of_mem_replicate hx]
      simp only [decide_eq_true_eq]
      omega
    rw [hz]
    simp [hjb]
  rw [hookProd_eq_finset_prod, List.length_cons, List.length_replicate,
      Finset.prod_range_succ']
  have hrows : ∀ i ∈ Finset.range c,
      (∏ j ∈ Finset.range (((b + 1) :: List.replicate c 1).getD (i + 1) 0),
        (((b + 1) :: List.replicate c 1).getD (i + 1) 0
          + (conj ((b + 1) :: List.replicate c 1)).getD j 0 - j - (i + 1) - 1))
      = c - i := by
    intro i hi
    have hgd : ((b + 1) :: List.replicate c 1).getD (i + 1) 0 = 1 := by
      rw [List.getD_cons_succ]
      exact getD_replicate_of_lt 1 0 c i (Finset.mem_range.mp hi)
    rw [hgd, Finset.prod_range_one, hcj0]
    omega
  rw [Finset.prod_congr rfl hrows, prod_range_sub_eq_factorial]
  have hrow0 :
      (∏ j ∈ Finset.range (((b + 1) :: List.replicate c 1).getD 0 0),
        (((b + 1) :: List.replicate c 1).getD 0 0
          + (conj ((b + 1) :: List.replicate c 1)).getD j 0 - j - 0 - 1))
      = (b + 1 + c) * b.factorial := by
    rw [List.getD_cons_zero, Finset.prod_range_succ']
    have hgj : ∀ j ∈ Finset.range b,
        (b + 1 + (conj ((b + 1) :: List.replicate c 1)).getD (j + 1) 0 - (j + 1) - 0 - 1)
        = b - j := by
      intro j hj
      rw [hcjj (j + 1) (Nat.le_add_left 1 j) (Nat.succ_lt_succ (Finset.mem_range.mp hj))]
      omega
    rw [Finset.prod_congr rfl hgj, prod_range_sub_eq_factorial, hcj0]
    have hg0 : b + 1 + (c + 1) - 0 - 0 - 1 = b + 1 + c := by omega
    rw [hg0, Nat.mul_comm]
  rw [hrow0]
  ring

/-! ### The hook-shape family inside `partsOf`

Step 3 of the (TAIL) first-instance derivation: the carrier confinement is a statement about
*individual* diagrams (`hookCount_sum_of_hookShape` / `_of_not_hookShape`); to turn it into a
statement about the Plancherel sum one needs the hook shapes as an explicit, nodup sub-family of
the enumerator `partsOf k`, plus the converse structural fact that a sorted positive list whose
rows past the first are all `≤ 1` **is** one of them. -/

/-- The `k` hook shapes of size `k`, enumerated by arm length `a = i + 1`. -/
def hookShapes (k : ℕ) : List (List ℕ) :=
  (List.range k).map (fun i => (i + 1) :: List.replicate (k - 1 - i) 1)

/-- Each enumerated hook shape has size `k`. -/
theorem hookShape_sum (k i : ℕ) (hi : i < k) :
    ((i + 1) :: List.replicate (k - 1 - i) 1).sum = k := by
  rw [List.sum_cons, sum_replicate_one]
  omega

/-- Every hook shape is a genuine member of the partition enumerator. -/
theorem hookShape_mem_partsOf (k i : ℕ) (hi : i < k) :
    ((i + 1) :: List.replicate (k - 1 - i) 1) ∈ partsOf k := by
  apply mem_partsFuel _ k k k (hookShape_sum k i hi)
  · intro x hx
    rcases List.mem_cons.mp hx with rfl | hxr
    · omega
    · rw [List.eq_of_mem_replicate hxr]; omega
  · intro x hx
    rcases List.mem_cons.mp hx with rfl | hxr
    · omega
    · rw [List.eq_of_mem_replicate hxr]; omega
  · exact sorted_hookShape (i + 1) (k - 1 - i) (Nat.succ_le_succ (Nat.zero_le i))
  · rw [List.length_cons, List.length_replicate]; omega

/-- The hook-shape enumeration has no duplicates (the arm length is the head). -/
theorem hookShapes_nodup (k : ℕ) : (hookShapes k).Nodup := by
  unfold hookShapes
  refine List.Nodup.map ?_ (List.nodup_range)
  intro a b hab
  simp only [List.cons.injEq] at hab
  omega

/-- **Converse structural fact**: a nonempty list all of whose rows past the first are `≤ 1`, with
positive entries, *is* the hook shape `(head, 1^{len−1})`. Together with the carrier lemma this
makes "is a hook shape" (a `getD` condition) and "belongs to `hookShapes`" (an enumeration
condition) interchangeable. -/
theorem eq_hookShape_of_rows_le_one (l : List ℕ) (hpos : ∀ x ∈ l, 0 < x) (hne : l ≠ [])
    (hhook : ∀ i', 1 ≤ i' → l.getD i' 0 ≤ 1) :
    l = l.headD 0 :: List.replicate (l.length - 1) 1 := by
  obtain ⟨a, t, rfl⟩ : ∃ a t, l = a :: t := by
    cases l with
    | nil => exact absurd rfl hne
    | cons a t => exact ⟨a, t, rfl⟩
  have ht : t = List.replicate t.length 1 := by
    refine (List.eq_replicate_iff.mpr ⟨rfl, fun b hb => ?_⟩)
    obtain ⟨j, hj, rfl⟩ := List.mem_iff_getElem.mp hb
    have h1 : (a :: t).getD (j + 1) 0 ≤ 1 := hhook (j + 1) (Nat.le_add_left 1 j)
    rw [List.getD_cons_succ, List.getD_eq_getElem _ _ hj] at h1
    have h2 : 0 < t[j] := hpos _ (List.mem_cons_of_mem a hb)
    omega
  simp only [List.headD_cons, List.length_cons, Nat.add_sub_cancel]
  exact congrArg (fun s => a :: s) ht

/-- A hook-shaped member of `partsOf k` is in the enumeration `hookShapes k`. -/
theorem mem_hookShapes_of_rows_le_one (k : ℕ) (l : List ℕ) (hl : l ∈ partsOf k) (hk : 1 ≤ k)
    (hhook : ∀ i', 1 ≤ i' → l.getD i' 0 ≤ 1) : l ∈ hookShapes k := by
  obtain ⟨hsum, hpos, _⟩ := partsOf_facts k l hl
  have hne : l ≠ [] := by
    intro h
    rw [h, List.sum_nil] at hsum
    omega
  have heq := eq_hookShape_of_rows_le_one l hpos hne hhook
  have hlen : 1 ≤ l.length := by
    cases l with
    | nil => exact absurd rfl hne
    | cons _ _ => simp
  have hhd : l.headD 0 + (l.length - 1) = k := by
    have := congrArg List.sum heq
    rw [List.sum_cons, sum_replicate_one] at this
    omega
  have hpos' : 0 < l.headD 0 := by
    cases l with
    | nil => exact absurd rfl hne
    | cons a t => exact hpos a List.mem_cons_self
  unfold hookShapes
  refine List.mem_map.mpr ⟨l.headD 0 - 1, List.mem_range.mpr (by omega), ?_⟩
  have h1 : l.headD 0 - 1 + 1 = l.headD 0 := by omega
  have h2 : k - 1 - (l.headD 0 - 1) = l.length - 1 := by omega
  rw [h1, h2]
  exact heq.symm

/-- **SYT dimension of a hook shape**: `f^{(a,1^c)} = C(n−1, a−1)` with `n = a + c` — the
hook-length formula evaluated on the hook-shape data. Step 2 of the (TAIL) first-instance
derivation, feeding the binomial-square sums. -/
theorem sytDim_hookShape (a c : ℕ) (ha : 1 ≤ a) :
    sytDim (a :: List.replicate c 1) = Nat.choose (a + c - 1) (a - 1) := by
  obtain ⟨b, rfl⟩ : ∃ b, a = b + 1 := ⟨a - 1, by omega⟩
  simp only [Nat.add_sub_cancel]
  have h1 : b + 1 + c - 1 = b + c := by omega
  rw [h1]
  unfold sytDim
  rw [List.sum_cons, sum_replicate_one,
      hookProd_hookShape (b + 1) c (Nat.succ_le_succ (Nat.zero_le b))]
  simp only [Nat.add_sub_cancel]
  rw [Nat.choose_eq_factorial_div_factorial (by omega : b ≤ b + c)]
  have h2 : b + c - b = c := by omega
  rw [h2]
  have h3 : b + 1 + c = (b + c) + 1 := by omega
  rw [h3, Nat.factorial_succ, Nat.mul_assoc]
  exact Nat.mul_div_mul_left _ _ (Nat.succ_pos _)

/-- **Step 3 (the Plancherel restriction)**: a weight vanishing off the hook shapes may be summed
over the explicit `k`-element family `hookShapes k` instead of the whole enumerator `partsOf k`.
Both lists are nodup (`partsFuel_nodup`, `hookShapes_nodup`) and the family embeds
(`hookShape_mem_partsOf`), so this is `Finset.sum_subset` transported along `List.sum_toFinset`. -/
theorem sum_partsOf_eq_sum_hookShapes (k : ℕ) (g : List ℕ → ℝ)
    (hg : ∀ l ∈ partsOf k, l ∉ hookShapes k → g l = 0) :
    ((partsOf k).map g).sum = ((hookShapes k).map g).sum := by
  have hnd : (partsOf k).Nodup := partsFuel_nodup k k k
  rw [← List.sum_toFinset g hnd, ← List.sum_toFinset g (hookShapes_nodup k)]
  refine (Finset.sum_subset ?_ ?_).symm
  · intro x hx
    rw [List.mem_toFinset] at hx ⊢
    obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hx
    exact hookShape_mem_partsOf k i (List.mem_range.mp hi)
  · intro x hx hnx
    rw [List.mem_toFinset] at hx
    rw [List.mem_toFinset] at hnx
    exact hg x hx hnx

/-- The top hook statistic vanishes off the hook shapes, *as members of the enumerator*: the
`getD`-level carrier lemma transported to the enumeration via `mem_hookShapes_of_rows_le_one`. -/
theorem hookCount_top_eq_zero_of_not_mem (k : ℕ) (hk : 1 ≤ k) (l : List ℕ) (hl : l ∈ partsOf k)
    (hnm : l ∉ hookShapes k) : hookCount l k = 0 := by
  obtain ⟨hsum, _, hsort⟩ := partsOf_facts k l hl
  have hnot : ¬ ∀ i', 1 ≤ i' → l.getD i' 0 ≤ 1 := fun h =>
    hnm (mem_hookShapes_of_rows_le_one k l hl hk h)
  have := hookCount_sum_of_not_hookShape l hsort hnot
  rwa [hsum] at this

/-- The top hook statistic is `1` on every enumerated hook shape. -/
theorem hookCount_top_eq_one_mem (k i : ℕ) (hi : i < k) :
    hookCount ((i + 1) :: List.replicate (k - 1 - i) 1) k = 1 := by
  have hsorted := sorted_hookShape (i + 1) (k - 1 - i) (Nat.succ_le_succ (Nat.zero_le i))
  have hpos : ∀ x ∈ (i + 1) :: List.replicate (k - 1 - i) 1, 0 < x := by
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hxr
    · omega
    · rw [List.eq_of_mem_replicate hxr]; omega
  have hhook : ∀ i', 1 ≤ i' →
      ((i + 1) :: List.replicate (k - 1 - i) 1).getD i' 0 ≤ 1 := by
    intro i' hi'
    obtain ⟨j, rfl⟩ : ∃ j, i' = j + 1 := ⟨i' - 1, by omega⟩
    rw [List.getD_cons_succ]
    by_cases hj : j < k - 1 - i
    · rw [getD_replicate_of_lt 1 0 (k - 1 - i) j hj]
    · rw [List.getD_eq_default _ _ (by rw [List.length_replicate]; omega)]
      omega
  have := hookCount_sum_of_hookShape _ hsorted hpos (by simp) hhook
  rwa [hookShape_sum k i hi] at this

/-- **The top mixed moment restricts to the hook shapes.** Combining the carrier confinement
(`N_k = 1` on hook shapes, `0` elsewhere) with the enumeration transfer: the `v = k` numerator of
the ν-system is a sum over the `k` hook shapes alone. This is the wiring step that turns the
per-diagram carrier lemma into the classical single-index sum of the (TAIL) first instance. -/
theorem top_mixedMoment_eq_hookShapes_sum (k : ℕ) (hk : 1 ≤ k) :
    ((partsOf k).map
        (fun l => tiltZero (sytDim l) * (hookCount l k : ℝ) * (omega3 k l : ℝ))).sum
      = ((hookShapes k).map (fun l => tiltZero (sytDim l) * (omega3 k l : ℝ))).sum := by
  rw [sum_partsOf_eq_sum_hookShapes k _ (fun l hl hnm => by
    rw [hookCount_top_eq_zero_of_not_mem k hk l hl hnm]
    push_cast
    ring)]
  unfold hookShapes
  rw [List.map_map, List.map_map]
  refine congrArg List.sum (List.map_congr_left fun i hi => ?_)
  simp only [Function.comp_apply]
  rw [hookCount_top_eq_one_mem k i (List.mem_range.mp hi)]
  push_cast
  ring

/-- Index shift for the column contents: `Σ_{t<c} (t+1)² = Σ_{j<c+1} j²`. -/
theorem sum_range_succ_shift (c : ℕ) :
    ∑ i ∈ Finset.range c, ((i : ℤ) + 1) ^ 2 = ∑ j ∈ Finset.range (c + 1), ((j : ℤ)) ^ 2 := by
  rw [Finset.sum_range_succ']
  simp

/-- `2·C(k,2) = k(k−1)` — the `ℕ`-division in `omega3`'s centre term is exact. -/
theorem two_mul_choose_two (k : ℕ) : 2 * (k * (k - 1) / 2) = k * (k - 1) := by
  cases k with
  | zero => rfl
  | succ r =>
      simp only [Nat.add_sub_cancel]
      rw [Nat.mul_comm (r + 1) r]
      exact Nat.mul_div_cancel' (Even.two_dvd (Nat.even_mul_succ_self r))

/-- **The bracket-arithmetic hinge**: on the hook shape with arm `a = i+1` and leg `c = k−1−i`,
six times the 3-cycle eigenvalue is the quadratic the collapse consumes,

`6·ω₃ = 2k·(3i² − 3(k−1)i + (k−1)(k−2))`.

The cubic terms of the arm and leg content sums cancel identically — this is the cancellation
recorded in `BinomialSquareSums`, here proved at the level of the diagram data
(`contentSq_hookShape` + `six_mul_sum_range_sq`). -/
theorem six_mul_omega3_hookShape (k i : ℕ) (hi : i < k) :
    6 * (omega3 k ((i + 1) :: List.replicate (k - 1 - i) 1) : ℤ)
      = 2 * (k : ℤ) * (3 * (i : ℤ) ^ 2 - 3 * ((k : ℤ) - 1) * (i : ℤ)
          + ((k : ℤ) - 1) * ((k : ℤ) - 2)) := by
  have harm : 6 * ∑ j ∈ Finset.range (i + 1), ((j : ℤ)) ^ 2
      = (i : ℤ) * ((i : ℤ) + 1) * (2 * (i : ℤ) + 1) := by
    rw [six_mul_sum_range_sq (i + 1)]
    push_cast
    ring
  have hleg : 6 * ∑ t ∈ Finset.range (k - 1 - i), ((t : ℤ) + 1) ^ 2
      = ((k : ℤ) - 1 - (i : ℤ)) * ((k : ℤ) - (i : ℤ)) * (2 * ((k : ℤ) - 1 - (i : ℤ)) + 1) := by
    rw [sum_range_succ_shift, six_mul_sum_range_sq (k - 1 - i + 1)]
    have hc : ((k - 1 - i : ℕ) : ℤ) = (k : ℤ) - 1 - (i : ℤ) := by
      have : i + 1 ≤ k := hi
      push_cast [Nat.cast_sub (by omega : i ≤ k - 1), Nat.cast_sub (by omega : 1 ≤ k)]
      ring
    push_cast [hc]
    ring
  have hcentre : ((k * (k - 1) / 2 : ℕ) : ℤ) * 2 = (k : ℤ) * ((k : ℤ) - 1) := by
    cases k with
    | zero => simp
    | succ r =>
        have h2 := two_mul_choose_two (r + 1)
        simp only [Nat.add_sub_cancel] at h2
        have hZ : (2 : ℤ) * (((r + 1) * r / 2 : ℕ) : ℤ) = ((r : ℤ) + 1) * (r : ℤ) := by
          exact_mod_cast congrArg (fun n : ℕ => (n : ℤ)) h2
        simp only [Nat.add_sub_cancel]
        push_cast
        linarith
  unfold omega3
  rw [contentSq_hookShape (i + 1) (k - 1 - i)]
  have hexp : (6 : ℤ) * ((∑ j ∈ Finset.range (i + 1), ((j : ℤ)) ^ 2)
        + ∑ t ∈ Finset.range (k - 1 - i), ((t : ℤ) + 1) ^ 2
        - ((k * (k - 1) / 2 : ℕ) : ℤ))
      = (6 * ∑ j ∈ Finset.range (i + 1), ((j : ℤ)) ^ 2)
        + (6 * ∑ t ∈ Finset.range (k - 1 - i), ((t : ℤ) + 1) ^ 2)
        - 3 * (((k * (k - 1) / 2 : ℕ) : ℤ) * 2) := by ring
  rw [hexp, harm, hleg, hcentre]
  have hik : (i : ℤ) + 1 ≤ (k : ℤ) := by exact_mod_cast hi
  ring

/-- `IdentityI.sumSqHooks` as a cell-set sum of the kernel-form hook (the two per-cell
ℕ-subtraction forms agree on genuine cells, as in `hookProd_eq_prodHooks`). -/
theorem sumSqHooks_eq_sum_cells (l : List ℕ) (hs : l.Pairwise (· ≥ ·)) :
    QOU.BraidKnot.IdentityI.sumSqHooks l = ∑ p ∈ cells l, (hookLen l p : ℤ) ^ 2 := by
  have hcells : (∑ p ∈ cells l, (hookLen l p : ℤ) ^ 2)
      = ∑ i ∈ Finset.range l.length, ∑ j ∈ Finset.range (l.getD i 0),
          (hookLen l (i, j) : ℤ) ^ 2 := by
    unfold cells
    rw [Finset.sum_biUnion (fun x _ y _ hxy => Finset.disjoint_left.mpr (by
        rintro p hp hq
        obtain ⟨j, _, rfl⟩ := Finset.mem_map.mp hp
        obtain ⟨j', _, h'⟩ := Finset.mem_map.mp hq
        exact hxy (by simpa using (congrArg Prod.fst h').symm)))]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.sum_map]
    simp only [Function.Embedding.coeFn_mk]
  rw [hcells]
  unfold QOU.BraidKnot.IdentityI.sumSqHooks
  rw [list_sum_map_range]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [list_sum_map_range]
  refine Finset.sum_congr rfl fun j hj => ?_
  rw [Finset.mem_range] at hj
  have hstair : i < l.countP (fun x => decide (j < x)) := (lt_countP_iff l hs j i).mpr hj
  have hcell : (l.getD i 0 - j) + (QOU.BraidKnot.IdentityI.colLen l j - i) - 1
      = hookLen l (i, j) := by
    show (l.getD i 0 - j) + (QOU.BraidKnot.IdentityI.colLen l j - i) - 1
        = l.getD i 0 + (conj l).getD j 0 - j - i - 1
    rw [YoungDiagramKernelDimPos.colLen_eq_countP l j, conj_getD l hs j]
    omega
  rw [hcell]


/-- Spectral instance `φ = (·)²`: `Σ_v v²·N_v = Σ_□h²` per diagram. -/
theorem spectral_sq (k : ℕ) (l : List ℕ) (hl : l ∈ partsOf k) :
    ∑ v ∈ Finset.range (2 * k + 1), ((v : ℝ)) ^ 2 * (hookCount l v : ℝ)
      = (QOU.BraidKnot.IdentityI.sumSqHooks l : ℝ) := by
  have hsort := (partsOf_facts k l hl).2.2
  rw [hookSpectrum_sum k l hl (fun v => ((v : ℝ)) ^ 2),
    sumSqHooks_eq_sum_cells l hsort]
  push_cast
  rfl


/-- Generic diagram-statistic covariance `Cov₂(S, ω₃)` (the shape shared by `covHookSq`,
`covLnHooks`, and the ν-moment sums). -/
noncomputable def covStat (k : ℕ) (S : List ℕ → ℝ) : ℝ :=
  ((partsOf k).map (fun l => tiltZero (sytDim l) * S l * (omega3 k l : ℝ))).sum / tiltNormZero k
    - ((partsOf k).map (fun l => tiltZero (sytDim l) * S l)).sum / tiltNormZero k
      * tiltedMeanZero k

/-- `covStat` respects member-wise equality of statistics. -/
theorem covStat_congr (k : ℕ) {S1 S2 : List ℕ → ℝ}
    (h : ∀ l ∈ partsOf k, S1 l = S2 l) : covStat k S1 = covStat k S2 := by
  unfold covStat
  rw [List.map_congr_left (fun l hl => by rw [h l hl] :
        ∀ l ∈ partsOf k, tiltZero (sytDim l) * S1 l * (omega3 k l : ℝ)
          = tiltZero (sytDim l) * S2 l * (omega3 k l : ℝ)),
      List.map_congr_left (fun l hl => by rw [h l hl] :
        ∀ l ∈ partsOf k, tiltZero (sytDim l) * S1 l = tiltZero (sytDim l) * S2 l)]

/-- **Weighted ν-sums are statistic covariances**: for every weight `φ`,
`Σ_v φ(v)·ν_v = Cov₂(Σ_v φ(v)·N_v, ω₃)` — covariance is linear in the statistic, and the
`v`-sum assembles the diagram statistic `Σ_v φ(v)·N_v(λ)`. -/
theorem sum_weighted_nuV (k : ℕ) (φ : ℕ → ℝ) :
    ∑ v ∈ Finset.range (2 * k + 1), φ v * nuV k v
      = covStat k (fun l => ∑ v ∈ Finset.range (2 * k + 1), φ v * (hookCount l v : ℝ)) := by
  unfold nuV nuMixedMoment nuMean covStat
  rw [Finset.sum_congr rfl (fun v _ => by ring :
      ∀ v ∈ Finset.range (2 * k + 1),
        φ v * (((partsOf k).map (fun l =>
            tiltZero (sytDim l) * (hookCount l v : ℝ) * (omega3 k l : ℝ))).sum / tiltNormZero k
          - ((partsOf k).map (fun l =>
              tiltZero (sytDim l) * (hookCount l v : ℝ))).sum / tiltNormZero k
            * tiltedMeanZero k)
        = (φ v * ((partsOf k).map (fun l =>
            tiltZero (sytDim l) * (hookCount l v : ℝ) * (omega3 k l : ℝ))).sum) / tiltNormZero k
          - (φ v * ((partsOf k).map (fun l =>
              tiltZero (sytDim l) * (hookCount l v : ℝ))).sum) / tiltNormZero k
            * tiltedMeanZero k),
    Finset.sum_sub_distrib, ← Finset.sum_div, ← Finset.sum_mul, ← Finset.sum_div]
  rw [show (fun v => φ v * ((partsOf k).map (fun l =>
        tiltZero (sytDim l) * (hookCount l v : ℝ) * (omega3 k l : ℝ))).sum)
      = (fun v => ((partsOf k).map (fun l =>
          φ v * (tiltZero (sytDim l) * (hookCount l v : ℝ) * (omega3 k l : ℝ)))).sum) from
    funext fun v => (list_sum_map_mul_left _ _ _).symm]
  rw [show (fun v => φ v * ((partsOf k).map (fun l =>
        tiltZero (sytDim l) * (hookCount l v : ℝ))).sum)
      = (fun v => ((partsOf k).map (fun l =>
          φ v * (tiltZero (sytDim l) * (hookCount l v : ℝ)))).sum) from
    funext fun v => (list_sum_map_mul_left _ _ _).symm]
  rw [finset_sum_list_map_sum, finset_sum_list_map_sum]
  rw [List.map_congr_left (fun l _ => by
      rw [show (fun v => φ v * (tiltZero (sytDim l) * (hookCount l v : ℝ) * (omega3 k l : ℝ)))
            = (fun v => (tiltZero (sytDim l) * (omega3 k l : ℝ))
                * (φ v * (hookCount l v : ℝ))) from funext fun v => by ring,
        ← Finset.mul_sum]
      ring :
    ∀ l ∈ partsOf k, (∑ v ∈ Finset.range (2 * k + 1),
        φ v * (tiltZero (sytDim l) * (hookCount l v : ℝ) * (omega3 k l : ℝ)))
      = tiltZero (sytDim l) * (∑ v ∈ Finset.range (2 * k + 1),
          φ v * (hookCount l v : ℝ)) * (omega3 k l : ℝ))]
  rw [List.map_congr_left (fun l _ => by
      rw [show (fun v => φ v * (tiltZero (sytDim l) * (hookCount l v : ℝ)))
            = (fun v => tiltZero (sytDim l) * (φ v * (hookCount l v : ℝ))) from
          funext fun v => by ring,
        ← Finset.mul_sum] :
    ∀ l ∈ partsOf k, (∑ v ∈ Finset.range (2 * k + 1),
        φ v * (tiltZero (sytDim l) * (hookCount l v : ℝ)))
      = tiltZero (sytDim l) * (∑ v ∈ Finset.range (2 * k + 1), φ v * (hookCount l v : ℝ)))]

/-- **The ν-system's second moment is the proved variance**:
`Σ_v v²·ν_v = Cov₂(Σh², ω₃) (= Var₂(ω₃))`. -/
theorem sum_sq_nuV (k : ℕ) :
    ∑ v ∈ Finset.range (2 * k + 1), ((v : ℝ)) ^ 2 * nuV k v = covHookSq k := by
  rw [sum_weighted_nuV k (fun v => ((v : ℝ)) ^ 2),
    covStat_congr k (fun l hl => spectral_sq k l hl)]
  rfl

/-- `Σ_v v²·ν_v ≥ 0` — the positive-second-moment constraint in pure ν-form. -/
theorem sum_sq_nuV_nonneg (k : ℕ) :
    0 ≤ ∑ v ∈ Finset.range (2 * k + 1), ((v : ℝ)) ^ 2 * nuV k v := by
  rw [sum_sq_nuV]
  exact covHookSq_nonneg k


/-- No hooks of length zero: the `v = 0` fiber of the spectrum is empty. -/
theorem hookCount_zero (l : List ℕ) (hs : l.Pairwise (· ≥ ·)) : hookCount l 0 = 0 := by
  unfold hookCount
  rw [Finset.card_eq_zero]
  exact Finset.filter_eq_empty_iff.mpr fun p hp => (hookLen_pos l hs p hp).ne'

/-- The ν-system vanishes at `v = 0`. -/
theorem nuV_zero (k : ℕ) : nuV k 0 = 0 := by
  unfold nuV nuMixedMoment nuMean
  rw [List.map_congr_left (fun l hl => by
      rw [hookCount_zero l (partsOf_facts k l hl).2.2]
      push_cast
      ring :
    ∀ l ∈ partsOf k, tiltZero (sytDim l) * (hookCount l 0 : ℝ) * (omega3 k l : ℝ) = 0)]
  rw [List.map_congr_left (fun l hl => by
      rw [hookCount_zero l (partsOf_facts k l hl).2.2]
      push_cast
      ring :
    ∀ l ∈ partsOf k, tiltZero (sytDim l) * (hookCount l 0 : ℝ) = 0)]
  simp


end QOU.BraidsAndKnots.YoungDiagramKernelPincer
