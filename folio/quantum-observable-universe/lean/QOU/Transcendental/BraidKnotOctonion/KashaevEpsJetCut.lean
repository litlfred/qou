/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.FourOneEpsJet
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume.KashaevEqSum
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume.VOL41EqVolFigure8

/-!
# The 4₁ sharp band as an ε-jet cut, under the optimal-truncation hypothesis

`QOU.Core.FourOneEpsJet` computes the two formal series of the 4₁ Kashaev invariant over
`ℚ(√3)`: the ε-jet `Φ₁(h) = Σ aₙ hⁿ` at the geometric saddle and the trivial-connection series
`Φ₀(h) = Σ b_m h^{2m}`. Both diverge (Gevrey-1). This file is the one archimedean step: it reads
the jets at `h = 2π/N` in `ℝ` and states the superasymptotic (optimal-truncation) bound as a
**named hypothesis** (an open conjecture of Garoufalidis–Zagier, see below), then derives the per-level cut from it.

* `KashaevOptimalTruncation41 C N₀`: for `N ≥ N₀`, with `Φ₁` truncated at `n₁ = ⌊N·Vol/π⌋`
  (its Borel radius is `2·Vol`, so the smallest term sits at `n ≈ 2·Vol/h`) and `Φ₀` at
  `n₀ = ⌊N·Vol/4π⌋` (Borel radius `Vol` in `h`),
  `|⟨4₁⟩_N − 3^{−1/4}N^{3/2}e^{N·Vol/2π}·Φ₁^{<n₁} − Φ₀^{<n₀}| ≤ C·3^{−1/4}N^{3/2}e^{−N·Vol/2π}`.
  The right side is the size of the conjugate saddle. `C` is a parameter: no value of it is
  assumed anywhere. (Measured, not used: `C ≤ 1` for `N = 12..60`; probe
  `computations/probes/fourone_eps_jet/`.)
* `kashaev_mem_epsJet_cut`: the two-sided cut on `⟨4₁⟩_N` at every level `N ≥ N₀`.
* `abs_kashaev_div_lead_sub_le`: the relative form, width `C·e^{−N·Vol/π}` beyond the trivial
  part. Compare `KashaevSharpBand` (width `O(1)` in `log`) and `KashaevConstantCut` (useful only
  from `N ≈ 10⁷`).

Status of the hypothesis: an open conjecture. It is Garoufalidis–Zagier's refined quantum
modularity conjecture for `4₁` at `γ = S` (their displayed formula with `Φ^{(4₁,σ₁)}` and
`Φ^{(4₁,σ₀)}`, stated with `≈` up to exponentially small error; arXiv:2111.06645, §"optimal
truncation"), where they also observed the leftover `1 − h² + 47/12 h⁴ + …` (`h = 2πi/X`
there; `Φ₀` here, `h` real). What is proved in the literature is the fixed-order version
(every `O(hⁿ)`, not exponential precision): Andersen–Hansen 2006 for `4₁`, and the quantum
modularity statements of Bettin–Drappeau (arXiv:1905.02045). Their smoothed-optimal-truncation
method is announced in "Resummation of factorially divergent series" (in preparation).

Archimedean step: T2 kashaev_mem_epsJet_cut

-- Ref: [garoufalidis-gu-marino2020] S. Garoufalidis, J. Gu, M. Mariño, The resurgent structure of quantum knot invariants, arXiv:2007.10190.
-- Ref: [garoufalidis-zagier2021] S. Garoufalidis, D. Zagier, Knots, perturbative series and quantum modularity, arXiv:2111.06645.
-- Ref: [andersen-hansen2006] J. E. Andersen, S. K. Hansen, Asymptotics of the quantum invariants for surgeries on the figure 8 knot, J. Knot Theory Ramifications 15 (2006) 479-548.
-- Ref: [bettin-drappeau2019] S. Bettin, S. Drappeau, Modularity and value distribution of quantum invariants of hyperbolic knots, arXiv:1905.02045.
-- Ref: [berry-howls1990] M. V. Berry, C. J. Howls, Hyperasymptotics, Proc. R. Soc. Lond. A 430 (1990) 653-668.
-/

set_option autoImplicit false

namespace QOU.Knot.FigureEightVolume

open Real QOU.Core.FourOneEpsJet

/-- Reading `a + b√3 ∈ ℚ(√3)` in `ℝ`. -/
noncomputable def q3Real (x : Q3) : ℝ := (x.1 : ℝ) + (x.2 : ℝ) * Real.sqrt 3

/-- `Φ₁^{<n}(h) = Σ_{i<n} aᵢ hⁱ`. -/
noncomputable def epsJetPartial (n : ℕ) (h : ℝ) : ℝ :=
  ∑ i ∈ Finset.range n, q3Real ((epsJetList n).getD i (0, 0)) * h ^ i

/-- `Φ₀^{<m}(h) = Σ_{i<m} bᵢ h^{2i}`. -/
noncomputable def trivialPartial (m : ℕ) (h : ℝ) : ℝ :=
  ∑ i ∈ Finset.range m, ((trivialSeriesList m).getD i 0 : ℝ) * h ^ (2 * i)

/-- The leading growth `3^{−1/4} N^{3/2} e^{N·Vol/2π}`. -/
noncomputable def epsLead (N : ℕ) : ℝ :=
  (3 : ℝ) ^ (-(1 : ℝ) / 4) * ((N : ℝ) * Real.sqrt N) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π))

/-- The conjugate-saddle scale `3^{−1/4} N^{3/2} e^{−N·Vol/2π}`. -/
noncomputable def epsConj (N : ℕ) : ℝ :=
  (3 : ℝ) ^ (-(1 : ℝ) / 4) * ((N : ℝ) * Real.sqrt N) * Real.exp (-((N : ℝ) * VOL_4_1 / (2 * π)))

/-- Optimal truncation order of `Φ₁`: `⌊N·Vol/π⌋`. -/
noncomputable def jetOrder (N : ℕ) : ℕ := ⌊(N : ℝ) * VOL_4_1 / π⌋₊
/-- Optimal truncation order of `Φ₀`: `⌊N·Vol/4π⌋`. -/
noncomputable def trivialOrder (N : ℕ) : ℕ := ⌊(N : ℝ) * VOL_4_1 / (4 * π)⌋₊

/-- The model `3^{−1/4}N^{3/2}e^{N·Vol/2π}·Φ₁^{<n₁} + Φ₀^{<n₀}` at `h = 2π/N`. -/
noncomputable def epsModel (N : ℕ) : ℝ :=
  epsLead N * epsJetPartial (jetOrder N) (2 * π / N)
    + trivialPartial (trivialOrder N) (2 * π / N)

/-- **Named hypothesis: optimal truncation for the 4₁ Kashaev invariant.** -/
def KashaevOptimalTruncation41 (C : ℝ) (N₀ : ℕ) : Prop :=
  ∀ N : ℕ, N₀ ≤ N → |kashaev N - epsModel N| ≤ C * epsConj N

/-- **The ε-jet cut.** Under the hypothesis, `⟨4₁⟩_N` lies in the explicit band
`[model − C·conj, model + C·conj]` at every level `N ≥ N₀`. -/
theorem kashaev_mem_epsJet_cut {C : ℝ} {N₀ : ℕ} (H : KashaevOptimalTruncation41 C N₀)
    {N : ℕ} (hN : N₀ ≤ N) :
    epsModel N - C * epsConj N ≤ kashaev N ∧ kashaev N ≤ epsModel N + C * epsConj N := by
  have h := abs_le.mp (H N hN)
  constructor <;> linarith [h.1, h.2]

/-- `conj / lead = e^{−N·Vol/π}`. -/
theorem epsConj_div_epsLead {N : ℕ} (hN : 0 < N) :
    epsConj N / epsLead N = Real.exp (-((N : ℝ) * VOL_4_1 / π)) := by
  have h3 : (0 : ℝ) < (3 : ℝ) ^ (-(1 : ℝ) / 4) := Real.rpow_pos_of_pos (by norm_num) _
  have hNr : (0 : ℝ) < (N : ℝ) * Real.sqrt N := by
    have : (0 : ℝ) < N := by exact_mod_cast hN
    positivity
  unfold epsConj epsLead
  rw [mul_div_mul_left _ _ (ne_of_gt (mul_pos h3 hNr)), ← Real.exp_sub]
  congr 1
  field_simp
  ring

/-- **Relative form.** Under the hypothesis, for `N ≥ max N₀ 1`,
`|⟨4₁⟩_N/lead − Φ₁^{<n₁} − Φ₀^{<n₀}/lead| ≤ C·e^{−N·Vol/π}`. -/
theorem abs_kashaev_div_lead_sub_le {C : ℝ} {N₀ : ℕ} (H : KashaevOptimalTruncation41 C N₀)
    {N : ℕ} (hN : N₀ ≤ N) (hN1 : 0 < N) :
    |kashaev N / epsLead N - epsJetPartial (jetOrder N) (2 * π / N)
        - trivialPartial (trivialOrder N) (2 * π / N) / epsLead N|
      ≤ C * Real.exp (-((N : ℝ) * VOL_4_1 / π)) := by
  have hL : 0 < epsLead N := by
    have h3 : (0 : ℝ) < (3 : ℝ) ^ (-(1 : ℝ) / 4) := Real.rpow_pos_of_pos (by norm_num) _
    have : (0 : ℝ) < N := by exact_mod_cast hN1
    unfold epsLead; positivity
  have key : kashaev N / epsLead N - epsJetPartial (jetOrder N) (2 * π / N)
        - trivialPartial (trivialOrder N) (2 * π / N) / epsLead N
      = (kashaev N - epsModel N) / epsLead N := by
    unfold epsModel; field_simp; ring
  rw [key, abs_div, abs_of_pos hL, div_le_iff₀ hL, ← epsConj_div_epsLead hN1]
  calc |kashaev N - epsModel N| ≤ C * epsConj N := H N hN
    _ = C * (epsConj N / epsLead N) * epsLead N := by field_simp

end QOU.Knot.FigureEightVolume
