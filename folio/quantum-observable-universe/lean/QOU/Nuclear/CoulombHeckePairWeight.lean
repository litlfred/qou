import Mathlib.Tactic

/-!
# Coulomb pair weights of an arbitrary placement state

Probe `computations/probes/coulomb_hecke_isospin_trace/` (preregistered before code).

A nucleus of `Z` protons on the sites `ι` is described by a state: a weight `μ c` on each placement
`c` (a `Z`-subset of the sites). The commutative isospin average is the constant state; the Hecke
isospin trace of the probe (`tr(P_λ n_i n_j)/tr P_λ`, a noncommutative evaluation) gives another
state, the diagonal of `P_λ`. The Coulomb energy only sees the pair weights
`w(i,j) = Σ_{c ∋ i, j} μ c`. This file proves, for every state:

* `sum_offDiag_pairWeight`: the ordered pair weights add up to `Z(Z−1)` times the total weight of
  the state. So the `Z(Z−1)` charge count does not depend on which state is used.
* `flat_pairWeight_eq`: if all pair weights are equal to `w`, then `w·A(A−1) = Z(Z−1)·Σμ`; the
  commutative value `Z(Z−1)/(A(A−1))` is the only flat one.
* `pairEnergy_eq_flat_add_correction`, `correction_shift`: the energy is the flat part plus a
  correction whose weights add up to zero, so a constant potential sees no correction and only the
  spread of the potential across pairs does.
* `coulombSiteSum_smul`, `flat_energy_factor` (follow-up F2, division-free): the pure-Coulomb site
  sum scales as the inverse of the spacing, and `A(A−1)` times the flat energy is `Z(Z−1)·S`, so all
  `A`-dependence is in `S/(A(A−1))`.
* `mirror_eq_flat_add_correction`: for two states (the two members of a mirror pair) the
  displacement is the flat displacement `2Z·S/(A(A−1))` plus the difference of the two corrections.

No physical identification and no measured number appear.
-/

namespace QOU.Nuclear.CoulombHeckePairWeight

open Finset

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {R : Type*} [CommRing R]

/-- Placements of `Z` protons on the sites. -/
abbrev placements (ι : Type*) [Fintype ι] (Z : ℕ) : Finset (Finset ι) :=
  (univ : Finset ι).powersetCard Z

/-- Pair weight of the state `μ`: the weight of the placements that put protons on both `i`, `j`. -/
def pairWeight (μ : Finset ι → R) (Z : ℕ) (i j : ι) : R :=
  ∑ c ∈ placements ι Z, if i ∈ c ∧ j ∈ c then μ c else 0

omit [DecidableEq ι] in
private lemma filter_offDiag_eq (c : Finset ι) [DecidableEq ι] :
    (univ : Finset ι).offDiag.filter (fun p => p.1 ∈ c ∧ p.2 ∈ c) = c.offDiag := by
  ext p
  simp only [mem_filter, mem_offDiag, mem_univ, true_and]
  tauto

/-- **The `Z(Z−1)` count holds for every state.** -/
theorem sum_offDiag_pairWeight (μ : Finset ι → R) (Z : ℕ) :
    ∑ p ∈ (univ : Finset ι).offDiag, pairWeight μ Z p.1 p.2
      = ((Z * (Z - 1) : ℕ) : R) * ∑ c ∈ placements ι Z, μ c := by
  unfold pairWeight
  rw [Finset.sum_comm, Finset.mul_sum]
  refine Finset.sum_congr rfl fun c hc => ?_
  have hcard : c.card = Z := (Finset.mem_powersetCard.mp hc).2
  rw [← Finset.sum_filter, Finset.sum_const, filter_offDiag_eq, Finset.offDiag_card, hcard,
    nsmul_eq_mul, Nat.mul_sub_one]

/-- **The flat value is forced.** If every ordered pair of distinct sites has the same weight `w`,
then `w · A(A−1) = Z(Z−1) · Σμ`, with `A` the number of sites. -/
theorem flat_pairWeight_eq (μ : Finset ι → R) (Z : ℕ) (w : R)
    (hw : ∀ i j, i ≠ j → pairWeight μ Z i j = w) :
    w * ((Fintype.card ι * (Fintype.card ι - 1) : ℕ) : R)
      = ((Z * (Z - 1) : ℕ) : R) * ∑ c ∈ placements ι Z, μ c := by
  rw [← sum_offDiag_pairWeight]
  rw [Finset.sum_congr rfl fun p hp => hw p.1 p.2 (Finset.mem_offDiag.mp hp).2.2,
    Finset.sum_const, Finset.offDiag_card, Finset.card_univ, nsmul_eq_mul, mul_comm,
    Nat.mul_sub_one]

/-- Pair energy over ordered pairs of distinct sites (each unordered pair counted twice). -/
def pairEnergy (w V : ι → ι → R) : R :=
  ∑ p ∈ (univ : Finset ι).offDiag, w p.1 p.2 * V p.1 p.2

/-- Energy = flat part + correction, for any reference weight `wbar`. -/
theorem pairEnergy_eq_flat_add_correction (w V : ι → ι → R) (wbar : R) :
    pairEnergy w V = wbar * pairEnergy (fun _ _ => 1) V
      + pairEnergy (fun i j => w i j - wbar) V := by
  unfold pairEnergy
  rw [Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun p _ => ?_
  ring

/-- **The correction only sees the spread of the potential.** If the correction weights add up to
zero (as they do for any state normalised against its flat value, by `sum_offDiag_pairWeight`),
subtracting any constant `v` from the potential leaves the correction unchanged. -/
theorem correction_shift (δ V : ι → ι → R) (v : R)
    (hδ : ∑ p ∈ (univ : Finset ι).offDiag, δ p.1 p.2 = 0) :
    pairEnergy δ V = pairEnergy δ (fun i j => V i j - v) := by
  unfold pairEnergy
  have : ∑ p ∈ (univ : Finset ι).offDiag, δ p.1 p.2 * (V p.1 p.2 - v)
      = ∑ p ∈ (univ : Finset ι).offDiag, δ p.1 p.2 * V p.1 p.2
        - (∑ p ∈ (univ : Finset ι).offDiag, δ p.1 p.2) * v := by
    rw [Finset.sum_mul, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun p _ => by ring
  rw [this, hδ, zero_mul, sub_zero]

/-- A constant potential sees no correction. -/
theorem correction_const (δ : ι → ι → R) (v : R)
    (hδ : ∑ p ∈ (univ : Finset ι).offDiag, δ p.1 p.2 = 0) :
    pairEnergy δ (fun _ _ => v) = 0 := by
  rw [correction_shift δ _ v hδ]
  unfold pairEnergy
  simp

/-- **Mirror displacement.** For two states with pair weights `w₁` (for `Z + 1` protons) and `w₀`
(for `Z`), measured against the flat values `wbar₁`, `wbar₀` with `A(A−1)·wbar_Z = Z(Z−1)`, the
displacement is the flat one, `2Z·S` over `A(A−1)`, plus the difference of the corrections. Stated
division-free, with `S = pairEnergy 1 V` (ordered pairs). -/
theorem mirror_eq_flat_add_correction (w₁ w₀ V : ι → ι → R) (wbar₁ wbar₀ N : R) (Z : ℕ)
    (h₁ : N * wbar₁ = ((Z + 1 : ℕ) : R) * Z) (h₀ : N * wbar₀ = (Z : R) * (Z - 1)) :
    N * (pairEnergy w₁ V - pairEnergy w₀ V)
      = 2 * Z * pairEnergy (fun _ _ => 1) V
        + N * (pairEnergy (fun i j => w₁ i j - wbar₁) V
          - pairEnergy (fun i j => w₀ i j - wbar₀) V) := by
  rw [pairEnergy_eq_flat_add_correction w₁ V wbar₁, pairEnergy_eq_flat_add_correction w₀ V wbar₀]
  have e : N * wbar₁ - N * wbar₀ = 2 * Z := by rw [h₁, h₀]; push_cast; ring
  linear_combination pairEnergy (fun _ _ => (1 : R)) V * e

/-! ## Where the `A`-dependence sits (follow-up F2) -/

/-- Pure-Coulomb site sum, ring-first: `k p` is the kernel value `1/(d·ρ_p)` on the ordered pair `p`,
given only through the relation `(d·ρ_p)·k_p = 1`; no division is used. -/
def coulombSiteSum (k : ι → ι → R) : R :=
  ∑ p ∈ (univ : Finset ι).offDiag, k p.1 p.2

/-- **Homogeneity.** If `k` is the kernel at spacing `d` and `k₁` the kernel at spacing `1`
(`(d·ρ)·k = 1`, `ρ·k₁ = 1` on every pair) and `d·dinv = 1`, then `S(d) = dinv · S(1)`. -/
theorem coulombSiteSum_smul (ρ k k₁ : ι → ι → R) (d dinv : R) (hd : d * dinv = 1)
    (hk : ∀ i j, d * ρ i j * k i j = 1) (hk₁ : ∀ i j, ρ i j * k₁ i j = 1) :
    coulombSiteSum k = dinv * coulombSiteSum k₁ := by
  unfold coulombSiteSum
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun p _ => ?_
  linear_combination (-k p.1 p.2) * hd + (-(k p.1 p.2 * d * dinv)) * hk₁ p.1 p.2
    + (dinv * k₁ p.1 p.2) * hk p.1 p.2

/-- **The flat Coulomb energy is `Z(Z−1)·σ(A)`, division-free.** If the flat weight satisfies
`wbar · A(A−1) = Z(Z−1)` (`flat_pairWeight_eq`), then `A(A−1)` times the flat energy is
`Z(Z−1)·S`: the energy depends on `Z` only through `Z(Z−1)`, and all `A`-dependence is in
`S/(A(A−1))`, a function of the site set alone. -/
theorem flat_energy_factor (V : ι → ι → R) (Z : ℕ) (wbar : R)
    (hw : wbar * ((Fintype.card ι * (Fintype.card ι - 1) : ℕ) : R) = ((Z * (Z - 1) : ℕ) : R)) :
    ((Fintype.card ι * (Fintype.card ι - 1) : ℕ) : R) * (wbar * pairEnergy (fun _ _ => 1) V)
      = ((Z * (Z - 1) : ℕ) : R) * pairEnergy (fun _ _ => 1) V := by
  rw [← hw]
  ring

end QOU.Nuclear.CoulombHeckePairWeight
