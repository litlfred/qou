import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic

/-!
# Where could the electroweak genus budget `Σ g ≤ -χ(Σ₄) = 6` come from?

Probe file for N12 sub-problem O1 (branch `claude/n12-genus-budget-2026-12-18`, not
attached to a content block). The ILP of `EWEulerBudget.ilp_optimum` assumes the
capacity `Σ g ≤ 6`. Here each candidate source of a budget is reduced to the integer
statement it actually yields.

* **Disjoint fibre surfaces in `Σ₄`.** Disjoint subsurfaces of genera `gᵢ` satisfy
  `Σ gᵢ ≤ 4` (their symplectic pieces of `H₁` are orthogonal). Capacity 4 gives
  optimum count 2, *not unique* (`{1,2}`, `{1,3}`): `disjoint_genus_budget`.
* **Euler budget on the fibre surfaces themselves.** The fibre of `T(2,2k)` has
  `χ = 2 - 2k = -2g`. Essential disjoint subsurfaces satisfy `Σ |χ| ≤ |χ(Σ₄)| = 6`, so
  `Σ 2g ≤ 6`: unique optimum `{1,2}`, which *drops the Higgs*: `fibre_euler_budget`.
* **Euler budget on the bosonic quotients (positive).** `f = x² + y^{2k}` is even, so
  the centre `-1` of `SU(2)` acting on the doublet `(x, y)` maps each Milnor fibre to
  itself, freely. The quotient fibre has `χ = 1 - k = -g`, so the same Euler budget
  reads exactly `Σ g ≤ 6`: `quotient_euler_budget_optimum`. The three quotients
  (genus/boundary `(1,1)`, `(1,2)`, `(2,1)`) tile a closed genus-4 surface:
  `quotient_tiling`. The swap/fix of the two components by `-1` is `component_sign`.
* **Canonical divisor (Riemann–Hurwitz over a genus-1 target).** Zero orders of a
  holomorphic differential sum to `2g - 2 = 6` exactly. With distinct orders and all
  orders `≤ 4` (Bring's maximal vanishing order, probe 2), the only profiles are
  `{2,4}` and `{1,2,3}`: `distinct_orders_le_four`. A Galois cover never puts two
  distinct ramification coefficients on single points: `galois_singleton_coeff`.
* **Generic vanishing sequence.** At a non-Weierstrass point the positive vanishing
  orders are `1, …, g-1`; their sum `g(g-1)/2` equals `2g-2` only for `g ∈ {1, 4}`:
  `hermite_sum_eq_canonical_degree_iff`.

All statements are over `ℕ`/`ℤ`, decided or ring-closed; no `sorry`, no axiom. The
topological inputs (subsurface inequalities, freeness of `-1`, Lefschetz data) are
classical and stated in the docstrings, not formalised here.
-/

namespace QOU.StandardModel.EWGenusBudgetCandidates

open Finset

/-! ## 1. Disjoint fibre surfaces: capacity `g(Σ₄) = 4` -/

theorem subset_Icc_of_sum_le {S : Finset ℕ} {c : ℕ} (h0 : ∀ g ∈ S, 1 ≤ g)
    (hcap : ∑ g ∈ S, g ≤ c) : S ⊆ Icc 1 c := by
  intro g hg
  have hle : g ≤ ∑ x ∈ S, x :=
    Finset.single_le_sum (f := fun x => x) (fun _ _ => Nat.zero_le _) hg
  exact Finset.mem_Icc.mpr ⟨h0 g hg, by omega⟩

/-- Genus additivity of disjoint subsurfaces gives capacity `4`: at most two
    carriers, and the optimum is not unique. -/
theorem disjoint_genus_budget :
    (∀ S ∈ (Icc 1 4 : Finset ℕ).powerset, ∑ g ∈ S, g ≤ 4 → S.card ≤ 2) ∧
    ∑ g ∈ ({1, 2} : Finset ℕ), g ≤ 4 ∧ ∑ g ∈ ({1, 3} : Finset ℕ), g ≤ 4 ∧
    ({1, 2} : Finset ℕ) ≠ {1, 3} := by
  decide

theorem disjoint_genus_budget_card {S : Finset ℕ} (h0 : ∀ g ∈ S, 1 ≤ g)
    (hcap : ∑ g ∈ S, g ≤ 4) : S.card ≤ 2 :=
  disjoint_genus_budget.1 S (Finset.mem_powerset.mpr (subset_Icc_of_sum_le h0 hcap)) hcap

/-! ## 2. Euler budget on the fibre surfaces: `Σ 2g ≤ 6` -/

/-- The fibre of `T(2,2k)` has `χ = 2 - 2k`; with `g = k - 1` this is `-2g`. -/
def chiFibre (k : ℤ) : ℤ := 2 - 2 * k

theorem chiFibre_eq (k : ℤ) : chiFibre k = -2 * (k - 1) := by unfold chiFibre; ring

/-- Capacity `Σ 2g ≤ 6`: unique optimum `{1, 2}`; genus 3 (the Higgs) never fits
    beside two others. -/
theorem fibre_euler_budget :
    ∀ S ∈ (Icc 1 3 : Finset ℕ).powerset, ∑ g ∈ S, 2 * g ≤ 6 →
      S.card ≤ 2 ∧ (S.card = 2 → S = {1, 2}) := by
  decide

theorem fibre_euler_budget_optimum {S : Finset ℕ} (h0 : ∀ g ∈ S, 1 ≤ g)
    (hcap : ∑ g ∈ S, 2 * g ≤ 6) : S.card ≤ 2 ∧ (S.card = 2 → S = {1, 2}) := by
  have h3 : ∑ g ∈ S, g ≤ 3 := by
    rw [← Finset.mul_sum] at hcap; omega
  exact fibre_euler_budget S (Finset.mem_powerset.mpr (subset_Icc_of_sum_le h0 h3)) hcap

/-! ## 3. Euler budget on the bosonic quotients: exactly `Σ g ≤ 6` -/

/-- `χ` of the quotient of the `T(2,2k)` fibre by the free involution `-1`:
    half of `chiFibre`. -/
def chiQuot (k : ℤ) : ℤ := 1 - k

theorem two_mul_chiQuot (k : ℤ) : 2 * chiQuot k = chiFibre k := by
  unfold chiQuot chiFibre; ring

/-- Minus the quotient Euler characteristic is the Seifert genus `k - 1`. -/
theorem neg_chiQuot_eq_genus (k : ℤ) : -chiQuot k = k - 1 := by unfold chiQuot; ring

/-- The two components of `x² + y^{2k} = 0` are `x = s·i·y^k`, `s = ±1`. The map
    `(x, y) ↦ (-x, -y)` sends sign `s` to `-s·(-1)^k`. -/
def componentImage (k : ℕ) (s : ℤ) : ℤ := -s * (-1) ^ k

theorem component_sign (k : ℕ) (s : ℤ) :
    componentImage k s = (if Even k then -s else s) := by
  unfold componentImage
  split_ifs with h
  · rw [h.neg_one_pow]; ring
  · rw [(Nat.not_even_iff_odd.mp h).neg_one_pow]; ring

/-- Boundary circles of the quotient fibre: one if `-1` swaps the components
    (`k` even), two if it fixes both (`k` odd). -/
def quotBoundary (k : ℕ) : ℕ := if Even k then 1 else 2

/-- Genus of the quotient fibre, from `χ = 2 - 2h - b`. -/
def quotGenus (k : ℕ) : ℕ := (1 + k - quotBoundary k) / 2

theorem quot_data :
    (quotGenus 2, quotBoundary 2) = (1, 1) ∧ (quotGenus 3, quotBoundary 3) = (1, 2) ∧
    (quotGenus 4, quotBoundary 4) = (2, 1) := by decide

theorem quot_euler_consistent :
    ∀ k ∈ Icc 2 12, (2 : ℤ) - 2 * quotGenus k - quotBoundary k = chiQuot k := by decide

/-- **The tiling.** Glue the quotients in a chain `(1,1) – (1,2) – (2,1)` along two
    circles: Euler characteristics add to `χ(Σ₄) = -6`, the dual graph is a tree, and the
    closed genus is `1 + 1 + 2 = 4`. Equality in the budget. -/
theorem quotient_tiling :
    chiQuot 2 + chiQuot 3 + chiQuot 4 = 2 - 2 * 4 ∧
    quotGenus 2 + quotGenus 3 + quotGenus 4 = 4 ∧
    quotBoundary 2 + quotBoundary 3 + quotBoundary 4 = 2 * 2 := by decide

/-- **Euler budget on the quotients = the ILP.** Distinct framings `k ≥ 2` whose
    quotient fibres have total `-χ` at most `-χ(Σ₄) = 6` number at most three, and three
    only for `{2, 3, 4}`. -/
theorem quotient_euler_budget_table :
    ∀ S ∈ (Icc 2 7 : Finset ℕ).powerset, ∑ k ∈ S, (k - 1) ≤ 6 →
      S.card ≤ 3 ∧ (S.card = 3 → S = {2, 3, 4}) := by
  decide

theorem quotient_euler_budget_optimum {S : Finset ℕ} (h2 : ∀ k ∈ S, 2 ≤ k)
    (hcap : ∑ k ∈ S, -chiQuot (k : ℤ) ≤ 2 * 4 - 2) :
    S.card ≤ 3 ∧ (S.card = 3 → S = {2, 3, 4}) := by
  have hnat : ∑ k ∈ S, (k - 1) ≤ 6 := by
    have e : ∑ k ∈ S, -chiQuot (k : ℤ) = ((∑ k ∈ S, (k - 1) : ℕ) : ℤ) := by
      rw [Nat.cast_sum]
      refine Finset.sum_congr rfl fun k hk => ?_
      have := h2 k hk
      rw [neg_chiQuot_eq_genus]; omega
    omega
  have hsub : S ⊆ Icc 2 7 := by
    intro k hk
    have hle : k - 1 ≤ ∑ x ∈ S, (x - 1) :=
      Finset.single_le_sum (f := fun x => x - 1) (fun _ _ => Nat.zero_le _) hk
    exact Finset.mem_Icc.mpr ⟨h2 k hk, by omega⟩
  exact quotient_euler_budget_table S (Finset.mem_powerset.mpr hsub) hnat

/-! ## 4. Canonical divisor / ramification over a genus-1 target -/

/-- Riemann–Hurwitz `2·4 - 2 = d(2·1 - 2) + R`: total ramification over an elliptic
    curve is `6` for every degree `d`. -/
theorem ramification_over_genus_one (d R : ℤ) (h : 2 * 4 - 2 = d * (2 * 1 - 2) + R) :
    R = 6 := by linear_combination -h

/-- Over `ℙ¹` the total ramification is `6 + 2d`, not a fixed budget. -/
theorem ramification_over_genus_zero (d R : ℤ) (h : 2 * 4 - 2 = d * (2 * 0 - 2) + R) :
    R = 6 + 2 * d := by linear_combination -h

/-- Distinct positive zero orders summing to `deg K = 6`. -/
theorem distinct_orders_sum_six :
    ((Icc 1 6 : Finset ℕ).powerset.filter (fun S => ∑ g ∈ S, g = 6)) =
      {{6}, {1, 5}, {2, 4}, {1, 2, 3}} := by decide

/-- With every order at most `4` (the largest vanishing order on Bring's curve, at its
    60 Weierstrass points) only `{2,4}` and `{1,2,3}` survive. -/
theorem distinct_orders_le_four :
    ((Icc 1 4 : Finset ℕ).powerset.filter (fun S => ∑ g ∈ S, g = 6)) =
      {{2, 4}, {1, 2, 3}} := by decide

/-- Without distinctness the canonical budget admits six simple zeros. -/
theorem simple_zeros_count : (Multiset.replicate 6 1).sum = 6 ∧
    Multiset.card (Multiset.replicate 6 (1 : ℕ)) = 6 := by decide

/-- **Galois covers.** For a group of order `n`, an orbit with stabiliser order `e`
    has `n / e` points, each with ramification coefficient `e - 1`. If the coefficient
    `c` is carried by exactly one point, then `c + 1 = n`. -/
def coeffMult (L : List ℕ) (n c : ℕ) : ℕ := L.count (c + 1) * (n / (c + 1))

theorem galois_singleton_coeff {L : List ℕ} {n c : ℕ} (hdiv : ∀ e ∈ L, e ∣ n)
    (h : coeffMult L n c = 1) : c + 1 = n := by
  unfold coeffMult at h
  obtain ⟨h1, h2⟩ := mul_eq_one.mp h
  have hmem : c + 1 ∈ L := List.count_pos_iff.mp (by omega)
  have hd := hdiv _ hmem
  have := Nat.div_mul_cancel hd
  rw [h2, one_mul] at this
  exact this

/-- Hence no Galois cover has ramification coefficients `1, 2, 3` each on one point. -/
theorem galois_no_123 {L : List ℕ} {n : ℕ} (hdiv : ∀ e ∈ L, e ∣ n) :
    ¬ (coeffMult L n 1 = 1 ∧ coeffMult L n 2 = 1) := by
  rintro ⟨h1, h2⟩
  have := galois_singleton_coeff hdiv h1
  have := galois_singleton_coeff hdiv h2
  omega

/-! ## 5. Generic vanishing orders -/

/-- `1 + 2 + ⋯ + (g-1)` equals `2g - 2` exactly for `g = 1` and `g = 4`. -/
theorem hermite_sum_eq_canonical_degree_iff (g : ℤ) :
    g * (g - 1) = 2 * (2 * g - 2) ↔ g = 1 ∨ g = 4 := by
  constructor
  · intro h
    have : (g - 1) * (g - 4) = 0 := by linear_combination h
    rcases mul_eq_zero.mp this with h | h
    · left; linear_combination h
    · right; linear_combination h
  · rintro (rfl | rfl) <;> norm_num

theorem hermite_genus_four : ∑ i ∈ range 4, i = 2 * 4 - 2 := by decide


/-! ## 6. The `C₅`-eigendifferentials of Bring's curve

A 5-cycle `ρ` fixes four points `P_a` (`a ∈ (ℤ/5)ˣ`) and has four eigen-differentials
`ω_j` (`j ∈ (ℤ/5)ˣ`). Probe 4 (60-digit series) finds `ord_{P_a} ω_j + 1 = j · a⁻¹`
in `ℤ/5`. The arithmetic consequence: for every `j` the orders at the four fixed points
are `0, 1, 2, 3`, i.e. `div ω_j = Q₁ + 2 Q₂ + 3 Q₃` with total `6 = deg K`. -/

/-- In `ℤ/5`, `a⁻¹ = a³` for `a ≠ 0` (Fermat), so work with residues in `ℕ`. -/
theorem fermat_inverse_mod_five : ∀ a ∈ Icc 1 4, a * a ^ 3 % 5 = 1 := by decide

theorem c5_orders_permute :
    ∀ j ∈ Icc 1 4, (Icc 1 4).image (fun a => j * a ^ 3 % 5) = Icc 1 4 := by
  decide

theorem c5_order_sum :
    ∀ j ∈ Icc 1 4, ∑ a ∈ Icc 1 4, (j * a ^ 3 % 5 - 1) = 2 * 4 - 2 := by
  decide

end QOU.StandardModel.EWGenusBudgetCandidates
