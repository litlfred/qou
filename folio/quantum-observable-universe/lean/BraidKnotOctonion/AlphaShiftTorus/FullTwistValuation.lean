import HeckeTemperleyLieb.QJucysMurphyEigen
import HeckeTemperleyLieb.BraidMonoidTwist
import Mathlib.LinearAlgebra.Matrix.Charpoly.Eigs
import Mathlib.RingTheory.Valuation.Basic
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.FieldTheory.IsAlgClosed.Spectrum
import Mathlib.RingTheory.Valuation.Integers
import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic

/-!
# The full-twist valuation bound behind `prop:alpha-shift-torus-knot`

The torus braid `β_{p,k} = (σ₁⋯σ_{p−1})^k` is the `k`-th power of the ascending run `γ`, and
`γ^p = Δ²` is the full twist.  This file proves the bound the proposition rests on, with no
hypothesis on the representation beyond the seminormal construction already in the corpus:

* `BraidMonoidTwist.ascPow_eq_murphyProd` (braid relations only): `L₀L₁⋯L_{p−1} = γ^p`, applied to
  the generators of `H_p(q)`, extended by `0` past the last one (`zσ`).
* `seminormalRep_gamma_pow`: on the seminormal module `V_λ` the full twist is the scalar
  `q^{2c(λ)}`, `c(λ) = Σ_{cells} content`.  Each `L_k` is diagonal with entry `q^{2·content}`
  (Ram 1997, Thm 3.22, proved as `seminormalRep_qJM`) and the product sweeps every cell once.
* `valuation_trace_pow_le`: if `B^p = c·1` over a valued field then `v(tr B)^p ≤ v(c)`.  Over an
  algebraic closure each eigenvalue `μ` has `μ^p = c`; with `γ₀^p = c` each `μ/γ₀` is a root of
  unity, so `tr B/γ₀` is integral over the valuation integers and `(tr B)^p/c ∈ K` has
  valuation `≤ 1`.
* `valuation_character_torus_le`: hence `v(χ_λ(β_{p,k}))^p ≤ v(q)^{2k·c(λ)}`.  Read with
  `v(x) = v(q)^{−ord⁻(x)}` and `v(q) < 1`, this is `p·ord⁻ χ_λ ≤ −2k·c(λ)`, the hypothesis `hFT`
  of `alpha_shift_torus_knot`.

Everything is over an arbitrary field `K` with `q ≠ 0` not a root of unity, and an arbitrary
valuation `v` on `K`: no Puiseux series and no measured input.

Refs: [ram1997] (3.20), Theorem 3.22; [wenzl1988].
-/

namespace QOU.BraidKnot.TorusFullTwist

open Polynomial


/- The one field binder of the file.  The statements are field-bound in substance: a valuation
on a field, the algebraic closure of that field, and the seminormal modules of `H_n(q)`, which
are built over a field because the seminormal coefficients divide by `[d]_q`. -/
variable {K : Type*} [Field K] {Γ₀ : Type*} [LinearOrderedCommGroupWithZero Γ₀]
variable {n : Type*} [Fintype n] [DecidableEq n]

theorem root_pow_of_pow_eq_smul (B : Matrix n n K) (p : ℕ) (c : K)
    (hB : B ^ p = c • (1 : Matrix n n K)) (μ : K) (hμ : B.charpoly.IsRoot μ) : μ ^ p = c := by
  rcases isEmpty_or_nonempty n with hn | hn
  · rw [Matrix.charpoly, Matrix.det_isEmpty] at hμ
    simp at hμ
  · have hs : μ ∈ spectrum K B := Matrix.mem_spectrum_of_isRoot_charpoly hμ
    have hp : μ ^ p ∈ spectrum K (B ^ p) := by
      have := spectrum.subset_polynomial_aeval B (X ^ p) ⟨μ, hs, rfl⟩
      simpa using this
    rw [hB, ← Algebra.algebraMap_eq_smul_one, spectrum.scalar_eq] at hp
    exact hp

/-- An element integral over the valuation integers has valuation `≤ 1`. -/
theorem v_le_one_of_isIntegral
    (v : Valuation K Γ₀) {x : K} (hx : IsIntegral v.integer x) : v x ≤ 1 := by
  obtain ⟨f, hm, hf⟩ := hx
  by_cases hn : f.natDegree = 0
  · rw [Polynomial.natDegree_eq_zero] at hn
    obtain ⟨c, rfl⟩ := hn
    have hc : c = 1 := by
      have := hm.leadingCoeff
      rwa [leadingCoeff_C] at this
    subst hc
    simp at hf
  simp only [Polynomial.eval₂_eq_sum_range, Finset.sum_range_succ, hm.coeff_natDegree, map_one,
    one_mul, add_eq_zero_iff_eq_neg] at hf
  apply_fun v at hf
  simp only [map_pow, Valuation.map_neg] at hf
  contrapose! hf
  refine ne_of_lt (v.map_sum_lt ?_ ?_)
  · simp [hn, (hf.trans' (zero_lt_one)).ne']
  · simp only [Finset.mem_range, map_mul, map_pow]
    intro i hi
    exact mul_lt_of_le_one_of_lt ((f.coeff i).2) <| pow_lt_pow_right₀ hf hi


/-- **Trace bound from a power that is a scalar.**  If `B ^ p = c • 1` over a valued field, then
`v (tr B) ^ p ≤ v c`.  Over an algebraic closure every eigenvalue `μ` of `B` has `μ ^ p = c`, so
with `γ ^ p = c` each `μ / γ` is a root of unity and hence integral over the valuation integers;
`tr B / γ` is their sum, so `(tr B) ^ p / c = (tr B / γ) ^ p` is integral, lies in `K`, and
therefore has valuation `≤ 1`. -/
theorem valuation_trace_pow_le
    (v : Valuation K Γ₀) (B : Matrix n n K) (p : ℕ) (hp : 0 < p) (c : K) (hc : c ≠ 0)
    (hB : B ^ p = c • (1 : Matrix n n K)) : v B.trace ^ p ≤ v c := by
  let L := AlgebraicClosure K
  let B' : Matrix n n L := B.map (algebraMap K L)
  have hB' : B' ^ p = (algebraMap K L c) • (1 : Matrix n n L) := by
    have h1 : B' ^ p = (B ^ p).map (algebraMap K L) := by
      simp only [B', ← RingHom.mapMatrix_apply, map_pow]
    rw [h1, hB]
    ext i j
    simp [Matrix.one_apply]
    split_ifs <;> simp
  obtain ⟨γ, hγ⟩ := IsAlgClosed.exists_pow_nat_eq (algebraMap K L c) hp
  have hγ0 : γ ≠ 0 := by
    rintro rfl
    rw [zero_pow hp.ne'] at hγ
    exact hc ((map_eq_zero_iff _ (algebraMap K L).injective).mp hγ.symm)
  haveI : IsScalarTower v.integer K L := inferInstance
  have hroot : ∀ μ ∈ B'.charpoly.roots, IsIntegral v.integer (μ * γ⁻¹) := by
    intro μ hμ
    have hμp := root_pow_of_pow_eq_smul B' p _ hB' μ (Polynomial.isRoot_of_mem_roots hμ)
    refine ⟨X ^ p - 1, monic_X_pow_sub_C 1 hp.ne', ?_⟩
    rw [eval₂_sub, eval₂_X_pow, eval₂_one, mul_pow, hμp, inv_pow, ← hγ,
      mul_inv_cancel₀ (pow_ne_zero _ hγ0), sub_self]
  have htr : B'.trace = algebraMap K L B.trace := by
    simp only [B', Matrix.trace, Matrix.diag, Matrix.map_apply, map_sum]
  have hsum : IsIntegral v.integer (B'.trace * γ⁻¹) := by
    rw [Matrix.trace_eq_sum_roots_charpoly,
      show B'.charpoly.roots.sum * γ⁻¹ = (B'.charpoly.roots.map (· * γ⁻¹)).sum from
        by rw [Multiset.sum_map_mul_right, Multiset.map_id']]
    refine (integralClosure v.integer L).multiset_sum_mem ?_
    intro x hx
    obtain ⟨μ, hμ, rfl⟩ := Multiset.mem_map.mp hx
    exact hroot μ hμ
  have hpow : IsIntegral v.integer (algebraMap K L (B.trace ^ p * c⁻¹)) := by
    have := hsum.pow p
    rwa [mul_pow, inv_pow, hγ, htr, ← map_pow, ← map_inv₀, ← map_mul] at this
  have hK : IsIntegral v.integer (B.trace ^ p * c⁻¹) :=
    (isIntegral_algHom_iff (IsScalarTower.toAlgHom v.integer K L)
      (algebraMap K L).injective).mp hpow
  have hle := v_le_one_of_isIntegral v hK
  have hvc : 0 < v c := (Valuation.pos_iff v).mpr hc
  rw [map_mul, map_pow, map_inv₀] at hle
  calc v B.trace ^ p = v B.trace ^ p * (v c)⁻¹ * v c := by
        rw [mul_assoc, inv_mul_cancel₀ hvc.ne', mul_one]
    _ ≤ 1 * v c := by gcongr
    _ = v c := one_mul _


/-! ## The full twist in the universal Hecke algebra -/

section Hecke

open QOU.SchurWeyl QOU.SchurWeyl.BraidMonoidTwist QOU.SchurWeyl.TableauCells QOU.SchurWeyl.SeminormalRep

variable (q : K) (m : ℕ)

/-- The generators of `H_{m+1}(q)`, extended by `0` past the last one. -/
noncomputable def zσ (i : ℕ) : Hecke K q q⁻¹ m :=
  if h : i < m then Hecke.σ K q q⁻¹ m ⟨i, h⟩ else 0

theorem zσ_braid (i : ℕ) (h : i + 1 < m) :
    zσ q m i * zσ q m (i + 1) * zσ q m i = zσ q m (i + 1) * zσ q m i * zσ q m (i + 1) := by
  rw [zσ, zσ, dif_pos (by omega : i < m), dif_pos h]
  exact Hecke.σ_braid K q q⁻¹ m ⟨i, by omega⟩ h

theorem zσ_far (i j : ℕ) (hij : j + 2 ≤ i) (h : i < m) :
    zσ q m i * zσ q m j = zσ q m j * zσ q m i := by
  rw [zσ, zσ, dif_pos h, dif_pos (by omega : j < m)]
  exact Hecke.σ_commute K q q⁻¹ m ⟨i, h⟩ ⟨j, by omega⟩ hij

/-- The Murphy recursion on the generators of `H_{m+1}(q)` gives the Murphy element `L_k`. -/
theorem murphy_zσ : ∀ k, k ≤ m → murphy (zσ q m) k = qJM K q q⁻¹ m k
  | 0, _ => rfl
  | (k + 1), hk => by
      rw [murphy_succ, murphy_zσ k (by omega), qJM_succ K q q⁻¹ m (by omega), zσ,
        dif_pos (by omega : k < m)]

/-- The ascending word `γ = σ₀σ₁⋯σ_{m−1}` of `H_{m+1}(q)`; `γ^k` is the torus braid
`β_{m+1,k}`. -/
noncomputable def gamma : Hecke K q q⁻¹ m := asc (zσ q m) m

variable {μ : YoungDiagram}

/-- **The full twist on a seminormal module is the scalar `q^{2c(λ)}`.**  `γ^{m+1} = L₀L₁⋯L_m`
(`ascPow_eq_murphyProd`, braid relations only); each `L_k` is diagonal with entry `q^{2·content}`
at the cell holding `k+1` (`seminormalRep_qJM`); and the product over `k` sweeps every cell once
(`sum_cellOf_range`), so the diagonal is the constant `q^{2 Σ_{c∈λ} content c}`. -/
theorem seminormalRep_gamma_pow (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (hN : μ.cells.card = m + 1) :
    seminormalRep q hq0 hq2 m hN (gamma q m) ^ (m + 1)
      = (q ^ (∑ c ∈ μ.cells, 2 * cellContent c)) •
          (1 : Matrix (QOU.Mathlib.StandardYoungTableau μ) (QOU.Mathlib.StandardYoungTableau μ) K) := by
  have hprod : ∀ j, j ≤ m + 1 →
      seminormalRep q hq0 hq2 m hN (murphyProd (zσ q m) j)
        = Matrix.diagonal (fun T : QOU.Mathlib.StandardYoungTableau μ =>
            q ^ (∑ k ∈ Finset.range j, 2 * cellContent (cellOf T (k + 1)))) := by
    intro j
    induction j with
    | zero => intro _; rw [show murphyProd (zσ q m) 0 = 1 from rfl, map_one]; simp
    | succ j ih =>
        intro hj
        rw [murphyProd_succ, map_mul, ih (by omega), murphy_zσ q m j (by omega),
          seminormalRep_qJM q hq0 hq2 m hN j (by omega), jmDiagVal, Matrix.diagonal_mul_diagonal]
        congr 1
        funext T
        rw [Finset.sum_range_succ, zpow_add₀ hq0]
  rw [gamma, ← map_pow, ascPow_eq_murphyProd (zσ_braid q m) (zσ_far q m) m le_rfl,
    hprod (m + 1) le_rfl]
  ext T U
  by_cases h : T = U
  · subst h
    simp only [Matrix.diagonal_apply_eq, Matrix.smul_apply, Matrix.one_apply_eq, smul_eq_mul,
      mul_one]
    rw [sum_cellOf_range T hN (fun c => 2 * cellContent c)]
  · simp [Matrix.diagonal_apply_ne _ h, Matrix.one_apply_ne h]

/-- **The full-twist exponent is forced.**  If `Δ² = γ^{m+1}` acts on the seminormal module `V_λ`
by a scalar `q^a`, then `a = 2c(λ)`.  `seminormalRep_gamma_pow` gives the scalar `q^{2c(λ)}`;
`V_λ` is nonzero (every diagram has a standard tableau), so one diagonal entry gives `q^a = q^{2c(λ)}`,
and at a `q` that is not a root of unity integer powers are injective.  The `V_λ`, `λ ⊢ m+1`, are
the Wedderburn blocks of `H_{m+1}(q)` (`heckeWedderburn`), so this pins the twist eigenvalue on every
block; `QOU.Nuclear.UqSU4CasimirFromFullTwist` reads the Casimir off it. -/
theorem seminormalRep_gamma_pow_exponent_unique (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (hN : μ.cells.card = m + 1) (a : ℤ)
    (h : seminormalRep q hq0 hq2 m hN (gamma q m) ^ (m + 1)
      = (q ^ a) •
          (1 : Matrix (QOU.Mathlib.StandardYoungTableau μ) (QOU.Mathlib.StandardYoungTableau μ) K)) :
    a = ∑ c ∈ μ.cells, 2 * cellContent c := by
  rw [seminormalRep_gamma_pow q m hq0 hq2 hN] at h
  obtain ⟨T⟩ := (inferInstance : Nonempty (QOU.Mathlib.StandardYoungTableau μ))
  have hT := congrFun (congrFun h T) T
  simp only [Matrix.smul_apply, Matrix.one_apply_eq, smul_eq_mul, mul_one] at hT
  set b : ℤ := ∑ c ∈ μ.cells, 2 * cellContent c
  have h1 : q ^ (a - b) = 1 := by
    rw [zpow_sub₀ hq0, ← hT, div_self (zpow_ne_zero b hq0)]
  have hn : (a - b).natAbs = 0 := by
    cases hm : (a - b).natAbs with
    | zero => rfl
    | succ n =>
        exfalso
        apply hq2 (n + 1) (Nat.succ_pos n)
        rcases Int.natAbs_eq (a - b) with he | he
        · rw [← zpow_natCast, ← hm, ← he, h1]
        · have h2 : q ^ (-((a - b).natAbs : ℤ)) = 1 := by rw [← he, h1]
          rw [zpow_neg, inv_eq_one, hm] at h2
          rw [← zpow_natCast, h2]
  have := Int.natAbs_eq_zero.mp hn
  omega

end Hecke

/-! ## The character bound -/

section Character

open QOU.SchurWeyl QOU.SchurWeyl.BraidMonoidTwist QOU.SchurWeyl.TableauCells QOU.SchurWeyl.SeminormalRep


/-- **The full-twist valuation bound.**  For the seminormal module `V_λ` of `H_{m+1}(q)` and the
torus braid `β_{m+1,k} = γ^k`, `v(χ_λ(β))^{m+1} ≤ v(q)^{k · 2c(λ)}`. -/
theorem valuation_character_torus_le (v : Valuation K Γ₀) (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (m k : ℕ) {μ : YoungDiagram}
    (hN : μ.cells.card = m + 1) :
    v (seminormalRep q hq0 hq2 m hN (gamma q m ^ k)).trace ^ (m + 1)
      ≤ v q ^ ((k : ℤ) * ∑ c ∈ μ.cells, 2 * cellContent c) := by
  set N : ℤ := ∑ c ∈ μ.cells, 2 * cellContent c
  have hB : (seminormalRep q hq0 hq2 m hN (gamma q m ^ k)) ^ (m + 1)
      = (q ^ ((k : ℤ) * N)) •
          (1 : Matrix (QOU.Mathlib.StandardYoungTableau μ) (QOU.Mathlib.StandardYoungTableau μ) K) := by
    rw [map_pow, ← pow_mul, mul_comm k, pow_mul, seminormalRep_gamma_pow q m hq0 hq2 hN, smul_pow,
      one_pow, ← zpow_natCast, ← zpow_mul, mul_comm N]
  have h := valuation_trace_pow_le v _ (m + 1) (Nat.succ_pos m) _ (zpow_ne_zero _ hq0) hB
  rwa [map_zpow₀] at h

/-! ## The single column `(1^p)` -/

/-- A Young diagram's cells are the cells of its list of row lengths. -/
theorem cells_eq_cellsOfRowLens (μ : YoungDiagram) :
    μ.cells = YoungDiagram.cellsOfRowLens μ.rowLens := by
  conv_lhs => rw [← YoungDiagram.ofRowLens_to_rowLens_eq_self (μ := μ)]
  rfl

/-- The cells of the column `(1^p)` are `(i, 0)` with `i < p`. -/
theorem mem_column {μ : YoungDiagram} {p : ℕ} (hcol : μ.rowLens = List.replicate p 1)
    {i j : ℕ} : (i, j) ∈ μ ↔ i < p ∧ j = 0 := by
  rw [← YoungDiagram.mem_cells, cells_eq_cellsOfRowLens, YoungDiagram.mem_cellsOfRowLens, hcol]
  simp

theorem card_column {μ : YoungDiagram} {p : ℕ} (hcol : μ.rowLens = List.replicate p 1) :
    μ.cells.card = p := by
  have h : μ.cells = Finset.range p ×ˢ {0} := by
    ext ⟨i, j⟩
    rw [YoungDiagram.mem_cells, mem_column hcol]
    simp [eq_comm]
  rw [h, Finset.card_product, Finset.card_range, Finset.card_singleton, mul_one]

/-- **The column carries exactly one standard tableau.**  Its entries down the column are
strictly increasing (`col_strict`) and fill `{1, …, p}`, so they are `1, 2, …, p`
(`Finset.orderEmbOfFin_unique`). -/
theorem syt_column_subsingleton {μ : YoungDiagram} {p : ℕ}
    (hcol : μ.rowLens = List.replicate p 1) :
    Subsingleton (QOU.Mathlib.StandardYoungTableau μ) := by
  have hcard := card_column hcol
  have hIcc : (Finset.Icc 1 μ.cells.card).card = p := by
    rw [Nat.card_Icc, hcard]; omega
  have key : ∀ T : QOU.Mathlib.StandardYoungTableau μ,
      (fun i : Fin p => T.entry i 0) = (Finset.Icc 1 μ.cells.card).orderEmbOfFin hIcc := by
    intro T
    apply Finset.orderEmbOfFin_unique
    · intro i
      have hc : ((i : ℕ), 0) ∈ (μ.cells : Set (ℕ × ℕ)) := by
        rw [Finset.mem_coe, YoungDiagram.mem_cells, mem_column hcol]
        exact ⟨i.2, rfl⟩
      have h := T.mapsTo_cells hc
      simpa using h
    · intro i i' h
      exact T.toSsyt.col_strict h ((mem_column hcol).mpr ⟨i'.2, rfl⟩)
  refine ⟨fun T1 T2 => QOU.Mathlib.StandardYoungTableau.encode_injective ?_⟩
  funext c
  obtain ⟨⟨i, j⟩, hc⟩ := c
  have hij := (mem_column hcol).mp ((YoungDiagram.mem_cells _).mp hc)
  obtain ⟨hi, rfl⟩ := hij
  apply Fin.ext
  have := congrFun ((key T1).trans (key T2).symm) ⟨i, hi⟩
  simpa [QOU.Mathlib.StandardYoungTableau.encode] using this

/-- **The column character, exactly.**  The column module is one-dimensional, so its trace is
its only entry and `B^{m+1} = c·1` gives `(tr B)^{m+1} = c` on the nose:
`v(χ_{(1^p)}(β))^{m+1} = v(q)^{k · 2c((1^p))}`. -/
theorem valuation_character_column (v : Valuation K Γ₀) (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (m k : ℕ) {μ : YoungDiagram}
    (hN : μ.cells.card = m + 1) (hcol : μ.rowLens = List.replicate (m + 1) 1) :
    v (seminormalRep q hq0 hq2 m hN (gamma q m ^ k)).trace ^ (m + 1)
      = v q ^ ((k : ℤ) * ∑ c ∈ μ.cells, 2 * cellContent c) := by
  haveI := syt_column_subsingleton hcol
  obtain ⟨T⟩ := (inferInstance : Nonempty (QOU.Mathlib.StandardYoungTableau μ))
  set N : ℤ := ∑ c ∈ μ.cells, 2 * cellContent c
  have hB : (seminormalRep q hq0 hq2 m hN (gamma q m ^ k)) ^ (m + 1) = (q ^ ((k : ℤ) * N)) •
      (1 : Matrix (QOU.Mathlib.StandardYoungTableau μ) (QOU.Mathlib.StandardYoungTableau μ) K) := by
    rw [map_pow, ← pow_mul, mul_comm k, pow_mul, seminormalRep_gamma_pow q m hq0 hq2 hN, smul_pow,
      one_pow, ← zpow_natCast, ← zpow_mul, mul_comm N]
  set B := seminormalRep q hq0 hq2 m hN (gamma q m ^ k)
  have hpow : ∀ j : ℕ, (B ^ j) T T = B T T ^ j := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
        rw [pow_succ, Matrix.mul_apply, Fintype.sum_subsingleton _ T, ih, pow_succ]
  have htr : B.trace = B T T := by
    rw [Matrix.trace, Fintype.sum_subsingleton _ T, Matrix.diag_apply]
  have h := congrFun (congrFun hB T) T
  rw [hpow, Matrix.smul_apply, Matrix.one_apply_eq, smul_eq_mul, mul_one] at h
  rw [htr, ← map_pow, h, map_zpow₀]

end Character

end QOU.BraidKnot.TorusFullTwist
