import QOU.FluidDynamics.low_mode_block_global
import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
# QOU.FluidDynamics.low_mode_block_uniformity

**The ε-uniformity reduction** — the millennium remainder of epic
`qou-a3n3` reduced to one named spectral hypothesis (bean `qou-habm`;
formalize-first: this file states and proves the invariant that any
future probe or estimate must target, before any wide search runs).

`low_mode_block_global.lean` proved large-data global persistence *at
the fixed block* with the bound `Ω ≤ kmax²·E₀`, non-uniform in `ε`
because the block's top rung `kmax = [m]_{1+ε}` diverges as `q → 1⁺`.
This file splits the enstrophy at a **fixed** band `B` (independent of
`ε`; `K` is reserved for the coefficient field) and proves:

  `Ω  =  Ω_{≤B} + Ω_{>B}  ≤  kB²·E + Ω_{>B}`,

so the `ε`-uniform large-data bound holds **iff** the above-band tail
enstrophy `Ω_{>B}` is uniformly bounded — *"no enstrophy pile-up at
the receding damping threshold."*  The fixed-band part is proved
(`banded_enstrophy_le`); the tail is the named hypothesis
(`uniformity_reduction`), and the trivial converse (`tail_le_total`)
closes the equivalence.  Everything is finite-sum algebra over a
generic ordered field (§7c) on a spectral energy distribution
`e : ℕ → K` with ladder `k : ℕ → K`.

**Structural observation recorded alongside (vanishing viscosity).**
The q-ladder viscosity is `ν_q = (q−1)/(2q) = ε/(2(1+ε))`, which
**vanishes in the classical limit** — so the discrete Leray bound of
`low_mode_block_global` degrades at the explicit rate
`∑Ω ≤ 2(1+ε)·E₀/(δ·ε)` (`leray_bound_scaling` below), and the in-QOU
classical limit is a *vanishing-viscosity* (Euler-type) limit, not a
fixed-`ν` Navier–Stokes limit.  Mapping the in-QOU statement onto the
fixed-`ν` millennium formulation therefore requires the
substrate-to-physical rescaling of time/length units — a modeling step
that must be chosen explicitly, and is flagged (not chosen) here.

What this file does **not** do: prove or refute the tail hypothesis.
It is the honest open frontier; the reduction tells the next agent
exactly what to measure (the above-fixed-band enstrophy fraction as
`ε → 0` — a candidate SF5 shell probe) or what estimate to attempt
(a flux bound localizing dissipation below a fixed band).
-/

namespace QOU.FluidDynamics.LowModeUniformity

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Block energy: the total spectral energy over the block `range m`. -/
def blockEnergy (e : ℕ → K) (m : ℕ) : K := ∑ n ∈ Finset.range m, e n

/-- Block enstrophy: the `k²`-weighted spectral energy. -/
def blockEnstrophy (k e : ℕ → K) (m : ℕ) : K :=
  ∑ n ∈ Finset.range m, (k n) ^ 2 * e n

/-- Above-band tail enstrophy: the part of the block enstrophy carried
    by rungs past the fixed band `B`. -/
def tailEnstrophy (k e : ℕ → K) (B m : ℕ) : K :=
  ∑ n ∈ (Finset.range m).filter (fun n => B < n), (k n) ^ 2 * e n

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- **Enstrophy splits at any band**: block enstrophy = banded part +
    tail (a partition of the finite sum). -/
theorem enstrophy_split (k e : ℕ → K) (B m : ℕ) :
    blockEnstrophy k e m
      = (∑ n ∈ (Finset.range m).filter (fun n => ¬ B < n),
          (k n) ^ 2 * e n) + tailEnstrophy k e B m := by
  unfold blockEnstrophy tailEnstrophy
  rw [add_comm]
  exact (Finset.sum_filter_add_sum_filter_not (Finset.range m)
    (fun n => B < n) _).symm

/-- **The banded part is uniformly controlled by the energy**: if the
    ladder is bounded by `kB` on the band (`n ≤ B`) and the spectral
    energies are nonnegative, then the banded enstrophy is at most
    `kB²·E`.  This constant depends only on the *fixed* band, never on
    the block width `m` — the `ε`-uniform half of the split. -/
theorem banded_enstrophy_le (k e : ℕ → K) (B m : ℕ) (kB : K)
    (he : ∀ n, 0 ≤ e n) (hk : ∀ n ≤ B, (k n) ^ 2 ≤ kB ^ 2) :
    (∑ n ∈ (Finset.range m).filter (fun n => ¬ B < n), (k n) ^ 2 * e n)
      ≤ kB ^ 2 * blockEnergy e m := by
  unfold blockEnergy
  calc ∑ n ∈ (Finset.range m).filter (fun n => ¬ B < n), (k n) ^ 2 * e n
      ≤ ∑ n ∈ (Finset.range m).filter (fun n => ¬ B < n), kB ^ 2 * e n := by
        apply Finset.sum_le_sum
        intro n hn
        have hnB : n ≤ B := le_of_not_gt (Finset.mem_filter.mp hn).2
        exact mul_le_mul_of_nonneg_right (hk n hnB) (he n)
    _ = kB ^ 2 * ∑ n ∈ (Finset.range m).filter (fun n => ¬ B < n), e n := by
        rw [Finset.mul_sum]
    _ ≤ kB ^ 2 * ∑ n ∈ Finset.range m, e n := by
        apply mul_le_mul_of_nonneg_left _ (sq_nonneg kB)
        exact Finset.sum_le_sum_of_subset_of_nonneg
          (Finset.filter_subset _ _) (fun n _ _ => he n)

/-- **The ε-uniformity reduction**: block enstrophy is at most
    `kB²·E + tail`.  Since `kB` and (via energy monotonicity,
    `low_mode_block_global.energy_le_initial`) `E ≤ E₀` are uniform in
    the block width, an `ε`-uniform enstrophy bound holds **iff** the
    above-band tail enstrophy is uniformly bounded.  The tail is the
    named open hypothesis — "no enstrophy pile-up at the receding
    threshold"; nothing in the corpus proves or refutes it. -/
theorem uniformity_reduction (k e : ℕ → K) (B m : ℕ) (kB : K)
    (he : ∀ n, 0 ≤ e n) (hk : ∀ n ≤ B, (k n) ^ 2 ≤ kB ^ 2) :
    blockEnstrophy k e m
      ≤ kB ^ 2 * blockEnergy e m + tailEnstrophy k e B m := by
  rw [enstrophy_split k e B m]
  exact add_le_add_right (banded_enstrophy_le k e B m kB he hk) _

/-- The trivial converse: the tail never exceeds the total (spectral
    energies nonnegative), so unbounded tail forces unbounded total —
    the reduction is an equivalence, not just an upper bound. -/
theorem tail_le_total (k e : ℕ → K) (B m : ℕ)
    (he : ∀ n, 0 ≤ e n) :
    tailEnstrophy k e B m ≤ blockEnstrophy k e m := by
  unfold tailEnstrophy blockEnstrophy
  exact Finset.sum_le_sum_of_subset_of_nonneg
    (Finset.filter_subset _ _)
    (fun n _ _ => mul_nonneg (sq_nonneg (k n)) (he n))

/-- **The vanishing-viscosity scaling of the Leray bound** (cleared-denominator
    ordered-ring form): with the q-ladder viscosity `ν_q` satisfying
    `2(1+ε)·ν_q = ε`, the discrete Leray bound `δ·ν_q·∑Ω ≤ E₀` of
    `low_mode_block_global` rearranges to `(δ·ε)·∑Ω ≤ 2(1+ε)·E₀` — the
    cumulative-enstrophy control degrades at the explicit rate `ε⁻¹` because
    the in-QOU classical limit sends the viscosity itself to zero. -/
theorem leray_bound_scaling (ε δ νq E0 S : K) (hε : 0 < ε)
    (hν : 2 * (1 + ε) * νq = ε)
    (hbound : δ * νq * S ≤ E0) :
    (δ * ε) * S ≤ 2 * (1 + ε) * E0 := by
  have h2 : (0 : K) ≤ 2 * (1 + ε) := by linarith
  have hmul : (δ * ε) * S = 2 * (1 + ε) * (δ * νq * S) := by
    linear_combination -δ * S * hν
  rw [hmul]
  exact mul_le_mul_of_nonneg_left hbound h2

/-- **The enstrophy of a finite mode system: a fixed band and a tail**, every item of
`prop:enstrophy-band-and-tail`, over an ordered commutative ring. -/
theorem enstrophy_band_and_tail :
    (∀ (E Ω : ℕ → K) (δν : K), (∀ n, 0 ≤ E n) → (∀ n, 0 ≤ Ω n) → 0 ≤ δν →
      (∀ n, E (n + 1) ≤ E n - δν * Ω n) →
      (∀ n, δν * ∑ i ∈ Finset.range n, Ω i ≤ E 0) ∧
      ∀ kmax : K, (∀ n, Ω n ≤ kmax ^ 2 * E n) → ∀ n, Ω n ≤ kmax ^ 2 * E 0) ∧
    (∀ (k e : ℕ → K) (B m : ℕ) (β : K), (∀ n, 0 ≤ e n) → (∀ n ≤ B, k n ^ 2 ≤ β ^ 2) →
      ∑ n ∈ (Finset.range m).filter (fun n => B < n), k n ^ 2 * e n ≤
          ∑ n ∈ Finset.range m, k n ^ 2 * e n ∧
        ∑ n ∈ Finset.range m, k n ^ 2 * e n ≤ β ^ 2 * ∑ n ∈ Finset.range m, e n +
          ∑ n ∈ (Finset.range m).filter (fun n => B < n), k n ^ 2 * e n) ∧
    ∀ ε δ ν E₀ S : K, 0 < ε → 2 * (1 + ε) * ν = ε → δ * ν * S ≤ E₀ →
      δ * ε * S ≤ 2 * (1 + ε) * E₀ :=
  ⟨fun E Ω δν hE hΩ hδ hs => ⟨LowModeBlock.cumulative_enstrophy_bound E Ω δν hs hE,
    fun kmax hk => LowModeBlock.block_global_enstrophy_bound E Ω _ (sq_nonneg kmax)
      (fun n => (hs n).trans (sub_le_self _ (mul_nonneg hδ (hΩ n)))) hk⟩,
    fun k e B m β he hk => ⟨tail_le_total k e B m he, uniformity_reduction k e B m β he hk⟩,
    fun ε δ ν E₀ S hε hν hb => leray_bound_scaling ε δ ν E₀ S hε hν hb⟩

end QOU.FluidDynamics.LowModeUniformity
