import QOU.MassTheory.MTower.ColourWeightFromTrace
import MathlibExt.QStep

/-!
# The chart of a chain glued along colour-`k` cables

Pure algebra over a commutative ring; no measured value; no division.

`ChainChartFactorisation.chart_chain` proves that the paired-to-squared chart
`R(x) = tr(x̃ x) / tr(x)²` of a chain is the product of the piece charts when consecutive pieces
share **one strand**. Its docstring leaves colour `k ≥ 2` open: there the pieces share a `k`-strand
cable carrying the symmetriser `P_k`, and `chain_tr` does not apply. The audit
`docs/audits/2026-12-07-mass-tower-colour-walk-and-cabled-cut.md` (PR #12643) also left open
whether the factor per interface matches the `[k+1]` per interface of `chart_chain_normalised`.

`CableCut.cable_cut` (PR #12649) and `CableSymmetriser.colour_cable_cut` (PR #12732) settled the
**trace** of such a chain. This file settles the **paired trace**, hence the chart, using only
`cable_cut`, cyclicity of the trace and the quasi-idempotence `P² = μ P`. No left conditional
expectation is needed: by cyclicity the paired word `x̃ x` is a word of the form `(P y) · P · z`,
which `cable_cut` already cuts.

## Results

* `cable_paired_cut`: for `x = a₀ P a₁`, `x̃ = b₁ P b₀` (`a₀, b₀` left of and on the cable,
  `a₁, b₁` on and right of it) and `P² = μ P`:
  `tr(x̃ x) · tr(P) · μ = tr(x̃₀ x₀) · tr(x̃₁ x₁)` with `x₀ = a₀ P`, `x̃₀ = P b₀`, `x₁ = P a₁`,
  `x̃₁ = b₁ P`.
* `cable_chart_cut`: if `r_i tr(x_i)² = tr(x̃_i x_i)`, then
  `r₀ r₁ · tr(x)² · tr(P)² = μ · tr(P) · tr(x̃ x)`. Read with `e = P/μ`: `R(x) = R(x₀) R(x₁) tr(e)`,
  one factor `tr(e)` per interface.
* `colour_chart_cut`: the same for the cable symmetriser `Sym b k` on any braided Markov tower with
  the Hecke relation, with the explicit scalar `μ = c_k` (`ColourWeightFromTrace.sym_mul_sym`).
* `colour_chart_cut_conventionD`: under convention D (`[2] z = q²`),
  `c_k tr(Sym) · ([k+2] · r₀ r₁ · tr(x)² − [2]^{k+1} · tr(x̃ x)) = 0`. So whenever `c_k tr(Sym)` is
  regular, `[2]^{k+1} R(x) = [k+2] R(x₀) R(x₁)`: the factor per interface of a `(k+1)`-strand
  cable is `τ_{k+1} = [k+2]/[2]^{k+1}`, and after the per-strand normalisation by `[2]` (the
  `J^fr = [2]^N τ` of `RibbonBondColour`) it is the quantum integer `[k+2]`. This answers the
  question left open in PR #12643: the per-interface factor is `[n+1]` for a cable of `n` strands,
  the same `[k+1]` that `chart_chain_normalised` uses per shared strand at colour `k`.

* `cable_paired_chain`: the same for a chain of any length glued along cables of any colours,
  one factor `tr(P_i) μ_i` per interface (the paired analogue of `CableCut.cable_chain`).

All statements are division-free; `tr(P)`, `μ`, `[2]` appear multiplied out.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.ColourCableChart

open QStep (qIntSym)

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.OcneanuExpectationLadder
  QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.DisjointBlockTrace
  QOU.MassTheory.MTower.CableCut QOU.MassTheory.MTower.CableSymmetriser
  QOU.MassTheory.MTower.ColourWeightFromTrace

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {T : MarkovTrace R A}

/-- **The paired trace cuts through a cable.** For a cable element `P` that absorbs the cable
algebra and satisfies `P² = μ P`, the paired word `x̃ x` of `x = a₀ P a₁`, `x̃ = b₁ P b₀` factorises:
`tr(x̃ x) · tr(P) · μ = tr(P b₀ a₀ P) · tr(b₁ P P a₁)`. -/
theorem cable_paired_cut [BraidedTower T] (OE : OcneanuExpectation T) (n L j : ℕ)
    (hnL : n ≤ L + 1) (P : A) (hP : P ∈ shiftedUpTo T n L)
    (habs : ∀ y ∈ shiftedUpTo T n L, ∃ μ : R, P * y = μ • P) (μ : R) (hμ : P * P = μ • P)
    (a₀ b₀ : A) (ha₀ : a₀ ∈ shiftedUpTo T 0 L) (hb₀ : b₀ ∈ shiftedUpTo T 0 L)
    (a₁ b₁ : A) (ha₁ : a₁ ∈ shiftedUpTo T n (L + j)) (hb₁ : b₁ ∈ shiftedUpTo T n (L + j)) :
    T.tr ((b₁ * P * b₀) * (a₀ * P * a₁)) * T.tr P * μ
      = T.tr ((P * b₀) * (a₀ * P)) * T.tr ((b₁ * P) * (P * a₁)) := by
  have hP0 : P ∈ shiftedUpTo T 0 L := window_mono (Nat.zero_le n) le_rfl hP
  have hy : P * (b₀ * a₀) ∈ shiftedUpTo T 0 L :=
    (shiftedUpTo T 0 L).mul_mem hP0 ((shiftedUpTo T 0 L).mul_mem hb₀ ha₀)
  have hz : a₁ * b₁ ∈ shiftedUpTo T n (L + j) := (shiftedUpTo T n (L + j)).mul_mem ha₁ hb₁
  have hcut := cable_cut OE n L j hnL P hP habs (P * (b₀ * a₀)) hy (a₁ * b₁) hz
  -- cyclic rotation of the paired word
  have hrot : T.tr ((b₁ * P * b₀) * (a₀ * P * a₁)) = T.tr (P * (b₀ * a₀) * P * (a₁ * b₁)) := by
    rw [show (b₁ * P * b₀) * (a₀ * P * a₁) = b₁ * (P * (b₀ * a₀) * P * a₁) by noncomm_ring,
      T.tr_mul_comm]
    congr 1; noncomm_ring
  -- the two piece pairings
  have h0 : T.tr ((P * b₀) * (a₀ * P)) = T.tr (P * (b₀ * a₀) * P) := by
    congr 1; noncomm_ring
  have h1 : T.tr ((b₁ * P) * (P * a₁)) = μ * T.tr (P * (a₁ * b₁)) := by
    have e1 : (b₁ * P) * (P * a₁) = μ • (b₁ * (P * a₁)) := by
      rw [show (b₁ * P) * (P * a₁) = b₁ * (P * P) * a₁ by noncomm_ring, hμ, mul_smul_comm,
        smul_mul_assoc, mul_assoc]
    rw [e1, map_smul, smul_eq_mul, T.tr_mul_comm, mul_assoc]
  rw [hrot, h0, h1, hcut]
  ring

/-- **The chart of a two-piece chain through a cable** (division-free). With piece charts
`r_i tr(x_i)² = tr(x̃_i x_i)`: `r₀ r₁ · tr(x)² · tr(P)² = μ · tr(P) · tr(x̃ x)`. -/
theorem cable_chart_cut [BraidedTower T] (OE : OcneanuExpectation T) (n L j : ℕ)
    (hnL : n ≤ L + 1) (P : A) (hP : P ∈ shiftedUpTo T n L)
    (habs : ∀ y ∈ shiftedUpTo T n L, ∃ μ : R, P * y = μ • P) (μ : R) (hμ : P * P = μ • P)
    (a₀ b₀ : A) (ha₀ : a₀ ∈ shiftedUpTo T 0 L) (hb₀ : b₀ ∈ shiftedUpTo T 0 L)
    (a₁ b₁ : A) (ha₁ : a₁ ∈ shiftedUpTo T n (L + j)) (hb₁ : b₁ ∈ shiftedUpTo T n (L + j))
    (r₀ r₁ : R) (hr₀ : r₀ * T.tr (a₀ * P) ^ 2 = T.tr ((P * b₀) * (a₀ * P)))
    (hr₁ : r₁ * T.tr (P * a₁) ^ 2 = T.tr ((b₁ * P) * (P * a₁))) :
    r₀ * r₁ * T.tr (a₀ * P * a₁) ^ 2 * T.tr P ^ 2
      = μ * T.tr P * T.tr ((b₁ * P * b₀) * (a₀ * P * a₁)) := by
  have htr := cable_cut OE n L j hnL P hP habs a₀ ha₀ a₁ ha₁
  have hpair := cable_paired_cut OE n L j hnL P hP habs μ hμ a₀ b₀ ha₀ hb₀ a₁ b₁ ha₁ hb₁
  calc r₀ * r₁ * T.tr (a₀ * P * a₁) ^ 2 * T.tr P ^ 2
      = r₀ * r₁ * (T.tr (a₀ * P * a₁) * T.tr P) ^ 2 := by ring
    _ = (r₀ * T.tr (a₀ * P) ^ 2) * (r₁ * T.tr (P * a₁) ^ 2) := by rw [htr]; ring
    _ = T.tr ((P * b₀) * (a₀ * P)) * T.tr ((b₁ * P) * (P * a₁)) := by rw [hr₀, hr₁]
    _ = _ := by rw [← hpair]; ring

/-- **Colour `k`: the chart cut through the cable symmetriser.** For `P = Sym b (k+1)` (a cable of
`k + 2` strands on the generators `b, …, b+k`), with its explicit scalar `c_{k+1}`:
`r₀ r₁ · tr(x)² · tr(P)² = c_{k+1} · tr(P) · tr(x̃ x)`. -/
theorem colour_chart_cut [BraidedTower T] (OE : OcneanuExpectation T) (q h : R)
    (hq : ∀ m, T.g m * T.g m = h • T.g m + 1) (hqh : q * h + 1 = q * q) (b k j : ℕ)
    (a₀ b₀ : A) (ha₀ : a₀ ∈ shiftedUpTo T 0 (b + k)) (hb₀ : b₀ ∈ shiftedUpTo T 0 (b + k))
    (a₁ b₁ : A) (ha₁ : a₁ ∈ shiftedUpTo T b (b + k + j)) (hb₁ : b₁ ∈ shiftedUpTo T b (b + k + j))
    (r₀ r₁ : R)
    (hr₀ : r₀ * T.tr (a₀ * Sym T q b (k + 1)) ^ 2
      = T.tr ((Sym T q b (k + 1) * b₀) * (a₀ * Sym T q b (k + 1))))
    (hr₁ : r₁ * T.tr (Sym T q b (k + 1) * a₁) ^ 2
      = T.tr ((b₁ * Sym T q b (k + 1)) * (Sym T q b (k + 1) * a₁))) :
    r₀ * r₁ * T.tr (a₀ * Sym T q b (k + 1) * a₁) ^ 2 * T.tr (Sym T q b (k + 1)) ^ 2
      = symScalar q (k + 1) * T.tr (Sym T q b (k + 1))
        * T.tr ((b₁ * Sym T q b (k + 1) * b₀) * (a₀ * Sym T q b (k + 1) * a₁)) :=
  cable_chart_cut OE b (b + k) j (by omega) _ (sym_mem q (k + 1) b (b + k) (by omega))
    (sym_absorbs q h hq hqh b k) _ (sym_mul_sym q h hq hqh b (k + 1))
    a₀ b₀ ha₀ hb₀ a₁ b₁ ha₁ hb₁ r₀ r₁ hr₀ hr₁

/-- **The factor per interface is `[k+3]/[2]^{k+2}` (convention D).** Under `[2] z = q²`, for the
cable of `k + 2` strands:
`c_{k+1} tr(P) · ([k+3] · r₀ r₁ · tr(x)² − [2]^{k+2} · tr(x̃ x)) = 0`.
Where `c_{k+1} tr(P)` is regular this is `[2]^{k+2} R(x) = [k+3] R(x₀) R(x₁)`. -/
theorem colour_chart_cut_conventionD [BraidedTower T] (OE : OcneanuExpectation T) (q qi h : R)
    (hqq : q * qi = 1) (hq : ∀ m, T.g m * T.g m = h • T.g m + 1) (hqh : q * h + 1 = q * q)
    (hz : qIntSym q qi 2 * T.z = q ^ 2) (b k j : ℕ)
    (a₀ b₀ : A) (ha₀ : a₀ ∈ shiftedUpTo T 0 (b + k)) (hb₀ : b₀ ∈ shiftedUpTo T 0 (b + k))
    (a₁ b₁ : A) (ha₁ : a₁ ∈ shiftedUpTo T b (b + k + j)) (hb₁ : b₁ ∈ shiftedUpTo T b (b + k + j))
    (r₀ r₁ : R)
    (hr₀ : r₀ * T.tr (a₀ * Sym T q b (k + 1)) ^ 2
      = T.tr ((Sym T q b (k + 1) * b₀) * (a₀ * Sym T q b (k + 1))))
    (hr₁ : r₁ * T.tr (Sym T q b (k + 1) * a₁) ^ 2
      = T.tr ((b₁ * Sym T q b (k + 1)) * (Sym T q b (k + 1) * a₁))) :
    symScalar q (k + 1) * T.tr (Sym T q b (k + 1)) *
      (qIntSym q qi (k + 3) * (r₀ * r₁ * T.tr (a₀ * Sym T q b (k + 1) * a₁) ^ 2)
        - qIntSym q qi 2 ^ (k + 2)
          * T.tr ((b₁ * Sym T q b (k + 1) * b₀) * (a₀ * Sym T q b (k + 1) * a₁))) = 0 := by
  have hc := colour_chart_cut OE q h hq hqh b k j a₀ b₀ ha₀ hb₀ a₁ b₁ ha₁ hb₁ r₀ r₁ hr₀ hr₁
  have hD := tr_sym_conventionD q qi h hqq hq hqh hz b (k + 1)
  -- hD : [2]^{k+2} tr(P) = [k+3] c_{k+1}
  linear_combination (-(r₀ * r₁ * T.tr (a₀ * Sym T q b (k + 1) * a₁) ^ 2
    * T.tr (Sym T q b (k + 1)))) * hD + qIntSym q qi 2 ^ (k + 2) * hc

open Finset in
/-- The reversed (paired) chain: `X̃ 0 = b 0`, `X̃ (m+1) = b (m+1) · P m · X̃ m`. -/
def rcableChain (b P : ℕ → A) : ℕ → A
  | 0 => b 0
  | m + 1 => b (m + 1) * P m * rcableChain b P m

open Finset in
/-- **The paired chain cuts through every cable.** With `P i · P i = μ i • P i` and the windows of
`CableCut.cable_chain` for both the pieces `a` and the paired pieces `b`, the closed paired word
`E_m = tr(P_m X̃_m X_m P_m)` satisfies
`E_m · Π_{i<m} tr(P_i) μ_i = tr(P₀ b₀ a₀ P₀) · Π_{i<m} tr(P_{i+1} b_{i+1} P_i P_i a_{i+1} P_{i+1})`:
one factor `tr(P_i) μ_i` per interface. -/
theorem cable_paired_chain [BraidedTower T] (OE : OcneanuExpectation T) (a b P : ℕ → A)
    (n L : ℕ → ℕ) (μ : ℕ → R)
    (hnL : ∀ i, n i ≤ L i + 1) (hn : Monotone n) (hL : Monotone L)
    (hP : ∀ i, P i ∈ shiftedUpTo T (n i) (L i))
    (habs : ∀ i, ∀ y ∈ shiftedUpTo T (n i) (L i), ∃ c : R, P i * y = c • P i)
    (hμ : ∀ i, P i * P i = μ i • P i)
    (ha0 : a 0 ∈ shiftedUpTo T 0 (L 0)) (hb0 : b 0 ∈ shiftedUpTo T 0 (L 0))
    (ha : ∀ i, a (i + 1) ∈ shiftedUpTo T (n i) (L (i + 1)))
    (hb : ∀ i, b (i + 1) ∈ shiftedUpTo T (n i) (L (i + 1))) :
    ∀ m, cableChain a P m ∈ shiftedUpTo T 0 (L m) ∧ rcableChain b P m ∈ shiftedUpTo T 0 (L m) ∧
      T.tr (P m * rcableChain b P m * cableChain a P m * P m) *
          ∏ i ∈ range m, (T.tr (P i) * μ i)
        = T.tr (P 0 * b 0 * a 0 * P 0) *
          ∏ i ∈ range m, T.tr (P (i + 1) * b (i + 1) * P i * P i * a (i + 1) * P (i + 1))
  | 0 => ⟨ha0, hb0, by simp [cableChain, rcableChain]⟩
  | m + 1 => by
    obtain ⟨hY, hY', ih⟩ := cable_paired_chain OE a b P n L μ hnL hn hL hP habs hμ ha0 hb0 ha hb m
    have hLm : L m ≤ L (m + 1) := hL (Nat.le_succ m)
    have hnm : n m ≤ n (m + 1) := hn (Nat.le_succ m)
    have hPw : P (m + 1) ∈ shiftedUpTo T (n m) (L m + (L (m + 1) - L m)) := by
      rw [Nat.add_sub_cancel' hLm]; exact window_mono hnm le_rfl (hP (m + 1))
    have ha1 : a (m + 1) * P (m + 1) ∈ shiftedUpTo T (n m) (L m + (L (m + 1) - L m)) := by
      refine (shiftedUpTo T _ _).mul_mem ?_ hPw
      rw [Nat.add_sub_cancel' hLm]; exact ha m
    have hb1 : P (m + 1) * b (m + 1) ∈ shiftedUpTo T (n m) (L m + (L (m + 1) - L m)) := by
      refine (shiftedUpTo T _ _).mul_mem hPw ?_
      rw [Nat.add_sub_cancel' hLm]; exact hb m
    have hcut := cable_paired_cut OE (n m) (L m) (L (m + 1) - L m) (hnL m) (P m) (hP m) (habs m)
      (μ m) (hμ m) (cableChain a P m) (rcableChain b P m) hY hY'
      (a (m + 1) * P (m + 1)) (P (m + 1) * b (m + 1)) ha1 hb1
    have hPm : P m ∈ shiftedUpTo T 0 (L (m + 1)) :=
      window_mono (Nat.zero_le _) hLm (hP m)
    refine ⟨?_, ?_, ?_⟩
    · exact (shiftedUpTo T 0 _).mul_mem ((shiftedUpTo T 0 _).mul_mem
        (window_mono le_rfl hLm hY) hPm) (window_mono (Nat.zero_le _) le_rfl (ha m))
    · exact (shiftedUpTo T 0 _).mul_mem ((shiftedUpTo T 0 _).mul_mem
        (window_mono (Nat.zero_le _) le_rfl (hb m)) hPm) (window_mono le_rfl hLm hY')
    · have e1 : P (m + 1) * rcableChain b P (m + 1) * cableChain a P (m + 1) * P (m + 1)
          = (P (m + 1) * b (m + 1) * P m * rcableChain b P m) *
            (cableChain a P m * P m * (a (m + 1) * P (m + 1))) := by
        simp only [cableChain, rcableChain]; noncomm_ring
      have e2 : (P m * rcableChain b P m) * (cableChain a P m * P m)
          = P m * rcableChain b P m * cableChain a P m * P m := by noncomm_ring
      have e3 : (P (m + 1) * b (m + 1) * P m) * (P m * (a (m + 1) * P (m + 1)))
          = P (m + 1) * b (m + 1) * P m * P m * a (m + 1) * P (m + 1) := by noncomm_ring
      rw [e2, e3] at hcut
      rw [e1, prod_range_succ, prod_range_succ]
      calc T.tr ((P (m + 1) * b (m + 1) * P m * rcableChain b P m) *
            (cableChain a P m * P m * (a (m + 1) * P (m + 1)))) *
            ((∏ i ∈ range m, (T.tr (P i) * μ i)) * (T.tr (P m) * μ m))
          = (T.tr ((P (m + 1) * b (m + 1) * P m * rcableChain b P m) *
              (cableChain a P m * P m * (a (m + 1) * P (m + 1)))) * T.tr (P m) * μ m) *
              ∏ i ∈ range m, (T.tr (P i) * μ i) := by ring
        _ = _ := by rw [hcut, mul_right_comm, ih]; ring

end QOU.MassTheory.MTower.ColourCableChart
