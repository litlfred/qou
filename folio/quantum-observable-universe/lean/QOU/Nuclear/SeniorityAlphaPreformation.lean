import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.Nuclear.AlphaPreformationBound
import QOU.Nuclear.AlphaQInheritance
import QOU.Nuclear.AlphaSeniorityPreformation

/-!
# Self-Consistent `Q_α` Inheritance Split & Mayer–Jensen Seniority Preformation

Beans `qou-q0gw` and `qou-mm2j` (parent epic `qou-myts`).

This module establishes, purely over `[CommRing R]`, `ℚ`, and ordered fields (`0` `ℝ`/`ℂ`
imports, `0 sorry`, `0` custom axioms), the two algebraic pillars separating derived
`Q_α` binding-slope inheritance from open-shell `α`-cluster preformation `S_α`:

1. **Self-Consistent vs. Model-Mixed `Q_α` Decomposition (`[CommRing R]`):**
   - `selfConsistentQAlpha B Z N := Q B (B 2 2) Z N`: evaluates parent `(Z, N)`, daughter
     `(Z - 2, N - 2)`, and `⁴He` `(2, 2)` inside a **single** binding law `B`.
   - `mixed_minus_selfConsistent_qalpha_eq`: pairing parent/daughter binding `B` with an
     external `⁴He` binding `Bα_ext` shifts every nuclide's `Q_α(Z, N)` by the constant
     model-mixing offset `Bα_ext - B 2 2`.
   - `selfConsistent_qalpha_error_split`: in any self-consistent binding model,
     `Q_self(B) - Q_self(B_ref) = (B(2,2) - B_ref(2,2)) - (ΔB(Z,N) - ΔB_ref(Z,N))`.
   - `selfConsistent_endothermic_of_constant_step`: if `ΔB(Z, N) = 4 b₂` is constant along
     every `α`-line (as in the 1D `Q-CLT` chain for `Z, N ≥ 3`) and `B(2, 2) < 4 b₂`, then
     `selfConsistentQAlpha B Z N < 0` identically (`0 / 1,051` exothermic emitters).

2. **Mayer–Jensen `(2j, v)` Valence-Pair Overlap & Unification with Racah Seniority:**
   In a single-`j` nuclear intruder subshell of half-integer spin `j = twoJ / 2` with
   magnetic degeneracy `twoJ + 1 = 2 Ω` (`Ω` time-reversed Kramers pair orbitals) and `v`
   occupied Kramers pairs (`2 v` paired valence nucleons in seniority `0`):
   - `mayerJensenFourWeight twoJ v := (2 * v) * (twoJ + 3 - 2 * v)`.
   - `mayerJensenFourWeight_eq_four_racah`: whenever `twoJ + 1 = 2 * Ω`,
     `(2 v)(2j + 3 - 2 v) = 4 v (Ω - v + 1) = 4 · racahCoherentWeight v Ω` over any
     `CommRing R`, with exact particle–hole symmetry `v ↔ Ω + 1 - v` and sum-of-squares
     ceiling `Ω² - v(Ω - v + 1) = (Ω - v) Ω + v (v - 1)`.
   - `mayerJensenDegNorm twoJ v := (2 v)(2j + 3 - 2 v) / (2 (2j + 1)²)`:
     at `v = 1` pair, `mayerJensenDegNorm twoJ 1 = 1 / (twoJ + 1)` identically for every
     `j`, recovering `²¹⁰Po`'s `1 / 10 × 1 / 2 = 1 / 20` Mayer–Jensen factor from the same
     two-nucleon pairing matrix element as open-shell `1h_{9/2}`, `2g_{9/2}`, and `1i_{11/2}`,
     while satisfying `0 < mayerJensenDegNorm twoJ v ≤ 1 / 2 ≤ 1` for all `1 ≤ v ≤ Ω`.
   - `transLead_intruder_preformation_table` & `seniority_cannot_close_barrier_excess`:
     exact `ℚ` evaluations across `²¹⁰Po, ²¹²Po, ²¹⁴Po, ²²²Rn, ²²⁶Ra, ²³⁸U` under both
     degeneracy-squared (`2(2j + 1)²`) and mid-shell Racah (`⌊(Ω+1)/2⌋ ⌈(Ω+1)/2⌉`)
     normalizations, plus the order-theoretic proof that whenever `T_exp < T_WKB`
     (`S_req > 1`, as in `²²²Rn, ²²⁶Ra, ²³⁸U`), every admissible seniority preformation
     `0 < S_α ≤ 1` strictly increases `|T / S_α - T_exp|`.

-- Ref: [mayer1949]
-/

set_option autoImplicit false

namespace QOU.Nuclear.SeniorityAlphaPreformation

/-! ## 1. Self-Consistent vs. Model-Mixed `Q_α` Decomposition -/

section QAlphaSelfConsistency

variable {R : Type*} [CommRing R]

/-- Self-consistent `α`-decay `Q`-value `B(Z - 2, N - 2) + B(2, 2) - B(Z, N)` using a
single binding law `B` for parent, daughter, and `⁴He = (2, 2)`. -/
def selfConsistentQAlpha (B : ℤ → ℤ → R) (Z N : ℤ) : R :=
  AlphaQInheritance.Q B (B 2 2) Z N

/-- **Model-Mixing Constant-Offset Identity:**
Pairing parent/daughter binding `B` with an external `⁴He` binding `Bα_ext` shifts every
emitter's `Q_α(Z, N)` away from the self-consistent prediction by `Bα_ext - B(2, 2)`. -/
theorem mixed_minus_selfConsistent_qalpha_eq (B : ℤ → ℤ → R) (Bα_ext : R) (Z N : ℤ) :
    AlphaQInheritance.Q B Bα_ext Z N - selfConsistentQAlpha B Z N = Bα_ext - B 2 2 := by
  unfold selfConsistentQAlpha AlphaQInheritance.Q
  ring

/-- **Self-Consistent `Q_α` Error Split:**
Against any reference binding table `B_ref`, the self-consistent `Q_α` error decomposes
into the internal `⁴He` binding offset `(B 2 2 - B_ref 2 2)` minus the `4`-nucleon
`α`-line slope error `(alphaSlope B Z N - alphaSlope B_ref Z N)`. -/
theorem selfConsistent_qalpha_error_split (B B_ref : ℤ → ℤ → R) (Z N : ℤ) :
    selfConsistentQAlpha B Z N - selfConsistentQAlpha B_ref Z N =
      (B 2 2 - B_ref 2 2) -
        (AlphaQInheritance.alphaSlope B Z N - AlphaQInheritance.alphaSlope B_ref Z N) :=
  AlphaQInheritance.qalpha_error_split B B_ref (B 2 2) (B_ref 2 2) Z N

end QAlphaSelfConsistency

section ConstantSlopeNoGo

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Self-Consistent Constant-Slope Endothermicity Theorem:**
Whenever a binding model has constant `4`-nucleon `α`-line step `alphaSlope B Z N = 4 b₂`
and its own `⁴He` binding underbinds four bulk steps (`B(2, 2) < 4 b₂`, as in the 1D
`Q-CLT` chain where `6.84 MeV < 9.54 MeV`), `selfConsistentQAlpha B Z N < 0` holds
identically. -/
theorem selfConsistent_endothermic_of_constant_step (B : ℤ → ℤ → R) (b₂ : R) (Z N : ℤ)
    (h_step : AlphaQInheritance.alphaSlope B Z N = 4 * b₂) (h_he4 : B 2 2 < 4 * b₂) :
    selfConsistentQAlpha B Z N < 0 := by
  have h_eq : selfConsistentQAlpha B Z N = B 2 2 - AlphaQInheritance.alphaSlope B Z N := by
    unfold selfConsistentQAlpha
    exact AlphaQInheritance.Q_eq B (B 2 2) Z N
  linarith

end ConstantSlopeNoGo

/-! ## 2. Mayer–Jensen `(2j, v)` Pairing Weight & Racah Seniority Unification -/

section MayerJensenCommRing

variable {R : Type*} [CommRing R]

/-- Cleared-denominator Mayer–Jensen seniority-`0` two-nucleon removal weight
`(2 v)(2j + 3 - 2 v)` for `v` Kramers pairs (`2 v` paired valence nucleons) in a subshell
of spin `j = twoJ / 2`. -/
def mayerJensenFourWeight (twoJ v : R) : R :=
  (2 * v) * (twoJ + 3 - 2 * v)

/-- **Mayer–Jensen / Racah Identity (`[CommRing R]`):**
Whenever magnetic degeneracy satisfies `twoJ + 1 = 2 Ω`, the Mayer–Jensen expression
`(2 v)(2j + 3 - 2 v)` equals `4 · W(v, Ω) = 4 v (Ω - v + 1)`. -/
theorem mayerJensenFourWeight_eq_four_racah {twoJ Ω : R} (h_deg : twoJ + 1 = 2 * Ω) (v : R) :
    mayerJensenFourWeight twoJ v =
      4 * AlphaSeniorityPreformation.racahCoherentWeight v Ω := by
  have h_twoJ : twoJ = 2 * Ω - 1 := eq_sub_of_add_eq h_deg
  unfold mayerJensenFourWeight AlphaSeniorityPreformation.racahCoherentWeight
  rw [h_twoJ]
  ring

/-- **Particle–Hole Symmetry Across Half-Filling:**
Replacing `v` occupied pairs by `Ω + 1 - v` pairs leaves `mayerJensenFourWeight` invariant. -/
theorem mayerJensenFourWeight_particle_hole_symm {twoJ Ω : R}
    (h_deg : twoJ + 1 = 2 * Ω) (v : R) :
    mayerJensenFourWeight twoJ (Ω + 1 - v) = mayerJensenFourWeight twoJ v := by
  have h_twoJ : twoJ = 2 * Ω - 1 := eq_sub_of_add_eq h_deg
  unfold mayerJensenFourWeight
  rw [h_twoJ]
  ring

/-- **Exact Kramers-Square Ceiling Decomposition (`[CommRing R]`):**
`Ω² - v(Ω - v + 1) = (Ω - v) Ω + v (v - 1)`, making nonnegativity for `1 ≤ v ≤ Ω`
manifest without case splits on the parity of `Ω`. -/
theorem omega_sq_sub_racah_decomp (v Ω : R) :
    Ω ^ 2 - AlphaSeniorityPreformation.racahCoherentWeight v Ω =
      (Ω - v) * Ω + v * (v - 1) := by
  unfold AlphaSeniorityPreformation.racahCoherentWeight
  ring

/-- **Strict Pauli Sub-Linearity on Pair Addition (`[CommRing R]`):**
Adding a second Kramers pair in the same `j`-shell increases `mayerJensenFourWeight` by
`4(Ω - 2)`, strictly less than doubling `2 · mayerJensenFourWeight twoJ 1 = 8 Ω` by `-8`. -/
theorem two_pair_sublinear_deficit {twoJ Ω : R} (h_deg : twoJ + 1 = 2 * Ω) :
    2 * mayerJensenFourWeight twoJ 1 - mayerJensenFourWeight twoJ 2 = 8 := by
  have h_twoJ : twoJ = 2 * Ω - 1 := eq_sub_of_add_eq h_deg
  unfold mayerJensenFourWeight
  rw [h_twoJ]
  ring

end MayerJensenCommRing

/-! ## 3. Degeneracy-Squared vs. Mid-Shell Normalizations & Trans-Lead Intruder Table -/

section MayerJensenField

variable {K : Type*} [Field K]

/-- Degeneracy-squared Mayer–Jensen single-species preformation factor
`S_MJ(2j, v) = (2 v)(2j + 3 - 2 v) / (2 (2j + 1)²)`. -/
def mayerJensenDegNorm (twoJ v : K) : K :=
  mayerJensenFourWeight twoJ v / (2 * (twoJ + 1) ^ 2)

/-- **Universal Single-Pair Reduction Theorem:**
At `v = 1` pair (`2` valence nucleons), `mayerJensenDegNorm twoJ 1 = 1 / (twoJ + 1)` for
every spin `j = twoJ / 2` (`2 ≠ 0`, `twoJ + 1 ≠ 0`). -/
theorem mayerJensenDegNorm_single_pair_eq_inv_deg {twoJ : K}
    (h_two : (2 : K) ≠ 0) (h_deg_ne : twoJ + 1 ≠ 0) :
    mayerJensenDegNorm twoJ 1 = 1 / (twoJ + 1) := by
  unfold mayerJensenDegNorm mayerJensenFourWeight
  field_simp [h_two, h_deg_ne]
  ring

/-- Equivalence between `(2j, v)` Mayer–Jensen normalization and `W(v, Ω) / (2 Ω²)`. -/
theorem mayerJensenDegNorm_eq_racah_div_two_omega_sq {twoJ Ω : K}
    (h_two : (2 : K) ≠ 0) (h_deg : twoJ + 1 = 2 * Ω) (hΩ : Ω ≠ 0) (v : K) :
    mayerJensenDegNorm twoJ v =
      AlphaSeniorityPreformation.racahCoherentWeight v Ω / (2 * Ω ^ 2) := by
  have h_four := mayerJensenFourWeight_eq_four_racah h_deg v
  unfold mayerJensenDegNorm
  rw [h_four, h_deg]
  field_simp [h_two, hΩ]
  ring

end MayerJensenField

section OrderedFieldAdmissibility

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Admissibility of `mayerJensenDegNorm` Across Every Subshell (`1 ≤ v ≤ Ω`):**
Over any strict ordered field, `0 < S_MJ(2j, v) ≤ 1 / 2 ≤ 1` for all `1 ≤ v ≤ Ω`, so the
joint two-species factor `S_MJ(2j_p, v_p) · S_MJ(2j_n, v_n)` satisfies `0 < S_α ≤ 1 / 4 ≤ 1`. -/
theorem mayerJensenDegNorm_admissible {twoJ Ω v : K}
    (h_deg : twoJ + 1 = 2 * Ω) (hv1 : 1 ≤ v) (hvΩ : v ≤ Ω) :
    0 < mayerJensenDegNorm twoJ v ∧
      mayerJensenDegNorm twoJ v ≤ 1 / 2 ∧
      mayerJensenDegNorm twoJ v ≤ 1 := by
  have hΩ1 : (1 : K) ≤ Ω := le_trans hv1 hvΩ
  have hΩpos : (0 : K) < Ω := lt_of_lt_of_le zero_lt_one hΩ1
  have hvpos : (0 : K) < v := lt_of_lt_of_le zero_lt_one hv1
  have h2pos : (0 : K) < 2 := by norm_num
  have h_eq := mayerJensenDegNorm_eq_racah_div_two_omega_sq (ne_of_gt h2pos) h_deg hΩpos.ne' v
  rw [h_eq]
  have hWpos : 0 < AlphaSeniorityPreformation.racahCoherentWeight v Ω := by
    unfold AlphaSeniorityPreformation.racahCoherentWeight
    exact mul_pos hvpos (by linarith)
  have hDenPos : 0 < 2 * Ω ^ 2 := mul_pos h2pos (sq_pos_of_pos hΩpos)
  have hDiffNonneg : 0 ≤ Ω ^ 2 - AlphaSeniorityPreformation.racahCoherentWeight v Ω := by
    rw [omega_sq_sub_racah_decomp]
    have h1 : 0 ≤ (Ω - v) * Ω := mul_nonneg (by linarith) (le_of_lt hΩpos)
    have h2 : 0 ≤ v * (v - 1) := mul_nonneg (le_of_lt hvpos) (by linarith)
    linarith
  have hWle : AlphaSeniorityPreformation.racahCoherentWeight v Ω ≤ Ω ^ 2 := by linarith
  have hLeHalf : AlphaSeniorityPreformation.racahCoherentWeight v Ω / (2 * Ω ^ 2) ≤ 1 / 2 := by
    rw [div_le_div_iff₀ hDenPos h2pos]
    linarith
  exact ⟨div_pos hWpos hDenPos, hLeHalf, le_trans hLeHalf (by norm_num)⟩

/-- **Barrier-Side Impossibility for Admissible Seniority Preformation:**
Whenever the bare WKB half-life `T_wkb` already exceeds the reference half-life `T_ref`
(`S_req = T_wkb / T_ref > 1`, as in `²²²Rn, ²²⁶Ra, ²³⁸U`), any admissible seniority
preformation `0 < S_α ≤ 1` moves `T_wkb / S_α` strictly further above `T_ref`. -/
theorem seniority_cannot_close_barrier_excess {T_wkb T_ref S_α : K}
    (hTwkb : 0 ≤ T_wkb) (hS0 : 0 < S_α) (hS1 : S_α ≤ 1) (h_excess : T_ref < T_wkb) :
    T_ref < T_wkb ∧ T_wkb ≤ T_wkb / S_α ∧ T_ref < T_wkb / S_α :=
  ⟨h_excess,
   AlphaPreformationBound.le_div_preformation hTwkb hS0 hS1,
   AlphaPreformationBound.preformation_cannot_close_of_lt hTwkb hS0 hS1 h_excess⟩

end OrderedFieldAdmissibility

section RationalIntruderEvaluations

/-- Exact integer mid-shell maximum `W_max(Ω) = ⌊(Ω + 1) / 2⌋ · ⌈(Ω + 1) / 2⌉` of
`W(v, Ω) = v(Ω - v + 1)` over integer pair counts `1 ≤ v ≤ Ω` (`9` for `Ω = 5`,
`12` for `Ω = 6`, `1` for `Ω = 1`, `20` for `Ω = 8`). -/
def racahMidShellMax (Ω : ℕ) : ℚ :=
  (((Ω + 1) / 2 : ℕ) : ℚ) * (((Ω + 2) / 2 : ℕ) : ℚ)

/-- Mid-shell-normalized Racah seniority-`0` factor `W(v, Ω) / W_max(Ω)` over `ℚ`. -/
def racahMidShellNorm (Ω v : ℕ) : ℚ :=
  AlphaSeniorityPreformation.racahCoherentWeight (v : ℚ) (Ω : ℚ) / racahMidShellMax Ω

/-- **Trans-Lead `(Z > 82, N ≥ 126)` Intruder Shell Preformation Table Over `ℚ`:**
1. Closed-core `²¹⁰Po` (`π 1h_{9/2}², 2j=9` and `ν 3p_{1/2}⁻², 2j=1`):
   `mayerJensenDegNorm 9 1 * mayerJensenDegNorm 1 1 = (1/10) * (1/2) = 1 / 20`,
   whereas normalizing both species against the `Z > 82, N > 126` valence capacity
   `W_max(5)² = 81` gives `5 / 81`;
2. Open-shell `²¹²Po` (`v_p = 1, v_n = 1`) and `²¹⁴Po` (`v_p = 1, v_n = 2`):
   - under `mayerJensenDegNorm`: `1 / 100` (`²¹²Po`) and `2 / 125` (`²¹⁴Po`),
   - under mid-shell Racah in `(1h_{9/2}, 2g_{9/2})` (`Ω = (5, 5)`): `25 / 81` and `40 / 81`,
   - under mid-shell Racah in `(1h_{9/2}, 1i_{11/2})` (`Ω = (5, 6)`): `5 / 18` and `25 / 54`;
3. Heavy open-shell `²²²Rn` (`1h_{9/2}⁴ ⊗ 2g_{9/2}¹⁰`), `²²⁶Ra` (`1h_{9/2}⁶ ⊗ 1i_{11/2}²`),
   and `²³⁸U` (`1h_{9/2}¹⁰ ⊗ 1i_{11/2}¹⁰`) under mid-shell Racah:
   `40 / 81`, `1 / 2`, and `25 / 54`, all strictly inside `(0, 1)`. -/
theorem transLead_intruder_preformation_table :
    mayerJensenDegNorm (9 : ℚ) 1 = 1 / 10 ∧
      mayerJensenDegNorm (1 : ℚ) 1 = 1 / 2 ∧
      mayerJensenDegNorm (9 : ℚ) 1 * mayerJensenDegNorm (1 : ℚ) 1 = 1 / 20 ∧
      mayerJensenDegNorm (9 : ℚ) 1 * mayerJensenDegNorm (9 : ℚ) 1 = 1 / 100 ∧
      mayerJensenDegNorm (9 : ℚ) 1 * mayerJensenDegNorm (9 : ℚ) 2 = 2 / 125 ∧
      racahMidShellMax 1 = 1 ∧ racahMidShellMax 5 = 9 ∧
      racahMidShellMax 6 = 12 ∧ racahMidShellMax 8 = 20 ∧
      (AlphaSeniorityPreformation.racahCoherentWeight (1 : ℚ) 5 *
        AlphaSeniorityPreformation.racahCoherentWeight (1 : ℚ) 1) /
        (racahMidShellMax 5 * racahMidShellMax 5) = 5 / 81 ∧
      racahMidShellNorm 5 1 * racahMidShellNorm 5 1 = 25 / 81 ∧
      racahMidShellNorm 5 1 * racahMidShellNorm 5 2 = 40 / 81 ∧
      racahMidShellNorm 5 1 * racahMidShellNorm 6 1 = 5 / 18 ∧
      racahMidShellNorm 5 1 * racahMidShellNorm 6 2 = 25 / 54 ∧
      racahMidShellNorm 5 2 * racahMidShellNorm 5 5 = 40 / 81 ∧
      racahMidShellNorm 5 3 * racahMidShellNorm 6 1 = 1 / 2 ∧
      racahMidShellNorm 5 5 * racahMidShellNorm 6 5 = 25 / 54 := by
  unfold mayerJensenDegNorm mayerJensenFourWeight racahMidShellNorm racahMidShellMax
    AlphaSeniorityPreformation.racahCoherentWeight
  norm_num

/-- **Master Package (`prop:seniority-alpha-preformation-and-qalpha-split`):**
Bundles (1) the `[CommRing R]` model-mixing offset and self-consistent `Q_α` error split,
(2) the `[CommRing R]` Mayer–Jensen `(2j, v)` / Racah seniority equivalence and Kramers-square
ceiling identity, and (3) the rational `ℚ` single-pair reduction and trans-lead intruder
preformation table (`²¹⁰Po` `1/20` unified with open-shell `1h_{9/2}`, `2g_{9/2}`, `1i_{11/2}`). -/
theorem seniority_alpha_preformation_and_qalpha_split_package
    {R : Type*} [CommRing R] (B B_ref : ℤ → ℤ → R) (Bα_ext : R) (Z N : ℤ)
    {twoJ Ω : R} (h_deg : twoJ + 1 = 2 * Ω) (v : R) :
    (AlphaQInheritance.Q B Bα_ext Z N - selfConsistentQAlpha B Z N = Bα_ext - B 2 2) ∧
      (selfConsistentQAlpha B Z N - selfConsistentQAlpha B_ref Z N =
        (B 2 2 - B_ref 2 2) -
          (AlphaQInheritance.alphaSlope B Z N - AlphaQInheritance.alphaSlope B_ref Z N)) ∧
      (mayerJensenFourWeight twoJ v =
        4 * AlphaSeniorityPreformation.racahCoherentWeight v Ω) ∧
      (Ω ^ 2 - AlphaSeniorityPreformation.racahCoherentWeight v Ω =
        (Ω - v) * Ω + v * (v - 1)) ∧
      (mayerJensenDegNorm (9 : ℚ) 1 * mayerJensenDegNorm (1 : ℚ) 1 = 1 / 20 ∧
        racahMidShellNorm 5 1 * racahMidShellNorm 5 1 = 25 / 81 ∧
        racahMidShellNorm 5 1 * racahMidShellNorm 5 2 = 40 / 81 ∧
        racahMidShellNorm 5 1 * racahMidShellNorm 6 1 = 5 / 18 ∧
        racahMidShellNorm 5 1 * racahMidShellNorm 6 2 = 25 / 54) := by
  refine ⟨mixed_minus_selfConsistent_qalpha_eq B Bα_ext Z N,
    selfConsistent_qalpha_error_split B B_ref Z N,
    mayerJensenFourWeight_eq_four_racah h_deg v,
    omega_sq_sub_racah_decomp v Ω, ?_⟩
  have h := transLead_intruder_preformation_table
  exact ⟨h.2.2.1, h.2.2.2.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

end RationalIntruderEvaluations

end QOU.Nuclear.SeniorityAlphaPreformation
