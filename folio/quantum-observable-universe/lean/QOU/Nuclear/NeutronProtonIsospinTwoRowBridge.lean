/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import HeckeTemperleyLieb.HeckeH3Characters
import QOU.MassTheory.FlipSymmetryAtOneBridge
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Classical Isospin Restoration, Two-Row `(2,1)` Wedderburn Isolation, and Pion-Compton EM Bridge

Algebraic formalization over a generic `[CommRing R]` of classical `q = 1` strong isospin
restoration, the `H_3(q)` two-row `(2,1)` plus Geer–Patureau-Mirand–Turaev `(1^3)` modified-trace
decomposition, the ordered-ring `3/4` cap on the linear `V^3` flavour split, and the intra-nucleon
electromagnetic / Cottingham decomposition paired with the nine-strand KMS release
(`QOU.Nuclear.NineStrandBetaAmplitude`, `QOU.Nuclear.NineStrandConjectureReductions`):

1. **General-`q` Hecke Inversion and `n`-Strand `q = 1` Isospin Restoration:**
   - `gen_mul_invGen_eq_one` and `invGen_mul_gen_eq_one`: for any unit `q : Rˣ` and distinct
     strands `i ≠ j : Fin n`, the Hecke generator `gen (q : R) (q - q⁻¹) i j` and inverse letter
     `invGen q i j = gen - (q - q⁻¹) • 1` are exact two-sided matrix inverses on `R^(St n)` and
     satisfy the quadratic skein relation `gen_sq_eq_hecke`.
   - `weighted_jetD_pow_sector_split_at_one_eq_zero`: at `q = 1` (`h = 0`), the `K`-weighted
     mirror-sector jet-power trace split vanishes identically for every braid word on `n` strands,
     every `T3`, and every integer `K`-exponent `s : ℤ`.

2. **Exact `H_3(q)` Word-Fold Restoration at `q = 1` and Universal `O(h)` Slope:**
   - `isospin_restoration_at_h_zero`: at `h = 0` (`q = 1`), proton and neutron normal-form vectors
     coincide identically across all three `H_3(q)` nucleon presentations (`nuc9`, `nuc11`
     interleaved, `nuc11` generator-grouped), and `deltaSCoord 0 inv2 = 0`.
   - `universal_leading_slope_h_factorization`: for `2 * inv2 = 1` (`a = -h * inv2`), all three
     `n - p` word differences factor explicitly by `h` and share the identical leading `O(h)`
     vector `![-inv2, 0, 0, 0, -inv2, 0] = -(1/2)·1 - (1/2)·L_+` at `h = 0`.

3. **Three-Block `H_3(q)` Wedderburn / GPMT Decomposition, Two-Row `(2,1)` Channel, and `3/4` Cap:**
   - `chi21H_mulNF_comm`: the mixed-symmetry `(2,1)` trace `2 v_0 + h(v_1 + v_2) - v_3 - v_4`
     is cyclic on `mulNF h` over every `[CommRing R]` (requiring no `(q^2 + 1)⁻¹`).
   - `trM_cleared_wedderburn_sum`, `w111Factor_conventionD_eq_zero`,
     `trM_conventionD_cleared_twoRow_sum`, and `trM_gpmt_cleared_threeBlock_sum`: cleared-denominator
     decompositions over `[CommRing R]` across `(3)`, `(2,1)`, and `(1^3)`, proving `y_{(1^3)} = 0`
     at `(q^2 + 1) z = q^3` and isolating the Geer–Patureau-Mirand–Turaev modified trace on `(1^3)`.
   - `chi21H_borromeanV3`, `wedderburn_borromeanV3`, `chi21H_deltaS_eq_zero`,
     `four_mul_chi21H_nuc9_diff`, `nuc9_chi21H_ratio_cleared`, `four_mul_chi21H_nuc11_diff`,
     `four_mul_chi21H_nuc11Grouped_diff`, `four_q_mul_chi3_nuc11_diff`, and
     `four_q_pow5_mul_chi111_nuc11_diff`: exact factored closed forms isolating the `(2,1)`
     isospin character difference across all nucleon presentations.
   - `borromeanV3_twoRow_weightTrace_eq_neg_polyPV3` and
     `c1_v3_flavour_cap_three_quarters_orderedRing`: the two-row Schur–Weyl weight-space trace
     `χ_{(3)}(V^3) + χ_{(2,1)}(V^3) = 3 - 3 h^4 - h^6` equals `-q^{-6} P(q)`, and over every strict
     ordered `[CommRing S]` with `1 ≤ q`,
     `4 * (-(q + 1) * polyPV3 q) ≤ 3 * (q^3 * (2*q - 1) * (q^2 + 1)^3)` (`≤ 3/4`).

4. **Intra-Nucleon Quark-Pair Charge Split, Pion-Compton `ℏc` Cancellation, and Cottingham–KMS Balance:**
   - `quarkPair_neutron_minus_proton_cleared`: for `3 * inv3 = 1`, `q_u = 2 * inv3`, `q_d = -inv3`,
     both the pairwise Coulomb sum and the constituent self-square sum satisfy `3 * (Q(n) - Q(p)) = -1`,
     while total nucleon charges satisfy `Q_tot(n)^2 - Q_tot(p)^2 = -1`.
   - `pion_compton_em_cancels_hc` and `fcc_vs_pion_compton_sixth_power_cleared`: when
     `r = cLen * hc * mPi⁻¹`, the Coulomb numerator `hc` cancels `r` identically over `[CommRing R]`,
     expressing `ΔE_EM(n - p)` purely in units of `m_π` and dimensionless cell geometry `cLen`.
   - `spectator_twoRow_cancels_in_kms_log_ratio` and `cottingham_kms_hopf_vs_closure_dichotomy`:
     multiplicative KMS log-homomorphisms cancel the two-row spectator `3 - 3 h^4 - h^6`, vanish at
     `q = 1`, and couple the nine-strand KMS core release to the Cottingham strong + electromagnetic
     decomposition `m_n - m_p = Δm_strong + ΔE_EM`.

-- Ref: [wenzl1988] H. Wenzl, Invent. Math. 92 (1988), 349–383.
-- Ref: [aiston-morton-1997] A. K. Aiston, H. R. Morton, J. Knot Theory Ramifications 7 (1998), 463–487.
-- Ref: [geer-patureau-mirand-turaev-2009] N. Geer, B. Patureau-Mirand, V. Turaev, Selecta Math. 14 (2009), 453–504.
-- Ref: [cottingham1963] W. N. Cottingham, Ann. Physics 25 (1963), 424–432.
-- Ref: [borsanyi-et-al-2015] S. Borsanyi et al., Science 347 (2015), 1452–1455.
-- Ref: [leitner2026] QOU.Nuclear.NineStrandBetaAmplitude, QOU.Nuclear.NineStrandConjectureReductions
-/

set_option autoImplicit false

namespace QOU.Nuclear.NeutronProtonIsospinTwoRowBridge

open Matrix
open QOU.Machinery.H3
open QOU.MassTheory.FlipSymmetryAtOne

/-! ## Section 1: General-`q` Hecke Inversion and `n`-Strand `q = 1` Restoration -/

section GeneralQHeckeAndFlipAtOne

variable {n : ℕ} {R : Type*} [CommRing R]

/-- Inverse Hecke letter `σ_{i,j}⁻¹ = σ_{i,j} - (q - q⁻¹) • 1` on `R^(St n)` for `q : Rˣ`. -/
def invGen (q : Rˣ) (i j : Fin n) : Matrix (St n) (St n) R :=
  gen (q : R) ((q : R) - (↑q⁻¹ : R)) i j - ((q : R) - (↑q⁻¹ : R)) • (1 : Matrix (St n) (St n) R)

private lemma swap_apply_false_of_ne {i j : Fin n} {t : St n} (ht : t i ≠ t j) :
    (t ∘ Equiv.swap i j) i ≠ (t ∘ Equiv.swap i j) j := by
  simp only [Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right]
  exact Ne.symm ht

/-- Two-sided right inverse identity `gen * invGen = 1` over `[CommRing R]` for `i ≠ j`. -/
theorem gen_mul_invGen_eq_one (q : Rˣ) {i j : Fin n} (hij : i ≠ j) :
    gen (q : R) ((q : R) - (↑q⁻¹ : R)) i j * invGen q i j = 1 := by
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  ext s t
  rw [Matrix.mul_apply]
  by_cases hti : t i = t j
  · have hinv : ∀ u : St n, invGen q i j u t = if u = t then (↑q⁻¹ : R) else 0 := by
      intro u
      unfold invGen gen
      erw [Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul, if_pos hti]
      by_cases hut : u = t
      · subst hut; simp only [↓reduceIte, mul_one]; ring
      · simp only [hut, ↓reduceIte, mul_zero, sub_zero]
    have hterm : ∀ u : St n,
        gen (q : R) ((q : R) - (↑q⁻¹ : R)) i j s u * invGen q i j u t =
          if u = t then gen (q : R) ((q : R) - (↑q⁻¹ : R)) i j s t * (↑q⁻¹ : R) else 0 := by
      intro u
      by_cases hut : u = t
      · subst hut; rw [hinv u]; simp only [↓reduceIte]
      · rw [hinv u]; simp only [hut, ↓reduceIte, mul_zero]
    simp_rw [hterm]
    rw [Finset.sum_ite_eq' Finset.univ t, if_pos (Finset.mem_univ t)]
    unfold gen
    rw [if_pos hti, Matrix.one_apply]
    by_cases hst : s = t
    · rw [if_pos hst, if_pos hst, hq]
    · rw [if_neg hst, if_neg hst, zero_mul]
  · set t' : St n := t ∘ Equiv.swap i j with ht'def
    have htt' : t' ≠ t := by
      intro heq
      have := congrFun heq i
      simp only [ht'def, Function.comp_apply, Equiv.swap_apply_left] at this
      exact hti this.symm
    have ht'swap : t' ∘ Equiv.swap i j = t := by
      funext k; simp [ht'def, Function.comp_apply, Equiv.swap_apply_self]
    have ht'i : t' i ≠ t' j := swap_apply_false_of_ne hti
    by_cases htf : t i = false
    · have hjb : t j = true := by
        cases hbj : t j
        · exact absurd (htf.trans hbj.symm) hti
        · rfl
      have ht'f : t' i ≠ false := by
        have : t' i = true := by
          simp [ht'def, Function.comp_apply, Equiv.swap_apply_left, hjb]
        rw [this]; decide
      have hinv : ∀ u : St n,
          invGen q i j u t =
            (if u = t' then (1 : R) else 0) - (if u = t then (q : R) - (↑q⁻¹ : R) else 0) := by
        intro u
        unfold invGen gen
        erw [Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul,
          if_neg hti, if_pos htf, ← ht'def]
        by_cases hut : u = t
        · simp only [hut, ↓reduceIte, mul_one]
        · simp only [hut, ↓reduceIte, mul_zero]
      have hterm : ∀ u : St n,
          gen (q : R) ((q : R) - (↑q⁻¹ : R)) i j s u * invGen q i j u t =
            (if u = t' then gen (q : R) ((q : R) - (↑q⁻¹ : R)) i j s t' else 0) -
            (if u = t then gen (q : R) ((q : R) - (↑q⁻¹ : R)) i j s t *
              ((q : R) - (↑q⁻¹ : R)) else 0) := by
        intro u
        rw [hinv u]
        by_cases hut' : u = t'
        · subst hut'
          rw [if_pos rfl, if_neg htt', if_pos rfl, if_neg htt']
          ring
        · by_cases hut : u = t
          · subst hut
            rw [if_neg hut', if_pos rfl, if_neg hut', if_pos rfl]
            ring
          · rw [if_neg hut', if_neg hut, if_neg hut', if_neg hut]
            ring
      simp_rw [hterm]
      rw [Finset.sum_sub_distrib, Finset.sum_ite_eq' Finset.univ t',
        Finset.sum_ite_eq' Finset.univ t, if_pos (Finset.mem_univ t'),
        if_pos (Finset.mem_univ t)]
      have hgen_t' : gen (q : R) ((q : R) - (↑q⁻¹ : R)) i j s t' =
          (if s = t then 1 else 0) + (if s = t' then (q : R) - (↑q⁻¹ : R) else 0) := by
        unfold gen
        rw [if_neg ht'i, if_neg ht'f, ht'swap]
      have hgen_t : gen (q : R) ((q : R) - (↑q⁻¹ : R)) i j s t =
          if s = t' then 1 else 0 := by
        unfold gen
        rw [if_neg hti, if_pos htf]
      rw [hgen_t', hgen_t, Matrix.one_apply]
      split_ifs <;> ring
    · have htf_true : t i = true := by
        cases hbi : t i
        · exact absurd hbi htf
        · rfl
      have ht'f : t' i = false := by
        cases hbj : t j
        · simp [ht'def, Function.comp_apply, Equiv.swap_apply_left, hbj]
        · exact absurd (htf_true.trans hbj.symm) hti
      have hinv : ∀ u : St n, invGen q i j u t = if u = t' then (1 : R) else 0 := by
        intro u
        unfold invGen gen
        erw [Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul,
          if_neg hti, if_neg htf, ← ht'def]
        by_cases hut : u = t
        · simp only [hut, ↓reduceIte, mul_one]; ring
        · simp only [hut, ↓reduceIte, mul_zero]; ring
      have hterm : ∀ u : St n,
          gen (q : R) ((q : R) - (↑q⁻¹ : R)) i j s u * invGen q i j u t =
            if u = t' then gen (q : R) ((q : R) - (↑q⁻¹ : R)) i j s t' else 0 := by
        intro u
        by_cases hut' : u = t'
        · rw [hut', hinv t', if_pos rfl, if_pos rfl, mul_one]
        · rw [hinv u, if_neg hut', if_neg hut', mul_zero]
      have _ := hij
      simp_rw [hterm]
      rw [Finset.sum_ite_eq' Finset.univ t', if_pos (Finset.mem_univ t')]
      unfold gen
      rw [if_neg ht'i, if_pos ht'f, ht'swap, Matrix.one_apply]

/-- Quadratic Hecke skein relation `gen^2 = (q - q⁻¹) • gen + 1` on `R^(St n)` for `i ≠ j`. -/
theorem gen_sq_eq_hecke (q : Rˣ) {i j : Fin n} (hij : i ≠ j) :
    gen (q : R) ((q : R) - (↑q⁻¹ : R)) i j * gen (q : R) ((q : R) - (↑q⁻¹ : R)) i j =
      ((q : R) - (↑q⁻¹ : R)) • gen (q : R) ((q : R) - (↑q⁻¹ : R)) i j + 1 := by
  have h1 := gen_mul_invGen_eq_one q hij
  unfold invGen at h1
  rw [mul_sub, Matrix.mul_smul, mul_one, sub_eq_iff_eq_add] at h1
  rw [h1, add_comm]

/-- Left inverse identity `invGen * gen = 1` over `[CommRing R]` for `i ≠ j`. -/
theorem invGen_mul_gen_eq_one (q : Rˣ) {i j : Fin n} (hij : i ≠ j) :
    invGen q i j * gen (q : R) ((q : R) - (↑q⁻¹ : R)) i j = 1 := by
  unfold invGen
  rw [sub_mul, Matrix.smul_mul, one_mul, gen_sq_eq_hecke q hij]
  abel

/-- **`K`-Weighted Mirror-Sector Restoration at `q = 1`:**
For any `n`-strand braid word `w`, any operator `T3`, any power `k : ℕ`, any `m ≤ n`, and any
integer Cartan weight exponent `s : ℤ`, the `K`-weighted mirror-sector jet-power trace split
vanishes identically at `q = 1` (`h = 0`). -/
theorem weighted_jetD_pow_sector_split_at_one_eq_zero
    (w : List (Fin (n - 1) × Bool)) (T3 : Matrix (St n) (St n) R)
    (k : ℕ) {m : ℕ} (hm : m ≤ n) (s : ℤ) :
    (((1 : Rˣ)⁻¹ ^ s : Rˣ) : R) * blockTr (jetD (1 : R) (holWord 1 0 w) T3 ^ k) (n - m) -
      (((1 : Rˣ) ^ s : Rˣ) : R) * blockTr (jetD (1 : R) (holWord 1 0 w) T3 ^ k) m = 0 := by
  simp only [inv_one, one_zpow, Units.val_one, one_mul]
  rw [blockTr_jetD_pow_word_at_one w T3 k hm, sub_self]

end GeneralQHeckeAndFlipAtOne

/-! ## Section 2: `H_3(q)` Nucleon Words, `q = 1` Restoration, and Universal `O(h)` Slope -/

section H3WordsAndClassicalSlope

variable {R : Type*} [CommRing R]

omit [CommRing R] in
/-- Componentwise equality helper for `Fin 6 → R` normal-form vectors. -/
theorem vec6_ext_ring {a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5 : R}
    (e0 : a0 = b0) (e1 : a1 = b1) (e2 : a2 = b2)
    (e3 : a3 = b3) (e4 : a4 = b4) (e5 : a5 = b5) :
    (![a0, a1, a2, a3, a4, a5] : Fin 6 → R) = ![b0, b1, b2, b3, b4, b5] := by
  subst e0 e1 e2 e3 e4 e5; rfl

/-- One affine letter `(i, s, b) ↦ s • 1 + b • σ_i` acting on `H_3(q)` normal-form coordinates
over any `[CommRing R]`. -/
def nfStepRing (h : R) (v : Fin 6 → R) (l : ℕ × R × R) : Fin 6 → R :=
  l.2.1 • v + l.2.2 • (if l.1 = 0 then mulσ₀ h v else mulσ₁ h v)

theorem nfStepRing_zero (h x0 x1 x2 x3 x4 x5 s b : R) :
    nfStepRing h ![x0, x1, x2, x3, x4, x5] (0, s, b) =
      ![s * x0 + b * x1, s * x1 + b * (x0 + h * x1), s * x2 + b * x3,
        s * x3 + b * (x2 + h * x3), s * x4 + b * x5, s * x5 + b * (x4 + h * x5)] := by
  funext i; fin_cases i <;> simp [nfStepRing, mulσ₀]

theorem nfStepRing_one (h x0 x1 x2 x3 x4 x5 s b : R) :
    nfStepRing h ![x0, x1, x2, x3, x4, x5] (1, s, b) =
      ![s * x0 + b * x2, s * x1 + b * x4, s * x2 + b * (x0 + h * x2),
        s * x3 + b * x5, s * x4 + b * (x1 + h * x4), s * x5 + b * (x3 + h * x5)] := by
  funext i; fin_cases i <;> simp [nfStepRing, mulσ₁]

/-- Normal-form vector of the 6-crossing Borromean core `V^3 = (σ₀ σ₁⁻¹)^3` over `[CommRing R]`. -/
def borromeanV3Coord (h : R) : Fin 6 → R :=
  ![1 - h ^ 4, -h ^ 5 - h ^ 3, h ^ 3, -h ^ 2, h ^ 4 + h ^ 2, 0]

/-- Single-crossing linear difference element `Δ_S = h²·inv2·1 - h·inv2·(σ₀ + σ₁)` over `[CommRing R]`. -/
def deltaSCoord (h inv2 : R) : Fin 6 → R :=
  ![h ^ 2 * inv2, -h * inv2, -h * inv2, 0, 0, 0]

/-- 9-crossing proton normal-form vector (`B_3` + 3 quark pairs, no gluon) over `[CommRing R]`. -/
def nuc9ProtonCoord (h a : R) : Fin 6 → R :=
  ![-a ^ 2 * h ^ 5 - a ^ 2 * h ^ 3 - a * h ^ 6 - 2 * a * h ^ 4 - a * h ^ 2 + a,
    -a ^ 2 * h ^ 6 - 2 * a ^ 2 * h ^ 4 + a ^ 2 - a * h ^ 7 - 3 * a * h ^ 5 - a * h ^ 3 + a * h +
      h ^ 4 + h ^ 2,
    -a ^ 2 * h ^ 2 - a * h ^ 5 - 2 * a * h ^ 3 - h ^ 6 - 2 * h ^ 4 + 1,
    a * h ^ 4 + h ^ 5 + h ^ 3,
    -a * h ^ 6 - a * h ^ 4 + a * h ^ 2 + a - h ^ 7 - 2 * h ^ 5 + h,
    a ^ 2 * h ^ 4 + a ^ 2 * h ^ 2 + 2 * a * h ^ 5 + 2 * a * h ^ 3 + h ^ 6 + h ^ 4 - h ^ 2]

/-- 9-crossing neutron normal-form vector (`B_3` + 3 quark pairs, no gluon) over `[CommRing R]`. -/
def nuc9NeutronCoord (h a : R) : Fin 6 → R :=
  ![a ^ 2 * h ^ 5 + a ^ 2 * h ^ 3 - a ^ 2 * h + 2 * a * h ^ 6 + 2 * a * h ^ 4 - 2 * a * h ^ 2 +
      h ^ 7 + 2 * h ^ 5 - h,
    a ^ 2 * h ^ 6 + 2 * a ^ 2 * h ^ 4 + a ^ 2 * h ^ 2 + 2 * a * h ^ 7 + 4 * a * h ^ 5 - 2 * a * h +
      h ^ 8 + 3 * h ^ 6 + 2 * h ^ 4,
    -a ^ 2 * h ^ 4 + a ^ 2 - 2 * a * h ^ 5 - 2 * a * h ^ 3 - h ^ 6 - 2 * h ^ 4 + 1,
    a ^ 2 * h ^ 3 + 2 * a * h ^ 4 + 2 * a * h ^ 2 + h ^ 5 + 2 * h ^ 3,
    -a ^ 2 * h ^ 5 - a ^ 2 * h ^ 3 - 2 * a * h ^ 6 - 4 * a * h ^ 4 + 2 * a - h ^ 7 - 3 * h ^ 5 -
      h ^ 3 + h,
    -a ^ 2 * h ^ 2 - h ^ 2]

/-- 11-crossing interleaved production proton normal-form vector over `[CommRing R]`. -/
def nuc11ProtonCoord (h a : R) : Fin 6 → R :=
  ![-a ^ 2 * h ^ 7 - 3 * a ^ 2 * h ^ 5 - a ^ 2 * h ^ 3 + a ^ 2 * h - a * h ^ 8 - 4 * a * h ^ 6 -
      3 * a * h ^ 4 + a + h ^ 5 + h ^ 3,
    -a ^ 2 * h ^ 8 - 4 * a ^ 2 * h ^ 6 - 3 * a ^ 2 * h ^ 4 + a ^ 2 * h ^ 2 + a ^ 2 - a * h ^ 9 -
      5 * a * h ^ 7 - 6 * a * h ^ 5 - a * h ^ 3 + 2 * a * h + h ^ 6 + 2 * h ^ 4 + h ^ 2,
    -a ^ 2 * h ^ 2 - 2 * a * h ^ 3 - h ^ 4 + 1,
    -a ^ 2 * h ^ 3 - a * h ^ 4 + h ^ 3 + h,
    a ^ 2 * h ^ 5 + a ^ 2 * h ^ 3 + a * h ^ 6 + a * h ^ 4 + a * h ^ 2 + a - h ^ 5 - h ^ 3 + h,
    a ^ 2 * h ^ 6 + 2 * a ^ 2 * h ^ 4 + a ^ 2 * h ^ 2 + a * h ^ 7 + 3 * a * h ^ 5 + 3 * a * h ^ 3 +
      a * h]

/-- 11-crossing interleaved production neutron normal-form vector over `[CommRing R]`. -/
def nuc11NeutronCoord (h a : R) : Fin 6 → R :=
  ![a ^ 2 * h ^ 7 + 3 * a ^ 2 * h ^ 5 + 2 * a ^ 2 * h ^ 3 - a ^ 2 * h + 2 * a * h ^ 8 +
      6 * a * h ^ 6 + 2 * a * h ^ 4 - 4 * a * h ^ 2 + h ^ 9 + 4 * h ^ 7 + 4 * h ^ 5 - h,
    a ^ 2 * h ^ 8 + 4 * a ^ 2 * h ^ 6 + 4 * a ^ 2 * h ^ 4 + 2 * a * h ^ 9 + 8 * a * h ^ 7 +
      6 * a * h ^ 5 - 4 * a * h ^ 3 - 2 * a * h + h ^ 10 + 5 * h ^ 8 + 7 * h ^ 6 + 2 * h ^ 4 -
      h ^ 2,
    a ^ 2 + 1,
    a ^ 2 * h ^ 3 + a ^ 2 * h + 2 * a * h ^ 4 + 2 * a * h ^ 2 + h ^ 5 + 2 * h ^ 3 + h,
    -a ^ 2 * h ^ 5 - 2 * a ^ 2 * h ^ 3 - 2 * a * h ^ 6 - 4 * a * h ^ 4 + 2 * a - h ^ 7 -
      3 * h ^ 5 - 2 * h ^ 3 + h,
    -a ^ 2 * h ^ 6 - 2 * a ^ 2 * h ^ 4 - a ^ 2 * h ^ 2 - 2 * a * h ^ 7 - 4 * a * h ^ 5 +
      2 * a * h - h ^ 8 - 3 * h ^ 6 - 2 * h ^ 4]

/-- 11-crossing generator-grouped proton word over `[CommRing R]`. -/
def nuc11GroupedProtonWord (h a : R) : List (ℕ × R × R) :=
  [(0, 0, 1), (0, 0, 1), (0, 0, 1), (0, 0, 1), (0, a, 1), (0, 0, 1), (0, 0, 1),
   (1, -h, 1), (1, -h, 1), (1, -h, 1), (1, a, 1)]

/-- 11-crossing generator-grouped neutron word over `[CommRing R]`. -/
def nuc11GroupedNeutronWord (h a : R) : List (ℕ × R × R) :=
  [(0, 0, 1), (0, 0, 1), (0, 0, 1), (0, a, 1), (0, a, 1), (0, 0, 1), (0, 0, 1),
   (1, -h, 1), (1, -h, 1), (1, -h, 1), (1, -h, 1)]

/-- 11-crossing generator-grouped proton normal-form vector via `foldl` over `[CommRing R]`. -/
def nuc11GroupedProtonCoord (h a : R) : Fin 6 → R :=
  (nuc11GroupedProtonWord h a).foldl (nfStepRing h) ![1, 0, 0, 0, 0, 0]

/-- 11-crossing generator-grouped neutron normal-form vector via `foldl` over `[CommRing R]`. -/
def nuc11GroupedNeutronCoord (h a : R) : Fin 6 → R :=
  (nuc11GroupedNeutronWord h a).foldl (nfStepRing h) ![1, 0, 0, 0, 0, 0]

/-- Exact word-fold verification that the 6-crossing Borromean word `(σ₀ σ₁⁻¹)^3` reduces to
`borromeanV3Coord h` over `[CommRing R]`. -/
theorem borromeanV3Word_foldl_eq (h : R) :
    ([(0, (0 : R), (1 : R)), (1, -h, 1), (0, 0, 1), (1, -h, 1), (0, 0, 1), (1, -h, 1)]).foldl
      (nfStepRing h) ![1, 0, 0, 0, 0, 0] = borromeanV3Coord h := by
  simp only [List.foldl_cons, List.foldl_nil]
  have s0 : nfStepRing h ![1, 0, 0, 0, 0, 0] (0, 0, 1) = ![0, 1, 0, 0, 0, 0] := by
    rw [nfStepRing_zero]; refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s1 : nfStepRing h ![0, 1, 0, 0, 0, 0] (1, -h, 1) = ![0, -h, 0, 0, 1, 0] := by
    rw [nfStepRing_one]; refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s2 : nfStepRing h ![0, -h, 0, 0, 1, 0] (0, 0, 1) = ![-h, -h ^ 2, 0, 0, 0, 1] := by
    rw [nfStepRing_zero]; refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s3 : nfStepRing h ![-h, -h ^ 2, 0, 0, 0, 1] (1, -h, 1) = ![h ^ 2, h ^ 3, -h, 1, -h ^ 2, 0] := by
    rw [nfStepRing_one]; refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s4 : nfStepRing h ![h ^ 2, h ^ 3, -h, 1, -h ^ 2, 0] (0, 0, 1) =
      ![h ^ 3, h ^ 4 + h ^ 2, 1, 0, 0, -h ^ 2] := by
    rw [nfStepRing_zero]; refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s5 : nfStepRing h ![h ^ 3, h ^ 4 + h ^ 2, 1, 0, 0, -h ^ 2] (1, -h, 1) = borromeanV3Coord h := by
    rw [nfStepRing_one, borromeanV3Coord]; refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  rw [s0, s1, s2, s3, s4, s5]

/-- Exact word-fold verification from `borromeanV3Coord` to `nuc9ProtonCoord` and `nuc11ProtonCoord`. -/
theorem nuc9_and_nuc11Proton_from_v3 (h a : R) :
    ([(0, (0 : R), (1 : R)), (0, a, 1), (1, a, 1)]).foldl (nfStepRing h) (borromeanV3Coord h) =
      nuc9ProtonCoord h a ∧
    ([(0, (0 : R), (1 : R)), (0, 0, 1)]).foldl (nfStepRing h) (nuc9ProtonCoord h a) =
      nuc11ProtonCoord h a := by
  constructor
  · simp only [borromeanV3Coord, List.foldl_cons, List.foldl_nil]
    have s6 : nfStepRing h ![1 - h ^ 4, -h ^ 5 - h ^ 3, h ^ 3, -h ^ 2, h ^ 4 + h ^ 2, 0] (0, 0, 1) =
        ![-h ^ 5 - h ^ 3, -h ^ 6 - 2 * h ^ 4 + 1, -h ^ 2, 0, 0, h ^ 4 + h ^ 2] := by
      rw [nfStepRing_zero]; refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
    have s7 : nfStepRing h ![-h ^ 5 - h ^ 3, -h ^ 6 - 2 * h ^ 4 + 1, -h ^ 2, 0, 0, h ^ 4 + h ^ 2] (0, a, 1) =
        ![-a * h ^ 5 - a * h ^ 3 - h ^ 6 - 2 * h ^ 4 + 1,
          -a * h ^ 6 - 2 * a * h ^ 4 + a - h ^ 7 - 3 * h ^ 5 - h ^ 3 + h,
          -a * h ^ 2, -h ^ 2, h ^ 4 + h ^ 2, a * h ^ 4 + a * h ^ 2 + h ^ 5 + h ^ 3] := by
      rw [nfStepRing_zero]; refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
    rw [s6, s7, nfStepRing_one, nuc9ProtonCoord]
    refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  · simp only [nuc9ProtonCoord, List.foldl_cons, List.foldl_nil]
    rw [nfStepRing_zero, nfStepRing_zero, nuc11ProtonCoord]
    refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring

/-- Exact word-fold verification from `borromeanV3Coord` to `nuc9NeutronCoord` and `nuc11NeutronCoord`. -/
theorem nuc9_and_nuc11Neutron_from_v3 (h a : R) :
    ([(0, a, (1 : R)), (0, a, 1), (1, -h, 1)]).foldl (nfStepRing h) (borromeanV3Coord h) =
      nuc9NeutronCoord h a ∧
    ([(0, (0 : R), (1 : R)), (0, 0, 1)]).foldl (nfStepRing h) (nuc9NeutronCoord h a) =
      nuc11NeutronCoord h a := by
  constructor
  · simp only [borromeanV3Coord, List.foldl_cons, List.foldl_nil]
    have s6 : nfStepRing h ![1 - h ^ 4, -h ^ 5 - h ^ 3, h ^ 3, -h ^ 2, h ^ 4 + h ^ 2, 0] (0, a, 1) =
        ![-a * h ^ 4 + a - h ^ 5 - h ^ 3, -a * h ^ 5 - a * h ^ 3 - h ^ 6 - 2 * h ^ 4 + 1,
          a * h ^ 3 - h ^ 2, -a * h ^ 2, a * h ^ 4 + a * h ^ 2, h ^ 4 + h ^ 2] := by
      rw [nfStepRing_zero]; refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
    have s7 : nfStepRing h ![-a * h ^ 4 + a - h ^ 5 - h ^ 3, -a * h ^ 5 - a * h ^ 3 - h ^ 6 - 2 * h ^ 4 + 1,
          a * h ^ 3 - h ^ 2, -a * h ^ 2, a * h ^ 4 + a * h ^ 2, h ^ 4 + h ^ 2] (0, a, 1) =
        ![-a ^ 2 * h ^ 4 + a ^ 2 - 2 * a * h ^ 5 - 2 * a * h ^ 3 - h ^ 6 - 2 * h ^ 4 + 1,
          -a ^ 2 * h ^ 5 - a ^ 2 * h ^ 3 - 2 * a * h ^ 6 - 4 * a * h ^ 4 + 2 * a - h ^ 7 - 3 * h ^ 5 - h ^ 3 + h,
          a ^ 2 * h ^ 3 - 2 * a * h ^ 2, -a ^ 2 * h ^ 2 - h ^ 2,
          a ^ 2 * h ^ 4 + a ^ 2 * h ^ 2 + h ^ 4 + h ^ 2,
          2 * a * h ^ 4 + 2 * a * h ^ 2 + h ^ 5 + h ^ 3] := by
      rw [nfStepRing_zero]; refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
    rw [s6, s7, nfStepRing_one, nuc9NeutronCoord]
    refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  · simp only [nuc9NeutronCoord, List.foldl_cons, List.foldl_nil]
    rw [nfStepRing_zero, nfStepRing_zero, nuc11NeutronCoord]
    refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring

/-- Explicit normal-form vector of the 11-crossing generator-grouped proton word over `[CommRing R]`. -/
def nuc11GroupedProtonNF (h a : R) : Fin 6 → R :=
  ![-a ^ 2 * h ^ 7 - 5 * a ^ 2 * h ^ 5 - 7 * a ^ 2 * h ^ 3 - 2 * a ^ 2 * h - a * h ^ 8 -
      5 * a * h ^ 6 - 7 * a * h ^ 4 - 2 * a * h ^ 2 + a + h ^ 7 + 5 * h ^ 5 + 7 * h ^ 3 + 3 * h,
    -a ^ 2 * h ^ 8 - 6 * a ^ 2 * h ^ 6 - 11 * a ^ 2 * h ^ 4 - 6 * a ^ 2 * h ^ 2 - a * h ^ 9 -
      6 * a * h ^ 7 - 11 * a * h ^ 5 - 6 * a * h ^ 3 + a * h + h ^ 8 + 6 * h ^ 6 + 11 * h ^ 4 +
      7 * h ^ 2 + 1,
    a ^ 2 * h ^ 6 + 4 * a ^ 2 * h ^ 4 + 4 * a ^ 2 * h ^ 2 + a ^ 2 + a * h ^ 7 + 4 * a * h ^ 5 +
      4 * a * h ^ 3 + 2 * a * h - h ^ 6 - 4 * h ^ 4 - 3 * h ^ 2,
    0,
    a ^ 2 * h ^ 7 + 5 * a ^ 2 * h ^ 5 + 7 * a ^ 2 * h ^ 3 + 3 * a ^ 2 * h + a * h ^ 8 +
      5 * a * h ^ 6 + 7 * a * h ^ 4 + 4 * a * h ^ 2 + a - h ^ 7 - 5 * h ^ 5 - 6 * h ^ 3 - h,
    0]

/-- Explicit normal-form vector of the 11-crossing generator-grouped neutron word over `[CommRing R]`. -/
def nuc11GroupedNeutronNF (h a : R) : Fin 6 → R :=
  ![a ^ 2 * h ^ 7 + 5 * a ^ 2 * h ^ 5 + 7 * a ^ 2 * h ^ 3 + 2 * a ^ 2 * h + 2 * a * h ^ 8 +
      12 * a * h ^ 6 + 22 * a * h ^ 4 + 12 * a * h ^ 2 + 2 * a + h ^ 9 + 7 * h ^ 7 + 16 * h ^ 5 +
      13 * h ^ 3 + 3 * h,
    a ^ 2 * h ^ 8 + 6 * a ^ 2 * h ^ 6 + 11 * a ^ 2 * h ^ 4 + 6 * a ^ 2 * h ^ 2 + a ^ 2 +
      2 * a * h ^ 9 + 14 * a * h ^ 7 + 32 * a * h ^ 5 + 26 * a * h ^ 3 + 6 * a * h + h ^ 10 +
      8 * h ^ 8 + 22 * h ^ 6 + 24 * h ^ 4 + 9 * h ^ 2 + 1,
    -a ^ 2 * h ^ 6 - 4 * a ^ 2 * h ^ 4 - 4 * a ^ 2 * h ^ 2 - 2 * a * h ^ 7 - 10 * a * h ^ 5 -
      14 * a * h ^ 3 - 4 * a * h - h ^ 8 - 6 * h ^ 6 - 11 * h ^ 4 - 6 * h ^ 2,
    0,
    -a ^ 2 * h ^ 7 - 5 * a ^ 2 * h ^ 5 - 7 * a ^ 2 * h ^ 3 - 2 * a ^ 2 * h - 2 * a * h ^ 8 -
      12 * a * h ^ 6 - 22 * a * h ^ 4 - 12 * a * h ^ 2 - h ^ 9 - 7 * h ^ 7 - 16 * h ^ 5 -
      13 * h ^ 3 - 2 * h,
    0]

theorem nuc11GroupedProtonCoord_eq (h a : R) :
    nuc11GroupedProtonCoord h a = nuc11GroupedProtonNF h a := by
  unfold nuc11GroupedProtonCoord nuc11GroupedProtonWord
  simp only [List.foldl_cons, List.foldl_nil]
  have p3 : nfStepRing h (nfStepRing h (nfStepRing h (nfStepRing h ![1, 0, 0, 0, 0, 0]
      (0, 0, 1)) (0, 0, 1)) (0, 0, 1)) (0, 0, 1) = ![h ^ 2 + 1, h ^ 3 + 2 * h, 0, 0, 0, 0] := by
    rw [nfStepRing_zero, nfStepRing_zero, nfStepRing_zero, nfStepRing_zero]
    refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  rw [p3]
  have p6 : nfStepRing h (nfStepRing h (nfStepRing h ![h ^ 2 + 1, h ^ 3 + 2 * h, 0, 0, 0, 0]
      (0, a, 1)) (0, 0, 1)) (0, 0, 1) =
      ![a * h ^ 4 + 3 * a * h ^ 2 + a + h ^ 5 + 4 * h ^ 3 + 3 * h,
        a * h ^ 5 + 4 * a * h ^ 3 + 3 * a * h + h ^ 6 + 5 * h ^ 4 + 6 * h ^ 2 + 1,
        0, 0, 0, 0] := by
    rw [nfStepRing_zero, nfStepRing_zero, nfStepRing_zero]
    refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  rw [p6]
  have p9 : nfStepRing h (nfStepRing h (nfStepRing h
      ![a * h ^ 4 + 3 * a * h ^ 2 + a + h ^ 5 + 4 * h ^ 3 + 3 * h,
        a * h ^ 5 + 4 * a * h ^ 3 + 3 * a * h + h ^ 6 + 5 * h ^ 4 + 6 * h ^ 2 + 1,
        0, 0, 0, 0]
      (1, -h, 1)) (1, -h, 1)) (1, -h, 1) =
      ![-a * h ^ 7 - 5 * a * h ^ 5 - 7 * a * h ^ 3 - 2 * a * h - h ^ 8 - 6 * h ^ 6 - 11 * h ^ 4 - 6 * h ^ 2,
        -a * h ^ 8 - 6 * a * h ^ 6 - 11 * a * h ^ 4 - 6 * a * h ^ 2 - h ^ 9 - 7 * h ^ 7 - 16 * h ^ 5 - 13 * h ^ 3 - 2 * h,
        a * h ^ 6 + 4 * a * h ^ 4 + 4 * a * h ^ 2 + a + h ^ 7 + 5 * h ^ 5 + 7 * h ^ 3 + 3 * h,
        0,
        a * h ^ 7 + 5 * a * h ^ 5 + 7 * a * h ^ 3 + 3 * a * h + h ^ 8 + 6 * h ^ 6 + 11 * h ^ 4 + 7 * h ^ 2 + 1,
        0] := by
    rw [nfStepRing_one, nfStepRing_one, nfStepRing_one]
    refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  rw [p9, nfStepRing_one, nuc11GroupedProtonNF]
  refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring

theorem nuc11GroupedNeutronCoord_eq (h a : R) :
    nuc11GroupedNeutronCoord h a = nuc11GroupedNeutronNF h a := by
  unfold nuc11GroupedNeutronCoord nuc11GroupedNeutronWord
  simp only [List.foldl_cons, List.foldl_nil]
  have n2 : nfStepRing h (nfStepRing h (nfStepRing h ![1, 0, 0, 0, 0, 0]
      (0, 0, 1)) (0, 0, 1)) (0, 0, 1) = ![h, h ^ 2 + 1, 0, 0, 0, 0] := by
    rw [nfStepRing_zero, nfStepRing_zero, nfStepRing_zero]
    refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  rw [n2]
  have n6 : nfStepRing h (nfStepRing h (nfStepRing h (nfStepRing h ![h, h ^ 2 + 1, 0, 0, 0, 0]
      (0, a, 1)) (0, a, 1)) (0, 0, 1)) (0, 0, 1) =
      ![a ^ 2 * h ^ 3 + 2 * a ^ 2 * h + 2 * a * h ^ 4 + 6 * a * h ^ 2 + 2 * a + h ^ 5 + 4 * h ^ 3 + 3 * h,
        a ^ 2 * h ^ 4 + 3 * a ^ 2 * h ^ 2 + a ^ 2 + 2 * a * h ^ 5 + 8 * a * h ^ 3 + 6 * a * h + h ^ 6 + 5 * h ^ 4 + 6 * h ^ 2 + 1,
        0, 0, 0, 0] := by
    rw [nfStepRing_zero, nfStepRing_zero, nfStepRing_zero, nfStepRing_zero]
    refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  rw [n6]
  have n9 : nfStepRing h (nfStepRing h (nfStepRing h
      ![a ^ 2 * h ^ 3 + 2 * a ^ 2 * h + 2 * a * h ^ 4 + 6 * a * h ^ 2 + 2 * a + h ^ 5 + 4 * h ^ 3 + 3 * h,
        a ^ 2 * h ^ 4 + 3 * a ^ 2 * h ^ 2 + a ^ 2 + 2 * a * h ^ 5 + 8 * a * h ^ 3 + 6 * a * h + h ^ 6 + 5 * h ^ 4 + 6 * h ^ 2 + 1,
        0, 0, 0, 0]
      (1, -h, 1)) (1, -h, 1)) (1, -h, 1) =
      ![-a ^ 2 * h ^ 6 - 4 * a ^ 2 * h ^ 4 - 4 * a ^ 2 * h ^ 2 - 2 * a * h ^ 7 - 10 * a * h ^ 5 - 14 * a * h ^ 3 - 4 * a * h - h ^ 8 - 6 * h ^ 6 - 11 * h ^ 4 - 6 * h ^ 2,
        -a ^ 2 * h ^ 7 - 5 * a ^ 2 * h ^ 5 - 7 * a ^ 2 * h ^ 3 - 2 * a ^ 2 * h - 2 * a * h ^ 8 - 12 * a * h ^ 6 - 22 * a * h ^ 4 - 12 * a * h ^ 2 - h ^ 9 - 7 * h ^ 7 - 16 * h ^ 5 - 13 * h ^ 3 - 2 * h,
        a ^ 2 * h ^ 5 + 3 * a ^ 2 * h ^ 3 + 2 * a ^ 2 * h + 2 * a * h ^ 6 + 8 * a * h ^ 4 + 8 * a * h ^ 2 + 2 * a + h ^ 7 + 5 * h ^ 5 + 7 * h ^ 3 + 3 * h,
        0,
        a ^ 2 * h ^ 6 + 4 * a ^ 2 * h ^ 4 + 4 * a ^ 2 * h ^ 2 + a ^ 2 + 2 * a * h ^ 7 + 10 * a * h ^ 5 + 14 * a * h ^ 3 + 6 * a * h + h ^ 8 + 6 * h ^ 6 + 11 * h ^ 4 + 7 * h ^ 2 + 1,
        0] := by
    rw [nfStepRing_one, nfStepRing_one, nfStepRing_one]
    refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  rw [n9, nfStepRing_one, nuc11GroupedNeutronNF]
  refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring

/-- **Classical Isospin Restoration at `q = 1` (`h = 0`) across All `H_3(q)` Nucleon Words:**
At `h = 0`, both 9-crossing words and both 11-crossing interleaved words reduce to `σ₁`
(`![0, 0, 1, 0, 0, 0]`), both 11-crossing generator-grouped words reduce to `σ₀`
(`![0, 1, 0, 0, 0, 0]`), and all four `n - p` differences vanish identically over `[CommRing R]`. -/
theorem isospin_restoration_at_h_zero (inv2 : R) :
    nuc9ProtonCoord (0 : R) 0 = ![0, 0, 1, 0, 0, 0] ∧
    nuc9NeutronCoord (0 : R) 0 = ![0, 0, 1, 0, 0, 0] ∧
    nuc9NeutronCoord (0 : R) 0 - nuc9ProtonCoord (0 : R) 0 = 0 ∧
    nuc11ProtonCoord (0 : R) 0 = ![0, 0, 1, 0, 0, 0] ∧
    nuc11NeutronCoord (0 : R) 0 = ![0, 0, 1, 0, 0, 0] ∧
    nuc11NeutronCoord (0 : R) 0 - nuc11ProtonCoord (0 : R) 0 = 0 ∧
    nuc11GroupedProtonCoord (0 : R) 0 = ![0, 1, 0, 0, 0, 0] ∧
    nuc11GroupedNeutronCoord (0 : R) 0 = ![0, 1, 0, 0, 0, 0] ∧
    nuc11GroupedNeutronCoord (0 : R) 0 - nuc11GroupedProtonCoord (0 : R) 0 = 0 ∧
    deltaSCoord (0 : R) inv2 = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · funext i; fin_cases i <;> simp [nuc9ProtonCoord]
  · funext i; fin_cases i <;> simp [nuc9NeutronCoord]
  · funext i; fin_cases i <;> simp [nuc9NeutronCoord, nuc9ProtonCoord]
  · funext i; fin_cases i <;> simp [nuc11ProtonCoord]
  · funext i; fin_cases i <;> simp [nuc11NeutronCoord]
  · funext i; fin_cases i <;> simp [nuc11NeutronCoord, nuc11ProtonCoord]
  · rw [nuc11GroupedProtonCoord_eq]; funext i; fin_cases i <;> simp [nuc11GroupedProtonNF]
  · rw [nuc11GroupedNeutronCoord_eq]; funext i; fin_cases i <;> simp [nuc11GroupedNeutronNF]
  · rw [nuc11GroupedNeutronCoord_eq, nuc11GroupedProtonCoord_eq]
    funext i; fin_cases i <;> simp [nuc11GroupedNeutronNF, nuc11GroupedProtonNF]
  · funext i; fin_cases i <;> simp [deltaSCoord]

/-- Explicit `h`-divided polynomial quotient `(nuc11NeutronCoord - nuc11ProtonCoord) / h` at `a = -h * inv2`. -/
def nuc11DiffQuotient (h inv2 : R) : Fin 6 → R :=
  ![2 * inv2 ^ 2 * h ^ 8 + (6 * inv2 ^ 2 - inv2) * h ^ 6 + (3 * inv2 ^ 2 - 2 * inv2 + 1) * h ^ 8 -
      (3 * inv2 ^ 2 - 2 * inv2 + 1) * h ^ 8 +
      (-inv2 + 4 * inv2 * h ^ 2 + (3 * inv2 ^ 2 - 5 * inv2 + 3) * h ^ 4 +
        (-2 * inv2 + 4) * h ^ 6 + h ^ 8),
    2 * inv2 ^ 2 * h ^ 9 + (8 * inv2 ^ 2 - inv2) * h ^ 7 +
      (7 * inv2 ^ 2 - 13 * inv2 + 6) * h ^ 5 +
      (-inv2 ^ 2 + 5 * inv2) * h ^ 3 + (3 * inv2 ^ 2 + 4 * inv2 - 2) * h +
      (-2 * inv2 * h ^ 9 + h ^ 9 + 5 * h ^ 7 - h ^ 5 - 3 * inv2 * h ^ 7 + h ^ 5 - h ^ 5),
    inv2 ^ 2 * h * (h ^ 2 + 1) - 2 * inv2 * h ^ 3 + h ^ 3,
    2 * inv2 ^ 2 * h ^ 4 + (inv2 ^ 2 - 3 * inv2 + 1) * h ^ 2 + h ^ 4,
    -inv2 + (-inv2) * h ^ 2 + (2 * inv2 ^ 2 + 3 * inv2 - 1) * h ^ 2 -
      (2 * inv2 ^ 2 + 3 * inv2 - 1) * h ^ 2 +
      (inv2 * h ^ 2 + (-3 * inv2 ^ 2 + 5 * inv2 - 1) * h ^ 4 + (-2 * inv2 ^ 2 + 3 * inv2 - 2) * h ^ 6 - h ^ 6),
    -inv2 * h + (-3 * inv2 ^ 2 + inv2 - 2) * h ^ 3 + (-6 * inv2 ^ 2 + 7 * inv2 - 3) * h ^ 5 +
      (-2 * inv2 ^ 2 + 3 * inv2 - 1) * h ^ 7]

theorem vec6_sub (a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5 : R) :
    (![a0, a1, a2, a3, a4, a5] : Fin 6 → R) - ![b0, b1, b2, b3, b4, b5] =
      ![a0 - b0, a1 - b1, a2 - b2, a3 - b3, a4 - b4, a5 - b5] := by
  funext i; fin_cases i <;> rfl

theorem vec6_smul (h c0 c1 c2 c3 c4 c5 : R) :
    h • (![c0, c1, c2, c3, c4, c5] : Fin 6 → R) =
      ![h * c0, h * c1, h * c2, h * c3, h * c4, h * c5] := by
  funext i; fin_cases i <;> rfl

/-- Explicit `h`-divided slope vector for `nuc9` at `a = -h * inv2` over `ℤ[h, inv2]`. -/
def nuc9DiffSlope (inv2 h : R) : Fin 6 → R :=
  ![2 * h ^ 6 * inv2 ^ 2 - 3 * h ^ 6 * inv2 + h ^ 6 + 2 * h ^ 4 * inv2 ^ 2 -
      4 * h ^ 4 * inv2 + 2 * h ^ 4 - h ^ 2 * inv2 ^ 2 + h ^ 2 * inv2 + inv2 - 1,
    2 * h ^ 7 * inv2 ^ 2 - 3 * h ^ 7 * inv2 + h ^ 7 + 4 * h ^ 5 * inv2 ^ 2 -
      7 * h ^ 5 * inv2 + 3 * h ^ 5 + h ^ 3 * inv2 ^ 2 - h ^ 3 * inv2 + h ^ 3 -
      h * inv2 ^ 2 + 3 * h * inv2 - h,
    -h ^ 5 * inv2 ^ 2 + h ^ 5 * inv2 + h ^ 3 * inv2 ^ 2 + h * inv2 ^ 2,
    h ^ 4 * inv2 ^ 2 - h ^ 4 * inv2 - 2 * h ^ 2 * inv2 + h ^ 2,
    -h ^ 6 * inv2 ^ 2 + h ^ 6 * inv2 - h ^ 4 * inv2 ^ 2 + 3 * h ^ 4 * inv2 -
      h ^ 4 + h ^ 2 * inv2 - h ^ 2 - inv2,
    -h ^ 5 * inv2 ^ 2 + 2 * h ^ 5 * inv2 - h ^ 5 - 2 * h ^ 3 * inv2 ^ 2 +
      2 * h ^ 3 * inv2 - h ^ 3]

/-- Explicit `h`-divided slope vector for `nuc11` interleaved at `a = -h * inv2` over `ℤ[h, inv2]`. -/
def nuc11InterleavedDiffSlope (inv2 h : R) : Fin 6 → R :=
  ![2 * h ^ 8 * inv2 ^ 2 - 3 * h ^ 8 * inv2 + h ^ 8 + 6 * h ^ 6 * inv2 ^ 2 -
      10 * h ^ 6 * inv2 + 4 * h ^ 6 + 3 * h ^ 4 * inv2 ^ 2 - 5 * h ^ 4 * inv2 +
      3 * h ^ 4 - 2 * h ^ 2 * inv2 ^ 2 + 4 * h ^ 2 * inv2 - h ^ 2 + inv2 - 1,
    2 * h ^ 9 * inv2 ^ 2 - 3 * h ^ 9 * inv2 + h ^ 9 + 8 * h ^ 7 * inv2 ^ 2 -
      13 * h ^ 7 * inv2 + 5 * h ^ 7 + 7 * h ^ 5 * inv2 ^ 2 - 12 * h ^ 5 * inv2 +
      6 * h ^ 5 - h ^ 3 * inv2 ^ 2 + 3 * h ^ 3 * inv2 - h * inv2 ^ 2 +
      4 * h * inv2 - 2 * h,
    h ^ 3 * inv2 ^ 2 - 2 * h ^ 3 * inv2 + h ^ 3 + h * inv2 ^ 2,
    2 * h ^ 4 * inv2 ^ 2 - 3 * h ^ 4 * inv2 + h ^ 4 + h ^ 2 * inv2 ^ 2 -
      2 * h ^ 2 * inv2 + h ^ 2,
    -2 * h ^ 6 * inv2 ^ 2 + 3 * h ^ 6 * inv2 - h ^ 6 - 3 * h ^ 4 * inv2 ^ 2 +
      5 * h ^ 4 * inv2 - 2 * h ^ 4 + h ^ 2 * inv2 - h ^ 2 - inv2,
    -2 * h ^ 7 * inv2 ^ 2 + 3 * h ^ 7 * inv2 - h ^ 7 - 4 * h ^ 5 * inv2 ^ 2 +
      7 * h ^ 5 * inv2 - 3 * h ^ 5 - 2 * h ^ 3 * inv2 ^ 2 + 3 * h ^ 3 * inv2 -
      2 * h ^ 3 - h * inv2]

/-- Explicit `h`-divided slope vector for `nuc11` generator-grouped at `a = -h * inv2` over `ℤ[h, inv2]`. -/
def nuc11GroupedDiffSlope (inv2 h : R) : Fin 6 → R :=
  ![2 * h ^ 8 * inv2 ^ 2 - 3 * h ^ 8 * inv2 + h ^ 8 + 10 * h ^ 6 * inv2 ^ 2 -
      17 * h ^ 6 * inv2 + 6 * h ^ 6 + 14 * h ^ 4 * inv2 ^ 2 - 29 * h ^ 4 * inv2 +
      11 * h ^ 4 + 4 * h ^ 2 * inv2 ^ 2 - 14 * h ^ 2 * inv2 + 6 * h ^ 2 - inv2,
    2 * h ^ 9 * inv2 ^ 2 - 3 * h ^ 9 * inv2 + h ^ 9 + 12 * h ^ 7 * inv2 ^ 2 -
      20 * h ^ 7 * inv2 + 7 * h ^ 7 + 22 * h ^ 5 * inv2 ^ 2 - 43 * h ^ 5 * inv2 +
      16 * h ^ 5 + 12 * h ^ 3 * inv2 ^ 2 - 32 * h ^ 3 * inv2 + 13 * h ^ 3 +
      h * inv2 ^ 2 - 5 * h * inv2 + 2 * h,
    -2 * h ^ 7 * inv2 ^ 2 + 3 * h ^ 7 * inv2 - h ^ 7 - 8 * h ^ 5 * inv2 ^ 2 +
      14 * h ^ 5 * inv2 - 5 * h ^ 5 - 8 * h ^ 3 * inv2 ^ 2 + 18 * h ^ 3 * inv2 -
      7 * h ^ 3 - h * inv2 ^ 2 + 6 * h * inv2 - 3 * h,
    0,
    -2 * h ^ 8 * inv2 ^ 2 + 3 * h ^ 8 * inv2 - h ^ 8 - 10 * h ^ 6 * inv2 ^ 2 +
      17 * h ^ 6 * inv2 - 6 * h ^ 6 - 14 * h ^ 4 * inv2 ^ 2 + 29 * h ^ 4 * inv2 -
      11 * h ^ 4 - 5 * h ^ 2 * inv2 ^ 2 + 16 * h ^ 2 * inv2 - 7 * h ^ 2 + inv2 - 1,
    0]

/-- **Universal Leading `O(h)` Expansion Slope:**
For `(2 : R) * inv2 = 1` (`a = -h * inv2`), each of `nuc9`, `nuc11` interleaved, and `nuc11`
generator-grouped splits as `h • slopeVec h` where `slopeVec 0 = ![-inv2, 0, 0, 0, -inv2, 0]`
(`= -(1/2)·1 - (1/2)·L_+`). -/
theorem universal_leading_slope_h_factorization {inv2 : R} (h2 : (2 : R) * inv2 = 1) :
    ∃ (q9 q11 qGrp : R → Fin 6 → R),
      (∀ h : R, nuc9NeutronCoord h (-h * inv2) - nuc9ProtonCoord h (-h * inv2) = h • q9 h) ∧
      (∀ h : R, nuc11NeutronCoord h (-h * inv2) - nuc11ProtonCoord h (-h * inv2) = h • q11 h) ∧
      (∀ h : R, nuc11GroupedNeutronCoord h (-h * inv2) - nuc11GroupedProtonCoord h (-h * inv2) =
        h • qGrp h) ∧
      q9 0 = ![-inv2, 0, 0, 0, -inv2, 0] ∧
      q11 0 = ![-inv2, 0, 0, 0, -inv2, 0] ∧
      qGrp 0 = ![-inv2, 0, 0, 0, -inv2, 0] := by
  refine ⟨nuc9DiffSlope inv2, nuc11InterleavedDiffSlope inv2, nuc11GroupedDiffSlope inv2,
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h
    unfold nuc9NeutronCoord nuc9ProtonCoord nuc9DiffSlope
    rw [vec6_sub, vec6_smul]
    refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  · intro h
    unfold nuc11NeutronCoord nuc11ProtonCoord nuc11InterleavedDiffSlope
    rw [vec6_sub, vec6_smul]
    refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  · intro h
    rw [nuc11GroupedNeutronCoord_eq, nuc11GroupedProtonCoord_eq]
    unfold nuc11GroupedNeutronNF nuc11GroupedProtonNF nuc11GroupedDiffSlope
    rw [vec6_sub, vec6_smul]
    refine vec6_ext_ring ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  · unfold nuc9DiffSlope
    refine vec6_ext_ring (by linear_combination h2) (by ring) (by ring) (by ring) (by ring) (by ring)
  · unfold nuc11InterleavedDiffSlope
    refine vec6_ext_ring (by linear_combination h2) (by ring) (by ring) (by ring) (by ring) (by ring)
  · unfold nuc11GroupedDiffSlope
    refine vec6_ext_ring (by ring) (by ring) (by ring) (by ring) (by linear_combination h2) (by ring)

end H3WordsAndClassicalSlope

/-! ## Section 3: `[CommRing R]` Wedderburn / GPMT Decomposition, Two-Row `(2,1)` Isolation, & `C1` Cap -/

section WedderburnGPMTAndTwoRowIsolation

variable {R : Type*} [CommRing R]

/-- Mixed-symmetry two-row `(2,1)` character `χ_{(2,1)}(v) = 2 v_0 + h (v_1 + v_2) - v_3 - v_4`
defined directly over `[CommRing R]` for any Hecke parameter `h : R`. -/
def chi21H (h : R) (v : Fin 6 → R) : R :=
  2 * v 0 + h * (v 1 + v 2) - v 3 - v 4

/-- Normalized per-dimension `(2,1)` Specht trace `(1/2) χ_{(2,1)}(v)` over `[CommRing R]`. -/
def chi21NormH (h inv2 : R) (v : Fin 6 → R) : R :=
  inv2 * chi21H h v

/-- `chi21NormH` evaluates to `1` on the identity `unitNF` whenever `2 * inv2 = 1`. -/
theorem chi21NormH_unit (h : R) {inv2 : R} (h2 : (2 : R) * inv2 = 1) :
    chi21NormH h inv2 (unitNF (R := R)) = 1 := by
  unfold chi21NormH chi21H unitNF
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.cons_val_three, Matrix.cons_val_four, Matrix.head_cons, Matrix.tail_cons]
  linear_combination h2

/-- **`χ_{(2,1)}` is a Cyclic Trace over Every `[CommRing R]`:**
`chi21H h (mulNF h u v) = chi21H h (mulNF h v u)` without requiring `q` or `(q^2 + 1)⁻¹`. -/
theorem chi21H_mulNF_comm (h : R) (u v : Fin 6 → R) :
    chi21H h (mulNF h u v) = chi21H h (mulNF h v u) := by
  dsimp [chi21H, mulNF, mulσ₀, mulσ₁]
  ring

/-- `chi21H` is linear in vector differences. -/
theorem chi21H_sub (h : R) (u v : Fin 6 → R) :
    chi21H h (u - v) = chi21H h u - chi21H h v := by
  unfold chi21H
  simp only [Pi.sub_apply]
  ring

/-- Cleared antisymmetric `(1^3)` character `q^3 · χ_{(1^3)}(v) = q^3 v_0 - q^2(v_1+v_2) + q(v_3+v_4) - v_5`. -/
def chi111Scaled (q : R) (v : Fin 6 → R) : R :=
  q ^ 3 * v 0 - q ^ 2 * (v 1 + v 2) + q * (v 3 + v 4) - v 5

theorem unit_pow3_mul_chi111_eq_scaled (q : Rˣ) (v : Fin 6 → R) :
    (q : R) ^ 3 * chiNF (-(↑q⁻¹ : R)) v = chi111Scaled (q : R) v := by
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  unfold chiNF chi111Scaled
  linear_combination
    (-(q : R) ^ 2 * (v 1 + v 2) + ((q : R) + (q : R) ^ 2 * (↑q⁻¹ : R)) * (v 3 + v 4) -
      (1 + (q : R) * (↑q⁻¹ : R) + (q : R) ^ 2 * (↑q⁻¹ : R) ^ 2) * v 5) * hq

/-- Cleared Ocneanu numerator `W_{(3)}(q, z) = (q z + 1)(q^3 z + q z + 1)`. -/
def w3Num (q z : R) : R := (q * z + 1) * (q ^ 3 * z + q * z + 1)

/-- Cleared Ocneanu numerator `W_{(2,1)}(q, z) = q (q - z)(q z + 1)(q^2 + 1)`. -/
def w21Num (q z : R) : R := q * (q - z) * (q * z + 1) * (q ^ 2 + 1)

/-- Cleared Ocneanu numerator divided by `q^2`: `W_{(1^3)}(q, z) / q^2 = (z - q)((q^2 + 1) z - q^3)`. -/
def w111Factor (q z : R) : R := (z - q) * ((q ^ 2 + 1) * z - q ^ 3)

/-- **Cleared-Denominator Three-Block Wedderburn Decomposition of `trM` over `[CommRing R]`:**
For any unit `q : Rˣ`, Markov parameter `z : R`, and `v : Fin 6 → R`,
`q (q^2 + 1)(q^4 + q^2 + 1) trM z (q - q⁻¹) v` decomposes into `(3)`, `(2,1)`, and `(1^3)`. -/
theorem trM_cleared_wedderburn_sum (q : Rˣ) (z : R) (v : Fin 6 → R) :
    (q : R) * ((q : R) ^ 2 + 1) * ((q : R) ^ 4 + (q : R) ^ 2 + 1) *
        trM z ((q : R) - (↑q⁻¹ : R)) v =
      (q : R) * w3Num (q : R) z * chiNF (q : R) v +
      (q : R) * w21Num (q : R) z * chi21H ((q : R) - (↑q⁻¹ : R)) v +
      w111Factor (q : R) z * chi111Scaled (q : R) v := by
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  have htr : trM z ((q : R) - (↑q⁻¹ : R)) v =
      v 0 + z * v 1 + z * v 2 + z ^ 2 * v 3 + z ^ 2 * v 4 +
        (((q : R) - (↑q⁻¹ : R)) * z ^ 2 + z) * v 5 := by
    unfold trM TRM
    rw [Fin.sum_univ_six]
    change v 0 * 1 + v 1 * z + v 2 * z + v 3 * z ^ 2 + v 4 * z ^ 2 +
      v 5 * (((q : R) - (↑q⁻¹ : R)) * z ^ 2 + z) = _
    ring
  rw [htr]
  unfold w3Num w21Num w111Factor chiNF chi21H chi111Scaled
  linear_combination
    (-(q : R) ^ 6 * v 5 * z ^ 2 + (q : R) ^ 5 * v 1 * z + (q : R) ^ 5 * v 2 * z -
      (q : R) ^ 4 * v 1 * z ^ 2 + (q : R) ^ 4 * v 1 - (q : R) ^ 4 * v 2 * z ^ 2 +
      (q : R) ^ 4 * v 2 - 2 * (q : R) ^ 4 * v 5 * z ^ 2 - (q : R) ^ 2 * v 1 * z ^ 2 +
      (q : R) ^ 2 * v 1 - (q : R) ^ 2 * v 2 * z ^ 2 + (q : R) ^ 2 * v 2 -
      2 * (q : R) ^ 2 * v 5 * z ^ 2 - (q : R) * v 1 * z - (q : R) * v 2 * z - v 5 * z ^ 2) * hq

/-- **Convention-D Annihilation of `(1^3)` (`y_{(1^3)} = 0`):**
Whenever `(q^2 + 1) * z = q^3`, the `(1^3)` weight factor `w111Factor q z` vanishes identically. -/
theorem w111Factor_conventionD_eq_zero (q z : R) (hz : (q ^ 2 + 1) * z = q ^ 3) :
    w111Factor q z = 0 := by
  unfold w111Factor
  rw [hz, sub_self, mul_zero]

/-- **Cleared Convention-D Two-Row Markov Trace Sum over `[CommRing R]`:**
Whenever `(q^2 + 1) * z = q^3`, `(q^2 + 1)^2 * trM z (q - q⁻¹) v = (q^4 + 1) χ_{(3)}(v) + q^2 χ_{(2,1)}(v)`. -/
theorem trM_conventionD_cleared_twoRow_sum (q : Rˣ) (z : R) (hz : ((q : R) ^ 2 + 1) * z = (q : R) ^ 3)
    (v : Fin 6 → R) :
    ((q : R) ^ 2 + 1) ^ 2 * trM z ((q : R) - (↑q⁻¹ : R)) v =
      ((q : R) ^ 4 + 1) * chiNF (q : R) v +
      (q : R) ^ 2 * chi21H ((q : R) - (↑q⁻¹ : R)) v := by
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  have htr : trM z ((q : R) - (↑q⁻¹ : R)) v =
      v 0 + z * v 1 + z * v 2 + z ^ 2 * v 3 + z ^ 2 * v 4 +
        (((q : R) - (↑q⁻¹ : R)) * z ^ 2 + z) * v 5 := by
    unfold trM TRM
    rw [Fin.sum_univ_six]
    change v 0 * 1 + v 1 * z + v 2 * z + v 3 * z ^ 2 + v 4 * z ^ 2 +
      v 5 * (((q : R) - (↑q⁻¹ : R)) * z ^ 2 + z) = _
    ring
  rw [htr]
  unfold chiNF chi21H
  linear_combination
    (((q : R) ^ 2 + 1) * (v 1 + v 2 + v 5) +
      (((q : R) ^ 2 + 1) * z + (q : R) ^ 3) *
        (v 3 + v 4 + ((q : R) - (↑q⁻¹ : R)) * v 5)) * hz +
    ((q : R) * (v 1 + v 2) - (q : R) ^ 5 * v 5) * hq

/-- **Cleared GPMT Three-Block Trace Completion over `[CommRing R]`:**
Adding the Geer–Patureau-Mirand–Turaev `(1^3)` modified trace `± d_D(S^{(1^3)}) χ_{(1^3)}(v)`
(`|d_D(S^{(1^3)})| = q^3 / ((q^2 + 1)(q^4 + q^2 + 1))`) restores the third block alongside `(3)`
and `(2,1)`. -/
theorem trM_gpmt_cleared_threeBlock_sum (q : Rˣ) (z sgn : R)
    (hz : ((q : R) ^ 2 + 1) * z = (q : R) ^ 3) (v : Fin 6 → R) :
    ((q : R) ^ 2 + 1) ^ 2 * ((q : R) ^ 4 + (q : R) ^ 2 + 1) *
        trM z ((q : R) - (↑q⁻¹ : R)) v +
      sgn * ((q : R) ^ 2 + 1) * (q : R) ^ 3 * chiNF (-(↑q⁻¹ : R)) v =
      ((q : R) ^ 4 + 1) * ((q : R) ^ 4 + (q : R) ^ 2 + 1) * chiNF (q : R) v +
      (q : R) ^ 2 * ((q : R) ^ 4 + (q : R) ^ 2 + 1) * chi21H ((q : R) - (↑q⁻¹ : R)) v +
      sgn * ((q : R) ^ 2 + 1) * chi111Scaled (q : R) v := by
  have htwo := trM_conventionD_cleared_twoRow_sum q z hz v
  have h111 := unit_pow3_mul_chi111_eq_scaled q v
  linear_combination ((q : R) ^ 4 + (q : R) ^ 2 + 1) * htwo + sgn * ((q : R) ^ 2 + 1) * h111

/-- **Mixed-Symmetry `(2,1)` Character of the Bare `γγ` Core `V^3 = (σ₀ σ₁⁻¹)^3` over `[CommRing R]`:**
`χ_{(2,1)}(V^3) = 2 - 3 h^4 - h^6 = -(h^2 + 1)(h^4 + 2 h^2 - 2)`. -/
theorem chi21H_borromeanV3 (h : R) :
    chi21H h (borromeanV3Coord h) = 2 - 3 * h ^ 4 - h ^ 6 ∧
    2 - 3 * h ^ 4 - h ^ 6 = -(h ^ 2 + 1) * (h ^ 4 + 2 * h ^ 2 - 2) := by
  constructor
  · unfold chi21H borromeanV3Coord
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.cons_val_four, Matrix.head_cons, Matrix.tail_cons]
    ring
  · ring

/-- **Wedderburn Characters of the Bare `γγ` Core `V^3 = (σ₀ σ₁⁻¹)^3` over `[CommRing R]`:**
`χ_{(3)}(V^3) = 1`, `χ_{(1^3)}(V^3) = 1`, and `χ_{(2,1)}(V^3) = 2 - 3 h^4 - h^6`. -/
theorem wedderburn_borromeanV3 (q : Rˣ) :
    chiNF (q : R) (borromeanV3Coord ((q : R) - (↑q⁻¹ : R))) = 1 ∧
    chiNF (-(↑q⁻¹ : R)) (borromeanV3Coord ((q : R) - (↑q⁻¹ : R))) = 1 ∧
    chi21H ((q : R) - (↑q⁻¹ : R)) (borromeanV3Coord ((q : R) - (↑q⁻¹ : R))) =
      2 - 3 * ((q : R) - (↑q⁻¹ : R)) ^ 4 - ((q : R) - (↑q⁻¹ : R)) ^ 6 := by
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  refine ⟨?_, ?_, (chi21H_borromeanV3 ((q : R) - (↑q⁻¹ : R))).1⟩
  · dsimp [chiNF, borromeanV3Coord]
    linear_combination ((q : R) - (↑q⁻¹ : R)) ^ 4 * hq
  · dsimp [chiNF, borromeanV3Coord]
    linear_combination ((q : R) - (↑q⁻¹ : R)) ^ 4 * hq

/-- **Two-Row `(2,1)` Annihilation of the Linear Difference Element `Δ_S`:**
`χ_{(2,1)}(Δ_S) = 0` identically over every `[CommRing R]`. -/
theorem chi21H_deltaS_eq_zero (h inv2 : R) :
    chi21H h (deltaSCoord h inv2) = 0 := by
  unfold chi21H deltaSCoord
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.cons_val_three, Matrix.cons_val_four, Matrix.head_cons, Matrix.tail_cons]
  ring

/-- **Factored `(2,1)` Character Difference on 9-Crossing Nucleon Words:**
Whenever `2 * inv2 = 1`,
`4 * (χ_{(2,1)}(nuc9_n) - χ_{(2,1)}(nuc9_p)) = 2 h (h^6 + 4 h^4 + 3 h^2 - 1)`. -/
theorem four_mul_chi21H_nuc9_diff (h : R) {inv2 : R} (h2 : (2 : R) * inv2 = 1) :
    4 * (chi21H h (nuc9NeutronCoord h (-h * inv2)) -
      chi21H h (nuc9ProtonCoord h (-h * inv2))) =
      2 * h * (h ^ 6 + 4 * h ^ 4 + 3 * h ^ 2 - 1) := by
  unfold chi21H nuc9NeutronCoord nuc9ProtonCoord
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.cons_val_three, Matrix.cons_val_four, Matrix.head_cons, Matrix.tail_cons]
  linear_combination
    (4 * h ^ 9 * inv2 - 4 * h ^ 9 + 16 * h ^ 7 * inv2 - 18 * h ^ 7 +
      12 * h ^ 5 * inv2 - 16 * h ^ 5 - 4 * h ^ 3 * inv2 + 10 * h ^ 3 + 6 * h) * h2

/-- **Cleared `(2,1)` Character Ratio on 9-Crossing Nucleon Words:**
Whenever `2 * inv2 = 1`, `(h^2 + 2) χ_{(2,1)}(nuc9_n) = (h^2 + 4) χ_{(2,1)}(nuc9_p)`. -/
theorem nuc9_chi21H_ratio_cleared (h : R) {inv2 : R} (h2 : (2 : R) * inv2 = 1) :
    (h ^ 2 + 2) * chi21H h (nuc9NeutronCoord h (-h * inv2)) =
      (h ^ 2 + 4) * chi21H h (nuc9ProtonCoord h (-h * inv2)) := by
  unfold chi21H nuc9NeutronCoord nuc9ProtonCoord
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.cons_val_three, Matrix.cons_val_four, Matrix.head_cons, Matrix.tail_cons]
  linear_combination
    (h ^ 11 * inv2 - h ^ 11 + 7 * h ^ 9 * inv2 - 7 * h ^ 9 + 15 * h ^ 7 * inv2 -
      16 * h ^ 7 + 8 * h ^ 5 * inv2 - 11 * h ^ 5 - 3 * h ^ 3 * inv2 + 4 * h ^ 3 + 4 * h) * h2

/-- **Factored `(2,1)` Character Difference on 11-Crossing Interleaved Nucleon Words:**
Whenever `2 * inv2 = 1`,
`4 * (χ_{(2,1)}(nuc11_n) - χ_{(2,1)}(nuc11_p)) = h (h^2 + 2)(2 h^6 + 7 h^4 + 3 h^2 - 1)`. -/
theorem four_mul_chi21H_nuc11_diff (h : R) {inv2 : R} (h2 : (2 : R) * inv2 = 1) :
    4 * (chi21H h (nuc11NeutronCoord h (-h * inv2)) -
      chi21H h (nuc11ProtonCoord h (-h * inv2))) =
      h * (h ^ 2 + 2) * (2 * h ^ 6 + 7 * h ^ 4 + 3 * h ^ 2 - 1) := by
  unfold chi21H nuc11NeutronCoord nuc11ProtonCoord
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.cons_val_three, Matrix.cons_val_four, Matrix.head_cons, Matrix.tail_cons]
  linear_combination
    (4 * h ^ 11 * inv2 - 4 * h ^ 11 + 24 * h ^ 9 * inv2 - 26 * h ^ 9 +
      42 * h ^ 7 * inv2 - 49 * h ^ 7 + 14 * h ^ 5 * inv2 - 15 * h ^ 5 -
      10 * h ^ 3 * inv2 + 21 * h ^ 3 + 6 * h) * h2

/-- **Factored `(2,1)` Character Difference on 11-Crossing Generator-Grouped Nucleon Words:**
Whenever `2 * inv2 = 1`,
`4 * (χ_{(2,1)}(nuc11Grp_n) - χ_{(2,1)}(nuc11Grp_p)) = -h (h^2 + 2)`. -/
theorem four_mul_chi21H_nuc11Grouped_diff (h : R) {inv2 : R} (h2 : (2 : R) * inv2 = 1) :
    4 * (chi21H h (nuc11GroupedNeutronCoord h (-h * inv2)) -
      chi21H h (nuc11GroupedProtonCoord h (-h * inv2))) = -h * (h ^ 2 + 2) := by
  rw [nuc11GroupedNeutronCoord_eq, nuc11GroupedProtonCoord_eq]
  dsimp [chi21H, nuc11GroupedNeutronNF, nuc11GroupedProtonNF]
  linear_combination
    (4 * h ^ 11 * inv2 - 4 * h ^ 11 + 32 * h ^ 9 * inv2 - 36 * h ^ 9 +
      88 * h ^ 7 * inv2 - 116 * h ^ 7 + 92 * h ^ 5 * inv2 - 156 * h ^ 5 +
      26 * h ^ 3 * inv2 - 73 * h ^ 3 - 6 * h) * h2

/-- Multiplicativity of `chiNF l` along one affine normal-form step `nfStepRing h` at a Hecke root
`l * l = h * l + 1`. -/
theorem chiNF_nfStepRing (h l : R) (hl : l * l = h * l + 1) (v : Fin 6 → R) (step : ℕ × R × R) :
    chiNF l (nfStepRing h v step) = (step.2.1 + step.2.2 * l) * chiNF l v := by
  have hlin : ∀ u w : Fin 6 → R, ∀ c d : R,
      chiNF l (c • u + d • w) = c * chiNF l u + d * chiNF l w := by
    intro u w c d
    unfold chiNF
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring
  unfold nfStepRing
  rw [hlin]
  split_ifs with hi
  · rw [chiNF_mulσ₀ h l hl v]; ring
  · rw [chiNF_mulσ₁ h l hl v]; ring

/-- **Factored `(3)` Character Difference on 11-Crossing Interleaved Nucleon Words:**
For any unit `q : Rˣ` and `2 * inv2 = 1`, with `h = q - q⁻¹`,
`4 * q * (χ_{(3)}(nuc11_n) - χ_{(3)}(nuc11_p)) = -(q^2 - 1)(q^2 + 1)^2`. -/
theorem four_q_mul_chi3_nuc11_diff (q : Rˣ) {inv2 : R} (h2 : (2 : R) * inv2 = 1) :
    let h : R := (q : R) - (↑q⁻¹ : R)
    4 * (q : R) * (chiNF (q : R) (nuc11NeutronCoord h (-h * inv2)) -
      chiNF (q : R) (nuc11ProtonCoord h (-h * inv2))) =
      -((q : R) ^ 2 - 1) * ((q : R) ^ 2 + 1) ^ 2 := by
  intro h
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  have hquad : (q : R) * (q : R) = h * (q : R) + 1 := by
    dsimp [h]; linear_combination hq
  have hv3 : chiNF (q : R) (borromeanV3Coord h) = 1 := (wedderburn_borromeanV3 q).1
  obtain ⟨hp9, hp11⟩ := nuc9_and_nuc11Proton_from_v3 h (-h * inv2)
  obtain ⟨hn9, hn11⟩ := nuc9_and_nuc11Neutron_from_v3 h (-h * inv2)
  have hcp : chiNF (q : R) (nuc11ProtonCoord h (-h * inv2)) =
      (q : R) ^ 3 * (-h * inv2 + (q : R)) ^ 2 := by
    rw [← hp11, ← hp9]
    simp only [List.foldl_cons, List.foldl_nil, chiNF_nfStepRing h (q : R) hquad, hv3]
    ring
  have hcn : chiNF (q : R) (nuc11NeutronCoord h (-h * inv2)) =
      (q : R) ^ 2 * (-h + (q : R)) * (-h * inv2 + (q : R)) ^ 2 := by
    rw [← hn11, ← hn9]
    simp only [List.foldl_cons, List.foldl_nil, chiNF_nfStepRing h (q : R) hquad, hv3]
    ring
  rw [hcp, hcn]
  have hfactor :
      4 * (q : R) * ((q : R) ^ 2 * (-h + (q : R)) * (-h * inv2 + (q : R)) ^ 2 -
          (q : R) ^ 3 * (-h * inv2 + (q : R)) ^ 2) =
        (q : R) * ((q : R) ^ 2 * (-h + (q : R)) - (q : R) ^ 3) *
          (2 * (-h * inv2 + (q : R))) ^ 2 := by
    ring
  rw [hfactor]
  have htwo : 2 * (-h * inv2 + (q : R)) = (q : R) + (↑q⁻¹ : R) := by
    dsimp [h]; linear_combination -((q : R) - (↑q⁻¹ : R)) * h2
  have hsub : -h + (q : R) = (↑q⁻¹ : R) := by dsimp [h]; ring
  rw [htwo, hsub]
  linear_combination
    (-(q : R) ^ 4 + (q : R) ^ 3 * (↑q⁻¹ : R) + (q : R) ^ 2 * (↑q⁻¹ : R) ^ 2 +
      (q : R) ^ 2 + (q : R) * (↑q⁻¹ : R) + 1) * hq

/-- **Factored `(1^3)` Character Difference on 11-Crossing Interleaved Nucleon Words:**
For any unit `q : Rˣ` and `2 * inv2 = 1`, with `h = q - q⁻¹`,
`4 * q^5 * (χ_{(1^3)}(nuc11_n) - χ_{(1^3)}(nuc11_p)) = -(q^2 - 1)(q^2 + 1)^2`. -/
theorem four_q_pow5_mul_chi111_nuc11_diff (q : Rˣ) {inv2 : R} (h2 : (2 : R) * inv2 = 1) :
    let h : R := (q : R) - (↑q⁻¹ : R)
    4 * (q : R) ^ 5 * (chiNF (-(↑q⁻¹ : R)) (nuc11NeutronCoord h (-h * inv2)) -
      chiNF (-(↑q⁻¹ : R)) (nuc11ProtonCoord h (-h * inv2))) =
      -((q : R) ^ 2 - 1) * ((q : R) ^ 2 + 1) ^ 2 := by
  intro h
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  have hquad : (-(↑q⁻¹ : R)) * (-(↑q⁻¹ : R)) = h * (-(↑q⁻¹ : R)) + 1 := by
    dsimp [h]; linear_combination hq
  have hv3 : chiNF (-(↑q⁻¹ : R)) (borromeanV3Coord h) = 1 := (wedderburn_borromeanV3 q).2.1
  obtain ⟨hp9, hp11⟩ := nuc9_and_nuc11Proton_from_v3 h (-h * inv2)
  obtain ⟨hn9, hn11⟩ := nuc9_and_nuc11Neutron_from_v3 h (-h * inv2)
  have hcp : chiNF (-(↑q⁻¹ : R)) (nuc11ProtonCoord h (-h * inv2)) =
      (-(↑q⁻¹ : R)) ^ 3 * (-h * inv2 - (↑q⁻¹ : R)) ^ 2 := by
    rw [← hp11, ← hp9]
    simp only [List.foldl_cons, List.foldl_nil, chiNF_nfStepRing h (-(↑q⁻¹ : R)) hquad, hv3]
    ring
  have hcn : chiNF (-(↑q⁻¹ : R)) (nuc11NeutronCoord h (-h * inv2)) =
      (-(↑q⁻¹ : R)) ^ 2 * (-h - (↑q⁻¹ : R)) * (-h * inv2 - (↑q⁻¹ : R)) ^ 2 := by
    rw [← hn11, ← hn9]
    simp only [List.foldl_cons, List.foldl_nil, chiNF_nfStepRing h (-(↑q⁻¹ : R)) hquad, hv3]
    ring
  rw [hcp, hcn]
  have hfactor :
      4 * (q : R) ^ 5 * ((-(↑q⁻¹ : R)) ^ 2 * (-h - (↑q⁻¹ : R)) * (-h * inv2 - (↑q⁻¹ : R)) ^ 2 -
          (-(↑q⁻¹ : R)) ^ 3 * (-h * inv2 - (↑q⁻¹ : R)) ^ 2) =
        (q : R) ^ 5 * ((-(↑q⁻¹ : R)) ^ 2 * (-h - (↑q⁻¹ : R)) - (-(↑q⁻¹ : R)) ^ 3) *
          (2 * (-h * inv2 - (↑q⁻¹ : R))) ^ 2 := by
    ring
  rw [hfactor]
  have htwo : 2 * (-h * inv2 - (↑q⁻¹ : R)) = -((q : R) + (↑q⁻¹ : R)) := by
    dsimp [h]; linear_combination -((q : R) - (↑q⁻¹ : R)) * h2
  have hsub : -h - (↑q⁻¹ : R) = -(q : R) := by dsimp [h]; ring
  rw [htwo, hsub]
  linear_combination
    (-(q : R) ^ 7 * (↑q⁻¹ : R) - (q : R) ^ 6 * (↑q⁻¹ : R) ^ 2 - (q : R) ^ 6 +
      (q : R) ^ 5 * (↑q⁻¹ : R) ^ 3 - (q : R) ^ 5 * (↑q⁻¹ : R) +
      (q : R) ^ 4 * (↑q⁻¹ : R) ^ 4 + (q : R) ^ 4 * (↑q⁻¹ : R) ^ 2 - (q : R) ^ 4 +
      (q : R) ^ 3 * (↑q⁻¹ : R) ^ 3 + (q : R) ^ 3 * (↑q⁻¹ : R) +
      (q : R) ^ 2 * (↑q⁻¹ : R) ^ 2 + (q : R) ^ 2 + (q : R) * (↑q⁻¹ : R) + 1) * hq

/-- Reciprocal degree-12 Borromean weight-space polynomial
`P(q) = q^{12} - 3 q^{10} + 3 q^8 - 5 q^6 + 3 q^4 - 3 q^2 + 1`. -/
def polyPV3 (q : R) : R :=
  q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1

/-- **Schur–Weyl Two-Row Weight-Space Trace Identity for `V^3`:**
On `(R^2)^⊗3`, the 3-dimensional proton `(uud)` and neutron `(udd)` weight sectors decompose as
`S^{(3)} ⊕ S^{(2,1)}` (with zero `(1^3)` multiplicity), so their unweighted `V^3` trace is
`χ_{(3)}(V^3) + χ_{(2,1)}(V^3) = 3 - 3 h^4 - h^6`, and clearing `q^6` yields `-polyPV3 q`. -/
theorem borromeanV3_twoRow_weightTrace_eq_neg_polyPV3 (q : Rˣ) :
    let h : R := (q : R) - (↑q⁻¹ : R)
    (q : R) ^ 6 * (chiNF (q : R) (borromeanV3Coord h) + chi21H h (borromeanV3Coord h)) =
      -polyPV3 (q : R) := by
  intro h
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  rw [(wedderburn_borromeanV3 q).1, (wedderburn_borromeanV3 q).2.2]
  unfold polyPV3
  linear_combination
    (6 * (q : R) ^ 10 - 15 * (q : R) ^ 9 * (↑q⁻¹ : R) + 20 * (q : R) ^ 8 * (↑q⁻¹ : R) ^ 2 -
      3 * (q : R) ^ 8 - 15 * (q : R) ^ 7 * (↑q⁻¹ : R) ^ 3 + 2 * (q : R) ^ 7 * (↑q⁻¹ : R) +
      6 * (q : R) ^ 6 * (↑q⁻¹ : R) ^ 4 - 3 * (q : R) ^ 6 * (↑q⁻¹ : R) ^ 2 + 2 * (q : R) ^ 6 -
      (q : R) ^ 5 * (↑q⁻¹ : R) ^ 5 + 3 * (q : R) ^ 5 * (↑q⁻¹ : R) ^ 3 -
      3 * (q : R) ^ 5 * (↑q⁻¹ : R) - (q : R) ^ 4 * (↑q⁻¹ : R) ^ 4 +
      3 * (q : R) ^ 4 * (↑q⁻¹ : R) ^ 2 - 3 * (q : R) ^ 4 - (q : R) ^ 3 * (↑q⁻¹ : R) ^ 3 +
      3 * (q : R) ^ 3 * (↑q⁻¹ : R) - (q : R) ^ 2 * (↑q⁻¹ : R) ^ 2 + 3 * (q : R) ^ 2 -
      (q : R) * (↑q⁻¹ : R) - 1) * hq

/-- **Classical `q = 1` Evaluation of the Cleared `V^3` Flavour Ratio (`48 = 48`, i.e. `R(1) = 3/4`):**
At `q = 1`, both `4 * (-(q + 1) * polyPV3 q)` and `3 * (q^3 * (2*q - 1) * (q^2 + 1)^3)` equal `24`. -/
theorem c1_v3_flavour_at_one_cleared :
    4 * (-((1 : R) + 1) * polyPV3 (1 : R)) = 24 ∧
    3 * ((1 : R) ^ 3 * (2 * (1 : R) - 1) * ((1 : R) ^ 2 + 1) ^ 3) = 24 := by
  unfold polyPV3
  constructor <;> ring

/-- **Ordered-Ring `3/4` Cap on the Linear `V^3` Flavour Split:**
Over every strict ordered commutative ring `S` with `1 ≤ q`,
`4 * (-(q + 1) * polyPV3 q) ≤ 3 * (q^3 * (2*q - 1) * (q^2 + 1)^3)`. -/
theorem c1_v3_flavour_cap_three_quarters_orderedRing
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] {q : S} (hq : (1 : S) ≤ q) :
    4 * (-(q + 1) * polyPV3 q) ≤ 3 * (q ^ 3 * (2 * q - 1) * (q ^ 2 + 1) ^ 3) := by
  set t : S := q - 1
  have ht : (0 : S) ≤ t := sub_nonneg.mpr hq
  have hqt : q = 1 + t := by simp [t]
  rw [hqt]
  unfold polyPV3
  have hident :
      3 * ((1 + t) ^ 3 * (2 * (1 + t) - 1) * ((1 + t) ^ 2 + 1) ^ 3) -
        4 * (-((1 + t) + 1) *
          ((1 + t) ^ 12 - 3 * (1 + t) ^ 10 + 3 * (1 + t) ^ 8 - 5 * (1 + t) ^ 6 +
            3 * (1 + t) ^ 4 - 3 * (1 + t) ^ 2 + 1)) =
      t * (4 * t ^ 12 + 56 * t ^ 11 + 348 * t ^ 10 + 1270 * t ^ 9 + 3029 * t ^ 8 +
        4989 * t ^ 7 + 5887 * t ^ 6 + 5147 * t ^ 5 + 3456 * t ^ 4 + 1842 * t ^ 3 +
        792 * t ^ 2 + 252 * t + 36) := by
    ring
  have hnonneg :
      (0 : S) ≤ t * (4 * t ^ 12 + 56 * t ^ 11 + 348 * t ^ 10 + 1270 * t ^ 9 + 3029 * t ^ 8 +
        4989 * t ^ 7 + 5887 * t ^ 6 + 5147 * t ^ 5 + 3456 * t ^ 4 + 1842 * t ^ 3 +
        792 * t ^ 2 + 252 * t + 36) := by
    positivity
  linarith

end WedderburnGPMTAndTwoRowIsolation

/-! ## Section 4: Intra-Nucleon Quark-Pair Charge Split, Pion-Compton `ℏc` Cancellation, and Cottingham–KMS Balance -/

section IntraNucleonEMAndCottinghamBridge

variable {R : Type*} [CommRing R]

/-- Total constituent charge `q_1 + q_2 + q_3` of a three-strand baryon. -/
def quarkTotCharge (q1 q2 q3 : R) : R := q1 + q2 + q3

/-- Intra-nucleon unordered quark-pair charge sum `q_1 q_2 + q_1 q_3 + q_2 q_3`. -/
def quarkPairSum (q1 q2 q3 : R) : R := q1 * q2 + q1 * q3 + q2 * q3

/-- Constituent self-energy squared-charge sum `q_1^2 + q_2^2 + q_3^2`. -/
def quarkSelfSqSum (q1 q2 q3 : R) : R := q1 ^ 2 + q2 ^ 2 + q3 ^ 2

/-- **Intra-Nucleon Quark-Pair and Constituent Charge Splits (`3 * ΔQ = -1`):**
Whenever `3 * inv3 = 1`, setting `q_u = 2 * inv3` and `q_d = -inv3` yields:
- total charges `Q_tot(u, u, d) = 1` and `Q_tot(u, d, d) = 0`, so `Q_tot(n)^2 - Q_tot(p)^2 = -1`;
- pairwise Coulomb products `Q_pair(u, u, d) = 0` and `3 * Q_pair(u, d, d) = -1`, so
  `3 * (Q_pair(n) - Q_pair(p)) = -1`;
- constituent squared charges `Q_self(u, u, d) = 1` and `3 * Q_self(u, d, d) = 2`, so
  `3 * (Q_self(n) - Q_self(p)) = -1`. -/
theorem quarkPair_neutron_minus_proton_cleared {inv3 : R} (h3 : (3 : R) * inv3 = 1) :
    let qu : R := 2 * inv3
    let qd : R := -inv3
    quarkTotCharge qu qu qd = 1 ∧
    quarkTotCharge qu qd qd = 0 ∧
    (quarkTotCharge qu qd qd) ^ 2 - (quarkTotCharge qu qu qd) ^ 2 = -1 ∧
    quarkPairSum qu qu qd = 0 ∧
    3 * quarkPairSum qu qd qd = -1 ∧
    3 * (quarkPairSum qu qd qd - quarkPairSum qu qu qd) = -1 ∧
    quarkSelfSqSum qu qu qd = 1 ∧
    3 * quarkSelfSqSum qu qd qd = 2 ∧
    3 * (quarkSelfSqSum qu qd qd - quarkSelfSqSum qu qu qd) = -1 := by
  intro qu qd
  dsimp [qu, qd]
  unfold quarkTotCharge quarkPairSum quarkSelfSqSum
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · linear_combination h3
  · ring
  · linear_combination (-3 * inv3 - 1) * h3
  · ring
  · linear_combination (-3 * inv3 - 1) * h3
  · linear_combination (-3 * inv3 - 1) * h3
  · linear_combination (3 * inv3 + 1) * h3
  · linear_combination (6 * inv3 + 2) * h3
  · linear_combination (-3 * inv3 - 1) * h3

/-- **Pion-Compton `ℏc` Cancellation over `[CommRing R]`:**
When the intra-nucleon electromagnetic radius is parameterized in reduced pion-Compton units as
`r = cLen * hc * mPi⁻¹` for units `cLen, hc, mPi : Rˣ`, the Coulomb energy `f * α * qSplit * hc * r⁻¹`
cancels `hc` identically to `f * α * qSplit * mPi * cLen⁻¹`. -/
theorem pion_compton_em_cancels_hc (f alpha qSplit : R) (cLen hc mPi : Rˣ) :
    let r : Rˣ := cLen * hc * mPi⁻¹
    f * alpha * qSplit * (hc : R) * (↑r⁻¹ : R) =
      f * alpha * qSplit * (mPi : R) * (↑cLen⁻¹ : R) := by
  intro r
  have hr : (↑r⁻¹ : R) = (mPi : R) * (↑hc⁻¹ : R) * (↑cLen⁻¹ : R) := by
    dsimp [r]
    simp only [mul_inv_rev, inv_inv, Units.val_mul]
    ring
  have hhc : (hc : R) * (↑hc⁻¹ : R) = 1 := Units.mul_inv hc
  rw [hr]
  linear_combination (f * alpha * qSplit * (mPi : R) * (↑cLen⁻¹ : R)) * hhc

/-- **Cleared Sixth-Power Ratio between FCC Close-Packed Cell Radius and Pion-Compton Scale:**
In the FCC cluster geometry `r_0^FCC = (3 / (4 π √2))^{1/3} (3/2) λ̄_π`, if `cFcc` denotes the
dimensionless ratio `r_0^FCC / λ̄_π` satisfying `32 * piVal * sqrt2 * cFcc^3 = 81` with `sqrt2^2 = 2`,
then `2048 * piVal^2 * cFcc^6 = 6561`. -/
theorem fcc_vs_pion_compton_sixth_power_cleared {piVal sqrt2 cFcc : R}
    (hsq2 : sqrt2 ^ 2 = 2) (hfcc : 32 * piVal * sqrt2 * cFcc ^ 3 = 81) :
    2048 * piVal ^ 2 * cFcc ^ 6 = 6561 := by
  linear_combination
    -(1024 * piVal ^ 2 * cFcc ^ 6) * hsq2 +
    (32 * piVal * sqrt2 * cFcc ^ 3 + 81) * hfcc

/-- **Multiplicative KMS Log-Homomorphism Spectator Cancellation and `q = 1` Vanishing:**
For any multiplicative homomorphism `L : Rˣ → K` (`L (x * y) = L x + L y`, matching
`QOU.Nuclear.NineStrandBetaAmplitude.UnitLog`), the `K`-weighted proton (`q * wTr`) and neutron
(`q⁻¹ * wTr`) sector weights satisfy `L (q * wTr) - L (q⁻¹ * wTr) = 2 * L q` independently of the
spectator unit `wTr : Rˣ`, and vanish identically at `q = 1`. -/
theorem spectator_twoRow_cancels_in_kms_log_ratio {K : Type*} [CommRing K]
    (L : Rˣ → K) (hL : ∀ x y : Rˣ, L (x * y) = L x + L y) (q wTr : Rˣ) :
    L (q * wTr) - L (q⁻¹ * wTr) = 2 * L q ∧
    L ((1 : Rˣ) * wTr) - L ((1 : Rˣ)⁻¹ * wTr) = 0 := by
  have h1 : L 1 = 0 := by
    have h := hL 1 1
    rw [mul_one] at h
    linear_combination -h
  have hinv : L q⁻¹ = -L q := by
    have h := hL q q⁻¹
    rw [mul_inv_cancel, h1] at h
    linear_combination -h
  refine ⟨?_, ?_⟩
  · rw [hL q wTr, hL q⁻¹ wTr, hinv]
    ring
  · simp

/-- **Cottingham Strong + Electromagnetic Split Coupled to the Nine-Strand KMS Dichotomy:**
When the total nucleon mass difference splits additively into strong and intra-nucleon
electromagnetic contributions `mn - mp = dmStrong + dEem` (`[cottingham1963]`, `[borsanyi-et-al-2015]`)
and the nine-strand strong transition satisfies the energy balance `ΔF = dmStrong + EΩ - me`
(`QOU.Nuclear.NineStrandConjectureReductions.NineStrandEnergyBalance`):
1. `mn - mp = me + ΔF - EΩ + dEem` and `(mn - (mp + me)) = ΔF - EΩ + dEem`;
2. `mn - mp = me + ΔF + dEem` holds if and only if `EΩ = 0` (the Cottingham-dressed Hopf-quantum
   condition `C9-H`);
3. `mn - mp = ΔF + dEem` holds if and only if `EΩ = me` (the Cottingham-dressed closure-invariant
   log-law reading). -/
theorem cottingham_kms_hopf_vs_closure_dichotomy {K : Type*} [CommRing K]
    (mn mp me dmStrong dEem EΩ ΔF : K)
    (hcott : mn - mp = dmStrong + dEem)
    (hbal : ΔF = dmStrong + EΩ - me) :
    (mn - mp = me + ΔF - EΩ + dEem ∧ mn - (mp + me) = ΔF - EΩ + dEem) ∧
    (mn - mp = me + ΔF + dEem ↔ EΩ = 0) ∧
    (mn - mp = ΔF + dEem ↔ EΩ = me) := by
  refine ⟨⟨by linear_combination hcott - hbal, by linear_combination hcott - hbal⟩, ?_, ?_⟩
  · constructor
    · intro h; linear_combination hcott - hbal - h
    · intro h0; linear_combination hcott - hbal - h0
  · constructor
    · intro h; linear_combination hcott - hbal - h
    · intro he; linear_combination hcott - hbal - he

end IntraNucleonEMAndCottinghamBridge

/-! ## Section 5: Master Bridge Package for Folio Reference -/

/-- Master package bundling classical `q = 1` isospin restoration, the Convention-D two-row `(2,1)`
plus GPMT `(1^3)` modified-trace decomposition, the Schur–Weyl `V^3` polynomial identity, and the
intra-nucleon quark-pair / pion-Compton electromagnetic bridge over arbitrary `[CommRing R]`. -/
theorem neutron_proton_isospin_two_row_and_em_bridge_package
    {R : Type*} [CommRing R] (q : Rˣ) (z sgn : R)
    (hz : ((q : R) ^ 2 + 1) * z = (q : R) ^ 3)
    {inv2 inv3 : R} (h2 : (2 : R) * inv2 = 1) (h3 : (3 : R) * inv3 = 1)
    (v : Fin 6 → R) :
    let h : R := (q : R) - (↑q⁻¹ : R)
    (nuc11NeutronCoord (0 : R) 0 - nuc11ProtonCoord (0 : R) 0 = 0 ∧
      chi21H h (deltaSCoord h inv2) = 0) ∧
    (((q : R) ^ 2 + 1) ^ 2 * trM z h v =
        ((q : R) ^ 4 + 1) * chiNF (q : R) v + (q : R) ^ 2 * chi21H h v ∧
      ((q : R) ^ 2 + 1) ^ 2 * ((q : R) ^ 4 + (q : R) ^ 2 + 1) * trM z h v +
          sgn * ((q : R) ^ 2 + 1) * (q : R) ^ 3 * chiNF (-(↑q⁻¹ : R)) v =
        ((q : R) ^ 4 + 1) * ((q : R) ^ 4 + (q : R) ^ 2 + 1) * chiNF (q : R) v +
        (q : R) ^ 2 * ((q : R) ^ 4 + (q : R) ^ 2 + 1) * chi21H h v +
        sgn * ((q : R) ^ 2 + 1) * chi111Scaled (q : R) v) ∧
    (4 * (chi21H h (nuc11NeutronCoord h (-h * inv2)) -
        chi21H h (nuc11ProtonCoord h (-h * inv2))) =
        h * (h ^ 2 + 2) * (2 * h ^ 6 + 7 * h ^ 4 + 3 * h ^ 2 - 1) ∧
      (q : R) ^ 6 * (chiNF (q : R) (borromeanV3Coord h) + chi21H h (borromeanV3Coord h)) =
        -polyPV3 (q : R)) ∧
    (3 * (quarkPairSum (2 * inv3) (-inv3) (-inv3) - quarkPairSum (2 * inv3) (2 * inv3) (-inv3)) = -1 ∧
      3 * (quarkSelfSqSum (2 * inv3) (-inv3) (-inv3) - quarkSelfSqSum (2 * inv3) (2 * inv3) (-inv3)) = -1) := by
  intro h
  refine ⟨⟨(isospin_restoration_at_h_zero inv2).2.2.2.2.2.1, chi21H_deltaS_eq_zero h inv2⟩,
    ⟨trM_conventionD_cleared_twoRow_sum q z hz v, trM_gpmt_cleared_threeBlock_sum q z sgn hz v⟩,
    ⟨four_mul_chi21H_nuc11_diff h h2, borromeanV3_twoRow_weightTrace_eq_neg_polyPV3 q⟩,
    ⟨(quarkPair_neutron_minus_proton_cleared h3).2.2.2.2.2.1,
      (quarkPair_neutron_minus_proton_cleared h3).2.2.2.2.2.2.2.2⟩⟩

/-- **Full package for `prop:neutron-proton-isospin-two-row-em-bridge`.** Extends
`neutron_proton_isospin_two_row_and_em_bridge_package` with the remaining assertions proved in this
module: (1) all `h = 0` restorations including `Δ_S(0) = 0` (`isospin_restoration_at_h_zero`), the
universal factorisation of each difference as `h` times a vector
(`universal_leading_slope_h_factorization`) and `χ_{(2,1)}(h; Δ_S(h)) = 0` for every `h`
(`chi21H_deltaS_eq_zero`); (2) cyclicity of `χ_{(2,1)}` (`chi21H_mulNF_comm`) and
`q³ χ_{(3)}(-q⁻¹; v) = χ̃_{(1³)}(q; v)` (`unit_pow3_mul_chi111_eq_scaled`); (3) the `(3)` and
`(1³)` eleven-crossing differences (`four_q_mul_chi3_nuc11_diff`,
`four_q_pow5_mul_chi111_nuc11_diff`), the ordered `3/4` bound
(`c1_v3_flavour_cap_three_quarters_orderedRing`) and the spectator cancellation
(`spectator_twoRow_cancels_in_kms_log_ratio`); (4) the full charge table
(`quarkPair_neutron_minus_proton_cleared`), the `ħc` cancellation (`pion_compton_em_cancels_hc`)
and the sixth-power ratio (`fcc_vs_pion_compton_sixth_power_cleared`). -/
theorem neutron_proton_isospin_two_row_and_em_bridge_full_package.{u}
    {R : Type u} [CommRing R] (q : Rˣ) (z sgn : R)
    (hz : ((q : R) ^ 2 + 1) * z = (q : R) ^ 3)
    {inv2 inv3 : R} (h2 : (2 : R) * inv2 = 1) (h3 : (3 : R) * inv3 = 1)
    (v : Fin 6 → R) :
    let h : R := (q : R) - (↑q⁻¹ : R)
    -- the existing package
    ((nuc11NeutronCoord (0 : R) 0 - nuc11ProtonCoord (0 : R) 0 = 0 ∧
      chi21H h (deltaSCoord h inv2) = 0) ∧
    (((q : R) ^ 2 + 1) ^ 2 * trM z h v =
        ((q : R) ^ 4 + 1) * chiNF (q : R) v + (q : R) ^ 2 * chi21H h v ∧
      ((q : R) ^ 2 + 1) ^ 2 * ((q : R) ^ 4 + (q : R) ^ 2 + 1) * trM z h v +
          sgn * ((q : R) ^ 2 + 1) * (q : R) ^ 3 * chiNF (-(↑q⁻¹ : R)) v =
        ((q : R) ^ 4 + 1) * ((q : R) ^ 4 + (q : R) ^ 2 + 1) * chiNF (q : R) v +
        (q : R) ^ 2 * ((q : R) ^ 4 + (q : R) ^ 2 + 1) * chi21H h v +
        sgn * ((q : R) ^ 2 + 1) * chi111Scaled (q : R) v) ∧
    (4 * (chi21H h (nuc11NeutronCoord h (-h * inv2)) -
        chi21H h (nuc11ProtonCoord h (-h * inv2))) =
        h * (h ^ 2 + 2) * (2 * h ^ 6 + 7 * h ^ 4 + 3 * h ^ 2 - 1) ∧
      (q : R) ^ 6 * (chiNF (q : R) (borromeanV3Coord h) + chi21H h (borromeanV3Coord h)) =
        -polyPV3 (q : R)) ∧
    (3 * (quarkPairSum (2 * inv3) (-inv3) (-inv3) - quarkPairSum (2 * inv3) (2 * inv3) (-inv3)) = -1 ∧
      3 * (quarkSelfSqSum (2 * inv3) (-inv3) (-inv3) - quarkSelfSqSum (2 * inv3) (2 * inv3) (-inv3)) = -1)) ∧
    -- item 1
    ((nuc9ProtonCoord (0 : R) 0 = ![0, 0, 1, 0, 0, 0] ∧
      nuc9NeutronCoord (0 : R) 0 = ![0, 0, 1, 0, 0, 0] ∧
      nuc9NeutronCoord (0 : R) 0 - nuc9ProtonCoord (0 : R) 0 = 0 ∧
      nuc11ProtonCoord (0 : R) 0 = ![0, 0, 1, 0, 0, 0] ∧
      nuc11NeutronCoord (0 : R) 0 = ![0, 0, 1, 0, 0, 0] ∧
      nuc11NeutronCoord (0 : R) 0 - nuc11ProtonCoord (0 : R) 0 = 0 ∧
      nuc11GroupedProtonCoord (0 : R) 0 = ![0, 1, 0, 0, 0, 0] ∧
      nuc11GroupedNeutronCoord (0 : R) 0 = ![0, 1, 0, 0, 0, 0] ∧
      nuc11GroupedNeutronCoord (0 : R) 0 - nuc11GroupedProtonCoord (0 : R) 0 = 0 ∧
      deltaSCoord (0 : R) inv2 = 0) ∧
      (∃ (q9 q11 qGrp : R → Fin 6 → R),
        (∀ h : R, nuc9NeutronCoord h (-h * inv2) - nuc9ProtonCoord h (-h * inv2) = h • q9 h) ∧
        (∀ h : R, nuc11NeutronCoord h (-h * inv2) - nuc11ProtonCoord h (-h * inv2) = h • q11 h) ∧
        (∀ h : R, nuc11GroupedNeutronCoord h (-h * inv2) - nuc11GroupedProtonCoord h (-h * inv2) =
          h • qGrp h) ∧
        q9 0 = ![-inv2, 0, 0, 0, -inv2, 0] ∧
        q11 0 = ![-inv2, 0, 0, 0, -inv2, 0] ∧
        qGrp 0 = ![-inv2, 0, 0, 0, -inv2, 0]) ∧
      (∀ h' : R, chi21H h' (deltaSCoord h' inv2) = 0)) ∧
    -- item 2
    ((∀ u w : Fin 6 → R, chi21H h (mulNF h u w) = chi21H h (mulNF h w u)) ∧
      (q : R) ^ 3 * chiNF (-(↑q⁻¹ : R)) v = chi111Scaled (q : R) v) ∧
    -- item 3
    (4 * (q : R) * (chiNF (q : R) (nuc11NeutronCoord h (-h * inv2)) -
        chiNF (q : R) (nuc11ProtonCoord h (-h * inv2))) =
        -((q : R) ^ 2 - 1) * ((q : R) ^ 2 + 1) ^ 2 ∧
      4 * (q : R) ^ 5 * (chiNF (-(↑q⁻¹ : R)) (nuc11NeutronCoord h (-h * inv2)) -
        chiNF (-(↑q⁻¹ : R)) (nuc11ProtonCoord h (-h * inv2))) =
        -((q : R) ^ 2 - 1) * ((q : R) ^ 2 + 1) ^ 2 ∧
      (∀ {S : Type u} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] {p : S},
        (1 : S) ≤ p → 4 * (-(p + 1) * polyPV3 p) ≤ 3 * (p ^ 3 * (2 * p - 1) * (p ^ 2 + 1) ^ 3)) ∧
      (∀ {K : Type u} [CommRing K] (L : Rˣ → K), (∀ x y : Rˣ, L (x * y) = L x + L y) →
        ∀ wTr : Rˣ, L (q * wTr) - L (q⁻¹ * wTr) = 2 * L q)) ∧
    -- item 4
    ((let qu : R := 2 * inv3
      let qd : R := -inv3
      quarkTotCharge qu qu qd = 1 ∧
      quarkTotCharge qu qd qd = 0 ∧
      (quarkTotCharge qu qd qd) ^ 2 - (quarkTotCharge qu qu qd) ^ 2 = -1 ∧
      quarkPairSum qu qu qd = 0 ∧
      3 * quarkPairSum qu qd qd = -1 ∧
      3 * (quarkPairSum qu qd qd - quarkPairSum qu qu qd) = -1 ∧
      quarkSelfSqSum qu qu qd = 1 ∧
      3 * quarkSelfSqSum qu qd qd = 2 ∧
      3 * (quarkSelfSqSum qu qd qd - quarkSelfSqSum qu qu qd) = -1) ∧
      (∀ (f alpha qSplit : R) (cLen hc mPi : Rˣ),
        let r : Rˣ := cLen * hc * mPi⁻¹
        f * alpha * qSplit * (hc : R) * (↑r⁻¹ : R) =
          f * alpha * qSplit * (mPi : R) * (↑cLen⁻¹ : R)) ∧
      (∀ {piVal sqrt2 cFcc : R}, sqrt2 ^ 2 = 2 → 32 * piVal * sqrt2 * cFcc ^ 3 = 81 →
        2048 * piVal ^ 2 * cFcc ^ 6 = 6561)) := by
  intro h
  exact ⟨neutron_proton_isospin_two_row_and_em_bridge_package q z sgn hz h2 h3 v,
    ⟨isospin_restoration_at_h_zero inv2, universal_leading_slope_h_factorization h2,
      fun h' => chi21H_deltaS_eq_zero h' inv2⟩,
    ⟨chi21H_mulNF_comm h, unit_pow3_mul_chi111_eq_scaled q v⟩,
    ⟨four_q_mul_chi3_nuc11_diff q h2, four_q_pow5_mul_chi111_nuc11_diff q h2,
      fun hp => c1_v3_flavour_cap_three_quarters_orderedRing hp,
      fun L hL wTr => (spectator_twoRow_cancels_in_kms_log_ratio L hL q wTr).1⟩,
    ⟨quarkPair_neutron_minus_proton_cleared h3,
      fun f alpha qSplit cLen hc mPi => pion_compton_em_cancels_hc f alpha qSplit cLen hc mPi,
      fun hsq2 hfcc => fcc_vs_pion_compton_sixth_power_cleared hsq2 hfcc⟩⟩

end QOU.Nuclear.NeutronProtonIsospinTwoRowBridge
