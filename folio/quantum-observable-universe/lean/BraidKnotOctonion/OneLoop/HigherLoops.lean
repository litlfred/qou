import MathlibExt.FormalGaussian.LoopSeries
import BraidKnotOctonion.OneLoop.Cramer

/-!
# The higher-loop invariants of Dimofte and Garoufalidis

The definition of §1.5 of the source, for a triangulation `T` with a choice of quad type, edge,
meridian loop and flattening, and Remark 1.10: the `n`-loop invariant is in
`τ^{-3n+3} ℚ[z, z', z'']`.

The determinant of `H = -B⁻¹ A + Δ_{z'}` is the one-loop invariant up to a factor in
`ℚ[z, z', z'']` (`vol_entry`), and `H` is symmetric because the rows of the gluing equations are
isotropic (`hessian_symm`). The rest is in `MathlibExt.FormalGaussian`. The gluing equations
themselves are not used.

-- Ref: [dimofte-garoufalidis-2013] arXiv:1202.6268, §1.5, Remark 1.10.
-/

set_option autoImplicit false

open Finset MathlibExt.FormalGaussian QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

namespace OneLoop

variable {n : ℕ} (T : Triangulation n) {R : Type*} [CommRing R]

/-! ### The datum -/

/-- The Neumann–Zagier matrix `A`. -/
def nzA (c : Choice T) (I i : Fin n) : ℤ :=
  row T c.omitted c.loop I (i, c.quad i) - row T c.omitted c.loop I (i, c.quad i + 1)

/-- The Neumann–Zagier matrix `B`. -/
def nzB (c : Choice T) (I i : Fin n) : ℤ :=
  row T c.omitted c.loop I (i, c.quad i + 2) - row T c.omitted c.loop I (i, c.quad i + 1)

/-- The vector `ν = A f + B f''`. -/
def nzNu (c : Choice T) (I : Fin n) : ℤ :=
  ∑ i, (nzA T c I i * c.flat (i, c.quad i) + nzB T c I i * c.flat (i, c.quad i + 2))

variable (c : Choice T) (C : Fin n → Fin n → ℚ)

/-- The product `B⁻¹ A`, where `C = B⁻¹`. -/
def nzQuot (i j : Fin n) : ℚ := ∑ I, C i I * nzA T c I j

/-- The vector `B⁻¹ ν`. -/
def nzLin (i : Fin n) : ℚ := ∑ I, C i I * nzNu T c I

/-- The number `fᵀ B⁻¹ A f`. -/
def nzConst : ℚ := ∑ i, ∑ j, c.flat (i, c.quad i) * nzQuot T c C i j * c.flat (j, c.quad j)

/-- The matrix `H = -B⁻¹ A + Δ_{z'}` of the formal Gaussian integration. -/
def hessian [Algebra ℚ R] (x : Fin n × Fin 3 → Rˣ) (i j : Fin n) : R :=
  -algebraMap ℚ R (nzQuot T c C i j) + if i = j then (x (i, c.quad i + 1) : R) else 0

/-- The integrand `f_{T,ħ}(x; z)`, as a series in `ħ^{1/2}`. -/
noncomputable def loopIntegrand [Algebra ℚ R] (x : Fin n × Fin 3 → Rˣ) :
    PowerSeries (MvPolynomial (Fin n) R) :=
  integrand (nzLin T c C) (nzConst T c C) (fun i => ((x (i, c.quad i))⁻¹ : Rˣ))
    fun i => ((x (i, c.quad i + 2))⁻¹ : Rˣ)

/-! ### Symmetry -/

theorem sum_nz_comm (I J : Fin n) :
    ∑ i, (nzA T c I i * nzB T c J i - nzB T c I i * nzA T c J i) = 0 := by
  have hC := isCurved T c.primitive
  have h1 := hC.form_comb c.omitted (Pi.single I 1) (Pi.single J 1)
  have h2 : ∀ (I : Fin n) p, pairSum (comb T.edge c.omitted c.loop.count (Pi.single I (1 : ℚ))) p =
      row T c.omitted c.loop I p := by
    intro I p
    rw [pairSum_comb, sum_eq_single I]
    · rw [Pi.single_eq_same, zsmul_eq_mul, mul_one]; rfl
    · intro J _ hJ
      rw [Pi.single_eq_of_ne hJ, smul_zero]
    · simp
  rw [form] at h1
  simp only [h2] at h1
  have h3 : ((∑ i, (nzA T c I i * nzB T c J i - nzB T c I i * nzA T c J i) : ℤ) : ℚ) = 0 := by
    rw [← h1]
    push_cast [nzA, nzB]
    refine sum_congr rfl fun i _ => ?_
    generalize c.quad i = q
    fin_cases q <;> simp <;> ring
  exact_mod_cast h3

variable {C} (hC : IsInverse (fun I i => (nzB T c I i : ℚ)) C)
include hC

/-- `B⁻¹ A` is symmetric. -/
theorem nzQuot_symm (i j : Fin n) : nzQuot T c C i j = nzQuot T c C j i := by
  have key : ∀ i j, nzQuot T c C i j =
      ∑ I, ∑ J, C i I * C j J * ∑ k, ((nzA T c I k : ℚ) * nzB T c J k) := by
    intro i j
    have h1 : ∀ I, (nzA T c I j : ℚ) = ∑ J, C j J * ∑ k, (nzA T c I k : ℚ) * nzB T c J k := by
      intro I
      simp_rw [mul_sum]
      rw [sum_comm]
      simp_rw [mul_left_comm (C j _), ← mul_sum, hC.left]
      simp
    rw [nzQuot]
    refine sum_congr rfl fun I _ => ?_
    rw [h1, mul_sum]
    exact sum_congr rfl fun J _ => by ring
  rw [key, key, sum_comm]
  refine sum_congr rfl fun I _ => sum_congr rfl fun J _ => ?_
  have h2 : (∑ k, (nzA T c J k : ℚ) * nzB T c I k) = ∑ k, (nzA T c I k : ℚ) * nzB T c J k := by
    have h3 := congrArg (Int.cast : ℤ → ℚ) (sum_nz_comm T c J I)
    push_cast at h3
    rw [sum_sub_distrib, sub_eq_zero] at h3
    rw [h3]
    exact sum_congr rfl fun k _ => mul_comm _ _
  rw [h2]
  ring

theorem hessian_symm [Algebra ℚ R] (x : Fin n × Fin 3 → Rˣ) (i j : Fin n) :
    hessian T c C x i j = hessian T c C x j i := by
  rw [hessian, hessian, nzQuot_symm T c hC]
  congr 1
  split_ifs with h1 h2 h2
  · rw [h1]
  · exact absurd h1.symm h2
  · exact absurd h2.symm h1
  · rfl

omit hC in
theorem IsInverse_symm {H G : Fin n → Fin n → R} (h : IsInverse H G)
    (hs : ∀ i j, H i j = H j i) (i j : Fin n) : G i j = G j i := by
  have h1 : G i j = ∑ k, ∑ l, G i k * H k l * G j l := by
    have h2 : ∀ k, ∑ l, H k l * G j l = if j = k then 1 else 0 := fun k => by
      rw [← h.left j k]
      exact sum_congr rfl fun l _ => by rw [hs k l, mul_comm]
    simp_rw [mul_assoc, ← mul_sum, h2]
    simp
  rw [h1, sum_comm]
  simp_rw [← sum_mul, h.left]
  simp

/-! ### The one-loop invariant and `det H` -/

variable {x : Fin n × Fin 3 → Rˣ} (hx : IsShape x)
include hx

omit hC in
theorem shape_inv (i : Fin n) (q : Fin 3) : ((x (i, q))⁻¹ : Rˣ) = 1 - (x (i, q + 2) : R) := by
  have h := hx i (q + 2)
  rw [show q + 2 + 1 = q by fin_cases q <;> rfl] at h
  rw [← Units.mul_left_inj (x (i, q)), Units.inv_mul, h]

/-- **`det (A Δ_{z''} + B Δ_z⁻¹) = det B · det H · ∏ (-z''_i)`.** -/
theorem vol_entry [Algebra ℚ R] : vol (fun I i => entry x (c.quad i) (row T c.omitted c.loop I) i) =
    vol (fun I i => (nzB T c I i : R)) * vol (hessian T c C x) *
      ∏ i, -(x (i, c.quad i + 2) : R) := by
  rw [← vol_mul, ← vol_scale]
  congr 1
  funext I i
  have h1 : ∑ k, (nzB T c I k : R) * hessian T c C x k i =
      -(nzA T c I i : R) + nzB T c I i * x (i, c.quad i + 1) := by
    simp only [hessian, mul_add, sum_add_distrib, mul_ite, mul_zero, sum_ite_eq', mem_univ, if_true,
      mul_neg, sum_neg_distrib]
    congr 2
    have h2 : ∑ k, (nzB T c I k : ℚ) * nzQuot T c C k i = nzA T c I i := by
      simp_rw [nzQuot, mul_sum]
      rw [sum_comm]
      simp_rw [← mul_assoc, ← sum_mul, hC.right]
      simp
    have h3 := congrArg (algebraMap ℚ R) h2
    rw [map_sum, map_intCast] at h3
    rw [← h3]
    exact sum_congr rfl fun k _ => by rw [map_mul, map_intCast]
  have h4 := shape_inv hx i (c.quad i)
  have h5 := hx i (c.quad i + 1)
  rw [show c.quad i + 1 + 1 = c.quad i + 2 by generalize c.quad i = q; fin_cases q <;> rfl] at h5
  rw [h1, entry, h4, nzA, nzB]
  push_cast
  linear_combination (-(row T c.omitted c.loop I (i, c.quad i + 2) : R) +
    (row T c.omitted c.loop I (i, c.quad i + 1) : R)) * h5

/-- **Dimofte and Garoufalidis, Remark 1.10, with the definition of the higher loops.** Let `T`
be an ideal triangulation of an oriented manifold with one cusp, `x` its shape parameters `z`, `z'`,
`z''`, in any commutative `ℚ`-algebra `R`, and `c` a quad type, an edge, a meridian loop and a
flattening, with `det B ≠ 0` (`C = B⁻¹`). Assume that the one-loop invariant
`τ = ½ det (A Δ_{z''} + B Δ_z⁻¹) z^{f''} z''^{-f}` is invertible. Then:

* there is exactly one formal Gaussian integration `⟨ ⟩` with the matrix `H = -B⁻¹ A + Δ_{z'}`;
* the average `⟨f_{T,ħ}(x; z)⟩` has only integral powers of `ħ`, and there is exactly one series
  `∑_{n≥2} S_n ħ^{n-1}` whose exponential it is; its coefficients are the higher-loop invariants;
* `S_n ∈ τ^{-3n+3} ℚ[z, z', z'']` for `n ≥ 2`;
* the coefficient of `ħ^n` in the exponential is in `τ^{-3n} ℚ[z, z', z'']`.

The source counts edges of Feynman diagrams. The proof here counts degrees: the coefficient of
`ħ^{m/2}` in the integrand has degree at most `3 m` in `x`, so the average contracts at most `3 n`
pairs at `ħ^n`, and each pair costs one factor `det H`, which is `τ` up to a factor in
`ℚ[z, z', z'']`.

Cited result: arxiv-1202.6268v2#remark:1.10 -/
theorem dimofte_garoufalidis_remark_1_10 [Algebra ℚ R] {τ : Rˣ}
    (hτ : 2 * (τ : R) = twiceOneLoop T x c.quad c.omitted c.loop c.flat) :
    ∃! E : MvPolynomial (Fin n) R →ₗ[R] R, IsAverage (hessian T c C x) E ∧
      (∃! S, IsLoopSeries E (loopIntegrand T c C x) S) ∧
      ∀ S, IsLoopSeries E (loopIntegrand T c C x) S →
        (∀ m, 2 ≤ m → ∃ p ∈ Algebra.adjoin ℚ (Set.range fun a => (x a : R)),
          PowerSeries.coeff (m - 1) S = ((τ ^ (3 * m - 3))⁻¹ : Rˣ) * p) ∧
        ∀ m, ∃ p ∈ Algebra.adjoin ℚ (Set.range fun a => (x a : R)),
          PowerSeries.coeff m ((PowerSeries.exp R).subst S) = ((τ ^ (3 * m))⁻¹ : Rˣ) * p := by
  set P : Subring R := (Algebra.adjoin ℚ (Set.range fun a => (x a : R))).toSubring with hPdef
  have hP : ∀ r : ℚ, algebraMap ℚ R r ∈ P := fun r => Subalgebra.algebraMap_mem _ r
  have hxP : ∀ a, (x a : R) ∈ P := fun a => Algebra.subset_adjoin ⟨a, rfl⟩
  have hxi : ∀ i q, (((x (i, q))⁻¹ : Rˣ) : R) ∈ P := fun i q => by
    rw [shape_inv hx]; exact P.sub_mem P.one_mem (hxP _)
  have hxz : ∀ i q (k : ℤ), ((x (i, q) ^ k : Rˣ) : R) ∈ P := by
    intro i q k
    cases k with
    | ofNat k =>
      rw [Int.ofNat_eq_coe, zpow_natCast, Units.val_pow_eq_pow_val]; exact P.pow_mem (hxP _) _
    | negSucc k =>
      rw [zpow_negSucc, ← inv_pow, Units.val_pow_eq_pow_val]; exact P.pow_mem (hxi _ _) _
  have hH : ∀ i j, hessian T c C x i j ∈ P := fun i j => by
    rw [hessian]
    refine P.add_mem (P.neg_mem (hP _)) ?_
    split_ifs
    exacts [hxP _, P.zero_mem]
  set d : R := vol (hessian T c C x) with hd
  -- `τ = e d` with `e` in `ℚ[z, z', z'']`
  obtain ⟨e, he, hed⟩ : ∃ e ∈ P, (τ : R) = e * d := by
    refine ⟨algebraMap ℚ R (1 / 2) * (vol (fun I i => (nzB T c I i : R)) *
      (∏ i, -(x (i, c.quad i + 2) : R)) * (∏ i, monomial x (c.quad i) c.flat i : Rˣ)), ?_, ?_⟩
    · refine P.mul_mem (hP _) (P.mul_mem (P.mul_mem (vol_mem P fun _ _ => intCast_mem P _)
        (P.prod_mem fun _ _ => P.neg_mem (hxP _))) ?_)
      rw [Units.coe_prod]
      refine P.prod_mem fun i _ => ?_
      rw [monomial, Units.val_mul]
      exact P.mul_mem (hxz _ _ _) (hxz _ _ _)
    · have h2 : algebraMap ℚ R (1 / 2) * 2 = 1 := by
        rw [← map_ofNat (algebraMap ℚ R) 2, ← map_mul]; norm_num
      rw [twiceOneLoop, vol_entry T c hC hx] at hτ
      linear_combination -(τ : R) * h2 + algebraMap ℚ R (1 / 2) * hτ
  have hdu : IsUnit d := isUnit_of_mul_isUnit_right (hed ▸ τ.isUnit)
  obtain ⟨G, hG, hGP⟩ := exists_inverse hdu
  have hGs := IsInverse_symm hG (hessian_symm T c hC x)
  have hdP : d ∈ P := vol_mem P hH
  have clear : ∀ (k : ℕ) (y : R), d ^ k * y ∈ P →
      ∃ p ∈ Algebra.adjoin ℚ (Set.range fun a => (x a : R)), y = ((τ ^ k)⁻¹ : Rˣ) * p := by
    intro k y hy
    refine ⟨τ ^ k * y, ?_, ?_⟩
    · rw [hed, mul_pow, mul_assoc]
      exact P.mul_mem (P.pow_mem he k) hy
    · rw [← mul_assoc, ← Units.val_pow_eq_pow_val, Units.inv_mul, one_mul]
  have hE := isAverage_average hGs hG
  obtain ⟨h1, h2⟩ := loopSeries hP hE hG hdP (hGP P hH) (nzLin T c C) (nzConst T c C)
    (w := fun i => ((x (i, c.quad i))⁻¹ : Rˣ)) (v := fun i => ((x (i, c.quad i + 2))⁻¹ : Rˣ))
    (fun i => hxi _ _) (fun i => hxi _ _)
  refine ⟨average hGs, ⟨hE, h1, fun S hS => ⟨fun m hm => ?_, fun m => ?_⟩⟩,
    fun E' h => h.1.unique hE hG⟩
  · rw [show 3 * m - 3 = 3 * (m - 1) by omega]
    exact clear _ _ (h2 S hS (m - 1)).2
  · exact clear _ _ (h2 S hS m).1

end OneLoop
