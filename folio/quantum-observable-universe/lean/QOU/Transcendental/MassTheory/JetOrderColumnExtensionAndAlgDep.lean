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
     via degree-counting `finrank` pigeonhole over `ℚ` (`(2D + 1)² > 4D² + 1`) that in **any**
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
  have hexists : ∃ P : MvPolynomial (Fin m) ℚ, P ≠ 0 ∧ MvPolynomial.aeval v P = 0 := by
    let idx0 : Fin m := ⟨0, by omega⟩
    let idx1 : Fin m := ⟨1, by omega⟩
    have hidx01_ne : idx0 ≠ idx1 := fun h => by
      have hv := congrArg Fin.val h
      simp [idx0, idx1] at hv
    let D : ℕ :=
      max (max (A idx0).natDegree (B idx0).natDegree)
          (max (A idx1).natDegree (B idx1).natDegree) + 1
    have hD_pos : 1 ≤ D := Nat.succ_le_succ (Nat.zero_le _)
    let S : ℕ := 2 * D
    -- Monomials (i, j) ∈ Fin (S + 1) × Fin (S + 1) have count (2D + 1)² = 4D² + 4D + 1,
    -- while each cleared polynomial B₀^{S-i} A₀^i B₁^{S-j} A₁^j has natDegree ≤ 2*S*D = 4D² < 4D² + 1!
    let Mdeg : ℕ := 4 * D ^ 2 + 1
    let termPoly : Fin (S + 1) × Fin (S + 1) → Polynomial ℚ := fun ij =>
      (B idx0) ^ (S - ij.1.val) * (A idx0) ^ ij.1.val *
        ((B idx1) ^ (S - ij.2.val) * (A idx1) ^ ij.2.val)
    have hterm_deg : ∀ ij : Fin (S + 1) × Fin (S + 1), ∀ k : ℕ, Mdeg ≤ k → (termPoly ij).coeff k = 0 := by
      intro ij k hk
      apply Polynomial.coeff_eq_zero_of_natDegree_lt
      have hdA0 : (A idx0).natDegree ≤ D := le_trans (le_max_left _ _) (le_trans (le_max_left _ _) (Nat.le_succ _))
      have hdB0 : (B idx0).natDegree ≤ D := le_trans (le_max_right _ _) (le_trans (le_max_left _ _) (Nat.le_succ _))
      have hdA1 : (A idx1).natDegree ≤ D := le_trans (le_max_left _ _) (le_trans (le_max_right _ _) (Nat.le_succ _))
      have hdB1 : (B idx1).natDegree ≤ D := le_trans (le_max_right _ _) (le_trans (le_max_right _ _) (Nat.le_succ _))
      have hi_le : ij.1.val ≤ S := Nat.lt_succ_iff.mp ij.1.isLt
      have hj_le : ij.2.val ≤ S := Nat.lt_succ_iff.mp ij.2.isLt
      have hdeg0 : ((B idx0) ^ (S - ij.1.val) * (A idx0) ^ ij.1.val).natDegree ≤ S * D := by
        calc ((B idx0) ^ (S - ij.1.val) * (A idx0) ^ ij.1.val).natDegree
            ≤ ((B idx0) ^ (S - ij.1.val)).natDegree + ((A idx0) ^ ij.1.val).natDegree :=
              Polynomial.natDegree_mul_le
          _ ≤ (S - ij.1.val) * (B idx0).natDegree + ij.1.val * (A idx0).natDegree :=
              add_le_add Polynomial.natDegree_pow_le Polynomial.natDegree_pow_le
          _ ≤ (S - ij.1.val) * D + ij.1.val * D :=
              add_le_add (Nat.mul_le_mul_left _ hdB0) (Nat.mul_le_mul_left _ hdA0)
          _ = S * D := by rw [← Nat.add_mul, Nat.sub_add_cancel hi_le]
      have hdeg1 : ((B idx1) ^ (S - ij.2.val) * (A idx1) ^ ij.2.val).natDegree ≤ S * D := by
        calc ((B idx1) ^ (S - ij.2.val) * (A idx1) ^ ij.2.val).natDegree
            ≤ ((B idx1) ^ (S - ij.2.val)).natDegree + ((A idx1) ^ ij.2.val).natDegree :=
              Polynomial.natDegree_mul_le
          _ ≤ (S - ij.2.val) * (B idx1).natDegree + ij.2.val * (A idx1).natDegree :=
              add_le_add Polynomial.natDegree_pow_le Polynomial.natDegree_pow_le
          _ ≤ (S - ij.2.val) * D + ij.2.val * D :=
              add_le_add (Nat.mul_le_mul_left _ hdB1) (Nat.mul_le_mul_left _ hdA1)
          _ = S * D := by rw [← Nat.add_mul, Nat.sub_add_cancel hj_le]
      have htot : (termPoly ij).natDegree ≤ 4 * D ^ 2 := by
        calc (termPoly ij).natDegree
            ≤ ((B idx0) ^ (S - ij.1.val) * (A idx0) ^ ij.1.val).natDegree +
                ((B idx1) ^ (S - ij.2.val) * (A idx1) ^ ij.2.val).natDegree :=
              Polynomial.natDegree_mul_le
          _ ≤ S * D + S * D := add_le_add hdeg0 hdeg1
          _ = 4 * D ^ 2 := by dsimp [S]; ring
      omega
    let coeffMap : ((Fin (S + 1) × Fin (S + 1)) → ℚ) →ₗ[ℚ] (Fin Mdeg → ℚ) :=
      { toFun := fun c k => (∑ ij : Fin (S + 1) × Fin (S + 1), Polynomial.C (c ij) * termPoly ij).coeff k.val
        map_add' := fun c₁ c₂ => by
          ext k
          simp [add_mul, Finset.sum_add_distrib, Polynomial.coeff_add]
        map_smul' := fun q c => by
          ext k
          simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Polynomial.finset_sum_coeff,
            Polynomial.coeff_C_mul, Finset.mul_sum, mul_assoc] }
    have hnot_inj : ¬ Function.Injective coeffMap := by
      intro hinj
      have hle := LinearMap.finrank_le_finrank_of_injective hinj
      rw [Module.finrank_pi, Module.finrank_pi, Fintype.card_prod, Fintype.card_fin,
        Fintype.card_fin] at hle
      dsimp [S, Mdeg] at hle
      nlinarith
    have hker_ne : LinearMap.ker coeffMap ≠ ⊥ := by
      intro hbot
      exact hnot_inj (LinearMap.ker_eq_bot.mp hbot)
    obtain ⟨c, hc_mem, hc_ne⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hker_ne
    have hpoly_zero : ∑ ij : Fin (S + 1) × Fin (S + 1), Polynomial.C (c ij) * termPoly ij = 0 := by
      ext k
      rw [Polynomial.coeff_zero]
      by_cases hk : k < Mdeg
      · have h0 := congrFun (LinearMap.mem_ker.mp hc_mem) ⟨k, hk⟩
        exact h0
      · rw [Polynomial.finset_sum_coeff]
        refine Finset.sum_eq_zero fun ij _ => ?_
        rw [Polynomial.coeff_C_mul, hterm_deg ij k (Nat.le_of_not_lt hk), mul_zero]
    -- Build the non-zero MvPolynomial P in X idx0 and X idx1!
    let expOf : Fin (S + 1) × Fin (S + 1) → (Fin m →₀ ℕ) :=
      fun ij => Finsupp.single idx0 ij.1.val + Finsupp.single idx1 ij.2.val
    have hexp_inj : Function.Injective expOf := by
      intro a b hab
      have h0 := Finsupp.ext_iff.mp hab idx0
      have h1 := Finsupp.ext_iff.mp hab idx1
      simp only [expOf, Finsupp.add_apply, Finsupp.single_eq_same,
        Finsupp.single_eq_of_ne hidx01_ne, Finsupp.single_eq_of_ne hidx01_ne.symm,
        add_zero, zero_add] at h0 h1
      exact Prod.ext (Fin.ext h0) (Fin.ext h1)
    let P : MvPolynomial (Fin m) ℚ :=
      ∑ ij : Fin (S + 1) × Fin (S + 1), MvPolynomial.monomial (expOf ij) (c ij)
    have hP_ne : P ≠ 0 := by
      have hex_ij : ∃ ij, c ij ≠ 0 := by
        by_contra hall
        push_neg at hall
        exact hc_ne (funext hall)
      obtain ⟨ij₀, hij₀⟩ := hex_ij
      intro hP0
      have hc0 := congrArg (fun Q => AddMonoidAlgebra.coeff Q (expOf ij₀)) hP0
      simp only [P, MvPolynomial.coeff_sum, MvPolynomial.coeff_monomial,
        MvPolynomial.coeff_zero, Finsupp.coe_zero, Pi.zero_apply] at hc0
      rw [Finset.sum_eq_single ij₀] at hc0
      · simp at hc0; exact hij₀ hc0
      · intro ij _ hij_ne
        exact if_neg (fun heq => hij_ne (hexp_inj heq))
      · intro habs; exact False.elim (habs (Finset.mem_univ ij₀))
    have hP_eval : MvPolynomial.aeval v P = 0 := by
      set b0 : K := Polynomial.aeval u (B idx0)
      set b1 : K := Polynomial.aeval u (B idx1)
      have hb_pow_ne : b0 ^ S * b1 ^ S ≠ 0 :=
        mul_ne_zero (pow_ne_zero S (hB_ne idx0)) (pow_ne_zero S (hB_ne idx1))
      suffices hscaled : (b0 ^ S * b1 ^ S) * MvPolynomial.aeval v P = 0 by
        exact (mul_eq_zero.mp hscaled).resolve_left hb_pow_ne
      have heval_zero := congrArg (Polynomial.aeval u) hpoly_zero
      rw [map_zero] at heval_zero
      rw [← heval_zero, map_sum, map_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun ij _ => ?_
      have hi_le : ij.1.val ≤ S := Nat.lt_succ_iff.mp ij.1.isLt
      have hj_le : ij.2.val ≤ S := Nat.lt_succ_iff.mp ij.2.isLt
      have hb0_split : b0 ^ S = b0 ^ (S - ij.1.val) * b0 ^ ij.1.val := by
        rw [← pow_add, Nat.sub_add_cancel hi_le]
      have hb1_split : b1 ^ S = b1 ^ (S - ij.2.val) * b1 ^ ij.2.val := by
        rw [← pow_add, Nat.sub_add_cancel hj_le]
      have hmon_eval :
          MvPolynomial.aeval v (MvPolynomial.monomial (expOf ij) (c ij)) =
            algebraMap ℚ K (c ij) * (v idx0 ^ ij.1.val * v idx1 ^ ij.2.val) := by
        rw [MvPolynomial.aeval_monomial]
        congr 1
        simp only [expOf]
        rw [Finsupp.prod_add_index' (fun _ => pow_zero _) (fun _ _ _ => pow_add _ _ _),
          Finsupp.prod_single_index (h := fun x e => v x ^ e) (pow_zero (v idx0)),
          Finsupp.prod_single_index (h := fun x e => v x ^ e) (pow_zero (v idx1))]
      rw [hmon_eval]
      simp only [termPoly, map_mul, map_pow, Polynomial.aeval_C]
      have hv0_pow : b0 ^ ij.1.val * v idx0 ^ ij.1.val = (Polynomial.aeval u (A idx0)) ^ ij.1.val := by
        rw [← mul_pow, hrat idx0]
      have hv1_pow : b1 ^ ij.2.val * v idx1 ^ ij.2.val = (Polynomial.aeval u (A idx1)) ^ ij.2.val := by
        rw [← mul_pow, hrat idx1]
      calc (b0 ^ S * b1 ^ S) * (algebraMap ℚ K (c ij) * (v idx0 ^ ij.1.val * v idx1 ^ ij.2.val))
          = algebraMap ℚ K (c ij) *
              ((b0 ^ (S - ij.1.val) * (b0 ^ ij.1.val * v idx0 ^ ij.1.val)) *
               (b1 ^ (S - ij.2.val) * (b1 ^ ij.2.val * v idx1 ^ ij.2.val))) := by
            rw [hb0_split, hb1_split]; ring
        _ = (algebraMap ℚ K) (c ij) *
              (b0 ^ (S - ij.1.val) * (Polynomial.aeval u (A idx0)) ^ ij.1.val *
                (b1 ^ (S - ij.2.val) * (Polynomial.aeval u (A idx1)) ^ ij.2.val)) := by
            rw [hv0_pow, hv1_pow]
    exact ⟨P, hP_ne, hP_eval⟩
  refine ⟨?_, hexists⟩
  intro hind
  obtain ⟨P, hP_ne, hP_eval⟩ := hexists
  exact hP_ne ((algebraicIndependent_iff.mp hind) P hP_eval)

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
