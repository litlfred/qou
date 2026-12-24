import QOU.Core.EdgeShareTraceAlgebra
import QOU.Nuclear.EdgeLinkArcFactor
import QOU.Nuclear.EdgeShareGluing
import QOU.Nuclear.OctahedralCellTerm
import QOU.Nuclear.OneDensityThreeReadings
import QOU.Nuclear.PauliLadderFermiSpacing
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Closed-Dihedral Half-Twist Skein Framing (`TF-CG`) & `K2` Pion-Sphere Pauli-Ladder Unification

Bean `qou-ac2t` (parent milestone `qou-10v9`, addressing `qou-8d6i`; Stage-`T2` pre-fibre discipline
under `qou-5vkl` / `qou-pt00`).

This pre-fibre `T2` algebraic module establishes — purely over `[CommRing R]`, ordered commutative
rings, `ℕ`, and `ℤ` (`0` `ℝ`/`ℂ` imports, `0` `[Field]` binders, `0` `field_simp`, `0` `classical`,
`0` `Matrix`/`ModuleCat` imports, `0 sorry`, `0` custom axioms) — two coupled nuclear results:

1. **`TF-CG` Closed-Dihedral Half-Twist Ribbon Framing (`s_k = q^(2 - k/2) / [2]_q`):**
   - Around any interior edge `e` of the `Λ_FCC` tetrahedral-octahedral root honeycomb
     (`Q(A_3) ≅ D_3`), the edge link `Lk(e)` is an alternating `4`-cycle (`Fin 4`) of at most two
     regular tetrahedra (`0 ≤ t_e ≤ 2`) and at most two regular octahedra (`0 ≤ o_e ≤ 2`), giving
     total closed-cell count `k = t_e + o_e ∈ {0, 1, 2, 3, 4}`.
   - Whereas the Euclidean dihedral-angle fraction `φ(t_e, o_e)` is irrational on every asymmetric
     partial link `t_e ≠ o_e` (`tf_angle_not_rational`), and the cell-count fraction `k/4` toward
     `1/2` branches at `q² = -1` (`tf_count_half_not_rational`), introducing a spin-`1/2` ribbon
     half-twist generator `q_half` (`q_half² = q`, `q_half * q_half_inv = 1`) assigns each closed
     cell around `Lk(e)` one negative half-twist `q_half_inv` onto the lone-edge Markov share
     `z_D` (`[2]_q * z_D = q²`):
     * `tfcg_cleared_two_q`: for `0 ≤ k ≤ 4`, `[2]_q * s_k = q_half ^ (4 - k)`;
     * `tfcg_cleared_poly_denom`: for `0 ≤ k ≤ 6`, `(q² + 1) * s_k = q_half ^ (6 - k)` (rational in
       `q_half` with zero fractional power of `q² + 1`);
     * `tfcg_five_dihedral_classes_explicit`: certifies `k = 0 ↦ z_D`, `k = 1 ↦ q^(3/2)/[2]_q`,
       `k = 2 ↦ q/[2]_q`, `k = 3 ↦ q^(1/2)/[2]_q`, and `k = 4 ↦ 1/[2]_q` with bar-symmetric mirror
       square `([2]_q * s_4)² = ([2]_q * z_D) * ([2]_q * z_bar) = 1`;
     * `tfcg_classical_limit_at_q_half_one` & `tfcg_strict_monotone_and_bulk_lt_half`: at
       `q_half = 1`, `2 * s_k = 1` for every `k`; for `q_half > 1`, `s_4 < s_3 < s_2 < s_1 < s_0`
       and `2 * s_4 < 1`;
     * `tfcg_gluing_and_link_locality_bridge` & `tfcg_five_class_boundary_excess`: instantiates
       `EdgeShareGluing.CellGluing` and `EdgeLinkArcFactor.EdgeLinkLocal` in additive framing
       coordinates and decomposes `[2]_q * E_tfcg - W_tot` into a pure boundary excess on
       `k ∈ {0, 1, 2, 3}` that vanishes identically on closed interior edges (`k = 4`).

2. **`K2` Pion-Sphere Density (`r_0 = λ̄_π`) & Three-Scale Pauli-Ladder Unification:**
   - `k2_k1_fccGrid_three_scale_unification`: over `[CommRing D] [IsDomain D] [CharZero D]`,
     reconciles the three parameter-free nuclear Fermi kinetic symmetry scales at common nucleon
     mass `m_N`:
     * `K2` pion-Compton sphere (`r_0 = λ̄_π`): `512 * (a_K2 * m_N)³ = 3 * pi_sq * m_π⁶`
       (`8.0224 MeV` at `m_N`, `8.0286 MeV` at `m_p`);
     * `K1` `(3/2) λ̄_π`-FCC Wigner-Seitz cell (`32 * π * √2 * c_K1³ = 81`, `a_K1 * c_K1² = a_K2`):
       `2048 * pi_sq * c_K1⁶ = 6561` and `2048 * pi_sq * a_K2³ = 6561 * a_K1³` (`11.6732 MeV` at
       `m_N`);
     * `λ̄_π`-grid FCC (`384 * (a_fcc * m_N)³ = pi_sq² * m_π⁶`, `13.1426 MeV` at `m_p`):
       `(9 * a_K1)³ = (8 * a_fcc)³` (`9 * a_K1 = 8 * a_fcc` over ordered domains) and
       `9 * a_fcc³ = 4 * pi_sq * a_K2³`.
   - `k2_fermiSpacing_even_even_identity` & `pauliLadder_parity_excess_identities`: connects
     `PauliLadderFermiSpacing.FermiSpacing` at `ε_F = 3 * a_K2` (`3 * A * d_A = 24 * a_K2`) directly
     to `a_K2 * (N - Z)² / A` on even-even nuclides while isolating the cleared `+2 d` (odd-`A`) and
     `+4 d` (odd-odd) mean-field occupation steps, and proves `octahedralCell_cancels_in_isobaric_qbeta`
     showing that any `A`-only `OctahedralCellTerm` cancels identically in isobaric `Q_{β⁻}`.
-/

namespace QOU.Nuclear.HalfTwistDihedralFramingAndPionSphereLadder

open QOU.Nuclear.EdgeLinkArcFactor
open QOU.Nuclear.EdgeShareGluing
open QOU.Nuclear.PauliLadderSymmetry
open QOU.Nuclear.PauliLadderFermiSpacing

/-! ## §1. `TF-CG` Closed-Dihedral Half-Twist Ribbon Framing over `[CommRing R]` -/

/-- Spin-`1/2` ribbon half-twist extension datum over a commutative ring `R`:
`q_half² = q`, `q_half * q_half_inv = 1`, `q * q_inv = 1`, `two_q = q + q_inv` (`[2]_q`),
cleared lone-edge Markov share `two_q * z_D = q²`, bar-conjugate `two_q * z_bar = q_inv²`,
and closed-link mirror share `two_q * g_mirror = 1`. -/
structure HalfTwistRibbonDatum (R : Type*) [CommRing R] where
  q : R
  q_inv : R
  q_half : R
  q_half_inv : R
  two_q : R
  z_D : R
  z_bar : R
  g_mirror : R
  hq_half : q_half ^ 2 = q
  h_half_unit : q_half * q_half_inv = 1
  hq_unit : q * q_inv = 1
  htwo_q : two_q = q + q_inv
  hzD : two_q * z_D = q ^ 2
  hzBar : two_q * z_bar = q_inv ^ 2
  hg : two_q * g_mirror = 1

/-- The `TF-CG` edge-share sequence `s_k = z_D * q_half_inv ^ k` for an edge surrounded by `k`
present `3`-cells (`k = t_e + o_e ∈ {0, 1, 2, 3, 4}` in the `Λ_FCC` tet-oct honeycomb). -/
def tfcgShare {R : Type*} [CommRing R] (z_D q_half_inv : R) (k : ℕ) : R :=
  z_D * q_half_inv ^ k

/-- Equivalence of `[2]_q` and `q² + 1` denominators, and the full-turn KMS modular twist
identity `q_half_inv ^ 4 * q ^ 2 = 1`. -/
theorem halfTwist_denom_and_full_turn_kms {R : Type*} [CommRing R]
    (D : HalfTwistRibbonDatum R) :
    D.q * D.two_q = D.q ^ 2 + 1 ∧
    (D.q ^ 2 + 1) * D.z_D = D.q ^ 3 ∧
    D.q_half_inv ^ 2 = D.q_inv ∧
    D.q_half_inv ^ 4 * D.q ^ 2 = 1 := by
  have h1 : D.q * D.two_q = D.q ^ 2 + 1 := by
    rw [D.htwo_q]
    linear_combination D.hq_unit
  have h2 : (D.q ^ 2 + 1) * D.z_D = D.q ^ 3 := by
    calc (D.q ^ 2 + 1) * D.z_D
        = D.q * (D.two_q * D.z_D) := by rw [← h1]; ring
      _ = D.q * D.q ^ 2 := by rw [D.hzD]
      _ = D.q ^ 3 := by ring
  have h3 : D.q_half_inv ^ 2 = D.q_inv := by
    have hq_hi : D.q * D.q_half_inv ^ 2 = 1 := by
      calc D.q * D.q_half_inv ^ 2
          = D.q_half ^ 2 * D.q_half_inv ^ 2 := by rw [← D.hq_half]
        _ = (D.q_half * D.q_half_inv) ^ 2 := by ring
        _ = 1 := by rw [D.h_half_unit]; ring
    calc D.q_half_inv ^ 2
        = D.q_half_inv ^ 2 * (D.q * D.q_inv) := by rw [D.hq_unit, mul_one]
      _ = (D.q * D.q_half_inv ^ 2) * D.q_inv := by ring
      _ = D.q_inv := by rw [hq_hi, one_mul]
  have h4 : D.q_half_inv ^ 4 * D.q ^ 2 = 1 := by
    calc D.q_half_inv ^ 4 * D.q ^ 2
        = D.q_half_inv ^ 4 * (D.q_half ^ 2) ^ 2 := by rw [← D.hq_half]
      _ = (D.q_half * D.q_half_inv) ^ 4 := by ring
      _ = 1 := by rw [D.h_half_unit]; ring
  exact ⟨h1, h2, h3, h4⟩

/-- **Theorem 1a — Cleared `[2]_q` `TF-CG` Half-Twist Share Identity (`[2]_q * s_k = q_half^(4 - k)`):**
For any cell count `k ≤ 4` around the edge link, `two_q * tfcgShare z_D q_half_inv k = q_half ^ (4 - k)`. -/
theorem tfcg_cleared_two_q {R : Type*} [CommRing R]
    (D : HalfTwistRibbonDatum R) {k : ℕ} (hk : k ≤ 4) :
    D.two_q * tfcgShare D.z_D D.q_half_inv k = D.q_half ^ (4 - k) := by
  unfold tfcgShare
  have hsplit : (4 - k) + k = 4 := Nat.sub_add_cancel hk
  have hq2 : D.q ^ 2 = D.q_half ^ 4 := by rw [← D.hq_half]; ring
  calc D.two_q * (D.z_D * D.q_half_inv ^ k)
      = (D.two_q * D.z_D) * D.q_half_inv ^ k := by ring
    _ = D.q_half ^ 4 * D.q_half_inv ^ k := by rw [D.hzD, hq2]
    _ = D.q_half ^ ((4 - k) + k) * D.q_half_inv ^ k := by rw [hsplit]
    _ = D.q_half ^ (4 - k) * (D.q_half ^ k * D.q_half_inv ^ k) := by rw [pow_add]; ring
    _ = D.q_half ^ (4 - k) * (D.q_half * D.q_half_inv) ^ k := by rw [← mul_pow]
    _ = D.q_half ^ (4 - k) := by rw [D.h_half_unit, one_pow, mul_one]

/-- **Theorem 1b — Polynomial `q² + 1 = q_half⁴ + 1` Rationality Identity:**
For any `k ≤ 6`, `(q² + 1) * s_k = q_half ^ (6 - k)` — certifying over `[CommRing R]` that at
`q = q_half²`, `s_k = q_half^(6 - k) / (q_half⁴ + 1)` carries zero fractional power of `q² + 1`
(surviving both `tf_angle_not_rational` and `tf_count_half_not_rational`). -/
theorem tfcg_cleared_poly_denom {R : Type*} [CommRing R]
    (D : HalfTwistRibbonDatum R) {k : ℕ} (hk : k ≤ 6) :
    (D.q ^ 2 + 1) * tfcgShare D.z_D D.q_half_inv k = D.q_half ^ (6 - k) ∧
    (D.q_half ^ 4 + 1) * tfcgShare D.z_D D.q_half_inv k = D.q_half ^ (6 - k) := by
  unfold tfcgShare
  have hz3 := (halfTwist_denom_and_full_turn_kms D).2.1
  have hsplit : (6 - k) + k = 6 := Nat.sub_add_cancel hk
  have hq3 : D.q ^ 3 = D.q_half ^ 6 := by rw [← D.hq_half]; ring
  have hq4 : D.q ^ 2 = D.q_half ^ 4 := by rw [← D.hq_half]; ring
  have hmain : (D.q ^ 2 + 1) * (D.z_D * D.q_half_inv ^ k) = D.q_half ^ (6 - k) := by
    calc (D.q ^ 2 + 1) * (D.z_D * D.q_half_inv ^ k)
        = ((D.q ^ 2 + 1) * D.z_D) * D.q_half_inv ^ k := by ring
      _ = D.q_half ^ 6 * D.q_half_inv ^ k := by rw [hz3, hq3]
      _ = D.q_half ^ ((6 - k) + k) * D.q_half_inv ^ k := by rw [hsplit]
      _ = D.q_half ^ (6 - k) * (D.q_half ^ k * D.q_half_inv ^ k) := by rw [pow_add]; ring
      _ = D.q_half ^ (6 - k) * (D.q_half * D.q_half_inv) ^ k := by rw [← mul_pow]
      _ = D.q_half ^ (6 - k) := by rw [D.h_half_unit, one_pow, mul_one]
  refine ⟨hmain, ?_⟩
  rw [← hq4]
  exact hmain

/-- **Theorem 1c — Explicit Five-Class Dihedral Evaluation (`k = 0, 1, 2, 3, 4`) & Mirror Square:**
Evaluates `TF-CG` on all five `Λ_FCC` link-closure classes and proves that the closed-link share
`s_4` (`t_e = 2, o_e = 2`) satisfies `two_q * s_4 = 1` and the exact bar-symmetric geometric-mean
relation `(two_q * s_4)² = (two_q * z_D) * (two_q * z_bar) = 1`. -/
theorem tfcg_five_dihedral_classes_explicit {R : Type*} [CommRing R]
    (D : HalfTwistRibbonDatum R) :
    tfcgShare D.z_D D.q_half_inv 0 = D.z_D ∧
    D.two_q * tfcgShare D.z_D D.q_half_inv 0 = D.q ^ 2 ∧
    D.two_q * tfcgShare D.z_D D.q_half_inv 1 = D.q * D.q_half ∧
    D.two_q * tfcgShare D.z_D D.q_half_inv 2 = D.q ∧
    D.two_q * tfcgShare D.z_D D.q_half_inv 3 = D.q_half ∧
    D.two_q * tfcgShare D.z_D D.q_half_inv 4 = 1 ∧
    (D.two_q * tfcgShare D.z_D D.q_half_inv 4) ^ 2 =
      (D.two_q * D.z_D) * (D.two_q * D.z_bar) := by
  have h0 := tfcg_cleared_two_q D (k := 0) (by decide)
  have h1 := tfcg_cleared_two_q D (k := 1) (by decide)
  have h2 := tfcg_cleared_two_q D (k := 2) (by decide)
  have h3 := tfcg_cleared_two_q D (k := 3) (by decide)
  have h4 := tfcg_cleared_two_q D (k := 4) (by decide)
  refine ⟨by simp [tfcgShare], ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [h0, ← D.hq_half]; ring
  · rw [h1, ← D.hq_half]; ring
  · rw [h2]; simpa using D.hq_half
  · simpa using h3
  · simpa using h4
  · rw [h4, D.hzD, D.hzBar]
    norm_num
    calc (1 : R) = (D.q * D.q_inv) ^ 2 := by rw [D.hq_unit]; ring
      _ = D.q ^ 2 * D.q_inv ^ 2 := by ring

/-- **Theorem 1d — Classical Limit (`q_half = 1 ⟹ 2 * s_k = 1` for every `k`):**
At the undeformed point `q_half = 1`, `q = 1`, `two_q = 2`, and every dihedral-closure class
`k ∈ ℕ` collapses to `2 * s_k = 1` (`s_k = 1/2`). -/
theorem tfcg_classical_limit_at_q_half_one {R : Type*} [CommRing R]
    (D : HalfTwistRibbonDatum R) (hone : D.q_half = 1) (k : ℕ) :
    D.q = 1 ∧ D.two_q = 2 ∧ 2 * tfcgShare D.z_D D.q_half_inv k = 1 := by
  have hq1 : D.q = 1 := by rw [← D.hq_half, hone]; ring
  have hqi1 : D.q_inv = 1 := by
    have := D.hq_unit; rw [hq1, one_mul] at this; exact this
  have hhi1 : D.q_half_inv = 1 := by
    have := D.h_half_unit; rw [hone, one_mul] at this; exact this
  have ht2 : D.two_q = 2 := by rw [D.htwo_q, hq1, hqi1]; norm_num
  refine ⟨hq1, ht2, ?_⟩
  unfold tfcgShare
  rw [hhi1, one_pow, mul_one]
  have hz := D.hzD
  rw [ht2, hq1, one_pow] at hz
  exact hz

/-- **Theorem 1e — Strict Monotone Decay & Bulk Share `< 1/2` for `q_half > 1`:**
Over any strict linearly ordered commutative ring with `1 < q_half` and `0 < g_mirror`
(`two_q * g_mirror = 1`, so `s_k = q_half ^ (4 - k) * g_mirror` for `k ≤ 4`), the five `TF-CG`
shares strictly decrease as the dihedral link closes (`s_4 < s_3 < s_2 < s_1 < s_0`) and the
closed bulk share satisfies `2 * s_4 < 1`. -/
theorem tfcg_strict_monotone_and_bulk_lt_half {K : Type*} [CommRing K]
    [LinearOrder K] [IsStrictOrderedRing K]
    {q_half g_mirror : K} (hqh : 1 < q_half) (hg_pos : 0 < g_mirror)
    (hq_mirror : (q_half ^ 4 + 1) * g_mirror = q_half ^ 2) :
    let s := fun k : ℕ => q_half ^ (4 - k) * g_mirror
    s 4 < s 3 ∧ s 3 < s 2 ∧ s 2 < s 1 ∧ s 1 < s 0 ∧ 2 * s 4 < 1 := by
  dsimp only
  have h12 : q_half ^ 1 < q_half ^ 2 := pow_lt_pow_right₀ hqh (by decide)
  have h23 : q_half ^ 2 < q_half ^ 3 := pow_lt_pow_right₀ hqh (by decide)
  have h34 : q_half ^ 3 < q_half ^ 4 := pow_lt_pow_right₀ hqh (by decide)
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · simpa using mul_lt_mul_of_pos_right hqh hg_pos
  · exact mul_lt_mul_of_pos_right h12 hg_pos
  · exact mul_lt_mul_of_pos_right h23 hg_pos
  · exact mul_lt_mul_of_pos_right h34 hg_pos
  · have h2q : 2 * q_half ^ 2 < q_half ^ 4 + 1 := by
      have hne : q_half ^ 2 - 1 ≠ 0 := by
        have : 1 < q_half ^ 2 := one_lt_pow₀ hqh (by decide)
        linarith
      have hsq : 0 < (q_half ^ 2 - 1) ^ 2 := sq_pos_of_ne_zero hne
      nlinarith
    have hmul : (2 * q_half ^ 2) * g_mirror < (q_half ^ 4 + 1) * g_mirror :=
      mul_lt_mul_of_pos_right h2q hg_pos
    rw [hq_mirror] at hmul
    have hq2_pos : 0 < q_half ^ 2 := by positivity
    have h2g : 2 * (1 * g_mirror) < 1 := by
      have hrew : (2 * q_half ^ 2) * g_mirror = q_half ^ 2 * (2 * (1 * g_mirror)) := by ring
      rw [hrew] at hmul
      have h1r : q_half ^ 2 = q_half ^ 2 * 1 := by ring
      exact lt_of_mul_lt_mul_left (by simpa [← h1r] using hmul) hq2_pos.le
    simpa using h2g

/-- **Theorem 1f — Bridge to `EdgeShareGluing.CellGluing` and `EdgeLinkArcFactor.EdgeLinkLocal`:**
In logarithmic framing coordinates `L_cell(t, o) = a - (t + o) * δ_half` and
`L_arc(S) = a - |S| * δ_half` on `Fin 4`, `TF-CG` satisfies `CellGluing` with equal tetrahedral
and octahedral per-cell twists `-δ_half` (hence `4 * (L_cell t o - a) = (t + o) * (L_cell 2 2 - a)`)
and satisfies rotation-invariant `EdgeLinkLocal` on the `4`-cycle link `Fin 4`. -/
theorem tfcg_gluing_and_link_locality_bridge {R : Type*} [CommRing R] (a δ_half : R) :
    let L_cell := fun t o : ℕ => a + (t : R) * (-δ_half) + (o : R) * (-δ_half)
    let L_arc := fun S : Finset (Fin 4) => a + ∑ _i ∈ S, (-δ_half)
    CellGluing L_cell a (-δ_half) (-δ_half) ∧
    (∀ t o : ℕ, 4 * (L_cell t o - a) = ((t : R) + o) * (L_cell 2 2 - a)) ∧
    EdgeLinkLocal L_arc a (fun _ => -δ_half) := by
  dsimp only
  have hcg : CellGluing (fun t o : ℕ => a + (t : R) * (-δ_half) + (o : R) * (-δ_half))
      a (-δ_half) (-δ_half) := ⟨fun _ _ => rfl⟩
  refine ⟨hcg, (EdgeShareGluing.countForm_iff hcg).mpr rfl, ?_⟩
  refine ⟨fun _ => rfl, ?_⟩
  intro S
  simp only [Finset.sum_const, Finset.card_map]

/-- **Theorem 1g — Five-Class Dihedral Boundary Excess Decomposition:**
Partitioning the `1`-edges of a `3D` `Λ_FCC` cluster by closed-cell count `k = t_e + o_e ∈ {0..4}`
with class pair-weight totals `W0, W1, W2, W3, W4` (`W_tot = W0 + W1 + W2 + W3 + W4`), the cleared
`TF-CG` edge energy decomposes into the mirror bulk baseline `W_tot` plus a pure boundary framing
excess on `0 ≤ k ≤ 3` (vanishing identically on closed `k = 4` interior edges). -/
theorem tfcg_five_class_boundary_excess {R : Type*} [CommRing R]
    (D : HalfTwistRibbonDatum R) (W0 W1 W2 W3 W4 : R) :
    let s := tfcgShare D.z_D D.q_half_inv
    let E_tfcg := s 0 * W0 + s 1 * W1 + s 2 * W2 + s 3 * W3 + s 4 * W4
    let W_tot := W0 + W1 + W2 + W3 + W4
    D.two_q * E_tfcg - W_tot =
      (D.q_half ^ 4 - 1) * W0 + (D.q_half ^ 3 - 1) * W1 +
      (D.q_half ^ 2 - 1) * W2 + (D.q_half - 1) * W3 := by
  dsimp only
  have h0 := tfcg_cleared_two_q D (k := 0) (by decide)
  have h1 := tfcg_cleared_two_q D (k := 1) (by decide)
  have h2 := tfcg_cleared_two_q D (k := 2) (by decide)
  have h3 := tfcg_cleared_two_q D (k := 3) (by decide)
  have h4 := tfcg_cleared_two_q D (k := 4) (by decide)
  calc D.two_q * (tfcgShare D.z_D D.q_half_inv 0 * W0 + tfcgShare D.z_D D.q_half_inv 1 * W1 +
        tfcgShare D.z_D D.q_half_inv 2 * W2 + tfcgShare D.z_D D.q_half_inv 3 * W3 +
        tfcgShare D.z_D D.q_half_inv 4 * W4) - (W0 + W1 + W2 + W3 + W4)
      = (D.two_q * tfcgShare D.z_D D.q_half_inv 0) * W0 +
        (D.two_q * tfcgShare D.z_D D.q_half_inv 1) * W1 +
        (D.two_q * tfcgShare D.z_D D.q_half_inv 2) * W2 +
        (D.two_q * tfcgShare D.z_D D.q_half_inv 3) * W3 +
        (D.two_q * tfcgShare D.z_D D.q_half_inv 4) * W4 - (W0 + W1 + W2 + W3 + W4) := by ring
    _ = (D.q_half ^ 4 - 1) * W0 + (D.q_half ^ 3 - 1) * W1 +
        (D.q_half ^ 2 - 1) * W2 + (D.q_half - 1) * W3 := by
        rw [h0, h1, h2, h3, h4]; ring

/-! ## §2. `K2` Pion-Sphere Density (`r_0 = λ̄_π`) & Three-Scale Pauli-Ladder Unification -/

/-- **Theorem 2a — Three-Scale Nuclear Fermi Kinetic Unification (`K2` Sphere vs `K1` FCC vs `λ̄_π`-Grid FCC):**
Over any characteristic-zero integral domain `D`, reconciles:
1. `K2` pion-Compton sphere (`r_0 = λ̄_π`, `8 * u_s³ = 9 * pi_val`, `2 * m_N * eps_K2 = (u_s * m_pi)²`,
   `3 * a_K2 = eps_K2`, evaluating to `8.0224 MeV` at `m_N`);
2. `K1` `(3/2) λ̄_π`-FCC Wigner-Seitz sphere (`32 * pi_val * s_two * c_K1³ = 81`, `s_two² = 2`,
   `a_K1 * c_K1² = a_K2`, evaluating to `11.6732 MeV` at `m_N`);
3. `λ̄_π`-grid FCC (`384 * (a_fcc * m_N)³ = pi_sq² * m_pi⁶`, `13.1426 MeV` at `m_p`). -/
theorem k2_k1_fccGrid_three_scale_unification {D : Type*} [CommRing D] [IsDomain D] [CharZero D]
    (m_N m_pi pi_val pi_sq s_two u_s eps_K2 a_K2 c_K1 a_K1 a_fcc : D)
    (hmN : m_N ≠ 0) (hmpi : m_pi ≠ 0) (hpi_sq_ne : pi_sq ≠ 0) (hc_ne : c_K1 ≠ 0)
    (hpi : pi_val ^ 2 = pi_sq) (hs2 : s_two ^ 2 = 2)
    (hus : 8 * u_s ^ 3 = 9 * pi_val)
    (heps : 2 * m_N * eps_K2 = (u_s * m_pi) ^ 2)
    (haK2 : 3 * a_K2 = eps_K2)
    (hcK1 : 32 * pi_val * s_two * c_K1 ^ 3 = 81)
    (hscale : a_K1 * c_K1 ^ 2 = a_K2)
    (hfcc : 384 * (a_fcc * m_N) ^ 3 = pi_sq ^ 2 * m_pi ^ 6) :
    512 * (a_K2 * m_N) ^ 3 = 3 * pi_sq * m_pi ^ 6 ∧
    2048 * pi_sq * c_K1 ^ 6 = 6561 ∧
    2048 * pi_sq * a_K2 ^ 3 = 6561 * a_K1 ^ 3 ∧
    6561 * (a_K1 * m_N) ^ 3 = 12 * pi_sq ^ 2 * m_pi ^ 6 ∧
    (9 * a_K1) ^ 3 = (8 * a_fcc) ^ 3 ∧
    9 * a_fcc ^ 3 = 4 * pi_sq * a_K2 ^ 3 := by
  have h6 : 6 * a_K2 * m_N = u_s ^ 2 * m_pi ^ 2 := by
    calc 6 * a_K2 * m_N = 2 * m_N * (3 * a_K2) := by ring
      _ = 2 * m_N * eps_K2 := by rw [haK2]
      _ = u_s ^ 2 * m_pi ^ 2 := by rw [heps]; ring
  have hK2_cube : 512 * (a_K2 * m_N) ^ 3 = 3 * pi_sq * m_pi ^ 6 := by
    have h27 : (27 : D) * (512 * (a_K2 * m_N) ^ 3 - 3 * pi_sq * m_pi ^ 6) = 0 := by
      calc (27 : D) * (512 * (a_K2 * m_N) ^ 3 - 3 * pi_sq * m_pi ^ 6)
          = 64 * (6 * a_K2 * m_N) ^ 3 - 81 * pi_sq * m_pi ^ 6 := by ring
        _ = (8 * u_s ^ 3) ^ 2 * m_pi ^ 6 - 81 * pi_sq * m_pi ^ 6 := by rw [h6]; ring
        _ = 81 * (pi_val ^ 2 - pi_sq) * m_pi ^ 6 := by rw [hus]; ring
        _ = 0 := by rw [hpi]; ring
    have h27_ne : (27 : D) ≠ 0 := by exact_mod_cast (by decide : (27 : ℕ) ≠ 0)
    exact sub_eq_zero.mp ((mul_eq_zero.mp h27).resolve_left h27_ne)
  have hc6 : 2048 * pi_sq * c_K1 ^ 6 = 6561 := by
    calc 2048 * pi_sq * c_K1 ^ 6
        = 1024 * pi_val ^ 2 * s_two ^ 2 * c_K1 ^ 6 := by rw [hpi, hs2]; ring
      _ = (32 * pi_val * s_two * c_K1 ^ 3) ^ 2 := by ring
      _ = 6561 := by rw [hcK1]; norm_num
  have hK2_K1 : 2048 * pi_sq * a_K2 ^ 3 = 6561 * a_K1 ^ 3 := by
    rw [← hscale]
    calc 2048 * pi_sq * (a_K1 * c_K1 ^ 2) ^ 3
        = (2048 * pi_sq * c_K1 ^ 6) * a_K1 ^ 3 := by ring
      _ = 6561 * a_K1 ^ 3 := by rw [hc6]
  have hK1_cube : 6561 * (a_K1 * m_N) ^ 3 = 12 * pi_sq ^ 2 * m_pi ^ 6 := by
    have hc6_ne : c_K1 ^ 6 ≠ 0 := pow_ne_zero 6 hc_ne
    have hmul : c_K1 ^ 6 * (6561 * (a_K1 * m_N) ^ 3 - 12 * pi_sq ^ 2 * m_pi ^ 6) = 0 := by
      calc c_K1 ^ 6 * (6561 * (a_K1 * m_N) ^ 3 - 12 * pi_sq ^ 2 * m_pi ^ 6)
          = 6561 * ((a_K1 * c_K1 ^ 2) * m_N) ^ 3 -
              4 * pi_sq * (3 * pi_sq * m_pi ^ 6) * c_K1 ^ 6 := by ring
        _ = 6561 * (a_K2 * m_N) ^ 3 -
              2 * (2048 * pi_sq * c_K1 ^ 6) * (a_K2 * m_N) ^ 3 +
              (4096 * pi_sq * c_K1 ^ 6 - 4 * pi_sq * 512 * c_K1 ^ 6) * (a_K2 * m_N) ^ 3 := by
              rw [hscale, ← hK2_cube]; ring
        _ = (6561 - 2048 * pi_sq * c_K1 ^ 6) * (a_K2 * m_N) ^ 3 := by ring
        _ = 0 := by rw [hc6]; ring
    exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left hc6_ne)
  have h9_8 : (9 * a_K1) ^ 3 = (8 * a_fcc) ^ 3 := by
    have hm_ne : (9 : D) * m_N ^ 3 ≠ 0 :=
      mul_ne_zero (by exact_mod_cast (by decide : (9 : ℕ) ≠ 0)) (pow_ne_zero 3 hmN)
    have hmul : ((9 : D) * m_N ^ 3) * ((9 * a_K1) ^ 3 - (8 * a_fcc) ^ 3) = 0 := by
      calc ((9 : D) * m_N ^ 3) * ((9 * a_K1) ^ 3 - (8 * a_fcc) ^ 3)
          = 6561 * (a_K1 * m_N) ^ 3 - 12 * (384 * (a_fcc * m_N) ^ 3) := by ring
        _ = 0 := by rw [hK1_cube, hfcc]; ring
    exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left hm_ne)
  have h9_4 : 9 * a_fcc ^ 3 = 4 * pi_sq * a_K2 ^ 3 := by
    have hm_ne : (128 : D) * m_N ^ 3 * m_pi ^ 6 * pi_sq ≠ 0 :=
      mul_ne_zero
        (mul_ne_zero
          (mul_ne_zero (by exact_mod_cast (by decide : (128 : ℕ) ≠ 0)) (pow_ne_zero 3 hmN))
          (pow_ne_zero 6 hmpi))
        hpi_sq_ne
    have hmul : ((128 : D) * m_N ^ 3 * m_pi ^ 6 * pi_sq) *
        (9 * a_fcc ^ 3 - 4 * pi_sq * a_K2 ^ 3) = 0 := by
      calc ((128 : D) * m_N ^ 3 * m_pi ^ 6 * pi_sq) * (9 * a_fcc ^ 3 - 4 * pi_sq * a_K2 ^ 3)
          = 3 * (384 * (a_fcc * m_N) ^ 3) * m_pi ^ 6 * pi_sq -
              pi_sq ^ 2 * (512 * (a_K2 * m_N) ^ 3) * m_pi ^ 6 := by ring
        _ = 0 := by rw [hfcc, hK2_cube]; ring
    exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left hm_ne)
  exact ⟨hK2_cube, hc6, hK2_K1, hK1_cube, h9_8, h9_4⟩

/-- Over a strict linearly ordered domain, `(9 * a_K1)³ = (8 * a_fcc)³` forces `9 * a_K1 = 8 * a_fcc`. -/
theorem nine_mul_aK1_eq_eight_mul_afcc {D : Type*} [CommRing D] [LinearOrder D]
    [IsStrictOrderedRing D] {a_K1 a_fcc : D} (hcube : (9 * a_K1) ^ 3 = (8 * a_fcc) ^ 3) :
    9 * a_K1 = 8 * a_fcc := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have : (9 * a_K1) ^ 3 < (8 * a_fcc) ^ 3 :=
      Odd.strictMono_pow (by decide : Odd 3) hlt
    linarith
  · have : (8 * a_fcc) ^ 3 < (9 * a_K1) ^ 3 :=
      Odd.strictMono_pow (by decide : Odd 3) hgt
    linarith

/-- **Theorem 2b — `PauliLadderFermiSpacing` at `ε_F = 3 * a_K2` Equals Pion-Sphere Kinetic Asymmetry
on Even-Even Nuclides:**
Under `FermiSpacing R (3 * a_K2) spacing correction` over a `3`-torsion-free ring with `2` invertible,
`correction (2a) (2b) * A = a_K2 * (2a - 2b)²`. -/
theorem k2_fermiSpacing_even_even_identity {R : Type*} [CommRing R] [NoZeroDivisors R] [CharZero R]
    {a_K2 : R} {spacing : ℕ → R} {correction : ℕ → ℕ → R}
    (h2 : IsUnit (2 : R)) [h : FermiSpacing R (3 * a_K2) spacing correction]
    (a b : ℕ) (hA : 0 < a + b) :
    (A_val : R) → A_val = ((2 * a + 2 * b : ℕ) : R) →
    A_val * spacing (2 * a + 2 * b) = 8 * a_K2 ∧
    correction (2 * a) (2 * b) * A_val = a_K2 * ((2 * a : ℕ) - (2 * b : ℕ) : R) ^ 2 := by
  intro A_val hAval
  have h3_ne : (3 : R) ≠ 0 := by exact_mod_cast (by decide : (3 : ℕ) ≠ 0)
  have hsp3 := h.spacing_eq (2 * a + 2 * b) (by omega)
  have hsp : A_val * spacing (2 * a + 2 * b) = 8 * a_K2 := by
    have hmul : (3 : R) * (A_val * spacing (2 * a + 2 * b) - 8 * a_K2) = 0 := by
      rw [hAval]; linear_combination hsp3
    exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left h3_ne)
  have hasym3 := PauliLadderFermiSpacing.asymmetry_coefficient (R := R)
    (epsF := 3 * a_K2) (spacing := spacing) (correction := correction) (h := h) h2 a b hA
  have hcorr : correction (2 * a) (2 * b) * A_val =
      a_K2 * ((2 * a : ℕ) - (2 * b : ℕ) : R) ^ 2 := by
    have hmul : (3 : R) * (correction (2 * a) (2 * b) * A_val -
        a_K2 * ((2 * a : ℕ) - (2 * b : ℕ) : R) ^ 2) = 0 := by
      rw [hAval]; linear_combination hasym3
    exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left h3_ne)
  exact ⟨hsp, hcorr⟩

/-- **Theorem 2c — Cleared Parity Excess Identities of the Two-Species Pauli Ladder:**
Relative to the division-free symmetric reference `2 * d * A * (A - 4)`, multiplying the two-species
ladder sum `E(N) + E(Z)` by `8` isolates `(N - Z)²` plus exact mean-field odd-even steps `0`
(even-even), `+2 d` (`+d/4` on odd-`A`), and `+4 d` (`+d/2` on odd-odd). -/
theorem pauliLadder_parity_excess_identities {R : Type*} [CommRing R] (d : R) (a b : ℕ) :
    let ref8 := fun A : R => (d * A * (A - 4))
    8 * (ladderEnergy d (2 * a) + ladderEnergy d (2 * b)) -
        ref8 (((2 * a + 2 * b : ℕ) : R)) =
      d * (((2 * a : ℕ) : R) - ((2 * b : ℕ) : R)) ^ 2 ∧
    8 * (ladderEnergy d (2 * a + 1) + ladderEnergy d (2 * b)) -
        ref8 (((2 * a + 1 + 2 * b : ℕ) : R)) =
      d * (((2 * a + 1 : ℕ) : R) - ((2 * b : ℕ) : R)) ^ 2 + 2 * d ∧
    8 * (ladderEnergy d (2 * a + 1) + ladderEnergy d (2 * b + 1)) -
        ref8 (((2 * a + 1 + (2 * b + 1) : ℕ) : R)) =
      d * (((2 * a + 1 : ℕ) : R) - ((2 * b + 1 : ℕ) : R)) ^ 2 + 4 * d := by
  dsimp only
  have he_a : ladderEnergy d (2 * a) = ladderEven d (a : R) := ladderEnergy_two_mul d a
  have he_b : ladderEnergy d (2 * b) = ladderEven d (b : R) := ladderEnergy_two_mul d b
  have ho_a : ladderEnergy d (2 * a + 1) = ladderOdd d (a : R) := by
    unfold ladderEnergy
    have h1 : (2 * a + 1) % 2 = 1 := by omega
    have h2 : (2 * a + 1) / 2 = a := by omega
    rw [if_neg (by omega), h2]
  have ho_b : ladderEnergy d (2 * b + 1) = ladderOdd d (b : R) := by
    unfold ladderEnergy
    have h2 : (2 * b + 1) / 2 = b := by omega
    rw [if_neg (by omega), h2]
  refine ⟨?_, ?_, ?_⟩
  · rw [he_a, he_b]; unfold ladderEven; push_cast; ring
  · rw [ho_a, he_b]; unfold ladderOdd ladderEven; push_cast; ring
  · rw [ho_a, ho_b]; unfold ladderOdd; push_cast; ring

/-- **Theorem 2d — Exact Isobaric Cancellation of `A`-Only Octahedral Cell Energies in `Q_{β⁻}`:**
Any `A`-dependent octahedral cell term `E_oct(Z + N)` (`OctahedralCellTerm`) cancels identically in
every self-consistent isobaric `β⁻` difference `(Z, N + 1) → (Z + 1, N)`. -/
theorem octahedralCell_cancels_in_isobaric_qbeta {R : Type*} [CommRing R]
    (B_base : ℕ → ℕ → R) (E_oct : ℕ → R) (Q_n : R) (Z N : ℕ) :
    let B_full := fun z n : ℕ => B_base z n + E_oct (z + n)
    Q_n + B_full (Z + 1) N - B_full Z (N + 1) =
      Q_n + B_base (Z + 1) N - B_base Z (N + 1) := by
  dsimp only
  have hA : (Z + 1) + N = Z + (N + 1) := by omega
  rw [hA]
  ring

/-- **Conditional Hypothesis Carrier (`0` instances): `TF-CG` Half-Twist Dihedral Framing & `K2`
Pion-Sphere Pauli-Ladder Unification (`conj:tfcg-half-twist-k2-pion-sphere-unification`).**
Packages the two open physical readings evaluated in
`computations/probes/tf_cg_half_twist_k2_ladder_unification_probe.py`:
1. Each present tetrahedral or octahedral `3`-cell around an edge link `Lk(e)` in `K_3D(A)`
   contributes one negative spin-`1/2` ribbon half-twist `q_half_inv` to the lone-edge Markov share
   `z_D` (`edgeShare k = tfcgShare z_D q_half_inv k` for `0 ≤ k ≤ 4`);
2. The two-species nuclear Pauli ladder (`FermiSpacing`) reads the common `K2` pion-Compton sphere
   Fermi energy `epsF = 3 * a_K2` (`3 * A * d_A = 24 * a_K2`, `r_0 = λ̄_π`). -/
class HalfTwistDihedralPionSphereUnificationClass (R : Type*) [CommRing R]
    (D : HalfTwistRibbonDatum R) (edgeShare : ℕ → R)
    (a_K2 : R) (spacing : ℕ → R) (correction : ℕ → ℕ → R) : Prop where
  edge_share_eq_tfcg : ∀ k : ℕ, k ≤ 4 → edgeShare k = tfcgShare D.z_D D.q_half_inv k
  fermi_spacing_k2 : FermiSpacing R (3 * a_K2) spacing correction

/-! ## §3. Master Stage-`T2` Pre-Fibre Packaging Theorem -/

/-- Master pre-fibre `T2` theorem packaging:
(1) the `[2]_q` and `q² + 1` cleared `TF-CG` half-twist identities, closed-link `[2]_q s_4 = 1`
    with mirror square, and classical `q_half = 1` collapse;
(2) the five-class dihedral boundary excess over `k = t_e + o_e ∈ {0, 1, 2, 3, 4}`;
(3) the three-scale `K2` pion-sphere / `K1` `(3/2)λ̄_π`-FCC / `λ̄_π`-grid FCC kinetic unification;
(4) the two-species Pauli-ladder cleared parity excess (`0`, `+2d`, `+4d`), even-even `FermiSpacing`
    reduction to `a_K2 * (N - Z)²`, and exact isobaric `Q_{β⁻}` octahedral-cell cancellation. -/
theorem halfTwist_dihedral_framing_and_pionSphere_ladder_package
    {R : Type*} [CommRing R] (D : HalfTwistRibbonDatum R)
    {S : Type*} [CommRing S] [IsDomain S] [CharZero S] :
    ((∀ k : ℕ, k ≤ 4 → D.two_q * tfcgShare D.z_D D.q_half_inv k = D.q_half ^ (4 - k)) ∧
      (∀ k : ℕ, k ≤ 6 → (D.q ^ 2 + 1) * tfcgShare D.z_D D.q_half_inv k = D.q_half ^ (6 - k)) ∧
      (D.two_q * tfcgShare D.z_D D.q_half_inv 4 = 1 ∧
        (D.two_q * tfcgShare D.z_D D.q_half_inv 4) ^ 2 =
          (D.two_q * D.z_D) * (D.two_q * D.z_bar)) ∧
      (D.q_half = 1 → ∀ k : ℕ, 2 * tfcgShare D.z_D D.q_half_inv k = 1)) ∧
    (∀ W0 W1 W2 W3 W4 : R,
      D.two_q * (tfcgShare D.z_D D.q_half_inv 0 * W0 + tfcgShare D.z_D D.q_half_inv 1 * W1 +
        tfcgShare D.z_D D.q_half_inv 2 * W2 + tfcgShare D.z_D D.q_half_inv 3 * W3 +
        tfcgShare D.z_D D.q_half_inv 4 * W4) - (W0 + W1 + W2 + W3 + W4) =
      (D.q_half ^ 4 - 1) * W0 + (D.q_half ^ 3 - 1) * W1 +
      (D.q_half ^ 2 - 1) * W2 + (D.q_half - 1) * W3) ∧
    (∀ (m_N m_pi pi_val pi_sq s_two u_s eps_K2 a_K2 c_K1 a_K1 a_fcc : S),
      m_N ≠ 0 → m_pi ≠ 0 → pi_sq ≠ 0 → c_K1 ≠ 0 →
      pi_val ^ 2 = pi_sq → s_two ^ 2 = 2 →
      8 * u_s ^ 3 = 9 * pi_val →
      2 * m_N * eps_K2 = (u_s * m_pi) ^ 2 →
      3 * a_K2 = eps_K2 →
      32 * pi_val * s_two * c_K1 ^ 3 = 81 →
      a_K1 * c_K1 ^ 2 = a_K2 →
      384 * (a_fcc * m_N) ^ 3 = pi_sq ^ 2 * m_pi ^ 6 →
      512 * (a_K2 * m_N) ^ 3 = 3 * pi_sq * m_pi ^ 6 ∧
      2048 * pi_sq * c_K1 ^ 6 = 6561 ∧
      2048 * pi_sq * a_K2 ^ 3 = 6561 * a_K1 ^ 3 ∧
      6561 * (a_K1 * m_N) ^ 3 = 12 * pi_sq ^ 2 * m_pi ^ 6 ∧
      (9 * a_K1) ^ 3 = (8 * a_fcc) ^ 3 ∧
      9 * a_fcc ^ 3 = 4 * pi_sq * a_K2 ^ 3) ∧
    ((∀ (d : R) (a b : ℕ),
        let ref8 := fun A : R => d * A * (A - 4)
        8 * (ladderEnergy d (2 * a) + ladderEnergy d (2 * b)) -
            ref8 (((2 * a + 2 * b : ℕ) : R)) =
          d * (((2 * a : ℕ) : R) - ((2 * b : ℕ) : R)) ^ 2 ∧
        8 * (ladderEnergy d (2 * a + 1) + ladderEnergy d (2 * b)) -
            ref8 (((2 * a + 1 + 2 * b : ℕ) : R)) =
          d * (((2 * a + 1 : ℕ) : R) - ((2 * b : ℕ) : R)) ^ 2 + 2 * d ∧
        8 * (ladderEnergy d (2 * a + 1) + ladderEnergy d (2 * b + 1)) -
            ref8 (((2 * a + 1 + (2 * b + 1) : ℕ) : R)) =
          d * (((2 * a + 1 : ℕ) : R) - ((2 * b + 1 : ℕ) : R)) ^ 2 + 4 * d) ∧
      (∀ (a_K2 : S) (spacing : ℕ → S) (correction : ℕ → ℕ → S),
        IsUnit (2 : S) →
        [FermiSpacing S (3 * a_K2) spacing correction] →
        ∀ (a b : ℕ), 0 < a + b →
        ∀ (A_val : S), A_val = ((2 * a + 2 * b : ℕ) : S) →
        A_val * spacing (2 * a + 2 * b) = 8 * a_K2 ∧
        correction (2 * a) (2 * b) * A_val =
          a_K2 * ((2 * a : ℕ) - (2 * b : ℕ) : S) ^ 2) ∧
      (∀ (B_base : ℕ → ℕ → R) (E_oct : ℕ → R) (Q_n : R) (Z N : ℕ),
        let B_full := fun z n : ℕ => B_base z n + E_oct (z + n)
        Q_n + B_full (Z + 1) N - B_full Z (N + 1) =
          Q_n + B_base (Z + 1) N - B_base Z (N + 1))) := by
  have hfive := tfcg_five_dihedral_classes_explicit D
  refine ⟨⟨fun k hk => tfcg_cleared_two_q D hk,
      fun k hk => (tfcg_cleared_poly_denom D hk).1,
      ⟨hfive.2.2.2.2.2.1, hfive.2.2.2.2.2.2⟩,
      fun h1 k => (tfcg_classical_limit_at_q_half_one D h1 k).2.2⟩,
    fun W0 W1 W2 W3 W4 => tfcg_five_class_boundary_excess D W0 W1 W2 W3 W4,
    fun m_N m_pi pi_val pi_sq s_two u_s eps_K2 a_K2 c_K1 a_K1 a_fcc
        hmN hmpi hpi_sq_ne hc_ne hpi hs2 hus heps haK2 hcK1 hscale hfcc =>
      k2_k1_fccGrid_three_scale_unification m_N m_pi pi_val pi_sq s_two u_s eps_K2 a_K2
        c_K1 a_K1 a_fcc hmN hmpi hpi_sq_ne hc_ne hpi hs2 hus heps haK2 hcK1 hscale hfcc,
    ⟨fun d a b => pauliLadder_parity_excess_identities d a b,
      fun a_K2 spacing correction h2 _ a b hA A_val hAval =>
        k2_fermiSpacing_even_even_identity (a_K2 := a_K2) (spacing := spacing)
          (correction := correction) h2 a b hA A_val hAval,
      fun B_base E_oct Q_n Z N => octahedralCell_cancels_in_isobaric_qbeta B_base E_oct Q_n Z N⟩⟩

end QOU.Nuclear.HalfTwistDihedralFramingAndPionSphereLadder
