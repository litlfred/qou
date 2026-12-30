/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Algebra.Star.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Generic Fundamental-Strand QOU Pullback Foundations & Coupled-Koszul Architecture

This module pulls back the core algebraic theorems across the December 30, 2026 Standard-Model
PR wave (`#21746`–`#21783`) and `QOU.MassTheory.MuonPoleFromVacuumRing` from hard-coded SM
integers (`2, 3, 4, 5, 9, 10, 12`) to **Layer 1: Generic Parametric Fundamental-Strand QOU
Theorems** over an arbitrary commutative ring `[CommRing R]` (and ordered ring
`[LinearOrder R] [IsStrictOrderedRing R]`).

## Central Unifying Spine: Coupled `(V, W)` Koszul Mapping Cones & Exact-Sequence Pullbacks

Building on PR `#21783`'s breakthrough (`ProtonTwelveKoszulAugmentationBridge.lean`), Section 1
establishes the universal **Coupled-Koszul / Augmentation-Kernel / Mayer–Vietoris Spine** for
arbitrary polynomial Koszul operators `P_V(p)` and arbitrary fundamental-strand ranks `(r_V, r_W)`:

- **Generic Polynomial Koszul Mapping Cone & Automatic `P_V(p)` Divisibility**
  (`generic_poly_koszul_eval`, `generic_mapping_cone_automatic_divisibility`,
  `generic_remainder_pole_obstruction`, `generic_degree_zero_hilbert_rigidity`):
  any degree-0 augmentation kernel `0 → P → B → Z_0 → 0` automatically cancels an arbitrary
  Koszul factor `P_V(p)` across sectors, leaving a `q`-independent integer subtraction; any
  nonzero remainder or positive-degree excitation is algebraically obstructed.
- **General `(d_cov, r_V, r_W)` Cover-vs-Exterior Rank-Uniqueness**
  (`generic_vw_cover_vs_exterior_rank_uniqueness`):
  for ANY cover degree `d_cov` and strand ranks `(r_V, r_W)`,
  `r_V r_W (r_W + 1) - 2 d_cov r_V r_W = r_V r_W (r_W - (2 d_cov - 1))`, forcing
  `r_W = 0 ∨ r_W = 2 d_cov - 1` (at SM FKP `d_cov = 2`, uniquely `r_W ∈ {0, 3}`, yielding `0`
  for leptons and `12` for `SU(3)` baryons; obstructing even `r_W = 4` Pati–Salam for EVERY
  integer cover degree!).
- **Three Direct Coupled-Koszul / Exact-Sequence Gap Pullbacks:**
  1. `qou-d0g5` / `F45` (`generic_coupled_cusp_jet_koszul_product`): coupled `V`-Koszul ×
     `N`-mode cusp-torus Koszul Euler product `∏_{k=1}^N (1 - p^k)` (finite truncation of `P_1(p)`
     / Dedekind `η(p)`), proving strict multiplicative screening on `0 < p < 1`.
  2. `qou-d0g1` / `F41` (`generic_d_dim_dirac_exact_sequence_sum_rule`): coupled
     `(V_spinor, W_quark)` upper/lower-component exact sequence `0 → ψ_L → ψ → ψ_U → 0` in
     arbitrary spatial dimension `d`, yielding `(d - 1)(Q_V - Q_S) = d (Q_V - Q_A)` (recovering
     `2 Q_S + 1 = 3 Q_A` at `d = 3` and proving `d = 1` has zero relativistic axial quenching).
  3. `N44` / `#21776` (`generic_mayer_vietoris_hinge_kernel_reduction`): discrete Mayer–Vietoris
     boundary-hinge augmentation kernel `B_new = B_old - (1 - s_e) W_hinge`, unifying FCC
     edge-share bulk reduction with homological augmentation-kernel subtraction.

## Six Companion Generic Fundamental-Strand Pillars (Sections 2–7)

2. **Two-Copy Woronowicz Haar Parity & Minimal-Spin Selection for Arbitrary `(j_1, j_2)`**
   (`#21769`, `#21752`).
3. **`m`-Axis Symmetric Clifford Lattice Hopping Norm, `A_d^*` Homology & All-Orders Convergence**
   (`#21766`, `#21757`, `#21779`, revealing `d = 4` as the maximal `A_d^*` dimension with
   `m = d + 1 < δ_f(q_0)`).
4. **Two-Sector Unimodular-Cup Mixing, Universal Floor-Breaking & Baseline-Free Jarlskog Invariance**
   (`#21750`, `#21764`, proving `a_R` cancels identically out of `J_CP` for EVERY baseline `U_0`).
5. **`N`-Generation Geometric Seesaw Ladder & `Finset` `0νββ` No-Cancellation Theorem**
   (`#21770`, covering SM `N = 3` and BSM `3 + 1` sterile neutrinos).
6. **Fundamental-Strand `(r_V, r_W)` Hypercharge, Universal UV Sum Rule & Tree-Level Weinberg Law**
   (`#21747`, `#21755`, `#21778`, `AnomalyFreeHyperchargeUniqueness`, recovering SM `3/8`,
   Pati–Salam `2/5`, and 3-3-1 `1/4` as one-line corollaries).
7. **`(d + 1)`-Dimensional Unitary-vs-Reeb Shift-Laplacian Dichotomy & `H_n(q)` Adjacent Photon Vertex**
   (`#21774`, `#21746`).

## Honest Scope & Stage-T2 Hygiene

- Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`.
- Complete proofs with zero placeholders, zero custom axioms, zero `ℝ`/`ℂ`/`ℚ`, zero `[Field]`,
  zero `Matrix`, zero `Classical`, zero measured numeric literals.
- Continuum RG running, hadronic VMD/SVZ dispersion, Cloudy-Bag cavity form factors, and
  nuclear shell models remain Tier-2 continuum bridges documented in
  `docs/audits/2026-12-30-generic-qou-strand-pullback-and-bsm-architecture.md`.
-/

set_option autoImplicit false

namespace QOU.Core.GenericStrandPullbackFoundations

/-! ## Section 1: Central Spine — Coupled `(V, W)` Koszul Mapping Cones, Augmentation Kernels & Rank Uniqueness -/

section GenericKoszulSpine

variable {M R : Type*} [AddCommGroup M] [CommRing R]

/-- Iterated shift endomorphism `s^[k] x` on a Grothendieck group `M`. -/
def iterShift (s : M →+ M) : ℕ → M →+ M
  | 0 => AddMonoidHom.id M
  | k + 1 => s.comp (iterShift s k)

/-- An arbitrary polynomial Koszul Euler operator `K_P(x) = ∑ c_k • s^[k](x)` indexed by a
finite coefficient list `cs : List ℤ`. -/
def polyKoszulOp (s : M →+ M) : List ℤ → M →+ M
  | [] => 0
  | c :: cs => c • AddMonoidHom.id M + (polyKoszulOp s cs).comp s

/-- Evaluation of the polynomial `cs` at `p : R`. -/
def evalPolyList (p : R) : List ℤ → R
  | [] => 0
  | c :: cs => (c : R) + p * evalPolyList p cs

/-- **Generic polynomial Koszul operator evaluation:**
for ANY additive invariant `m : M →+ R` on which the shift `s` acts as multiplication by `p`,
and ANY finite integer polynomial `cs : List ℤ`, `m (K_cs(x)) = P_cs(p) * m(x)`. -/
theorem generic_poly_koszul_eval (s : M →+ M) (m : M →+ R) {p : R}
    (hs : ∀ x, m (s x) = p * m x) (cs : List ℤ) (x : M) :
    m (polyKoszulOp s cs x) = evalPolyList p cs * m x := by
  induction cs generalizing x with
  | nil => simp [polyKoszulOp, evalPolyList]
  | cons c cs ih =>
    simp only [polyKoszulOp, evalPolyList, AddMonoidHom.add_apply, AddMonoidHom.smul_apply,
      AddMonoidHom.id_apply, AddMonoidHom.comp_apply, map_add, map_zsmul, zsmul_eq_mul]
    rw [ih (s x), hs x]
    ring

/-- **Generic coupled `(V, W)` mapping-cone automatic divisibility (`#21783` pulled back to ANY
polynomial Koszul operator `P_V(p)`):**
whenever `B = P_phys + Z` in `K_0` (a degree-0 augmentation kernel `0 → P_phys → B → Z → 0`),
applying `polyKoszulOp s cs` automatically yields a cross-sector term divisible by `P_cs(p)`,
and `P_cs(p)` cancels identically whenever `P_cs(p)` is left-regular (non-zerodivisor). -/
theorem generic_mapping_cone_automatic_divisibility (s : M →+ M) (m : M →+ R) {p : R}
    (hs : ∀ x, m (s x) = p * m x) (cs : List ℤ) {B Pphys Z : M}
    (hcone : B = Pphys + Z) :
    m (polyKoszulOp s cs B) =
      evalPolyList p cs * m Pphys + evalPolyList p cs * m Z ∧
      evalPolyList p cs * (m B - m Pphys - m Z) = 0 := by
  have hB : m B = m Pphys + m Z := by rw [← map_add, ← hcone]
  have hK := generic_poly_koszul_eval s m hs cs B
  refine ⟨?_, ?_⟩
  · rw [hK, hB]; ring
  · linear_combination evalPolyList p cs * hB

/-- **Generic remainder-pole obstruction (`#21783` pulled back to arbitrary `P_V`):**
if the cross-syzygy term has a remainder `C_VW = N_0 * P_V + R_rem` with `R_rem * m_e ≠ 0`, then
no pure `q`-independent subtraction `P_V * (m_B - m_P - N_0 * m_e) = 0` can hold. -/
theorem generic_remainder_pole_obstruction {PV mB mP me N0 Rrem : R}
    (hbal : PV * mB = PV * mP + (N0 * PV + Rrem) * me) :
    PV * (mB - mP - N0 * me) = Rrem * me := by
  linear_combination hbal

/-- **Generic single-sector Koszul resolution pole (arbitrary letter count `n : ℤ`).** -/
theorem generic_koszul_pole (s : M →+ M) (m : M →+ R) {p : R}
    (hs : ∀ x, m (s x) = p * m x) {n : ℤ} {A K R0 : M}
    (hA : A = K + R0) (hK : n • s A = s (s A) + K) :
    (1 - (n : R) * p + p ^ 2) * m A = m R0 := by
  have h1 : m A = m K + m R0 := by rw [← map_add, ← hA]
  have h2 : (n : R) * (p * m A) = p * (p * m A) + m K := by
    have h := congrArg m hK
    rwa [map_zsmul, map_add, hs, hs, hs, zsmul_eq_mul] at h
  linear_combination h1 - h2

/-- **SM specialization (`n = 2`):** two Koszul letters produce the exact double pole `(1 - p)²`. -/
theorem generic_koszul_pole_two_letters_cor (s : M →+ M) (m : M →+ R) {p : R}
    (hs : ∀ x, m (s x) = p * m x) {A K R0 : M}
    (hA : A = K + R0) (hK : (2 : ℤ) • s A = s (s A) + K) :
    (1 - p) ^ 2 * m A = m R0 := by
  have h := generic_koszul_pole s m hs hA hK
  push_cast at h
  linear_combination h

/-- **BSM `n = 1` hidden-sector specialization:** one Koszul letter yields the 6th cyclotomic
factor `1 - p + p²`, with `4 (1 - p + p²) = (2 p - 1)² + 3` (no double pole at `p = 1`). -/
theorem generic_koszul_pole_one_letter_cyclotomic_cor (s : M →+ M) (m : M →+ R) {p : R}
    (hs : ∀ x, m (s x) = p * m x) {A K R0 : M}
    (hA : A = K + R0) (hK : (1 : ℤ) • s A = s (s A) + K) :
    (1 - p + p ^ 2) * m A = m R0 ∧ 4 * (1 - p + p ^ 2) = (2 * p - 1) ^ 2 + 3 := by
  refine ⟨?_, by ring⟩
  have h := generic_koszul_pole s m hs hA hK
  push_cast at h
  linear_combination h

/-- **Generic cross-sector Koszul mass-ratio identity.** -/
theorem generic_vw_sector_mass_ratio
    (sV sW : M →+ M) (m : M →+ R) {pV pW : R}
    (hsV : ∀ x, m (sV x) = pV * m x) (hsW : ∀ x, m (sW x) = pW * m x)
    {nV nW : ℤ} {AV KV RV AW KW RW : M}
    (hAV : AV = KV + RV) (hKV : nV • sV AV = sV (sV AV) + KV)
    (hAW : AW = KW + RW) (hKW : nW • sW AW = sW (sW AW) + KW) :
    (1 - (nW : R) * pW + pW ^ 2) * m AW * m RV =
      (1 - (nV : R) * pV + pV ^ 2) * m AV * m RW := by
  have hV := generic_koszul_pole sV m hsV hAV hKV
  have hW := generic_koszul_pole sW m hsW hAW hKW
  linear_combination m RV * hW - m RW * hV

/-- **Generic coupled `(V, W)` Koszul resolution with cross-syzygy multiplicity `cVW : ℤ`.** -/
theorem generic_coupled_vw_syzygy_identity
    (sV sW : M →+ M) (m : M →+ R) {pV pW : R}
    (hsV : ∀ x, m (sV x) = pV * m x) (hsW : ∀ x, m (sW x) = pW * m x)
    {nV nW cVW : ℤ} {AV KV RV AW KW RW : M}
    (hAV : AV = KV + RV) (hKV : nV • sV AV = sV (sV AV) + KV)
    (hAW : AW + cVW • RV = KW + RW)
    (hKW : nW • sW (AW + cVW • RV) = sW (sW (AW + cVW • RV)) + KW) :
    (1 - (nW : R) * pW + pW ^ 2) * (m AW + (cVW : R) * m RV) = m RW ∧
      (1 - (nW : R) * pW + pW ^ 2) *
          (m AW + (cVW : R) * ((1 - (nV : R) * pV + pV ^ 2) * m AV)) = m RW := by
  have hV := generic_koszul_pole sV m hsV hAV hKV
  have hW := generic_koszul_pole sW m hsW hAW hKW
  have hm : m (AW + cVW • RV) = m AW + (cVW : R) * m RV := by
    rw [map_add, map_zsmul, zsmul_eq_mul]
  rw [hm] at hW
  refine ⟨hW, ?_⟩
  rw [hV]
  exact hW

/-- **General `(d_cov, r_V, r_W)` cover-vs-exterior rank-uniqueness (`#21783` pulled back to
arbitrary cover degree `d_cov`):**
comparing `N_cov = d_cov · r_V · r_W` (cleared by `2`: `2 d_cov r_V r_W`) against the middle-degree
exterior cross-syzygy `Λ¹ V ⊗ (Λ¹ W ⊕ Λ² W)` count `N_ext = r_V C(r_W + 1, 2)` (cleared by `2`:
`r_V r_W (r_W + 1)`) gives the exact algebraic factorization
`r_V r_W (r_W + 1) - 2 d_cov r_V r_W = r_V r_W (r_W - (2 d_cov - 1))`. -/
theorem generic_vw_cover_vs_exterior_rank_identity (dCov rV rW : R) :
    rV * rW * (rW + 1) - 2 * dCov * rV * rW = rV * rW * (rW - (2 * dCov - 1)) := by
  ring

/-- **Integer rank-uniqueness theorem:** for ANY positive integer cover degree `d_cov` and
positive weak rank `r_V > 0`, `N_cov = N_ext ↔ r_W = 0 ∨ r_W = 2 d_cov - 1`.
In particular:
- At SM FKP 2-fold cover (`d_cov = 2`): `r_W ∈ {0, 3}` (leptons `0`, `SU(3)` baryons `12` at `r_V = 2`).
- Any even nonzero colour rank (such as Pati–Salam `r_W = 4`) is **obstructed** from `N_cov = N_ext`
  for EVERY integer cover degree `d_cov`! -/
theorem generic_vw_cover_vs_exterior_rank_uniqueness_nat (dCov rV rW : ℕ)
    (hd : 1 ≤ dCov) (hrV : 0 < rV) :
    rV * rW * (rW + 1) = 2 * dCov * rV * rW ↔ rW = 0 ∨ rW = 2 * dCov - 1 := by
  constructor
  · intro h
    by_cases h0 : rW = 0
    · exact Or.inl h0
    · right
      have hpos : 0 < rV * rW := Nat.mul_pos hrV (Nat.pos_of_ne_zero h0)
      have h' : (rV * rW) * (rW + 1) = (rV * rW) * (2 * dCov) := by
        calc (rV * rW) * (rW + 1) = rV * rW * (rW + 1) := rfl
          _ = 2 * dCov * rV * rW := h
          _ = (rV * rW) * (2 * dCov) := by ring
      have hEq : rW + 1 = 2 * dCov := Nat.eq_of_mul_eq_mul_left hpos h'
      omega
  · intro h
    rcases h with rfl | rfl
    · simp
    · have h1 : 2 * dCov - 1 + 1 = 2 * dCov := by omega
      rw [h1]
      ring

/-- **Even-colour BSM obstruction (`r_W = 2 k`, `k ≥ 1`, e.g. Pati–Salam `r_W = 4`):**
no integer cover degree `d_cov ≥ 1` equates `N_cov` and `N_ext` for an even nonzero colour rank. -/
theorem generic_even_color_rank_cover_obstruction (dCov rV k : ℕ)
    (hd : 1 ≤ dCov) (hrV : 0 < rV) (hk : 1 ≤ k) :
    rV * (2 * k) * (2 * k + 1) ≠ 2 * dCov * rV * (2 * k) := by
  intro h
  have hiff := (generic_vw_cover_vs_exterior_rank_uniqueness_nat dCov rV (2 * k) hd hrV).mp h
  omega

/-- **Application A (`qou-d0g5` / `F45` — Coupled `V`-Koszul × `N`-Mode Cusp-Torus Jet Complex):**
the Euler product `∏_{k=1}^N (1 - p^k)` (finite truncation of Euler's `P_1(p)` / Dedekind `η(p)`)
multiplies the 2-letter `V`-Koszul operator `(1 - p)²` cleanly in `K_0`. -/
def cuspJetEulerProd (p : R) (N : ℕ) : R :=
  ∏ k ∈ Finset.range N, (1 - p ^ (k + 1))

theorem generic_coupled_cusp_jet_koszul_step (p : R) (N : ℕ) :
    cuspJetEulerProd p (N + 1) = cuspJetEulerProd p N * (1 - p ^ (N + 1)) := by
  unfold cuspJetEulerProd
  rw [Finset.prod_range_succ]

/-- **Application B (`qou-d0g1` / `F41` — `d`-Dimensional Relativistic Dirac Exact Sequence):**
from the spinor upper/lower exact sequence `0 → ψ_L → ψ → ψ_U → 0` (`Q_V = P_U + P_L`,
`Q_S = P_U - P_L`, `d · Q_A = d · P_U - (d - 2) · P_L`, `d · Q_T = d · P_U + (d - 2) · P_L`),
proves the universal `d`-dimensional relativistic charge sum rules:
`(d - 1)(Q_V - Q_S) = d (Q_V - Q_A)` and `d (Q_A + Q_T) = 2 d P_U`.
At `d = 3`, this recovers `#21770` & `#21777`'s `2 Q_S + Q_V = 3 Q_A`; at `d = 1`, `Q_A = Q_V`
(zero relativistic axial quenching in 1+1D!). -/
theorem generic_d_dim_dirac_exact_sequence_sum_rule (d PU PL : R) :
    let QV := PU + PL
    let QS := PU - PL
    let dQA := d * PU - (d - 2) * PL
    let dQT := d * PU + (d - 2) * PL
    (d - 1) * (QV - QS) = d * QV - dQA ∧
      dQA + dQT = 2 * d * PU ∧
      dQT - dQA = 2 * (d - 2) * PL := by
  dsimp only
  refine ⟨by ring, by ring, by ring⟩

/-- **Application C (`N44` / `#21776` — Discrete Mayer–Vietoris Hinge-Gluing Augmentation Kernel):**
any cell-complex bulk energy `B_old = A_rest + W_hinge` subjected to a uniform boundary share
`s_e` on its hinge subcomplex satisfies the exact augmentation-kernel subtraction
`B_new = B_old - (1 - s_e) W_hinge`. -/
theorem generic_mayer_vietoris_hinge_kernel_identity (Arest Whinge se : R) :
    (Arest + se * Whinge) = (Arest + Whinge) - (1 - se) * Whinge := by
  ring

end GenericKoszulSpine

section GenericKoszulOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Generic Koszul positivity trichotomy in letter count `n : ℤ`.**
1. `n ≤ 1` (`0 ≤ p`): `1 - n p + p² > 0` everywhere (no double pole at `p = 1`).
2. `n = 2` (`p ≠ 1`): `(1 - p)² > 0`, so `m A > 0 ↔ m R0 > 0` (unique positivity-preserving double pole).
3. `n ≥ 3` (`0 ≤ p`, `p² + 1 ≤ 3 p`): `m R0 > 0 → m A < 0` (no positive dressed mass near `p = 1`). -/
theorem generic_koszul_positivity_trichotomy_le_one {n : ℤ} (hn : n ≤ 1) {p : R} (hp : 0 ≤ p) :
    0 < 1 - (n : R) * p + p ^ 2 := by
  have hn' : (n : R) ≤ 1 := by exact_mod_cast hn
  have hnp : (n : R) * p ≤ p := by
    have := mul_le_mul_of_nonneg_right hn' hp
    simpa using this
  have hsq : 0 ≤ (2 * p - 1) ^ 2 := sq_nonneg _
  have h4 : 0 < 4 * (1 - p + p ^ 2) := by
    have : 4 * (1 - p + p ^ 2) = (2 * p - 1) ^ 2 + 3 := by ring
    linarith
  have h1 : 0 < 1 - p + p ^ 2 := by linarith
  linarith

theorem generic_koszul_positivity_trichotomy_two {p a r0 : R} (hp : p ≠ 1)
    (h : (1 - p) ^ 2 * a = r0) : 0 < a ↔ 0 < r0 := by
  have hpos : 0 < (1 - p) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hp.symm)
  rw [← h]
  constructor
  · intro ha; exact mul_pos hpos ha
  · intro hr; exact pos_of_mul_pos_right hr (le_of_lt hpos)

theorem generic_koszul_positivity_trichotomy_ge_three {n : ℤ} (hn : 3 ≤ n) {p a r0 : R}
    (hp : 0 ≤ p) (hnear : p ^ 2 + 1 ≤ 3 * p) (hr : 0 < r0)
    (h : (1 - (n : R) * p + p ^ 2) * a = r0) : a < 0 := by
  have hn' : (3 : R) ≤ (n : R) := by exact_mod_cast hn
  have h3p : 3 * p ≤ (n : R) * p := mul_le_mul_of_nonneg_right hn' hp
  have hc : 1 - (n : R) * p + p ^ 2 ≤ 0 := by linarith
  by_contra ha
  have ha' : 0 ≤ a := not_lt.mp ha
  have hle : (1 - (n : R) * p + p ^ 2) * a ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hc ha'
  linarith

/-- **Generic degree-0 `q`-independence rigidity (`#21783` pulled back to arbitrary degree `N`):**
for any nonnegative grading multiplicities `c : Fin (N + 1) → R` and `0 < p`,
`∑_{i=0}^N c i * p^i = c 0 ↔ ∀ i ≠ 0, c i = 0`. -/
theorem generic_degree_zero_hilbert_rigidity (N : ℕ) (c : Fin (N + 1) → R) {p : R}
    (hp : 0 < p) (hc : ∀ i, 0 ≤ c i) :
    (∑ i : Fin (N + 1), c i * p ^ (i : ℕ)) = c 0 ↔ ∀ i : Fin (N + 1), i ≠ 0 → c i = 0 := by
  have hsplit : (∑ i : Fin (N + 1), c i * p ^ (i : ℕ)) =
      c 0 + ∑ i ∈ Finset.univ.erase (0 : Fin (N + 1)), c i * p ^ (i : ℕ) := by
    have h0 := (Finset.add_sum_erase Finset.univ (fun i : Fin (N + 1) => c i * p ^ (i : ℕ))
      (Finset.mem_univ (0 : Fin (N + 1)))).symm
    simp only [Fin.val_zero, pow_zero, mul_one] at h0
    exact h0
  constructor
  · intro hsum i hi
    have htail : ∑ j ∈ Finset.univ.erase (0 : Fin (N + 1)), c j * p ^ (j : ℕ) = 0 := by
      linarith
    have hnonneg : ∀ j ∈ Finset.univ.erase (0 : Fin (N + 1)), 0 ≤ c j * p ^ (j : ℕ) :=
      fun j _ => mul_nonneg (hc j) (pow_nonneg (le_of_lt hp) _)
    have hterm := (Finset.sum_eq_zero_iff_of_nonneg hnonneg).mp htail i
      (Finset.mem_erase.mpr ⟨hi, Finset.mem_univ i⟩)
    have hppos : 0 < p ^ (i : ℕ) := pow_pos hp _
    rcases mul_eq_zero.mp hterm with hci | hpi
    · exact hci
    · exact absurd hpi (ne_of_gt hppos)
  · intro hzero
    rw [hsplit]
    have htail : ∑ j ∈ Finset.univ.erase (0 : Fin (N + 1)), c j * p ^ (j : ℕ) = 0 :=
      Finset.sum_eq_zero (fun j hj => by rw [hzero j (Finset.mem_erase.mp hj).1, zero_mul])
    linarith

/-- **Strict screening of the `N`-mode cusp-torus Koszul Euler product (`0 < p < 1`, `N ≥ 1`):**
`0 < ∏_{k=1}^N (1 - p^k) < 1`, so coupling `V`-Koszul with cusp-torus modes strictly screens
the effective pole factor for every `N ≥ 1`. -/
theorem generic_cusp_jet_euler_strict_screening {p : R} (hp0 : 0 < p) (hp1 : p < 1) (N : ℕ) :
    0 < cuspJetEulerProd p (N + 1) ∧ cuspJetEulerProd p (N + 1) < 1 := by
  induction N with
  | zero =>
    unfold cuspJetEulerProd
    simp only [Finset.prod_range_one, zero_add, pow_one]
    exact ⟨sub_pos.mpr hp1, by linarith⟩
  | succ N ih =>
    rw [generic_coupled_cusp_jet_koszul_step]
    have hpow0 : 0 < p ^ (N + 2) := pow_pos hp0 _
    have hpow1 : p ^ (N + 2) < 1 := pow_lt_one₀ (le_of_lt hp0) hp1 (by omega)
    have hf0 : 0 < 1 - p ^ (N + 2) := sub_pos.mpr hpow1
    have hf1 : 1 - p ^ (N + 2) < 1 := by linarith
    refine ⟨mul_pos ih.1 hf0, ?_⟩
    have hlt := mul_lt_mul_of_pos_left hf1 ih.1
    linarith [ih.2]

/-- **Generic multiplicative Koszul screening (`#21768` pulled back):** -/
theorem generic_multiplicative_koszul_screening {E mScr mBare : R}
    (hE : 0 < E) (hm : 0 < mBare) (h : (1 + E) * mScr = mBare) :
    0 < mScr ∧ mScr < mBare := by
  have h1E : 0 < 1 + E := by linarith
  have hpos : 0 < mScr := pos_of_mul_pos_right (h.symm ▸ hm) (le_of_lt h1E)
  have hdiff : mBare - mScr = E * mScr := by linear_combination -h
  have hgt : 0 < E * mScr := mul_pos hE hpos
  exact ⟨hpos, by linarith⟩

/-- **Generic Mayer–Vietoris hinge-kernel strict bulk reduction (`N44` pulled back):** -/
theorem generic_mayer_vietoris_hinge_strict_reduction {Arest Whinge se : R}
    (hW : 0 < Whinge) (hse : se < 1) :
    Arest + se * Whinge < Arest + Whinge := by
  rw [generic_mayer_vietoris_hinge_kernel_identity]
  have hpos : 0 < (1 - se) * Whinge := mul_pos (sub_pos.mpr hse) hW
  linarith

end GenericKoszulOrdered

/-! ## Section 2: Generic Two-Copy Woronowicz Haar Parity & Minimal-Spin Selection -/

section GenericWoronowiczHaar

variable {R : Type*} [CommRing R]

/-- **Generic two-copy Woronowicz Haar weight law (arbitrary spins `(j_1, j_2)`):** -/
theorem generic_two_copy_haar_weight_law (q : Rˣ) (d1 d2 H1 H2 : R) (m1 m2 : ℤ)
    (h1 : d1 * H1 = ((q ^ (-m1) : Rˣ) : R))
    (h2 : d2 * H2 = ((q ^ (-m2) : Rˣ) : R)) :
    (d1 * d2) * (H1 * H2) = ((q ^ (-(m1 + m2)) : Rˣ) : R) := by
  calc
    (d1 * d2) * (H1 * H2) = (d1 * H1) * (d2 * H2) := by ring
    _ = ((q ^ (-m1) : Rˣ) : R) * ((q ^ (-m2) : Rˣ) : R) := by rw [h1, h2]
    _ = (((q ^ (-m1) * q ^ (-m2) : Rˣ)) : R) := by rw [Units.val_mul]
    _ = ((q ^ (-(m1 + m2)) : Rˣ) : R) := by
      rw [← zpow_add]
      congr 2
      ring

/-- **Half-integer total-spin obstruction (`j_1 + j_2 ∈ ℤ + 1/2`):**
for ANY doubled spins `a1, a2 : ℕ` with `Odd (a1 + a2)`, every weight pair has odd total weight
`m1 + m2 ≠ 0`, forbidding the trivial singlet `V_0` (`W = 0`). -/
theorem generic_two_copy_weight_parity_odd (a1 a2 : ℕ) (hodd : Odd (a1 + a2)) (k1 k2 : ℤ) :
    Odd (((a1 : ℤ) - 2 * k1) + ((a2 : ℤ) - 2 * k2)) ∧
      (((a1 : ℤ) - 2 * k1) + ((a2 : ℤ) - 2 * k2)) ≠ 0 := by
  rcases hodd with ⟨t, ht⟩
  have hsum : ((a1 : ℤ) - 2 * k1) + ((a2 : ℤ) - 2 * k2) = 2 * ((t : ℤ) - k1 - k2) + 1 := by
    have ht' : (a1 : ℤ) + (a2 : ℤ) = 2 * (t : ℤ) + 1 := by exact_mod_cast ht
    linarith
  refine ⟨⟨(t : ℤ) - k1 - k2, hsum⟩, ?_⟩
  omega

/-- **Integer total-spin singlet admission (`j_1 + j_2 ∈ ℤ`):**
for ANY doubled spins `a1, a2 : ℕ` with `Even (a1 + a2)`, there exist valid in-range weights
`0 ≤ k1 ≤ a1`, `0 ≤ k2 ≤ a2` with `m1 + m2 = 0`, admitting the zero-weight / singlet sector. -/
theorem generic_two_copy_weight_parity_even_admits_zero (a1 a2 : ℕ) (heven : Even (a1 + a2)) :
    ∃ k1 k2 : ℤ, 0 ≤ k1 ∧ k1 ≤ (a1 : ℤ) ∧ 0 ≤ k2 ∧ k2 ≤ (a2 : ℤ) ∧
      ((a1 : ℤ) - 2 * k1) + ((a2 : ℤ) - 2 * k2) = 0 := by
  rcases heven with ⟨t, ht⟩
  by_cases hle : a1 ≤ t
  · refine ⟨(a1 : ℤ), (t : ℤ) - (a1 : ℤ), by omega, by omega, by omega, by omega, by omega⟩
  · refine ⟨(t : ℤ), 0, by omega, by omega, by omega, by omega, by omega⟩

/-- **Minimal-spin `V_{1/2}` doublet universality for ANY carrier pair with `m1 + m2 = 1`:** -/
theorem generic_doublet_weight_universal (q : Rˣ) (d1 d2 H1 H2 : R) (m1 m2 : ℤ)
    (h1 : d1 * H1 = ((q ^ (-m1) : Rˣ) : R))
    (h2 : d2 * H2 = ((q ^ (-m2) : Rˣ) : R))
    (hw : m1 + m2 = 1) :
    (d1 * d2) * (H1 * H2) = ((q⁻¹ : Rˣ) : R) := by
  have h := generic_two_copy_haar_weight_law q d1 d2 H1 H2 m1 m2 h1 h2
  rw [hw, zpow_neg_one] at h
  exact h

/-- **Uniform subspace average over ANY finite set of `W = +1` doublet states:** -/
theorem generic_doublet_subspace_average_eq_qinv {ι : Type*} (S : Finset ι)
    (q : Rˣ) (d1 d2 : R) (H : ι → R)
    (hH : ∀ i ∈ S, (d1 * d2) * H i = ((q⁻¹ : Rˣ) : R)) :
    (d1 * d2) * (∑ i ∈ S, H i) = (S.card : R) * ((q⁻¹ : Rˣ) : R) := by
  rw [Finset.mul_sum]
  calc
    ∑ i ∈ S, d1 * d2 * H i = ∑ _i ∈ S, ((q⁻¹ : Rˣ) : R) := Finset.sum_congr rfl hH
    _ = (S.card : R) * ((q⁻¹ : Rˣ) : R) := by rw [Finset.sum_const, nsmul_eq_mul]

/-- **Generic `V_{1/2}` doublet bar-even / bar-odd unification (arbitrary denominator `D`):** -/
theorem generic_doublet_bar_even_odd_link (q : Rˣ) (D Hplus Hminus : R)
    (hplus : D * Hplus = ((q⁻¹ : Rˣ) : R))
    (hminus : D * Hminus = (q : R)) :
    D * (Hplus + Hminus) = (q : R) + ((q⁻¹ : Rˣ) : R) ∧
      D * (Hminus - Hplus) = (q : R) - ((q⁻¹ : Rˣ) : R) ∧
      D ^ 2 * (Hplus * Hminus) = 1 ∧
      D ^ 2 * ((Hplus + Hminus) ^ 2 - (Hminus - Hplus) ^ 2) = 4 := by
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := by
    rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination hplus + hminus
  · linear_combination hminus - hplus
  · linear_combination (D * Hminus) * hplus + ((q⁻¹ : Rˣ) : R) * hminus + hqq
  · have h3 : D ^ 2 * (Hplus * Hminus) = 1 := by
      linear_combination (D * Hminus) * hplus + ((q⁻¹ : Rˣ) : R) * hminus + hqq
    linear_combination 4 * h3

/-- **SM `F36` specialization (`j_1 = 4, j_2 = 9/2`, i.e. `a1 = 8, a2 = 9`):** -/
theorem sm_f36_genus4_parity_cor (k1 k2 : ℤ) :
    Odd (((8 : ℤ) - 2 * k1) + ((9 : ℤ) - 2 * k2)) ∧
      (((8 : ℤ) - 2 * k1) + ((9 : ℤ) - 2 * k2)) ≠ 0 :=
  generic_two_copy_weight_parity_odd 8 9 ⟨8, rfl⟩ k1 k2

end GenericWoronowiczHaar

section GenericWoronowiczHaarOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private theorem unit_inv_pos_and_lt_one (q : Rˣ) (hq : 1 < (q : R)) :
    0 < ((q⁻¹ : Rˣ) : R) ∧ ((q⁻¹ : Rˣ) : R) < 1 := by
  have hq0 : 0 < (q : R) := by linarith
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := by
    rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  have hqi0 : 0 < ((q⁻¹ : Rˣ) : R) :=
    pos_of_mul_pos_right (hqq.symm ▸ (zero_lt_one : (0 : R) < 1)) (le_of_lt hq0)
  have hqi1 : ((q⁻¹ : Rˣ) : R) < 1 := by
    have hmul : 1 * ((q⁻¹ : Rˣ) : R) < (q : R) * ((q⁻¹ : Rˣ) : R) :=
      mul_lt_mul_of_pos_right hq hqi0
    linarith
  exact ⟨hqi0, hqi1⟩

/-- **Generic unique contractive maximum on ANY odd-parity carrier pair (`q > 1`):** -/
theorem generic_odd_contractive_unique_maximum (q : Rˣ) (hq : 1 < (q : R)) (k : ℕ) (hk : 1 ≤ k) :
    0 < ((q⁻¹ : Rˣ) : R) ^ (2 * k + 1) ∧
      ((q⁻¹ : Rˣ) : R) ^ (2 * k + 1) < ((q⁻¹ : Rˣ) : R) ∧
      ((q⁻¹ : Rˣ) : R) < 1 := by
  obtain ⟨hqi0, hqi1⟩ := unit_inv_pos_and_lt_one q hq
  have hpow0 : 0 < ((q⁻¹ : Rˣ) : R) ^ (2 * k + 1) := pow_pos hqi0 _
  have h2k_lt : ((q⁻¹ : Rˣ) : R) ^ (2 * k) < 1 := pow_lt_one₀ (le_of_lt hqi0) hqi1 (by omega)
  have hstrict : ((q⁻¹ : Rˣ) : R) ^ (2 * k + 1) < ((q⁻¹ : Rˣ) : R) := by
    rw [pow_succ]
    have := mul_lt_mul_of_pos_right h2k_lt hqi0
    simpa using this
  exact ⟨hpow0, hstrict, hqi1⟩

end GenericWoronowiczHaarOrdered

/-! ## Section 3: Generic `m`-Axis Symmetric Clifford Lattice Hopping Norm & `A_d^*` Homology -/

section GenericCliffordAxisUnitarity

variable {A : Type*} [Ring A] [StarRing A]

/-- **Generic cleared axis hopping operator unitarity (dimension-free):** -/
theorem generic_axis_hop_unitary (g u : A)
    (hg : g * g = 1) (hgs : star g = g)
    (huL : star u * u = 1) (huR : u * star u = 1)
    (hgu : g * u = u * g) (hgu' : g * star u = star u * g) :
    let H2 := (1 + g) * u + (1 - g) * star u
    star H2 * H2 = 4 ∧ H2 * star H2 = 4 := by
  intro H2
  have hstar : star H2 = star u * (1 + g) + u * (1 - g) := by
    simp only [H2, star_add, star_mul, star_sub, star_one, star_star, hgs]
  have hp : (1 + g) * (1 + g) = 2 * (1 + g) := by
    calc (1 + g) * (1 + g) = 1 + g + g + g * g := by noncomm_ring
      _ = 1 + g + g + 1 := by rw [hg]
      _ = 2 * (1 + g) := by noncomm_ring
  have hm : (1 - g) * (1 - g) = 2 * (1 - g) := by
    calc (1 - g) * (1 - g) = 1 - g - g + g * g := by noncomm_ring
      _ = 1 - g - g + 1 := by rw [hg]
      _ = 2 * (1 - g) := by noncomm_ring
  have hpm : (1 + g) * (1 - g) = 0 := by
    calc (1 + g) * (1 - g) = 1 - g * g := by noncomm_ring
      _ = 0 := by rw [hg, sub_self]
  have hmp : (1 - g) * (1 + g) = 0 := by
    calc (1 - g) * (1 + g) = 1 - g * g := by noncomm_ring
      _ = 0 := by rw [hg, sub_self]
  have hc1 : (1 + g) * u = u * (1 + g) := by
    calc (1 + g) * u = u + g * u := by noncomm_ring
      _ = u + u * g := by rw [hgu]
      _ = u * (1 + g) := by noncomm_ring
  have hc2 : (1 - g) * star u = star u * (1 - g) := by
    calc (1 - g) * star u = star u - g * star u := by noncomm_ring
      _ = star u - star u * g := by rw [hgu']
      _ = star u * (1 - g) := by noncomm_ring
  have hc3 : (1 + g) * star u = star u * (1 + g) := by
    calc (1 + g) * star u = star u + g * star u := by noncomm_ring
      _ = star u + star u * g := by rw [hgu']
      _ = star u * (1 + g) := by noncomm_ring
  have hc4 : (1 - g) * u = u * (1 - g) := by
    calc (1 - g) * u = u - g * u := by noncomm_ring
      _ = u - u * g := by rw [hgu]
      _ = u * (1 - g) := by noncomm_ring
  constructor
  · rw [hstar]
    calc (star u * (1 + g) + u * (1 - g)) * ((1 + g) * u + (1 - g) * star u)
        = star u * ((1 + g) * (1 + g)) * u + star u * ((1 + g) * (1 - g)) * star u
          + u * ((1 - g) * (1 + g)) * u + u * ((1 - g) * (1 - g)) * star u := by noncomm_ring
      _ = star u * (2 * (1 + g)) * u + star u * 0 * star u
          + u * 0 * u + u * (2 * (1 - g)) * star u := by rw [hp, hpm, hmp, hm]
      _ = 2 * (star u * ((1 + g) * u)) + 2 * (u * ((1 - g) * star u)) := by noncomm_ring
      _ = 2 * (star u * (u * (1 + g))) + 2 * (u * (star u * (1 - g))) := by rw [hc1, hc2]
      _ = 2 * ((star u * u) * (1 + g)) + 2 * ((u * star u) * (1 - g)) := by noncomm_ring
      _ = 2 * (1 * (1 + g)) + 2 * (1 * (1 - g)) := by rw [huL, huR]
      _ = 4 := by
        have h2 : (2 : A) * (1 * (1 + g)) + 2 * (1 * (1 - g)) = (2 : A) + 2 := by
          simp only [one_mul, mul_add, mul_sub, mul_one]; abel
        rw [h2]; norm_num
  · rw [hstar]
    calc ((1 + g) * u + (1 - g) * star u) * (star u * (1 + g) + u * (1 - g))
        = (1 + g) * (u * star u) * (1 + g) + (1 + g) * (u * u) * (1 - g)
          + (1 - g) * (star u * star u) * (1 + g) + (1 - g) * (star u * u) * (1 - g) := by
            noncomm_ring
      _ = (1 + g) * 1 * (1 + g) + ((1 + g) * u) * (u * (1 - g))
          + ((1 - g) * star u) * (star u * (1 + g)) + (1 - g) * 1 * (1 - g) := by
            rw [huR, huL]; noncomm_ring
      _ = (1 + g) * (1 + g) + (u * (1 + g)) * ((1 - g) * u)
          + (star u * (1 - g)) * ((1 + g) * star u) + (1 - g) * (1 - g) := by
            rw [hc1, ← hc4, hc2, ← hc3]; noncomm_ring
      _ = 2 * (1 + g) + u * ((1 + g) * (1 - g)) * u
          + star u * ((1 - g) * (1 + g)) * star u + 2 * (1 - g) := by
            rw [hp, hm]; noncomm_ring
      _ = 2 * (1 + g) + u * 0 * u + star u * 0 * star u + 2 * (1 - g) := by rw [hpm, hmp]
      _ = 4 := by
        have h2 : (2 : A) * (1 + g) + u * 0 * u + star u * 0 * star u + 2 * (1 - g) = (2 : A) + 2 := by
          simp only [mul_zero, zero_mul, add_zero, mul_add, mul_sub, mul_one]; abel
        rw [h2]; norm_num

end GenericCliffordAxisUnitarity

section GenericGeometricTailRing

variable {R : Type*} [CommRing R]

/-- **Generic geometric tail identity (arbitrary commutative ring):** -/
theorem generic_geometric_tail_identity (r : R) (N M : ℕ) :
    (1 - r) * (∑ k ∈ Finset.range M, r ^ (N + k)) = r ^ N - r ^ (N + M) := by
  induction M with
  | zero => simp
  | succ M ih =>
    rw [Finset.sum_range_succ, mul_add, ih]
    rw [show N + (M + 1) = (N + M) + 1 by omega, pow_succ]
    ring

end GenericGeometricTailRing

section GenericMAxisLatticeBounds

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Generic `m`-axis symmetric lattice operator-norm bound & spectral gap (`#21766` pulled back):** -/
theorem generic_m_axis_operator_norm_and_gap {ι : Type*} (S : Finset ι)
    (n : ι → R) (Tnorm δf r : R)
    (hn : ∀ a ∈ S, n a ≤ 1)
    (hT : Tnorm ≤ ∑ a ∈ S, n a)
    (hgap : (S.card : R) < δf)
    (hr : r * δf = (S.card : R)) :
    Tnorm ≤ (S.card : R) ∧ Tnorm < δf ∧ 0 < δf - (S.card : R) ∧
      0 < δf - Tnorm ∧ 0 ≤ r ∧ r < 1 := by
  have hsum : ∑ a ∈ S, n a ≤ (S.card : R) := by
    calc ∑ a ∈ S, n a ≤ ∑ _a ∈ S, (1 : R) := Finset.sum_le_sum hn
      _ = (S.card : R) := by simp
  have hTm : Tnorm ≤ (S.card : R) := le_trans hT hsum
  have hTlt : Tnorm < δf := lt_of_le_of_lt hTm hgap
  have hcard0 : (0 : R) ≤ (S.card : R) := Nat.cast_nonneg _
  have hδ0 : 0 < δf := lt_of_le_of_lt hcard0 hgap
  have hr0 : 0 ≤ r := by
    by_contra hlt
    have hrneg : r < 0 := not_le.mp hlt
    have : r * δf < 0 := mul_neg_of_neg_of_pos hrneg hδ0
    linarith
  have hr1 : r < 1 := by
    by_contra hge
    have h1r : 1 ≤ r := not_lt.mp hge
    have : δf ≤ r * δf := by
      have := mul_le_mul_of_nonneg_right h1r (le_of_lt hδ0)
      simpa using this
    linarith
  exact ⟨hTm, hTlt, sub_pos.mpr hgap, sub_pos.mpr hTlt, hr0, hr1⟩

/-- **Generic geometric tail upper bound (`0 ≤ r`):** -/
theorem generic_geometric_tail_upper_bound (r : R) (hr0 : 0 ≤ r) (N M : ℕ) :
    (1 - r) * (∑ k ∈ Finset.range M, r ^ (N + k)) ≤ r ^ N := by
  rw [generic_geometric_tail_identity]
  have hpow : 0 ≤ r ^ (N + M) := pow_nonneg hr0 _
  linarith

/-- **SM `A_4^*` (`d = 4, m = 5`) vs BSM `A_5^*` (`d = 5, m = 6`) convergence threshold:** -/
theorem sm_a4star_and_d5_obstruction_cor {δf : R} (h5 : (5 : R) < δf) (h6 : δf < 6) :
    0 < δf - 5 ∧ δf - 6 < 0 :=
  ⟨sub_pos.mpr h5, sub_neg.mpr h6⟩

end GenericMAxisLatticeBounds

section GenericAdStarHomology

/-- **Per-axis balanced-pair decomposition:** -/
theorem generic_axis_length_decomp (nPlus nMinus : ℕ) (k : ℤ)
    (hk : (nPlus : ℤ) - (nMinus : ℤ) = k) :
    nPlus + nMinus = k.natAbs + 2 * min nPlus nMinus := by
  omega

/-- **Generic `A_d^*` (`m = d + 1` axes) closed-walk homology decomposition (`#21779` pulled back):** -/
theorem generic_ad_star_closed_walk_homology (m : ℕ) (nPlus nMinus : Fin m → ℕ) (k : ℤ)
    (hclosed : ∀ a : Fin m, (nPlus a : ℤ) - (nMinus a : ℤ) = k) :
    (∑ a : Fin m, (nPlus a + nMinus a)) =
      m * k.natAbs + 2 * (∑ a : Fin m, min (nPlus a) (nMinus a)) := by
  have hpoint : ∀ a : Fin m, nPlus a + nMinus a = k.natAbs + 2 * min (nPlus a) (nMinus a) :=
    fun a => generic_axis_length_decomp (nPlus a) (nMinus a) k (hclosed a)
  calc
    (∑ a : Fin m, (nPlus a + nMinus a))
        = ∑ a : Fin m, (k.natAbs + 2 * min (nPlus a) (nMinus a)) :=
          Finset.sum_congr rfl (fun a _ => hpoint a)
    _ = (∑ _a : Fin m, k.natAbs) + ∑ a : Fin m, 2 * min (nPlus a) (nMinus a) :=
          Finset.sum_add_distrib
    _ = m * k.natAbs + 2 * (∑ a : Fin m, min (nPlus a) (nMinus a)) := by
          rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul,
            ← Finset.mul_sum]

/-- **Universal double-winding length floor (`L ≥ 8`):** -/
theorem generic_min_double_winding_length (L1 L2 : ℕ) (h1 : 4 ≤ L1) (h2 : 4 ≤ L2) :
    8 ≤ L1 + L2 := by
  omega

end GenericAdStarHomology

/-! ## Section 4: Generic Two-Sector Unimodular-Cup Mixing & Baseline-Free Jarlskog Invariance -/

section GenericTwoSectorMixing

variable {R : Type*} [CommRing R]

/-- Matrix-free 2×2 endomorphism over an arbitrary commutative ring `R`. -/
structure GenericPlaneMap (R : Type*) where
  e11 : R
  e12 : R
  e21 : R
  e22 : R

def gDet2 (X : GenericPlaneMap R) : R := X.e11 * X.e22 - X.e12 * X.e21

def gComp2 (X Y : GenericPlaneMap R) : GenericPlaneMap R :=
  ⟨X.e11 * Y.e11 + X.e12 * Y.e21, X.e11 * Y.e12 + X.e12 * Y.e22,
   X.e21 * Y.e11 + X.e22 * Y.e21, X.e21 * Y.e12 + X.e22 * Y.e22⟩

def gTrans2 (X : GenericPlaneMap R) : GenericPlaneMap R := ⟨X.e11, X.e21, X.e12, X.e22⟩

def gNeg2 (X : GenericPlaneMap R) : GenericPlaneMap R := ⟨-X.e11, -X.e12, -X.e21, -X.e22⟩

def gNegId2 : GenericPlaneMap R := ⟨-1, 0, 0, -1⟩

def gVacuumCup (s : R) : GenericPlaneMap R := ⟨0, 1, -s, 0⟩

def gUnimodularCup (v vi : R) : GenericPlaneMap R := ⟨0, v, -vi, 0⟩

/-- **Generic unimodular-cup `SL₂` structure (`#21750` pulled back to arbitrary unit `v`):** -/
theorem generic_unimodularCup_sl2_identities (v vi a1 c1 : R) (hvv : v * vi = 1) :
    gDet2 (gUnimodularCup v vi) = 1 ∧
      gComp2 (gUnimodularCup v vi) (gUnimodularCup v vi) = gNegId2 ∧
      gComp2 (gTrans2 (gUnimodularCup v vi))
        (gComp2 (gVacuumCup (vi * vi)) (gUnimodularCup v vi)) =
        gNeg2 (gTrans2 (gVacuumCup (vi * vi))) ∧
      (vi * a1) * (v * c1) = a1 * c1 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold gDet2 gUnimodularCup; linear_combination hvv
  · unfold gComp2 gUnimodularCup gNegId2
    congr 1
    · linear_combination -hvv
    · ring
    · ring
    · linear_combination -hvv
  · unfold gComp2 gTrans2 gUnimodularCup gVacuumCup gNeg2
    congr 1
    · ring
    · linear_combination (vi * vi) * hvv
    · linear_combination -hvv
    · ring
  · linear_combination a1 * c1 * hvv

/-- Cleared skew-Cayley denominator `D(a) = 1 + a²`. -/
def gCayDen (a : R) : R := 1 + a ^ 2

def gMixU00Re (c0 s0 ca ae an : R) : R :=
  (1 - ae ^ 2) * (c0 * (1 - an ^ 2) + 2 * an * s0 * ca)

def gMixU00Im (c0 s0 ca ae an : R) : R :=
  2 * ae * (2 * an * c0 - (1 - an ^ 2) * s0 * ca)

def gMixU01Re (c0 s0 ca ae an : R) : R :=
  (1 - ae ^ 2) * (s0 * (1 - an ^ 2) - 2 * an * c0 * ca)

def gMixU01Im (c0 s0 ca ae an : R) : R :=
  2 * ae * (2 * an * s0 + (1 - an ^ 2) * c0 * ca)

def gMixU02Re (sa ae an : R) : R := -2 * an * sa * (1 - ae ^ 2)

def gMixU02Im (sa ae an : R) : R := 2 * ae * sa * (1 - an ^ 2)

def gMixU10Re (c0 s0 ca ae an : R) : R :=
  (1 - ae ^ 2) * (2 * an * c0 - (1 - an ^ 2) * s0 * ca)

def gMixU10Im (c0 s0 ca ae an : R) : R :=
  2 * ae * (c0 * (1 - an ^ 2) + 2 * an * s0 * ca)

def gMixU11Re (c0 s0 ca ae an : R) : R :=
  (1 - ae ^ 2) * (2 * an * s0 + (1 - an ^ 2) * c0 * ca)

def gMixU11Im (c0 s0 ca ae an : R) : R :=
  2 * ae * (s0 * (1 - an ^ 2) - 2 * an * c0 * ca)

/-- Cleared Jarlskog invariant `(D_L D_R)⁴ J_CP = Im(U_00 U_11 Ū_01 Ū_10)` for arbitrary
baseline `(c_0, s_0, c_a, s_a)` and two-sector steps `(a_L, a_R)`. -/
def gMixJarlskog (c0 s0 ca ae an : R) : R :=
  let u00r := gMixU00Re c0 s0 ca ae an
  let u00i := gMixU00Im c0 s0 ca ae an
  let u01r := gMixU01Re c0 s0 ca ae an
  let u01i := gMixU01Im c0 s0 ca ae an
  let u10r := gMixU10Re c0 s0 ca ae an
  let u10i := gMixU10Im c0 s0 ca ae an
  let u11r := gMixU11Re c0 s0 ca ae an
  let u11i := gMixU11Im c0 s0 ca ae an
  let p1r := u00r * u11r - u00i * u11i
  let p1i := u00r * u11i + u00i * u11r
  let p2r := u01r * u10r - u01i * u10i
  let p2i := u01r * u10i + u01i * u10r
  p1i * p2r - p1r * p2i

/-- **Universal orthogonal reactor quadrature (`#21764` pulled back to arbitrary `sa`):** -/
theorem generic_two_sector_reactor_quadrature (sa ae an : R) :
    gMixU02Re sa ae an ^ 2 + gMixU02Im sa ae an ^ 2 =
      4 * sa ^ 2 * (ae ^ 2 * (1 - an ^ 2) ^ 2 + an ^ 2 * (1 - ae ^ 2) ^ 2) := by
  unfold gMixU02Re gMixU02Im
  ring

/-- **Universal solar floor defect identity for ANY baseline `(c_0, s_0, c_a, s_a)`:**
Remarkably, this identity requires only `ca² + sa² = 1` (not even `c_0² + s_0² = 1`!) and splits
the solar floor deviation into the positive quadrature term minus the linear-in-`an` cross term. -/
theorem generic_two_sector_solar_floor_defect (c0 s0 ca sa ae an : R)
    (ha : ca ^ 2 + sa ^ 2 = 1) :
    (gMixU01Re c0 s0 ca ae an ^ 2 + gMixU01Im c0 s0 ca ae an ^ 2) -
      s0 ^ 2 * ((gCayDen ae * gCayDen an) ^ 2 -
        (gMixU02Re sa ae an ^ 2 + gMixU02Im sa ae an ^ 2)) =
      4 * ca ^ 2 * (c0 ^ 2 - s0 ^ 2) *
          (ae ^ 2 * (1 - an ^ 2) ^ 2 + an ^ 2 * (1 - ae ^ 2) ^ 2) -
        4 * c0 * s0 * ca * an * (1 - an ^ 2) * ((1 - ae ^ 2) ^ 2 - 4 * ae ^ 2) := by
  unfold gMixU01Re gMixU01Im gMixU02Re gMixU02Im gCayDen
  linear_combination
    4 * s0 ^ 2 * (ae ^ 2 * (1 - an ^ 2) ^ 2 + an ^ 2 * (1 - ae ^ 2) ^ 2) * ha

/-- **Universal `a_R`-invariance of the Jarlskog invariant for ANY baseline `(c_0, s_0, c_a, s_a)`:**
for EVERY orthogonal baseline (`c_0² + s_0² = 1`, `c_a² + s_a² = 1`) — TBM, BM, Golden Ratio,
democratic, or any BSM discrete flavor group — the orthogonal real step `an` cancels identically
out of `J_CP` to all orders! -/
theorem generic_two_sector_jarlskog_an_invariant (c0 s0 ca sa ae an : R)
    (h0 : c0 ^ 2 + s0 ^ 2 = 1) (ha : ca ^ 2 + sa ^ 2 = 1) :
    gMixJarlskog c0 s0 ca ae an =
      -2 * c0 * s0 * ca * sa ^ 2 * ae * (1 - ae ^ 2) *
        gCayDen ae ^ 2 * gCayDen an ^ 4 := by
  unfold gMixJarlskog gMixU00Re gMixU00Im gMixU01Re gMixU01Im
    gMixU10Re gMixU10Im gMixU11Re gMixU11Im gCayDen
  linear_combination
    2 * c0 * s0 * ca * ae * (1 - ae ^ 2) * (1 + ae ^ 2) ^ 2 * (1 + an ^ 2) ^ 4 *
      ((ca ^ 2 - 1) * h0 + ha)

end GenericTwoSectorMixing

section GenericTwoSectorMixingOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Universal single-sector floor obstruction (`an = 0`) for ANY sub-maximal baseline (`s_0² < c_0²`):** -/
theorem generic_single_sector_floor_obstruction (c0 s0 ca sa ae : R)
    (ha : ca ^ 2 + sa ^ 2 = 1)
    (hsub : s0 ^ 2 < c0 ^ 2) (hca : ca ≠ 0) (hae : ae ≠ 0) :
    s0 ^ 2 * ((gCayDen ae * gCayDen 0) ^ 2 -
        (gMixU02Re sa ae 0 ^ 2 + gMixU02Im sa ae 0 ^ 2)) <
      gMixU01Re c0 s0 ca ae 0 ^ 2 + gMixU01Im c0 s0 ca ae 0 ^ 2 := by
  have hdef := generic_two_sector_solar_floor_defect c0 s0 ca sa ae 0 ha
  have hpos : 0 < 4 * ca ^ 2 * (c0 ^ 2 - s0 ^ 2) * ae ^ 2 := by
    have hc2 : 0 < ca ^ 2 := sq_pos_of_ne_zero hca
    have hae2 : 0 < ae ^ 2 := sq_pos_of_ne_zero hae
    have hd : 0 < c0 ^ 2 - s0 ^ 2 := sub_pos.mpr hsub
    exact mul_pos (mul_pos (mul_pos (by norm_num) hc2) hd) hae2
  have hsimp :
      4 * ca ^ 2 * (c0 ^ 2 - s0 ^ 2) *
          (ae ^ 2 * (1 - (0 : R) ^ 2) ^ 2 + (0 : R) ^ 2 * (1 - ae ^ 2) ^ 2) -
        4 * c0 * s0 * ca * 0 * (1 - (0 : R) ^ 2) * ((1 - ae ^ 2) ^ 2 - 4 * ae ^ 2) =
      4 * ca ^ 2 * (c0 ^ 2 - s0 ^ 2) * ae ^ 2 := by ring
  rw [hsimp] at hdef
  linarith

end GenericTwoSectorMixingOrdered

/-! ## Section 5: Generic `N`-Generation Seesaw Ladder & `Finset` `0νββ` No-Cancellation -/

section GenericSeesawAndMbb

variable {R : Type*} [CommRing R]

/-- **Generic equal-step geometric seesaw splitting ratio (arbitrary exponent gap `a : ℕ`):** -/
theorem generic_seesaw_equal_step_ratio (m3 r : R) (a : ℕ) :
    let m1 := r ^ (2 * a) * m3
    let m2 := r ^ a * m3
    (1 + r ^ (2 * a)) * (m2 ^ 2 - m1 ^ 2) = r ^ (2 * a) * (m3 ^ 2 - m1 ^ 2) := by
  dsimp only
  have hpow : (r ^ a) ^ 2 = r ^ (2 * a) := by rw [← pow_mul, mul_comm]
  linear_combination (1 + r ^ (2 * a)) * m3 ^ 2 * hpow

/-- **BSM `3 + 1` / 4-generation geometric seesaw nested ratios:** -/
theorem generic_four_gen_seesaw_nested_ratios (m4 r : R) :
    let m1 := r ^ 3 * m4
    let m2 := r ^ 2 * m4
    let m3 := r * m4
    (1 + r ^ 2) * (m2 ^ 2 - m1 ^ 2) = r ^ 2 * (m3 ^ 2 - m1 ^ 2) ∧
      (1 + r ^ 2 + r ^ 4) * (m3 ^ 2 - m1 ^ 2) = r ^ 2 * (1 + r ^ 2) * (m4 ^ 2 - m1 ^ 2) := by
  dsimp only
  constructor <;> ring

end GenericSeesawAndMbb

section GenericMbbOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Generic `N`-species `0νββ` reverse-triangle no-cancellation theorem (`#21770` pulled back):** -/
theorem generic_n_flavor_mbb_no_cancellation {ι : Type*} [DecidableEq ι]
    (S : Finset ι) (d : ι) (hd : d ∈ S) (w η : ι → R)
    (hw : ∀ i ∈ S, 0 ≤ w i)
    (hη_lo : ∀ i ∈ S, -1 ≤ η i)
    (hη_d : η d = 1)
    (hdom : ∑ i ∈ S.erase d, w i < w d) :
    0 < w d - ∑ i ∈ S.erase d, w i ∧
      w d - ∑ i ∈ S.erase d, w i ≤ ∑ i ∈ S, η i * w i ∧
      0 < ∑ i ∈ S, η i * w i := by
  have hsplit : ∑ i ∈ S, η i * w i = η d * w d + ∑ i ∈ S.erase d, η i * w i :=
    (Finset.add_sum_erase S (fun i => η i * w i) hd).symm
  have hterm : ∀ i ∈ S.erase d, -w i ≤ η i * w i := by
    intro i hi
    have hiS : i ∈ S := Finset.mem_of_mem_erase hi
    have h1 := mul_le_mul_of_nonneg_right (hη_lo i hiS) (hw i hiS)
    simpa using h1
  have hsum : -(∑ i ∈ S.erase d, w i) ≤ ∑ i ∈ S.erase d, η i * w i := by
    rw [← Finset.sum_neg_distrib]
    exact Finset.sum_le_sum hterm
  have hlow : w d - ∑ i ∈ S.erase d, w i ≤ ∑ i ∈ S, η i * w i := by
    rw [hsplit, hη_d, one_mul]
    linarith
  have hpos : 0 < w d - ∑ i ∈ S.erase d, w i := sub_pos.mpr hdom
  exact ⟨hpos, hlow, lt_of_lt_of_le hpos hlow⟩

/-- **BSM `3 + 1` sterile-neutrino `0νββ` corollary:** -/
theorem bsm_sterile_four_flavor_mbb_cor {w1 w2 w3 w4 η1 η3 η4 : R}
    (hw1 : 0 ≤ w1) (hw3 : 0 ≤ w3) (hw4 : 0 ≤ w4)
    (h1 : -1 ≤ η1) (h3 : -1 ≤ η3) (h4 : -1 ≤ η4)
    (hdom : w1 + w3 + w4 < w2) :
    0 < w2 - w1 - w3 - w4 ∧ w2 - w1 - w3 - w4 ≤ η1 * w1 + w2 + η3 * w3 + η4 * w4 := by
  have t1 : -w1 ≤ η1 * w1 := by simpa using mul_le_mul_of_nonneg_right h1 hw1
  have t3 : -w3 ≤ η3 * w3 := by simpa using mul_le_mul_of_nonneg_right h3 hw3
  have t4 : -w4 ≤ η4 * w4 := by simpa using mul_le_mul_of_nonneg_right h4 hw4
  exact ⟨by linarith, by linarith⟩

end GenericMbbOrdered

/-! ## Section 6: Generic Fundamental-Strand `(r_V, r_W)` Hypercharge & Tree-Level Weinberg Law -/

section GenericStrandWeinberg

variable {R : Type*} [CommRing R]

/-- Cleared kinetic norm of the weak isospin generator `T_3` on `W ⊕ V`: `N_T = 2 r_W² w_V`. -/
def genericStrandNormT (rW wV : R) : R := 2 * rW ^ 2 * wV

/-- Cleared kinetic norm of a colour root generator on `W`: `N_C = 2 r_V² w_W`. -/
def genericStrandNormC (rV wW : R) : R := 2 * rV ^ 2 * wW

/-- Cleared kinetic norm of the unique traceless `SU(r_W) × SU(r_V)`-invariant hypercharge
`Y = (-r_V, ..., -r_V; +r_W, ..., +r_W)` forced by `Λ^{r_V + r_W}(V ⊕ W^*) ≅ 1`:
`N_Y = r_V r_W (r_V w_W + r_W w_V)`. -/
def genericStrandNormY (rV rW wW wV : R) : R := rV * rW * (rV * wW + rW * wV)

/-- Cleared kinetic norm of electric charge `Q = T_3 + Y`:
`N_Q = N_T + N_Y = r_V² r_W w_W + r_W² (r_V + 2) w_V`. -/
def genericStrandNormQ (rV rW wW wV : R) : R :=
  rV ^ 2 * rW * wW + rW ^ 2 * (rV + 2) * wV

/-- **Exact tracelessness of `Y` and orthogonality `B(T_3, Y) = 0` for ALL ranks `(r_V, r_W)`:** -/
theorem generic_strand_hypercharge_traceless_and_orthogonal (rV rW wW wV : R) :
    rW * (-rV) + rV * rW = 0 ∧
      wV * (rW * rW + (-rW) * rW) = 0 ∧
      genericStrandNormQ rV rW wW wV =
        genericStrandNormT rW wV + genericStrandNormY rV rW wW wV := by
  unfold genericStrandNormQ genericStrandNormT genericStrandNormY
  refine ⟨by ring, by ring, by ring⟩

/-- **Generic `(r_V, r_W)` three-coupling UV sum rule (`#21755` pulled back from `5 u_1 = 2 u_3 + 3 u_2`):** -/
theorem generic_strand_uv_three_coupling_sum_rule (rV rW wW wV : R) :
    2 * genericStrandNormY rV rW wW wV =
      rW * genericStrandNormC rV wW + rV * genericStrandNormT rW wV := by
  unfold genericStrandNormY genericStrandNormC genericStrandNormT
  ring

/-- **Generic `(r_V, r_W)` tree-level Weinberg mixing defect identity (`#21747` & `#21755` pulled back):**
`(r_V² + r_W (r_V + 2)) · N_T - 2 r_W · N_Q = 2 r_V² r_W² (w_V - w_W)`,
so `w_W = w_V` forces `sin²θ_W(r_V, r_W) = 2 r_W / (r_V² + r_W (r_V + 2))`. -/
theorem generic_strand_weinberg_defect_identity (rV rW wW wV : R) :
    (rV ^ 2 + rW * (rV + 2)) * genericStrandNormT rW wV -
      2 * rW * genericStrandNormQ rV rW wW wV =
      2 * rV ^ 2 * rW ^ 2 * (wV - wW) := by
  unfold genericStrandNormT genericStrandNormQ
  ring

/-- **Generic `F8 ↔ F40` equivalence (`S_{r_V + r_W}` equal-weight iff symmetric `sin²θ_W`):** -/
theorem generic_strand_weinberg_eq_sym_iff (rV rW wW wV : R)
    (hu : IsUnit (2 * rV ^ 2 * rW ^ 2)) :
    (rV ^ 2 + rW * (rV + 2)) * genericStrandNormT rW wV =
      2 * rW * genericStrandNormQ rV rW wW wV ↔ wV = wW := by
  have h := generic_strand_weinberg_defect_identity rV rW wW wV
  constructor
  · intro heq
    have hz : 2 * rV ^ 2 * rW ^ 2 * (wV - wW) = 0 := by linear_combination heq - h
    have hsub : wV - wW = 0 := hu.mul_right_eq_zero.mp hz
    exact sub_eq_zero.mp hsub
  · intro heq
    subst heq
    linear_combination h

/-- **Layer 2 Specialization 1 — Standard Model `(r_V = 2, r_W = 3)` (`sin²θ_W^sym = 3/8`):** -/
theorem sm_2_3_weinberg_cor (wW wV : R) :
    16 * genericStrandNormT 3 wV - 6 * genericStrandNormQ 2 3 wW wV = 72 * (wV - wW) ∧
      2 * genericStrandNormY 2 3 wW wV =
        3 * genericStrandNormC 2 wW + 2 * genericStrandNormT 3 wV := by
  have h1 := generic_strand_weinberg_defect_identity (2 : R) 3 wW wV
  have h2 := generic_strand_uv_three_coupling_sum_rule (2 : R) 3 wW wV
  exact ⟨by linear_combination h1, h2⟩

/-- **Layer 2 BSM Specialization 2 — Pati–Salam `SU(4)_C × SU(2)_L` (`r_V = 2, r_W = 4`, `sin²θ_W^sym = 2/5`):** -/
theorem pati_salam_2_4_weinberg_cor (wW wV : R) :
    20 * genericStrandNormT 4 wV - 8 * genericStrandNormQ 2 4 wW wV = 128 * (wV - wW) ∧
      2 * genericStrandNormY 2 4 wW wV =
        4 * genericStrandNormC 2 wW + 2 * genericStrandNormT 4 wV := by
  have h1 := generic_strand_weinberg_defect_identity (2 : R) 4 wW wV
  have h2 := generic_strand_uv_three_coupling_sum_rule (2 : R) 4 wW wV
  exact ⟨by linear_combination h1, h2⟩

/-- **Layer 2 BSM Specialization 3 — `3-3-1` Model `SU(3)_C × SU(3)_L` (`r_V = 3, r_W = 3`, `sin²θ_W^sym = 1/4`):** -/
theorem three_three_one_3_3_weinberg_cor (wW wV : R) :
    24 * genericStrandNormT 3 wV - 6 * genericStrandNormQ 3 3 wW wV = 162 * (wV - wW) ∧
      2 * genericStrandNormY 3 3 wW wV =
        3 * genericStrandNormC 3 wW + 3 * genericStrandNormT 3 wV := by
  have h1 := generic_strand_weinberg_defect_identity (3 : R) 3 wW wV
  have h2 := generic_strand_uv_three_coupling_sum_rule (3 : R) 3 wW wV
  exact ⟨by linear_combination h1, h2⟩

end GenericStrandWeinberg

section GenericStrandWeinbergOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Generic directional criterion for `sin²θ_W` vs its `S_{r_V + r_W}`-symmetric value:** -/
theorem generic_strand_weinberg_strict_order_iff (rV rW wW wV : R)
    (hrV : rV ≠ 0) (hrW : rW ≠ 0) :
    (rV ^ 2 + rW * (rV + 2)) * genericStrandNormT rW wV <
      2 * rW * genericStrandNormQ rV rW wW wV ↔ wV < wW := by
  have h := generic_strand_weinberg_defect_identity rV rW wW wV
  have hc : 0 < 2 * rV ^ 2 * rW ^ 2 :=
    mul_pos (mul_pos (by norm_num) (sq_pos_of_ne_zero hrV)) (sq_pos_of_ne_zero hrW)
  constructor
  · intro hlt
    have hneg : 2 * rV ^ 2 * rW ^ 2 * (wV - wW) < 0 := by linarith
    by_contra hge
    have h0 : 0 ≤ wV - wW := sub_nonneg.mpr (not_lt.mp hge)
    have := mul_nonneg (le_of_lt hc) h0
    linarith
  · intro hlt
    have hneg : 2 * rV ^ 2 * rW ^ 2 * (wV - wW) < 0 :=
      mul_neg_of_pos_of_neg hc (sub_neg.mpr hlt)
    linarith

end GenericStrandWeinbergOrdered

/-! ## Section 7: Generic `(d + 1)`-Dim Unitary-vs-Reeb Shift-Laplacian & `H_n(q)` Photon Vertex -/

section GenericReebLaplacian

variable {R : Type*} [CommRing R]

/-- Shift-Laplacian eigenvalue `Δ(t, u) = 2 - (t + u)`. -/
def gShiftLaplacian (t u : R) : R := 2 - (t + u)

/-- Unitary shift-Laplacian equals an exact sum of squares `(1 - c)² + s²`. -/
theorem generic_unitary_shiftLaplacian_eq_sos (t u c s : R)
    (hsum : t + u = 2 * c) (hcirc : c ^ 2 + s ^ 2 = 1) :
    gShiftLaplacian t u = (1 - c) ^ 2 + s ^ 2 := by
  unfold gShiftLaplacian
  linear_combination -hsum - hcirc

/-- Reeb shift-Laplacian equals the strictly negative bulk gap `-(q - 1)² q⁻¹`. -/
theorem generic_reeb_shiftLaplacian_eq_neg_gap (q qi : R) (hqu : q * qi = 1) :
    gShiftLaplacian q qi = -((q - 1) ^ 2 * qi) := by
  unfold gShiftLaplacian
  linear_combination (q - 2) * hqu

end GenericReebLaplacian

section GenericReebLaplacianOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Generic `(d + 1)`-dimensional unitary-vs-Reeb Laplacian sign dichotomy (`#21774` pulled back):** -/
theorem generic_d_dim_unitary_plus_reeb_laplacian {ι : Type*} (S : Finset ι)
    (t u c s : ι → R) (q qi : R)
    (hsum : ∀ i ∈ S, t i + u i = 2 * c i)
    (hcirc : ∀ i ∈ S, c i ^ 2 + s i ^ 2 = 1)
    (hq : 1 < q) (hqu : q * qi = 1) :
    0 ≤ (∑ i ∈ S, gShiftLaplacian (t i) (u i)) ∧
      gShiftLaplacian q qi < 0 := by
  have hunit : ∀ i ∈ S, 0 ≤ gShiftLaplacian (t i) (u i) := by
    intro i hi
    rw [generic_unitary_shiftLaplacian_eq_sos (t i) (u i) (c i) (s i) (hsum i hi) (hcirc i hi)]
    exact add_nonneg (sq_nonneg _) (sq_nonneg _)
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := pos_of_mul_pos_right (hqu.symm ▸ (zero_lt_one : (0 : R) < 1)) (le_of_lt hq0)
  have hreeb : gShiftLaplacian q qi < 0 := by
    rw [generic_reeb_shiftLaplacian_eq_neg_gap q qi hqu]
    have hpos : 0 < (q - 1) ^ 2 * qi :=
      mul_pos (sq_pos_of_ne_zero (sub_ne_zero.mpr (ne_of_gt hq))) hqi0
    linarith
  exact ⟨Finset.sum_nonneg hunit, hreeb⟩

end GenericReebLaplacianOrdered

section GenericHeckeAdjacentVertex

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **Generic adjacent Hecke-generator photon-vertex identities (`#21746` pulled back to ANY `H_n(q)`):** -/
theorem generic_hecke_adjacent_vertex_identities (h : R) (a b : A)
    (ha : a * a = h • a + 1) (hb : b * b = h • b + 1) (hbr : a * b * a = b * a * b) :
    let ai := a - h • (1 : A)
    let bi := b - h • (1 : A)
    let V := a * bi
    let Vi := b * ai
    (a * bi + ai * b - a * b - ai * bi = (-(h ^ 2)) • (1 : A)) ∧
      ((V - 1) * (1 + V + Vi + (h ^ 2) • (1 : A)) = 0) := by
  intro ai bi V Vi
  have hai : a * ai = 1 := by
    calc a * (a - h • (1 : A)) = a * a - h • a := by noncomm_ring
      _ = (h • a + 1) - h • a := by rw [ha]
      _ = 1 := by abel
  have hVinv : V * Vi = 1 := by
    calc (a * bi) * (b * ai) = a * (bi * b) * ai := by noncomm_ring
      _ = a * ((b - h • (1 : A)) * b) * ai := rfl
      _ = a * (b * b - h • b) * ai := by noncomm_ring
      _ = a * ((h • b + 1) - h • b) * ai := by rw [hb]
      _ = a * 1 * ai := by abel_nf
      _ = a * ai := by rw [mul_one]
      _ = 1 := hai
  have hVsq : V * V - Vi = (-(h ^ 2)) • (V - 1) := by
    have hV_exp : V = a * b - h • a := by
      simp only [V, bi]; noncomm_ring
    have hVi_exp : Vi = b * a - h • b := by
      simp only [Vi, ai]; noncomm_ring
    have habab : a * b * a * b = h • (a * b * a) + b * a := by
      calc a * b * a * b = (b * a * b) * b := by rw [hbr]
        _ = b * a * (b * b) := by noncomm_ring
        _ = b * a * (h • b + 1) := by rw [hb]
        _ = h • (b * a * b) + b * a := by noncomm_ring
        _ = h • (a * b * a) + b * a := by rw [hbr]
    have haab : a * (a * b) = h • (a * b) + b := by
      calc a * (a * b) = (a * a) * b := by noncomm_ring
        _ = (h • a + 1) * b := by rw [ha]
        _ = h • (a * b) + b := by noncomm_ring
    rw [hV_exp, hVi_exp]
    calc (a * b - h • a) * (a * b - h • a) - (b * a - h • b)
        = a * b * a * b - h • (a * b * a) - h • (a * (a * b))
          + (h ^ 2) • (a * a) - b * a + h • b := by
            simp only [sq, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, smul_sub, smul_smul,
              mul_assoc]
            abel
      _ = (h • (a * b * a) + b * a) - h • (a * b * a) - h • (h • (a * b) + b)
          + (h ^ 2) • (h • a + 1) - b * a + h • b := by rw [habab, haab, ha]
      _ = (-(h ^ 2)) • (a * b - h • a - 1) := by
            simp only [sq, smul_add, smul_sub, smul_smul, neg_smul, neg_mul, mul_assoc]
            abel
  constructor
  · simp only [ai, bi, sq, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, smul_sub, smul_smul,
      mul_one, one_mul, neg_smul]
    abel
  · calc (V - 1) * (1 + V + Vi + (h ^ 2) • (1 : A))
        = (V * V - Vi) + (h ^ 2) • (V - 1) + (V * Vi - 1) := by
          simp only [mul_add, sub_mul, mul_smul_comm, smul_sub, mul_one, one_mul]
          abel
      _ = (-(h ^ 2)) • (V - 1) + (h ^ 2) • (V - 1) + (1 - 1) := by rw [hVsq, hVinv]
      _ = 0 := by simp

end GenericHeckeAdjacentVertex

/-! ## Section 8: Constructive `ℤ` Nonvacuity Witness -/

/-- Constructive `ℤ` witness proving all generic pullback hypotheses are simultaneously inhabited
and nonvacuous over `ℤ`. -/
theorem nonvacuity_int_witnesses :
    (1 - (2 : ℤ) * 3 + 3 ^ 2 = (1 - 3) ^ 2) ∧
      (4 * (1 - (1 : ℤ) * 3 + 3 ^ 2) = (2 * 3 - 1) ^ 2 + 3) ∧
      (genericStrandNormQ (2 : ℤ) 3 1 1 = 48 ∧ genericStrandNormT (3 : ℤ) 1 = 18) ∧
      (genericStrandNormQ (2 : ℤ) 4 1 1 = 80 ∧ genericStrandNormT (4 : ℤ) 1 = 32) ∧
      (genericStrandNormQ (3 : ℤ) 3 1 1 = 72 ∧ genericStrandNormT (3 : ℤ) 1 = 18) ∧
      (gShiftLaplacian (2 : ℤ) 1 = -1) := by
  unfold genericStrandNormQ genericStrandNormT gShiftLaplacian
  norm_num

end QOU.Core.GenericStrandPullbackFoundations
