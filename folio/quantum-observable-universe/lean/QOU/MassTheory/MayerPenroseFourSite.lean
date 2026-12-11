import Mathlib.Tactic
import QOU.MassTheory.UrsellPartitionFunctionB3

/-!
# Mayer cut at `b₃`: Penrose tree-graph bound for the first dropped cumulant

Red-team row 19 (`docs/audits/2026-12-04-gg-red-team/F-gb-jet-truncation.md`, gap 8 of
`2026-12-04-gg-derivation-chain-red-team.md`): the body-order (Mayer / Ursell) expansion of the
binding is cut at `b₃` with no bound on what is dropped.

The partition function exists (`computations/probes/ursell_partition_function_for_b3_probe.py`):
sites are the nucleons, the pair weight of a bond is the trace of its interface letter
`μ_e ∈ (0, 1)`, and the Mayer variable is `g_e = μ_e − 1 ∈ (−1, 0)`. That is the repulsive
(hard-core-type) range, where Penrose's tree resummation applies.

## Results (any ordered commutative ring)

* `ursell3_eq_penrose3`, `ursell4_eq_penrose4`: the sum over connected graphs on 3 (resp. 4)
  sites equals Penrose's sum over spanning trees `T` of `∏_T g_e · ∏_{R(T)} (1 + g_e)`. The 38
  connected graphs on 4 sites split into 16 Boolean intervals `[T, T ∪ R(T)]`, one per tree
  (Penrose's partition scheme, BFS from site 0, smallest-label parent), checked by a generator
  and then proved here by `ring`.
* `ursell3_tree_bound`, `ursell4_tree_bound`: for `x_e = −g_e ∈ [0, 1]`, the cumulant has the
  fixed sign `(−1)^{n−1}` and size at most the tree sum `Σ_T ∏_T x_e`.
* `treeSum3_le`, `treeSum4_le`: with `x_e ≤ γ`, the tree sums are at most `3γ²` and `16γ³`
  (Cayley counts `3^1`, `4^2`).
* `boolean4_eq`: the corpus's Boolean (inclusion–exclusion) cumulant at 4 sites is the Ursell
  function plus the three perfect matchings, so the two differ exactly there (the probe's
  "0, 0, 3, 40" disconnected remainder at n = 2..5). `boolean4_bound`: `|b₄^Bool| ≤ 16γ³ + 3γ²`.
* Tied to the corpus's objects in `UrsellPartitionFunctionB3`: `phi4_eq_ursell4`;
  `phi4_mayer_bounds` (`−16γ³ ≤ φᵀ₄ ≤ 0` for bond factors `f_e ∈ [1 − γ, 1]`);
  `b4corpus_abs_le` (`|b₄^corpus| ≤ 16γ³ + 3γ²`).

For `A ≤ 4` the 4-site term is the whole tail beyond `b₃`, so for the light nuclei the cut is now
certified: the dropped term is bounded by `16γ³` (Ursell) or `16γ³ + 3γ²` (Boolean), with
`γ = max_e (1 − μ_e)`. No bond value enters a proof; the bound is in terms of `γ`.

Not here: Penrose for general `n` (the same scheme, a combinatorial formalisation), and which
inversion (Ursell or Boolean) the binding should use; that is the open identification recorded
in the probe.

-- Ref: O. Penrose, *Convergence of fugacity expansions for classical systems*, in Statistical
--   Mechanics: Foundations and Applications (1967), the tree-graph identity.
-- Ref: [procacci2016mayer] Procacci–Yuhjtman, arXiv:1508.07379 (library/arxiv-1508.07379v1).
-/

namespace QOU.MassTheory.MayerPenroseFourSite

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem unit_one_sub {x : R} (h : 0 ≤ x ∧ x ≤ 1) : 0 ≤ 1 - x ∧ 1 - x ≤ 1 :=
  ⟨by linarith [h.2], by linarith [h.1]⟩

theorem unit_mul {a b : R} (ha : 0 ≤ a ∧ a ≤ 1) (hb : 0 ≤ b ∧ b ≤ 1) :
    0 ≤ a * b ∧ a * b ≤ 1 :=
  ⟨mul_nonneg ha.1 hb.1, by nlinarith [ha.1, ha.2, hb.1, hb.2]⟩

theorem mul_unit_le {p r : R} (hp : 0 ≤ p) (hr : 0 ≤ r ∧ r ≤ 1) : 0 ≤ p * r ∧ p * r ≤ p :=
  ⟨mul_nonneg hp hr.1, by nlinarith [hr.2]⟩

theorem mono_box {a b A γ : R} (ha : 0 ≤ a ∧ a ≤ A) (hb : 0 ≤ b ∧ b ≤ γ) :
    0 ≤ a * b ∧ a * b ≤ A * γ :=
  ⟨mul_nonneg ha.1 hb.1, mul_le_mul ha.2 hb.2 hb.1 (ha.1.trans ha.2)⟩

/-- Ursell (connected Mayer) function of 3 sites: the sum over the 4 connected
spanning graphs of the product of the Mayer variables `g_e` on their edges. -/
def ursell3 (g01 g02 g12 : R) : R :=
  (g01 * g02) +
  (g01 * g12) +
  (g02 * g12) +
  (g01 * g02 * g12)

/-- Penrose's tree resummation for 3 sites: one term per spanning tree `T`, with the
factor `1 + g_e` over the edges `R(T)` of its Penrose interval. -/
def penrose3 (g01 g02 g12 : R) : R :=
  (g01 * g02) * (1 + g12) +
  (g01 * g12) +
  (g02 * g12)

/-- Tree sum `Σ_T ∏_{e ∈ T} x_e` over the 3 spanning trees of 3 sites. -/
def treeSum3 (x01 x02 x12 : R) : R :=
  (x01 * x02) +
  (x01 * x12) +
  (x02 * x12)

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **Penrose identity, 3 sites.** -/
theorem ursell3_eq_penrose3 (g01 g02 g12 : R) :
    ursell3 g01 g02 g12 = penrose3 g01 g02 g12 := by
  unfold ursell3 penrose3; ring

/-- **Tree-graph bound, 3 sites (Penrose).** With Mayer variables `g_e = −x_e`, `x_e ∈ [0, 1]`
(bond weights `μ_e = 1 − x_e ∈ [0, 1]`), the Ursell function has the fixed sign `(−1)^2`
and its size is at most the tree sum. -/
theorem ursell3_tree_bound (x01 x02 x12 : R)
    (hx01 : 0 ≤ x01 ∧ x01 ≤ 1)
    (hx02 : 0 ≤ x02 ∧ x02 ≤ 1)
    (hx12 : 0 ≤ x12 ∧ x12 ≤ 1) :
    0 ≤ ursell3 (-x01) (-x02) (-x12) ∧ ursell3 (-x01) (-x02) (-x12) ≤ treeSum3 x01 x02 x12 := by
  have key : ursell3 (-x01) (-x02) (-x12) =
      (x01 * x02) * ((1 - x12)) +
      (x01 * x12) * (1) +
      (x02 * x12) * (1) := by
    rw [ursell3_eq_penrose3]; unfold penrose3; ring
  rw [key]; unfold treeSum3
  have hl0 := mul_unit_le (show (0:R) ≤ (x01 * x02) from mul_nonneg (hx01.1) hx02.1) (unit_one_sub hx12)
  have hl1 := mul_unit_le (show (0:R) ≤ (x01 * x12) from mul_nonneg (hx01.1) hx12.1) (⟨zero_le_one, le_rfl⟩)
  have hl2 := mul_unit_le (show (0:R) ≤ (x02 * x12) from mul_nonneg (hx02.1) hx12.1) (⟨zero_le_one, le_rfl⟩)
  constructor
  · linarith [hl0.1, hl1.1, hl2.1]
  · linarith [hl0.2, hl1.2, hl2.2]

/-- With every `x_e ≤ γ`, the tree sum is at most `3 γ^2` (Cayley: `3^1 = 3` trees). -/
theorem treeSum3_le (x01 x02 x12 : R) (γ : R)
    (hx01 : 0 ≤ x01 ∧ x01 ≤ γ)
    (hx02 : 0 ≤ x02 ∧ x02 ≤ γ)
    (hx12 : 0 ≤ x12 ∧ x12 ≤ γ) :
    treeSum3 x01 x02 x12 ≤ 3 * γ ^ 2 := by
  unfold treeSum3
  have t0 := (mono_box (hx01) hx02).2
  have t1 := (mono_box (hx01) hx12).2
  have t2 := (mono_box (hx02) hx12).2
  have hg : γ ^ 2 = γ * γ := by ring
  rw [hg]
  linarith [t0, t1, t2]

/-- Ursell (connected Mayer) function of 4 sites: the sum over the 38 connected
spanning graphs of the product of the Mayer variables `g_e` on their edges. -/
def ursell4 (g01 g02 g03 g12 g13 g23 : R) : R :=
  (g01 * g02 * g03) +
  (g01 * g02 * g13) +
  (g01 * g02 * g23) +
  (g01 * g03 * g12) +
  (g01 * g03 * g23) +
  (g01 * g12 * g13) +
  (g01 * g12 * g23) +
  (g01 * g13 * g23) +
  (g02 * g03 * g12) +
  (g02 * g03 * g13) +
  (g02 * g12 * g13) +
  (g02 * g12 * g23) +
  (g02 * g13 * g23) +
  (g03 * g12 * g13) +
  (g03 * g12 * g23) +
  (g03 * g13 * g23) +
  (g01 * g02 * g03 * g12) +
  (g01 * g02 * g03 * g13) +
  (g01 * g02 * g03 * g23) +
  (g01 * g02 * g12 * g13) +
  (g01 * g02 * g12 * g23) +
  (g01 * g02 * g13 * g23) +
  (g01 * g03 * g12 * g13) +
  (g01 * g03 * g12 * g23) +
  (g01 * g03 * g13 * g23) +
  (g01 * g12 * g13 * g23) +
  (g02 * g03 * g12 * g13) +
  (g02 * g03 * g12 * g23) +
  (g02 * g03 * g13 * g23) +
  (g02 * g12 * g13 * g23) +
  (g03 * g12 * g13 * g23) +
  (g01 * g02 * g03 * g12 * g13) +
  (g01 * g02 * g03 * g12 * g23) +
  (g01 * g02 * g03 * g13 * g23) +
  (g01 * g02 * g12 * g13 * g23) +
  (g01 * g03 * g12 * g13 * g23) +
  (g02 * g03 * g12 * g13 * g23) +
  (g01 * g02 * g03 * g12 * g13 * g23)

/-- Penrose's tree resummation for 4 sites: one term per spanning tree `T`, with the
factor `1 + g_e` over the edges `R(T)` of its Penrose interval. -/
def penrose4 (g01 g02 g03 g12 g13 g23 : R) : R :=
  (g01 * g02 * g03) * (1 + g12) * (1 + g13) * (1 + g23) +
  (g01 * g02 * g13) * (1 + g12) * (1 + g23) +
  (g01 * g02 * g23) * (1 + g12) +
  (g01 * g03 * g12) * (1 + g13) * (1 + g23) +
  (g01 * g03 * g23) * (1 + g13) +
  (g01 * g12 * g13) * (1 + g23) +
  (g01 * g12 * g23) +
  (g01 * g13 * g23) +
  (g02 * g03 * g12) * (1 + g13) * (1 + g23) +
  (g02 * g03 * g13) * (1 + g23) +
  (g02 * g12 * g13) +
  (g02 * g12 * g23) * (1 + g13) +
  (g02 * g13 * g23) +
  (g03 * g12 * g13) +
  (g03 * g12 * g23) +
  (g03 * g13 * g23) * (1 + g12)

/-- Tree sum `Σ_T ∏_{e ∈ T} x_e` over the 16 spanning trees of 4 sites. -/
def treeSum4 (x01 x02 x03 x12 x13 x23 : R) : R :=
  (x01 * x02 * x03) +
  (x01 * x02 * x13) +
  (x01 * x02 * x23) +
  (x01 * x03 * x12) +
  (x01 * x03 * x23) +
  (x01 * x12 * x13) +
  (x01 * x12 * x23) +
  (x01 * x13 * x23) +
  (x02 * x03 * x12) +
  (x02 * x03 * x13) +
  (x02 * x12 * x13) +
  (x02 * x12 * x23) +
  (x02 * x13 * x23) +
  (x03 * x12 * x13) +
  (x03 * x12 * x23) +
  (x03 * x13 * x23)

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **Penrose identity, 4 sites.** -/
theorem ursell4_eq_penrose4 (g01 g02 g03 g12 g13 g23 : R) :
    ursell4 g01 g02 g03 g12 g13 g23 = penrose4 g01 g02 g03 g12 g13 g23 := by
  unfold ursell4 penrose4; ring

/-- **Tree-graph bound, 4 sites (Penrose).** With Mayer variables `g_e = −x_e`, `x_e ∈ [0, 1]`
(bond weights `μ_e = 1 − x_e ∈ [0, 1]`), the Ursell function has the fixed sign `(−1)^3`
and its size is at most the tree sum. -/
theorem ursell4_tree_bound (x01 x02 x03 x12 x13 x23 : R)
    (hx01 : 0 ≤ x01 ∧ x01 ≤ 1)
    (hx02 : 0 ≤ x02 ∧ x02 ≤ 1)
    (hx03 : 0 ≤ x03 ∧ x03 ≤ 1)
    (hx12 : 0 ≤ x12 ∧ x12 ≤ 1)
    (hx13 : 0 ≤ x13 ∧ x13 ≤ 1)
    (hx23 : 0 ≤ x23 ∧ x23 ≤ 1) :
    0 ≤ -ursell4 (-x01) (-x02) (-x03) (-x12) (-x13) (-x23) ∧ -ursell4 (-x01) (-x02) (-x03) (-x12) (-x13) (-x23) ≤ treeSum4 x01 x02 x03 x12 x13 x23 := by
  have key : -ursell4 (-x01) (-x02) (-x03) (-x12) (-x13) (-x23) =
      (x01 * x02 * x03) * ((1 - x12) * (1 - x13) * (1 - x23)) +
      (x01 * x02 * x13) * ((1 - x12) * (1 - x23)) +
      (x01 * x02 * x23) * ((1 - x12)) +
      (x01 * x03 * x12) * ((1 - x13) * (1 - x23)) +
      (x01 * x03 * x23) * ((1 - x13)) +
      (x01 * x12 * x13) * ((1 - x23)) +
      (x01 * x12 * x23) * (1) +
      (x01 * x13 * x23) * (1) +
      (x02 * x03 * x12) * ((1 - x13) * (1 - x23)) +
      (x02 * x03 * x13) * ((1 - x23)) +
      (x02 * x12 * x13) * (1) +
      (x02 * x12 * x23) * ((1 - x13)) +
      (x02 * x13 * x23) * (1) +
      (x03 * x12 * x13) * (1) +
      (x03 * x12 * x23) * (1) +
      (x03 * x13 * x23) * ((1 - x12)) := by
    rw [ursell4_eq_penrose4]; unfold penrose4; ring
  rw [key]; unfold treeSum4
  have hl0 := mul_unit_le (show (0:R) ≤ (x01 * x02 * x03) from mul_nonneg (mul_nonneg (hx01.1) hx02.1) hx03.1) (unit_mul (unit_mul (unit_one_sub hx12) (unit_one_sub hx13)) (unit_one_sub hx23))
  have hl1 := mul_unit_le (show (0:R) ≤ (x01 * x02 * x13) from mul_nonneg (mul_nonneg (hx01.1) hx02.1) hx13.1) (unit_mul (unit_one_sub hx12) (unit_one_sub hx23))
  have hl2 := mul_unit_le (show (0:R) ≤ (x01 * x02 * x23) from mul_nonneg (mul_nonneg (hx01.1) hx02.1) hx23.1) (unit_one_sub hx12)
  have hl3 := mul_unit_le (show (0:R) ≤ (x01 * x03 * x12) from mul_nonneg (mul_nonneg (hx01.1) hx03.1) hx12.1) (unit_mul (unit_one_sub hx13) (unit_one_sub hx23))
  have hl4 := mul_unit_le (show (0:R) ≤ (x01 * x03 * x23) from mul_nonneg (mul_nonneg (hx01.1) hx03.1) hx23.1) (unit_one_sub hx13)
  have hl5 := mul_unit_le (show (0:R) ≤ (x01 * x12 * x13) from mul_nonneg (mul_nonneg (hx01.1) hx12.1) hx13.1) (unit_one_sub hx23)
  have hl6 := mul_unit_le (show (0:R) ≤ (x01 * x12 * x23) from mul_nonneg (mul_nonneg (hx01.1) hx12.1) hx23.1) (⟨zero_le_one, le_rfl⟩)
  have hl7 := mul_unit_le (show (0:R) ≤ (x01 * x13 * x23) from mul_nonneg (mul_nonneg (hx01.1) hx13.1) hx23.1) (⟨zero_le_one, le_rfl⟩)
  have hl8 := mul_unit_le (show (0:R) ≤ (x02 * x03 * x12) from mul_nonneg (mul_nonneg (hx02.1) hx03.1) hx12.1) (unit_mul (unit_one_sub hx13) (unit_one_sub hx23))
  have hl9 := mul_unit_le (show (0:R) ≤ (x02 * x03 * x13) from mul_nonneg (mul_nonneg (hx02.1) hx03.1) hx13.1) (unit_one_sub hx23)
  have hl10 := mul_unit_le (show (0:R) ≤ (x02 * x12 * x13) from mul_nonneg (mul_nonneg (hx02.1) hx12.1) hx13.1) (⟨zero_le_one, le_rfl⟩)
  have hl11 := mul_unit_le (show (0:R) ≤ (x02 * x12 * x23) from mul_nonneg (mul_nonneg (hx02.1) hx12.1) hx23.1) (unit_one_sub hx13)
  have hl12 := mul_unit_le (show (0:R) ≤ (x02 * x13 * x23) from mul_nonneg (mul_nonneg (hx02.1) hx13.1) hx23.1) (⟨zero_le_one, le_rfl⟩)
  have hl13 := mul_unit_le (show (0:R) ≤ (x03 * x12 * x13) from mul_nonneg (mul_nonneg (hx03.1) hx12.1) hx13.1) (⟨zero_le_one, le_rfl⟩)
  have hl14 := mul_unit_le (show (0:R) ≤ (x03 * x12 * x23) from mul_nonneg (mul_nonneg (hx03.1) hx12.1) hx23.1) (⟨zero_le_one, le_rfl⟩)
  have hl15 := mul_unit_le (show (0:R) ≤ (x03 * x13 * x23) from mul_nonneg (mul_nonneg (hx03.1) hx13.1) hx23.1) (unit_one_sub hx12)
  constructor
  · linarith [hl0.1, hl1.1, hl2.1, hl3.1, hl4.1, hl5.1, hl6.1, hl7.1, hl8.1, hl9.1, hl10.1, hl11.1, hl12.1, hl13.1, hl14.1, hl15.1]
  · linarith [hl0.2, hl1.2, hl2.2, hl3.2, hl4.2, hl5.2, hl6.2, hl7.2, hl8.2, hl9.2, hl10.2, hl11.2, hl12.2, hl13.2, hl14.2, hl15.2]

/-- With every `x_e ≤ γ`, the tree sum is at most `16 γ^3` (Cayley: `4^2 = 16` trees). -/
theorem treeSum4_le (x01 x02 x03 x12 x13 x23 : R) (γ : R)
    (hx01 : 0 ≤ x01 ∧ x01 ≤ γ)
    (hx02 : 0 ≤ x02 ∧ x02 ≤ γ)
    (hx03 : 0 ≤ x03 ∧ x03 ≤ γ)
    (hx12 : 0 ≤ x12 ∧ x12 ≤ γ)
    (hx13 : 0 ≤ x13 ∧ x13 ≤ γ)
    (hx23 : 0 ≤ x23 ∧ x23 ≤ γ) :
    treeSum4 x01 x02 x03 x12 x13 x23 ≤ 16 * γ ^ 3 := by
  unfold treeSum4
  have t0 := (mono_box (mono_box (hx01) hx02) hx03).2
  have t1 := (mono_box (mono_box (hx01) hx02) hx13).2
  have t2 := (mono_box (mono_box (hx01) hx02) hx23).2
  have t3 := (mono_box (mono_box (hx01) hx03) hx12).2
  have t4 := (mono_box (mono_box (hx01) hx03) hx23).2
  have t5 := (mono_box (mono_box (hx01) hx12) hx13).2
  have t6 := (mono_box (mono_box (hx01) hx12) hx23).2
  have t7 := (mono_box (mono_box (hx01) hx13) hx23).2
  have t8 := (mono_box (mono_box (hx02) hx03) hx12).2
  have t9 := (mono_box (mono_box (hx02) hx03) hx13).2
  have t10 := (mono_box (mono_box (hx02) hx12) hx13).2
  have t11 := (mono_box (mono_box (hx02) hx12) hx23).2
  have t12 := (mono_box (mono_box (hx02) hx13) hx23).2
  have t13 := (mono_box (mono_box (hx03) hx12) hx13).2
  have t14 := (mono_box (mono_box (hx03) hx12) hx23).2
  have t15 := (mono_box (mono_box (hx03) hx13) hx23).2
  have hg : γ ^ 3 = γ * γ * γ := by ring
  rw [hg]
  linarith [t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13, t14, t15]

/-- The corpus's Boolean (inclusion–exclusion) cumulant at 4 sites: the sum over the 41 spanning
edge sets with no isolated vertex. It is the Ursell function plus the 3 perfect matchings. -/
def boolean4 (g01 g02 g03 g12 g13 g23 : R) : R :=
  (g01 * g23) +
  (g02 * g13) +
  (g03 * g12) +
  (g01 * g02 * g03) +
  (g01 * g02 * g13) +
  (g01 * g02 * g23) +
  (g01 * g03 * g12) +
  (g01 * g03 * g23) +
  (g01 * g12 * g13) +
  (g01 * g12 * g23) +
  (g01 * g13 * g23) +
  (g02 * g03 * g12) +
  (g02 * g03 * g13) +
  (g02 * g12 * g13) +
  (g02 * g12 * g23) +
  (g02 * g13 * g23) +
  (g03 * g12 * g13) +
  (g03 * g12 * g23) +
  (g03 * g13 * g23) +
  (g01 * g02 * g03 * g12) +
  (g01 * g02 * g03 * g13) +
  (g01 * g02 * g03 * g23) +
  (g01 * g02 * g12 * g13) +
  (g01 * g02 * g12 * g23) +
  (g01 * g02 * g13 * g23) +
  (g01 * g03 * g12 * g13) +
  (g01 * g03 * g12 * g23) +
  (g01 * g03 * g13 * g23) +
  (g01 * g12 * g13 * g23) +
  (g02 * g03 * g12 * g13) +
  (g02 * g03 * g12 * g23) +
  (g02 * g03 * g13 * g23) +
  (g02 * g12 * g13 * g23) +
  (g03 * g12 * g13 * g23) +
  (g01 * g02 * g03 * g12 * g13) +
  (g01 * g02 * g03 * g12 * g23) +
  (g01 * g02 * g03 * g13 * g23) +
  (g01 * g02 * g12 * g13 * g23) +
  (g01 * g03 * g12 * g13 * g23) +
  (g02 * g03 * g12 * g13 * g23) +
  (g01 * g02 * g03 * g12 * g13 * g23)

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem boolean4_eq (g01 g02 g03 g12 g13 g23 : R) :
    boolean4 g01 g02 g03 g12 g13 g23 = ursell4 g01 g02 g03 g12 g13 g23 + (g01 * g23 + g02 * g13 + g03 * g12) := by
  unfold boolean4 ursell4; ring

/-- **Boolean cumulant bound, 4 sites.** With `x_e = −g_e ∈ [0, γ]`, `γ ≤ 1`:
`|b₄^Bool| ≤ 16γ³ + 3γ²`. -/
theorem boolean4_bound (x01 x02 x03 x12 x13 x23 γ : R) (hγ : γ ≤ 1)
    (h01 : 0 ≤ x01 ∧ x01 ≤ γ) (h02 : 0 ≤ x02 ∧ x02 ≤ γ) (h03 : 0 ≤ x03 ∧ x03 ≤ γ)
    (h12 : 0 ≤ x12 ∧ x12 ≤ γ) (h13 : 0 ≤ x13 ∧ x13 ≤ γ) (h23 : 0 ≤ x23 ∧ x23 ≤ γ) :
    |boolean4 (-x01) (-x02) (-x03) (-x12) (-x13) (-x23)| ≤ 16 * γ ^ 3 + 3 * γ ^ 2 := by
  have u : ∀ {x : R}, 0 ≤ x ∧ x ≤ γ → 0 ≤ x ∧ x ≤ 1 := fun h => ⟨h.1, h.2.trans hγ⟩
  have hb := ursell4_tree_bound x01 x02 x03 x12 x13 x23 (u h01) (u h02) (u h03) (u h12)
    (u h13) (u h23)
  have ht := treeSum4_le x01 x02 x03 x12 x13 x23 γ h01 h02 h03 h12 h13 h23
  have m1 := (mono_box h01 h23).2
  have m2 := (mono_box h02 h13).2
  have m3 := (mono_box h03 h12).2
  have p1 := mul_nonneg h01.1 h23.1
  have p2 := mul_nonneg h02.1 h13.1
  have p3 := mul_nonneg h03.1 h12.1
  rw [boolean4_eq, abs_le]
  have hg : γ ^ 2 = γ * γ := by ring
  rw [hg]
  constructor <;> nlinarith [hb.1, hb.2, ht, m1, m2, m3, p1, p2, p3]

/-- **Ursell cumulant bound, 4 sites.** `|φ₄| ≤ 16γ³` for `x_e ∈ [0, γ]`, `γ ≤ 1`. -/
theorem ursell4_abs_le (x01 x02 x03 x12 x13 x23 γ : R) (hγ : γ ≤ 1)
    (h01 : 0 ≤ x01 ∧ x01 ≤ γ) (h02 : 0 ≤ x02 ∧ x02 ≤ γ) (h03 : 0 ≤ x03 ∧ x03 ≤ γ)
    (h12 : 0 ≤ x12 ∧ x12 ≤ γ) (h13 : 0 ≤ x13 ∧ x13 ≤ γ) (h23 : 0 ≤ x23 ∧ x23 ≤ γ) :
    |ursell4 (-x01) (-x02) (-x03) (-x12) (-x13) (-x23)| ≤ 16 * γ ^ 3 := by
  have u : ∀ {x : R}, 0 ≤ x ∧ x ≤ γ → 0 ≤ x ∧ x ≤ 1 := fun h => ⟨h.1, h.2.trans hγ⟩
  have hb := ursell4_tree_bound x01 x02 x03 x12 x13 x23 (u h01) (u h02) (u h03) (u h12)
    (u h13) (u h23)
  have ht := treeSum4_le x01 x02 x03 x12 x13 x23 γ h01 h02 h03 h12 h13 h23
  rw [abs_le]; constructor <;> linarith [hb.1, hb.2]

/-! ## The corpus's own objects (`UrsellPartitionFunctionB3`) -/

open QOU.MassTheory.UrsellPartitionFunctionB3 in
omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- `phi4` (defined there by the cluster property) is `ursell4` here, sites `1234 ↦ 0123`. -/
theorem phi4_eq_ursell4 (g12 g13 g14 g23 g24 g34 : R) :
    phi4 g12 g13 g14 g23 g24 g34 = ursell4 g12 g13 g14 g23 g24 g34 := by
  rw [phi4_eq_connected_sum]; unfold ursell4; ring

open QOU.MassTheory.UrsellPartitionFunctionB3 in
/-- **The first dropped Ursell term has a sign and a size.** For bond factors `f_e ∈ [1 − γ, 1]`,
`γ ≤ 1`: `−16γ³ ≤ φᵀ₄ ≤ 0`. -/
theorem phi4_mayer_bounds (f12 f13 f14 f23 f24 f34 γ : R) (hγ : γ ≤ 1)
    (h12 : 1 - γ ≤ f12 ∧ f12 ≤ 1) (h13 : 1 - γ ≤ f13 ∧ f13 ≤ 1) (h14 : 1 - γ ≤ f14 ∧ f14 ≤ 1)
    (h23 : 1 - γ ≤ f23 ∧ f23 ≤ 1) (h24 : 1 - γ ≤ f24 ∧ f24 ≤ 1) (h34 : 1 - γ ≤ f34 ∧ f34 ≤ 1) :
    -(16 * γ ^ 3) ≤ phi4 (mayer f12) (mayer f13) (mayer f14) (mayer f23) (mayer f24) (mayer f34)
      ∧ phi4 (mayer f12) (mayer f13) (mayer f14) (mayer f23) (mayer f24) (mayer f34) ≤ 0 := by
  have c : ∀ {f : R}, 1 - γ ≤ f ∧ f ≤ 1 → 0 ≤ 1 - f ∧ 1 - f ≤ γ :=
    fun h => ⟨by linarith [h.2], by linarith [h.1]⟩
  have u : ∀ {f : R}, 1 - γ ≤ f ∧ f ≤ 1 → 0 ≤ 1 - f ∧ 1 - f ≤ 1 :=
    fun h => ⟨(c h).1, (c h).2.trans hγ⟩
  have e : ∀ f : R, mayer f = -(1 - f) := fun f => by unfold mayer; ring
  rw [phi4_eq_ursell4]; simp only [e]
  have hb := ursell4_tree_bound _ _ _ _ _ _ (u h12) (u h13) (u h14) (u h23) (u h24) (u h34)
  have ht := treeSum4_le _ _ _ _ _ _ γ (c h12) (c h13) (c h14) (c h23) (c h24) (c h34)
  constructor <;> linarith [hb.1, hb.2]

open QOU.MassTheory.UrsellPartitionFunctionB3 in
/-- **The corpus's `b₄` is bounded.** For bond factors `f_e ∈ [1 − γ, 1]`, `γ ≤ 1`:
`|b₄^corpus| ≤ 16γ³ + 3γ²`. For `A ≤ 4` this is the whole tail beyond the `b₃` cut. -/
theorem b4corpus_abs_le (f12 f13 f14 f23 f24 f34 γ : R) (hγ : γ ≤ 1)
    (h12 : 1 - γ ≤ f12 ∧ f12 ≤ 1) (h13 : 1 - γ ≤ f13 ∧ f13 ≤ 1) (h14 : 1 - γ ≤ f14 ∧ f14 ≤ 1)
    (h23 : 1 - γ ≤ f23 ∧ f23 ≤ 1) (h24 : 1 - γ ≤ f24 ∧ f24 ≤ 1) (h34 : 1 - γ ≤ f34 ∧ f34 ≤ 1) :
    |b4corpus f12 f13 f14 f23 f24 f34| ≤ 16 * γ ^ 3 + 3 * γ ^ 2 := by
  have c : ∀ {f : R}, 1 - γ ≤ f ∧ f ≤ 1 → 0 ≤ 1 - f ∧ 1 - f ≤ γ :=
    fun h => ⟨by linarith [h.2], by linarith [h.1]⟩
  have e : ∀ f : R, mayer f = -(1 - f) := fun f => by unfold mayer; ring
  have hB := boolean4_bound _ _ _ _ _ _ γ hγ (c h12) (c h13) (c h14) (c h23) (c h24) (c h34)
  have : b4corpus f12 f13 f14 f23 f24 f34
      = -boolean4 (-(1 - f12)) (-(1 - f13)) (-(1 - f14)) (-(1 - f23)) (-(1 - f24)) (-(1 - f34)) := by
    rw [b4corpus_eq, boolean4_eq, ← phi4_eq_ursell4]; simp only [e]; ring
  rw [this, abs_neg]; exact hB

end QOU.MassTheory.MayerPenroseFourSite
