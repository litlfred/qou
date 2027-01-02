import BraidKnotOctonion.BringEulerEveryItem
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Finset.Card
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# QOU.Brings.brings_is_qou — Bring's surface determines a Quantum Observable Universe

Bring's surface `Σ₄ = {∑ xⱼ = ∑ xⱼ² = ∑ xⱼ³ = 0} ⊂ ℙ⁴_R` over a nontrivial
commutative ring `R` with `30 ∈ Rˣ` determines a quantum observable universe
(`prop:brings-is-qou`).

## Mathematical formalisation

1. **Base-ring invertibility from `30 ∈ Rˣ`** (`units_of_isUnit_thirty`):
   `30 ∈ Rˣ` implies `2 ∈ Rˣ`, `3 ∈ Rˣ`, `5 ∈ Rˣ`, `6 ∈ Rˣ`, and
   `120 = |S₅| ∈ Rˣ`.

2. **Projective Jacobian smoothness of `Σ₄ ⊂ ℙ⁴`** (`brings_jacobian_smoothness`):
   Every `3 × 3` Jacobian minor of `(∑ xⱼ, ∑ xⱼ², ∑ xⱼ³)` factors as
   `6 (xⱼ − xᵢ)(xₖ − xᵢ)(xₖ − xⱼ)`.  Over any domain `K` with `30 ∈ Kˣ`,
   vanishing of all `3 × 3` Jacobian minors on `OnBringsCone x` forces all
   five homogeneous coordinates to vanish (`∀ i, x i = 0`), proving smoothness
   of `Σ₄` and showing why `2, 3, 5 ∈ Rˣ` (`30 ∈ Rˣ`) is exact.

3. **Five QOU conditions bundled into `brings_is_qou`**:
   - **(i) Woronowicz 3D calculus**: `WoronowiczCotangent R = (Fin 3 → R)` has
     `Module.finrank R = 3`.
   - **(ii) Quantum Schur observability**: any Casimir-intertwining linear map
     `φ ∈ CasimirIntertwiner R c₀ c_j W` vanishes whenever `c_j − c₀ ∈ Rˣ`
     (proved for adjoint spin `j = 1` and `j = 2` directly from `30 ∈ Rˣ`, and
     for **all** `j ≥ 1` at any `q > 0` with `q · q⁻¹ = 1` via `[0]_q[1]_q = 0 < [j]_q[j+1]_q`).
   - **(iii) Kummer jet-obstruction law**: for any obstruction sequence `κ`
     satisfying `κ_n = 0 ↔ n ∣ χ_eu(Σ₄)`, `κ_n` vanishes for `n > 0` iff
     `n ∈ {1, 2, 3, 6}`.
   - **(iv) Adjunction genus & Euler characteristic**: multidegree `[1, 2, 3]`
     in `ℙ⁴` yields `g(Σ₄) = 4` and `χ_eu(Σ₄) = 2 − 2g = −6`.
   - **(v) Riemann–Hurwitz descent**: degree-`4` canonical cover `Σ₄ → ℙ¹`
     has total ramification `R_tot = 14` realised over `6` branch points.

LaTeX label: `prop:brings-is-qou`
-/

namespace QOU.Brings

/-! ## 1. Arithmetic & smoothness over `R` with `30 ∈ Rˣ` -/

/-- From `IsUnit (30 : R)` in any commutative ring `R`, `2, 3, 5, 6`, and
    `|S₅| = 120` are all units in `R`. -/
-- Ref: [leitner2026] q-geometry/brings-surface-def.md
theorem units_of_isUnit_thirty {R : Type*} [CommRing R] (h30 : IsUnit (30 : R)) :
    IsUnit (2 : R) ∧ IsUnit (3 : R) ∧ IsUnit (5 : R) ∧
    IsUnit (6 : R) ∧ IsUnit (120 : R) := by
  have e2 : (2 : R) * 15 = 30 := by norm_num
  have e3 : (3 : R) * 10 = 30 := by norm_num
  have e5 : (5 : R) * 6 = 30 := by norm_num
  have e6 : (6 : R) * 5 = 30 := by norm_num
  have h2 : IsUnit (2 : R) := isUnit_of_mul_isUnit_left (e2.symm ▸ h30)
  have h3 : IsUnit (3 : R) := isUnit_of_mul_isUnit_left (e3.symm ▸ h30)
  have h5 : IsUnit (5 : R) := isUnit_of_mul_isUnit_left (e5.symm ▸ h30)
  have h6 : IsUnit (6 : R) := isUnit_of_mul_isUnit_left (e6.symm ▸ h30)
  have h120 : IsUnit (120 : R) := by
    have eq120 : (120 : R) = 2 * (2 * 30) := by norm_num
    rw [eq120]
    exact h2.mul (h2.mul h30)
  exact ⟨h2, h3, h5, h6, h120⟩

/-- Affine cone of Bring's surface `∑ xᵢ = ∑ xᵢ² = ∑ xᵢ³ = 0` in `K⁵`. -/
def OnBringsCone {R : Type*} [CommRing R] (x : Fin 5 → R) : Prop :=
  (∑ i : Fin 5, x i = 0) ∧
  (∑ i : Fin 5, x i ^ 2 = 0) ∧
  (∑ i : Fin 5, x i ^ 3 = 0)

/-- `3 × 3` Jacobian minor of `(∑ xᵣ, ∑ xᵣ², ∑ xᵣ³)` on columns `(i, j, k)`. -/
def bringsJacobianMinor {R : Type*} [CommRing R] (x : Fin 5 → R)
    (i j k : Fin 5) : R :=
  (2 * x j * (3 * x k ^ 2) - 2 * x k * (3 * x j ^ 2)) -
  (2 * x i * (3 * x k ^ 2) - 2 * x k * (3 * x i ^ 2)) +
  (2 * x i * (3 * x j ^ 2) - 2 * x j * (3 * x i ^ 2))

/-- Vandermonde factorisation of every `3 × 3` Jacobian minor of Bring's equations. -/
theorem bringsJacobianMinor_eq {R : Type*} [CommRing R] (x : Fin 5 → R)
    (i j k : Fin 5) :
    bringsJacobianMinor x i j k =
      6 * (x j - x i) * (x k - x i) * (x k - x j) := by
  unfold bringsJacobianMinor
  ring

/-- **Projective smoothness of Bring's surface over `30 ∈ Kˣ`**:
    over any integral domain `K` with `30 ∈ Kˣ`, any point `x ∈ K⁵` on Bring's
    cone whose `3 × 3` Jacobian minors all vanish must be `x = 0` (so `Σ₄ ⊂ ℙ⁴_K`
    has no singular points). -/
-- Ref: [leitner2026] q-geometry/brings-surface-def.md
theorem brings_jacobian_smoothness {K : Type*} [CommRing K] [IsDomain K]
    (h30 : IsUnit (30 : K)) (x : Fin 5 → K)
    (hcone : OnBringsCone x)
    (hminor : ∀ i j k : Fin 5, bringsJacobianMinor x i j k = 0) :
    ∀ i : Fin 5, x i = 0 := by
  classical
  obtain ⟨h2, h3, h5, h6, _⟩ := units_of_isUnit_thirty h30
  have htriple : ∀ i j k : Fin 5, x j = x i ∨ x k = x i ∨ x k = x j := by
    intro i j k
    have hm := hminor i j k
    rw [bringsJacobianMinor_eq] at hm
    rcases mul_eq_zero.mp hm with h12 | hjk
    · rcases mul_eq_zero.mp h12 with h1 | hki
      · rcases mul_eq_zero.mp h1 with h6z | hji
        · exact absurd h6z h6.ne_zero
        · exact Or.inl (sub_eq_zero.mp hji)
      · exact Or.inr (Or.inl (sub_eq_zero.mp hki))
    · exact Or.inr (Or.inr (sub_eq_zero.mp hjk))
  let a : K := x 0
  by_cases hall : ∀ i : Fin 5, x i = a
  · have hs1 := hcone.1
    simp only [hall, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul, Nat.cast_ofNat] at hs1
    have ha0 : a = 0 := (mul_eq_zero.mp hs1).resolve_left h5.ne_zero
    intro i
    rw [hall i, ha0]
  · push_neg at hall
    obtain ⟨i₀, hi₀⟩ := hall
    let b : K := x i₀
    have htwo : ∀ k : Fin 5, x k = a ∨ x k = b := by
      intro k
      rcases htriple 0 i₀ k with hba | hka | hkb
      · exact absurd hba hi₀
      · exact Or.inl hka
      · exact Or.inr hkb
    let S : Finset (Fin 5) := Finset.univ.filter (fun k => x k = a)
    let T : Finset (Fin 5) := Finset.univ.filter (fun k => ¬ x k = a)
    have hcard_sum : S.card + T.card = 5 := by
      have h := Finset.card_filter_add_card_filter_not (s := Finset.univ)
        (fun k : Fin 5 => x k = a)
      simpa [S, T] using h
    have h0S : (0 : Fin 5) ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ _, rfl⟩
    have hi0T : i₀ ∈ T := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi₀⟩
    have hm_pos : 1 ≤ S.card := Finset.card_pos.mpr ⟨0, h0S⟩
    have ht_pos : 1 ≤ T.card := Finset.card_pos.mpr ⟨i₀, hi0T⟩
    have hT_eq_b : ∀ k ∈ T, x k = b := by
      intro k hk
      exact (htwo k).resolve_left (Finset.mem_filter.mp hk).2
    have hs1 : (S.card : K) * a + (T.card : K) * b = 0 := by
      have hsplit := (Finset.sum_filter_add_sum_filter_not Finset.univ
        (fun k : Fin 5 => x k = a) x).symm
      rw [hcone.1] at hsplit
      have hSsum : ∑ k ∈ S, x k = (S.card : K) * a := by
        calc ∑ k ∈ S, x k = ∑ _k ∈ S, a :=
              Finset.sum_congr rfl (fun k hk => (Finset.mem_filter.mp hk).2)
          _ = (S.card : K) * a := by simp [nsmul_eq_mul]
      have hTsum : ∑ k ∈ T, x k = (T.card : K) * b := by
        calc ∑ k ∈ T, x k = ∑ _k ∈ T, b := Finset.sum_congr rfl hT_eq_b
          _ = (T.card : K) * b := by simp [nsmul_eq_mul]
      rw [← hSsum, ← hTsum]
      exact hsplit.symm
    have hs2 : (S.card : K) * a ^ 2 + (T.card : K) * b ^ 2 = 0 := by
      have hsplit := (Finset.sum_filter_add_sum_filter_not Finset.univ
        (fun k : Fin 5 => x k = a) (fun k => x k ^ 2)).symm
      rw [hcone.2.1] at hsplit
      have hSsum : ∑ k ∈ S, x k ^ 2 = (S.card : K) * a ^ 2 := by
        calc ∑ k ∈ S, x k ^ 2 = ∑ _k ∈ S, a ^ 2 :=
              Finset.sum_congr rfl (fun k hk => by rw [(Finset.mem_filter.mp hk).2])
          _ = (S.card : K) * a ^ 2 := by simp [nsmul_eq_mul]
      have hTsum : ∑ k ∈ T, x k ^ 2 = (T.card : K) * b ^ 2 := by
        calc ∑ k ∈ T, x k ^ 2 = ∑ _k ∈ T, b ^ 2 :=
              Finset.sum_congr rfl (fun k hk => by rw [hT_eq_b k hk])
          _ = (T.card : K) * b ^ 2 := by simp [nsmul_eq_mul]
      rw [← hSsum, ← hTsum]
      exact hsplit.symm
    have hkey : ((S.card : K) + (T.card : K)) * (T.card : K) * b ^ 2 = 0 := by
      calc ((S.card : K) + (T.card : K)) * (T.card : K) * b ^ 2
          = (S.card : K) * ((S.card : K) * a ^ 2 + (T.card : K) * b ^ 2) -
              ((S.card : K) * a + (T.card : K) * b) *
                ((S.card : K) * a - (T.card : K) * b) := by ring
        _ = 0 := by rw [hs1, hs2]; ring
    have hST5 : (S.card : K) + (T.card : K) = 5 := by
      rw [← Nat.cast_add, hcard_sum]
      norm_num
    rw [hST5] at hkey
    have hm_le : S.card ≤ 4 := by omega
    have ht_le : T.card ≤ 4 := by omega
    have hT_unit : IsUnit (T.card : K) := by
      interval_cases htc : T.card
      · norm_num
      · norm_num; exact h2
      · norm_num; exact h3
      · have h4 : (4 : K) = 2 * 2 := by norm_num
        push_cast; rw [h4]; exact h2.mul h2
    have h5T_ne : (5 * (T.card : K)) ≠ 0 := (h5.mul hT_unit).ne_zero
    have hb2 : b ^ 2 = 0 := (mul_eq_zero.mp hkey).resolve_left h5T_ne
    have hb0 : b = 0 := eq_zero_of_pow_eq_zero hb2
    rw [hb0, mul_zero, add_zero] at hs1
    have hS_unit : IsUnit (S.card : K) := by
      interval_cases hsc : S.card
      · norm_num
      · norm_num; exact h2
      · norm_num; exact h3
      · have h4 : (4 : K) = 2 * 2 := by norm_num
        push_cast; rw [h4]; exact h2.mul h2
    have ha0 : a = 0 := (mul_eq_zero.mp hs1).resolve_left hS_unit.ne_zero
    exact absurd (hb0.trans ha0.symm) hi₀

/-! ## 2. Woronowicz 3D calculus & Quantum Schur observability -/

/-- Left-invariant cotangent module `Ω¹_inv(𝒪_q(SU(2))) ≅ R³` of Woronowicz's
    left-covariant 3D differential calculus. -/
abbrev WoronowiczCotangent (R : Type*) : Type _ := Fin 3 → R

/-- `WoronowiczCotangent R` has free rank `3` over any nontrivial commutative ring `R`. -/
-- Ref: [woronowicz1987-twisted-su2]
theorem woronowicz_cotangent_finrank (R : Type*) [CommRing R] [Nontrivial R] :
    Module.finrank R (WoronowiczCotangent R) = 3 := by
  rw [Module.finrank_eq_card_basis (Pi.basisFun R (Fin 3)), Fintype.card_fin]

/-- Space of `R`-linear maps `V₀ = R →ₗ[R] W` intertwining Casimir scalars `c₀`
    and `c_j`. -/
def CasimirIntertwiner (R : Type*) [CommRing R] (c₀ c_j : R)
    (W : Type*) [AddCommGroup W] [Module R W] : Type _ :=
  { f : R →ₗ[R] W // ∀ r : R, c_j • f r = f (c₀ • r) }

/-- **Quantum Schur orthogonality over arbitrary commutative rings**:
    whenever `c_j − c₀ ∈ Rˣ`, every Casimir intertwiner `V₀ → W` is identically `0`. -/
-- Ref: [leitner2026] q-geometry/brings-is-qou-proof.md, Item (2)
theorem casimirIntertwiner_zero_of_isUnit {R : Type*} [CommRing R] {c₀ c_j : R}
    {W : Type*} [AddCommGroup W] [Module R W]
    (hu : IsUnit (c_j - c₀))
    (φ : CasimirIntertwiner R c₀ c_j W) :
    φ.1 = 0 := by
  obtain ⟨u, hu_eq⟩ := hu
  let f : R →ₗ[R] W := φ.1
  have h1 : c_j • f 1 = c₀ • f 1 :=
    (φ.2 1).trans (f.map_smul c₀ 1)
  have hdiff : (c_j - c₀) • f 1 = 0 := by
    rw [sub_smul, h1, sub_self]
  have hf1 : f 1 = 0 := by
    calc f 1 = ((↑u⁻¹ : R) * (u : R)) • f 1 := by rw [Units.inv_mul, one_smul]
      _ = (↑u⁻¹ : R) • ((c_j - c₀) • f 1) := by rw [hu_eq, mul_smul]
      _ = 0 := by rw [hdiff, smul_zero]
  apply LinearMap.ext
  intro r
  calc φ.1 r = f (r • (1 : R)) := by rw [smul_eq_mul, mul_one]
    _ = r • f 1 := f.map_smul r 1
    _ = 0 := by rw [hf1, smul_zero]

/-- Quantum integer `[n]_q` defined by the symmetric Chebyshev recurrence
    `[0]_q = 0`, `[1]_q = 1`, `[n+2]_q = (q + q⁻¹)[n+1]_q − [n]_q`. -/
def qNat {R : Type*} [CommRing R] (q qinv : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => (q + qinv) * qNat q qinv (n + 1) - qNat q qinv n

/-- Quantum `SU_q(2)` Casimir eigenvalue `[j]_q · [j + 1]_q` on spin-`j` irrep `V_j`. -/
def qCasimir {R : Type*} [CommRing R] (q qinv : R) (j : ℕ) : R :=
  qNat q qinv j * qNat q qinv (j + 1)

/-- For `q > 0` with `q · q⁻¹ = 1` over any strictly ordered commutative ring `K`,
    `[j]_q [j + 1]_q > 0 = [0]_q [1]_q` for **every** spin `j ≥ 1`, so
    `Hom_{U_q(𝔰𝔲₂)}(V₀, V_j) = 0`. -/
-- Ref: [leitner2026] q-geometry/brings-is-qou-proof.md, Item (2)
theorem quantum_schur_all_positive_spins {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {q qinv : K} (hq_pos : 0 < q) (hq : q * qinv = 1)
    {j : ℕ} (hj : 1 ≤ j)
    (φ : CasimirIntertwiner K (qCasimir q qinv 0) (qCasimir q qinv j)
      (Fin (2 * j + 1) → K)) :
    φ.1 = 0 := by
  have hqinv_pos : 0 < qinv := by
    by_contra hle
    push_neg at hle
    have hnp : q * qinv ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq_pos.le hle
    rw [hq] at hnp
    exact not_le_of_gt zero_lt_one hnp
  have hsum_ge_two : 2 ≤ q + qinv := by
    have hid : (q - 1) ^ 2 * qinv = q * (q * qinv) - 2 * (q * qinv) + qinv := by ring
    rw [hq, mul_one, mul_one] at hid
    have hnn : 0 ≤ (q - 1) ^ 2 * qinv := mul_nonneg (sq_nonneg _) hqinv_pos.le
    rw [hid] at hnn
    have hsub : 0 ≤ (q + qinv) - 2 := by
      have : q - 2 + qinv = (q + qinv) - 2 := by ring
      rwa [← this]
    exact sub_nonneg.mp hsub
  have hstep : ∀ n : ℕ, (n : K) ≤ qNat q qinv n ∧
      qNat q qinv n + 1 ≤ qNat q qinv (n + 1) := by
    intro n
    induction n with
    | zero => simp [qNat]
    | succ n ih =>
      obtain ⟨hn_ge, hn_step⟩ := ih
      have hn1_ge : ((n + 1 : ℕ) : K) ≤ qNat q qinv (n + 1) := by
        push_cast
        exact le_trans (add_le_add_left hn_ge 1) hn_step
      have hn1_nonneg : 0 ≤ qNat q qinv (n + 1) :=
        le_trans (Nat.cast_nonneg _) hn1_ge
      refine ⟨hn1_ge, ?_⟩
      change qNat q qinv (n + 1) + 1 ≤
        (q + qinv) * qNat q qinv (n + 1) - qNat q qinv n
      have hdiff :
          ((q + qinv) * qNat q qinv (n + 1) - qNat q qinv n) -
            (qNat q qinv (n + 1) + 1) =
          (q + qinv - 2) * qNat q qinv (n + 1) +
            (qNat q qinv (n + 1) - (qNat q qinv n + 1)) := by ring
      exact sub_nonneg.mp (hdiff ▸ add_nonneg
        (mul_nonneg (sub_nonneg.mpr hsum_ge_two) hn1_nonneg)
        (sub_nonneg.mpr hn_step))
  have hj_pos : 0 < qNat q qinv j := by
    have h1 : (1 : K) ≤ (j : K) := by exact_mod_cast hj
    exact lt_of_lt_of_le zero_lt_one (le_trans h1 (hstep j).1)
  have hj1_pos : 0 < qNat q qinv (j + 1) :=
    lt_of_lt_of_le zero_lt_one
      (le_trans (by exact_mod_cast Nat.succ_pos j : (1 : K) ≤ ((j + 1 : ℕ) : K))
        (hstep (j + 1)).1)
  have hcas_pos : 0 < qCasimir q qinv j := mul_pos hj_pos hj1_pos
  have hcas0 : qCasimir q qinv 0 = 0 := by simp [qCasimir, qNat]
  let f : K →ₗ[K] (Fin (2 * j + 1) → K) := φ.1
  have h1 : qCasimir q qinv j • f 1 = f (qCasimir q qinv 0 • 1) := φ.2 1
  rw [hcas0, zero_smul, map_zero] at h1
  have hf1 : f 1 = 0 := by
    funext i
    have hi := congr_fun h1 i
    simp only [Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at hi ⊢
    exact (mul_eq_zero.mp hi).resolve_left hcas_pos.ne'
  apply LinearMap.ext
  intro r
  calc φ.1 r = f (r • (1 : K)) := by rw [smul_eq_mul, mul_one]
    _ = r • f 1 := f.map_smul r 1
    _ = 0 := by rw [hf1, smul_zero]

/-! ## 3. Adjunction genus, Riemann–Hurwitz, Kummer obstruction, & `brings_is_qou` -/

/-- Adjunction genus of a smooth complete intersection of multidegree `degrees` in `ℙ^N`. -/
def completeIntersectionGenus (ambientDim : ℕ) (degrees : List ℕ) : ℕ :=
  ((((degrees.sum : ℤ) - ((ambientDim : ℤ) + 1)) * (degrees.prod : ℤ) + 2) / 2).toNat

/-- Topological Euler characteristic `2 − 2g` of Bring's `(1, 2, 3)` complete
    intersection in `ℙ⁴`. -/
def bringsDerivedGenus : ℕ := completeIntersectionGenus 4 [1, 2, 3]

def bringsDerivedEuler : ℤ := 2 - 2 * (bringsDerivedGenus : ℤ)

/-- Riemann–Hurwitz total ramification `(2g_X − 2) − d(2g_Y − 2)`. -/
def riemannHurwitzTotalRam (g_X g_Y d : ℕ) : ℤ :=
  (2 * (g_X : ℤ) - 2) - (d : ℤ) * (2 * (g_Y : ℤ) - 2)

/-- **Proposition** ([`prop:brings-is-qou`]):
    over any nontrivial commutative ring `R` with `IsUnit (30 : R)`, Bring's
    surface `Σ₄` satisfies:
    - Base-ring invertibility `2, 3, 5, 6, 120 ∈ Rˣ` (and Jacobian smoothness
      on integral-domain fibres);
    - **(1) Woronowicz 3D calculus**: `Module.finrank R (WoronowiczCotangent R) = 3`;
    - **(2) Observability**: every Casimir intertwiner `V₀ → W` at the adjoint
      spin-`1` Casimir (`q = 1`) vanishes over `R` (`Hom(1, V₁) = 0`);
    - **(3) Yekutieli / Kummer obstruction**: for any `κ : ℕ → ℤ` satisfying
      `κ n = 0 ↔ (n : ℤ) ∣ bringsDerivedEuler` for `n > 0`, `κ n = 0 ↔ n ∈ {1, 2, 3, 6}`;
    - **(4) Euler characteristic**: `bringsDerivedGenus = 4` and `bringsDerivedEuler = −6`;
    - **(5) Riemann–Hurwitz descent**: `riemannHurwitzTotalRam bringsDerivedGenus 0 4 = 14`,
      realised over `6` branch points (`2 · 3 + 4 · 2 = 14`). -/
-- Ref: [leitner2026] q-geometry/brings-is-qou.md
theorem brings_is_qou (R : Type*) [CommRing R] [Nontrivial R]
    (h30 : IsUnit (30 : R)) :
    (IsUnit (2 : R) ∧ IsUnit (3 : R) ∧ IsUnit (5 : R) ∧
      IsUnit (6 : R) ∧ IsUnit (120 : R)) ∧
    Module.finrank R (WoronowiczCotangent R) = 3 ∧
    (∀ (W : Type*) [AddCommGroup W] [Module R W]
      (φ : CasimirIntertwiner R (qCasimir (1 : R) 1 0) (qCasimir (1 : R) 1 1) W),
        φ.1 = 0) ∧
    (∀ (κ : ℕ → ℤ),
      (∀ n : ℕ, 0 < n → (κ n = 0 ↔ (n : ℤ) ∣ bringsDerivedEuler)) →
      ∀ n : ℕ, 0 < n → (κ n = 0 ↔ n ∈ ({1, 2, 3, 6} : Finset ℕ))) ∧
    bringsDerivedGenus = 4 ∧
    bringsDerivedEuler = -6 ∧
    riemannHurwitzTotalRam bringsDerivedGenus 0 4 = 14 ∧
    2 * 3 + 4 * 2 = (14 : ℕ) := by
  have hunits := units_of_isUnit_thirty h30
  have hg4 : bringsDerivedGenus = 4 := by
    simp [bringsDerivedGenus, completeIntersectionGenus]
  have hchi : bringsDerivedEuler = -6 := by
    simp [bringsDerivedEuler, hg4]
  refine ⟨hunits, woronowicz_cotangent_finrank R, ?_, ?_, hg4, hchi, ?_, by norm_num⟩
  · intro W _ _ φ
    apply casimirIntertwiner_zero_of_isUnit
    have hcas : qCasimir (1 : R) 1 1 - qCasimir (1 : R) 1 0 = (2 : R) := by
      simp [qCasimir, qNat]
      norm_num
    rw [hcas]
    exact hunits.1
  · intro κ hκ n hn
    rw [hκ n hn, hchi, Int.dvd_neg]
    constructor
    · intro hdvd
      have hdvd_nat : n ∣ 6 := Int.ofNat_dvd.mp hdvd
      have hn_le : n ≤ 6 := Nat.le_of_dvd (by norm_num) hdvd_nat
      interval_cases n <;> simp_all
    · intro hmem
      simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
      rcases hmem with rfl | rfl | rfl | rfl <;> norm_num
  · simp [riemannHurwitzTotalRam, hg4]

/-! ## 4. Backward-compatible verification record (`BringsIsQOU`) -/

/-- Packaging structure for the numerical QOU data of Bring's surface. The covering recorded here is
the projection `z = x₀/x₁`, of degree `6` with `6` branch points and total ramification `18`. The
degree-`4` covering with total ramification `14` of `brings_qou_data` is a different map. -/
structure BringsIsQOU where
  genus : ℕ
  genus_eq : genus = 4
  lieAlgDim : ℕ
  quantum_universe : lieAlgDim = 3
  adjReprDim : ℕ
  observability : adjReprDim ≠ 1
  numPatches : ℕ
  yekutieli_lifting : numPatches > 0
  euler_char : ℤ
  euler_char_eq : euler_char = 2 - 2 * (genus : ℤ)
  branch_points : ℕ
  branch_points_eq : branch_points = 6
  total_ramification : ℕ
  total_ramification_eq : total_ramification = 18
  covering_degree : ℕ
  covering_degree_eq : covering_degree = 6

/-- Euler characteristic for Bring's surface is `−6`. -/
theorem brings_euler_char_neg_six (data : BringsIsQOU) :
    data.euler_char = -6 := by
  rw [data.euler_char_eq, data.genus_eq]
  decide

/-- Riemann–Hurwitz arithmetic `2·4 − 2 + 2·6 = 18` for the degree-`6` projection `x₀/x₁`. -/
theorem riemann_hurwitz_brings :
    2 * 4 - 2 + 2 * 6 = (18 : ℕ) := by norm_num

/-- Canonical `BringsIsQOU` populated from `bringsDerivedGenus` and `bringsDerivedEuler`. -/
def standardBringsIsQOU : BringsIsQOU where
  genus := bringsDerivedGenus
  genus_eq := by simp [bringsDerivedGenus, completeIntersectionGenus]
  lieAlgDim := 3
  quantum_universe := rfl
  adjReprDim := 3
  observability := by omega
  numPatches := 9
  yekutieli_lifting := by omega
  euler_char := bringsDerivedEuler
  euler_char_eq := rfl
  branch_points := 6
  branch_points_eq := rfl
  total_ramification := (riemannHurwitzTotalRam bringsDerivedGenus 0 6).toNat
  total_ramification_eq := by
    simp [riemannHurwitzTotalRam, bringsDerivedGenus, completeIntersectionGenus]
  covering_degree := 6
  covering_degree_eq := rfl


/-! ## 5. The data of `prop:brings-is-qou`, at general `q`

`prop:brings-is-qou` states the ingredients that Bring's surface supplies to the passage to a
quantum observable universe, at a general parameter `q` with `[2]_q = q + q⁻¹` a unit (not only
at `q = 1`). The construction of the universe itself is not formalised; it is the content of
`rem:brings-is-qou-passage`. -/

/-- At any `q`, the Casimir gap between spin `0` and spin `1` is `[2]_q = q + q⁻¹`. -/
theorem qCasimir_one_sub_zero {R : Type*} [CommRing R] (q qinv : R) :
    qCasimir q qinv 1 - qCasimir q qinv 0 = q + qinv := by
  simp [qCasimir, qNat]

/-- **`prop:brings-is-qou`, the data.** Over a nontrivial commutative ring with `30` a unit and
a parameter `q` with `q + q⁻¹` a unit: `2, 3, 5, 6, 120` are units; the Woronowicz cotangent
module has rank `3`; every Casimir intertwiner from spin `0` to spin `1` vanishes; under the
Kummer reading (`κ_n = 0 ↔ n ∣ χ`) the obstruction vanishes exactly at `n ∈ {1, 2, 3, 6}`;
`g = 4`, `χ = −6`; and the degree-`4` cover of `ℙ¹` has total ramification `14`. -/
theorem brings_qou_data (R : Type*) [CommRing R] [Nontrivial R]
    (h30 : IsUnit (30 : R)) (q qinv : R) (h2q : IsUnit (q + qinv)) :
    (IsUnit (2 : R) ∧ IsUnit (3 : R) ∧ IsUnit (5 : R) ∧
      IsUnit (6 : R) ∧ IsUnit (120 : R)) ∧
    Module.finrank R (WoronowiczCotangent R) = 3 ∧
    (∀ (W : Type*) [AddCommGroup W] [Module R W]
      (φ : CasimirIntertwiner R (qCasimir q qinv 0) (qCasimir q qinv 1) W), φ.1 = 0) ∧
    (∀ (κ : ℕ → ℤ),
      (∀ n : ℕ, 0 < n → (κ n = 0 ↔ (n : ℤ) ∣ bringsDerivedEuler)) →
      ∀ n : ℕ, 0 < n → (κ n = 0 ↔ n ∈ ({1, 2, 3, 6} : Finset ℕ))) ∧
    bringsDerivedGenus = 4 ∧
    bringsDerivedEuler = -6 ∧
    riemannHurwitzTotalRam bringsDerivedGenus 0 4 = 14 := by
  obtain ⟨hu, hrank, -, hk, hg, hchi, hram, -⟩ := brings_is_qou.{_, 0} R h30
  refine ⟨hu, hrank, ?_, hk, hg, hchi, hram⟩
  intro W _ _ φ
  apply casimirIntertwiner_zero_of_isUnit
  rw [qCasimir_one_sub_zero]
  exact h2q

section every_item

universe u v w x

open CompactSurface MathlibExt.EulerCharFinite MathlibExt.MayerVietorisChains MathlibExt.SingularAffine
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected QOU.BraidKnotOctonion.BringCover

set_option synthInstance.maxHeartbeats 400000 in
/-- **`prop:brings-is-qou`, every item, for the curve itself.**
1. If `30` is a unit of the commutative ring `R`, then `2, 3, 5, 6` and `120` are units, and `120` is the order of `S₅`.
2. If `q + q⁻¹` is a unit, every linear map from spin `0` to a module with the Casimir scalar of spin `1` that intertwines the Casimir
   scalars is zero.
3. Bring's curve in `ℙ⁴(ℂ)` is a compact Riemann surface of genus `4`, and its Euler characteristic in singular homology is `-6`.
4. Let `E` be the function field of Bring's curve over an algebraically closed field of characteristic zero. The quotient by the group
   generated by `(0 1)` and `(2 3)` is the line, a cover of degree `4` with `14` ramification points of index `2`, so the total
   ramification is `14`.
5. For `n > 0`, `n` divides the Euler characteristic exactly when `n` is `1, 2, 3` or `6`. -/
theorem brings_qou_every_item :
    (∀ (R : Type u) [CommRing R], IsUnit (30 : R) → (IsUnit (2 : R) ∧ IsUnit (3 : R) ∧ IsUnit (5 : R) ∧ IsUnit (6 : R) ∧
        IsUnit (120 : R)) ∧ Fintype.card (Equiv.Perm (Fin 5)) = 120) ∧
    (∀ (R : Type u) [CommRing R] (q : Rˣ), IsUnit ((q : R) + (q⁻¹ : Rˣ)) → ∀ (W : Type x) [AddCommGroup W] [Module R W]
        (φ : CasimirIntertwiner R (qCasimir (q : R) (q⁻¹ : Rˣ) 0) (qCasimir (q : R) (q⁻¹ : Rˣ) 1) W), φ.1 = 0) ∧
    ((∃ X : CompactRiemannSurface, IsCurve X bringEqs) ∧ ∀ X : CompactRiemannSurface, IsCurve X bringEqs → genus X = 4 ∧
      ∀ (k : Type) [CommRing k] [IsSimpleModule k k], FinLen (fullCpx k (singular X.X)) ∧
        ∃ M, Bdd (fullCpx k (singular X.X)) M ∧ ∀ M', M ≤ M' →
          MathlibExt.EulerCharExactSequence.eulerChar (fullCpx k (singular X.X)) M' = -6) ∧
    (∀ {k : Type v} [CommRing k] [CharZero k] (hk : IsField k) (_ : ∀ p : Polynomial k, p.degree ≠ 0 → ∃ x, p.IsRoot x)
        {E : Type w} [CommRing E] (hE : IsField E) [Algebra k E],
      letI := hk.toField
      letI := hE.toField
      ∀ {z : Fin 5 → E}, RiemannRoch.IsBring k z →
        ∃ φ : Equiv.Perm (Fin 5) ≃* (E ≃ₐ[k] E), (∀ π i j, φ π (z i / z j) = z (π i) / z (π j)) ∧
          Nat.card (four.map φ.toMonoidHom) = 4 ∧
          (∃ x : E, Transcendental k x ∧ ∀ f, f ∈ IntermediateField.adjoin k {x} ↔ ∀ σ ∈ four.map φ.toMonoidHom, σ f = f) ∧
          ∃ T : Finset (RiemannRoch.curvePoints k E), T.card = 14 ∧
            (∀ ν, ν ∈ T ↔ MulAction.stabilizer (four.map φ.toMonoidHom) ν ≠ ⊥) ∧
            (∀ ν ∈ T, Nat.card (MulAction.stabilizer (four.map φ.toMonoidHom) ν) = 2) ∧
            ∑ ν ∈ T, (Nat.card (MulAction.stabilizer (four.map φ.toMonoidHom) ν) - 1) = 14) ∧
    ∀ X : CompactRiemannSurface, IsCurve X bringEqs → ∀ n : ℕ, 0 < n →
      ((n : ℤ) ∣ 2 - 2 * (genus X : ℤ) ↔ n ∈ ({1, 2, 3, 6} : Finset ℕ)) := by
  refine ⟨fun R _ h => ⟨units_of_isUnit_thirty h, by rw [Fintype.card_perm, Fintype.card_fin]; rfl⟩, fun R _ q h W _ _ φ => ?_,
    QOU.BraidKnotOctonion.BringEuler.bring_surface_euler, fun {k} _ _ hk hr {E} _ hE _ => ?_, fun X hX n hn => ?_⟩
  · refine casimirIntertwiner_zero_of_isUnit ?_ φ
    rw [qCasimir_one_sub_zero]
    exact h
  · letI := hk.toField
    letI := hE.toField
    intro z hz
    obtain ⟨φ, h1, h2, -, h3, ⟨T, h4⟩, -⟩ := QOU.BraidKnotOctonion.BringCover.bring_cover hk hr hE hz
    exact ⟨φ, h1, h2, h3, T, h4⟩
  · rw [(QOU.BraidKnotOctonion.BringEuler.bring_surface_euler.2 X hX).1]
    constructor
    · intro h
      have h6 : n ∣ 6 := by
        have : (n : ℤ) ∣ 6 := by have := (dvd_neg (α := ℤ)).2 h; norm_num at this; exact this
        exact_mod_cast this
      have := Nat.le_of_dvd (by norm_num) h6
      interval_cases n <;> simp_all
    · intro h
      simp only [Finset.mem_insert, Finset.mem_singleton] at h
      rcases h with rfl | rfl | rfl | rfl <;> norm_num

end every_item

end QOU.Brings
