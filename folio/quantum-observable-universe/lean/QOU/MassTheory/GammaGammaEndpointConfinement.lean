import QOU.MassTheory.GammaGammaFrobeniusSelection

/-!
# Endpoint confinement: γγ production is confined at its inputs and outputs only

Owner guidance, 2026-11-28 (project thread "Tie confinement to γγ production"),
verbatim: *"Not every step of a normal form calculation needs to be confined, think
of quantum tunneling and such. It's only the inputs and outputs should be in
confined States"*, and *"Like a local minimum of an ILP or sdp problem."*

This file states that guidance as a definition on top of reading 3
(`FrobeniusFeasible`, owner ruling 2026-09-12), and proves what it does on the
photon-vertex chain of `H₃` and on the meson word of `def:categorical-meson`.
No new confinement predicate is introduced: *confined* means `FrobeniusFeasible`,
the per-block character test `tr π_λ(w) ≥ 0` on every block with `y_λ > 0`.

## Definitions

* A **process** is a finite sequence `x 0, x 1, …, x m` of candidates (photon
  insertions or normal-form rewrites between consecutive terms).
* `EndpointConfined B y x m` — `x 0` and `x m` are confined. Nothing is asked of
  `x 1, …, x (m-1)`.
* `StepwiseConfined B y x m` — every `x j`, `j ≤ m`, is confined. Kept only for
  contrast: it is the reading the owner rejected.
* `ConfinedIsland B y x k` — `x k` is confined and both neighbours `x (k-1)`,
  `x (k+1)` are not: an isolated feasible point, i.e. a strict local minimum of any
  cost on the feasible part of the chain (the owner's ILP / SDP picture).

## What is proved (all sorry-free)

Abstract, over block data on any ordered ring `[Ring R] [PartialOrder R]`:

* `EndpointConfined.of_stepwise` — stepwise implies endpoint.
* `frobeniusFeasible_congr` — confinement depends only on the block images, so a
  normal-form rewrite (which does not change the element) can never change it. The
  only things that can be unconfined in a computation are partial products and
  individual terms, never the element under rewriting.

On `H₃` at the Hoefsmit data, for every `1 < q ≤ 23/20` and every weight with
`y_(2,1) > 0`:

* `vertexChain_tunnel_vacuum_borromean` — the photon-vertex path
  `1 → V → V² → V³ = β_Bor` is endpoint-confined while **both** interior points are
  unconfined.
* `vertexChain_tunnel_borromean_six` — `V³ → V⁴ → V⁵ → V⁶` likewise.
* `vertexChain_not_stepwise` — **no** stepwise-confined vertex path leaves the
  vacuum: under the stepwise reading `β_Bor` is unreachable. So the stepwise reading
  selects nothing, and unconfined intermediates are necessary, not optional.
* `confinedIsland_three`, `confinedIsland_six` — `V³` and `V⁶` are isolated
  confined points of the chain (strict local minima of the crossing count on its
  feasible part); passing from one to the next crosses two unconfined steps.
* `hoefsmit_braid`, `hoefsmit_twist_std` — the Hoefsmit matrices satisfy the braid
  relation, and the full twist `Δ² = (σ₀σ₁)³` maps to the identity on `(2,1)`.
* `frobeniusFeasible_twist_append_iff` — **twist invariance**: `Δ²·w` is confined
  iff `w` is (`Δ²` is `q⁶`, `1`, `q⁻⁶` on the three blocks, all positive).
* `h3Blocks_pion_eq` — **the meson word `(σ₀σ₁)²σ₁σ₀` has the same block images as
  `Δ²·σ₀σ₁⁻¹`**: the pion is one photon vertex dressed by the central full twist.
  (In `B₃` the identity `(σ₀σ₁)²σ₁σ₀ = (σ₀σ₁)³σ₀σ₁⁻¹` is a one-line consequence of
  the braid relation.)
* `pion_not_frobeniusFeasible`, `pion_not_endpoint` — so the pion is not confined,
  and **no endpoint-confined process of any length ends at it**, for every `q` in
  the interval. The obstruction is path-independent: it is the pion's own `(2,1)`
  character `−1 − h²`, which equals that of one vertex.

## What is NOT proved

* Nothing about `k > 7` on the vertex chain. (The `3 ∣ k` pattern of confined powers
  breaks at `k = 23` at the proton pin, measured, not proved: see the docstring of
  `GammaGammaSelectionAllK`; this file makes no claim there. That file already proves
  that reading 3 selects `β_Bor` among all γγ words of `H₃`.)
* Nothing about the full twelve-term photon grammar, about `H₆`, or about any
  energy or collision parameter: which jumps a collision allows is not a theorem
  here, and no physical scale enters.
* Reading 3 remains the owner's provisional reading of the confinement SDP.
* No AME, CODATA, PDG value or census is read anywhere in the cone.

## Base ring (§7c)

The abstract layer is over a generic ordered ring. The `H₃` results are over `ℝ`,
as in steps 3–5 (`GammaGammaFrobeniusSelection`), because the interval lemmas are.
-/

namespace QOU.Mass.GammaGammaEndpointConfinement

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaSelectorH3
open QOU.Mass.GammaGammaVertexOrder
open QOU.Mass.GammaGammaFrobeniusSelection

/-! ## The endpoint definition, abstractly -/

section Abstract

variable {R : Type*} [Ring R] [PartialOrder R]
variable {W ι : Type*} {d : ι → ℕ}

/-- **Endpoint confinement**: the input `x 0` and the output `x m` of a process
are confined (reading 3). The interior terms are unconstrained. -/
def EndpointConfined (B : WedderburnBlocks R W ι d) (y : ι → R) (x : ℕ → W) (m : ℕ) :
    Prop :=
  FrobeniusFeasible B y (x 0) ∧ FrobeniusFeasible B y (x m)

/-- **Stepwise confinement**: every term of the process is confined. Stated for
contrast only. -/
def StepwiseConfined (B : WedderburnBlocks R W ι d) (y : ι → R) (x : ℕ → W) (m : ℕ) :
    Prop :=
  ∀ j ≤ m, FrobeniusFeasible B y (x j)

/-- **A confined island**: `x k` is confined and its two neighbours on the chain are
not. On the feasible part of the chain, `x k` is then a strict local minimum of any
cost, which is the owner's local-minimum picture. -/
def ConfinedIsland (B : WedderburnBlocks R W ι d) (y : ι → R) (x : ℕ → W) (k : ℕ) :
    Prop :=
  FrobeniusFeasible B y (x k) ∧ ¬ FrobeniusFeasible B y (x (k - 1)) ∧
    ¬ FrobeniusFeasible B y (x (k + 1))

theorem EndpointConfined.of_stepwise {B : WedderburnBlocks R W ι d} {y : ι → R}
    {x : ℕ → W} {m : ℕ} (h : StepwiseConfined B y x m) : EndpointConfined B y x m :=
  ⟨h 0 (Nat.zero_le _), h m le_rfl⟩

/-- **Confinement sees only the element.** Two candidates with the same block
images are confined together. A normal-form rewrite does not change the element,
so it cannot change confinement. -/
theorem frobeniusFeasible_congr {B : WedderburnBlocks R W ι d} (y : ι → R) {w w' : W}
    (h : ∀ l, B.proj w l = B.proj w' l) :
    FrobeniusFeasible B y w ↔ FrobeniusFeasible B y w' := by
  unfold FrobeniusFeasible
  simp only [h]

end Abstract

/-! ## The vertex chain on `H₃`: two more terms of the sign table -/

section Chain

/-- Three-term trace recurrence for any `2 × 2` matrix with `M² = t·M − 1`. -/
theorem trace_pow_add_two {R : Type*} [CommRing R] (M : Matrix (Fin 2) (Fin 2) R) (t : R)
    (hM : M * M = t • M - 1) (k : ℕ) :
    (M ^ (k + 2)).trace = t * (M ^ (k + 1)).trace - (M ^ k).trace := by
  have : M ^ (k + 2) = t • M ^ (k + 1) - M ^ k := by
    rw [pow_add, pow_two, hM, mul_sub, mul_smul_comm, mul_one, ← pow_succ]
  rw [this, Matrix.trace_sub, Matrix.trace_smul, smul_eq_mul]

/-- `χ₆ = x⁶ + 6x⁵ + 9x⁴ − 4x³ − 12x² + 2` and
`χ₇ = −x⁷ − 7x⁶ − 14x⁵ + 21x³ + 7x² − 7x − 1`, `x = h²`. -/
theorem hoefsmitVtx_traces_six_seven {q b : ℝ} (hq1 : 1 < q) (hbr : HoefsmitRoot q b) :
    (hoefsmitVtx q b ^ 6).trace =
        (hOf q ^ 2) ^ 6 + 6 * (hOf q ^ 2) ^ 5 + 9 * (hOf q ^ 2) ^ 4 - 4 * (hOf q ^ 2) ^ 3
          - 12 * (hOf q ^ 2) ^ 2 + 2 ∧
      (hoefsmitVtx q b ^ 7).trace =
        -(hOf q ^ 2) ^ 7 - 7 * (hOf q ^ 2) ^ 6 - 14 * (hOf q ^ 2) ^ 5 + 21 * (hOf q ^ 2) ^ 3
          + 7 * (hOf q ^ 2) ^ 2 - 7 * hOf q ^ 2 - 1 := by
  obtain ⟨hqinv, hh, ha, ha', hb, hq21⟩ := hoefsmit_relations hq1 hbr
  have hsq := vtx_sq hqinv hh ha ha' hb hq21
  obtain ⟨_, _, _, t4, t5⟩ := hoefsmitVtx_traces hq1 hbr
  unfold hoefsmitVtx at t4 t5 ⊢
  have r6 := trace_pow_add_two _ _ hsq 4
  have r7 := trace_pow_add_two _ _ hsq 5
  simp only [Nat.reduceAdd] at r6 r7
  have e6 : (vtx q (hoefsmitA q) b (hoefsmitA' q) (hOf q) ^ 6).trace =
      (hOf q ^ 2) ^ 6 + 6 * (hOf q ^ 2) ^ 5 + 9 * (hOf q ^ 2) ^ 4 - 4 * (hOf q ^ 2) ^ 3
        - 12 * (hOf q ^ 2) ^ 2 + 2 := by
    rw [r6, t5, t4]; ring
  exact ⟨e6, by rw [r7, e6, t5]; ring⟩

theorem chi_six_seven_signs_of_small {x : ℝ} (hx : 0 < x) (hx1 : x ≤ 1 / 10) :
    0 < x ^ 6 + 6 * x ^ 5 + 9 * x ^ 4 - 4 * x ^ 3 - 12 * x ^ 2 + 2 ∧
      -x ^ 7 - 7 * x ^ 6 - 14 * x ^ 5 + 21 * x ^ 3 + 7 * x ^ 2 - 7 * x - 1 < 0 := by
  have h2 : x ^ 2 ≤ x / 10 := by nlinarith
  have h3 : x ^ 3 ≤ x / 100 := by nlinarith [pow_nonneg hx.le 2]
  have p4 : 0 ≤ x ^ 4 := by positivity
  have p5 : 0 ≤ x ^ 5 := by positivity
  have p6 : 0 ≤ x ^ 6 := by positivity
  have p7 : 0 ≤ x ^ 7 := by positivity
  have p2 : 0 ≤ x ^ 2 := by positivity
  refine ⟨by nlinarith, by nlinarith⟩

/-- The photon-vertex chain `k ↦ V^k = (σ₀σ₁⁻¹)^k`. -/
def vertexChain : ℕ → Word := vertexPow

/-- **The sign table on `k = 0 … 7`** as confinement, for every `1 < q ≤ 23/20` and
every weight with `y_(2,1) > 0`: confined at `k = 0, 3, 6`, unconfined at
`k = 1, 2, 4, 5, 7`. -/
theorem vertexChain_table {q b : ℝ} (hq1 : 1 < q) (hq2 : q ≤ 23 / 20)
    (hbr : HoefsmitRoot q b) (y : H3Block → ℝ) (hy : 0 < y .std) :
    FrobeniusFeasible (hoefsmitH3 q b) y (vertexChain 0) ∧
      ¬ FrobeniusFeasible (hoefsmitH3 q b) y (vertexChain 1) ∧
      ¬ FrobeniusFeasible (hoefsmitH3 q b) y (vertexChain 2) ∧
      FrobeniusFeasible (hoefsmitH3 q b) y (vertexChain 3) ∧
      ¬ FrobeniusFeasible (hoefsmitH3 q b) y (vertexChain 4) ∧
      ¬ FrobeniusFeasible (hoefsmitH3 q b) y (vertexChain 5) ∧
      FrobeniusFeasible (hoefsmitH3 q b) y (vertexChain 6) ∧
      ¬ FrobeniusFeasible (hoefsmitH3 q b) y (vertexChain 7) := by
  have hq : 0 < q := by linarith
  obtain ⟨n1, n2, f3, n4, n5⟩ := hoefsmit_vertexPow_frobenius_table hq1 hq2 hbr y hy
  obtain ⟨hx, hx1⟩ := hOf_sq_bounds hq1 hq2
  obtain ⟨s6, s7⟩ := chi_six_seven_signs_of_small hx hx1
  obtain ⟨t6, t7⟩ := hoefsmitVtx_traces_six_seven hq1 hbr
  refine ⟨nil_frobeniusFeasible hq _ y, n1, n2, f3, n4, n5, ?_, ?_⟩
  · show FrobeniusFeasible (hoefsmitH3 q b) y (vertexPow 6)
    rw [hoefsmitH3_vertexPow_iff hq y]
    intro _; rw [t6]; exact s6.le
  · show ¬ FrobeniusFeasible (hoefsmitH3 q b) y (vertexPow 7)
    rw [hoefsmitH3_vertexPow_iff hq y]
    intro hf; have := hf hy; rw [t7] at this; linarith

/-- **Tunnelling into `β_Bor`**: the path `1 → V → V² → V³` is endpoint-confined and
both interior points are unconfined. -/
theorem vertexChain_tunnel_vacuum_borromean {q b : ℝ} (hq1 : 1 < q) (hq2 : q ≤ 23 / 20)
    (hbr : HoefsmitRoot q b) (y : H3Block → ℝ) (hy : 0 < y .std) :
    EndpointConfined (hoefsmitH3 q b) y vertexChain 3 ∧
      ∀ j, 0 < j → j < 3 → ¬ FrobeniusFeasible (hoefsmitH3 q b) y (vertexChain j) := by
  obtain ⟨f0, n1, n2, f3, -, -, -, -⟩ := vertexChain_table hq1 hq2 hbr y hy
  refine ⟨⟨f0, f3⟩, ?_⟩
  intro j hj0 hj3
  interval_cases j
  · exact n1
  · exact n2

/-- **Tunnelling from `V³` to `V⁶`**: endpoint-confined, both interior points
unconfined. -/
theorem vertexChain_tunnel_borromean_six {q b : ℝ} (hq1 : 1 < q) (hq2 : q ≤ 23 / 20)
    (hbr : HoefsmitRoot q b) (y : H3Block → ℝ) (hy : 0 < y .std) :
    EndpointConfined (hoefsmitH3 q b) y (fun j => vertexChain (j + 3)) 3 ∧
      ∀ j, 0 < j → j < 3 →
        ¬ FrobeniusFeasible (hoefsmitH3 q b) y (vertexChain (j + 3)) := by
  obtain ⟨-, -, -, f3, n4, n5, f6, -⟩ := vertexChain_table hq1 hq2 hbr y hy
  refine ⟨⟨f3, f6⟩, ?_⟩
  intro j hj0 hj3
  interval_cases j
  · exact n4
  · exact n5

/-- **The stepwise reading selects nothing**: no stepwise-confined vertex path of
positive length starts at the vacuum. So `β_Bor`, and every other non-trivial vertex
power, is unreachable under it. -/
theorem vertexChain_not_stepwise {q b : ℝ} (hq1 : 1 < q) (hq2 : q ≤ 23 / 20)
    (hbr : HoefsmitRoot q b) (y : H3Block → ℝ) (hy : 0 < y .std) {m : ℕ} (hm : 1 ≤ m) :
    ¬ StepwiseConfined (hoefsmitH3 q b) y vertexChain m := by
  obtain ⟨-, n1, -⟩ := vertexChain_table hq1 hq2 hbr y hy
  intro h
  exact n1 (h 1 hm)

/-- `V³ = β_Bor` is a confined island of the vertex chain. -/
theorem confinedIsland_three {q b : ℝ} (hq1 : 1 < q) (hq2 : q ≤ 23 / 20)
    (hbr : HoefsmitRoot q b) (y : H3Block → ℝ) (hy : 0 < y .std) :
    ConfinedIsland (hoefsmitH3 q b) y vertexChain 3 := by
  obtain ⟨-, -, n2, f3, n4, -⟩ := vertexChain_table hq1 hq2 hbr y hy
  exact ⟨f3, n2, n4⟩

/-- `V⁶` is a confined island of the vertex chain. -/
theorem confinedIsland_six {q b : ℝ} (hq1 : 1 < q) (hq2 : q ≤ 23 / 20)
    (hbr : HoefsmitRoot q b) (y : H3Block → ℝ) (hy : 0 < y .std) :
    ConfinedIsland (hoefsmitH3 q b) y vertexChain 6 := by
  obtain ⟨-, -, -, -, -, n5, f6, n7⟩ := vertexChain_table hq1 hq2 hbr y hy
  exact ⟨f6, n5, n7⟩

end Chain

/-! ## The full twist and the meson word -/

section TwoByTwoGeneric

variable {R : Type*} [Field R]

/-- **Braid relation** for the Hoefsmit-shaped pair `diag(q, −qᵢ)`, `[[a, b], [b, a']]`
under the Hoefsmit relations (`qᵢ` stands for `q⁻¹`). -/
theorem braid_generic {q qi a a' b : R} (hqi : q * qi = 1)
    (hA : a * q * (1 + q ^ 2) = -1) (ha' : a' = -q ^ 4 * a) (hb : b ^ 2 = a * a' + 1) :
    !![q, 0; 0, -qi] * !![a, b; b, a'] * !![q, 0; 0, -qi] =
      !![a, b; b, a'] * !![q, 0; 0, -qi] * !![a, b; b, a'] := by
  have g1 : q * qi - 1 = 0 := by rw [hqi]; ring
  have g2 : a * q * (1 + q ^ 2) + 1 = 0 := by rw [hA]; ring
  have g4 : a' + q ^ 4 * a = 0 := by rw [ha']; ring
  have g3 : b ^ 2 - a * a' - 1 = 0 := by rw [hb]; ring
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (a ^ 2 * q - a * q ^ 2) * g1 + (-a * q * qi + qi) * g2 + (a * qi) * g4
      + qi * g3
  · linear_combination (a * b * q) * g1 + (-b * q * qi) * g2 + (b * qi) * g4
  · linear_combination (a * b * q) * g1 + (-b * q * qi) * g2 + (b * qi) * g4
  · linear_combination (a * a' * q - a * q ^ 2 + a * q * qi + a' + qi) * g1
      + (-a' * q * qi - q * qi ^ 2 - q + qi) * g2 + (a' * qi + qi ^ 2 + 1) * g4 + (-q) * g3

/-- `tr(σ₀σ₁) = −1` on `(2,1)`. -/
theorem trace_s0s1_generic {q qi a a' b : R} (hqi : q * qi = 1)
    (hA : a * q * (1 + q ^ 2) = -1) (ha' : a' = -q ^ 4 * a) :
    (!![q, 0; 0, -qi] * !![a, b; b, a']).trace = -1 := by
  have g1 : q * qi - 1 = 0 := by rw [hqi]; ring
  have g2 : a * q * (1 + q ^ 2) + 1 = 0 := by rw [hA]; ring
  have g4 : a' + q ^ 4 * a = 0 := by rw [ha']; ring
  simp [Matrix.trace_fin_two]
  linear_combination (-a * q - 1) * g1 + (q * qi) * g2 + (-qi) * g4

/-- `det(σ₀σ₁) = 1` on `(2,1)`. -/
theorem det_s0s1_generic {q qi a a' b : R} (hqi : q * qi = 1) (hb : b ^ 2 = a * a' + 1) :
    (!![q, 0; 0, -qi] * !![a, b; b, a']).det = 1 := by
  have g1 : q * qi - 1 = 0 := by rw [hqi]; ring
  have g3 : b ^ 2 - a * a' - 1 = 0 := by rw [hb]; ring
  simp [Matrix.det_fin_two]
  linear_combination (-a * a' + b ^ 2) * g1 + g3

/-- If `M` is `2 × 2` with `tr M = −1`, `det M = 1`, then `M³ = 1`. -/
theorem cube_eq_one_of_trace_det {M : Matrix (Fin 2) (Fin 2) R} (ht : M.trace = -1)
    (hd : M.det = 1) : M * M * M = 1 := by
  have hsq := sq_eq_of_det_one M hd
  rw [ht] at hsq
  rw [hsq, sub_mul, smul_mul_assoc, hsq, one_mul]
  simp only [neg_smul, one_smul, neg_sub]
  abel

end TwoByTwoGeneric

section Twist

/-- The full twist `Δ² = (σ₀σ₁)³` on three strands. -/
def twist : Word :=
  [⟨0, true⟩, ⟨1, true⟩, ⟨0, true⟩, ⟨1, true⟩, ⟨0, true⟩, ⟨1, true⟩]

/-- The meson word `(σ₀σ₁)²σ₁σ₀` of `def:categorical-meson` (closure the cinquefoil
`T(2,5)`). -/
def pion : Word :=
  [⟨0, true⟩, ⟨1, true⟩, ⟨0, true⟩, ⟨1, true⟩, ⟨1, true⟩, ⟨0, true⟩]

theorem stdImage_append {R : Type*} [Field R] (S : ℕ → Matrix (Fin 2) (Fin 2) R) (h : R)
    (u v : Word) : stdImage S h (u ++ v) = stdImage S h u * stdImage S h v := by
  simp [stdImage, List.map_append, List.prod_append]

variable {q b : ℝ}

/-- The Hoefsmit relations in the form the generic lemmas take. -/
theorem hoefsmit_generic_relations (hq1 : 1 < q) (hbr : HoefsmitRoot q b) :
    q * q⁻¹ = 1 ∧ hoefsmitA q * q * (1 + q ^ 2) = -1 ∧
      hoefsmitA' q = -q ^ 4 * hoefsmitA q ∧
      b ^ 2 = hoefsmitA q * hoefsmitA' q + 1 := by
  obtain ⟨hqinv, hh, ha, ha', hb, hq21⟩ := hoefsmit_relations hq1 hbr
  refine ⟨hqinv, hoefsmit_a_mul hqinv hh ha hq21, ha', hb⟩

/-- **The Hoefsmit matrices satisfy the braid relation** `σ₀σ₁σ₀ = σ₁σ₀σ₁`. -/
theorem hoefsmit_braid (hq1 : 1 < q) (hbr : HoefsmitRoot q b) :
    hoefsmitSigma0 q * hoefsmitSigma1 (hoefsmitA q) b (hoefsmitA' q) * hoefsmitSigma0 q =
      hoefsmitSigma1 (hoefsmitA q) b (hoefsmitA' q) * hoefsmitSigma0 q *
        hoefsmitSigma1 (hoefsmitA q) b (hoefsmitA' q) := by
  obtain ⟨hqi, hA, ha', hb⟩ := hoefsmit_generic_relations hq1 hbr
  exact braid_generic hqi hA ha' hb

/-- **The full twist is the identity on the `(2,1)` block.** -/
theorem hoefsmit_twist_std (hq1 : 1 < q) (hbr : HoefsmitRoot q b) :
    stdImage (hoefsmitGen q (hoefsmitA q) b (hoefsmitA' q)) (hOf q) twist = 1 := by
  obtain ⟨hqi, hA, ha', hb⟩ := hoefsmit_generic_relations hq1 hbr
  have h3 : hoefsmitSigma0 q * hoefsmitSigma1 (hoefsmitA q) b (hoefsmitA' q) *
      (hoefsmitSigma0 q * hoefsmitSigma1 (hoefsmitA q) b (hoefsmitA' q)) *
      (hoefsmitSigma0 q * hoefsmitSigma1 (hoefsmitA q) b (hoefsmitA' q)) = 1 :=
    cube_eq_one_of_trace_det (trace_s0s1_generic (b := b) hqi hA ha')
      (det_s0s1_generic (a := hoefsmitA q) hqi hb)
  simp only [stdImage, twist, crossingImage, hoefsmitGen, List.map_cons, List.map_nil,
    List.prod_cons, List.prod_nil, if_true, mul_one]
  simpa [Matrix.mul_assoc] using h3

/-- **The pion has the block images of `Δ²·σ₀σ₁⁻¹`** on `(2,1)`. -/
theorem hoefsmit_pion_std (hq1 : 1 < q) (hbr : HoefsmitRoot q b) :
    stdImage (hoefsmitGen q (hoefsmitA q) b (hoefsmitA' q)) (hOf q) pion =
      stdImage (hoefsmitGen q (hoefsmitA q) b (hoefsmitA' q)) (hOf q) (twist ++ vertex 0) := by
  obtain ⟨hqinv, hh, ha, ha', hb, hq21⟩ := hoefsmit_relations hq1 hbr
  have hq : 0 < q := by linarith
  have hY : hoefsmitSigma1 (hoefsmitA q) b (hoefsmitA' q) *
      (hoefsmitSigma1 (hoefsmitA q) b (hoefsmitA' q) - hOf q • (1 : Matrix (Fin 2) (Fin 2) ℝ))
        = 1 := by
    rw [mul_sub, hoefsmit_std_sigma1_hecke hq hq1.ne' hbr, mul_smul_comm, mul_one]
    abel
  have hB := hoefsmit_braid hq1 hbr
  rw [stdImage_append, hoefsmit_twist_std hq1 hbr, one_mul, stdImage_vertex_zero]
  set A := hoefsmitSigma0 q
  set C := hoefsmitSigma1 (hoefsmitA q) b (hoefsmitA' q)
  set Y := C - hOf q • (1 : Matrix (Fin 2) (Fin 2) ℝ)
  have hM3 : A * C * (A * C) * (A * C) = 1 := by
    obtain ⟨hqi, hA, ha'', hb'⟩ := hoefsmit_generic_relations hq1 hbr
    exact cube_eq_one_of_trace_det (trace_s0s1_generic (b := b) hqi hA ha'')
      (det_s0s1_generic (a := hoefsmitA q) hqi hb')
  have lhs : stdImage (hoefsmitGen q (hoefsmitA q) b (hoefsmitA' q)) (hOf q) pion =
      A * (C * (A * (C * (C * A)))) := by
    simp [stdImage, pion, crossingImage, hoefsmitGen, A, C]
  rw [lhs]
  calc A * (C * (A * (C * (C * A))))
      = A * (C * (A * (C * (C * A)))) * (C * Y) := by rw [hY, mul_one]
    _ = A * C * A * C * (C * A * C) * Y := by simp only [Matrix.mul_assoc]
    _ = A * C * A * C * (A * C * A) * Y := by rw [hB]
    _ = (A * C * (A * C) * (A * C)) * (A * Y) := by simp only [Matrix.mul_assoc]
    _ = A * Y := by rw [hM3, one_mul]

/-- On the one-dimensional blocks `Δ²` is `q⁶` (trivial) and `q⁻⁶` (alternating). -/
theorem trivChar_twist (q : ℝ) : trivChar q twist = q ^ 6 := by
  simp [trivChar, twist]; ring

theorem altChar_twist (q : ℝ) : altChar q twist = (q⁻¹) ^ 6 := by
  simp [altChar, twist]; ring

/-- **Twist invariance of confinement**: `Δ²·w` is confined iff `w` is, for every
word `w` and every weight `y`. -/
theorem frobeniusFeasible_twist_append_iff (hq1 : 1 < q) (hbr : HoefsmitRoot q b)
    (y : H3Block → ℝ) (w : Word) :
    FrobeniusFeasible (hoefsmitH3 q b) y (twist ++ w) ↔ FrobeniusFeasible (hoefsmitH3 q b) y w := by
  have hq : 0 < q := by linarith
  have p6 : 0 < q ^ 6 := by positivity
  have pi6 : 0 < (q⁻¹) ^ 6 := by positivity
  have key : ∀ l : H3Block, ((hoefsmitH3 q b).proj (twist ++ w) l).trace =
      (match l with | .triv => q ^ 6 | .std => 1 | .sgn => (q⁻¹) ^ 6) *
        ((hoefsmitH3 q b).proj w l).trace := by
    intro l
    cases l
    · show (Matrix.diagonal fun _ => trivChar q (twist ++ w)).trace =
        q ^ 6 * (Matrix.diagonal fun _ => trivChar q w).trace
      simp [trivChar_append, trivChar_twist, Matrix.trace_diagonal]; ring
    · show (stdImage _ _ (twist ++ w)).trace = 1 * (stdImage _ _ w).trace
      rw [stdImage_append, hoefsmit_twist_std hq1 hbr, one_mul, one_mul]
    · show (Matrix.diagonal fun _ => altChar q (twist ++ w)).trace =
        (q⁻¹) ^ 6 * (Matrix.diagonal fun _ => altChar q w).trace
      simp [altChar_append, altChar_twist, Matrix.trace_diagonal]; ring
  unfold FrobeniusFeasible
  refine forall_congr' fun l => imp_congr_right fun _ => ?_
  rw [key l]
  cases l
  · exact mul_nonneg_iff_of_pos_left p6
  · simp
  · exact mul_nonneg_iff_of_pos_left pi6

/-- **The pion has the block images of `Δ²·σ₀σ₁⁻¹` on all three blocks.** -/
theorem h3Blocks_pion_eq (hq1 : 1 < q) (hbr : HoefsmitRoot q b) (l : H3Block) :
    (hoefsmitH3 q b).proj pion l = (hoefsmitH3 q b).proj (twist ++ vertex 0) l := by
  have hq : 0 < q := by linarith
  cases l
  · show Matrix.diagonal (fun _ => trivChar q pion) =
      Matrix.diagonal (fun _ => trivChar q (twist ++ vertex 0))
    congr 1; funext _
    simp [trivChar, pion, twist, vertex, hq.ne']
  · exact hoefsmit_pion_std hq1 hbr
  · show Matrix.diagonal (fun _ => altChar q pion) =
      Matrix.diagonal (fun _ => altChar q (twist ++ vertex 0))
    congr 1; funext _
    simp [altChar, pion, twist, vertex, hq.ne']

/-- **The pion is not confined**, for every `1 < q ≤ 23/20` and every weight with
`y_(2,1) > 0`: it is confined iff one photon vertex is, and that fails. -/
theorem pion_not_frobeniusFeasible (hq1 : 1 < q) (hq2 : q ≤ 23 / 20) (hbr : HoefsmitRoot q b)
    (y : H3Block → ℝ) (hy : 0 < y .std) :
    ¬ FrobeniusFeasible (hoefsmitH3 q b) y pion := by
  rw [frobeniusFeasible_congr y (h3Blocks_pion_eq hq1 hbr),
    frobeniusFeasible_twist_append_iff hq1 hbr]
  obtain ⟨n1, -⟩ := hoefsmit_vertexPow_frobenius_table hq1 hq2 hbr y hy
  have : vertexPow 1 = vertex 0 := by simp [vertexPow]
  rwa [this] at n1

/-- **No endpoint-confined process ends at the pion.** The obstruction does not
depend on the path, only on the pion's own `(2,1)` character. -/
theorem pion_not_endpoint (hq1 : 1 < q) (hq2 : q ≤ 23 / 20) (hbr : HoefsmitRoot q b)
    (y : H3Block → ℝ) (hy : 0 < y .std) (x : ℕ → Word) (m : ℕ)
    (hx : EndpointConfined (hoefsmitH3 q b) y x m) :
    ¬ ∀ l, (hoefsmitH3 q b).proj (x m) l = (hoefsmitH3 q b).proj pion l := by
  intro hl
  exact absurd ((frobeniusFeasible_congr y hl).mp hx.2) (pion_not_frobeniusFeasible hq1 hq2 hbr y hy)

/-- And the dressed nucleon `Δ²·β_Bor` is confined: the twist moves nothing. -/
theorem twist_borromean_frobeniusFeasible (hq1 : 1 < q) (hq2 : q ≤ 23 / 20)
    (hbr : HoefsmitRoot q b) (y : H3Block → ℝ) (hy : 0 < y .std) :
    FrobeniusFeasible (hoefsmitH3 q b) y (twist ++ borromean) := by
  rw [frobeniusFeasible_twist_append_iff hq1 hbr, ← vertexPow_three]
  exact (hoefsmit_vertexPow_frobenius_table hq1 hq2 hbr y hy).2.2.1

end Twist

end QOU.Mass.GammaGammaEndpointConfinement
