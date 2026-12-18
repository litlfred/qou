/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Prod
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.Nuclear.ReebTensorSpinOrbitReading

set_option autoImplicit false

/-!
# N-Table Wave 4C (`N43`): `D₃` `K₄`-Centroid `mod 8` Pocket & `N48` HCP Exclusion, Bell–Skyrme `O_h` / Hartree Yukawa Reduction, & `2 × 2` Pauli–Dirac Reeb Doubling

Pure ring-first (`[CommRing R]`, `[IsStrictOrderedRing R]`, non-commutative `[Ring A]`, `ℤ`, and
`ℕ`; `0` unproved goals, `0` custom axioms, `0` `ℝ`/`ℂ` or analytic continuum imports, `0`
`[Field]` binders, `0` coordinate-array or module-category imports, `0` classical choice tactics,
`0` empirical literals, under `(Cal_e, Cal_q, Cal_pi)`) formalization of Wave-4C `N43`
(`Closes #15395`), valid across locally varying spacetime patches `q(x) > 1` (where `q_0` denotes
solely our local ambient solar/galactic patch benchmark):

1. **Section 1 (Option 1 — `D₃` `K₄`-Centroid `mod 8` Shell Quantization, `12`-Site `C_{2v}`
   `⁵He` Pocket, `N48` HCP Non-Existence `3x = 4`, & Galilean `A`-Body Recoil):**
   - Proves for every `v ∈ ℤ³` that `k4OddSq v = (2x - 1)² + (2y - 1)² + (2z - 1)²` (`= 8 ‖v - C₄‖² / d_FCC²`)
     satisfies `k4OddSq v % 8 = 3` (`k4OddSq_mod_eight`).
   - Classifies over **all** `v ∈ ℤ³` (combining coordinate bounds `k4OddSq v ≤ 11 → x, y, z ∈ [-1, 2]`
     with decidable verification on `[-1, 2]³`):
     * `isD3 v = true ∧ k4OddSq v = 3 ↔ v ∈ k4Vertices` (`4` sites at `3/8 d_FCC²`, all `6`
       pairwise squared distances `= 2 = 1 · d_FCC²`);
     * `isD3 v = true ∧ k4OddSq v = 11 ↔ v ∈ he5CapPocket12` (`12` sites at `11/8 d_FCC²`), and
       every `v ∈ he5CapPocket12` has sorted squared-distance multiset `[2, 2, 4, 6]`
       (`= [1, 1, 2, 3] · d_FCC²`, `C_{2v}` octahedral-pocket edge-bridge).
   - Proves `N48` FCC-vs-HCP face-cap non-existence over `ℤ³`: any `v ∈ ℤ³` at nearest-neighbour
     squared distance `2` from all three face vertices `(1,1,0), (1,0,1), (0,1,1)` of `K₄` must
     satisfy `x = y = z` and `x (3x - 4) = 0`, forcing `v = (0,0,0) ∈ K₄` because `3x = 4` has no
     integer solution (ruling out the HCP mirror apex `(4/3, 4/3, 4/3)`).
   - Proves Galilean `A`-body recoil cancellation `(A_c M_N)(A_c (v_v - v_core)) = (A A_c)(M_N v_v)`
     and origin-shift invariance `(r_v - C) - (r_j - C) = r_v - r_j` over arbitrary `[CommRing R]`.

2. **Section 2 (Option 2 — Characteristic-Free `O_h` Bulk Gradient Cancellation, 3D Hartree
   Spin-Paired Core Reduction Deriving `N43(c)`, & Trap-2 Fixed Additive Thomas Ratio):**
   - Proves over **any** `[CommRing R]` (`char R = 2` safe, zero division by `2`!) via
     `Finset.sum_involution` on torsion-free `ℤ³` that any finite shell `S ⊂ ℤ³` closed under
     `u ↦ -u` with even radial weight `w (-u) = w u` has vanishing vector bond gradient
     `∑ u ∈ S, (w u * u₁, w u * u₂, w u * u₃) = (0, 0, 0)` (`oh_inversion_shell_gradient_vanishes`).
   - Proves 3D Bell–Skyrme / Scheerbaum Hartree spin-paired core reduction over `[CommRing R]`:
     summing `twoBodyBondSpinOrbit g_{vj} p_v p_j s_v (±s_j)` across spin-paired core orbitals
     with zero net bond-weighted core current `∑_j g_{vj} × p_j = 0` collapses identically to
     `2 * ((∑_j g_{vj}) × p_v) · s_v` (`hartree_spin_paired_core_yukawa_reduction`).
   - Proves Trap-2 Fixed shared-profile additive Thomas cross-multiplication identity
     `η_tot(A) I_ref - η_tot(ref) I_A = ε_A I_ref - ε_ref I_A` (`shared_profile_additive_thomas_ratio_defect`).

3. **Section 3 (Option 3, Trap-1 Fixed — `2 × 2` Pauli–Dirac Off-Diagonal Reeb Doubling, Forward
   `(1 + β)/2` Projection, & Strict Separation of Kinetic `C` vs Raw Nilsson `D_Thomas`):**
   - Proves over any non-commutative `[Ring A]` that
     `(Π₀ + Δ)(Π₀ - Δ) = Π₀² - (Π₀ Δ - Δ Π₀) - Δ²` (`pauli_dirac_off_diagonal_commutator`).
   - Connects over `[CommRing R]` to `QOU.Nuclear.ReebTensorSpinOrbitReading`: cleared forward
     projector `P₂ = 1 + β` (`β² = 1`, `P₂ + Q₂ = 2`, `P₂ Q₂ = 0`, `P₂² = 2 P₂`) gates two
     symmetric off-diagonal Reeb blocks (`c = (-f_half) + (-f_half)`, `2 f = (q - 1) ω`) to
     `2 c = -(q - 1) ω`, while keeping raw-normalised Nilsson orbit–orbit `4 q² D_Thomas = q - 1`
     strictly separate with non-zero conflation defect `-(q - 1)² (q + 1) < 0` for `1 < q`.

-- Ref: [bell-skyrme1956] J. S. Bell and T. H. R. Skyrme, Phil. Mag. 1 (1956) 1055-1068
-- Ref: [scheerbaum1976] R. R. Scheerbaum, Nucl. Phys. A 257 (1976) 77-108
-- Ref: [moshinsky-szczepaniak1989] M. Moshinsky and A. Szczepaniak, J. Phys. A 22 (1989) L817-L819
-- Ref: [tilley2002] D. R. Tilley et al., Nucl. Phys. A 708 (2002) 3-163 (TUNL A = 5 evaluation)
-/

namespace QOU.Nuclear.ReebBondSpinOrbitD3ProfileN43

open QOU.Nuclear.ReebTensorSpinOrbitReading

/-! ## Section 1 — Option 1: `D₃` `K₄` `mod 8` Shells, `12`-Site `⁵He` Pocket, `N48` HCP Exclusion, & Galilean Recoil -/

section Option1D3Mod8PocketHcpAndRecoil

/-- Parity membership predicate `v ∈ D₃ ⊂ ℤ³` (`x + y + z` even). -/
def isD3 (v : ℤ × ℤ × ℤ) : Bool :=
  (v.1 + v.2.1 + v.2.2) % 2 == 0

/-- Scaled squared distance `(2x - 1)² + (2y - 1)² + (2z - 1)² = 8 ‖v - C₄‖² / d_FCC²` from the
centroid `C₄ = (1/2, 1/2, 1/2)` of the core `α`-tetrahedron `K₄`. -/
def k4OddSq (v : ℤ × ℤ × ℤ) : ℤ :=
  (2 * v.1 - 1) ^ 2 + (2 * v.2.1 - 1) ^ 2 + (2 * v.2.2 - 1) ^ 2

/-- Squared Euclidean distance `(u₁ - w₁)² + (u₂ - w₂)² + (u₃ - w₃)²` in `ℤ³` (`= 2 · ‖u - w‖² / d_FCC²`). -/
def distSqZ3 (u w : ℤ × ℤ × ℤ) : ℤ :=
  (u.1 - w.1) ^ 2 + (u.2.1 - w.2.1) ^ 2 + (u.2.2 - w.2.2) ^ 2

/-- Insertion helper for deterministic integer sorting of squared-distance profiles. -/
def insertSortedInt (a : ℤ) : List ℤ → List ℤ
  | [] => [a]
  | b :: bs => if a ≤ b then a :: b :: bs else b :: insertSortedInt a bs

/-- Deterministic insertion sort on `List ℤ`. -/
def sortInts : List ℤ → List ℤ
  | [] => []
  | a :: as => insertSortedInt a (sortInts as)

/-- Canonical `4`-vertex `α`-tetrahedron `K₄ ⊂ D₃` (`k = 0`, `r² = 3/8 d_FCC²`). -/
def k4Vertices : List (ℤ × ℤ × ℤ) :=
  [(0, 0, 0), (1, 1, 0), (1, 0, 1), (0, 1, 1)]

/-- Canonical `12`-site `C_{2v}` octahedral-pocket valence shell around `K₄` (`k = 1`,
`r² = 11/8 d_FCC²`, first available `⁵He` cap sites in `D₃ \ K₄`). -/
def he5CapPocket12 : List (ℤ × ℤ × ℤ) :=
  [(-1, 0, 1), (-1, 1, 0), (0, -1, 1), (0, 0, 2),
   (0, 1, -1), (0, 2, 0), (1, -1, 0), (1, 0, -1),
   (1, 1, 2), (1, 2, 1), (2, 0, 0), (2, 1, 1)]

/-- Finite bounding box `[-1, 0, 1, 2]³` (`64` sites) containing every `v ∈ ℤ³` with
`k4OddSq v ≤ 11`. -/
def boxNeg1To2 : List (ℤ × ℤ × ℤ) :=
  ([-1, 0, 1, 2] : List ℤ).flatMap fun x =>
    ([-1, 0, 1, 2] : List ℤ).flatMap fun y =>
      ([-1, 0, 1, 2] : List ℤ).map fun z => (x, y, z)

private lemma odd_sq_decomp_eight (m : ℤ) : ∃ t : ℤ, (2 * m - 1) ^ 2 = 8 * t + 1 := by
  have hr : m = 2 * (m / 2) ∨ m = 2 * (m / 2) + 1 := by omega
  rcases hr with hm | hm
  · refine ⟨2 * (m / 2) ^ 2 - (m / 2), ?_⟩
    conv_lhs => rw [hm]
    ring
  · refine ⟨2 * (m / 2) ^ 2 + (m / 2), ?_⟩
    conv_lhs => rw [hm]
    ring

/-- **Universal `mod 8` `K₄`-Centroid Shell Quantization (`Option 1A`):**
For every `v ∈ ℤ³`, `k4OddSq v % 8 = 3` (`8 ‖v - C₄‖² / d_FCC² = 8k + 3`). -/
theorem k4OddSq_mod_eight (v : ℤ × ℤ × ℤ) : k4OddSq v % 8 = 3 := by
  obtain ⟨tx, htx⟩ := odd_sq_decomp_eight v.1
  obtain ⟨ty, hty⟩ := odd_sq_decomp_eight v.2.1
  obtain ⟨tz, htz⟩ := odd_sq_decomp_eight v.2.2
  have hsum : k4OddSq v = 8 * (tx + ty + tz) + 3 := by
    unfold k4OddSq
    linarith
  omega

private lemma coord_cases_of_odd_sq_le_eleven {m : ℤ} (h : (2 * m - 1) ^ 2 ≤ 11) :
    m = -1 ∨ m = 0 ∨ m = 1 ∨ m = 2 := by
  have hlo : -1 ≤ m := by
    by_contra hlt
    push_neg at hlt
    have hm : 2 * m - 1 ≤ -5 := by omega
    have hsq : 25 ≤ (2 * m - 1) ^ 2 := by nlinarith
    omega
  have hhi : m ≤ 2 := by
    by_contra hgt
    push_neg at hgt
    have hm : 5 ≤ 2 * m - 1 := by omega
    have hsq : 25 ≤ (2 * m - 1) ^ 2 := by nlinarith
    omega
  omega

private lemma mem_boxNeg1To2_of_k4OddSq_le_eleven {v : ℤ × ℤ × ℤ}
    (h : k4OddSq v ≤ 11) : v ∈ boxNeg1To2 := by
  rcases v with ⟨x, y, z⟩
  unfold k4OddSq at h
  dsimp at h
  have hx_nn : 0 ≤ (2 * x - 1) ^ 2 := sq_nonneg _
  have hy_nn : 0 ≤ (2 * y - 1) ^ 2 := sq_nonneg _
  have hz_nn : 0 ≤ (2 * z - 1) ^ 2 := sq_nonneg _
  have hx := coord_cases_of_odd_sq_le_eleven (by linarith : (2 * x - 1) ^ 2 ≤ 11)
  have hy := coord_cases_of_odd_sq_le_eleven (by linarith : (2 * y - 1) ^ 2 ≤ 11)
  have hz := coord_cases_of_odd_sq_le_eleven (by linarith : (2 * z - 1) ^ 2 ≤ 11)
  rcases hx with rfl | rfl | rfl | rfl <;>
    rcases hy with rfl | rfl | rfl | rfl <;>
      rcases hz with rfl | rfl | rfl | rfl <;>
        decide

/-- **`N48` FCC-vs-HCP Face-Cap Non-Existence over `ℤ³` (`Option 1B`):**
Any integer lattice point `v ∈ ℤ³` at nearest-neighbour squared distance `2` (`= d_FCC²`) from all
three vertices `(1, 1, 0), (1, 0, 1), (0, 1, 1)` of a `K₄` face must satisfy `x = y = z` and
`x (3x - 4) = 0`; because `3x = 4` has no integer solution (`(4/3, 4/3, 4/3) ∉ ℤ³`), `v = (0, 0, 0)`
is uniquely the fourth vertex of `K₄` itself, so **no** `v ∉ k4Vertices` forms a 3-touching face cap. -/
theorem n48_hcp_face_cap_nonexistence (v : ℤ × ℤ × ℤ) :
    (∀ x : ℤ, 3 * x ≠ 4) ∧
      ((distSqZ3 v (1, 1, 0) = 2 ∧ distSqZ3 v (1, 0, 1) = 2 ∧ distSqZ3 v (0, 1, 1) = 2) ↔
        v = (0, 0, 0)) := by
  refine ⟨fun x hx => by omega, ?_⟩
  constructor
  · rintro ⟨h1, h2, h3⟩
    rcases v with ⟨x, y, z⟩
    unfold distSqZ3 at h1 h2 h3
    dsimp at h1 h2 h3
    have hyz : 2 * z - 2 * y = 0 := by linear_combination h1 - h2
    have hxy : 2 * y - 2 * x = 0 := by linear_combination h2 - h3
    have hy : y = x := by omega
    have hz : z = x := by omega
    rw [hy, hz] at h1
    have hquad : x * (3 * x - 4) = 0 := by linear_combination h1
    rcases mul_eq_zero.mp hquad with hx0 | h3x4
    · rw [hx0] at hy hz
      subst hx0 hy hz
      rfl
    · exfalso; omega
  · rintro rfl
    decide

/-- **Exhaustive `ℤ³` Classification of `k = 0` (`K₄`), `k = 1` (`12`-Site `C_{2v}` `⁵He` Pocket),
& `N48` HCP Face-Cap Exclusion (`Option 1C`):**
1. Across all `v ∈ ℤ³`, `isD3 v = true ∧ k4OddSq v = 3 ↔ v ∈ k4Vertices` (`4` sites, all distinct
   pairs at `distSqZ3 = 2`);
2. Across all `v ∈ ℤ³`, `isD3 v = true ∧ k4OddSq v = 11 ↔ v ∈ he5CapPocket12` (`12` distinct sites,
   every site having sorted squared-distance multiset `[2, 2, 4, 6]` to `K₄`);
3. No `v ∈ ℤ³` outside `k4Vertices` is at squared distance `2` from all three face vertices
   `(1,1,0), (1,0,1), (0,1,1)`. -/
theorem d3_k4_mod8_shells_and_hcp_face_cap_exclusion :
    k4Vertices.Nodup ∧
      k4Vertices.length = 4 ∧
      (∀ u ∈ k4Vertices, ∀ w ∈ k4Vertices, u ≠ w → distSqZ3 u w = 2) ∧
      (∀ v : ℤ × ℤ × ℤ, (isD3 v = true ∧ k4OddSq v = 3) ↔ v ∈ k4Vertices) ∧
      he5CapPocket12.Nodup ∧
      he5CapPocket12.length = 12 ∧
      (∀ v : ℤ × ℤ × ℤ, (isD3 v = true ∧ k4OddSq v = 11) ↔ v ∈ he5CapPocket12) ∧
      (∀ v ∈ he5CapPocket12, sortInts (k4Vertices.map (distSqZ3 v)) = [2, 2, 4, 6]) ∧
      (∀ v : ℤ × ℤ × ℤ, v ∉ k4Vertices →
        ¬ (distSqZ3 v (1, 1, 0) = 2 ∧ distSqZ3 v (1, 0, 1) = 2 ∧ distSqZ3 v (0, 1, 1) = 2)) := by
  have hk0_box : ∀ u ∈ boxNeg1To2, isD3 u = true → k4OddSq u = 3 → u ∈ k4Vertices := by
    decide
  have hk0_rev : ∀ u ∈ k4Vertices, isD3 u = true ∧ k4OddSq u = 3 := by
    decide
  have hk1_box : ∀ u ∈ boxNeg1To2, isD3 u = true → k4OddSq u = 11 → u ∈ he5CapPocket12 := by
    decide
  have hk1_rev : ∀ u ∈ he5CapPocket12, isD3 u = true ∧ k4OddSq u = 11 := by
    decide
  refine ⟨by decide, by decide, by decide, ?_, by decide, by decide, ?_, by decide, ?_⟩
  · intro v
    constructor
    · rintro ⟨hd3, h3⟩
      have hmem := mem_boxNeg1To2_of_k4OddSq_le_eleven (by omega : k4OddSq v ≤ 11)
      exact hk0_box v hmem hd3 h3
    · intro hmem
      exact hk0_rev v hmem
  · intro v
    constructor
    · rintro ⟨hd3, h11⟩
      have hmem := mem_boxNeg1To2_of_k4OddSq_le_eleven (by omega : k4OddSq v ≤ 11)
      exact hk1_box v hmem hd3 h11
    · intro hmem
      exact hk1_rev v hmem
  · intro v hv htouch
    have hv0 : v = (0, 0, 0) := ((n48_hcp_face_cap_nonexistence v).2).mp htouch
    subst hv0
    exact hv (by decide)

/-- **Galilean `A`-Body Recoil Cancellation & Reference-Origin Invariance (`Option 1D`):**
Over every `[CommRing R]`, when `A = A_c + 1` and center-of-mass momentum vanishes
(`A_c * v_core + v_v = 0`):
1. `A_c * (v_v - v_core) = A * v_v`;
2. Cleared Jacobi reduced-mass recoil cancels `A`:
   `(A_c * M_N) * (A_c * (v_v - v_core)) = (A * A_c) * (M_N * v_v)`;
3. Relative bond displacements `(r_v - C) - (r_j - C) = r_v - r_j` in `R³` are independent of
   origin `C`. -/
theorem galilean_a_body_recoil_cancellation {R : Type*} [CommRing R]
    {A A_c M_N v_v v_core : R} (hA : A = A_c + 1) (hcm : A_c * v_core + v_v = 0)
    (r_v r_j C : R × R × R) :
    A_c * (v_v - v_core) = A * v_v ∧
      (A_c * M_N) * (A_c * (v_v - v_core)) = (A * A_c) * (M_N * v_v) ∧
      (r_v - C) - (r_j - C) = r_v - r_j := by
  have hrel : A_c * (v_v - v_core) = A * v_v := by
    linear_combination -v_v * hA - hcm
  have hjac : (A_c * M_N) * (A_c * (v_v - v_core)) = (A * A_c) * (M_N * v_v) := by
    rw [hrel]
    ring
  have horig : (r_v - C) - (r_j - C) = r_v - r_j := by
    abel
  exact ⟨hrel, hjac, horig⟩

end Option1D3Mod8PocketHcpAndRecoil

/-! ## Section 2 — Option 2: `char R = 2`-Safe `O_h` Bulk Cancellation, Hartree Core Reduction, & Trap-2 Ratio -/

section Option2OhCancellationHartreeAndAdditiveThomas

/-- **Characteristic-Free `O_h` Inversion Cancellation of Two-Body Reeb-Bond Gradients (`Option 2A`):**
Over **every** `[CommRing R]` (with **zero division by `2`**, valid even when `char R = 2`), for any
finite neighbour shell `S : Finset (ℤ × ℤ × ℤ)` closed under lattice inversion (`∀ u ∈ S, -u ∈ S`)
and any even radial weight `w : (ℤ × ℤ × ℤ) → R` (`∀ u ∈ S, w (-u) = w u`), the vector bond gradient
sum vanishes identically in `R × R × R`. -/
theorem oh_inversion_shell_gradient_vanishes {R : Type*} [CommRing R]
    (S : Finset (ℤ × ℤ × ℤ)) (w : (ℤ × ℤ × ℤ) → R)
    (h_neg : ∀ u ∈ S, -u ∈ S) (hw : ∀ u ∈ S, w (-u) = w u) :
    (∑ u ∈ S, (w u * (u.1 : R), w u * (u.2.1 : R), w u * (u.2.2 : R))) =
      ((0 : R), (0 : R), (0 : R)) := by
  refine Finset.sum_involution (fun u _ => -u) ?_ ?_ (fun u hu => h_neg u hu)
    (fun u _ => neg_neg u)
  · rintro ⟨x, y, z⟩ hu
    have hwu : w (-(x, y, z)) = w (x, y, z) := hw (x, y, z) hu
    change (w (x, y, z) * (x : R), w (x, y, z) * (y : R), w (x, y, z) * (z : R)) +
        (w (-(x, y, z)) * ((-x : ℤ) : R),
          w (-(x, y, z)) * ((-y : ℤ) : R),
          w (-(x, y, z)) * ((-z : ℤ) : R)) = (0, 0, 0)
    rw [hwu]
    simp only [Int.cast_neg]
    ext <;> dsimp <;> ring
  · rintro ⟨x, y, z⟩ _ hne heq
    have hx : x = 0 := by
      have h := congr_arg Prod.fst heq
      dsimp at h
      omega
    have hy : y = 0 := by
      have h := congr_arg (fun p : ℤ × ℤ × ℤ => p.2.1) heq
      dsimp at h
      omega
    have hz : z = 0 := by
      have h := congr_arg (fun p : ℤ × ℤ × ℤ => p.2.2) heq
      dsimp at h
      omega
    subst hx hy hz
    apply hne
    change (w (0, 0, 0) * ((0 : ℤ) : R),
        w (0, 0, 0) * ((0 : ℤ) : R),
        w (0, 0, 0) * ((0 : ℤ) : R)) = (0, 0, 0)
    simp

/-- 3D vector cross product `a × b` on `R × R × R` over `[CommRing R]`. -/
def cross3 {R : Type*} [CommRing R] (a b : R × R × R) : R × R × R :=
  (a.2.1 * b.2.2 - a.2.2 * b.2.1,
   a.2.2 * b.1 - a.1 * b.2.2,
   a.1 * b.2.1 - a.2.1 * b.1)

/-- 3D Euclidean dot product `a · b` on `R × R × R` over `[CommRing R]`. -/
def dot3 {R : Type*} [CommRing R] (a b : R × R × R) : R :=
  a.1 * b.1 + a.2.1 * b.2.1 + a.2.2 * b.2.2

/-- Galilean-invariant two-body Bell–Skyrme / Scheerbaum bond spin-orbit coupling
`(g_{vj} × (p_v - p_j)) · (s_v + s_core)` over `[CommRing R]`. -/
def twoBodyBondSpinOrbit {R : Type*} [CommRing R]
    (g_vj p_v p_j s_v s_core : R × R × R) : R :=
  dot3 (cross3 g_vj (p_v - p_j)) (s_v + s_core)

private lemma sum_dot3_left {R : Type*} [CommRing R] (N : ℕ)
    (f : ℕ → R × R × R) (s : R × R × R) :
    (∑ j ∈ Finset.range N, dot3 (f j) s) = dot3 (∑ j ∈ Finset.range N, f j) s := by
  induction N with
  | zero =>
      simp [dot3]
  | succ k ih =>
      rw [Finset.sum_range_succ, Finset.sum_range_succ, ih]
      unfold dot3
      dsimp
      ring

private lemma sum_cross3_left {R : Type*} [CommRing R] (N : ℕ)
    (g : ℕ → R × R × R) (p : R × R × R) :
    (∑ j ∈ Finset.range N, cross3 (g j) p) = cross3 (∑ j ∈ Finset.range N, g j) p := by
  induction N with
  | zero =>
      ext <;> simp [cross3]
  | succ k ih =>
      rw [Finset.sum_range_succ, Finset.sum_range_succ, ih]
      unfold cross3
      ext <;> dsimp <;> ring

/-- **3D Hartree Spin-Paired Core Reduction Deriving `N43(c)` Shared Yukawa Gradient (`Option 2B`):**
Over every `[CommRing R]`:
1. Summing a spin-paired orbital `(±s_j)` cancels core spin:
   `V_{vj}(+s_j) + V_{vj}(-s_j) = 2 * ((g_{vj} × (p_v - p_j)) · s_v)`;
2. Summing a 4-state spin- and time-reversal-paired Kramers quartet `(±p_j, ±s_j)` cancels both
   core spin and core momentum: `∑_{±p_j, ±s_j} V_{vj} = 4 * ((g_{vj} × p_v) · s_v)`;
3. Across any `N` spin-paired core orbitals with zero net bond-weighted core current
   `∑_{j < N} (g_{vj} × p_j) = (0, 0, 0)`, the two-body Reeb-bond sum collapses identically to the
   single-body valence operator driven by the total core Yukawa gradient `∇Φ_{D₃}^{(A)} = ∑_{j < N} g_{vj}`:
   `∑_{j < N} (V_{vj}(+s_j) + V_{vj}(-s_j)) = 2 * (((∑_{j < N} g_{vj}) × p_v) · s_v)`. -/
theorem hartree_spin_paired_core_yukawa_reduction {R : Type*} [CommRing R]
    (N : ℕ) (g_vj p_j s_j : ℕ → R × R × R) (g p_v p_orb s_v s_orb : R × R × R)
    (hcurr : (∑ j ∈ Finset.range N, cross3 (g_vj j) (p_j j)) = (0, 0, 0)) :
    twoBodyBondSpinOrbit g p_v p_orb s_v s_orb +
        twoBodyBondSpinOrbit g p_v p_orb s_v (-s_orb) =
      2 * dot3 (cross3 g (p_v - p_orb)) s_v ∧
      (twoBodyBondSpinOrbit g p_v p_orb s_v s_orb +
        twoBodyBondSpinOrbit g p_v p_orb s_v (-s_orb) +
        twoBodyBondSpinOrbit g p_v (-p_orb) s_v s_orb +
        twoBodyBondSpinOrbit g p_v (-p_orb) s_v (-s_orb)) =
      4 * dot3 (cross3 g p_v) s_v ∧
      (∑ j ∈ Finset.range N,
        (twoBodyBondSpinOrbit (g_vj j) p_v (p_j j) s_v (s_j j) +
          twoBodyBondSpinOrbit (g_vj j) p_v (p_j j) s_v (-s_j j))) =
      2 * dot3 (cross3 (∑ j ∈ Finset.range N, g_vj j) p_v) s_v := by
  have hspin : ∀ g0 p0 s0 : R × R × R,
      twoBodyBondSpinOrbit g0 p_v p0 s_v s0 +
        twoBodyBondSpinOrbit g0 p_v p0 s_v (-s0) =
      2 * dot3 (cross3 g0 (p_v - p0)) s_v := by
    intro g0 p0 s0
    unfold twoBodyBondSpinOrbit dot3 cross3
    dsimp
    ring
  have hquartet :
      twoBodyBondSpinOrbit g p_v p_orb s_v s_orb +
        twoBodyBondSpinOrbit g p_v p_orb s_v (-s_orb) +
        twoBodyBondSpinOrbit g p_v (-p_orb) s_v s_orb +
        twoBodyBondSpinOrbit g p_v (-p_orb) s_v (-s_orb) =
      4 * dot3 (cross3 g p_v) s_v := by
    unfold twoBodyBondSpinOrbit dot3 cross3
    dsimp
    ring
  refine ⟨hspin g p_orb s_orb, hquartet, ?_⟩
  have hstep1 :
      (∑ j ∈ Finset.range N,
        (twoBodyBondSpinOrbit (g_vj j) p_v (p_j j) s_v (s_j j) +
          twoBodyBondSpinOrbit (g_vj j) p_v (p_j j) s_v (-s_j j))) =
      2 * (∑ j ∈ Finset.range N, dot3 (cross3 (g_vj j) (p_v - p_j j)) s_v) := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl ?_
    intro j _
    exact hspin (g_vj j) (p_j j) (s_j j)
  have hcross_sub : ∀ j : ℕ,
      cross3 (g_vj j) (p_v - p_j j) = cross3 (g_vj j) p_v - cross3 (g_vj j) (p_j j) := by
    intro j
    unfold cross3
    ext <;> dsimp <;> ring
  rw [hstep1, sum_dot3_left]
  have hsum_split :
      (∑ j ∈ Finset.range N, cross3 (g_vj j) (p_v - p_j j)) =
        cross3 (∑ j ∈ Finset.range N, g_vj j) p_v := by
    have hcongr :
        (∑ j ∈ Finset.range N, cross3 (g_vj j) (p_v - p_j j)) =
          (∑ j ∈ Finset.range N, (cross3 (g_vj j) p_v - cross3 (g_vj j) (p_j j))) := by
      refine Finset.sum_congr rfl fun j _ => hcross_sub j
    rw [hcongr, Finset.sum_sub_distrib, sum_cross3_left, hcurr]
    ext <;> simp
  rw [hsum_split]

/-- **Trap-2 Fixed Shared-Profile Additive Thomas Ratio Identity (`Option 2C`):**
Over every `[CommRing R]`, when `η_Reeb(A) = κ_R * I_A` and `η_Thomas(A) = κ_T * I_A + ε_A`
(where `ε_A` records any relativistic effective-mass variation relative to `I_A`), cleared
cross-multiplication of `η_tot = η_Reeb + η_Thomas` yields
`η_tot(A) * I_ref - η_tot(ref) * I_A = ε_A * I_ref - ε_ref * I_A`, vanishing identically when
`ε_A = ε_ref = 0`. -/
theorem shared_profile_additive_thomas_ratio_defect {R : Type*} [CommRing R]
    (κ_R κ_T I_A I_ref ε_A ε_ref : R) :
    ((κ_R * I_A + (κ_T * I_A + ε_A)) * I_ref -
        (κ_R * I_ref + (κ_T * I_ref + ε_ref)) * I_A =
      ε_A * I_ref - ε_ref * I_A) ∧
      (κ_R * I_A + κ_T * I_A) * I_ref = (κ_R * I_ref + κ_T * I_ref) * I_A := by
  exact ⟨by ring, by ring⟩

end Option2OhCancellationHartreeAndAdditiveThomas

/-! ## Section 3 — Option 3 (Trap-1 Fixed): `2 × 2` Pauli–Dirac Reeb Doubling & `C` vs `D_Thomas` Separation -/

section Option3PauliDiracReebDoublingAndSeparation

/-- **Non-Commutative `2 × 2` Pauli–Dirac Off-Diagonal Kinetic Doubling (`Option 3A`):**
Over **any** non-commutative `[Ring A]`, `(Π₀ + Δ)(Π₀ - Δ) = Π₀² - (Π₀ Δ - Δ Π₀) - Δ²`: both
off-diagonal Pauli–Dirac blocks contribute symmetrically to the full commutator `-[Π₀, Δ]`. -/
theorem pauli_dirac_off_diagonal_commutator {A : Type*} [Ring A] (Pi0 Delta : A) :
    (Pi0 + Delta) * (Pi0 - Delta) =
      Pi0 ^ 2 - (Pi0 * Delta - Delta * Pi0) - Delta ^ 2 := by
  rw [add_mul, mul_sub, mul_sub, sq, sq]
  abel

/-- **Forward-Sector `(1 + β)/2` Idempotent Projection, `ReebTensorSpinOrbitReading` Bridge, &
Trap-1 Separation of Kinetic `C` vs Raw Nilsson `D_Thomas` (`Option 3B`):**
Over `[CommRing R]` / `[IsStrictOrderedRing R]`:
1. Cleared forward/backward Dirac orientation projectors `P₂ = 1 + β, Q₂ = 1 - β` (`β² = 1`)
   satisfy `P₂ + Q₂ = 2`, `P₂ * Q₂ = 0`, `P₂² = 2 * P₂`, `Q₂² = 2 * Q₂`;
2. Two symmetric off-diagonal Reeb half-blocks contributing `c = (-f_half) + (-f_half)` (`f = 2 * f_half`,
   hence `TensorSpinOrbitReduction f c`) gated by the forward projector (`2 * f = (q - 1) * ω`)
   yield `2 * c = -(q - 1) * ω` via `ReebTensorSpinOrbitReading.corpus_value_iff_half_frequency`;
3. **Trap-1 Separation Guard:** Kinetic-normalised `C_ls = -(q - 1)` and raw-normalised Nilsson
   orbit–orbit `4 * q² * D_Thomas = q - 1` (`N50`) satisfy `4 * q² * D_Thomas + C_ls = 0`, whereas
   conflating raw and kinetic normalisations (`4 * q² * D_Thomas - q² * (-C_ls)`) leaves exact
   defect `-(q - 1)² * (q + 1) < 0` for every `1 < q`. -/
theorem pauli_dirac_reeb_forward_projection_and_trap1_separation
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {β q ω f_half f c C_ls D_Thomas : R}
    (hβ : β ^ 2 = 1)
    (hq1 : 1 < q)
    (htwo_blocks : c = (-f_half) + (-f_half))
    (hf_double : f = 2 * f_half)
    (hf_forward : 2 * f = (q - 1) * ω)
    (hC_kin : C_ls = -(q - 1))
    (hD_raw : 4 * q ^ 2 * D_Thomas = q - 1) :
    let P2 := 1 + β
    let Q2 := 1 - β
    P2 + Q2 = 2 ∧
      P2 * Q2 = 0 ∧
      P2 ^ 2 = 2 * P2 ∧
      Q2 ^ 2 = 2 * Q2 ∧
      TensorSpinOrbitReduction f c ∧
      2 * c = -(q - 1) * ω ∧
      4 * q ^ 2 * D_Thomas + C_ls = 0 ∧
      4 * q ^ 2 * D_Thomas - q ^ 2 * (-C_ls) = -(q - 1) ^ 2 * (q + 1) ∧
      4 * q ^ 2 * D_Thomas - q ^ 2 * (-C_ls) < 0 := by
  dsimp only
  have hts : TensorSpinOrbitReduction f c :=
    ⟨by linear_combination htwo_blocks + hf_double⟩
  have h2c : 2 * c = -(q - 1) * ω :=
    (@corpus_value_iff_half_frequency R _ q ω f c hts).mpr hf_forward
  have hrel : 4 * q ^ 2 * D_Thomas + C_ls = 0 := by
    linear_combination hD_raw + hC_kin
  have hdef : 4 * q ^ 2 * D_Thomas - q ^ 2 * (-C_ls) = -(q - 1) ^ 2 * (q + 1) := by
    linear_combination hD_raw + q ^ 2 * hC_kin
  have hneg : 4 * q ^ 2 * D_Thomas - q ^ 2 * (-C_ls) < 0 := by
    rw [hdef]
    have hqm1_sq : 0 < (q - 1) ^ 2 := pow_pos (sub_pos.mpr hq1) 2
    have hqp1 : 0 < q + 1 := by linarith
    have hprod : 0 < (q - 1) ^ 2 * (q + 1) := mul_pos hqm1_sq hqp1
    linarith
  exact ⟨by ring, by linear_combination -hβ, by linear_combination hβ,
    by linear_combination hβ, hts, h2c, hrel, hdef, hneg⟩

end Option3PauliDiracReebDoublingAndSeparation

end QOU.Nuclear.ReebBondSpinOrbitD3ProfileN43
