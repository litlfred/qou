import BraidKnotOctonion.MarkovTraceInstance
import HeckeTemperleyLieb.AxialDistanceBound
import HeckeTemperleyLieb.OcneanuWeightTwoRowPositive

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# QOU.SchurWeyl.WtraceTwistedPositivity — the Markov trace at `z_D` is positive on `X·X†`, and its null cone

`wtrace` (`MarkovTraceInstance`) is the Markov trace on `H_{n+1}(q)` at convention D,
`z_D = q³/(q²+1)`. The untwisted form `wtrace(X·X)` is **not** positive for `n + 1 ≥ 3`
(`t-beta-markov-frobenius-collapse-general.lean`, bean `qou-baov`). This file proves that the twisted
form is, and identifies where it vanishes:

  `0 ≤ wtrace(X · X†)`   for every `X`, whenever `1 < q`,
  `wtrace(Y · Y†) = 0`   iff `ρ_ν(Y) = 0` for every shape `ν` with at most two rows,

where `†` is the anti-involution of `H_{n+1}(q)` fixing every generator `σᵢ`. It also proves
`wtrace(X†) = wtrace(X)`, and bundles the three with the T_β collapse
(`t_beta_collapse_conventionD`, `prop:t-beta-markov-frobenius-collapse-convention-d`, bean
`qou-ifuw`).

## The argument

* **`†` exists** (`Hecke.dag`): the relations are palindromic (quadratic, braid) or symmetric
  (far commutation), so `σᵢ ↦ op σᵢ` lifts to an algebra map into the opposite algebra.
* **Each seminormal block is self-adjoint for a positive diagonal form.** Young's seminormal
  matrices are not symmetric: the two off-diagonal entries of a size-2 orbit are `1` and
  `1 + a(d)a(-d)`. Put `D_T = ∏_{a<b} g(c_T(b) − c_T(a))` over pairs of entries of `T`, with
  `g(d) = 1 + a(d)a(−d)` for `d ≤ −2` and `g(d) = 1` otherwise (`pairW`). The swap `s_k`
  permutes the pairs and reverses only `(k, k+1)`, which gives
  `D_{s_k T}·ρ(σ_k)_{s_k T, T} = ρ(σ_k)_{T, s_k T}·D_T` (`pairW_mul_genMat`), i.e.
  `D·ρ(σ_k) = ρ(σ_k)ᵀ·D`. Multiplicativity then gives `D·ρ(X†) = ρ(X)ᵀ·D` for all `X`
  (`diag_mul_repOf_dag`).
* **Positivity of `D`** for `q > 1` (`offDiag_pos_of_isUnit`): with `x = q^{-d}`, the two poles
  multiply to `-(x - x⁻¹)²`, so `(x - x⁻¹)²·(1 + a(d)a(−d)) = (x - x⁻¹)² − (q − q⁻¹)² > 0`.
* **Positivity and null cone of one block.** `tr(ρ(X)ρ(X†)) = Σ_{T,T'} ρ(X)_{T T'}² · D_T / D_{T'}`:
  a sum of non-negative terms, zero only when every entry of `ρ(X)` is
  (`trace_repOf_mul_dag_eq_zero_iff`). A non-negatively weighted sum of blocks therefore vanishes
  exactly when `ρ_ν(X) = 0` on every block of positive weight
  (`weighted_trace_repOf_mul_dag_eq_zero_iff`).
* **The weights at `z_D`** are positive on shapes with at most two rows
  (`ocneanuWeight_conventionD_pos_of_two_rows`) and zero on the rest
  (`ocneanuWeight_conventionD_eq_zero_of_three_rows`), which gives the positivity
  (`wtrace_mul_dag_nonneg`) and the null cone (`wtrace_mul_dag_eq_zero_iff`).

## Non-degeneracy fails

The weights vanish on every shape with three rows, so for `n + 1 ≥ 3` the form `wtrace(X·X†)` has a
nonzero radical (`OcneanuTraceNotFaithful.exists_nonzero_wtrace_orthogonal` at `n + 1 = 3`): the
three-row Wedderburn blocks. The minimiser of the T_β collapse is `S·1` up to that radical, and no
better (`t_beta_collapse_conventionD`).

## Base ring (§7c)

§2–§4 are over a commutative ring: the form `D` and the intertwining over `[CommRing K]`, the
positivity and the block null cone over `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]` for
`seminormalRepOf` with `q·qi = 1`, `1 < q` and the poles `1 − q^m` units (`GenericUnits`). Only §5
is over an ordered field, because `seminormalRep` and `wtrace` are defined over a field; there every
statement is the specialisation `qi = q⁻¹`. No `ℝ`, no `field_simp`.
-/

namespace QOU.SchurWeyl

open QOU.Mathlib (StandardYoungTableau)
open TableauCells Seminormal

/-! ## 1. The anti-involution `†` fixing each generator -/

namespace Hecke

variable (K : Type*) [CommRing K] (q qi : K) (n : ℕ)

/-- `σᵢ ↦ op σᵢ`, an algebra map into the opposite algebra. -/
noncomputable def dagOp : Hecke K q qi n →ₐ[K] (Hecke K q qi n)ᵐᵒᵖ :=
  lift K q qi n (fun i => MulOpposite.op (σ K q qi n i))
    (fun i => by
      apply MulOpposite.unop_injective
      simp only [MulOpposite.unop_mul, MulOpposite.unop_op, MulOpposite.unop_add,
        MulOpposite.unop_smul, MulOpposite.unop_one]
      exact σ_quadratic K q qi n i)
    (fun i hi => by
      apply MulOpposite.unop_injective
      simp only [MulOpposite.unop_mul, MulOpposite.unop_op]
      have h := σ_braid K q qi n i hi
      simpa only [mul_assoc] using h)
    (fun i j hij => by
      apply MulOpposite.unop_injective
      simp only [MulOpposite.unop_mul, MulOpposite.unop_op]
      exact (σ_commute K q qi n i j hij).symm)

/-- **The anti-involution `†`** of `H_n(q)` with `σᵢ† = σᵢ`, as a `K`-linear map. -/
noncomputable def dag : Hecke K q qi n →ₗ[K] Hecke K q qi n :=
  (MulOpposite.opLinearEquiv K).symm.toLinearMap ∘ₗ (dagOp K q qi n).toLinearMap

theorem dag_apply (x : Hecke K q qi n) : dag K q qi n x = MulOpposite.unop (dagOp K q qi n x) :=
  rfl

@[simp] theorem dag_one : dag K q qi n 1 = 1 := by
  simp [dag_apply]

theorem dag_mul (x y : Hecke K q qi n) : dag K q qi n (x * y) = dag K q qi n y * dag K q qi n x := by
  simp [dag_apply]

@[simp] theorem dag_σ (i : Fin n) : dag K q qi n (σ K q qi n i) = σ K q qi n i := by
  simp [dag_apply, dagOp]

@[simp] theorem dag_algebraMap (r : K) :
    dag K q qi n (algebraMap K (Hecke K q qi n) r) = algebraMap K (Hecke K q qi n) r := by
  simp [dag_apply]

end Hecke

namespace SeminormalRep

/-! ## 2. The diagonal form `D` (over a commutative ring) -/

section Form

variable {K : Type*} [CommRing K] (q : K) {μ : YoungDiagram}

/-- The content of the cell holding entry `m`. -/
noncomputable def cnt (T : StandardYoungTableau μ) (m : ℕ) : ℤ :=
  QOU.SchurWeyl.cellContent (cellOf T m)

/-- The pair factor: `1 + a(d)a(-d)` for `d ≤ −2`, and `1` otherwise. -/
noncomputable def gfac (d : ℤ) : K := if d ≤ -2 then offDiag q d else 1

/-- The factor of the pair `p = (a, b)` of entries. -/
noncomputable def pairFac (T : StandardYoungTableau μ) (p : ℕ × ℕ) : K :=
  if p.1 < p.2 then gfac q (cnt T p.2 - cnt T p.1) else 1

/-- **The diagonal weight `D_T`**: the product of the pair factors over all pairs of entries. -/
noncomputable def pairW (T : StandardYoungTableau μ) : K :=
  ∏ p ∈ Finset.Icc 1 μ.cells.card ×ˢ Finset.Icc 1 μ.cells.card, pairFac q T p

theorem axialDist_eq_cnt (T : StandardYoungTableau μ) (k : ℕ) :
    axialDist T k = cnt T (k + 1) - cnt T k := rfl

/-- The swap moves the cell of `m` to the cell of `swapVal k m`. -/
theorem cellOf_swapTableau (T : StandardYoungTableau μ) {k : ℕ} (hk : 1 ≤ k)
    (hkn : k + 1 ≤ μ.cells.card) (hadm : SwapAdmissible T k) {m : ℕ}
    (hm : m ∈ Set.Icc 1 μ.cells.card) :
    cellOf (swapTableau T k hk hkn hadm) m = cellOf T (swapVal k m) := by
  by_cases h0 : m = k
  · subst h0
    rw [cellOf_swapTableau_self]
    simp [swapVal]
  · by_cases h1 : m = k + 1
    · subst h1
      rw [cellOf_swapTableau_succ]
      simp [swapVal]
    · rw [cellOf_swapTableau_of_ne T hk hkn hadm hm h0 h1, swapVal_of_ne k m h0 h1]

/-- Away from the pair `{k, k+1}`, `swapVal k` preserves the order. -/
theorem swapVal_lt_iff {k a b : ℕ} (h : ¬(a = k ∧ b = k + 1)) (h' : ¬(a = k + 1 ∧ b = k)) :
    swapVal k a < swapVal k b ↔ a < b := by
  unfold swapVal
  split_ifs <;> omega

/-- **The swap changes `D` only through the pair `(k, k+1)`.** -/
theorem pairW_swapTableau (T : StandardYoungTableau μ) {k : ℕ} (hk : 1 ≤ k)
    (hkn : k + 1 ≤ μ.cells.card) (hadm : SwapAdmissible T k) :
    pairW q (swapTableau T k hk hkn hadm) * gfac q (axialDist T k)
      = pairW q T * gfac q (-axialDist T k) := by
  classical
  set S := Finset.Icc 1 μ.cells.card ×ˢ Finset.Icc 1 μ.cells.card with hS
  set T' := swapTableau T k hk hkn hadm
  set sw : ℕ × ℕ → ℕ × ℕ := fun p => (swapVal k p.1, swapVal k p.2) with hsw
  have hIcc : ∀ m, m ∈ Finset.Icc 1 μ.cells.card → swapVal k m ∈ Finset.Icc 1 μ.cells.card := by
    intro m hm
    simp only [Finset.mem_Icc] at hm ⊢
    unfold swapVal
    split_ifs <;> omega
  have hswS : ∀ p ∈ S, sw p ∈ S := by
    intro p hp
    rw [hS, Finset.mem_product] at hp ⊢
    exact ⟨hIcc _ hp.1, hIcc _ hp.2⟩
  -- reindex the product for `T'` by `sw`
  have hre : pairW q T' = ∏ p ∈ S, pairFac q T' (sw p) := by
    unfold pairW
    refine (Finset.prod_nbij' sw sw hswS hswS (fun p _ => ?_) (fun p _ => ?_) (fun p _ => rfl)).symm
    · simp [hsw, swapVal_involutive]
    · simp [hsw, swapVal_involutive]
  -- `pairFac T' (sw p)` in terms of `T`
  have hcnt : ∀ m ∈ Finset.Icc 1 μ.cells.card, cnt T' (swapVal k m) = cnt T m := by
    intro m hm
    have hm' : swapVal k m ∈ Set.Icc 1 μ.cells.card := by
      have := hIcc m hm
      simpa [Finset.mem_Icc, Set.mem_Icc] using this
    unfold cnt
    rw [cellOf_swapTableau T hk hkn hadm hm', swapVal_involutive]
  set d := axialDist T k with hd
  have hk0 : k ∈ Finset.Icc 1 μ.cells.card := by simp [Finset.mem_Icc]; omega
  have hk1 : k + 1 ∈ Finset.Icc 1 μ.cells.card := by simp [Finset.mem_Icc]; omega
  have hkS : (k, k + 1) ∈ S := by rw [hS, Finset.mem_product]; exact ⟨hk0, hk1⟩
  have hkS' : (k + 1, k) ∈ S := by rw [hS, Finset.mem_product]; exact ⟨hk1, hk0⟩
  have hpt : ∀ p ∈ S,
      pairFac q T' (sw p) * (if p = (k, k + 1) then gfac q d else 1)
        = pairFac q T p * (if p = (k + 1, k) then gfac q (-d) else 1) := by
    intro p hp
    rw [hS, Finset.mem_product] at hp
    obtain ⟨a, b⟩ := p
    simp only at hp
    unfold pairFac
    simp only [hsw, hcnt a hp.1, hcnt b hp.2]
    have e1 : swapVal k k = k + 1 := by simp [swapVal]
    have e2 : swapVal k (k + 1) = k := by simp [swapVal]
    by_cases h1 : a = k ∧ b = k + 1
    · obtain ⟨ha, hb⟩ := h1
      rw [ha, hb, e1, e2, if_neg (by omega), if_pos rfl, if_pos (by omega),
        if_neg (by simp), hd, axialDist_eq_cnt]
      ring
    · by_cases h2 : a = k + 1 ∧ b = k
      · obtain ⟨ha, hb⟩ := h2
        rw [ha, hb, e1, e2, if_pos (by omega : k < k + 1), if_neg (by simp), if_neg (by omega),
          if_pos rfl, hd, axialDist_eq_cnt, neg_sub]
        ring
      · have hne1 : (a, b) ≠ (k, k + 1) := fun h => h1 (by simpa using h)
        have hne2 : (a, b) ≠ (k + 1, k) := fun h => h2 (by simpa using h)
        rw [if_neg hne1, if_neg hne2]
        have hlt := swapVal_lt_iff (k := k) (a := a) (b := b) h1 h2
        simp only [hlt]
  have hprod := Finset.prod_congr rfl hpt
  rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib, Finset.prod_ite_eq' S (k, k + 1),
    Finset.prod_ite_eq' S (k + 1, k), if_pos hkS, if_pos hkS'] at hprod
  rw [hre]
  unfold pairW
  exact hprod

/-- The swapped tableau has the opposite axial distance. -/
theorem axialDist_swapTableau (T : StandardYoungTableau μ) {k : ℕ} (hk : 1 ≤ k)
    (hkn : k + 1 ≤ μ.cells.card) (hadm : SwapAdmissible T k) :
    axialDist (swapTableau T k hk hkn hadm) k = -axialDist T k := by
  unfold axialDist
  rw [cellOf_swapTableau_self, cellOf_swapTableau_succ]
  simp only [QOU.SchurWeyl.axialDistance]
  ring

/-- **`D` is self-adjoint for each generator**, entrywise:
`D_{T'}·ρ(σ_k)_{T' T} = ρ(σ_k)_{T T'}·D_T`. -/
theorem pairW_mul_genMat (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    (T' T : StandardYoungTableau μ) :
    pairW q T' * genMat q k hk hkn T' T = genMat q k hk hkn T T' * pairW q T := by
  classical
  have hkI : k ∈ Set.Icc 1 μ.cells.card := ⟨hk, by omega⟩
  have hk1I : k + 1 ∈ Set.Icc 1 μ.cells.card := ⟨by omega, hkn⟩
  by_cases heq : T' = T
  · subst heq; ring
  by_cases hadm : SwapAdmissible T k
  · by_cases hT' : T' = swapTableau T k hk hkn hadm
    · -- the orbit pair
      have hadm' : SwapAdmissible T' k := hT' ▸ swapAdmissible_swapTableau T hk hkn hadm
      have hTT : T = swapTableau T' k hk hkn hadm' := by
        subst hT'; exact (swapTableau_involutive T hk hkn hadm).symm
      have hne' : swapTableau T' k hk hkn hadm' ≠ T' := by rw [← hTT]; exact Ne.symm heq
      have e1 : genMat q k hk hkn T' T = offDiag q (axialDist T k) := by
        rw [hT']; exact genMat_swap q k hk hkn hadm (by rw [← hT']; exact heq)
      have e2 : genMat q k hk hkn T T' = offDiag q (-axialDist T k) := by
        conv_lhs => rw [hTT]
        rw [genMat_swap q k hk hkn hadm' hne', hT', axialDist_swapTableau]
      rw [e1, e2]
      have key := pairW_swapTableau q T hk hkn hadm
      rw [← hT'] at key
      have hbd := two_le_natAbs_axialDist T hkI hk1I hadm
      rcases le_or_gt (axialDist T k) (-2) with hneg | hpos
      · have g1 : gfac q (axialDist T k) = offDiag q (axialDist T k) := if_pos hneg
        have g2 : gfac q (-axialDist T k) = 1 := if_neg (by omega)
        have o2 : offDiag q (-axialDist T k) = 1 := offDiag_of_not_neg q (by omega)
        rw [g1, g2, mul_one] at key
        rw [o2, key, one_mul]
      · have hpos' : 2 ≤ axialDist T k := by omega
        have g1 : gfac q (axialDist T k) = 1 := if_neg (by omega)
        have g2 : gfac q (-axialDist T k) = offDiag q (-axialDist T k) := if_pos (by omega)
        have o1 : offDiag q (axialDist T k) = 1 := offDiag_of_not_neg q (by omega)
        rw [g1, g2, mul_one] at key
        rw [o1, mul_one, key, mul_comm]
    · -- not the partner: both entries vanish
      have e1 : genMat q k hk hkn T' T = 0 := genMat_apply_of_ne q k hk hkn heq hadm hT'
      have e2 : genMat q k hk hkn T T' = 0 := by
        by_cases hadm' : SwapAdmissible T' k
        · refine genMat_apply_of_ne q k hk hkn (Ne.symm heq) hadm' ?_
          intro hTT
          apply hT'
          have := swapTableau_involutive T' hk hkn hadm'
          rw [← this]
          congr 1
          exact hTT.symm
        · exact genMat_of_not_admissible q k hk hkn (Ne.symm heq) hadm'
      rw [e1, e2]; ring
  · have e1 : genMat q k hk hkn T' T = 0 := genMat_of_not_admissible q k hk hkn heq hadm
    have e2 : genMat q k hk hkn T T' = 0 := by
      by_cases hadm' : SwapAdmissible T' k
      · refine genMat_apply_of_ne q k hk hkn (Ne.symm heq) hadm' ?_
        intro hTT
        exact hadm (hTT ▸ swapAdmissible_swapTableau T' hk hkn hadm')
      · exact genMat_of_not_admissible q k hk hkn (Ne.symm heq) hadm'
    rw [e1, e2]; ring

end Form

/-! ## 3. Positivity of `D` for `q > 1` (over an ordered commutative ring) -/

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (q : K)
  {μ : YoungDiagram}

/-- `1 + a(d)·a(−d) > 0` for `d ≤ −2` and `q > 1`, over an ordered commutative ring in which `q`
and the poles `1 - q^m` are units. With `x = q^{-d}` and `x⁻¹ = q^{d}`, the product of the two
poles is `(1 - x²)(1 - x⁻²) = -(x - x⁻¹)²`, so `(x - x⁻¹)²·(1 + a(d)a(-d)) = (x - x⁻¹)² - (q - q⁻¹)²`,
which is positive because `x - x⁻¹ > q - q⁻¹ > 0`. -/
theorem offDiag_pos_of_isUnit (hq : 1 < q) (hqu : IsUnit q) (hq2 : GenericParameter.GenericUnits q)
    {d : ℤ} (hd : d ≤ -2) : 0 < offDiag q d := by
  obtain ⟨e, rfl⟩ : ∃ e : ℕ, d = -(e : ℤ) := ⟨(-d).toNat, by omega⟩
  have he : 2 ≤ e := by omega
  have h1 : (-2 : ℤ) * -(e : ℤ) = ((2 * e : ℕ) : ℤ) := by push_cast; ring
  have h2 : (-2 : ℤ) * -(-(e : ℤ)) = -((2 * e : ℕ) : ℤ) := by push_cast; ring
  have hU1 := hq2.isUnit (m := ((2 * e : ℕ) : ℤ)) (by omega)
  have hU2 := hq2.isUnit (m := -((2 * e : ℕ) : ℤ)) (by omega)
  rw [GenericParameter.rzpow_natCast] at hU1
  rw [GenericParameter.rzpow_neg_natCast] at hU2
  rw [offDiag, if_pos (by omega), Seminormal.seminormalParam, Seminormal.seminormalParam, h1, h2,
    GenericParameter.rzpow_natCast, GenericParameter.rzpow_neg_natCast]
  have hu1 := Ring.mul_inverse_cancel _ hU1
  have hu2 := Ring.mul_inverse_cancel _ hU2
  have hqi : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hqu
  generalize Ring.inverse (1 - q ^ (2 * e)) = u at hu1 ⊢
  generalize Ring.inverse (1 - Ring.inverse q ^ (2 * e)) = v at hu2 ⊢
  generalize Ring.inverse q = qi at hqi hu2 ⊢
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := by
    by_contra h
    push_neg at h
    nlinarith
  have hqi1 : qi < 1 := by nlinarith
  have hxxi : q ^ e * qi ^ e = 1 := by rw [← mul_pow, hqi, one_pow]
  have hx : q < q ^ e := by
    calc q < q ^ 2 := by nlinarith
      _ ≤ q ^ e := pow_le_pow_right₀ hq.le he
  have hxi : qi ^ e < qi := by
    calc qi ^ e ≤ qi ^ 2 := pow_le_pow_of_le_one hqi0.le hqi1.le he
      _ < qi := by nlinarith
  have hpow1 : q ^ (2 * e) = (q ^ e) ^ 2 := by ring
  have hpow2 : qi ^ (2 * e) = (qi ^ e) ^ 2 := by ring
  rw [hpow1] at hu1
  rw [hpow2] at hu2
  generalize q ^ e = x at hxxi hx hu1
  generalize qi ^ e = xi at hxxi hxi hu2
  -- the product of the two poles is `-(x - xi)²`
  have hPuv : (x - xi) ^ 2 * (u * v) = -1 := by
    linear_combination (-(1 - xi ^ 2) * v) * hu1 - hu2 + ((x * xi - 1) * u * v) * hxxi
  have key : (x - xi) ^ 2 * (1 + (q - qi) * u * ((q - qi) * v)) = (x - xi) ^ 2 - (q - qi) ^ 2 := by
    linear_combination (q - qi) ^ 2 * hPuv
  have hc : 0 < q - qi := by linarith
  have hgap : (q - qi) ^ 2 < (x - xi) ^ 2 := by nlinarith
  have hP : 0 < (x - xi) ^ 2 := by nlinarith
  have hprod : 0 < (x - xi) ^ 2 * (1 + (q - qi) * u * ((q - qi) * v)) := by rw [key]; linarith
  exact pos_of_mul_pos_right hprod hP.le

theorem gfac_pos_of_isUnit (hq : 1 < q) (hqu : IsUnit q) (hq2 : GenericParameter.GenericUnits q)
    (d : ℤ) : 0 < gfac q d := by
  unfold gfac
  split_ifs with h
  · exact offDiag_pos_of_isUnit q hq hqu hq2 h
  · exact one_pos

/-- **`D_T > 0`** for `q > 1`, over an ordered commutative ring with `q` and the poles units. -/
theorem pairW_pos_of_isUnit (hq : 1 < q) (hqu : IsUnit q) (hq2 : GenericParameter.GenericUnits q)
    (T : StandardYoungTableau μ) : 0 < pairW q T := by
  unfold pairW
  refine Finset.prod_pos fun p _ => ?_
  unfold pairFac
  split_ifs
  · exact gfac_pos_of_isUnit q hq hqu hq2 _
  · exact one_pos

end Order

/-! ## 4. The intertwining `D·ρ(X†) = ρ(X)ᵀ·D`, positivity and the null cone of one block
(over an ordered commutative ring) -/

section Rep

variable {K : Type*} [CommRing K] (q qi : K) {μ : YoungDiagram}

open Matrix

theorem diag_mul_genMat (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card) :
    diagonal (pairW q) * genMat q k hk hkn = (genMat q k hk hkn)ᵀ * diagonal (pairW q) := by
  ext T' T
  rw [diagonal_mul, mul_diagonal, transpose_apply]
  exact pairW_mul_genMat q k hk hkn T' T

variable (hqi : q * qi = 1) (hq2 : GenericParameter.GenericUnits q) (n : ℕ)
  (hN : μ.cells.card = n + 1)

/-- **`D·ρ(X†) = ρ(X)ᵀ·D`** for every `X ∈ H_{n+1}(q)`, over a commutative ring. -/
theorem diag_mul_repOf_dag (x : Hecke K q qi n) :
    diagonal (pairW q) * seminormalRepOf q qi hqi hq2 n hN (Hecke.dag K q qi n x)
      = (seminormalRepOf q qi hqi hq2 n hN x)ᵀ * diagonal (pairW (μ := μ) q) := by
  obtain ⟨y, rfl⟩ := RingQuot.mkAlgHom_surjective K (HeckeRel K q qi n) x
  induction y using FreeAlgebra.induction with
  | grade0 r =>
      have h : RingQuot.mkAlgHom K (HeckeRel K q qi n) (algebraMap K _ r)
          = algebraMap K (Hecke K q qi n) r := AlgHom.commutes _ r
      rw [h, Hecke.dag_algebraMap, AlgHom.commutes, Algebra.algebraMap_eq_smul_one,
        Matrix.mul_smul, Matrix.mul_one, transpose_smul, transpose_one, Matrix.smul_mul,
        Matrix.one_mul]
  | grade1 i =>
      have h : RingQuot.mkAlgHom K (HeckeRel K q qi n) (FreeAlgebra.ι K i)
          = Hecke.σ K q qi n i := rfl
      rw [h, Hecke.dag_σ, seminormalRepOf_σ]
      exact diag_mul_genMat q _ _ _
  | mul a b ha hb =>
      rw [map_mul, Hecke.dag_mul, map_mul, ← Matrix.mul_assoc, hb, Matrix.mul_assoc, ha,
        ← Matrix.mul_assoc, ← transpose_mul, ← map_mul, ← map_mul,
        map_mul (RingQuot.mkAlgHom K (HeckeRel K q qi n))]
  | add a b ha hb =>
      rw [map_add, map_add, map_add, Matrix.mul_add, ha, hb, map_add, transpose_add,
        Matrix.add_mul]

/-- Entrywise form: `D_{T'}·ρ(X†)_{T' T} = ρ(X)_{T T'}·D_T`. -/
theorem pairW_mul_repOf_dag_apply (x : Hecke K q qi n) (T' T : StandardYoungTableau μ) :
    pairW q T' * seminormalRepOf q qi hqi hq2 n hN (Hecke.dag K q qi n x) T' T
      = seminormalRepOf q qi hqi hq2 n hN x T T' * pairW q T := by
  have h := congrFun (congrFun (diag_mul_repOf_dag q qi hqi hq2 n hN x) T') T
  rwa [diagonal_mul, mul_diagonal, transpose_apply] at h

/-- `tr(ρ(X)·ρ(Y)) = Σ_{T,T'} ρ(X)_{T T'}·ρ(Y)_{T' T}`, by definition of the trace and the product. -/
theorem trace_repOf_mul_eq_sum (x y : Hecke K q qi n) :
    (seminormalRepOf q qi hqi hq2 n hN x * seminormalRepOf q qi hqi hq2 n hN y).trace
      = ∑ T, ∑ T', seminormalRepOf q qi hqi hq2 n hN x T T'
          * seminormalRepOf q qi hqi hq2 n hN y T' T := rfl

section Ordered

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- `tr ρ(X†) = tr ρ(X)`, over an ordered commutative ring with `q > 1`. -/
theorem trace_repOf_dag (hq : 1 < q) (x : Hecke K q qi n) :
    (seminormalRepOf q qi hqi hq2 n hN (Hecke.dag K q qi n x)).trace
      = (seminormalRepOf q qi hqi hq2 n hN x).trace := by
  unfold Matrix.trace
  refine Finset.sum_congr rfl fun T _ => ?_
  have h := pairW_mul_repOf_dag_apply q qi hqi hq2 n hN x T T
  have hp := (pairW_pos_of_isUnit q hq (IsUnit.of_mul_eq_one (a := q) qi hqi) hq2 T).ne'
  simp only [Matrix.diag_apply]
  rw [mul_comm (seminormalRepOf q qi hqi hq2 n hN x T T)] at h
  exact mul_left_cancel₀ hp h

/-- Each term `ρ(X)_{T T'}·ρ(X†)_{T' T}` of `tr(ρ(X)ρ(X†))` is `≥ 0`: it is
`ρ(X)_{T T'}²·D_T/D_{T'}`. -/
theorem repOf_mul_dag_term_nonneg (hq : 1 < q) (x : Hecke K q qi n)
    (T T' : StandardYoungTableau μ) :
    0 ≤ seminormalRepOf q qi hqi hq2 n hN x T T'
      * seminormalRepOf q qi hqi hq2 n hN (Hecke.dag K q qi n x) T' T := by
  have hu := IsUnit.of_mul_eq_one (a := q) qi hqi
  have h := pairW_mul_repOf_dag_apply q qi hqi hq2 n hN x T' T
  have hp' := pairW_pos_of_isUnit q hq hu hq2 T'
  have hp := pairW_pos_of_isUnit q hq hu hq2 T
  set A := seminormalRepOf q qi hqi hq2 n hN x T T'
  set B := seminormalRepOf q qi hqi hq2 n hN (Hecke.dag K q qi n x) T' T
  have : 0 ≤ A * B * pairW q T' := by
    rw [mul_assoc, mul_comm B, h, ← mul_assoc]
    exact mul_nonneg (mul_self_nonneg A) hp.le
  exact (mul_nonneg_iff_of_pos_right hp').mp this

/-- `0 ≤ tr(ρ(X)·ρ(X†))`, over an ordered commutative ring with `q > 1`. -/
theorem trace_repOf_mul_dag_nonneg (hq : 1 < q) (x : Hecke K q qi n) :
    0 ≤ (seminormalRepOf q qi hqi hq2 n hN x
      * seminormalRepOf q qi hqi hq2 n hN (Hecke.dag K q qi n x)).trace := by
  rw [trace_repOf_mul_eq_sum]
  refine Finset.sum_nonneg fun T _ => ?_
  exact Finset.sum_nonneg fun T' _ => repOf_mul_dag_term_nonneg q qi hqi hq2 n hN hq x T T'

/-- **The null cone of one block.** `tr(ρ(Y)·ρ(Y†)) = 0` exactly when `ρ(Y) = 0`: the trace is
`Σ_{T,T'} ρ(Y)_{T T'}²·D_T/D_{T'}` with every `D_T > 0`. Over an ordered commutative ring with
`q > 1`. -/
theorem trace_repOf_mul_dag_eq_zero_iff (hq : 1 < q) (x : Hecke K q qi n) :
    (seminormalRepOf q qi hqi hq2 n hN x
        * seminormalRepOf q qi hqi hq2 n hN (Hecke.dag K q qi n x)).trace = 0
      ↔ seminormalRepOf q qi hqi hq2 n hN x = 0 := by
  have hu := IsUnit.of_mul_eq_one (a := q) qi hqi
  set A := seminormalRepOf q qi hqi hq2 n hN x
  set B := seminormalRepOf q qi hqi hq2 n hN (Hecke.dag K q qi n x)
  have hnn : ∀ T T' : StandardYoungTableau μ, 0 ≤ A T T' * B T' T :=
    repOf_mul_dag_term_nonneg q qi hqi hq2 n hN hq x
  constructor
  · intro h0
    rw [trace_repOf_mul_eq_sum] at h0
    have hrow := (Finset.sum_eq_zero_iff_of_nonneg fun T _ =>
      Finset.sum_nonneg fun T' _ => hnn T T').mp h0
    funext T T'
    have hTT := (Finset.sum_eq_zero_iff_of_nonneg fun T' _ => hnn T T').mp
      (hrow T (Finset.mem_univ T)) T' (Finset.mem_univ T')
    -- `A_{T T'}·B_{T' T}·D_{T'} = A_{T T'}²·D_T`
    have hsq : A T T' * A T T' * pairW q T = 0 := by
      have h := pairW_mul_repOf_dag_apply q qi hqi hq2 n hN x T' T
      calc A T T' * A T T' * pairW q T = A T T' * B T' T * pairW q T' := by
            rw [mul_assoc (A T T') (B T' T), mul_comm (B T' T), h, ← mul_assoc]
        _ = 0 := by rw [hTT, zero_mul]
    have hA : A T T' * A T T' = 0 :=
      (mul_eq_zero.mp hsq).resolve_right (pairW_pos_of_isUnit q hq hu hq2 T).ne'
    exact mul_self_eq_zero.mp hA
  · intro h0
    have h0' : seminormalRepOf q qi hqi hq2 n hN x = 0 := h0
    rw [trace_repOf_mul_eq_sum, h0']
    simp

/-- **The null cone of a non-negatively weighted sum of blocks.** For weights `y_ν ≥ 0` on any
finite family of shapes `ν ⊢ n+1`, `Σ_ν y_ν·tr(ρ_ν(Y)ρ_ν(Y†)) = 0` iff `ρ_ν(Y) = 0` on every block
of positive weight. Over an ordered commutative ring with `q > 1`. -/
theorem weighted_trace_repOf_mul_dag_eq_zero_iff (hq : 1 < q)
    (y : {ν : YoungDiagram // ν.cells.card = n + 1} → K) (hy : ∀ ν, 0 ≤ y ν)
    (x : Hecke K q qi n) :
    ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
        y ν * (seminormalRepOf q qi hqi hq2 n ν.2 x
          * seminormalRepOf q qi hqi hq2 n ν.2 (Hecke.dag K q qi n x)).trace = 0
      ↔ ∀ ν, 0 < y ν → seminormalRepOf q qi hqi hq2 n ν.2 x = 0 := by
  have hnn : ∀ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
      0 ≤ y ν * (seminormalRepOf q qi hqi hq2 n ν.2 x
          * seminormalRepOf q qi hqi hq2 n ν.2 (Hecke.dag K q qi n x)).trace := fun ν =>
    mul_nonneg (hy ν) (trace_repOf_mul_dag_nonneg q qi hqi hq2 n ν.2 hq x)
  rw [Finset.sum_eq_zero_iff_of_nonneg fun ν _ => hnn ν]
  constructor
  · intro h ν hν
    have h1 := h ν (Finset.mem_univ ν)
    exact (trace_repOf_mul_dag_eq_zero_iff q qi hqi hq2 n ν.2 hq x).mp
      ((mul_eq_zero.mp h1).resolve_left hν.ne')
  · intro h ν _
    rcases (hy ν).lt_or_eq with hpos | hzero
    · rw [(trace_repOf_mul_dag_eq_zero_iff q qi hqi hq2 n ν.2 hq x).mpr (h ν hpos), mul_zero]
    · rw [← hzero, zero_mul]

end Ordered

end Rep

/-! ## 5. Over an ordered field: the seminormal representation and the Markov trace at `z_D`

The field enters only through `wtrace` and `seminormalRep` (`MarkovTraceInstance`), which are
stated over a field; every statement here is the specialisation `qi = q⁻¹` of §3–§4. -/

section Field

variable {K : Type*} [Field K]

section FieldOrder

variable [LinearOrder K] [IsStrictOrderedRing K] (q : K) {μ : YoungDiagram}

/-- `q > 1` is not a root of unity. -/
theorem notRootOfUnity_of_one_lt (hq : 1 < q) : GenericParameter.NotRootOfUnity q :=
  fun _m hm => (one_lt_pow₀ hq hm.ne').ne'

theorem genericUnits_of_one_lt (hq : 1 < q) : GenericParameter.GenericUnits q :=
  GenericParameter.notRootOfUnity_iff_genericUnits.mp (notRootOfUnity_of_one_lt q hq)

theorem isUnit_of_one_lt (hq : 1 < q) : IsUnit q :=
  IsUnit.mk0 q (by intro h; rw [h] at hq; exact absurd hq (by norm_num))

/-- `1 + a(d)·a(−d) > 0` for `d ≤ −2` and `q > 1`. -/
theorem offDiag_pos (hq : 1 < q) {d : ℤ} (hd : d ≤ -2) : 0 < offDiag q d :=
  offDiag_pos_of_isUnit q hq (isUnit_of_one_lt q hq) (genericUnits_of_one_lt q hq) hd

theorem gfac_pos (hq : 1 < q) (d : ℤ) : 0 < gfac q d :=
  gfac_pos_of_isUnit q hq (isUnit_of_one_lt q hq) (genericUnits_of_one_lt q hq) d

theorem pairW_pos (hq : 1 < q) (T : StandardYoungTableau μ) : 0 < pairW q T :=
  pairW_pos_of_isUnit q hq (isUnit_of_one_lt q hq) (genericUnits_of_one_lt q hq) T

/-- Every Ocneanu weight at `z_D` is `≥ 0` for `q > 1`: positive with at most two rows, zero
otherwise. -/
theorem ocneanuWeight_conventionD_nonneg (hq : 1 < q) (ν : YoungDiagram) :
    0 ≤ ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) ν := by
  rcases Nat.eq_zero_or_pos (ν.rowLen 2) with h | h
  · have hpos := ocneanuWeight_conventionD_pos_of_two_rows q (by linarith) (ne_of_gt hq) ν h
      (by positivity : (q ^ 2 + 1 : K) ≠ 0).isUnit
      (fun c hc => (sub_ne_zero.mpr
        (ne_of_gt (one_lt_pow₀ hq (by have := hookLength_pos hc; omega)))).isUnit)
    simpa only [Ring.inverse_eq_inv', ← div_eq_mul_inv] using hpos.le
  · rw [ocneanuWeight_conventionD_eq_zero_of_three_rows q (by positivity) ν h]

end FieldOrder

section FieldRep

variable (q : K) {μ : YoungDiagram}

open Matrix

variable (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)
  (hN : μ.cells.card = n + 1)

/-- **`D·ρ(X†) = ρ(X)ᵀ·D`** for every `X ∈ H_{n+1}(q)` (`seminormalRep`, over a field). -/
theorem diag_mul_rep_dag (x : Hecke K q q⁻¹ n) :
    diagonal (pairW q) * seminormalRep q hq0 hq2 n hN (Hecke.dag K q q⁻¹ n x)
      = (seminormalRep q hq0 hq2 n hN x)ᵀ * diagonal (pairW (μ := μ) q) :=
  diag_mul_repOf_dag q q⁻¹ _ _ n hN x

/-- Entrywise form: `D_{T'}·ρ(X†)_{T' T} = ρ(X)_{T T'}·D_T`. -/
theorem pairW_mul_rep_dag_apply (x : Hecke K q q⁻¹ n) (T' T : StandardYoungTableau μ) :
    pairW q T' * seminormalRep q hq0 hq2 n hN (Hecke.dag K q q⁻¹ n x) T' T
      = seminormalRep q hq0 hq2 n hN x T T' * pairW q T :=
  pairW_mul_repOf_dag_apply q q⁻¹ _ _ n hN x T' T

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- `tr ρ(X†) = tr ρ(X)`. -/
theorem trace_rep_dag (hq : 1 < q) (x : Hecke K q q⁻¹ n) :
    (seminormalRep q hq0 hq2 n hN (Hecke.dag K q q⁻¹ n x)).trace
      = (seminormalRep q hq0 hq2 n hN x).trace :=
  trace_repOf_dag q q⁻¹ _ _ n hN hq x

/-- `0 ≤ tr(ρ(X)·ρ(X†))`. -/
theorem trace_rep_mul_dag_nonneg (hq : 1 < q) (x : Hecke K q q⁻¹ n) :
    0 ≤ (seminormalRep q hq0 hq2 n hN x
      * seminormalRep q hq0 hq2 n hN (Hecke.dag K q q⁻¹ n x)).trace :=
  trace_repOf_mul_dag_nonneg q q⁻¹ _ _ n hN hq x

/-- **One block of the null cone.** `tr(ρ(Y)ρ(Y†)) = 0` exactly when `ρ(Y) = 0`. -/
theorem trace_rep_mul_dag_eq_zero_iff (hq : 1 < q) (x : Hecke K q q⁻¹ n) :
    (seminormalRep q hq0 hq2 n hN x
        * seminormalRep q hq0 hq2 n hN (Hecke.dag K q q⁻¹ n x)).trace = 0
      ↔ seminormalRep q hq0 hq2 n hN x = 0 :=
  trace_repOf_mul_dag_eq_zero_iff q q⁻¹ _ _ n hN hq x

end FieldRep

/-! ### The Markov trace at `z_D` -/

section Wtrace

variable [LinearOrder K] [IsStrictOrderedRing K] (q : K)

/-- **`wtrace(X†) = wtrace(X)`.** -/
theorem wtrace_dag (hq : 1 < q) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)
    (x : Hecke K q q⁻¹ n) :
    wtrace q hq0 hq2 n (Hecke.dag K q q⁻¹ n x) = wtrace q hq0 hq2 n x := by
  rw [wtrace_apply, wtrace_apply]
  refine Finset.sum_congr rfl fun ν _ => ?_
  rw [trace_rep_dag q hq0 hq2 n ν.2 hq]

/-- **Positivity of the twisted form at `z_D`: `0 ≤ wtrace(X · X†)` for `q > 1`.** -/
theorem wtrace_mul_dag_nonneg (hq : 1 < q) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)
    (x : Hecke K q q⁻¹ n) :
    0 ≤ wtrace q hq0 hq2 n (x * Hecke.dag K q q⁻¹ n x) := by
  rw [wtrace_apply]
  refine Finset.sum_nonneg fun ν _ => ?_
  rw [map_mul]
  exact mul_nonneg (ocneanuWeight_conventionD_nonneg q hq ν.1)
    (trace_rep_mul_dag_nonneg q hq0 hq2 n ν.2 hq x)

/-- **The null cone of the twisted form at `z_D`.** `wtrace(Y·Y†) = 0` iff `Y` acts by zero on
every seminormal block of a shape with at most two rows: the weights are positive exactly on
those shapes and vanish on the shapes with three or more rows
(`weighted_trace_repOf_mul_dag_eq_zero_iff`). -/
theorem wtrace_mul_dag_eq_zero_iff (hq : 1 < q) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (x : Hecke K q q⁻¹ n) :
    wtrace q hq0 hq2 n (x * Hecke.dag K q q⁻¹ n x) = 0
      ↔ ∀ ν : {ν : YoungDiagram // ν.cells.card = n + 1}, ν.1.rowLen 2 = 0 →
          seminormalRep q hq0 hq2 n ν.2 x = 0 := by
  rw [wtrace_apply]
  simp only [map_mul]
  refine (weighted_trace_repOf_mul_dag_eq_zero_iff q q⁻¹ (mul_inv_cancel₀ hq0)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq2) n hq
    (fun ν => ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) ν.1)
    (fun ν => ocneanuWeight_conventionD_nonneg q hq ν.1) x).trans ?_
  refine forall_congr' fun ν => ⟨fun h h2 => h ?_, fun h hpos => h ?_⟩
  · have hpos := ocneanuWeight_conventionD_pos_of_two_rows q (by linarith) (ne_of_gt hq) ν.1 h2
      (by positivity : (q ^ 2 + 1 : K) ≠ 0).isUnit
      (fun c hc => (sub_ne_zero.mpr
        (ne_of_gt (one_lt_pow₀ hq (by have := hookLength_pos hc; omega)))).isUnit)
    simpa only [Ring.inverse_eq_inv', ← div_eq_mul_inv] using hpos
  · rcases Nat.eq_zero_or_pos (ν.1.rowLen 2) with h2 | h3
    · exact h2
    · rw [ocneanuWeight_conventionD_eq_zero_of_three_rows q (by positivity) ν.1 h3] at hpos
      exact absurd hpos (lt_irrefl 0)

/-- **The two hypotheses of the T_β collapse hold at convention D, and its null cone is the joint
kernel of the two-row blocks** (`prop:t-beta-markov-frobenius-collapse-convention-d`). Over an
ordered field with `1 < q`, for `tr_M = wtrace` on `H_{n+1}(q)` and `†` the anti-involution fixing
each generator:

* (I) `tr_M(X†) = tr_M(X)`;
* (P) `0 ≤ tr_M(Y Y†)`;
* `tr_M(Y Y†) = 0` iff `ρ_ν(Y) = 0` for every shape `ν ⊢ n+1` with at most two rows. -/
theorem t_beta_hypotheses_conventionD (hq : 1 < q) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    (∀ X : Hecke K q q⁻¹ n,
        wtrace q hq0 hq2 n (Hecke.dag K q q⁻¹ n X) = wtrace q hq0 hq2 n X) ∧
      (∀ Y : Hecke K q q⁻¹ n, 0 ≤ wtrace q hq0 hq2 n (Y * Hecke.dag K q q⁻¹ n Y)) ∧
      (∀ Y : Hecke K q q⁻¹ n,
        wtrace q hq0 hq2 n (Y * Hecke.dag K q q⁻¹ n Y) = 0
          ↔ ∀ ν : {ν : YoungDiagram // ν.cells.card = n + 1}, ν.1.rowLen 2 = 0 →
              seminormalRep q hq0 hq2 n ν.2 Y = 0) :=
  ⟨wtrace_dag q hq hq0 hq2 n, wtrace_mul_dag_nonneg q hq hq0 hq2 n,
    wtrace_mul_dag_eq_zero_iff q hq hq0 hq2 n⟩

/-- **The T_β collapse at convention D, unconditionally.** Over an ordered field with `1 < q`, for
`tr_M = wtrace` on `H_{n+1}(q)` and every `S`: (I) and (P) hold, the null cone of the twisted form
is the joint kernel of the blocks with at most two rows, and so for every `X` with `tr_M(X) = S`,
`S² ≤ tr_M(X X†)`, with equality exactly when `X − S·1` acts by zero on every block of a shape
with at most two rows (`prop:t-beta-markov-frobenius-collapse-convention-d`). -/
theorem t_beta_collapse_conventionD (hq : 1 < q) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    ((∀ X : Hecke K q q⁻¹ n,
        wtrace q hq0 hq2 n (Hecke.dag K q q⁻¹ n X) = wtrace q hq0 hq2 n X) ∧
      (∀ Y : Hecke K q q⁻¹ n, 0 ≤ wtrace q hq0 hq2 n (Y * Hecke.dag K q q⁻¹ n Y)) ∧
      (∀ Y : Hecke K q q⁻¹ n,
        wtrace q hq0 hq2 n (Y * Hecke.dag K q q⁻¹ n Y) = 0
          ↔ ∀ ν : {ν : YoungDiagram // ν.cells.card = n + 1}, ν.1.rowLen 2 = 0 →
              seminormalRep q hq0 hq2 n ν.2 Y = 0)) ∧
      ∀ (S : K) (X : Hecke K q q⁻¹ n), wtrace q hq0 hq2 n X = S →
        S * S ≤ wtrace q hq0 hq2 n (X * Hecke.dag K q q⁻¹ n X) ∧
          (wtrace q hq0 hq2 n (X * Hecke.dag K q q⁻¹ n X) = S * S
            ↔ ∀ ν : {ν : YoungDiagram // ν.cells.card = n + 1}, ν.1.rowLen 2 = 0 →
                seminormalRep q hq0 hq2 n ν.2 (X - S • 1) = 0) := by
  refine ⟨t_beta_hypotheses_conventionD q hq hq0 hq2 n, fun S X hX => ?_⟩
  have h1 : wtrace q hq0 hq2 n 1 = 1 :=
    wtrace_one q hq0 hq2 (by positivity) (fun i hi => (one_lt_pow₀ (by nlinarith) hi.ne').ne') n
  -- completing the square: `tr((X - S)(X - S)†) = tr(X X†) - S²`
  have hsq : wtrace q hq0 hq2 n ((X - S • 1) * Hecke.dag K q q⁻¹ n (X - S • 1))
      = wtrace q hq0 hq2 n (X * Hecke.dag K q q⁻¹ n X) - S * S := by
    rw [map_sub, map_smul, Hecke.dag_one, sub_mul, mul_sub, mul_sub, smul_mul_assoc, one_mul,
      mul_smul_comm, mul_one, smul_mul_assoc, one_mul, map_sub, map_sub, map_sub, map_smul,
      map_smul, map_smul, wtrace_dag q hq hq0 hq2 n, hX]
    simp only [map_smul, h1, smul_eq_mul]
    ring
  have hnn := wtrace_mul_dag_nonneg q hq hq0 hq2 n (X - S • 1)
  refine ⟨by linarith, ?_⟩
  rw [← wtrace_mul_dag_eq_zero_iff q hq hq0 hq2 n, hsq]
  constructor <;> intro h <;> linarith

end Wtrace

end Field

end SeminormalRep

end QOU.SchurWeyl
