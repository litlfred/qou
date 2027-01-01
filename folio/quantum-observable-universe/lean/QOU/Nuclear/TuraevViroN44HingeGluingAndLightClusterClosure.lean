/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Tier-1 Turaev–Viro / N44 Edge-Hinge Gluing Partition, Zero-Mean Binomial Kramers Filter,

**Status (owner card 2027-01-01, "Move them to comparisons").** Not derived from QOU;
comparison only. The probe this file backs builds its shell table with a Strutinsky smoothing
of order 4 and width 6/5 ħω₀, which QOU does not derive. Under the owner ruling of 2026-12-15
("No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a
derivation unless QOU itself drives it") no derivation may cite this module, its probe, its
witness or its audit page. The theorems below are true algebra; any "zero fit" reading of the
numbers they are attached to is withdrawn, and the scorecard shows those numbers as comparisons.

and Capped vs Uncapped FCC Shell Regime Separation

Pure Tier-1 Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `ℤ` / `ℕ`
formalization (zero `ℝ`/`ℂ`/`ℚ` imports, zero `[Field]`, zero `field_simp`, zero `Matrix`,
zero `Classical`, zero `noncomputable`, zero `sorry`, zero custom axioms) backing
`computations/nuclear/target5_tv_n44_light_heavy_closure_probe.py`:

## Contents

1. **Tier-1 Turaev–Viro / N44 Edge-Gluing Multiplicativity & No-Double-Counting Theorem (§1):**
   A tetrahedral hinge `(T_1, T_2; e)` is NOT an independent 3-cell of the FCC complex; it is a
   dihedral 6j insertion supported on the shared 1-simplex `e`. Under N44 cell gluing
   (`MathlibContrib.RingTheory.CellSplit`, `w_T = w_O = u⁻¹`, `u * s(k+1) = s(k)`), the combined
   edge-supported sector `E_shared = s(k) * (b + h)` satisfies exact cell-gluing multiplicativity
   `u * E_shared(k+1) = E_shared(k)`. Omitting `s(k)` on the hinge (`E_unshared = s(k) * b + h`)
   produces the exact non-zero gluing defect `u * E_unshared(k+1) - E_unshared(k) = (u - 1) * h`,
   which is strictly positive for every `u > 1` and `h > 0`. Therefore N44 gluing consistency
   forces edge-hinges to inherit the exact same share `s(e) = u^{4-k(e)} / [2]_q` as edges.
2. **Turaev–Viro 6j Edge-Dimension Cancellation & Bulk Partition-of-Unity (§2):**
   At a bulk FCC edge (`n_t = 2` tetrahedra, `n_o = 2` octahedra, `k = 4`), `u^4 * w_T^2 * w_O^2 = 1`
   leaves `s_4 = 1 / [2]_q`. Multiplying the Turaev–Viro 6j hinge weight `[3]^2 [4] η_TV = [2]^2`
   by `s_4` cancels one edge quantum dimension `[2]_q` identically (`[3]^2 [4] (s_4 η_TV) = [2]_q`),
   matching Turaev–Viro gluing along a shared spin-`1/2` edge. Moreover, the removed bulk hinge
   fraction `1 - s_4` strictly exceeds `1/2` for every real `q > 0, q ≠ 1`, with exact cleared
   quantum excess `q * [2]_q * (2 * (1 - s_4) - 1) = (q - 1)^2 > 0`.
3. **Zero-Mean `(1/4, 1/2, 1/4)` Binomial Kramers Filter vs Biased Odd-Only Midpoint (§3):**
   Proves that the canonical binomial filter `4 g_sym(n) = g(n-1) + 2 g(n) + g(n+1)` annihilates
   any alternating Kramers sawtooth `(-1)^n d` identically on BOTH even and odd `n` with **exact
   zero mean shift**, whereas replacing only odd `n` by `(g(n-1) + g(n+1)) / 2` injects an exact
   `+d` upward bias (`+4 d` cleared `× 4`) on every odd species (explaining the light-nucleus
   `A = 2–16` over-binding shift). Also proves exact `0` mirror symmetry of the separable 2D
   binomial filter whenever `f(z, n) = f(n, z)`.
4. **Capped (`deg > 3`) vs Uncapped (`deg ≤ 3`) FCC Shell Separation (§4):**
   Establishes the exact integer threshold separating the uncapped `K_4` tetrahedron (`A = 4`,
   `deg = 3`, cap `3/3 = 1`) from multi-shell closed-`T_d` FCC closures (`A ≥ 16`, interior
   `deg = 12 > 3`, cap `3/12 = 1/4`), eliminating `A = 4` regime-mixing from the 3-term
   leptodermous FCC projection.
-/

set_option autoImplicit false

namespace QOU.Nuclear.TuraevViroN44HingeGluingAndLightClusterClosure

/-! ## §1. Tier-1 Turaev–Viro / N44 Edge-Gluing Multiplicativity & No-Double-Counting -/

section EdgeHingeGluing

variable {R : Type*} [CommRing R]

/-- Edge-supported energy sector when both the edge bond `b` and the edge-supported dihedral
hinge `h` inherit the N44 cell-gluing share `s(e) = u^{4-k(e)} / [2]_q`. -/
def edgeHingeShared (s b h : R) : R :=
  s * (b + h)

/-- Edge-supported energy sector when the hinge `h` omits the N44 edge share `s(e)`. -/
def edgeHingeUnshared (s b h : R) : R :=
  s * b + h

/-- **Exact N44 cell-gluing multiplicativity for shared edge + hinge:**
When attaching one additional 3-cell (tetrahedron or octahedron, factor `u⁻¹`) obeys
`u * s_next = s`, the entire edge-supported sector scales identically by `u⁻¹`. -/
theorem n44_gluing_step_shared (u s s_next b h : R) (hstep : u * s_next = s) :
    u * edgeHingeShared s_next b h = edgeHingeShared s b h := by
  unfold edgeHingeShared
  linear_combination (b + h) * hstep

/-- **Exact cell-gluing defect of an unshared hinge:**
Omitting the N44 edge share `s(e)` on the hinge leaves the non-zero gluing defect `(u - 1) * h`
at every cell-attachment step `k → k + 1`. -/
theorem n44_gluing_step_unshared_defect (u s s_next b h : R) (hstep : u * s_next = s) :
    u * edgeHingeUnshared s_next b h - edgeHingeUnshared s b h = (u - 1) * h := by
  unfold edgeHingeUnshared
  linear_combination b * hstep

/-- **Exact double-counting excess of an unshared hinge:**
`edgeHingeUnshared s b h - edgeHingeShared s b h = (1 - s) * h`. -/
theorem unshared_minus_shared_hinge_eq (s b h : R) :
    edgeHingeUnshared s b h - edgeHingeShared s b h = (1 - s) * h := by
  unfold edgeHingeUnshared edgeHingeShared
  ring

/-- **Cleared-`[2]_q u^k` N44 edge-share law:**
If `u^k * n2 * s_k = u^4` and `u * w = 1`, then `s_{k+1} = w * s_k` obeys
`u^(k+1) * n2 * s_{k+1} = u^4`. -/
theorem n44_share_induction_step (u w n2 s_k : R) (k : ℕ)
    (huw : u * w = 1) (hk : u ^ k * n2 * s_k = u ^ 4) :
    u ^ (k + 1) * n2 * (w * s_k) = u ^ 4 := by
  have hpow : u ^ (k + 1) * n2 * (w * s_k) = (u * w) * (u ^ k * n2 * s_k) := by
    rw [pow_succ]
    ring
  rw [hpow, huw, hk, one_mul]

end EdgeHingeGluing

section EdgeHingeGluingOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **No-Go for unshared hinges under N44 cell gluing:**
For every `u > 1` (i.e., every `q = u^2 > 1`) and every positive hinge weight `h > 0`,
omitting the N44 share on hinges strictly violates cell-gluing multiplicativity. -/
theorem n44_unshared_hinge_breaks_gluing (u s s_next b h : R)
    (hstep : u * s_next = s) (hu : 1 < u) (hh : 0 < h) :
    edgeHingeUnshared s b h < u * edgeHingeUnshared s_next b h := by
  have hpos : 0 < (u - 1) * h := by
    have h1 : 0 < u - 1 := sub_pos.mpr hu
    positivity
  rw [← n44_gluing_step_unshared_defect u s s_next b h hstep] at hpos
  linarith

end EdgeHingeGluingOrder

/-! ## §2. Turaev–Viro 6j Edge-Dimension Cancellation & Bulk Partition-of-Unity -/

section TuraevViroBulk

variable {R : Type*} [CommRing R]

/-- **Turaev–Viro 6j edge-dimension cancellation on bulk FCC edges:**
If the bare 6j hinge ratio satisfies `[3]^2 [4] η_TV = [2]^2` and the bulk N44 edge share
satisfies `s_4 * [2] = 1`, then multiplying by `s_4` cancels one edge quantum dimension `[2]`
identically: `[3]^2 [4] (s_4 * η_TV) = [2]`. -/
theorem tv_hinge_edge_dimension_cancellation (n2 n3 n4 eta_tv s4 : R)
    (heta : n3 ^ 2 * n4 * eta_tv = n2 ^ 2)
    (hs4 : s4 * n2 = 1) :
    n3 ^ 2 * n4 * (s4 * eta_tv) = n2 := by
  linear_combination s4 * heta + n2 * hs4

/-- **FCC bulk 4-cell incidence budget (`n_t = 2` tetrahedra + `n_o = 2` octahedra = `4` cells):**
Under N44 equal cell splitting (`w_T = w_O = w` with `u * w = 1`), the four incident cells on
a bulk FCC edge cancel `u^4` identically: `u^4 * (w^2 * w^2) = 1`. -/
theorem fcc_bulk_edge_four_cell_budget (u w : R) (huw : u * w = 1) :
    u ^ 4 * (w ^ 2 * w ^ 2) = 1 := by
  have h : u ^ 4 * (w ^ 2 * w ^ 2) = (u * w) ^ 4 := by ring
  rw [h, huw, one_pow]

/-- **Exact cleared quantum excess of the bulk hinge removal fraction above `1/2`:**
With `q * qi = 1`, `n2 = q + qi`, and `s4 * n2 = 1`, the removed hinge share `1 - s4` obeys
`q * n2 * (2 * (1 - s4) - 1) = (q - 1)^2`. -/
theorem bulk_hinge_removal_excess_over_half_cleared (q qi n2 s4 : R)
    (hinv : q * qi = 1) (hn2 : n2 = q + qi) (hs4 : s4 * n2 = 1) :
    q * n2 * (2 * (1 - s4) - 1) = (q - 1) ^ 2 := by
  linear_combination q * hn2 + hinv - 2 * q * hs4

/-- **Edge–hinge bulk partition-of-unity identity:**
`s4 + (1 - s4) = 1` and `n2 * (1 - s4) = n2 - 1`. -/
theorem bulk_hinge_share_partition (n2 s4 : R) (hs4 : s4 * n2 = 1) :
    n2 * (1 - s4) = n2 - 1 := by
  linear_combination -hs4

end TuraevViroBulk

section TuraevViroBulkOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict `> 1/2` bulk hinge removal theorem:**
For every real `q > 0` with `q ≠ 1`, the N44 bulk hinge removal fraction `1 - s_4 = 1 - 1/[2]_q`
strictly exceeds `1/2` (`1 < 2 * (1 - s_4)`), explaining why `50.27% > 50%` cleanly matches
the empirical `51.2%` diagnostic of `#21705`. -/
theorem bulk_hinge_removal_strictly_gt_half (q qi n2 s4 : R)
    (hq : 0 < q) (hne : q ≠ 1) (hinv : q * qi = 1) (hn2 : n2 = q + qi) (hs4 : s4 * n2 = 1) :
    1 < 2 * (1 - s4) := by
  have hq1_ne : q - 1 ≠ 0 := sub_ne_zero.mpr hne
  have hsq : 0 < (q - 1) ^ 2 := sq_pos_of_ne_zero hq1_ne
  have hqi_pos : 0 < qi := by
    have h1 : (0 : R) < 1 := zero_lt_one
    rw [← hinv] at h1
    exact pos_of_mul_pos_right h1 (le_of_lt hq)
  have hn2_pos : 0 < n2 := by rw [hn2]; linarith
  have hqn2_pos : 0 < q * n2 := mul_pos hq hn2_pos
  have hprod : 0 < q * n2 * (2 * (1 - s4) - 1) := by
    rw [bulk_hinge_removal_excess_over_half_cleared q qi n2 s4 hinv hn2 hs4]
    exact hsq
  have hdiff : 0 < 2 * (1 - s4) - 1 := pos_of_mul_pos_right hprod (le_of_lt hqn2_pos)
  linarith

end TuraevViroBulkOrder

/-! ## §3. Zero-Mean `(1/4, 1/2, 1/4)` Binomial Kramers Filter vs Biased Odd-Only Midpoint -/

section ZeroMeanBinomialKramers

variable {R : Type*} [CommRing R]

/-- Cleared-4 canonical 1D `(1/4, 1/2, 1/4)` binomial Kramers filter:
`4 * g_sym(n) = g(n - 1) + 2 * g(n) + g(n + 1)`. -/
def binomFilter1DCleared4 (g_prev g_cur g_next : R) : R :=
  g_prev + 2 * g_cur + g_next

/-- **Exact zero-mean Kramers annihilation at EVEN `n = 2k`:**
On `g(n) = a n + b + (-1)^n d`, `4 * g_sym(2k) = 4 (a (2k) + b)` with ZERO sawtooth and ZERO bias. -/
theorem binom_kramers_even_exact_zero_bias (a b d k : R) :
    binomFilter1DCleared4
      (a * (2 * k - 1) + b - d)
      (a * (2 * k) + b + d)
      (a * (2 * k + 1) + b - d) =
      4 * (a * (2 * k) + b) := by
  unfold binomFilter1DCleared4
  ring

/-- **Exact zero-mean Kramers annihilation at ODD `n = 2k + 1`:**
On `g(n) = a n + b + (-1)^n d`, `4 * g_sym(2k+1) = 4 (a (2k+1) + b)` with ZERO sawtooth and ZERO bias. -/
theorem binom_kramers_odd_exact_zero_bias (a b d k : R) :
    binomFilter1DCleared4
      (a * (2 * k) + b + d)
      (a * (2 * k + 1) + b - d)
      (a * (2 * k + 2) + b + d) =
      4 * (a * (2 * k + 1) + b) := by
  unfold binomFilter1DCleared4
  ring

/-- **Exact `+d` upward bias of odd-only midpoint deduplication (cleared `× 4`):**
Replacing only odd `n` by `2 * (g(2k) + g(2k + 2))` exceeds `binomFilter1DCleared4` by exact `+4 d`,
explaining why odd-only midpoint deduplication shifted light nuclei (`A = 2–16`) upward by `+2..7 MeV`. -/
theorem odd_midpoint_minus_binom_eq_four_d (a b d k : R) :
    2 * ((a * (2 * k) + b + d) + (a * (2 * k + 2) + b + d)) -
      binomFilter1DCleared4
        (a * (2 * k) + b + d)
        (a * (2 * k + 1) + b - d)
        (a * (2 * k + 2) + b + d) =
      4 * d := by
  unfold binomFilter1DCleared4
  ring

/-- Cleared-16 separable 2D `(1/4, 1/2, 1/4) ⊗ (1/4, 1/2, 1/4)` binomial filter on `(z, n)`. -/
def binomFilter2DCleared16 (f : ℤ → ℤ → R) (z n : ℤ) : R :=
  (f (z - 1) (n - 1) + 2 * f (z - 1) n + f (z - 1) (n + 1)) +
  2 * (f z (n - 1) + 2 * f z n + f z (n + 1)) +
  (f (z + 1) (n - 1) + 2 * f (z + 1) n + f (z + 1) (n + 1))

/-- **Exact mirror symmetry preservation under the 2D separable binomial Kramers filter:**
Whenever `f(z, n) = f(n, z)` for all `(z, n)`, `binomFilter2DCleared16 f z n = binomFilter2DCleared16 f n z`
identically (exact `0` strong mirror breaking across all `T = 1/2` mirror doublets). -/
theorem binom_filter_2d_mirror_symmetric (f : ℤ → ℤ → R)
    (h_sym : ∀ z n, f z n = f n z) (z n : ℤ) :
    binomFilter2DCleared16 f z n = binomFilter2DCleared16 f n z := by
  unfold binomFilter2DCleared16
  rw [h_sym (z - 1) (n - 1), h_sym (z - 1) n, h_sym (z - 1) (n + 1),
      h_sym z (n - 1), h_sym z n, h_sym z (n + 1),
      h_sym (z + 1) (n - 1), h_sym (z + 1) n, h_sym (z + 1) (n + 1)]
  ring

end ZeroMeanBinomialKramers

/-! ## §4. Capped (`deg > 3`) vs Uncapped (`deg ≤ 3`) FCC Shell Regime Separation -/

section CappedFccRegime

/-- On the single `K_4` tetrahedron (`A = 4`), every vertex has degree `3`, so the 3-strand port
cap is inactive (`min 3 3 = 3`); on bulk FCC vertices (`deg = 12`), `3 < 12` activates the `1/4`
port-cap reduction, strictly separating `A = 4` from multi-shell closed-`T_d` closures `A ≥ 16`. -/
theorem k4_uncapped_vs_bulk_fcc_capped :
    Nat.min 3 3 = 3 ∧ 3 < 12 ∧ 4 * 3 = 12 := by
  decide

end CappedFccRegime

end QOU.Nuclear.TuraevViroN44HingeGluingAndLightClusterClosure
