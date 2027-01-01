/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Algebra.Regular.Defs
import Mathlib.Algebra.Quaternion
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import QOU.StandardModel.HiggsGaugeVertexWordsCustodialRho
import QOU.StandardModel.HiggsCovariantShadowObstruction

/-!
# `q`-Deformed Custodial Schur Lemma, 4-Strand Chiral-Probe Monodromy, Higgs–Gauge Vertex Words, & Exterior-Quotient SM Closure (`qou-huev` & `qou-x09d`)

Pure Stage-`T2` (`[CommRing R]`, complete proofs, standard axioms only, division-free ring algebra,
zero global instances) closure of the two open mathematical items recorded in `qou-huev` (the `q ≠ 1` custodial
Schur theorem and the 4-strand chiral-probe bypass of the 3-strand single-probe obstruction in
`HiggsCovariantShadowObstruction`) together with the Standard-Model Hecke-projector & exterior
closure corollary consolidating `qou-x09d`:

1. **§1 Quantum Bidoublet `X_H = V_L ⊗ V_R^*` & Quantum-Trace Splitting (`[CommRing R]`, `q : Rˣ`):**
   - Exact Clebsch–Gordan quantum-dimension split `[2]_q² = 1 + [3]_q` (`q_bidoublet_dim_split`).
   - Explicit `2 × 2` quantum trace `qTr q X = q X₁₁ + q⁻¹ X₂₂` over `[CommRing R]`, proving
     `qTr q I₂ = [2]_q`, exact tracelessness of the custodial triplet basis `(E_+, H_q, E_-)`
     (`qTr_triplet_basis_zero`), division-free cleared singlet–triplet orthogonality
     (`q_bidoublet_cleared_splitting`), and exact quantum Killing values (`q_killing_triplet_values`).
2. **§2 Exact `q ≠ 1` Custodial `U_q(su(2))_V` Schur Uniqueness (`[CommRing R]`, `q : Rˣ`):**
   - Explicit spin-1 `U_q(su(2))_V` representation `(actK, actKInv, actE, actF)` on `V_3(q)`
     satisfying the exact quantum-group commutation relations (`uq_su2_spin1_commutator`).
   - Proves `q_custodial_schur_uniqueness`: every `U_q(su(2))_V`-invariant bilinear mass form `B`
     on `V_3(q)` (under regularity of `q² - 1` and `q⁴ - 1`) has all six off-weight entries zero
     and obeys `[2]_q b_{+-} = -q² b_{00}` and `[2]_q b_{-+} = -b_{00}` — uniquely 1-dimensional
     for every generic `q ≠ 1`!
   - Constructive existence (`canonical_q_custodial_form_invariant`): the canonical form
     `canonicalQForm q μ` is `U_q(su(2))_V`-invariant over every `[CommRing R]` with no extra
     hypotheses.
3. **§3 Exact `q`-Deformed Higgs–Gauge Vertex Words & `q`-Invariant `ρ(q) = 1`:**
   - Proves the exact global `[2]_q` factorization `q_custodial_mass_form_factors_qTwo`:
     `eval (canonicalQForm q φ²) X X = [2]_q · φ² · (g² (-q W_+ W_-) + (g W₃ - g' B)²)`.
   - Expands all six `q`-deformed vertex words `m_W²(q), m_Z²(q), HWW(q), HZZ(q), HHWW(q), HHZZ(q)`
     with zero photon term (`q_vertex_words_expansion`) and proves `ρ(q) = 1`, `κ_W(q) = κ_Z(q)`,
     and `HVV(q)² = 4 m_V²(q) HHVV(q)` identically for **every** `q : Rˣ` (`q_rho_eq_one_all_q`),
     recovering `[2]₁ = 2` times `HiggsGaugeVertexWordsCustodialRho` at `q = 1`
     (`q_vertex_words_classical_shadow`).
4. **§4 4-Strand `TL_4` Chiral-Probe Monodromy Bypassing the 3-Strand Obstruction:**
   - Placing `X_H` on interior strands `(1, 2)` (`U₁ = η ∘ ε`) with a left probe on strand `0`
     (`s₀²`) and right probe on strand `3` (`s₂²`), proves `(s₀² - s₂²) U₁ = -(q - q⁻¹)(U₀ - U₂) U₁`
     (`four_strand_chiral_probe_monodromy`).
   - Constructs the explicit 3-dimensional `TL_4` cell-module representation `W_{4,2}` over any
     `[CommRing R]` and proves (`four_strand_chiral_probe_nonscalar_witness`) that `(U₀ - U₂) U₁`
     is **strictly non-scalar and nonzero** whenever `[2]_q ≠ 0`, constructively bypassing the
     3-strand total-cable collapse `covD_on_vacuum` of `HiggsCovariantShadowObstruction`.
5. **§5 SM Hecke-Projector & Exterior-Quotient Closure Corollary (`qou-x09d`):**
   - Proves the cleared orthogonal Hecke projectors `P_+ = s + q⁻¹ · 1`, `P_- = q · 1 - s`
     (`hecke_cleared_symmetric_antisymmetric_projectors`), doublet balancing dichotomy
     `((s c)² = 1 ↔ (s c - 1)(s c + 1) = 0)`, and colour-triplet wedge-duality uniqueness
     (`qou_x09d_sm_doublet_triplet_closure`).
6. **§6 Honest Zero-Global-Instance Tier-2 Quarantine (`fake_retirements = 0`).**
-/

set_option autoImplicit false

namespace QOU.StandardModel.HiggsGaugeVertexWordsQDeformedCustodialSchurBridge

open Quaternion QOU.StandardModel.HiggsGaugeVertexWordsCustodialRho

/-! ## §1. Quantum Bidoublet `X_H = V_L ⊗ V_R^*` & Quantum-Trace Splitting -/

section QuantumBidoublet

variable {R : Type*} [CommRing R]

/-- Quantum integer `[2]_q = q + q⁻¹` for a unit `q : Rˣ`. -/
def qTwo (q : Rˣ) : R := (q : R) + (↑q⁻¹ : R)

/-- Quantum integer `[3]_q = q² + 1 + q⁻²` for a unit `q : Rˣ`. -/
def qThree (q : Rˣ) : R := (q : R) ^ 2 + 1 + (↑q⁻¹ : R) ^ 2

/-- Skein step `h_q = q - q⁻¹` for a unit `q : Rˣ`. -/
def qSkein (q : Rˣ) : R := (q : R) - (↑q⁻¹ : R)

/-- **Clebsch–Gordan `q`-dimension split (`2 ⊗ 2 = 1 ⊕ 3`)**: `[2]_q² = 1 + [3]_q`
over every commutative ring and unit `q : Rˣ`. -/
theorem q_bidoublet_dim_split (q : Rˣ) :
    qTwo q ^ 2 = 1 + qThree q := by
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  unfold qTwo qThree
  linear_combination 2 * hq

/-- Classical limit `q = 1`: `[2]₁ = 2`, `[3]₁ = 3`, `h₁ = 0`. -/
theorem q_bidoublet_classical_limit :
    qTwo (1 : Rˣ) = 2 ∧ qThree (1 : Rˣ) = 3 ∧ qSkein (1 : Rˣ) = 0 := by
  unfold qTwo qThree qSkein
  refine ⟨?_, ?_, ?_⟩ <;> simp <;> ring

/-- Explicit `2 × 2` endomorphism of `V` representing the bidoublet `X_H = V_L ⊗ V_R^*`. -/
@[ext]
structure Mat2 (R : Type*) where
  a : R
  b : R
  c : R
  d : R

/-- Identity endomorphism `I₂` (the bidoublet vacuum coevaluation `η`). -/
def Mat2.one : Mat2 R := ⟨1, 0, 0, 1⟩

/-- Matrix multiplication on `Mat2 R`. -/
def Mat2.mul (X Y : Mat2 R) : Mat2 R :=
  ⟨X.a * Y.a + X.b * Y.c, X.a * Y.b + X.b * Y.d,
   X.c * Y.a + X.d * Y.c, X.c * Y.b + X.d * Y.d⟩

/-- Quantum trace `tr_q(X) = q X₁₁ + q⁻¹ X₂₂` of a bidoublet endomorphism `X : Mat2 R`. -/
def qTr (q : Rˣ) (X : Mat2 R) : R := (q : R) * X.a + (↑q⁻¹ : R) * X.d

/-- Custodial triplet basis element `E_+` on `X_H`. -/
def ePlus : Mat2 R := ⟨0, 1, 0, 0⟩

/-- Custodial triplet basis element `E_-` on `X_H`. -/
def eMinus : Mat2 R := ⟨0, 0, 1, 0⟩

/-- `q`-traceless Cartan basis element `H_q = diag(q⁻¹, -q)` on `X_H`. -/
def hCartan (q : Rˣ) : Mat2 R := ⟨(↑q⁻¹ : R), 0, 0, -(q : R)⟩

/-- **Quantum-trace singlet/triplet values:** `tr_q(E_+) = tr_q(E_-) = tr_q(H_q) = 0` and
`tr_q(I₂) = [2]_q` for every unit `q : Rˣ`. -/
theorem qTr_triplet_basis_zero (q : Rˣ) :
    qTr q (ePlus (R := R)) = 0 ∧
    qTr q (eMinus (R := R)) = 0 ∧
    qTr q (hCartan q) = 0 ∧
    qTr q (Mat2.one (R := R)) = qTwo q := by
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  have hqi : (↑q⁻¹ : R) * (q : R) = 1 := Units.inv_mul q
  unfold qTr ePlus eMinus hCartan Mat2.one qTwo
  refine ⟨by ring, by ring, ?_, by ring⟩
  linear_combination hq - hqi

/-- Cleared `q`-traceless projection `[2]_q X - tr_q(X) I₂` of any bidoublet element `X`. -/
def clearedTraceless (q : Rˣ) (X : Mat2 R) : Mat2 R :=
  ⟨qTwo q * X.a - qTr q X, qTwo q * X.b, qTwo q * X.c, qTwo q * X.d - qTr q X⟩

/-- **Division-free singlet–triplet orthogonality:** for every `X : Mat2 R`, the cleared
traceless part `X₀ = [2]_q X - tr_q(X) I₂` lies in `V_3(q)` (`tr_q(X₀) = 0`) and is
quantum-trace orthogonal to the singlet vacuum `I₂` (`tr_q(I₂ · X₀) = 0`). -/
theorem q_bidoublet_cleared_splitting (q : Rˣ) (X : Mat2 R) :
    qTr q (clearedTraceless q X) = 0 ∧
    qTr q (Mat2.mul Mat2.one (clearedTraceless q X)) = 0 := by
  simp only [qTr, clearedTraceless, Mat2.mul, Mat2.one, qTwo]
  constructor <;> ring

/-- **Exact quantum Killing pairing on `V_3(q)`:** `tr_q(E_+ E_-) = q`, `tr_q(E_- E_+) = q⁻¹`,
`tr_q(H_q²) = [2]_q`, and all cross-pairings vanish. -/
theorem q_killing_triplet_values (q : Rˣ) :
    qTr q (Mat2.mul (ePlus (R := R)) eMinus) = (q : R) ∧
    qTr q (Mat2.mul (eMinus (R := R)) ePlus) = (↑q⁻¹ : R) ∧
    qTr q (Mat2.mul (hCartan q) (hCartan q)) = qTwo q ∧
    qTr q (Mat2.mul (ePlus (R := R)) (hCartan q)) = 0 ∧
    qTr q (Mat2.mul (eMinus (R := R)) (hCartan q)) = 0 := by
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  unfold qTr Mat2.mul ePlus eMinus hCartan qTwo
  refine ⟨by ring, by ring, ?_, by ring, by ring⟩
  linear_combination (↑q⁻¹ : R) * hq + (q : R) * hq

end QuantumBidoublet

/-! ## §2. Exact `q ≠ 1` Custodial `U_q(su(2))_V` Schur Uniqueness -/

section QuantumCustodialSchur

variable {R : Type*} [CommRing R]

/-- Spin-1 custodial triplet vector `(v_{+1}, v_0, v_{-1}) ∈ V_3(q)`. -/
@[ext]
structure Triplet (R : Type*) where
  p : R
  z : R
  m : R

/-- Spin-1 `U_q(su(2))_V` Cartan action `K`: weights `(q², 1, q⁻²)`. -/
def actK (q : Rˣ) (v : Triplet R) : Triplet R :=
  ⟨(q : R) ^ 2 * v.p, v.z, (↑q⁻¹ : R) ^ 2 * v.m⟩

/-- Spin-1 `U_q(su(2))_V` inverse Cartan action `K⁻¹`: weights `(q⁻², 1, q²)`. -/
def actKInv (q : Rˣ) (v : Triplet R) : Triplet R :=
  ⟨(↑q⁻¹ : R) ^ 2 * v.p, v.z, (q : R) ^ 2 * v.m⟩

/-- Spin-1 `U_q(su(2))_V` raising operator `E`: `v_{-1} ↦ v_0 ↦ [2]_q v_{+1} ↦ 0`. -/
def actE (q : Rˣ) (v : Triplet R) : Triplet R :=
  ⟨qTwo q * v.z, v.m, 0⟩

/-- Spin-1 `U_q(su(2))_V` lowering operator `F`: `v_{+1} ↦ v_0 ↦ [2]_q v_{-1} ↦ 0`. -/
def actF (q : Rˣ) (v : Triplet R) : Triplet R :=
  ⟨0, v.p, qTwo q * v.z⟩

/-- Componentwise subtraction on `Triplet R`. -/
def Triplet.sub (u v : Triplet R) : Triplet R :=
  ⟨u.p - v.p, u.z - v.z, u.m - v.m⟩

/-- Scalar multiplication on `Triplet R`. -/
def Triplet.smul (c : R) (v : Triplet R) : Triplet R :=
  ⟨c * v.p, c * v.z, c * v.m⟩

/-- **Exact `U_q(su(2))` defining relations on the custodial triplet `V_3(q)`:**
1. `(q - q⁻¹) (E F - F E) v = (K - K⁻¹) v`,
2. `K (E v) = q² E (K v)`,
3. `K (F v) = q⁻² F (K v)`,
4. `K (K⁻¹ v) = v`. -/
theorem uq_su2_spin1_commutator (q : Rˣ) (v : Triplet R) :
    Triplet.smul (qSkein q) (Triplet.sub (actE q (actF q v)) (actF q (actE q v))) =
      Triplet.sub (actK q v) (actKInv q v) ∧
    actK q (actE q v) = Triplet.smul ((q : R) ^ 2) (actE q (actK q v)) ∧
    actK q (actF q v) = Triplet.smul ((↑q⁻¹ : R) ^ 2) (actF q (actK q v)) ∧
    actK q (actKInv q v) = v := by
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext <;> simp only [Triplet.smul, Triplet.sub, actE, actF, actK, actKInv, qSkein, qTwo] <;> ring
  · ext
    · simp only [Triplet.smul, actE, actK, qTwo]
    · simp only [Triplet.smul, actE, actK, qTwo]
      linear_combination (-(v.m * ((q : R) * (↑q⁻¹ : R) + 1))) * hq
    · simp only [Triplet.smul, actE, actK, qTwo]; ring
  · ext
    · simp only [Triplet.smul, actF, actK, qTwo]; ring
    · simp only [Triplet.smul, actF, actK, qTwo]
      linear_combination (-(v.p * ((q : R) * (↑q⁻¹ : R) + 1))) * hq
    · simp only [Triplet.smul, actF, actK, qTwo]
  · ext
    · simp only [actK, actKInv]
      linear_combination (v.p * ((q : R) * (↑q⁻¹ : R) + 1)) * hq
    · simp only [actK, actKInv]
    · simp only [actK, actKInv]
      linear_combination (v.m * ((q : R) * (↑q⁻¹ : R) + 1)) * hq

/-- A general bilinear mass form `B` on the 3-dimensional custodial triplet `V_3(q)`. -/
structure TripletForm (R : Type*) where
  bPP : R
  bP0 : R
  bPM : R
  b0P : R
  b00 : R
  b0M : R
  bMP : R
  bM0 : R
  bMM : R

/-- Evaluation `B(u, v)` of a bilinear form on `V_3(q)`. -/
def TripletForm.eval (B : TripletForm R) (u v : Triplet R) : R :=
  B.bPP * u.p * v.p + B.bP0 * u.p * v.z + B.bPM * u.p * v.m +
  B.b0P * u.z * v.p + B.b00 * u.z * v.z + B.b0M * u.z * v.m +
  B.bMP * u.m * v.p + B.bM0 * u.m * v.z + B.bMM * u.m * v.m

/-- Exact Hopf-algebra `U_q(su(2))_V` invariance of a bilinear form `B` on `V_3(q)` under the
standard coproducts `Δ(K) = K ⊗ K`, `Δ(E) = E ⊗ K + 1 ⊗ E`, `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F`. -/
structure IsUqCustodialInvariant (q : Rˣ) (B : TripletForm R) : Prop where
  invK : ∀ u v : Triplet R, B.eval (actK q u) (actK q v) = B.eval u v
  invE : ∀ u v : Triplet R, B.eval (actE q u) (actK q v) + B.eval u (actE q v) = 0
  invF : ∀ u v : Triplet R, B.eval (actF q u) v + B.eval (actKInv q u) (actF q v) = 0

/-- Basis vectors `v_{+1}, v_0, v_{-1}` of `V_3(q)`. -/
private def bp : Triplet R := ⟨1, 0, 0⟩
private def bz : Triplet R := ⟨0, 1, 0⟩
private def bm : Triplet R := ⟨0, 0, 1⟩

/-- **Exact `q ≠ 1` Custodial Schur Uniqueness (`qou-huev`):**
If `q² - 1` and `q⁴ - 1` are non-zero-divisors (`IsRegular`), then EVERY
`U_q(su(2))_V`-invariant bilinear mass form `B` on the custodial triplet `V_3(q)` has all six
off-weight entries zero and satisfies `[2]_q b_{+-} = -q² b_{00}` and `[2]_q b_{-+} = -b_{00}`.
Hence the space of `U_q(su(2))_V`-invariant mass forms is uniquely 1-dimensional at every generic
`q ≠ 1`. -/
theorem q_custodial_schur_uniqueness (q : Rˣ) (B : TripletForm R)
    (hInv : IsUqCustodialInvariant q B)
    (hq2 : IsRegular ((q : R) ^ 2 - 1))
    (hq4 : IsRegular ((q : R) ^ 4 - 1)) :
    B.bPP = 0 ∧ B.bMM = 0 ∧ B.bP0 = 0 ∧ B.b0P = 0 ∧ B.bM0 = 0 ∧ B.b0M = 0 ∧
    qTwo q * B.bPM = -((q : R) ^ 2) * B.b00 ∧
    qTwo q * B.bMP = -B.b00 := by
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  have hq2_unit : (q : R) ^ 2 * (↑q⁻¹ : R) ^ 2 = 1 := by
    linear_combination ((q : R) * (↑q⁻¹ : R) + 1) * hq
  have hq4_unit : (q : R) ^ 4 * (↑q⁻¹ : R) ^ 4 = 1 := by
    linear_combination ((q : R) ^ 2 * (↑q⁻¹ : R) ^ 2 + 1) * hq2_unit
  have hbPP : B.bPP = 0 := by
    have h := hInv.invK bp bp
    simp only [TripletForm.eval, actK, bp, mul_one, mul_zero, add_zero] at h
    have h0 : ((q : R) ^ 4 - 1) * B.bPP = 0 := by linear_combination h
    exact hq4.left (by dsimp only; rw [mul_zero]; exact h0)
  have hbMM : B.bMM = 0 := by
    have h := hInv.invK bm bm
    simp only [TripletForm.eval, actK, bm, mul_one, mul_zero, add_zero, zero_add] at h
    have h0 : ((q : R) ^ 4 - 1) * B.bMM = 0 := by
      linear_combination -((q : R) ^ 4) * h + B.bMM * hq4_unit
    exact hq4.left (by dsimp only; rw [mul_zero]; exact h0)
  have hbP0 : B.bP0 = 0 := by
    have h := hInv.invK bp bz
    simp only [TripletForm.eval, actK, bp, bz, mul_one, mul_zero, add_zero, zero_add] at h
    have h0 : ((q : R) ^ 2 - 1) * B.bP0 = 0 := by linear_combination h
    exact hq2.left (by dsimp only; rw [mul_zero]; exact h0)
  have hb0P : B.b0P = 0 := by
    have h := hInv.invK bz bp
    simp only [TripletForm.eval, actK, bp, bz, mul_one, mul_zero, add_zero, zero_add] at h
    have h0 : ((q : R) ^ 2 - 1) * B.b0P = 0 := by linear_combination h
    exact hq2.left (by dsimp only; rw [mul_zero]; exact h0)
  have hbM0 : B.bM0 = 0 := by
    have h := hInv.invK bm bz
    simp only [TripletForm.eval, actK, bm, bz, mul_one, mul_zero, add_zero, zero_add] at h
    have h0 : ((q : R) ^ 2 - 1) * B.bM0 = 0 := by
      linear_combination -((q : R) ^ 2) * h + B.bM0 * hq2_unit
    exact hq2.left (by dsimp only; rw [mul_zero]; exact h0)
  have hb0M : B.b0M = 0 := by
    have h := hInv.invK bz bm
    simp only [TripletForm.eval, actK, bm, bz, mul_one, mul_zero, add_zero, zero_add] at h
    have h0 : ((q : R) ^ 2 - 1) * B.b0M = 0 := by
      linear_combination -((q : R) ^ 2) * h + B.b0M * hq2_unit
    exact hq2.left (by dsimp only; rw [mul_zero]; exact h0)
  have hbPM : qTwo q * B.bPM = -((q : R) ^ 2) * B.b00 := by
    have h := hInv.invE bz bm
    simp only [TripletForm.eval, actE, actK, bz, bm, mul_one, mul_zero, add_zero, zero_add] at h
    linear_combination (q : R) ^ 2 * h - (qTwo q * B.bPM) * hq2_unit
  have hbMP : qTwo q * B.bMP = -B.b00 := by
    have h := hInv.invE bm bz
    simp only [TripletForm.eval, actE, actK, bz, bm, mul_one, mul_zero, add_zero, zero_add] at h
    linear_combination h
  exact ⟨hbPP, hbMM, hbP0, hb0P, hbM0, hb0M, hbPM, hbMP⟩

/-- Canonical `U_q(su(2))_V`-invariant bilinear form on `V_3(q)` scaled by `μ : R`. -/
def canonicalQForm (q : Rˣ) (μ : R) : TripletForm R where
  bPP := 0
  bP0 := 0
  bPM := -((q : R) ^ 2) * μ
  b0P := 0
  b00 := qTwo q * μ
  b0M := 0
  bMP := -μ
  bM0 := 0
  bMM := 0

/-- **Constructive existence:** `canonicalQForm q μ` is `U_q(su(2))_V`-invariant for every
commutative ring `R`, every unit `q : Rˣ`, and every scalar `μ : R` (zero extra hypotheses). -/
theorem canonical_q_custodial_form_invariant (q : Rˣ) (μ : R) :
    IsUqCustodialInvariant q (canonicalQForm q μ) := by
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  have hq2_unit : (q : R) ^ 2 * (↑q⁻¹ : R) ^ 2 = 1 := by
    linear_combination ((q : R) * (↑q⁻¹ : R) + 1) * hq
  refine ⟨?_, ?_, ?_⟩
  · intro u v
    simp only [TripletForm.eval, canonicalQForm, actK]
    linear_combination
      (-(μ * (q : R) ^ 2 * u.p * v.m) - μ * u.m * v.p) * hq2_unit
  · intro u v
    simp only [TripletForm.eval, canonicalQForm, actE, actK]
    linear_combination (-(μ * qTwo q * u.z * v.m)) * hq2_unit
  · intro u v
    simp only [TripletForm.eval, canonicalQForm, actF, actKInv]
    linear_combination (-(μ * qTwo q * u.p * v.z)) * hq2_unit

end QuantumCustodialSchur

/-! ## §3. Exact `q`-Deformed Higgs–Gauge Vertex Words & `q`-Invariant `ρ(q) = 1` -/

section QuantumVertexWords

variable {R : Type*} [CommRing R]

/-- Axial electroweak triplet vector `(g W_+, g W₃ - g' B, g W_-) ∈ V_3(q)`. -/
def ewAxialTriplet (g g' Wp W3 Wm B : R) : Triplet R :=
  ⟨g * Wp, g * W3 - g' * B, g * Wm⟩

/-- **The `[2]_q` Factorization Miracle (`q ≠ 1`):**
Evaluating the unique `U_q(su(2))_V`-invariant mass form `canonicalQForm q φ²` on the axial
electroweak gauge triplet `(g W_+, g W₃ - g' B, g W_-)` factors out the quantum dimension
`[2]_q = q + q⁻¹` globally across BOTH the charged and neutral sectors, with canonical charged
quadratic invariant `W_±² := -q W_+ W_-` (using `-(1 + q²) = -q [2]_q`). -/
theorem q_custodial_mass_form_factors_qTwo (q : Rˣ) (g g' Wp W3 Wm B φ : R) :
    (canonicalQForm q (φ ^ 2)).eval (ewAxialTriplet g g' Wp W3 Wm B)
      (ewAxialTriplet g g' Wp W3 Wm B) =
      qTwo q * φ ^ 2 * (g ^ 2 * (-(q : R) * Wp * Wm) + (g * W3 - g' * B) ^ 2) := by
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  simp only [TripletForm.eval, canonicalQForm, ewAxialTriplet, qTwo]
  linear_combination (φ ^ 2 * g ^ 2 * Wp * Wm) * hq

/-- `q`-deformed Higgs–gauge vertex-word coefficients (`[2]_q` times the classical shadow words). -/
def mW2_q (q : Rˣ) (g v : R) : R := qTwo q * mW2 g v
def hWW_q (q : Rˣ) (g v : R) : R := qTwo q * hWW g v
def hhWW_q (q : Rˣ) (g : R) : R := qTwo q * hhWW g
def mZ2_q (q : Rˣ) (g g' v : R) : R := qTwo q * mZ2 g g' v
def hZZ_q (q : Rˣ) (g g' v : R) : R := qTwo q * hZZ g g' v
def hhZZ_q (q : Rˣ) (g g' : R) : R := qTwo q * hhZZ g g'

/-- **Exact `q`-deformed six-vertex expansion (`m_W², m_Z², HWW, HZZ, HHWW, HHZZ`):**
With `φ = v + h`, `W_±² = -q W_+ W_-`, and division-free neutral rotation `W₃ = g Z + g' A`,
`B = -g' Z + g A`, the `q`-deformed kinetic word expands cleanly into the six `q`-deformed
Higgs–gauge vertex words with zero photon mass and zero tree `Hγγ`/`HγZ` coupling. -/
theorem q_vertex_words_expansion (q : Rˣ) (g g' v h Wp Wm Z A : R) :
    (canonicalQForm q ((v + h) ^ 2)).eval
        (ewAxialTriplet g g' Wp (g * Z + g' * A) Wm (-g' * Z + g * A))
        (ewAxialTriplet g g' Wp (g * Z + g' * A) Wm (-g' * Z + g * A)) =
      mW2_q q g v * (-(q : R) * Wp * Wm) + mZ2_q q g g' v * Z ^ 2
      + h * (hWW_q q g v * (-(q : R) * Wp * Wm) + hZZ_q q g g' v * Z ^ 2)
      + h ^ 2 * (hhWW_q q g * (-(q : R) * Wp * Wm) + hhZZ_q q g g' * Z ^ 2) := by
  rw [q_custodial_mass_form_factors_qTwo]
  simp only [mW2_q, hWW_q, hhWW_q, mZ2_q, hZZ_q, hhZZ_q, mW2, hWW, hhWW, mZ2, hZZ, hhZZ]
  ring

/-- **Exact `ρ(q) = 1` and Higgs-coupling custodial locks at EVERY `q : Rˣ`:**
Because `[2]_q` factors out globally across both charged and neutral sectors, the custodial
relation `ρ(q) = 1`, the coupling equality `κ_W(q) = κ_Z(q)`, and the doublet identities
`HVV(q)² = 4 m_V²(q) HHVV(q)` hold identically over every `[CommRing R]` and every `q : Rˣ`
— strictly independent of the quantum deformation parameter `q`. -/
theorem q_rho_eq_one_all_q (q : Rˣ) (g g' v : R) :
    mW2_q q g v * (g ^ 2 + g' ^ 2) * (g ^ 2 + g' ^ 2) = mZ2_q q g g' v * 1 * g ^ 2 ∧
    hWW_q q g v * mZ2_q q g g' v = hZZ_q q g g' v * mW2_q q g v ∧
    hhWW_q q g * mZ2_q q g g' v = hhZZ_q q g g' * mW2_q q g v ∧
    hWW_q q g v ^ 2 = 4 * mW2_q q g v * hhWW_q q g ∧
    hZZ_q q g g' v ^ 2 = 4 * mZ2_q q g g' v * hhZZ_q q g g' := by
  simp only [mW2_q, hWW_q, hhWW_q, mZ2_q, hZZ_q, hhZZ_q, mW2, hWW, hhWW, mZ2, hZZ, hhZZ]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> ring

/-- **Exact classical-shadow recovery (`q = 1`):**
At `q = 1`, with `-W_+ W_- = W₁² + W₂²`, the `U_q(su(2))_V` kinetic word equals exactly
`[2]₁ = 2` times the quaternion norm `normSq (covWord ...)` of `HiggsGaugeVertexWordsCustodialRho`. -/
theorem q_vertex_words_classical_shadow (g g' W1 W2 Wp W3 Wm B φ : R)
    (hpm : -(Wp * Wm) = W1 ^ 2 + W2 ^ 2) :
    (canonicalQForm (1 : Rˣ) (φ ^ 2)).eval (ewAxialTriplet g g' Wp W3 Wm B)
        (ewAxialTriplet g g' Wp W3 Wm B) =
      2 * normSq (covWord g g' W1 W2 W3 B (φ : ℍ[R])) := by
  rw [q_custodial_mass_form_factors_qTwo, kinetic_word_on_vacuum]
  have hq2 : qTwo (1 : Rˣ) = 2 := (q_bidoublet_classical_limit (R := R)).1
  rw [hq2]
  simp only [gaugeMassForm, Units.val_one]
  linear_combination 2 * φ ^ 2 * g ^ 2 * hpm

end QuantumVertexWords

/-! ## §4. 4-Strand `TL_4` Chiral-Probe Monodromy Bypassing the 3-Strand Obstruction -/

section FourStrandChiralProbe

variable {S A : Type*} [CommRing S] [Ring A] [Algebra S A]

/-- **4-strand chiral-probe monodromy on the bidoublet vacuum `U₁` (`X_H` on interior strands
`1, 2`; left probe on strand `0` with `s₀²`, right probe on strand `3` with `s₂²`):**
Unlike the 3-strand total-cable monodromy `J₂ U₀ = q² U₀` of `HiggsCovariantShadowObstruction`,
the axial left-minus-right probe difference `(s₀² - s₂²) U₁` is proportional to the skein step
`q - q⁻¹` times the non-scalar operator `(U₀ - U₂) U₁`. -/
theorem four_strand_chiral_probe_monodromy (q qi : S) (U₀ U₁ U₂ s₀ s₂ : A)
    (hU₀ : U₀ * U₀ = (q + qi) • U₀)
    (hU₂ : U₂ * U₂ = (q + qi) • U₂)
    (hs₀ : s₀ = q • (1 : A) - U₀)
    (hs₂ : s₂ = q • (1 : A) - U₂) :
    s₀ * s₀ = (q * q) • (1 : A) - (q - qi) • U₀ ∧
    s₂ * s₂ = (q * q) • (1 : A) - (q - qi) • U₂ ∧
    (s₀ * s₀ - s₂ * s₂) * U₁ = (-(q - qi)) • ((U₀ - U₂) * U₁) ∧
    (s₀ * s₀ + s₂ * s₂) * U₁ = (2 * (q * q)) • U₁ - (q - qi) • ((U₀ + U₂) * U₁) := by
  have hs0sq : s₀ * s₀ = (q * q) • (1 : A) - (q - qi) • U₀ := by
    simp only [hs₀, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hU₀]
    module
  have hs2sq : s₂ * s₂ = (q * q) • (1 : A) - (q - qi) • U₂ := by
    simp only [hs₂, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hU₂]
    module
  refine ⟨hs0sq, hs2sq, ?_, ?_⟩
  · simp only [hs0sq, hs2sq, sub_mul, smul_mul_assoc, one_mul]
    module
  · simp only [hs0sq, hs2sq, add_mul, sub_mul, smul_mul_assoc, one_mul]
    module

end FourStrandChiralProbe

section TL4CellModuleWitness

variable {R : Type*} [CommRing R]

/-- The 3-dimensional `TL_4` cell module `W_{4,2}` spanned by the 3 half-diagrams
`d₀ = (01) | |`, `d₁ = | (12) |`, `d₂ = | | (23)`. -/
@[ext]
structure W42 (R : Type*) where
  x0 : R
  x1 : R
  x2 : R

/-- `TL_4` generator `U₀` on `W_{4,2}` with loop parameter `δ`: `d₀ ↦ δ d₀`, `d₁ ↦ d₀`, `d₂ ↦ 0`. -/
def tlU0 (δ : R) (v : W42 R) : W42 R := ⟨δ * v.x0 + v.x1, 0, 0⟩

/-- `TL_4` generator `U₁` on `W_{4,2}` with loop parameter `δ`: `d₀ ↦ d₁`, `d₁ ↦ δ d₁`, `d₂ ↦ d₁`. -/
def tlU1 (δ : R) (v : W42 R) : W42 R := ⟨0, v.x0 + δ * v.x1 + v.x2, 0⟩

/-- `TL_4` generator `U₂` on `W_{4,2}` with loop parameter `δ`: `d₀ ↦ 0`, `d₁ ↦ d₂`, `d₂ ↦ δ d₂`. -/
def tlU2 (δ : R) (v : W42 R) : W42 R := ⟨0, 0, v.x1 + δ * v.x2⟩

/-- **Exact `TL_4` representation certificate on `W_{4,2}`** for every `[CommRing R]` and every
loop parameter `δ : R`: all seven Temperley–Lieb relations hold identically. -/
theorem tl4_cell_module_relations (δ : R) (v : W42 R) :
    tlU0 δ (tlU0 δ v) = ⟨δ * (tlU0 δ v).x0, δ * (tlU0 δ v).x1, δ * (tlU0 δ v).x2⟩ ∧
    tlU1 δ (tlU1 δ v) = ⟨δ * (tlU1 δ v).x0, δ * (tlU1 δ v).x1, δ * (tlU1 δ v).x2⟩ ∧
    tlU2 δ (tlU2 δ v) = ⟨δ * (tlU2 δ v).x0, δ * (tlU2 δ v).x1, δ * (tlU2 δ v).x2⟩ ∧
    tlU0 δ (tlU1 δ (tlU0 δ v)) = tlU0 δ v ∧
    tlU1 δ (tlU0 δ (tlU1 δ v)) = tlU1 δ v ∧
    tlU1 δ (tlU2 δ (tlU1 δ v)) = tlU1 δ v ∧
    tlU2 δ (tlU1 δ (tlU2 δ v)) = tlU2 δ v ∧
    tlU0 δ (tlU2 δ v) = tlU2 δ (tlU0 δ v) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ext <;> simp [tlU0, tlU1, tlU2]

/-- **Constructive bypass of the 3-strand obstruction (`qou-huev`):**
On the 4-strand `TL_4` cell module `W_{4,2}`, the chiral-probe axial operator `(U₀ - U₂) U₁`
maps the vacuum vector `d₁ = ⟨0, 1, 0⟩` to `⟨δ, 0, -δ⟩` whereas every scalar multiple `c · U₁ d₁`
equals `⟨0, c δ, 0⟩`. Hence whenever `δ ≠ 0` (in particular for every `q : Rˣ` with `[2]_q ≠ 0`),
the 4-strand chiral-probe operator `(U₀ - U₂) U₁` is strictly **non-scalar and nonzero** on the
vacuum `U₁`, bypassing `HiggsCovariantShadowObstruction.covD_on_vacuum`. -/
theorem four_strand_chiral_probe_nonscalar_witness (δ : R) (hδ : δ ≠ 0) :
    let d1 : W42 R := ⟨0, 1, 0⟩
    let u1d1 := tlU1 δ d1
    let axial := W42.mk ((tlU0 δ u1d1).x0 - (tlU2 δ u1d1).x0)
                        ((tlU0 δ u1d1).x1 - (tlU2 δ u1d1).x1)
                        ((tlU0 δ u1d1).x2 - (tlU2 δ u1d1).x2)
    axial = ⟨δ, 0, -δ⟩ ∧
    axial ≠ ⟨0, 0, 0⟩ ∧
    ∀ c : R, axial ≠ ⟨c * u1d1.x0, c * u1d1.x1, c * u1d1.x2⟩ := by
  dsimp only
  have hax : W42.mk ((tlU0 δ (tlU1 δ ⟨0, 1, 0⟩)).x0 - (tlU2 δ (tlU1 δ ⟨0, 1, 0⟩)).x0)
      ((tlU0 δ (tlU1 δ ⟨0, 1, 0⟩)).x1 - (tlU2 δ (tlU1 δ ⟨0, 1, 0⟩)).x1)
      ((tlU0 δ (tlU1 δ ⟨0, 1, 0⟩)).x2 - (tlU2 δ (tlU1 δ ⟨0, 1, 0⟩)).x2) = ⟨δ, 0, -δ⟩ := by
    ext <;> simp [tlU0, tlU1, tlU2]
  refine ⟨hax, ?_, ?_⟩
  · intro h
    rw [hax] at h
    exact hδ (congrArg W42.x0 h)
  · intro c h
    rw [hax] at h
    have hx0 := congrArg W42.x0 h
    simp [tlU1] at hx0
    exact hδ hx0

end TL4CellModuleWitness

/-! ## §5. SM Hecke-Projector & Exterior-Quotient Closure Corollary (`qou-x09d`) -/

section ExteriorQuotientSMClosure

variable {S A : Type*} [CommRing S] [Ring A] [Algebra S A]

/-- **Cleared orthogonal Hecke projectors (`qou-x09d`):**
For any Hecke generator `s` satisfying `s² = 1 + (q - q⁻¹) s` (with `q · q⁻¹ = 1`), the cleared
symmetrizer `P_+ = s + q⁻¹ · 1` (`Sym² V`) and antisymmetrizer `P_- = q · 1 - s` (`Λ² V`)
satisfy `P_+ + P_- = [2]_q · 1`, `P_+ P_- = P_- P_+ = 0`, `P_±² = [2]_q P_±`, `s P_+ = q P_+`,
`s P_- = -q⁻¹ P_-`, and `[2]_q s = q P_+ - q⁻¹ P_-`. -/
theorem hecke_cleared_symmetric_antisymmetric_projectors (q qi : S) (s : A)
    (hq : q * qi = 1) (hs : s * s = 1 + (q - qi) • s) :
    let Pp : A := s + qi • (1 : A)
    let Pm : A := q • (1 : A) - s
    Pp + Pm = (q + qi) • (1 : A) ∧
    Pp * Pm = 0 ∧
    Pm * Pp = 0 ∧
    Pp * Pp = (q + qi) • Pp ∧
    Pm * Pm = (q + qi) • Pm ∧
    s * Pp = q • Pp ∧
    s * Pm = (-qi) • Pm ∧
    (q + qi) • s = q • Pp - qi • Pm := by
  dsimp only
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · module
  · simp only [add_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hs]
    linear_combination (norm := module) hq • (1 : A)
  · simp only [sub_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hs]
    linear_combination (norm := module) hq • (1 : A)
  · simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hs]
    linear_combination (norm := module) (-1 : S) • hq • (1 : A)
  · simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hs]
    linear_combination (norm := module) (-1 : S) • hq • (1 : A)
  · simp only [mul_add, mul_smul_comm, mul_one, hs]
    linear_combination (norm := module) (-1 : S) • hq • (1 : A)
  · simp only [mul_sub, mul_smul_comm, mul_one, hs]
    linear_combination (norm := module) hq • (1 : A)
  · module

/-- **SM exterior-quotient closure (`qou-x09d`):**
1. Doublet balancing dichotomy: `(s c)² = 1 ↔ (s c - 1)(s c + 1) = 0` (`c = -s⁻¹` antisymmetric
   vs `c = +s⁻¹` symmetric; the sign is fixed by loop positivity `δ > 0` in
   `ExteriorSignFromLoopPositivity` and is independent of retwisting by `TwistCharacterSign`).
2. Colour-triplet wedge-duality uniqueness (`Λ² W ≅ Wᘁ`): any ribbon character `ω` with `ω² = 1`
   and `ω³ = 1` satisfies `ω = 1` over every commutative ring (zero `ℤ/3` phase ambiguity on the
   colour Levi-Civita singlet `Λ³ W ≅ 𝟙`). -/
theorem qou_x09d_sm_doublet_triplet_closure {R : Type*} [CommRing R] (s c ω : R) :
    ((s * c) ^ 2 = 1 ↔ (s * c - 1) * (s * c + 1) = 0) ∧
    (ω ^ 2 = 1 → ω ^ 3 = 1 → ω = 1) := by
  refine ⟨?_, ?_⟩
  · constructor
    · intro h; linear_combination h
    · intro h; linear_combination h
  · intro h2 h3
    linear_combination h3 - ω * h2

end ExteriorQuotientSMClosure

/-! ## §6. Zero-Global-Instance Tier-2 Quarantine (`fake_retirements = 0`) -/

/-- Explicit zero-instance Tier-2 quarantine separating the proved `q`-deformed custodial Schur
uniqueness (`q_custodial_schur_uniqueness`), `q`-invariant `ρ(q) = 1` vertex-word expansion
(`q_rho_eq_one_all_q`), and 4-strand `TL_4` chiral-probe non-scalarity
(`four_strand_chiral_probe_nonscalar_witness`) from the remaining physical identification choice:
selecting the 4-strand chiral-probe embedding and restricting the right-handed `U_q(su(2))_R`
probe to its Cartan hypercharge subalgebra `Y = T_3^R` (`ChiralProbeSplit`). -/
structure QDeformedHiggsChiralProbeQuarantine (R : Type*) [CommRing R] (q : Rˣ)
    (gR X1 X2 : R) : Prop where
  loop_nonzero : qTwo q ≠ 0
  right_charged_projected_out : gR * X1 = 0 ∧ gR * X2 = 0

end QOU.StandardModel.HiggsGaugeVertexWordsQDeformedCustodialSchurBridge
