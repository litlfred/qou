import HeckeTemperleyLieb.SeminormalRep
import HeckeTemperleyLieb.QJucysMurphy
import HeckeTemperleyLieb.HoefsmitRepGeneral
import HeckeTemperleyLieb.SytRowSuperstandard

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false


/-!
# `QOU.SchurWeyl.QJucysMurphyEigen` — the `q`-Jucys–Murphy eigenvalue (bean `qou-t8qh`)

Ram (1997) Thm 3.22: on the seminormal representation the Jucys–Murphy element `L_k` acts
**diagonally**, with eigenvalue `q^{2·cellContent}` at the cell holding the corresponding value.

This is the one input still missing from `QJucysMurphy.barSymJMSum_block_eigenvalue` — the last
real `sorry` in the SchurWeyl tree.  (Its other blocker, `hoefsmit_seminormal_rep`, is proved.)

## The crux, and why the theorem is true

The recursion is pure conjugation, `L_{k+1} = σ_k L_k σ_k`, so the inductive step conjugates a
diagonal matrix `D` by `S = genMat q (k+1)`.  For that to stay diagonal the off-diagonal of
`S · D · S` must vanish, and on a size-`2` orbit it is

  `offDiag(-d) · (a(d)·q^{2c} + a(-d)·q^{2(c+d)})`,

with `a = seminormalParam` and `d` the axial distance.  The bracket is **identically zero**:

  `1/(1 - q^{-2d}) = -q^{2d}/(1 - q^{2d})`,

which is `seminormalParam_weighted_cancel` below.  On a size-`1` orbit `S` is already diagonal with
entry `a(±1)`, and `a(1) = q`, `a(-1) = -q⁻¹`, so `a(d)² = q^{2d}` — exactly the content shift.

Base ring `ℝ` (the seminormal parameters are archimedean, §7c).
-/

namespace QOU.SchurWeyl

namespace Seminormal

open GenericParameter (rzpow rzpow_add rzpow_mul_neg inverse_eq_of_mul_eq_one)

/-! ### Over a commutative ring

`q` a unit and each inverted pole `1 - q^{2d}` a unit; `rzpow` is the integer power through
`Ring.inverse`.  The field statements below are these at `rzpow = zpow`. -/

section Ring

variable {K : Type*} [CommRing K] (q : K)

/-- **The weighted cancellation behind the JM eigenvalue**, over a commutative ring:
`a(d)·q^{2c} + a(-d)·q^{2(c+d)} = 0`. -/
theorem seminormalParam_weighted_cancel_of_isUnit (hq : IsUnit q) {d : ℤ}
    (hd : IsUnit (1 - rzpow q (2 * d))) (c : ℤ) :
    seminormalParam q d * rzpow q (2 * c) + seminormalParam q (-d) * rzpow q (2 * (c + d)) = 0 := by
  have hu := Ring.mul_inverse_cancel _ hd
  have hxx : rzpow q (2 * d) * rzpow q (-2 * d) = 1 := by
    rw [show (-2 * d : ℤ) = -(2 * d) by ring]; exact rzpow_mul_neg hq _
  have hinv : Ring.inverse (1 - rzpow q (-2 * d))
      = -(rzpow q (2 * d) * Ring.inverse (1 - rzpow q (2 * d))) :=
    inverse_eq_of_mul_eq_one (by linear_combination hu + Ring.inverse (1 - rzpow q (2 * d)) * hxx)
  have hcd : rzpow q (2 * (c + d)) = rzpow q (2 * c) * rzpow q (2 * d) := by
    rw [← rzpow_add hq]; congr 1; ring
  rw [seminormalParam, seminormalParam, hinv, hcd, show (-2 * -d : ℤ) = 2 * d by ring]
  ring

/-- **Size-`1` orbits, over a commutative ring**: for `d = ±1`, `a(d)² · q^{2c} = q^{2(c+d)}`. -/
theorem seminormalParam_sq_mul_of_isUnit (hq : IsUnit q) (hq2 : GenericParameter.GenericUnits q)
    {d : ℤ} (hd : d = 1 ∨ d = -1) (c : ℤ) :
    seminormalParam q d ^ 2 * rzpow q (2 * c) = rzpow q (2 * (c + d)) := by
  have hi := Ring.mul_inverse_cancel q hq
  have hcd : rzpow q (2 * (c + d)) = rzpow q (2 * c) * rzpow q (2 * d) := by
    rw [← rzpow_add hq]; congr 1; ring
  rw [hcd]
  rcases hd with rfl | rfl
  · rw [seminormalParam_one_of_isUnit q hq (hq2.isUnit (by norm_num)),
      show (2 * (1 : ℤ)) = ((2 : ℕ) : ℤ) by norm_num, GenericParameter.rzpow_natCast]
    ring
  · rw [seminormalParam_neg_one_of_isUnit q hq (hq2.isUnit (by norm_num)),
      show (2 * (-1 : ℤ)) = -((2 : ℕ) : ℤ) by norm_num, GenericParameter.rzpow_neg_natCast]
    ring

open SeminormalRep in
/-- **Off-diagonal entry of the step vanishes** (commutative ring). -/
theorem jmStep_offDiag_of_isUnit (hq : IsUnit q) {d : ℤ} (hd : IsUnit (1 - rzpow q (2 * d)))
    (c : ℤ) :
    offDiag q d * rzpow q (2 * c) * seminormalParam q d
      + seminormalParam q (-d) * rzpow q (2 * (c + d)) * offDiag q d = 0 := by
  have hcancel := seminormalParam_weighted_cancel_of_isUnit q hq hd c
  linear_combination offDiag q d * hcancel

open SeminormalRep in
/-- **Diagonal entry of the step is the shifted content** (commutative ring). -/
theorem jmStep_diag_of_isUnit (hq : IsUnit q) {d : ℤ} (hd0 : d ≠ 0)
    (hd : IsUnit (1 - rzpow q (2 * d))) (c : ℤ) :
    seminormalParam q d ^ 2 * rzpow q (2 * c)
        + offDiag q (-d) * offDiag q d * rzpow q (2 * (c + d))
      = rzpow q (2 * (c + d)) := by
  have hcancel := seminormalParam_weighted_cancel_of_isUnit q hq hd c
  have hprod : offDiag q d * offDiag q (-d)
      = 1 + seminormalParam q d * seminormalParam q (-d) := offDiag_mul_neg q hd0
  linear_combination seminormalParam q d * hcancel + rzpow q (2 * (c + d)) * hprod

end Ring
end Seminormal

/-! ## The diagonal of JM eigenvalues, and the base case -/

namespace SeminormalRep

open QOU.Mathlib (StandardYoungTableau)
open TableauCells Seminormal

variable {μ : YoungDiagram}

open GenericParameter (rzpow)

/-! ### Over a commutative ring -/

section Ring

variable {K : Type*} [CommRing K] (q : K)

/-- **The `q`-JM eigenvalue matrix over a commutative ring**: diagonal with `q^{2·content}`
(`rzpow`) at the cell holding `v`.  Over a field it is `jmDiagVal`. -/
noncomputable def jmDiagValR (v : ℕ) : Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) K :=
  Matrix.diagonal (fun T => rzpow q (2 * cellContent (cellOf T v)))

@[simp] theorem jmDiagValR_diag (v : ℕ) (T : StandardYoungTableau μ) :
    jmDiagValR (μ := μ) q v T T = rzpow q (2 * cellContent (cellOf T v)) := by
  simp [jmDiagValR]

theorem jmDiagValR_of_ne (v : ℕ) {T' T : StandardYoungTableau μ} (h : T' ≠ T) :
    jmDiagValR (μ := μ) q v T' T = 0 := by
  simp [jmDiagValR, Matrix.diagonal_apply_ne _ h]

theorem jmDiagValR_one (hcard : 0 < μ.cells.card) : jmDiagValR (μ := μ) q 1 = 1 := by
  unfold jmDiagValR
  rw [← Matrix.diagonal_one]
  congr 1
  funext T
  rw [cellOf_one T hcard]
  norm_num [cellContent]

/-- The inverse eigenvalue matrix over a commutative ring: `q^{-2·content}`. -/
noncomputable def jmDiagValInvR (v : ℕ) :
    Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) K :=
  Matrix.diagonal (fun T => rzpow q (-(2 * cellContent (cellOf T v))))

theorem jmDiagValR_mul_inv (hq0 : IsUnit q) (v : ℕ) :
    jmDiagValR (μ := μ) q v * jmDiagValInvR q v = 1 := by
  rw [jmDiagValR, jmDiagValInvR, Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
  congr 1
  funext T
  exact GenericParameter.rzpow_mul_neg hq0 _

theorem cellContent_succ' (T : StandardYoungTableau μ) (k : ℕ) :
    cellContent (cellOf T (k + 1)) = cellContent (cellOf T k) + axialDist T k := by
  unfold axialDist axialDistance
  ring

theorem genMat_conj_jmDiagValR_of_isUnit (hq0 : IsUnit q) (hq2 : GenericParameter.GenericUnits q)
    (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card) :
    genMat q k hk hkn * jmDiagValR q k * genMat q k hk hkn = jmDiagValR q (k + 1) := by
  have hkI : k ∈ Set.Icc 1 μ.cells.card := ⟨hk, by omega⟩
  have hkI' : k + 1 ∈ Set.Icc 1 μ.cells.card := ⟨by omega, hkn⟩
  ext T' T
  set d := axialDist T k with hd
  have hd0 : d ≠ 0 := axialDist_ne_zero T hkI hkI'
  have hdq : IsUnit (1 - rzpow q (2 * d)) := hq2.isUnit (by omega)
  have hc : cellContent (cellOf T (k + 1)) = cellContent (cellOf T k) + d :=
    cellContent_succ' T k
  -- collapse the inner product: the middle factor is diagonal
  have hAD : ∀ U, (genMat q k hk hkn * jmDiagValR q k :
        Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) K) T' U
      = genMat q k hk hkn T' U * rzpow q (2 * cellContent (cellOf U k)) := by
    intro U
    rw [Matrix.mul_apply, Finset.sum_eq_single U]
    · rw [jmDiagValR_diag]
    · intro b _ hb
      rw [jmDiagValR_of_ne q k hb, mul_zero]
    · intro h; exact absurd (Finset.mem_univ U) h
  rw [Matrix.mul_apply]
  simp only [hAD]
  by_cases hadm : SwapAdmissible T k
  · -- size-2 orbit
    set S₀ := swapTableau T k hk hkn hadm with hS₀
    have hne : S₀ ≠ T := swapTableau_ne T hk hkn hadm
    have hadm' : SwapAdmissible S₀ k := swapAdmissible_swapTableau T hk hkn hadm
    have hback : swapTableau S₀ k hk hkn hadm' = T := swapTableau_involutive T hk hkn hadm
    have hdS : axialDist S₀ k = -d := axialDist_swapTableau T hk hkn hadm
    have hcS : cellContent (cellOf S₀ k) = cellContent (cellOf T k) + d := by
      rw [hS₀, cellOf_swapTableau_self T hk hkn hadm, hc]
    rw [sum_mul_genMat_column q k hk hkn hadm
      (fun U => genMat q k hk hkn T' U * rzpow q (2 * cellContent (cellOf U k)))]
    simp only [← hS₀, hcS, ← hd]
    by_cases hT' : T' = T
    · -- diagonal entry
      have h1 : genMat q k hk hkn T' T = seminormalParam q d := by
        rw [hT', genMat_diag, ← hd]
      have h2 : genMat q k hk hkn T' S₀ = offDiag q (-d) := by
        have hsw := genMat_swap q k hk hkn hadm' (by rw [hback]; exact hne.symm)
        rw [hback, hdS] at hsw
        rw [hT']; exact hsw
      have h3 : jmDiagValR q (k + 1) T' T = rzpow q (2 * (cellContent (cellOf T k) + d)) := by
        rw [hT', jmDiagValR_diag, hc]
      rw [h1, h2, h3]
      have hstep := jmStep_diag_of_isUnit q hq0 hd0 hdq (cellContent (cellOf T k))
      linear_combination hstep
    · by_cases hT'S : T' = S₀
      · -- off-diagonal entry: vanishes
        have h1 : genMat q k hk hkn T' T = offDiag q d := by
          rw [hT'S]; exact genMat_swap q k hk hkn hadm hne
        have h2 : genMat q k hk hkn T' S₀ = seminormalParam q (-d) := by
          rw [hT'S, genMat_diag, hdS]
        rw [h1, h2, jmDiagValR_of_ne q (k + 1) hT']
        have hstep := jmStep_offDiag_of_isUnit q hq0 hdq (cellContent (cellOf T k))
        linear_combination hstep
      · -- outside the orbit: both factors vanish
        rw [genMat_apply_of_ne q k hk hkn hT' hadm hT'S,
          genMat_apply_of_ne q k hk hkn hT'S hadm' (by rw [hback]; exact hT'),
          jmDiagValR_of_ne q (k + 1) hT']
        ring
  · -- size-1 orbit: the column is the diagonal alone
    have hdpm : d = 1 ∨ d = -1 := by
      rcases axialDist_trichotomy T hkI hkI' with h | h | h
      · exact Or.inl (by rw [hd]; exact h)
      · exact Or.inr (by rw [hd]; exact h)
      · exact absurd h hadm
    rw [Finset.sum_eq_single T]
    · by_cases hT' : T' = T
      · have h1 : genMat q k hk hkn T' T = seminormalParam q d := by
          rw [hT', genMat_diag, ← hd]
        have h2 : genMat q k hk hkn T T = seminormalParam q d := by
          rw [genMat_diag, ← hd]
        have h3 : jmDiagValR q (k + 1) T' T = rzpow q (2 * (cellContent (cellOf T k) + d)) := by
          rw [hT', jmDiagValR_diag, hc]
        rw [h1, h2, h3]
        have hstep := seminormalParam_sq_mul_of_isUnit q hq0 hq2 hdpm (cellContent (cellOf T k))
        linear_combination hstep
      · rw [genMat_of_not_admissible q k hk hkn hT' hadm,
          jmDiagValR_of_ne q (k + 1) hT']
        ring
    · intro b _ hb
      rw [genMat_of_not_admissible q k hk hkn hb hadm, mul_zero]
    · intro h; exact absurd (Finset.mem_univ T) h

/-- **Ram (1997) Thm 3.22 over a commutative ring**: `L_k` acts on the seminormal representation
as the diagonal matrix of `q^{2·content}` at the cell holding `k+1`. -/
theorem seminormalRepOf_qJM (qi : K) (hqi : q * qi = 1) (hq2 : GenericParameter.GenericUnits q)
    (n : ℕ) (hN : μ.cells.card = n + 1) :
    ∀ k : ℕ, k ≤ n →
      seminormalRepOf q qi hqi hq2 n hN (qJM K q qi n k) = jmDiagValR q (k + 1)
  | 0, _ => by
      rw [qJM_zero, map_one, jmDiagValR_one q (by omega)]
  | (k + 1), hk => by
      have hkn : k < n := by omega
      rw [qJM_succ K q qi n hkn, map_mul, map_mul,
        seminormalRepOf_σ, seminormalRepOf_qJM qi hqi hq2 n hN k (by omega)]
      show genMat q (k + 1) _ _ * jmDiagValR q (k + 1) * genMat q (k + 1) _ _ = _
      rw [genMat_conj_jmDiagValR_of_isUnit q (IsUnit.of_mul_eq_one (a := q) qi hqi) hq2 (k + 1)
        (by omega) (by omega)]

/-- **The inverse Murphy element acts by the inverse eigenvalue** (commutative ring). -/
theorem seminormalRepOf_qJMInv (qi : K) (hqi : q * qi = 1) (hq2 : GenericParameter.GenericUnits q)
    (n : ℕ) (hN : μ.cells.card = n + 1) (k : ℕ) (hk : k ≤ n) :
    seminormalRepOf q qi hqi hq2 n hN (qJMInv K q qi n k) = jmDiagValInvR q (k + 1) := by
  have h2 := congrArg (seminormalRepOf q qi hqi hq2 n hN) (qJMInv_mul_qJM K q qi n hqi k hk)
  rw [map_mul, map_one, seminormalRepOf_qJM q qi hqi hq2 n hN k hk] at h2
  calc seminormalRepOf q qi hqi hq2 n hN (qJMInv K q qi n k)
      = seminormalRepOf q qi hqi hq2 n hN (qJMInv K q qi n k)
          * (jmDiagValR q (k + 1) * jmDiagValInvR q (k + 1)) := by
        rw [jmDiagValR_mul_inv q (IsUnit.of_mul_eq_one (a := q) qi hqi), mul_one]
    _ = (seminormalRepOf q qi hqi hq2 n hN (qJMInv K q qi n k) * jmDiagValR q (k + 1))
          * jmDiagValInvR q (k + 1) := by rw [mul_assoc]
    _ = jmDiagValInvR q (k + 1) := by rw [h2, one_mul]

end Ring
/-- The content advances by the axial distance: `content(cell of k+1) = content(cell of k) + d`.
Immediate from the definition of `axialDist` as a content difference. -/
theorem cellContent_succ (T : StandardYoungTableau μ) (k : ℕ) :
    cellContent (cellOf T (k + 1)) = cellContent (cellOf T k) + axialDist T k := by
  unfold axialDist axialDistance
  ring

/-! ## From the per-element eigenvalues to the block scalar

Ram 4.1 gives one diagonal matrix per `k`.  What makes `Θ = Σ_k (L_k + L_k⁻¹)` a *scalar* is that
summing over `k = 0,…,n` sweeps every cell of `μ` exactly once, in an order that depends on `T` but
whose *total* does not. -/

/-- **Reindexing over a tableau's values.**  `k ↦ cellOf T (k+1)` is a bijection
`range (n+1) → μ.cells` — its inverse is `c ↦ T.entry c − 1` — because the entry map of a standard
tableau is a bijection from the cells onto `{1,…,|μ|}`.  So a sum indexed by the values is a sum
over the cells, and in particular is independent of `T`. -/
theorem sum_cellOf_range {M : Type*} [AddCommMonoid M] (T : StandardYoungTableau μ) {n : ℕ}
    (hN : μ.cells.card = n + 1) (f : ℕ × ℕ → M) :
    ∑ k ∈ Finset.range (n + 1), f (cellOf T (k + 1)) = ∑ c ∈ μ.cells, f c := by
  refine Finset.sum_nbij' (fun k => cellOf T (k + 1)) (fun c => T.entry c.1 c.2 - 1)
    (fun k hk => ?_) (fun c hc => ?_) (fun k hk => ?_) (fun c hc => ?_) (fun k _ => rfl)
  · rw [Finset.mem_range] at hk
    exact cellOf_mem T (Set.mem_Icc.mpr ⟨by omega, by omega⟩)
  · have h := T.mapsTo_cells (by simpa using hc)
    simp only [Set.mem_Icc, hN] at h
    rw [Finset.mem_range]
    show T.entry c.1 c.2 - 1 < n + 1
    omega
  · rw [Finset.mem_range] at hk
    show T.entry (cellOf T (k + 1)).1 (cellOf T (k + 1)).2 - 1 = k
    rw [entry_cellOf T (Set.mem_Icc.mpr ⟨by omega, by omega⟩)]
    omega
  · have h := T.mapsTo_cells (by simpa using hc)
    simp only [Set.mem_Icc] at h
    show cellOf T (T.entry c.1 c.2 - 1 + 1) = c
    rw [show T.entry c.1 c.2 - 1 + 1 = T.entry c.1 c.2 by omega]
    exact cellOf_unique T hc rfl

/-- **The bar-symmetrised Murphy sum acts by the cell-content scalar**, over a commutative
ring: `Σ_{c∈μ} (q^{2c} + q^{−2c})` with `rzpow`. -/
theorem seminormalRepOf_barSymJMSum {K : Type*} [CommRing K] (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (hN : μ.cells.card = n + 1) :
    seminormalRepOf q qi hqi hq2 n hN (barSymJMSum K q qi n)
      = (∑ c ∈ μ.cells, (rzpow q (2 * cellContent c) + rzpow q (-(2 * cellContent c))))
          • (1 : Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) K) := by
  rw [barSymJMSum, map_sum]
  have hterm : ∀ k ∈ Finset.range (n + 1),
      seminormalRepOf q qi hqi hq2 n hN (qJM K q qi n k + qJMInv K q qi n k)
        = Matrix.diagonal (fun T : StandardYoungTableau μ =>
            rzpow q (2 * cellContent (cellOf T (k + 1)))
              + rzpow q (-(2 * cellContent (cellOf T (k + 1))))) := by
    intro k hk
    rw [Finset.mem_range] at hk
    rw [map_add, seminormalRepOf_qJM q qi hqi hq2 n hN k (by omega),
      seminormalRepOf_qJMInv q qi hqi hq2 n hN k (by omega), jmDiagValR, jmDiagValInvR,
      Matrix.diagonal_add]
  rw [Finset.sum_congr rfl hterm]
  ext T U
  simp only [Matrix.sum_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul]
  by_cases h : T = U
  · subst h
    simp only [Matrix.diagonal_apply_eq, if_pos, mul_one]
    exact sum_cellOf_range T hN
      (fun c => rzpow q (2 * cellContent c) + rzpow q (-(2 * cellContent c)))
  · simp only [Matrix.diagonal_apply_ne _ h, if_neg h, mul_zero, Finset.sum_const_zero]
end SeminormalRep

/-! ## The block eigenvalue, packaged on `Fin (dLambda lam)`

This is the statement `QJucysMurphy` carried as a `sorry`, discharged — **with one hypothesis it
was missing**.  See `barSymJMSum_block_eigenvalue_zero_false` below: at `N = 0` the statement is
not merely unproved, it is **false**, so `0 < N` is not bookkeeping. -/

open QOU.Mathlib (StandardYoungTableau)
/-- **Block eigenvalue of `Θ` on `ρ_λ` over a commutative ring**, for `0 < N`: `qi` the inverse
of `q` and the seminormal poles units (`GenericUnits`); the scalar is
`Σ_{c∈λ} (q^{2c} + q^{−2c})` with `rzpow`.  Over a field at `qi = q⁻¹` it is
`barSymJMSum_block_eigenvalue_of_pos`. -/
theorem barSymJMSum_block_eigenvalue_of_pos_of_isUnit {N : ℕ} {K : Type*} [CommRing K]
    (q qi : K) (hqi : q * qi = 1) (hq2 : GenericParameter.GenericUnits q)
    (hNpos : 0 < N) (lam : Partition N) :
    ∃ ρ : Hecke K q qi (N - 1) →ₐ[K] Matrix (Fin (dLambda lam)) (Fin (dLambda lam)) K,
      ρ (barSymJMSum K q qi (N - 1))
        = (∑ c ∈ (shape lam).cells, (GenericParameter.rzpow q (2 * cellContent c)
            + GenericParameter.rzpow q (-(2 * cellContent c))))
          • (1 : Matrix (Fin (dLambda lam)) (Fin (dLambda lam)) K) := by
  have hcard : (shape lam).cells.card = (N - 1) + 1 := by
    rw [card_shape]; omega
  refine ⟨SeminormalRep.seminormalRepFinOf q qi hqi hq2 lam (N - 1) hcard, ?_⟩
  rw [SeminormalRep.seminormalRepFinOf]
  show (Matrix.reindexAlgEquiv K K (Fintype.equivFin (SYT lam)))
      (SeminormalRep.seminormalRepOf q qi hqi hq2 (N - 1) hcard (barSymJMSum K q qi (N - 1))) = _
  rw [SeminormalRep.seminormalRepOf_barSymJMSum q qi hqi hq2 (N - 1) hcard, map_smul, map_one]
/-! ## Field forms

Over a field the ring statements above specialise at `qi = q⁻¹`, where `rzpow` is `zpow` and
`IsUnit q` is `q ≠ 0`.  These corollaries keep the field-facing names for importers. -/

section FieldForm

variable {K : Type*} [Field K]

namespace Seminormal

open GenericParameter (rzpow)


/-- **The weighted cancellation behind the JM eigenvalue.**  Weighting the two seminormal
parameters of a size-`2` orbit by the `q^{2·content}` of their own cells makes them cancel:

  `a(d)·q^{2c} + a(-d)·q^{2(c+d)} = 0`.

This is exactly the off-diagonal of `S · D · S` on that orbit, so it is what keeps the conjugate
of a diagonal matrix diagonal — the inductive step of Ram's Theorem 3.22. -/
theorem seminormalParam_weighted_cancel (q : K) (hq : q ≠ 0) {d : ℤ}
    (hd : q ^ (2 * d) ≠ 1) (c : ℤ) :
    seminormalParam q d * q ^ (2 * c) + seminormalParam q (-d) * q ^ (2 * (c + d)) = 0 := by
  have h := seminormalParam_weighted_cancel_of_isUnit q (isUnit_iff_ne_zero.mpr hq)
    (by rw [GenericParameter.rzpow_eq_zpow, isUnit_iff_ne_zero, sub_ne_zero]; exact Ne.symm hd) c
  simpa only [GenericParameter.rzpow_eq_zpow] using h

/-- **Size-`1` orbit: the scalar squares to the content shift.**  At axial distance `±1` the
generator acts by the scalar `a(±1)` (`q` resp. `-q⁻¹`), and its square is `q^{2d}` — exactly the
factor by which `q^{2·content}` changes when the content moves by `d`.  This is the inadmissible
branch of the inductive step. -/
theorem seminormalParam_sq_of_one (q : K) (hq : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) :
    seminormalParam q 1 ^ 2 = q ^ (2 * (1 : ℤ)) := by
  rw [seminormalParam_one q hq (QOU.SchurWeyl.GenericParameter.sq_ne_one hq2), mul_one]
  exact (zpow_natCast q 2).symm

theorem seminormalParam_sq_of_neg_one (q : K) (hq : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) :
    seminormalParam q (-1) ^ 2 = q ^ (2 * (-1 : ℤ)) := by
  have h := seminormalParam_sq_mul_of_isUnit q (isUnit_iff_ne_zero.mpr hq)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq2) (Or.inr rfl) 0
  simpa only [GenericParameter.rzpow_eq_zpow, mul_zero, zpow_zero, mul_one, zero_add] using h

/-- The inadmissible branch in one statement: for `d = ±1`, `a(d)² · q^{2c} = q^{2(c+d)}`. -/
theorem seminormalParam_sq_mul (q : K) (hq : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) {d : ℤ}
    (hd : d = 1 ∨ d = -1) (c : ℤ) :
    seminormalParam q d ^ 2 * q ^ (2 * c) = q ^ (2 * (c + d)) := by
  have hcd : q ^ (2 * (c + d)) = q ^ (2 * c) * q ^ (2 * d) := by
    rw [show (2 * (c + d) : ℤ) = 2 * c + 2 * d by ring, zpow_add₀ hq]
  rcases hd with rfl | rfl
  · rw [hcd, seminormalParam_sq_of_one q hq hq2]; ring
  · rw [hcd, seminormalParam_sq_of_neg_one q hq hq2]; ring

/-! ## The full entry-level inductive step

Both entries of `S · D · S` on a size-`2` orbit reduce to the *same* cancellation. Writing
`c` for the content seen by `D` at `T` and `c + d` for the one at `s·T`:

* the **off-diagonal** is `offDiag(d) · (a(d)q^{2c} + a(-d)q^{2(c+d)})`, which is `0`;
* the **diagonal** is `a(d)²q^{2c} + offDiag(-d)offDiag(d)·q^{2(c+d)}`, and using
  `offDiag_mul_neg` (`offDiag(d)offDiag(-d) = 1 + a(d)a(-d)`) it collapses to
  `a(d)·(a(d)q^{2c} + a(-d)q^{2(c+d)}) + q^{2(c+d)} = q^{2(c+d)}`.

So one identity governs the whole step — which is why the induction closes.
-/

open SeminormalRep in
/-- **Off-diagonal entry of the step vanishes.** -/
theorem jmStep_offDiag (q : K) (hq : q ≠ 0) {d : ℤ} (hd : q ^ (2 * d) ≠ 1) (c : ℤ) :
    offDiag q d * q ^ (2 * c) * seminormalParam q d
      + seminormalParam q (-d) * q ^ (2 * (c + d)) * offDiag q d = 0 := by
  have hcancel := seminormalParam_weighted_cancel q hq hd c
  linear_combination offDiag q d * hcancel

open SeminormalRep in
/-- **Diagonal entry of the step is the shifted content.**  `a(d)²q^{2c}` plus the
off-diagonal round trip equals `q^{2(c+d)}` exactly. -/
theorem jmStep_diag (q : K) (hq : q ≠ 0) {d : ℤ} (hd0 : d ≠ 0) (hd : q ^ (2 * d) ≠ 1)
    (c : ℤ) :
    seminormalParam q d ^ 2 * q ^ (2 * c)
        + offDiag q (-d) * offDiag q d * q ^ (2 * (c + d))
      = q ^ (2 * (c + d)) := by
  have hcancel := seminormalParam_weighted_cancel q hq hd c
  have hprod : offDiag q d * offDiag q (-d)
      = 1 + seminormalParam q d * seminormalParam q (-d) := offDiag_mul_neg q hd0
  linear_combination seminormalParam q d * hcancel + q ^ (2 * (c + d)) * hprod


end Seminormal

namespace SeminormalRep

open QOU.Mathlib (StandardYoungTableau)
open TableauCells Seminormal

variable {μ : YoungDiagram}


/-- **The `q`-JM eigenvalue matrix at value `v`**: diagonal, with `q^{2·content}` read off the
cell holding `v` in each tableau. -/
noncomputable def jmDiagVal (q : K) (v : ℕ) :
    Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) K :=
  Matrix.diagonal (fun T => q ^ (2 * cellContent (cellOf T v)))

@[simp] theorem jmDiagVal_diag (q : K) (v : ℕ) (T : StandardYoungTableau μ) :
    jmDiagVal (μ := μ) q v T T = q ^ (2 * cellContent (cellOf T v)) := by
  simp [jmDiagVal]

theorem jmDiagVal_of_ne (q : K) (v : ℕ) {T' T : StandardYoungTableau μ} (h : T' ≠ T) :
    jmDiagVal (μ := μ) q v T' T = 0 := by
  simp [jmDiagVal, Matrix.diagonal_apply_ne _ h]

/-- **Base case.**  Value `1` sits at `(0,0)` in every standard tableau
(`TableauCells.cellOf_one`), whose content is `0`, so the eigenvalue matrix is the identity —
matching `ρ(L₀) = ρ(1) = 1`. -/
theorem jmDiagVal_one (q : K) (hcard : 0 < μ.cells.card) :
    jmDiagVal (μ := μ) q 1 = 1 := by
  unfold jmDiagVal
  rw [← Matrix.diagonal_one]
  congr 1
  funext T
  rw [cellOf_one T hcard]
  norm_num [cellContent]


/-- **The inductive step, as a matrix identity.**  Conjugating the eigenvalue matrix at value
`k` by the generator matrix `genMat q k` gives the eigenvalue matrix at value `k+1`.

Every entry reduces to `Seminormal.jmStep_diag` / `jmStep_offDiag` (size-`2` orbits) or
`Seminormal.seminormalParam_sq_mul` (size-`1` orbits). -/
theorem genMat_conj_jmDiagVal (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q)
    (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card) :
    genMat q k hk hkn * jmDiagVal q k * genMat q k hk hkn = jmDiagVal q (k + 1) := by
  have e : ∀ v, jmDiagVal (μ := μ) q v = jmDiagValR q v := fun v => by
    simp only [jmDiagVal, jmDiagValR, GenericParameter.rzpow_eq_zpow]
  rw [e, e]
  exact genMat_conj_jmDiagValR_of_isUnit q (isUnit_iff_ne_zero.mpr hq0)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq2) k hk hkn

/-- **Ram (1997) Thm 3.22, for this construction.**  The `q`-Jucys–Murphy element `L_k` acts on
the seminormal representation as the diagonal matrix reading `q^{2·content}` at the cell holding
value `k+1`.

Induction on `k`: the base is `L₀ = 1` with value `1` at the corner (`jmDiagVal_one`), and the
step is the conjugation identity `genMat_conj_jmDiagVal`, since `L_{k+1} = σ_k L_k σ_k`. -/
theorem seminormalRep_qJM (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ)
    (hN : μ.cells.card = n + 1) :
    ∀ k : ℕ, k ≤ n →
      seminormalRep q hq0 hq2 n hN (qJM K q q⁻¹ n k) = jmDiagVal q (k + 1) := fun k hk => by
  have e : ∀ v, jmDiagVal (μ := μ) q v = jmDiagValR q v := fun v => by
    simp only [jmDiagVal, jmDiagValR, GenericParameter.rzpow_eq_zpow]
  rw [e]
  exact seminormalRepOf_qJM q q⁻¹ _ _ n hN k hk

/-- **Ram (1997) Thm 3.22, module form.**  The tableau basis vector `δ_T` of
`StandardYoungTableau μ → K` is an eigenvector of the `q`-Jucys–Murphy element `L_k`, with
eigenvalue `q^{2·c}` for `c` the content of the cell of `T` holding `k+1`. -/
theorem seminormalRepEnd_qJM_single (q : K) (hq0 : q ≠ 0)
    (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ)
    (hN : μ.cells.card = n + 1) (k : ℕ) (hk : k ≤ n) (T : StandardYoungTableau μ) :
    seminormalRepEnd q hq0 hq2 n hN (qJM K q q⁻¹ n k) (Pi.single T 1)
      = q ^ (2 * cellContent (cellOf T (k + 1))) • Pi.single T 1 := by
  change LinearMap.toMatrixAlgEquiv'.symm (seminormalRep q hq0 hq2 n hN _) _ = _
  rw [seminormalRep_qJM q hq0 hq2 n hN k hk]
  funext T'
  by_cases h : T' = T
  · subst h; simp [jmDiagVal]
  · simp [jmDiagVal, Pi.single_apply, h]

/-- The inverse eigenvalue matrix: diagonal with `q^{-2·content}`. -/
noncomputable def jmDiagValInv (q : K) (v : ℕ) :
    Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) K :=
  Matrix.diagonal (fun T => q ^ (-(2 * cellContent (cellOf T v))))

theorem jmDiagVal_mul_inv (q : K) (hq0 : q ≠ 0) (v : ℕ) :
    jmDiagVal (μ := μ) q v * jmDiagValInv q v = 1 := by
  rw [jmDiagVal, jmDiagValInv, Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
  congr 1
  funext T
  rw [← zpow_add₀ hq0]
  simp

theorem jmDiagValInv_mul (q : K) (hq0 : q ≠ 0) (v : ℕ) :
    jmDiagValInv (μ := μ) q v * jmDiagVal q v = 1 := by
  rw [jmDiagVal, jmDiagValInv, Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
  congr 1
  funext T
  rw [← zpow_add₀ hq0]
  simp

/-- **The inverse Murphy element acts by the inverse eigenvalue.**  Derived from the two-sided
inverse `qJM · qJMInv = 1 = qJMInv · qJM` plus uniqueness of inverses, so it needs no second
induction. -/
theorem seminormalRep_qJMInv (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ)
    (hN : μ.cells.card = n + 1) (k : ℕ) (hk : k ≤ n) :
    seminormalRep q hq0 hq2 n hN (qJMInv K q q⁻¹ n k) = jmDiagValInv q (k + 1) := by
  have h := seminormalRepOf_qJMInv q q⁻¹ (mul_inv_cancel₀ hq0)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq2) n hN k hk
  simpa only [seminormalRep, jmDiagValInv, jmDiagValInvR, GenericParameter.rzpow_eq_zpow] using h




/-- **The bar-symmetrised Murphy sum acts by the cell-content scalar.**  Each `L_k + L_k⁻¹`
contributes `q^{2c} + q^{−2c}` at the cell holding the value `k+1`; summing over `k = 0,…,n` sweeps
every cell of `μ` once (`sum_cellOf_range`), so the resulting diagonal is *constant* — i.e. a
scalar matrix, with the scalar `Σ_{c∈μ} (q^{2c} + q^{−2c})`. -/
theorem seminormalRep_barSymJMSum (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ)
    (hN : μ.cells.card = n + 1) :
    seminormalRep q hq0 hq2 n hN (barSymJMSum K q q⁻¹ n)
      = (∑ c ∈ μ.cells, (q ^ (2 * cellContent c) + q ^ (-(2 * cellContent c))))
          • (1 : Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) K) := by
  have h := seminormalRepOf_barSymJMSum q q⁻¹ (mul_inv_cancel₀ hq0)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq2) n hN
  simpa only [seminormalRep, GenericParameter.rzpow_eq_zpow] using h

end SeminormalRep


/-- **Block eigenvalue of `Θ` on the irreducible `ρ_λ` — PROVED, for `0 < N`.**

For every `λ ⊢ N` with `N ≥ 1` the seminormal representation `ρ_λ : H_{N-1}(q) →ₐ M_{d_λ}(ℝ)`
sends the central bar-symmetrised Murphy sum `Θ = Σ_k (L_k + L_k⁻¹)` to the scalar matrix
`(Σ_{c∈λ} (q^{2c} + q^{−2c}))·1 = cellContentCoshSum λ q · 1`.

The two ingredients: `seminormalRep_qJM` (Ram (1997) Thm 3.22 — `L_k` is diagonal with entry
`q^{2·content}` at the cell holding `k+1`) and `sum_cellOf_range` (summing over `k` sweeps every
cell once, so the diagonal is constant).

`q ≠ 0` with `q ^ 2 ≠ 1` says over `ℝ` exactly that `q` is not a root of unity — the genericity
`[ram1997]` presupposes, and what `seminormalRep` takes.  It is **weaker** than the `0 < q ∧ q ≠ 1`
the `sorry`'d version asked for: negative `q` is admitted here.

Refs: [ram1997] (3.20), Theorem 3.22; [hoefsmit1974]; [murphy1992]. -/
theorem barSymJMSum_block_eigenvalue_of_pos {N : ℕ} (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q)
    (hNpos : 0 < N) (lam : Partition N) :
    ∃ ρ : Hecke K q q⁻¹ (N - 1) →ₐ[K] Matrix (Fin (dLambda lam)) (Fin (dLambda lam)) K,
      ρ (barSymJMSum K q q⁻¹ (N - 1))
        = cellContentCoshSum lam q • (1 : Matrix (Fin (dLambda lam)) (Fin (dLambda lam)) K) := by
  have hcard : (shape lam).cells.card = (N - 1) + 1 := by
    rw [card_shape]; omega
  refine ⟨SeminormalRep.seminormalRepFin q hq0 hq2 lam (N - 1) hcard, ?_⟩
  rw [SeminormalRep.seminormalRepFin]
  show (Matrix.reindexAlgEquiv K K (Fintype.equivFin (SYT lam)))
      (SeminormalRep.seminormalRep q hq0 hq2 (N - 1) hcard (barSymJMSum K q q⁻¹ (N - 1))) = _
  rw [SeminormalRep.seminormalRep_barSymJMSum q hq0 hq2 (N - 1) hcard, map_smul, map_one,
    cellContentCoshSum]
  congr 1
  refine Finset.sum_congr rfl fun c _ => ?_
  have hrzp : ∀ m : ℤ, rzp q m = q ^ m := fun m => by
    cases m with
    | ofNat n => simp [rzp]
    | negSucc n => simp [rzp, Ring.inverse_eq_inv', zpow_negSucc]
  rw [hrzp, hrzp]



/-- **The `N = 0` case is false — recorded, not silently excluded.**

`Θ` at `n = 0` is `L_0 + L_0⁻¹ = 1 + 1`, which every algebra map sends to `2 · 1`, while the empty
partition's `cellContentCoshSum` is the empty sum `0`.  Since `d_λ ≥ 1` always
(`instNonemptyStandardYoungTableau`), the matrix algebra is nontrivial and `2 · 1 ≠ 0`.

Hence the `0 < N` hypothesis on `barSymJMSum_block_eigenvalue_of_pos` is not an artefact of the proof
route: the statement without it is refutable.

**`(2 : K) ≠ 0` is a real hypothesis, not bookkeeping.**  Over `ℝ` the contradiction was
`1 + 1 = 0` in the block algebra, closed by `simp` on a diagonal entry.  In characteristic
two that equation *holds*, so this statement is **false** there and the refutation needs the
characteristic assumption.  It is the one place in the general-field tranche (bean
`qou-j377`) where the migration is not a pure retyping.  The mismatch is a **normalisation** one — `Θ` counts
`k = 0,…,n` (that is `n+1 = N` Murphy elements, one per cell, correct for `N ≥ 1`), and at `N = 0`
the `ℕ`-truncated `N - 1 = 0` makes the range one term long against zero cells. -/
theorem barSymJMSum_block_eigenvalue_zero_false
    (h2 : (2 : K) ≠ 0) (q : K) (lam : Partition 0) :
    ¬ ∃ ρ : Hecke K q q⁻¹ (0 - 1) →ₐ[K] Matrix (Fin (dLambda lam)) (Fin (dLambda lam)) K,
      ρ (barSymJMSum K q q⁻¹ (0 - 1))
        = cellContentCoshSum lam q • (1 : Matrix (Fin (dLambda lam)) (Fin (dLambda lam)) K) := by
  rintro ⟨ρ, hρ⟩
  have hd : 0 < dLambda lam := by
    show 0 < Fintype.card (SYT lam)
    exact Fintype.card_pos
  have hzero : cellContentCoshSum lam q = 0 := by
    rw [cellContentCoshSum,
      show (shape lam).cells = ∅ from Finset.card_eq_zero.mp (card_shape lam), Finset.sum_empty]
  have h0 : barSymJMSum K q q⁻¹ (0 - 1) = 1 + 1 := barSymJMSum_zero_eq K q q⁻¹
  rw [h0, map_add, map_one, hzero, zero_smul] at hρ
  have hentry := congrFun (congrFun hρ ⟨0, hd⟩) ⟨0, hd⟩
  simp [Matrix.add_apply] at hentry
  exact h2 (by linear_combination hentry)


end FieldForm

end QOU.SchurWeyl
