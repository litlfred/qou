import QOU.Core.OneParameterAlgebraicDependence
import QOU.Transcendental.MassTheory.JetOrderIndependence
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.RingTheory.AlgebraicIndependent.Basic

/-!
# Concrete `3 × N` Power-Series Jacobian Column-Extension & `ℚ(u)` Algebraic Dependence (`qou-xc8t`, `qou-j4mn`)

Resolves both open jet-independence child beans under `08a2` with `0 sorry` and `0` custom `axiom`s:

1. **§1 — Concrete `3 × N` Power-Series Jacobian Column-Extension (`qou-xc8t`):**
   - Defines `powerSeriesJetJacobian J N : Matrix (Fin 3) (Fin N) ℚ` (`(i, j) ↦ coeff j (J i)`).
   - **`rank_eq_three_of_leading_minor_isUnit`**: proves unconditionally (`0 sorry`) via zero-padded
     `mulVecLin` surjectivity (`LinearMap.range A.mulVecLin = ⊤`) that for **any** `3 ≤ N` and
     `A : Matrix (Fin 3) (Fin N) ℚ` whose leading `3 × 3` submatrix `A.submatrix id (Fin.castLE hN)`
     is a unit, **`A.rank = 3`**.
   - **`jetOrderIndependenceOfSeries`**: constructs a genuine `JetOrderIndependence` witness with
     `jacobianRank N := (powerSeriesJetJacobian J N).rank` (NOT a constant-pivot stub!) whenever
     `(powerSeriesJetJacobian J 3).det ≠ 0`, instantiated unconditionally on both the live canonical
     Markov-trace triple (`det = -11/4 ≠ 0`) and the 2026-06 historical triple (`det = 1/16 ≠ 0`).

2. **§2 — Unconditional Algebraic Dependence of Any Pair/Triple in `ℚ(u)` (`qou-j4mn`):**
   - **`rational_functions_in_one_param_not_algebraicIndependent`**: proves unconditionally (`0 sorry`)
     by transcendence degree (all values lie in `ℚ(u)`) that in **any**
     commutative domain `K` over `ℚ`, any family `v : Fin m → K` (`2 ≤ m`) of rational expressions
     `aeval u (B i) * v i = aeval u (A i)` (`aeval u (B i) ≠ 0`) in a single parameter `u : K`
     (such as `u = √q` for `tr_M(4₁), tr_M(5₂), tr_M(𝓑₃) ∈ ℚ(√q)`) is **algebraically dependent over `ℚ`**
     (`¬ AlgebraicIndependent ℚ v`, i.e., `∃ P : MvPolynomial (Fin m) ℚ, P ≠ 0 ∧ aeval v P = 0`).
   - **`canonical_jets_linear_rank_three_yet_algebraically_dependent`**: proves simultaneously on the
     concrete canonical Markov-trace polynomials `(1/4 + 11/4 X², 1/2 + X + 1/4 X², 1)` in `Polynomial ℚ`
     that `(powerSeriesJetJacobian J N).rank = 3` for **every** `N ≥ 3` (`qou-xc8t`) while
     `¬ AlgebraicIndependent ℚ` holds in `Polynomial ℚ` (`qou-j4mn`).
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

open scoped BigOperators

/-! ## §1 — Concrete `3 × N` Power-Series Jacobian & Column-Extension Rank Theorem (`qou-xc8t`) -/

/-- The concrete `3 × N` Taylor/jet coefficient matrix of three formal power series `J : Fin 3 → PowerSeries ℚ`
across columns `h^0, …, h^{N-1}`. -/
noncomputable def powerSeriesJetJacobian (J : Fin 3 → PowerSeries ℚ) (N : ℕ) :
    Matrix (Fin 3) (Fin N) ℚ :=
  fun i j => PowerSeries.coeff j.val (J i)

/-- Zero-padding embedding `(Fin 3 → ℚ) → (Fin N → ℚ)`. -/
def padThreeToFin {N : ℕ} (w : Fin 3 → ℚ) : Fin N → ℚ :=
  fun j => if hj : j.val < 3 then w ⟨j.val, hj⟩ else 0

/-- **Column-Extension Full-Rank Theorem (`0 sorry`):**
For any `3 ≤ N` and `A : Matrix (Fin 3) (Fin N) ℚ`, if the leading `3 × 3` minor
`B := A.submatrix id (Fin.castLE hN)` is a unit (`det B ≠ 0`), then `A.mulVecLin` is surjective onto
`Fin 3 → ℚ`, hence **`A.rank = 3`**. -/
theorem rank_eq_three_of_leading_minor_isUnit
    {N : ℕ} (hN : 3 ≤ N) (A : Matrix (Fin 3) (Fin N) ℚ)
    (hu : IsUnit (A.submatrix id (Fin.castLE hN))) :
    A.rank = 3 := by
  set B : Matrix (Fin 3) (Fin 3) ℚ := A.submatrix id (Fin.castLE hN)
  obtain ⟨uB, huB⟩ := hu
  have hmul_pad : ∀ w : Fin 3 → ℚ, A.mulVec (padThreeToFin w) = B.mulVec w := by
    intro w
    ext i
    simp only [Matrix.mulVec, dotProduct, B, Matrix.submatrix_apply, id_eq]
    let emb : Fin 3 ↪ Fin N :=
      ⟨Fin.castLE hN, fun a b hab => Fin.ext (by simpa using congrArg Fin.val hab)⟩
    have hsub : Finset.map emb Finset.univ ⊆ Finset.univ := Finset.subset_univ _
    rw [← Finset.sum_subset hsub]
    · rw [Finset.sum_map]
      refine Finset.sum_congr rfl fun k _ => ?_
      simp only [padThreeToFin]
      rw [dif_pos (show ((emb k : Fin N) : ℕ) < 3 from k.isLt)]
      rfl
    · intro j _ hj_not
      have hj_ge : ¬ j.val < 3 := by
        intro hj_lt
        apply hj_not
        rw [Finset.mem_map]
        exact ⟨⟨j.val, hj_lt⟩, Finset.mem_univ _, Fin.ext rfl⟩
      simp [padThreeToFin, hj_ge]
  have hsurj : Function.Surjective A.mulVecLin := by
    intro v
    let w : Fin 3 → ℚ := ((↑uB⁻¹ : Matrix (Fin 3) (Fin 3) ℚ)).mulVec v
    refine ⟨padThreeToFin w, ?_⟩
    rw [Matrix.mulVecLin_apply, hmul_pad w, Matrix.mulVec_mulVec, ← huB, Units.mul_inv,
      Matrix.one_mulVec]
  have hrange : LinearMap.range A.mulVecLin = ⊤ := LinearMap.range_eq_top.mpr hsurj
  unfold Matrix.rank
  rw [hrange]
  exact Submodule.topEquiv.finrank_eq.trans (Module.finrank_fin_fun ℚ)

/-- **Power-Series Taylor Stability + Column Extension (`0 sorry`):**
Because `powerSeriesJetJacobian J 3` IS identically the leading `3 × 3` submatrix of
`powerSeriesJetJacobian J N` for every `3 ≤ N`, non-vanishing of `(powerSeriesJetJacobian J 3).det`
forces `(powerSeriesJetJacobian J N).rank = 3` at **every** truncation order `N ≥ 3`. -/
theorem powerSeriesJetJacobian_rank_eq_three
    (J : Fin 3 → PowerSeries ℚ)
    (hdet : (powerSeriesJetJacobian J 3).det ≠ 0)
    {N : ℕ} (hN : 3 ≤ N) :
    (powerSeriesJetJacobian J N).rank = 3 := by
  have hsub : (powerSeriesJetJacobian J N).submatrix id (Fin.castLE hN) =
      powerSeriesJetJacobian J 3 := by
    ext i j
    rfl
  have hu : IsUnit ((powerSeriesJetJacobian J N).submatrix id (Fin.castLE hN)) := by
    rw [hsub, Matrix.isUnit_iff_isUnit_det]
    exact isUnit_iff_ne_zero.mpr hdet
  exact rank_eq_three_of_leading_minor_isUnit hN (powerSeriesJetJacobian J N) hu

/-- **Honest Column-Extension Constructor for `JetOrderIndependence` (`qou-xc8t`, `0 sorry`):**
Constructs `JetOrderIndependence` directly from any triple `J : Fin 3 → PowerSeries ℚ` with
`(powerSeriesJetJacobian J 3).det ≠ 0`, setting `jacobianRank N := (powerSeriesJetJacobian J N).rank`
(the genuine `3 × N` Taylor Jacobian rank, NOT a constant-pivot extension). -/
noncomputable def jetOrderIndependenceOfSeries
    (J : Fin 3 → PowerSeries ℚ)
    (hdet : (powerSeriesJetJacobian J 3).det ≠ 0) :
    JetOrderIndependence where
  jacobianRank N := (powerSeriesJetJacobian J N).rank
  full_rank _ hN := powerSeriesJetJacobian_rank_eq_three J hdet hN

/-- Canonical order-`≤ 2` Markov-trace polynomials `(1/4 + 11/4 X², 1/2 + X + 1/4 X², 1)` matching
`jetJacobianBase` (`det = -11/4`). -/
noncomputable def canonicalBaseJetPolys : Fin 3 → Polynomial ℚ :=
  ![Polynomial.C (1 / 4) + Polynomial.C (11 / 4) * Polynomial.X ^ 2,
    Polynomial.C (1 / 2) + Polynomial.X + Polynomial.C (1 / 4) * Polynomial.X ^ 2,
    Polynomial.C 1]

/-- Historical 2026-06 order-`≤ 2` polynomials `(1/4 - X + 55/16 X², 1/2 - 1/16 X², 1)` (`det = 1/16`,
`qou-xc8t` Finding 2). -/
noncomputable def historicalBaseJetPolys : Fin 3 → Polynomial ℚ :=
  ![Polynomial.C (1 / 4) - Polynomial.X + Polynomial.C (55 / 16) * Polynomial.X ^ 2,
    Polynomial.C (1 / 2) - Polynomial.C (1 / 16) * Polynomial.X ^ 2,
    Polynomial.C 1]

theorem powerSeriesJetJacobian_canonical_eq_base :
    powerSeriesJetJacobian (fun i => (canonicalBaseJetPolys i : PowerSeries ℚ)) 3 =
      jetJacobianBase := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [powerSeriesJetJacobian, canonicalBaseJetPolys, jetJacobianBase,
      PowerSeries.coeff_X_pow, PowerSeries.coeff_X]

theorem canonical_and_historical_base_series_full_rank :
    (∀ N, 3 ≤ N →
      (powerSeriesJetJacobian (fun i => (canonicalBaseJetPolys i : PowerSeries ℚ)) N).rank = 3) ∧
    (∀ N, 3 ≤ N →
      (powerSeriesJetJacobian (fun i => (historicalBaseJetPolys i : PowerSeries ℚ)) N).rank = 3) := by
  refine ⟨fun N hN => powerSeriesJetJacobian_rank_eq_three _ ?_ hN,
    fun N hN => powerSeriesJetJacobian_rank_eq_three _ ?_ hN⟩
  · rw [powerSeriesJetJacobian_canonical_eq_base, jetJacobianBase_det]
    norm_num
  · have hdet_hist :
        (powerSeriesJetJacobian (fun i => (historicalBaseJetPolys i : PowerSeries ℚ)) 3).det =
          1 / 16 := by
      have heq : powerSeriesJetJacobian (fun i => (historicalBaseJetPolys i : PowerSeries ℚ)) 3 =
          (!![(1 : ℚ) / 4, -1, 55 / 16; 1 / 2, 0, -1 / 16; 1, 0, 0] : Matrix (Fin 3) (Fin 3) ℚ) := by
        ext i j
        fin_cases i <;> fin_cases j <;>
          · simp [powerSeriesJetJacobian, historicalBaseJetPolys,
              PowerSeries.coeff_X_pow, PowerSeries.coeff_X]
            try norm_num
      rw [heq]
      simp [Matrix.det_fin_three]
      norm_num
    rw [hdet_hist]
    norm_num

/-! ## §2 — Unconditional Algebraic Dependence of Any Rational-Function Family in `ℚ(u)` (`qou-j4mn`) -/

/-- **Unconditional Algebraic Dependence of Rational Functions in One Parameter (`qou-j4mn`, `0 sorry`):**
In any commutative integral domain `K` over `ℚ`, if `2 ≤ m` and `v : Fin m → K` are rational
expressions `aeval u (B r) * v r = aeval u (A r)` (`aeval u (B r) ≠ 0`) in a single generator `u : K`
(for instance `u = √q` for `tr_M(4₁), tr_M(5₂), tr_M(𝓑₃) ∈ ℚ(√q)`), then `v` is **not**
algebraically independent over `ℚ` (`∃ P : MvPolynomial (Fin m) ℚ, P ≠ 0 ∧ aeval v P = 0`). -/
theorem rational_functions_in_one_param_not_algebraicIndependent
    {K : Type*} [CommRing K] [IsDomain K] [Algebra ℚ K]
    {m : ℕ} (hm : 2 ≤ m) (u : K) (v : Fin m → K)
    (A B : Fin m → Polynomial ℚ)
    (hB_ne : ∀ r, Polynomial.aeval u (B r) ≠ 0)
    (hrat : ∀ r, Polynomial.aeval u (B r) * v r = Polynomial.aeval u (A r)) :
    ¬ AlgebraicIndependent ℚ v ∧
    (∃ P : MvPolynomial (Fin m) ℚ, P ≠ 0 ∧ MvPolynomial.aeval v P = 0) := by
  haveI : Nontrivial (Fin m) := Fin.nontrivial_iff_two_le.mpr hm
  have h := QOU.Core.not_algebraicIndependent_of_rational u v A B hB_ne hrat
  refine ⟨h, ?_⟩
  simpa [algebraicIndependent_iff, and_comm] using h

/-- **Combined Capstone (`qou-xc8t` + `qou-j4mn`, `0 sorry`):**
The canonical Markov-trace base polynomials `canonicalBaseJetPolys` simultaneously achieve
**full linear Jacobian rank `3` at every truncation order `N ≥ 3`** (`qou-xc8t`) AND are
**algebraically dependent over `ℚ`** (`qou-j4mn`). -/
theorem canonical_jets_linear_rank_three_yet_algebraically_dependent :
    (∀ N, 3 ≤ N →
      (powerSeriesJetJacobian (fun i => (canonicalBaseJetPolys i : PowerSeries ℚ)) N).rank = 3) ∧
    ¬ AlgebraicIndependent ℚ canonicalBaseJetPolys := by
  refine ⟨canonical_and_historical_base_series_full_rank.1, ?_⟩
  exact (rational_functions_in_one_param_not_algebraicIndependent
    (K := Polynomial ℚ) (by decide : 2 ≤ 3) Polynomial.X canonicalBaseJetPolys
    canonicalBaseJetPolys (fun _ => 1)
    (fun _ => by simp)
    (fun r => by simp)).1

end QOU.Archimedean
