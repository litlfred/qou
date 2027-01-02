import QOU.FluidDynamics.q_ns_qlegendre_dissipation_window
import Mathlib.Algebra.BigOperators.Intervals

/-!
# QOU.FluidDynamics.q_ns_chain_cut_flux — energy flux across a cut in a forward
transfer chain (q-NS Part A, qou-q3dc / qou-pa7n)

**Scope.** *Within a QOU.* This file is algebra about a **model**: `N` Galerkin
modes exchanging energy through pairwise transfers `τ i l` from mode `i` to mode
`l > i`. Nothing here identifies `τ` with the q-NS nonlinearity: the corpus does
not yet define the q-NS advection on `O_q(SU(2))` (`q_ns_block_pair_cascade`,
"Not established"). The file does not prove Part A of `conj:regularity-breakdown`.

## Why this model

`q_ns_block_pair_cascade` shows that on ζ-monomials the candidate triad coupling
`(a, b) ↦ X₊a · X₋b` sends degrees `j+1, k+1` only to the higher degrees `j+k+1`
and `j+k+2`, with positive coefficients. That is the *selection rule* of a forward
cascade. The model here keeps only that selection rule: energy moves from lower
to higher modes along transfers `τ i l` with `i < l`. Whether the actual
transfers along a solution are non-negative (as in the positive dyadic models of
the literature) is the open question; here it is a named hypothesis wherever it
is used.

**Caveat from the eigenbasis (PR #11364, `docs/audits/2026-12-04-qns-triad-eigenbasis-signs.md`).**
In the little q-Jacobi eigenbasis the candidate coupling is *not* forward-only in
the mode index: its Haar matrix element is `(λ_k − λ_m − λ_n)·h(P_k P_m P_n)`,
supported on the triangle `|m − n| ≤ k ≤ m + n`, and it backscatters. If the
triple products are positive (checked numerically there, not proved), the
transfer is one-way up the eigenvalue `λ`, not up the index. Summed over the
three roles it gives `−(λ_k + λ_m + λ_n)·h(P_k P_m P_n)`, so it is the dissipative
budget, not an energy-conserving advection. So the sign hypothesis of
`cutFlux_nonneg` **cannot be read off this coupling**. The theorems below hold as
stated; what changes is that no known qou coupling is yet shown to satisfy their
hypotheses. A cut by eigenvalue rather than by index is the natural next model.

## Results

Field level, no order needed:
* `cut_balance`: for `n ≤ N`, the net transfer into the shallow modes `j < n` is
  minus the flux across the cut, `Σ_{j<n} T_j = − Π_n`.
* `transfer_conserves`: the transfers conserve energy, `Σ_{j<N} T_j = 0`.
* `deep_balance`: `Σ_{n ≤ j < N} T_j = Π_n`.

With energy rates `ė_j = T_j − d_j` (`d_j` the dissipation of mode `j`):
* `shallow_rate`: `Σ_{j<n} ė_j = − Π_n − Σ_{j<n} d_j`.
* `deep_rate`: `Σ_{n≤j<N} ė_j = Π_n − Σ_{n≤j<N} d_j`.

Ordered:
* `cutFlux_nonneg`: if every transfer is non-negative, so is every cut flux.
* `flux_ge_of_shallow_loss`: if the shallow dissipation is at most `η E`, the
  flux across the cut is at least the shallow loss rate minus `η E`.
* `flux_not_infinitesimal`: surreal form. If the shallow modes lose energy at a
  positive, non-infinitesimal rate while `η E` is infinitesimal, the flux across
  the cut is not infinitesimal.
* `flux_not_infinitesimal_window`: the same, with the shallow-dissipation bound
  supplied by `dissipation_le_of_shallow` (#11338) for the q-viscous weights
  `ν · λ` on modes with `4 u (u + δ) ≤ η δ`.

## A reading (not a Lean statement)

Put the cut at the bottom of the dissipation window, `m ~ δ^{-1/2}`
(`q_ns_qlegendre_dissipation_window`). Then any non-infinitesimal loss of energy
from the shallow modes is carried, up to an infinitesimal share, across the cut
into the window and beyond. So "energy reaches the window" reduces to "the
shallow modes lose a non-infinitesimal amount of energy". This needs neither
the sign hypothesis nor a solution; the sign hypothesis only adds that nothing
comes back (`cutFlux_nonneg`).

## Not established

* That the shallow modes of the q-NS flow lose a non-infinitesimal amount of
  energy (the dyadic-model analogue is a theorem in the literature for positive
  forward couplings; for qou it is open).
* That the q-NS transfers are non-negative along a solution, or that they have
  the pairwise form `τ i l`. For the candidate coupling this fails in the
  index ordering (PR #11364); the energy-conserving q-NS advection is not yet
  defined in the corpus.
* Part A itself.

## References
- [leitner2026] fluid-dynamics/regularity-breakdown (Part A);
  QOU/FluidDynamics/q_ns_block_pair_cascade (forward selection rule);
  QOU/FluidDynamics/q_ns_qlegendre_dissipation_window (shallow dissipation).
- Literature for the positive forward-chain mechanism (context only, not used in
  any proof): A. Cheskidov, S. Friedlander, N. Pavlović, J. Math. Phys. 48
  (2007) 065503; D. Barbato, F. Flandoli, F. Morandin, Trans. Amer. Math. Soc.
  363 (2011) 1925–1946; A. Kiselev, A. Zlatoš, Discrete Contin. Dyn. Syst. 13
  (2005) 1157–1170.
-/

namespace QOU.FluidDynamics.ChainCutFlux

open Finset QOU.FluidDynamics QOU.FluidDynamics.QLegendreClassical

section FieldLevel

variable {K : Type*} [CommRing K]

/-- **Net transfer into mode `j`**: what arrives from lower modes minus what
    leaves for higher modes, among the modes `0, …, N−1`. -/
def netTransfer (N : ℕ) (τ : ℕ → ℕ → K) (j : ℕ) : K :=
  (∑ i ∈ range N, if i < j then τ i j else 0) - ∑ l ∈ range N, if j < l then τ j l else 0

/-- **Flux across the cut at `n`**: all transfer from a mode `i < n` to a mode
    `l ≥ n`. -/
def cutFlux (N : ℕ) (τ : ℕ → ℕ → K) (n : ℕ) : K :=
  ∑ i ∈ range n, ∑ l ∈ range N, if n ≤ l then τ i l else 0

/-- **Cut balance.** For `n ≤ N`, the net transfer into the shallow modes
    `j < n` is minus the flux across the cut at `n`. -/
theorem cut_balance (N n : ℕ) (hn : n ≤ N) (τ : ℕ → ℕ → K) :
    ∑ j ∈ range n, netTransfer N τ j = - cutFlux N τ n := by
  unfold netTransfer cutFlux
  rw [sum_sub_distrib]
  have h2 : ∀ j ∈ range n, (∑ l ∈ range N, if j < l then τ j l else 0) =
      (∑ l ∈ range N, if l < n ∧ j < l then τ j l else 0) +
      ∑ l ∈ range N, if n ≤ l then τ j l else 0 := by
    intro j hj
    rw [← sum_add_distrib]
    refine sum_congr rfl fun l _ => ?_
    have hj' : j < n := mem_range.mp hj
    by_cases hl : l < n
    · simp [hl, not_le.mpr hl]
    · have : j < l := lt_of_lt_of_le hj' (not_lt.mp hl)
      simp [hl, this, not_lt.mp hl]
  rw [sum_congr rfl h2, sum_add_distrib]
  have h1 : (∑ j ∈ range n, ∑ i ∈ range N, if i < j then τ i j else 0) =
      ∑ j ∈ range n, ∑ l ∈ range N, if l < n ∧ j < l then τ j l else 0 := by
    have hA : (∑ j ∈ range n, ∑ i ∈ range N, if i < j then τ i j else 0) =
        ∑ j ∈ range n, ∑ i ∈ range n, if i < j then τ i j else 0 := by
      refine sum_congr rfl fun j hj => ?_
      have hj' : j < n := mem_range.mp hj
      rw [← sum_range_add_sum_Ico _ hn]
      have : (∑ i ∈ Ico n N, if i < j then τ i j else 0) = 0 :=
        sum_eq_zero fun i hi => by
          have : ¬ i < j := by have := (mem_Ico.mp hi).1; omega
          simp [this]
      rw [this, add_zero]
    have hB : (∑ j ∈ range n, ∑ l ∈ range N, if l < n ∧ j < l then τ j l else 0) =
        ∑ j ∈ range n, ∑ l ∈ range n, if j < l then τ j l else 0 := by
      refine sum_congr rfl fun j hj => ?_
      rw [← sum_range_add_sum_Ico _ hn]
      have : (∑ l ∈ Ico n N, if l < n ∧ j < l then τ j l else 0) = 0 :=
        sum_eq_zero fun l hl => by
          have : ¬ l < n := by have := (mem_Ico.mp hl).1; omega
          simp [this]
      rw [this, add_zero]
      refine sum_congr rfl fun l hl => ?_
      simp [mem_range.mp hl]
    rw [hA, hB, sum_comm]
  rw [h1]; ring

/-- The flux across the top cut is zero: nothing leaves the truncation. -/
theorem cutFlux_top (N : ℕ) (τ : ℕ → ℕ → K) : cutFlux N τ N = 0 :=
  sum_eq_zero fun i _ => sum_eq_zero fun l hl => by
    have : ¬ N ≤ l := not_le.mpr (mem_range.mp hl)
    simp [this]

/-- **The transfers conserve energy.** -/
theorem transfer_conserves (N : ℕ) (τ : ℕ → ℕ → K) :
    ∑ j ∈ range N, netTransfer N τ j = 0 := by
  rw [cut_balance N N le_rfl τ, cutFlux_top, neg_zero]

/-- **Deep balance.** The net transfer into the deep modes `n ≤ j < N` is the
    flux across the cut. -/
theorem deep_balance (N n : ℕ) (hn : n ≤ N) (τ : ℕ → ℕ → K) :
    ∑ j ∈ Ico n N, netTransfer N τ j = cutFlux N τ n := by
  have h := transfer_conserves N τ
  rw [← sum_range_add_sum_Ico _ hn, cut_balance N n hn τ] at h
  linear_combination h

/-- **Shallow energy rate.** With `ė_j = T_j − d_j`, the shallow modes change at
    rate `− Π_n − Σ_{j<n} d_j`. -/
theorem shallow_rate (N n : ℕ) (hn : n ≤ N) (τ : ℕ → ℕ → K) (e' d : ℕ → K)
    (hrate : ∀ j, e' j = netTransfer N τ j - d j) :
    ∑ j ∈ range n, e' j = - cutFlux N τ n - ∑ j ∈ range n, d j := by
  simp only [hrate, sum_sub_distrib, cut_balance N n hn τ]

/-- **Deep energy rate.** The deep modes change at rate
    `Π_n − Σ_{n≤j<N} d_j`. -/
theorem deep_rate (N n : ℕ) (hn : n ≤ N) (τ : ℕ → ℕ → K) (e' d : ℕ → K)
    (hrate : ∀ j, e' j = netTransfer N τ j - d j) :
    ∑ j ∈ Ico n N, e' j = cutFlux N τ n - ∑ j ∈ Ico n N, d j := by
  simp only [hrate, sum_sub_distrib, deep_balance N n hn τ]

end FieldLevel

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **One-way flux.** If every forward transfer is non-negative, so is the flux
    across every cut. -/
theorem cutFlux_nonneg (N n : ℕ) (τ : ℕ → ℕ → K) (hτ : ∀ i l, i < l → 0 ≤ τ i l) :
    0 ≤ cutFlux N τ n := by
  refine sum_nonneg fun i hi => sum_nonneg fun l _ => ?_
  split_ifs with h
  · exact hτ i l (lt_of_lt_of_le (mem_range.mp hi) h)
  · exact le_rfl

/-- **Flux lower bound from shallow loss.** If the shallow dissipation is at most
    `η E`, then the flux across the cut is at least the shallow loss rate
    `L = − Σ_{j<n} ė_j` minus `η E`. -/
theorem flux_ge_of_shallow_loss (N n : ℕ) (hn : n ≤ N) (τ : ℕ → ℕ → K)
    (e' d : ℕ → K) (hrate : ∀ j, e' j = netTransfer N τ j - d j) {η E : K}
    (hd : ∑ j ∈ range n, d j ≤ η * E) :
    -(∑ j ∈ range n, e' j) - η * E ≤ cutFlux N τ n := by
  rw [shallow_rate N n hn τ e' d hrate]
  linarith

/-- If `0 ≤ x ≤ y` and `y` is infinitesimal, so is `x`. -/
theorem infinitesimal_of_le {x y : K} (hx : 0 ≤ x) (hxy : x ≤ y) (hy : Infinitesimal y) :
    Infinitesimal x := by
  intro n
  have hn0 : (0 : K) ≤ n := Nat.cast_nonneg n
  rw [abs_of_nonneg hx]
  calc (n : K) * x ≤ n * |y| := mul_le_mul_of_nonneg_left (hxy.trans (le_abs_self y)) hn0
    _ < 1 := hy n

/-- **Non-infinitesimal flux (surreal form).** If the shallow modes lose energy at
    a positive, non-infinitesimal rate `L` and `η E` is infinitesimal, then the
    flux across the cut is not infinitesimal. -/
theorem flux_not_infinitesimal (N n : ℕ) (hn : n ≤ N) (τ : ℕ → ℕ → K)
    (e' d : ℕ → K) (hrate : ∀ j, e' j = netTransfer N τ j - d j) {η E : K}
    (hd : ∑ j ∈ range n, d j ≤ η * E)
    (hL0 : 0 < -(∑ j ∈ range n, e' j))
    (hL : ¬ Infinitesimal (-(∑ j ∈ range n, e' j)))
    (hηE : Infinitesimal (η * E)) :
    ¬ Infinitesimal (cutFlux N τ n) := by
  intro hPi
  apply hL
  have hge := flux_ge_of_shallow_loss N n hn τ e' d hrate hd
  have hsum : Infinitesimal (cutFlux N τ n + η * E) := hPi.add hηE
  exact infinitesimal_of_le hL0.le (by linarith) hsum

/-- **Non-infinitesimal flux into the window.** The same, with the shallow
    dissipation the q-viscous one, `d_j = ν λ_j a_j²`, and every shallow mode
    satisfying the window condition `4 u_j (u_j + δ) ≤ η δ` of
    `dissipation_le_of_shallow`. `E` is the shallow energy `Σ_{j<n} a_j²`. -/
theorem flux_not_infinitesimal_window (N n : ℕ) (hn : n ≤ N) (τ : ℕ → ℕ → K)
    (e' : ℕ → K) {δ ν η : K} (u a : ℕ → K)
    (hrate : ∀ j, e' j = netTransfer N τ j - ν * lamz (1 + δ) (1 + u j) * a j ^ 2)
    (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hνδ : ν ≤ δ)
    (hδu : IsUnit δ) (hu1 : ∀ j ∈ range n, IsUnit (1 + u j))
    (hu : ∀ j ∈ range n, 0 ≤ u j)
    (hη : ∀ j ∈ range n, 4 * u j * (u j + δ) ≤ η * δ)
    (hηi : Infinitesimal η) (hE : IsFinite (∑ j ∈ range n, a j ^ 2))
    (hL0 : 0 < -(∑ j ∈ range n, e' j))
    (hL : ¬ Infinitesimal (-(∑ j ∈ range n, e' j))) :
    ¬ Infinitesimal (cutFlux N τ n) :=
  flux_not_infinitesimal N n hn τ e' (fun j => ν * lamz (1 + δ) (1 + u j) * a j ^ 2)
    hrate (dissipation_le_of_shallow (range n) u a hδ hδ1 hνδ hδu hu1 hu hη) hL0 hL
    (hηi.mul_finite hE)

/-- **The flux through a cut of a forward chain.**
1. The transfers below the cut sum to `-Π`, those above to `Π`, all to `0`; and `Π ≥ 0` when all
   direct transfers are not negative.
2. If the dissipation below the cut is at most `κ`, the flux is at least the loss below minus `κ`.
3. For the dissipation of the modes below the window, a loss that is positive and not infinitesimal
   forces a flux that is not infinitesimal. -/
theorem forward_chain_cut_flux (N n : ℕ) (hn : n ≤ N) (τ : ℕ → ℕ → K) (e' d : ℕ → K)
    (hrate : ∀ j, e' j = netTransfer N τ j - d j) :
    (∑ j ∈ range n, netTransfer N τ j = -cutFlux N τ n ∧
      ∑ j ∈ Ico n N, netTransfer N τ j = cutFlux N τ n ∧
      ∑ j ∈ range N, netTransfer N τ j = 0 ∧
      ((∀ i l, i < l → 0 ≤ τ i l) → 0 ≤ cutFlux N τ n)) ∧
    (∀ κ, ∑ j ∈ range n, d j ≤ κ → -(∑ j ∈ range n, e' j) - κ ≤ cutFlux N τ n) ∧
    ∀ (δ ν η : K) (u a : ℕ → K), 0 < δ → δ ≤ 1 → ν ≤ δ →
      IsUnit δ → (∀ j ∈ range n, IsUnit (1 + u j)) → (∀ j ∈ range n, 0 ≤ u j) →
      (∀ j, d j = ν * ((1 + δ) * u j * ((1 + δ) * (1 + u j) - 1) *
          Ring.inverse (δ ^ 2 * (1 + u j))) * a j ^ 2) →
      (∀ j ∈ range n, 4 * u j * (u j + δ) ≤ η * δ) → Infinitesimal η →
      IsFinite (∑ j ∈ range n, a j ^ 2) → 0 < -(∑ j ∈ range n, e' j) →
      ¬ Infinitesimal (-(∑ j ∈ range n, e' j)) → ¬ Infinitesimal (cutFlux N τ n) := by
  refine ⟨⟨cut_balance N n hn τ, deep_balance N n hn τ, transfer_conserves N τ,
    cutFlux_nonneg N n τ⟩, fun κ hκ => ?_,
    fun δ ν η u a hδ hδ1 hνδ hδu hu1 hu hd hη hηi hE hL0 hL => ?_⟩
  · simpa using flux_ge_of_shallow_loss N n hn τ e' d hrate (η := κ) (E := 1) (by simpa using hκ)
  · refine flux_not_infinitesimal_window N n hn τ e' u a (fun j => ?_) hδ hδ1 hνδ hδu hu1 hu hη
      hηi hE hL0 hL
    rw [hrate j, hd j, lamz, add_sub_cancel_left, add_sub_cancel_left]

end Ordered

end QOU.FluidDynamics.ChainCutFlux
