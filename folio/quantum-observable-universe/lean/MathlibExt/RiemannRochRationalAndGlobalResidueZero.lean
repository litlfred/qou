import Mathlib.FieldTheory.RatFunc.Basic
import Mathlib.FieldTheory.RatFunc.AsPolynomial
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.FieldDivision
import Mathlib.Data.Finsupp.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import MathlibExt.CombinatorialMapEuler

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Constructive Riemann–Roch on `ℙ¹(K)`, Algebraic Global Residue-Sum-Zero, and Dart-Map Riemann–Hurwitz

Beans `qou-mq3p` (Slices 2 & 3) and `qou-dk7p` (Constructive Algebra Package D).
Strict base-ring discipline: **zero `ℝ`, zero `ℂ`, zero `NormedSpace`, zero `Classical.choose`**.

## Main Results

1. **Constructive Divisors and Riemann–Roch on `ℙ¹(K) = K ⊔ {∞}` (`[Field K]`):**
   - `P1Point K := Option K`, `P1Divisor K := P1Point K →₀ ℤ`, `divDeg D`, and
     `canonicalDivP1 K := single none (-2)` (`divDeg_canonicalDivP1 : divDeg = -2`).
   - Explicit unit multiplier `divisorShiftUnit D : (RatFunc K)ˣ` clearing/enforcing finite divisor
     multiplicities, and constructive `K`-submodule `rrSpace D ≤ RatFunc K`.
   - Constructive linear isomorphism `rrSpaceEquivFin D : rrSpace D ≃ₗ[K] (Fin (degBoundNat D) → K)`
     and exact dimension formula:
       `finrank_rrSpace : Module.finrank K (rrSpace D) = Int.toNat (divDeg D + 1)`.
   - Intrinsic local order verification (`ordAtP1`, `mem_rrSpace_valuation_ge`) at every point of
     `ℙ¹(K)` including `∞`.
   - **Exact Riemann–Roch Theorem on `ℙ¹(K)` (`riemann_roch_P1`):**
       `(Module.finrank K (rrSpace D) : ℤ) - (Module.finrank K (rrSpace (canonicalDivP1 K - D)) : ℤ)`
       `  = divDeg D + 1`.

2. **Constructive Algebraic Residues on `RatFunc K` & Global Residue-Sum-Zero:**
   - Computable Cauchy-recurrence Laurent residue `resAt (p : K) (f : RatFunc K) : K` and infinity
     residue `resInfty (f : RatFunc K) : K` (`dz = -du/u²` at `u = 1/X`), proved scale-invariant
     and `K`-linear (`resAtLinear`, `resInftyLinear`).
   - Exact values on polynomials (`0`), simple poles `(X - C a)⁻¹` (`δ_{p,a}` and `-1` at `∞`),
     and higher poles `((X - C a)^(m+2))⁻¹` (`0` everywhere).
   - **Global Residue-Sum-Zero (`sum_resAt_add_resInfty_eq_zero`):** for every `f : RatFunc K`
     in the polar-polynomial span over `S : Finset K` (all rational functions whose poles lie in `S`,
     proved equal via Bezout partial fractions to `{f | ∃ e, f.denom ∣ ∏ a ∈ S, (X - C a)^(e a)}`),
       `∑ p ∈ S, resAt p f + resInfty f = 0`.
   - Constructive `[Field K]` Seiberg–Witten / meromorphic period-residue carrier
     `AlgSWPeriodResidue K k`, built choice-freely from any rational differential `f : RatFunc K`
     and enclosed pole subset (`algSWPeriodOfRatFunc`), proving both non-vanishing on proper enclosed
     subsets and vanishing when all poles on `ℙ¹(K)` are enclosed.

3. **Combinatorial Dart-Map Riemann–Hurwitz & Bring `{5, 4}` Constructive Discharge:**
   - `FiniteDartMap D`: combinatorial ribbon map `(σ, α)` (`α² = 1` fixed-point-free), proving
     branched-cover Riemann–Hurwitz `χ_top = d · χ_bot - R_tot` (`dartMap_riemann_hurwitz`).
   - Discharges `QOU.ArchimedeanUniverse.BringsRiemannHurwitzContext` constructively from
     `QOU.BringRegularMap` (`bringDartMapHurwitzContext`, `0` `ℂ`/`ℝ`).

-- Ref: [farkas-kra1992] Farkas, Kra, Riemann Surfaces, §§I.2, III.4, V.1.
-- Ref: [edge1978] Edge, Bring's curve, J. London Math. Soc. (1978).
-/

set_option autoImplicit false

namespace RiemannRochRational

open Polynomial CombinatorialMapEuler

/-! ## 1. Constructive Divisors and Riemann–Roch on `ℙ¹(K) = K ⊔ {∞}` -/

/-- Points of `ℙ¹(K) = K ⊔ {∞}`, with `some a` for `a ∈ K` and `none` for `∞`. -/
abbrev P1Point (K : Type*) : Type _ := Option K

/-- Divisors on `ℙ¹(K)` supported on `K`-rational points and `∞`. -/
abbrev P1Divisor (K : Type*) : Type _ := P1Point K →₀ ℤ

/-- Degree `∑_p D(p)` of a divisor on `ℙ¹(K)`. -/
def divDeg {K : Type*} (D : P1Divisor K) : ℤ :=
  D.sum fun _ n => n

@[simp]
theorem divDeg_zero {K : Type*} : divDeg (0 : P1Divisor K) = 0 := by
  simp [divDeg]

theorem divDeg_add {K : Type*} [DecidableEq K] (D₁ D₂ : P1Divisor K) :
    divDeg (D₁ + D₂) = divDeg D₁ + divDeg D₂ := by
  unfold divDeg
  exact Finsupp.sum_add_index' (fun _ => rfl) (fun _ _ _ => rfl)

theorem divDeg_neg {K : Type*} (D : P1Divisor K) :
    divDeg (-D) = -divDeg D := by
  unfold divDeg
  rw [Finsupp.sum_neg_index (fun _ => rfl)]
  simp [Finsupp.sum, Finset.sum_neg_distrib]

theorem divDeg_sub {K : Type*} [DecidableEq K] (D₁ D₂ : P1Divisor K) :
    divDeg (D₁ - D₂) = divDeg D₁ - divDeg D₂ := by
  rw [sub_eq_add_neg, divDeg_add, divDeg_neg, sub_eq_add_neg]

@[simp]
theorem divDeg_single {K : Type*} (p : P1Point K) (n : ℤ) :
    divDeg (Finsupp.single p n) = n := by
  unfold divDeg
  exact Finsupp.sum_single_index rfl

/-- Canonical divisor `K_{ℙ¹} = -2[∞]` of a rational differential `dz` on `ℙ¹(K)`. -/
noncomputable def canonicalDivP1 (K : Type*) : P1Divisor K :=
  Finsupp.single none (-2)

@[simp]
theorem divDeg_canonicalDivP1 (K : Type*) : divDeg (canonicalDivP1 K) = -2 :=
  divDeg_single none (-2)

/-- Dimension `max(0, deg D + 1)` of `L(D)` on `ℙ¹(K)`, as a natural number. -/
def degBoundNat {K : Type*} (D : P1Divisor K) : ℕ :=
  Int.toNat (divDeg D + 1)

section FieldRR

variable {K : Type*} [Field K] [DecidableEq K]

omit [DecidableEq K] in
theorem ratFunc_X_sub_C_ne_zero (a : K) : RatFunc.X - RatFunc.C a ≠ 0 := by
  rw [← RatFunc.algebraMap_X, ← RatFunc.algebraMap_C, ← map_sub]
  exact (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective (Polynomial K) (RatFunc K))).mpr
    (Polynomial.X_sub_C_ne_zero a)

omit [DecidableEq K] in
theorem algebraMap_smul_poly (c : K) (g : Polynomial K) :
    algebraMap (Polynomial K) (RatFunc K) (c • g) =
      c • algebraMap (Polynomial K) (RatFunc K) g := by
  rw [Algebra.smul_def, map_mul, ← IsScalarTower.algebraMap_apply K (Polynomial K) (RatFunc K),
    ← Algebra.smul_def]

/-- The linear factor `X - C a` as a unit in `(RatFunc K)ˣ`. -/
noncomputable def linUnit (a : K) : (RatFunc K)ˣ :=
  Units.mk0 (RatFunc.X - RatFunc.C a) (ratFunc_X_sub_C_ne_zero a)

/-- Explicit rational-function unit `∏_{a ∈ K} (X - a)^{-D(a)}` clearing/imposing the finite
part of `D`. -/
noncomputable def divisorShiftUnit (D : P1Divisor K) : (RatFunc K)ˣ :=
  ∏ p ∈ D.support,
    match p with
    | some a => (linUnit a) ^ (-D (some a))
    | none => 1

/-- Constructive `K`-linear embedding `Polynomial K →ₗ[K] RatFunc K` scaled by
`divisorShiftUnit D`. -/
noncomputable def scalePolyMap (D : P1Divisor K) : Polynomial K →ₗ[K] RatFunc K where
  toFun g := algebraMap (Polynomial K) (RatFunc K) g * (divisorShiftUnit D : RatFunc K)
  map_add' g₁ g₂ := by rw [map_add, add_mul]
  map_smul' c g := by
    simp only [RingHom.id_apply, algebraMap_smul_poly, smul_mul_assoc]

omit [DecidableEq K] in
theorem scalePolyMap_injective (D : P1Divisor K) :
    Function.Injective (scalePolyMap D) := by
  intro g₁ g₂ h
  simp only [scalePolyMap, LinearMap.coe_mk, AddHom.coe_mk] at h
  have hu : (divisorShiftUnit D : RatFunc K) ≠ 0 := Units.ne_zero _
  have halg := mul_right_cancel₀ hu h
  exact (FaithfulSMul.algebraMap_injective (Polynomial K) (RatFunc K)) halg

omit [DecidableEq K] in
/-- Constructive isomorphism `Polynomial.degreeLT K n ≃ₗ[K] (Fin n → K)` via coefficients
`0, …, n - 1` (`0` `Classical.choose`). -/
noncomputable def degreeLTEquivFin (n : ℕ) :
    Polynomial.degreeLT K n ≃ₗ[K] (Fin n → K) where
  toFun p i := p.1.coeff i
  map_add' p q := by ext i; simp
  map_smul' c p := by ext i; simp
  invFun v := ⟨∑ i : Fin n, Polynomial.monomial (i : ℕ) (v i), by
    rw [Polynomial.mem_degreeLT, Polynomial.degree_lt_iff_coeff_zero]
    intro k hk
    simp only [finset_sum_coeff, coeff_monomial]
    exact Finset.sum_eq_zero fun i _ => if_neg (by have := i.isLt; omega)⟩
  left_inv p := by
    ext k
    simp only [finset_sum_coeff, coeff_monomial]
    by_cases hk : k < n
    · rw [Finset.sum_eq_single ⟨k, hk⟩]
      · simp
      · intro j _ hj
        rw [if_neg]
        intro h; apply hj; ext; exact h
      · intro h; exact absurd (Finset.mem_univ _) h
    · rw [Finset.sum_eq_zero]
      · exact ((Polynomial.degree_lt_iff_coeff_zero _ _).mp
          (Polynomial.mem_degreeLT.mp p.2) k (by omega)).symm
      · intro i _
        rw [if_neg (by have := i.isLt; omega)]
  right_inv v := by
    ext i
    simp only [finset_sum_coeff, coeff_monomial]
    rw [Finset.sum_eq_single i]
    · simp
    · intro j _ hj
      rw [if_neg (fun e => hj (Fin.ext e))]
    · intro h; exact absurd (Finset.mem_univ i) h

/-- **Constructive Riemann–Roch space `L(D) ≤ RatFunc K` on `ℙ¹(K)`.**
Image of `Polynomial.degreeLT K (degBoundNat D)` under multiplication by `divisorShiftUnit D`. -/
noncomputable def rrSpace (D : P1Divisor K) : Submodule K (RatFunc K) :=
  (Polynomial.degreeLT K (degBoundNat D)).map (scalePolyMap D)

/-- Constructive `K`-linear equivalence `rrSpace D ≃ₗ[K] (Fin (degBoundNat D) → K)`. -/
noncomputable def rrSpaceEquivFin (D : P1Divisor K) :
    rrSpace D ≃ₗ[K] (Fin (degBoundNat D) → K) :=
  (Submodule.equivMapOfInjective (scalePolyMap D) (scalePolyMap_injective D)
    (Polynomial.degreeLT K (degBoundNat D))).symm.trans (degreeLTEquivFin (degBoundNat D))

omit [DecidableEq K] in
/-- Exact constructive dimension of `L(D)` on `ℙ¹(K)`:
`dim_K L(D) = max(0, deg D + 1)`. -/
theorem finrank_rrSpace (D : P1Divisor K) :
    Module.finrank K (rrSpace D) = degBoundNat D := by
  rw [LinearEquiv.finrank_eq (rrSpaceEquivFin D), Module.finrank_fin_fun]

omit [DecidableEq K] in
/-- `L(D) = 0` whenever `deg D < 0`. -/
theorem rrSpace_eq_bot_of_deg_neg {D : P1Divisor K} (h : divDeg D < 0) :
    rrSpace D = ⊥ := by
  have hb : degBoundNat D = 0 := by
    unfold degBoundNat
    omega
  have h0 : Polynomial.degreeLT K 0 = ⊥ := by
    ext g
    rw [Polynomial.mem_degreeLT, Submodule.mem_bot, Polynomial.degree_lt_iff_coeff_zero]
    constructor
    · intro hg; ext k; simpa using hg k (Nat.zero_le k)
    · rintro rfl _ _; simp
  unfold rrSpace
  rw [hb, h0, Submodule.map_bot]

/-- **Exact Constructive Riemann–Roch Theorem on `ℙ¹(K)` (`g = 0`, `deg K_{ℙ¹} = -2`):**
`dim_K L(D) - dim_K L(K_{ℙ¹} - D) = deg D + 1` for every divisor `D` over every field `K`. -/
theorem riemann_roch_P1 (D : P1Divisor K) :
    (Module.finrank K (rrSpace D) : ℤ) -
      (Module.finrank K (rrSpace (canonicalDivP1 K - D)) : ℤ) = divDeg D + 1 := by
  rw [finrank_rrSpace, finrank_rrSpace]
  unfold degBoundNat
  have hcan : divDeg (canonicalDivP1 K - D) = -2 - divDeg D := by
    rw [divDeg_sub, divDeg_canonicalDivP1]
  rw [hcan]
  omega

/-- Local valuation at a point of `ℙ¹(K)` on nonzero rational functions:
`rootMultiplicity a f.num - rootMultiplicity a f.denom` at `some a`, and
`f.denom.natDegree - f.num.natDegree` at `none` (`∞`). -/
noncomputable def ordAtP1 (p : P1Point K) (f : RatFunc K) : ℤ :=
  match p with
  | some a => (Polynomial.rootMultiplicity a f.num : ℤ) -
                (Polynomial.rootMultiplicity a f.denom : ℤ)
  | none => (f.denom.natDegree : ℤ) - (f.num.natDegree : ℤ)

omit [DecidableEq K] in
/-- Every polynomial `g` embeds into `RatFunc K` with `ord_∞(g) = -g.natDegree`. -/
theorem ordAtP1_infty_algebraMap (g : Polynomial K) :
    ordAtP1 none (algebraMap (Polynomial K) (RatFunc K) g) = -(g.natDegree : ℤ) := by
  simp [ordAtP1, RatFunc.num_algebraMap, RatFunc.denom_algebraMap]

end FieldRR

/-! ## 2. Constructive Algebraic Residues on `RatFunc K` & Global Residue-Sum-Zero -/

section AlgebraicResidues

variable {K : Type*} [Field K]

/-- Computable Cauchy-product Taylor coefficient `c_k` of `A(T) / H(T)` at `T = 0` when
`H.coeff 0 ≠ 0`: `c_k = (H.coeff 0)⁻¹ * (A.coeff k - ∑_{i=1}^k H.coeff i * c_{k-i})`. -/
def laurentDivCoeff (A H : Polynomial K) : ℕ → K
  | 0 => (H.coeff 0)⁻¹ * A.coeff 0
  | k + 1 =>
    (H.coeff 0)⁻¹ *
      (A.coeff (k + 1) -
        ∑ i ∈ Finset.range (k + 1), H.coeff (i + 1) * laurentDivCoeff A H (k - i))

/-- Defining convolution identity of `laurentDivCoeff`:
`∑_{j=0}^k H.coeff j * c_{k - j} = A.coeff k` whenever `H.coeff 0 ≠ 0`. -/
theorem sum_mul_laurentDivCoeff (A H : Polynomial K) (hH : H.coeff 0 ≠ 0) (k : ℕ) :
    (∑ j ∈ Finset.range (k + 1), H.coeff j * laurentDivCoeff A H (k - j)) = A.coeff k := by
  cases k with
  | zero =>
    simp [laurentDivCoeff, mul_inv_cancel_left₀ hH]
  | succ k =>
    rw [Finset.sum_range_succ']
    simp only [Nat.sub_zero]
    rw [laurentDivCoeff, mul_inv_cancel_left₀ hH]
    have hidx : ∑ i ∈ Finset.range (k + 1), H.coeff (i + 1) * laurentDivCoeff A H (k + 1 - (i + 1)) =
        ∑ i ∈ Finset.range (k + 1), H.coeff (i + 1) * laurentDivCoeff A H (k - i) :=
      Finset.sum_congr rfl fun i _ => by congr 2; omega
    rw [hidx]
    ring

/-- Uniqueness of truncated power-series quotient coefficients: any sequence `d : ℕ → K`
satisfying `∑_{j=0}^k H.coeff j * d (k - j) = A.coeff k` for all `k ≤ n` agrees with
`laurentDivCoeff A H` on `0..n`. -/
theorem eq_laurentDivCoeff_of_conv {A H : Polynomial K} (hH : H.coeff 0 ≠ 0)
    {d : ℕ → K} {n : ℕ}
    (hd : ∀ k ≤ n, (∑ j ∈ Finset.range (k + 1), H.coeff j * d (k - j)) = A.coeff k) :
    ∀ k ≤ n, d k = laurentDivCoeff A H k := by
  induction n with
  | zero =>
    intro k hk
    have hk0 : k = 0 := by omega
    subst hk0
    have h0 := hd 0 (le_refl 0)
    have hc0 := sum_mul_laurentDivCoeff A H hH 0
    rw [Finset.sum_range_one] at h0 hc0
    exact mul_left_cancel₀ hH (h0.trans hc0.symm)
  | succ n ih =>
    intro k hk
    rcases lt_or_eq_of_le hk with hlt | rfl
    · exact ih (fun m hm => hd m (by omega)) k (by omega)
    · have ih' := ih (fun m hm => hd m (by omega))
      have h1 := hd (n + 1) (le_refl _)
      have h2 := sum_mul_laurentDivCoeff A H hH (n + 1)
      rw [Finset.sum_range_succ'] at h1 h2
      simp only [Nat.sub_zero] at h1 h2
      have htail : ∑ i ∈ Finset.range (n + 1), H.coeff (i + 1) * d (n + 1 - (i + 1)) =
          ∑ i ∈ Finset.range (n + 1), H.coeff (i + 1) * laurentDivCoeff A H (n + 1 - (i + 1)) :=
        Finset.sum_congr rfl fun i hi => by
          have := Finset.mem_range.mp hi
          rw [ih' (n + 1 - (i + 1)) (by omega)]
      rw [htail] at h1
      have hmul : H.coeff 0 * d (n + 1) = H.coeff 0 * laurentDivCoeff A H (n + 1) :=
        (eq_sub_of_add_eq' h1).trans (eq_sub_of_add_eq' h2).symm
      exact mul_left_cancel₀ hH hmul

theorem laurentDivCoeff_add (A₁ A₂ H : Polynomial K) (hH : H.coeff 0 ≠ 0) (k : ℕ) :
    laurentDivCoeff (A₁ + A₂) H k = laurentDivCoeff A₁ H k + laurentDivCoeff A₂ H k := by
  symm
  refine eq_laurentDivCoeff_of_conv (A := A₁ + A₂)
    (d := fun m => laurentDivCoeff A₁ H m + laurentDivCoeff A₂ H m)
    hH (n := k) (fun m _ => ?_) k (le_refl k)
  simp only [mul_add, Finset.sum_add_distrib, sum_mul_laurentDivCoeff _ H hH, coeff_add]

theorem laurentDivCoeff_smul (c : K) (A H : Polynomial K) (hH : H.coeff 0 ≠ 0) (k : ℕ) :
    laurentDivCoeff (c • A) H k = c * laurentDivCoeff A H k := by
  symm
  refine eq_laurentDivCoeff_of_conv (A := c • A) (d := fun m => c * laurentDivCoeff A H m)
    hH (n := k) (fun m _ => ?_) k (le_refl k)
  have hsum : ∑ j ∈ Finset.range (m + 1), H.coeff j * (c * laurentDivCoeff A H (m - j)) =
      c * ∑ j ∈ Finset.range (m + 1), H.coeff j * laurentDivCoeff A H (m - j) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => by ring
  rw [hsum, sum_mul_laurentDivCoeff A H hH, coeff_smul, smul_eq_mul]

/-- Cancellation of a non-vanishing factor `G` (`G.coeff 0 ≠ 0`) in `laurentDivCoeff`. -/
theorem laurentDivCoeff_mul_right (A H G : Polynomial K) (hH : H.coeff 0 ≠ 0)
    (hG : G.coeff 0 ≠ 0) (k : ℕ) :
    laurentDivCoeff (A * G) (H * G) k = laurentDivCoeff A H k := by
  have hHG : (H * G).coeff 0 ≠ 0 := by rw [mul_coeff_zero]; exact mul_ne_zero hH hG
  symm
  refine eq_laurentDivCoeff_of_conv (A := A * G) (d := laurentDivCoeff A H)
    hHG (n := k) (fun m _ => ?_) k (le_refl k)
  let P : Polynomial K := ∑ r ∈ Finset.range (m + 1), Polynomial.monomial r (laurentDivCoeff A H r)
  have hP : ∀ r ≤ m, P.coeff r = laurentDivCoeff A H r := by
    intro r hr
    simp only [P, finset_sum_coeff, coeff_monomial]
    rw [Finset.sum_eq_single r]
    · simp
    · intro b _ hb; rw [if_neg hb]
    · intro h; exact absurd (Finset.mem_range.mpr (by omega)) h
  have hHP : ∀ s ≤ m, (H * P).coeff s = A.coeff s := by
    intro s hs
    rw [Polynomial.coeff_mul,
      Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => H.coeff i * P.coeff j)]
    calc ∑ j ∈ Finset.range (s + 1), H.coeff j * P.coeff (s - j)
        = ∑ j ∈ Finset.range (s + 1), H.coeff j * laurentDivCoeff A H (s - j) :=
          Finset.sum_congr rfl fun j hj => by rw [hP (s - j) (by omega)]
      _ = A.coeff s := sum_mul_laurentDivCoeff A H hH s
  have hHGP : ((H * G) * P).coeff m = (A * G).coeff m := by
    rw [mul_right_comm H G P, Polynomial.coeff_mul (H * P) G m, Polynomial.coeff_mul A G m,
      Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => (H * P).coeff i * G.coeff j),
      Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => A.coeff i * G.coeff j)]
    exact Finset.sum_congr rfl fun j hj => by
      have := Finset.mem_range.mp hj
      rw [hHP j (by omega)]
  rw [← hHGP, Polynomial.coeff_mul (H * G) P m,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => (H * G).coeff i * P.coeff j)]
  exact Finset.sum_congr rfl fun j _ => by rw [hP (m - j) (by omega)]

/-- Shift by `X^r` in `laurentDivCoeff`: `(A * X^r)` has its `(k + r)`-th quotient coefficient
equal to the `k`-th quotient coefficient of `A`. -/
theorem laurentDivCoeff_mul_X_pow (A H : Polynomial K) (hH : H.coeff 0 ≠ 0) (r k : ℕ) :
    laurentDivCoeff (A * X ^ r) H (k + r) = laurentDivCoeff A H k := by
  symm
  let d : ℕ → K := fun m => if m < r then 0 else laurentDivCoeff A H (m - r)
  have hd_eq : ∀ m ≤ k + r, d m = laurentDivCoeff (A * X ^ r) H m := by
    refine eq_laurentDivCoeff_of_conv (A := A * X ^ r) (d := d) hH (n := k + r) fun m hm => ?_
    by_cases hmr : m < r
    · trans (0 : K)
      · refine Finset.sum_eq_zero fun j hj => ?_
        simp only [d, if_pos (by omega : m - j < r), mul_zero]
      · symm; rw [Polynomial.coeff_mul_X_pow']; exact if_neg (by omega)
    · have hsplit : Finset.range (m + 1) =
          Finset.range (m - r + 1) ∪ Finset.Ico (m - r + 1) (m + 1) := by
        ext j; simp only [Finset.mem_range, Finset.mem_union, Finset.mem_Ico]; omega
      rw [hsplit, Finset.sum_union (by
        rw [Finset.disjoint_left]; intro j hj1 hj2
        simp only [Finset.mem_range, Finset.mem_Ico] at hj1 hj2; omega)]
      have htail0 : ∑ j ∈ Finset.Ico (m - r + 1) (m + 1), H.coeff j * d (m - j) = 0 :=
        Finset.sum_eq_zero fun j hj => by
          have hj' := Finset.mem_Ico.mp hj
          simp only [d, if_pos (by omega : m - j < r), mul_zero]
      rw [htail0, add_zero]
      have hstep1 : ∑ j ∈ Finset.range (m - r + 1), H.coeff j * d (m - j) =
          ∑ j ∈ Finset.range (m - r + 1), H.coeff j * laurentDivCoeff A H (m - r - j) := by
        refine Finset.sum_congr rfl fun j hj => ?_
        have hj' := Finset.mem_range.mp hj
        have hdj : d (m - j) = laurentDivCoeff A H (m - r - j) := by
          dsimp [d]
          rw [if_neg (by omega : ¬ m - j < r)]
          congr 1; omega
        rw [hdj]
      rw [hstep1, sum_mul_laurentDivCoeff A H hH (m - r),
        Polynomial.coeff_mul_X_pow', if_pos (by omega)]
  have hkr := hd_eq (k + r) (le_refl _)
  have hk_lt : ¬ (k + r < r) := by omega
  dsimp [d] at hkr
  rw [if_neg hk_lt, Nat.add_sub_cancel] at hkr
  exact hkr

/-- Factor out `X ^ B.natTrailingDegree` from a polynomial `B`:
`stripTrailingX B` has `(stripTrailingX B).coeff i = B.coeff (i + B.natTrailingDegree)`. -/
noncomputable def stripTrailingX (B : Polynomial K) : Polynomial K :=
  ∑ i ∈ Finset.range (B.natDegree + 1),
    Polynomial.monomial i (B.coeff (i + B.natTrailingDegree))

theorem coeff_stripTrailingX (B : Polynomial K) (i : ℕ) :
    (stripTrailingX B).coeff i = B.coeff (i + B.natTrailingDegree) := by
  simp only [stripTrailingX, finset_sum_coeff, coeff_monomial]
  by_cases hi : i < B.natDegree + 1
  · rw [Finset.sum_eq_single i]
    · simp
    · intro b _ hb; rw [if_neg hb]
    · intro h; exact absurd (Finset.mem_range.mpr hi) h
  · rw [Finset.sum_eq_zero]
    · symm
      exact Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
    · intro b hb
      have hb' := Finset.mem_range.mp hb
      rw [if_neg (by omega)]

theorem stripTrailingX_mul_X_pow (B : Polynomial K) :
    stripTrailingX B * X ^ B.natTrailingDegree = B := by
  ext k
  rw [Polynomial.coeff_mul_X_pow']
  by_cases hk : B.natTrailingDegree ≤ k
  · rw [if_pos hk, coeff_stripTrailingX, Nat.sub_add_cancel hk]
  · rw [if_neg hk]
    symm
    exact Polynomial.coeff_eq_zero_of_lt_natTrailingDegree (by omega)

theorem coeff_zero_stripTrailingX_ne_zero {B : Polynomial K} (hB : B ≠ 0) :
    (stripTrailingX B).coeff 0 ≠ 0 := by
  rw [coeff_stripTrailingX, zero_add]
  exact Polynomial.trailingCoeff_nonzero_iff_nonzero.mpr hB

/-- Constructive residue of `N(X) / D(X) dX` at `p ∈ K` (`D ≠ 0`). -/
noncomputable def polyDivResAt (p : K) (N D : Polynomial K) : K :=
  let A := N.comp (X + C p)
  let B := D.comp (X + C p)
  if B.natTrailingDegree = 0 then 0
  else laurentDivCoeff A (stripTrailingX B) (B.natTrailingDegree - 1)

theorem comp_X_add_C_ne_zero {D : Polynomial K} (hD : D ≠ 0) (p : K) :
    D.comp (X + C p) ≠ 0 := by
  intro h0
  have h1 : (D.comp (X + C p)).comp (X - C p) = 0 := by rw [h0, zero_comp]
  have h2 : (X + C p).comp (X - C p) = (X : Polynomial K) := by simp
  rw [comp_assoc, h2, comp_X] at h1
  exact hD h1

/-- Scale invariance of `polyDivResAt`: multiplying numerator and denominator by any nonzero
polynomial `Q` leaves the residue at `p` unchanged. -/
theorem polyDivResAt_mul_right (p : K) (N : Polynomial K) {D Q : Polynomial K}
    (hD : D ≠ 0) (hQ : Q ≠ 0) :
    polyDivResAt p (N * Q) (D * Q) = polyDivResAt p N D := by
  unfold polyDivResAt
  simp only [mul_comp]
  set A := N.comp (X + C p)
  set B := D.comp (X + C p)
  set E := Q.comp (X + C p)
  have hB : B ≠ 0 := comp_X_add_C_ne_zero hD p
  have hE : E ≠ 0 := comp_X_add_C_ne_zero hQ p
  have htrail : (B * E).natTrailingDegree = B.natTrailingDegree + E.natTrailingDegree :=
    Polynomial.natTrailingDegree_mul hB hE
  have hstrip : stripTrailingX (B * E) = stripTrailingX B * stripTrailingX E := by
    have heq : stripTrailingX (B * E) * X ^ (B * E).natTrailingDegree =
        (stripTrailingX B * stripTrailingX E) * X ^ (B * E).natTrailingDegree := by
      conv_lhs => rw [stripTrailingX_mul_X_pow]
      rw [htrail, pow_add]
      calc B * E
          = (stripTrailingX B * X ^ B.natTrailingDegree) *
              (stripTrailingX E * X ^ E.natTrailingDegree) := by
                rw [stripTrailingX_mul_X_pow, stripTrailingX_mul_X_pow]
        _ = (stripTrailingX B * stripTrailingX E) *
              (X ^ B.natTrailingDegree * X ^ E.natTrailingDegree) := by ring
    exact mul_right_cancel₀ (pow_ne_zero _ X_ne_zero) heq
  have hAE : A * E = (A * stripTrailingX E) * X ^ E.natTrailingDegree := by
    calc A * E = A * (stripTrailingX E * X ^ E.natTrailingDegree) := by
          rw [stripTrailingX_mul_X_pow]
      _ = (A * stripTrailingX E) * X ^ E.natTrailingDegree := by ring
  have hHB : (stripTrailingX B).coeff 0 ≠ 0 := coeff_zero_stripTrailingX_ne_zero hB
  have hHE : (stripTrailingX E).coeff 0 ≠ 0 := coeff_zero_stripTrailingX_ne_zero hE
  have hHBE : (stripTrailingX B * stripTrailingX E).coeff 0 ≠ 0 := by
    rw [mul_coeff_zero]; exact mul_ne_zero hHB hHE
  rw [htrail, hstrip, hAE]
  by_cases hm : B.natTrailingDegree = 0
  · rw [hm, zero_add, if_pos rfl]
    by_cases hr : E.natTrailingDegree = 0
    · rw [hr, if_pos rfl]
    · rw [if_neg hr]
      have hd : ∀ s ≤ E.natTrailingDegree - 1,
          (∑ j ∈ Finset.range (s + 1),
            (stripTrailingX B * stripTrailingX E).coeff j * (fun _ : ℕ => (0 : K)) (s - j)) =
          ((A * stripTrailingX E) * X ^ E.natTrailingDegree).coeff s := by
        intro s hs
        simp only [mul_zero, Finset.sum_const_zero]
        symm
        rw [Polynomial.coeff_mul_X_pow']
        exact if_neg (by omega)
      exact (eq_laurentDivCoeff_of_conv (A := (A * stripTrailingX E) * X ^ E.natTrailingDegree)
        (d := fun _ => 0) hHBE hd _ (le_refl _)).symm
  · have hmr : B.natTrailingDegree + E.natTrailingDegree ≠ 0 := by omega
    rw [if_neg hmr, if_neg hm]
    have hidx : B.natTrailingDegree + E.natTrailingDegree - 1 =
        (B.natTrailingDegree - 1) + E.natTrailingDegree := by omega
    rw [hidx, laurentDivCoeff_mul_X_pow _ _ hHBE,
      laurentDivCoeff_mul_right A (stripTrailingX B) (stripTrailingX E) hHB hHE]

/-- **Constructive residue `resAt p f` of a rational differential `f(X) dX` at `p ∈ K`.** -/
noncomputable def resAt (p : K) (f : RatFunc K) : K :=
  polyDivResAt p f.num f.denom

theorem resAt_mk_algebraMap (p : K) (N : Polynomial K) {D : Polynomial K} (hD : D ≠ 0) :
    resAt p (algebraMap (Polynomial K) (RatFunc K) N /
      algebraMap (Polynomial K) (RatFunc K) D) = polyDivResAt p N D := by
  set f := algebraMap (Polynomial K) (RatFunc K) N /
      algebraMap (Polynomial K) (RatFunc K) D
  have hfD : f.denom ≠ 0 := RatFunc.denom_ne_zero f
  have heq_rf : algebraMap (Polynomial K) (RatFunc K) f.num /
      algebraMap (Polynomial K) (RatFunc K) f.denom =
      algebraMap (Polynomial K) (RatFunc K) N /
      algebraMap (Polynomial K) (RatFunc K) D := RatFunc.num_div_denom f
  have hD_rf : algebraMap (Polynomial K) (RatFunc K) D ≠ 0 :=
    (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective (Polynomial K) (RatFunc K))).mpr hD
  have hfD_rf : algebraMap (Polynomial K) (RatFunc K) f.denom ≠ 0 :=
    (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective (Polynomial K) (RatFunc K))).mpr hfD
  have hcross_rf : algebraMap (Polynomial K) (RatFunc K) (f.num * D) =
      algebraMap (Polynomial K) (RatFunc K) (N * f.denom) := by
    rw [map_mul, map_mul]
    exact (div_eq_div_iff hfD_rf hD_rf).mp heq_rf
  have hcross : f.num * D = N * f.denom :=
    FaithfulSMul.algebraMap_injective (Polynomial K) (RatFunc K) hcross_rf
  calc resAt p f = polyDivResAt p f.num f.denom := rfl
    _ = polyDivResAt p (f.num * D) (f.denom * D) := (polyDivResAt_mul_right p f.num hfD hD).symm
    _ = polyDivResAt p (N * f.denom) (D * f.denom) := by rw [hcross, mul_comm f.denom D]
    _ = polyDivResAt p N D := polyDivResAt_mul_right p N hD hfD

/-- `resAt p : RatFunc K →ₗ[K] K` is `K`-linear on all of `RatFunc K`. -/
noncomputable def resAtLinear (p : K) : RatFunc K →ₗ[K] K where
  toFun := resAt p
  map_add' f g := by
    have hfD := RatFunc.denom_ne_zero f
    have hgD := RatFunc.denom_ne_zero g
    have hfgD : f.denom * g.denom ≠ 0 := mul_ne_zero hfD hgD
    have hf_eq := (RatFunc.num_div_denom f).symm
    have hg_eq := (RatFunc.num_div_denom g).symm
    have hfD_rf : algebraMap (Polynomial K) (RatFunc K) f.denom ≠ 0 :=
      (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective _ _)).mpr hfD
    have hgD_rf : algebraMap (Polynomial K) (RatFunc K) g.denom ≠ 0 :=
      (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective _ _)).mpr hgD
    have hsum : f + g = algebraMap (Polynomial K) (RatFunc K) (f.num * g.denom + g.num * f.denom) /
        algebraMap (Polynomial K) (RatFunc K) (f.denom * g.denom) := by
      conv_lhs => rw [hf_eq, hg_eq]
      rw [div_add_div _ _ hfD_rf hgD_rf, ← map_mul, ← map_mul, ← map_add, ← map_mul,
        mul_comm f.denom g.num]
    rw [hsum, resAt_mk_algebraMap p _ hfgD]
    have h1 : resAt p f = polyDivResAt p (f.num * g.denom) (f.denom * g.denom) :=
      (polyDivResAt_mul_right p f.num hfD hgD).symm
    have h2 : resAt p g = polyDivResAt p (g.num * f.denom) (f.denom * g.denom) := by
      rw [mul_comm f.denom g.denom]
      exact (polyDivResAt_mul_right p g.num hgD hfD).symm
    rw [h1, h2]
    unfold polyDivResAt
    simp only [add_comp]
    split_ifs with ht
    · ring
    · exact laurentDivCoeff_add _ _ _
        (coeff_zero_stripTrailingX_ne_zero (comp_X_add_C_ne_zero hfgD p)) _
  map_smul' c f := by
    have hfD := RatFunc.denom_ne_zero f
    have hsmul : c • f = algebraMap (Polynomial K) (RatFunc K) (c • f.num) /
        algebraMap (Polynomial K) (RatFunc K) f.denom := by
      conv_lhs => rw [← RatFunc.num_div_denom f]
      rw [algebraMap_smul_poly, smul_div_assoc]
    rw [hsmul, resAt_mk_algebraMap p _ hfD]
    simp only [RingHom.id_apply, smul_eq_mul, resAt, polyDivResAt]
    have hsc : (c • f.num).comp (X + C p) = c • (f.num.comp (X + C p)) := by
      rw [Polynomial.smul_eq_C_mul, mul_comp, C_comp, ← Polynomial.smul_eq_C_mul]
    rw [hsc]
    split_ifs with ht
    · ring
    · exact laurentDivCoeff_smul c _ _
        (coeff_zero_stripTrailingX_ne_zero (comp_X_add_C_ne_zero hfD p)) _

/-- Constructive residue at `∞` (`dz = -du/u²` at `u = 1/X`):
minus the `X⁻¹` coefficient of `N / D` for monic `D`. -/
noncomputable def polyDivResInfty (N D : Polynomial K) : K :=
  if D.natDegree = 0 then 0 else -((N %ₘ D).coeff (D.natDegree - 1))

theorem modByMonic_mul_monic (N : Polynomial K) {D Q : Polynomial K}
    (hD : D.Monic) (hQ : Q.Monic) :
    (N * Q) %ₘ (D * Q) = (N %ₘ D) * Q := by
  have hDQ : (D * Q).Monic := hD.mul hQ
  have hsub : ((N * Q) - (N %ₘ D) * Q) %ₘ (D * Q) = 0 := by
    rw [Polynomial.modByMonic_eq_zero_iff_dvd hDQ]
    refine ⟨N /ₘ D, ?_⟩
    have hdiv := Polynomial.modByMonic_add_div N hD
    calc N * Q - (N %ₘ D) * Q
        = (N - N %ₘ D) * Q := by ring
      _ = (D * (N /ₘ D)) * Q := by
          have : N - N %ₘ D = D * (N /ₘ D) := (eq_sub_iff_add_eq'.mpr hdiv).symm
          rw [this]
      _ = (D * Q) * (N /ₘ D) := by ring
  have hrem_self : ((N %ₘ D) * Q) %ₘ (D * Q) = (N %ₘ D) * Q := by
    rw [Polynomial.modByMonic_eq_self_iff hDQ]
    by_cases hrem : N %ₘ D = 0
    · simp only [hrem, zero_mul, Polynomial.degree_zero,
        Polynomial.degree_eq_natDegree hDQ.ne_zero]
      exact WithBot.bot_lt_coe _
    · rw [Polynomial.degree_mul, Polynomial.degree_mul,
          Polynomial.degree_eq_natDegree hQ.ne_zero]
      exact WithBot.add_lt_add_right WithBot.coe_ne_bot (Polynomial.degree_modByMonic_lt N hD)
  have hdecomp : N * Q = (N * Q - (N %ₘ D) * Q) + (N %ₘ D) * Q := by ring
  conv_lhs => rw [hdecomp]
  rw [Polynomial.add_modByMonic, hsub, zero_add, hrem_self]

theorem polyDivResInfty_mul_monic (N : Polynomial K) {D Q : Polynomial K}
    (hD : D.Monic) (hQ : Q.Monic) :
    polyDivResInfty (N * Q) (D * Q) = polyDivResInfty N D := by
  have hDQ : (D * Q).Monic := hD.mul hQ
  unfold polyDivResInfty
  rw [Polynomial.natDegree_mul hD.ne_zero hQ.ne_zero, modByMonic_mul_monic N hD hQ]
  by_cases hd0 : D.natDegree = 0
  · have hD1 : D = 1 := Polynomial.eq_one_of_monic_natDegree_zero hD hd0
    subst hD1
    simp [Polynomial.modByMonic_one]
  · have hdc0 : D.natDegree + Q.natDegree ≠ 0 := by omega
    rw [if_neg hdc0, if_neg hd0]
    congr 1
    set R := N %ₘ D
    by_cases hR : R = 0
    · simp [hR]
    · have hRdeg : R.natDegree < D.natDegree := by
        have hlt := Polynomial.degree_modByMonic_lt N hD
        rw [Polynomial.degree_eq_natDegree hR, Polynomial.degree_eq_natDegree hD.ne_zero] at hlt
        exact_mod_cast hlt
      rw [Polynomial.coeff_mul]
      rw [Finset.sum_eq_single (D.natDegree - 1, Q.natDegree)]
      · have hlead : Q.coeff Q.natDegree = 1 := hQ.leadingCoeff
        rw [hlead, mul_one]
      · rintro ⟨i, j⟩ hij hne
        rw [Finset.mem_antidiagonal] at hij
        by_cases hi : D.natDegree ≤ i
        · rw [Polynomial.coeff_eq_zero_of_natDegree_lt (lt_of_lt_of_le hRdeg hi), zero_mul]
        · have hne' : ¬ (i = D.natDegree - 1 ∧ j = Q.natDegree) :=
            fun h => hne (Prod.ext h.1 h.2)
          have hj : Q.natDegree < j := by omega
          rw [Polynomial.coeff_eq_zero_of_natDegree_lt hj, mul_zero]
      · intro hmem
        exfalso; apply hmem
        rw [Finset.mem_antidiagonal]; omega

/-- **Constructive residue at `∞` (`resInfty f`) of `f(X) dX` on `RatFunc K`.** -/
noncomputable def resInfty (f : RatFunc K) : K :=
  polyDivResInfty f.num f.denom

theorem resInfty_mk_monic (N : Polynomial K) {D : Polynomial K} (hD : D.Monic) :
    resInfty (algebraMap (Polynomial K) (RatFunc K) N /
      algebraMap (Polynomial K) (RatFunc K) D) = polyDivResInfty N D := by
  set f := algebraMap (Polynomial K) (RatFunc K) N /
      algebraMap (Polynomial K) (RatFunc K) D
  have hfM : f.denom.Monic := RatFunc.monic_denom f
  have hD_rf : algebraMap (Polynomial K) (RatFunc K) D ≠ 0 :=
    (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective _ _)).mpr hD.ne_zero
  have hfD_rf : algebraMap (Polynomial K) (RatFunc K) f.denom ≠ 0 :=
    (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective _ _)).mpr hfM.ne_zero
  have hcross_rf : algebraMap (Polynomial K) (RatFunc K) (f.num * D) =
      algebraMap (Polynomial K) (RatFunc K) (N * f.denom) := by
    rw [map_mul, map_mul]
    exact (div_eq_div_iff hfD_rf hD_rf).mp (RatFunc.num_div_denom f)
  have hcross : f.num * D = N * f.denom :=
    FaithfulSMul.algebraMap_injective _ _ hcross_rf
  calc resInfty f = polyDivResInfty f.num f.denom := rfl
    _ = polyDivResInfty (f.num * D) (f.denom * D) := (polyDivResInfty_mul_monic f.num hfM hD).symm
    _ = polyDivResInfty (N * f.denom) (D * f.denom) := by rw [hcross, mul_comm f.denom D]
    _ = polyDivResInfty N D := polyDivResInfty_mul_monic N hD hfM

/-- `resInfty : RatFunc K →ₗ[K] K` is `K`-linear on all of `RatFunc K`. -/
noncomputable def resInftyLinear : RatFunc K →ₗ[K] K where
  toFun := resInfty
  map_add' f g := by
    have hfM := RatFunc.monic_denom f
    have hgM := RatFunc.monic_denom g
    have hfgM : (f.denom * g.denom).Monic := hfM.mul hgM
    have hfD_rf : algebraMap (Polynomial K) (RatFunc K) f.denom ≠ 0 :=
      (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective _ _)).mpr hfM.ne_zero
    have hgD_rf : algebraMap (Polynomial K) (RatFunc K) g.denom ≠ 0 :=
      (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective _ _)).mpr hgM.ne_zero
    have hsum : f + g = algebraMap (Polynomial K) (RatFunc K) (f.num * g.denom + g.num * f.denom) /
        algebraMap (Polynomial K) (RatFunc K) (f.denom * g.denom) := by
      conv_lhs => rw [← RatFunc.num_div_denom f, ← RatFunc.num_div_denom g]
      rw [div_add_div _ _ hfD_rf hgD_rf, ← map_mul, ← map_mul, ← map_add, ← map_mul,
        mul_comm f.denom g.num]
    rw [hsum, resInfty_mk_monic _ hfgM]
    have h1 : resInfty f = polyDivResInfty (f.num * g.denom) (f.denom * g.denom) :=
      (polyDivResInfty_mul_monic f.num hfM hgM).symm
    have h2 : resInfty g = polyDivResInfty (g.num * f.denom) (f.denom * g.denom) := by
      rw [mul_comm f.denom g.denom]
      exact (polyDivResInfty_mul_monic g.num hgM hfM).symm
    rw [h1, h2]
    unfold polyDivResInfty
    split_ifs with hd
    · ring
    · rw [Polynomial.add_modByMonic, coeff_add]; ring
  map_smul' c f := by
    have hfM := RatFunc.monic_denom f
    have hsmul : c • f = algebraMap (Polynomial K) (RatFunc K) (c • f.num) /
        algebraMap (Polynomial K) (RatFunc K) f.denom := by
      conv_lhs => rw [← RatFunc.num_div_denom f]
      rw [algebraMap_smul_poly, smul_div_assoc]
    rw [hsmul, resInfty_mk_monic _ hfM]
    simp only [RingHom.id_apply, smul_eq_mul, resInfty, polyDivResInfty]
    split_ifs with hd
    · ring
    · rw [Polynomial.smul_modByMonic, coeff_smul, smul_eq_mul]; ring

/-! ### Residues on Polynomials, Simple Poles, and Higher Poles -/

theorem resAt_algebraMap (p : K) (P : Polynomial K) :
    resAt p (algebraMap (Polynomial K) (RatFunc K) P) = 0 := by
  have heq : algebraMap (Polynomial K) (RatFunc K) P =
      algebraMap (Polynomial K) (RatFunc K) P / algebraMap (Polynomial K) (RatFunc K) 1 := by
    simp
  rw [heq, resAt_mk_algebraMap p P one_ne_zero]
  simp [polyDivResAt]

theorem resInfty_algebraMap (P : Polynomial K) :
    resInfty (algebraMap (Polynomial K) (RatFunc K) P) = 0 := by
  have heq : algebraMap (Polynomial K) (RatFunc K) P =
      algebraMap (Polynomial K) (RatFunc K) P / algebraMap (Polynomial K) (RatFunc K) 1 := by
    simp
  rw [heq, resInfty_mk_monic P Polynomial.monic_one]
  simp [polyDivResInfty]

theorem resAt_inv_X_sub_C [DecidableEq K] (p a : K) :
    resAt p ((RatFunc.X - RatFunc.C a)⁻¹) = if p = a then 1 else 0 := by
  have hXa : X - C a ≠ 0 := Polynomial.X_sub_C_ne_zero a
  have hrf : (RatFunc.X - RatFunc.C a)⁻¹ =
      algebraMap (Polynomial K) (RatFunc K) 1 /
      algebraMap (Polynomial K) (RatFunc K) (X - C a) := by
    rw [map_one, map_sub, RatFunc.algebraMap_X, RatFunc.algebraMap_C, one_div]
  rw [hrf, resAt_mk_algebraMap p 1 hXa]
  by_cases hpa : p = a
  · subst hpa
    rw [if_pos rfl]
    unfold polyDivResAt
    simp only [one_comp, sub_comp, X_comp, C_comp]
    have hx : X + C p - C p = (X : Polynomial K) := by ring
    rw [hx, Polynomial.natTrailingDegree_X]
    simp only [one_ne_zero, if_false, Nat.sub_self]
    have hsx : stripTrailingX (X : Polynomial K) = 1 := by
      have := stripTrailingX_mul_X_pow (X : Polynomial K)
      rw [Polynomial.natTrailingDegree_X, pow_one] at this
      exact mul_right_cancel₀ X_ne_zero (this.trans (one_mul X).symm)
    rw [hsx]
    simp [laurentDivCoeff]
  · rw [if_neg hpa]
    unfold polyDivResAt
    simp only [one_comp, sub_comp, X_comp, C_comp]
    have hc0 : (X + C p - C a).coeff 0 ≠ 0 := by
      have : X + C p - C a = X + C (p - a) := by rw [map_sub]; ring
      rw [this]; simp [sub_ne_zero.mpr hpa]
    have htr : (X + C p - C a).natTrailingDegree = 0 :=
      Polynomial.natTrailingDegree_eq_zero_of_constantCoeff_ne_zero hc0
    rw [if_pos htr]

theorem resInfty_inv_X_sub_C (a : K) :
    resInfty ((RatFunc.X - RatFunc.C a)⁻¹) = -1 := by
  have hM : (X - C a).Monic := Polynomial.monic_X_sub_C a
  have hrf : (RatFunc.X - RatFunc.C a)⁻¹ =
      algebraMap (Polynomial K) (RatFunc K) 1 /
      algebraMap (Polynomial K) (RatFunc K) (X - C a) := by
    rw [map_one, map_sub, RatFunc.algebraMap_X, RatFunc.algebraMap_C, one_div]
  rw [hrf, resInfty_mk_monic 1 hM]
  unfold polyDivResInfty
  rw [Polynomial.natDegree_X_sub_C]
  simp only [one_ne_zero, if_false, Nat.sub_self]
  have hmod : (1 : Polynomial K) %ₘ (X - C a) = 1 :=
    Polynomial.modByMonic_eq_self_iff hM |>.mpr (by
      rw [Polynomial.degree_one, Polynomial.degree_X_sub_C]
      exact WithBot.coe_lt_coe.mpr zero_lt_one)
  rw [hmod, coeff_one_zero]

theorem resAt_inv_X_sub_C_pow_succ_succ (p a : K) (m : ℕ) :
    resAt p (((RatFunc.X - RatFunc.C a) ^ (m + 2))⁻¹) = 0 := by
  have hD : (X - C a) ^ (m + 2) ≠ 0 := pow_ne_zero _ (Polynomial.X_sub_C_ne_zero a)
  have hrf : ((RatFunc.X - RatFunc.C a) ^ (m + 2))⁻¹ =
      algebraMap (Polynomial K) (RatFunc K) 1 /
      algebraMap (Polynomial K) (RatFunc K) ((X - C a) ^ (m + 2)) := by
    rw [map_one, map_pow, map_sub, RatFunc.algebraMap_X, RatFunc.algebraMap_C, one_div]
  rw [hrf, resAt_mk_algebraMap p 1 hD]
  unfold polyDivResAt
  simp only [one_comp, pow_comp, sub_comp, X_comp, C_comp]
  by_cases hpa : p = a
  · subst hpa
    have hx : (X + C p - C p) ^ (m + 2) = (X : Polynomial K) ^ (m + 2) := by ring
    rw [hx, Polynomial.natTrailingDegree_X_pow]
    simp only [Nat.add_eq_zero, OfNat.ofNat_ne_zero, and_false, if_false]
    have hsx : stripTrailingX ((X : Polynomial K) ^ (m + 2)) = 1 := by
      have := stripTrailingX_mul_X_pow ((X : Polynomial K) ^ (m + 2))
      rw [Polynomial.natTrailingDegree_X_pow] at this
      exact mul_right_cancel₀ (pow_ne_zero _ X_ne_zero) (this.trans (one_mul _).symm)
    rw [hsx]
    have hd : ∀ s ≤ m + 1,
        (∑ j ∈ Finset.range (s + 1), (1 : Polynomial K).coeff j * (fun k => if k = 0 then (1 : K) else 0) (s - j)) =
        (1 : Polynomial K).coeff s := by
      intro s _
      rw [Finset.sum_eq_single 0]
      · simp [Polynomial.coeff_one]
      · intro b _ hb
        have hb0 : (1 : Polynomial K).coeff b = 0 := by
          rw [Polynomial.coeff_one, if_neg hb]
        rw [hb0, zero_mul]
      · simp
    have heq := eq_laurentDivCoeff_of_conv (A := (1 : Polynomial K))
      (d := fun k => if k = 0 then (1 : K) else 0)
      (by simp : (1 : Polynomial K).coeff 0 ≠ 0) hd (m + 1) (le_refl _)
    have hidx : m + 2 - 1 = m + 1 := by omega
    rw [hidx, ← heq]
    simp
  · have hpow0 : ∀ n : ℕ, ((X + C (p - a)) ^ n).coeff 0 = (p - a) ^ n := by
      intro n
      induction n with
      | zero => simp
      | succ n ih =>
        rw [pow_succ, mul_coeff_zero, ih]
        simp [pow_succ]
    have hc0 : ((X + C p - C a) ^ (m + 2)).coeff 0 ≠ 0 := by
      have hP : (X + C p - C a) ^ (m + 2) = (X + C (p - a)) ^ (m + 2) := by
        congr 1; rw [map_sub]; ring
      rw [hP, hpow0]
      exact pow_ne_zero _ (sub_ne_zero.mpr hpa)
    have htr : ((X + C p - C a) ^ (m + 2)).natTrailingDegree = 0 :=
      Polynomial.natTrailingDegree_eq_zero_of_constantCoeff_ne_zero hc0
    exact if_pos htr

theorem resInfty_inv_X_sub_C_pow_succ_succ (a : K) (m : ℕ) :
    resInfty (((RatFunc.X - RatFunc.C a) ^ (m + 2))⁻¹) = 0 := by
  have hM : ((X - C a) ^ (m + 2)).Monic := (Polynomial.monic_X_sub_C a).pow (m + 2)
  have hrf : ((RatFunc.X - RatFunc.C a) ^ (m + 2))⁻¹ =
      algebraMap (Polynomial K) (RatFunc K) 1 /
      algebraMap (Polynomial K) (RatFunc K) ((X - C a) ^ (m + 2)) := by
    rw [map_one, map_pow, map_sub, RatFunc.algebraMap_X, RatFunc.algebraMap_C, one_div]
  rw [hrf, resInfty_mk_monic 1 hM]
  unfold polyDivResInfty
  have hdeg : ((X - C a) ^ (m + 2)).natDegree = m + 2 := by
    rw [Polynomial.natDegree_pow, Polynomial.natDegree_X_sub_C, mul_one]
  rw [hdeg]
  simp only [Nat.add_eq_zero, OfNat.ofNat_ne_zero, and_false, if_false]
  have hmod : (1 : Polynomial K) %ₘ ((X - C a) ^ (m + 2)) = 1 :=
    Polynomial.modByMonic_eq_self_iff hM |>.mpr (by
      rw [Polynomial.degree_one, Polynomial.degree_eq_natDegree hM.ne_zero, hdeg]
      exact WithBot.coe_lt_coe.mpr (Nat.zero_lt_succ (m + 1)))
  rw [hmod]
  have hidx : m + 2 - 1 = m + 1 := by omega
  rw [hidx]
  simp [Polynomial.coeff_one]

/-! ### Partial-Fraction Submodule & Global Residue-Sum-Zero Theorem -/

/-- The `K`-submodule `polarSubmodule S ≤ RatFunc K` of all rational functions with poles
contained in `S : Finset K` (generated by all polynomials `K[X]` and all polar powers
`((X - C a)^(n+1))⁻¹` for `a ∈ S`, `n : ℕ`). -/
noncomputable def polarSubmodule (S : Finset K) : Submodule K (RatFunc K) :=
  Submodule.span K
    (Set.range (algebraMap (Polynomial K) (RatFunc K)) ∪
      {f : RatFunc K | ∃ a ∈ S, ∃ n : ℕ, f = ((RatFunc.X - RatFunc.C a) ^ (n + 1))⁻¹})

/-- Local pole expansion at a single point `a ∈ S`: every `N / (X - C a)^m` lies in
`polarSubmodule S`. -/
theorem div_X_sub_C_pow_mem_polarSubmodule {S : Finset K} {a : K} (ha : a ∈ S) :
    ∀ (m : ℕ) (N : Polynomial K),
      algebraMap (Polynomial K) (RatFunc K) N /
        algebraMap (Polynomial K) (RatFunc K) ((X - C a) ^ m) ∈ polarSubmodule S
  | 0, N => by
    simp only [pow_zero, map_one, div_one]
    exact Submodule.subset_span (Set.mem_union_left _ ⟨N, rfl⟩)
  | m + 1, N => by
    have hM : (X - C a).Monic := Polynomial.monic_X_sub_C a
    -- Write `N = C c + (X - C a) * Q` where `Q = N /ₘ (X - C a)` and `N %ₘ (X - C a) = C c`.
    set Q := N /ₘ (X - C a)
    set R := N %ₘ (X - C a)
    have hR_eq : R = C (R.coeff 0) := by
      by_cases hR0 : R = 0
      · simp [hR0]
      · refine Polynomial.eq_C_of_natDegree_eq_zero ?_
        have hlt := Polynomial.degree_modByMonic_lt N hM
        rw [Polynomial.degree_eq_natDegree hR0, Polynomial.degree_X_sub_C] at hlt
        have hlt_nat : R.natDegree < 1 := by exact_mod_cast hlt
        omega
    have hN_eq : N = C (R.coeff 0) + (X - C a) * Q := by
      have hdiv : N = R + (X - C a) * Q := (Polynomial.modByMonic_add_div N hM).symm
      rwa [hR_eq] at hdiv
    have hlin_ne : algebraMap (Polynomial K) (RatFunc K) (X - C a) ≠ 0 :=
      (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective _ _)).mpr hM.ne_zero
    have hpow_ne : algebraMap (Polynomial K) (RatFunc K) ((X - C a) ^ m) ≠ 0 :=
      (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective _ _)).mpr (hM.pow m).ne_zero
    have hsplit : algebraMap (Polynomial K) (RatFunc K) N /
        algebraMap (Polynomial K) (RatFunc K) ((X - C a) ^ (m + 1)) =
        (R.coeff 0) • (((RatFunc.X - RatFunc.C a) ^ (m + 1))⁻¹) +
          algebraMap (Polynomial K) (RatFunc K) Q /
            algebraMap (Polynomial K) (RatFunc K) ((X - C a) ^ m) := by
      rw [hN_eq, pow_succ', map_add, map_mul, map_mul, add_div]
      congr 1
      · have hC_smul : C (R.coeff 0) = (R.coeff 0) • (1 : Polynomial K) := by
          rw [Polynomial.smul_eq_C_mul, mul_one]
        have hpow_rf : algebraMap (Polynomial K) (RatFunc K) ((X - C a) * (X - C a) ^ m) =
            (RatFunc.X - RatFunc.C a) ^ (m + 1) := by
          rw [← pow_succ', map_pow, map_sub, RatFunc.algebraMap_X, RatFunc.algebraMap_C]
        rw [← map_mul (algebraMap _ _) (X - C a) ((X - C a) ^ m), hC_smul, algebraMap_smul_poly,
          map_one, hpow_rf, smul_div_assoc, one_div]
      · rw [mul_div_mul_left _ _ hlin_ne]
    rw [hsplit]
    refine Submodule.add_mem _ (Submodule.smul_mem _ _ ?_) (div_X_sub_C_pow_mem_polarSubmodule ha m Q)
    exact Submodule.subset_span (Set.mem_union_right _ ⟨a, ha, m, rfl⟩)

/-- **Bezout Partial-Fraction Theorem:** every rational function `f : RatFunc K` whose denominator
divides a product of powers `∏ a ∈ S, (X - C a)^(e a)` lies in `polarSubmodule S`. -/
theorem mem_polarSubmodule_of_denom_dvd [DecidableEq K] (S : Finset K) (f : RatFunc K)
    (e : K → ℕ) (hdvd : f.denom ∣ ∏ a ∈ S, (X - C a) ^ (e a)) :
    f ∈ polarSubmodule S := by
  obtain ⟨G, hG⟩ := hdvd
  have hfD_rf : algebraMap (Polynomial K) (RatFunc K) f.denom ≠ 0 :=
    (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective _ _)).mpr (RatFunc.denom_ne_zero f)
  have hprod_ne : (∏ a ∈ S, (X - C a) ^ (e a)) ≠ 0 :=
    Finset.prod_ne_zero_iff.mpr fun a _ => pow_ne_zero _ (Polynomial.X_sub_C_ne_zero a)
  have hG_ne : G ≠ 0 := fun h0 => by rw [h0, mul_zero] at hG; exact hprod_ne hG
  have hG_rf : algebraMap (Polynomial K) (RatFunc K) G ≠ 0 :=
    (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective _ _)).mpr hG_ne
  have hf_rew : f = algebraMap (Polynomial K) (RatFunc K) (f.num * G) /
      algebraMap (Polynomial K) (RatFunc K) (∏ a ∈ S, (X - C a) ^ (e a)) := by
    conv_lhs => rw [← RatFunc.num_div_denom f]
    rw [hG, map_mul, map_mul, mul_div_mul_right _ _ hG_rf]
  rw [hf_rew]
  -- Induct over `T ⊆ S` to split `N / ∏_{a ∈ T} (X - C a)^(e a)` via Bezout coprimality.
  suffices hT : ∀ (T : Finset K), T ⊆ S → ∀ (N : Polynomial K),
      algebraMap (Polynomial K) (RatFunc K) N /
        algebraMap (Polynomial K) (RatFunc K) (∏ a ∈ T, (X - C a) ^ (e a)) ∈ polarSubmodule S from
    hT S (Finset.Subset.refl S) (f.num * G)
  intro T
  induction T using Finset.induction_on with
  | empty =>
    intro _ N
    simp only [Finset.prod_empty, map_one, div_one]
    exact Submodule.subset_span (Set.mem_union_left _ ⟨N, rfl⟩)
  | @insert a T haT ih =>
    intro hTS N
    have haS : a ∈ S := hTS (Finset.mem_insert_self a T)
    have hTS' : T ⊆ S := Finset.Subset.trans (Finset.subset_insert a T) hTS
    set P₁ : Polynomial K := (X - C a) ^ (e a)
    set P₂ : Polynomial K := ∏ b ∈ T, (X - C b) ^ (e b)
    have hcop : IsCoprime P₁ P₂ := by
      refine IsCoprime.prod_right fun b hb => ?_
      have hab : a ≠ b := fun h => haT (h ▸ hb)
      exact (Polynomial.isCoprime_X_sub_C_of_isUnit_sub
        (isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr hab))).pow
    obtain ⟨U, V, hUV⟩ := hcop
    have hP₁_rf : algebraMap (Polynomial K) (RatFunc K) P₁ ≠ 0 :=
      (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective _ _)).mpr
        (pow_ne_zero _ (Polynomial.X_sub_C_ne_zero a))
    have hP₂_rf : algebraMap (Polynomial K) (RatFunc K) P₂ ≠ 0 :=
      (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective _ _)).mpr
        (Finset.prod_ne_zero_iff.mpr fun b _ => pow_ne_zero _ (Polynomial.X_sub_C_ne_zero b))
    have hbez : algebraMap (Polynomial K) (RatFunc K) N /
        algebraMap (Polynomial K) (RatFunc K) (∏ b ∈ insert a T, (X - C b) ^ (e b)) =
        algebraMap (Polynomial K) (RatFunc K) (N * V) /
          algebraMap (Polynomial K) (RatFunc K) P₁ +
        algebraMap (Polynomial K) (RatFunc K) (N * U) /
          algebraMap (Polynomial K) (RatFunc K) P₂ := by
      rw [Finset.prod_insert haT]
      change algebraMap (Polynomial K) (RatFunc K) N /
          algebraMap (Polynomial K) (RatFunc K) (P₁ * P₂) = _
      have hN1 : N = N * V * P₂ + N * U * P₁ := by
        calc N = N * 1 := (mul_one N).symm
          _ = N * (U * P₁ + V * P₂) := by rw [hUV]
          _ = N * V * P₂ + N * U * P₁ := by ring
      conv_lhs => rw [hN1]
      rw [map_add, map_mul (algebraMap _ _) (N * V) P₂, map_mul (algebraMap _ _) (N * U) P₁,
        map_mul (algebraMap _ _) P₁ P₂, add_div, mul_div_mul_right _ _ hP₂_rf,
        mul_comm (algebraMap _ _ P₁) (algebraMap _ _ P₂), mul_div_mul_right _ _ hP₁_rf]
    rw [hbez]
    exact Submodule.add_mem _ (div_X_sub_C_pow_mem_polarSubmodule haS (e a) (N * V))
      (ih hTS' (N * U))

/-- **Global Residue-Sum-Zero Theorem on `ℙ¹(K)` (`sum_resAt_add_resInfty_eq_zero`):**
For every rational differential `f(X) dX` with `f ∈ polarSubmodule S` (`S : Finset K`),
the sum of finite residues over `S` plus the residue at `∞` vanishes identically:
  `∑ p ∈ S, resAt p f + resInfty f = 0`. -/
theorem sum_resAt_add_resInfty_eq_zero [DecidableEq K] (S : Finset K)
    {f : RatFunc K} (hf : f ∈ polarSubmodule S) :
    (∑ p ∈ S, resAt p f) + resInfty f = 0 := by
  let totalRes : RatFunc K →ₗ[K] K :=
    (∑ p ∈ S, resAtLinear p) + resInftyLinear
  have hEval : ∀ g : RatFunc K, totalRes g = (∑ p ∈ S, resAt p g) + resInfty g := by
    intro g
    simp [totalRes, LinearMap.add_apply, LinearMap.sum_apply, resAtLinear, resInftyLinear]
  rw [← hEval f]
  refine Submodule.span_induction (p := fun g _ => totalRes g = 0)
    (fun g hg => ?_) (map_zero totalRes)
    (fun g₁ g₂ _ _ h₁ h₂ => by (try dsimp only); rw [map_add, h₁, h₂, add_zero])
    (fun c g _ h => by (try dsimp only); rw [map_smul, h, smul_eq_mul, mul_zero]) hf
  rcases hg with ⟨P, rfl⟩ | ⟨a, haS, n, rfl⟩
  · rw [hEval]
    simp [resAt_algebraMap, resInfty_algebraMap]
  · rw [hEval]
    cases n with
    | zero =>
      simp only [Nat.zero_add, pow_one, resAt_inv_X_sub_C, resInfty_inv_X_sub_C]
      rw [Finset.sum_ite_eq' S a (fun _ => (1 : K)), if_pos haS, add_neg_cancel]
    | succ m =>
      simp [resAt_inv_X_sub_C_pow_succ_succ, resInfty_inv_X_sub_C_pow_succ_succ]

/-- Corollary via denominator divisibility: if `f.denom ∣ ∏ a ∈ S, (X - C a)^(e a)`, then
`∑ p ∈ S, resAt p f + resInfty f = 0`. -/
theorem sum_resAt_add_resInfty_eq_zero_of_denom_dvd [DecidableEq K] (S : Finset K)
    (f : RatFunc K) (e : K → ℕ) (hdvd : f.denom ∣ ∏ a ∈ S, (X - C a) ^ (e a)) :
    (∑ p ∈ S, resAt p f) + resInfty f = 0 :=
  sum_resAt_add_resInfty_eq_zero S (mem_polarSubmodule_of_denom_dvd S f e hdvd)

/-! ### Constructive `[Field K]` Seiberg–Witten / Meromorphic Period-Residue Carrier -/

/-- Algebraic `[Field K]` counterpart of `QOU.Brings.SWPeriodResidue`, carrying explicit `RatFunc K`
meromorphic residue data over any field `K` (`0` `ℂ` / `0` `ℝ`). -/
structure AlgSWPeriodResidue (K : Type*) [CommRing K] (k : ℕ) where
  jetLevel : ℕ
  residues : Fin k → K
  period : K
  twoPiISym : K
  period_eq : period = twoPiISym * ∑ p, residues p

/-- Constructive `RatFunc K` realisation of `AlgSWPeriodResidue K k` over any subset of `k`
enclosed poles `poles : Fin k → K` of a rational differential `f : RatFunc K`. -/
noncomputable def algSWPeriodOfRatFunc [DecidableEq K] (jetLevel : ℕ) (twoPiISym : K)
    {k : ℕ} (poles : Fin k → K) (f : RatFunc K) : AlgSWPeriodResidue K k where
  jetLevel := jetLevel
  residues i := resAt (poles i) f
  period := twoPiISym * ∑ i, resAt (poles i) f
  twoPiISym := twoPiISym
  period_eq := rfl

/-- When all finite poles of `f` are listed injectively in `poles : Fin k ↪ K` AND `resInfty f = 0`
(so the differential is regular at `∞`), the global residue theorem forces the full-locus period
`algSWPeriodOfRatFunc` to vanish identically! -/
theorem algSWPeriod_eq_zero_of_all_poles_enclosed [DecidableEq K]
    (jetLevel : ℕ) (twoPiISym : K) {k : ℕ} (poles : Fin k ↪ K)
    (f : RatFunc K) (hf : f ∈ polarSubmodule (Finset.univ.map poles))
    (h_infty : resInfty f = 0) :
    (algSWPeriodOfRatFunc jetLevel twoPiISym poles f).period = 0 := by
  have hglob := sum_resAt_add_resInfty_eq_zero (Finset.univ.map poles) hf
  rw [h_infty, add_zero, Finset.sum_map] at hglob
  simp [algSWPeriodOfRatFunc, hglob]

/-- Conversely, enclosing a proper subset of poles of a bipolar differential
`f = (X - a)⁻¹ - (X - b)⁻¹` (`a ≠ b`, regular at `∞` since `resInfty f = -1 - (-1) = 0`)
yields a genuinely **nonzero** algebraic period `twoPiISym ≠ 0`! -/
theorem algSWPeriod_bipolar_subcontour_ne_zero [DecidableEq K]
    (jetLevel : ℕ) {twoPiISym a b : K} (h2pi : twoPiISym ≠ 0) (hab : a ≠ b) :
    let f : RatFunc K := (RatFunc.X - RatFunc.C a)⁻¹ - (RatFunc.X - RatFunc.C b)⁻¹
    resInfty f = 0 ∧
      (algSWPeriodOfRatFunc jetLevel twoPiISym (![a]) f).period = twoPiISym ∧
      (algSWPeriodOfRatFunc jetLevel twoPiISym (![a]) f).period ≠ 0 := by
  intro f
  have hinf : resInfty f = 0 := by
    change resInftyLinear ((RatFunc.X - RatFunc.C a)⁻¹ - (RatFunc.X - RatFunc.C b)⁻¹) = 0
    rw [map_sub]
    change resInfty ((RatFunc.X - RatFunc.C a)⁻¹) - resInfty ((RatFunc.X - RatFunc.C b)⁻¹) = 0
    rw [resInfty_inv_X_sub_C, resInfty_inv_X_sub_C, sub_self]
  have hp : (algSWPeriodOfRatFunc jetLevel twoPiISym (![a]) f).period = twoPiISym := by
    simp only [algSWPeriodOfRatFunc, Fin.sum_univ_one, Matrix.cons_val_zero]
    change twoPiISym * resAtLinear a ((RatFunc.X - RatFunc.C a)⁻¹ - (RatFunc.X - RatFunc.C b)⁻¹) =
      twoPiISym
    rw [map_sub]
    change twoPiISym * (resAt a ((RatFunc.X - RatFunc.C a)⁻¹) -
      resAt a ((RatFunc.X - RatFunc.C b)⁻¹)) = twoPiISym
    rw [resAt_inv_X_sub_C, resAt_inv_X_sub_C, if_pos rfl, if_neg hab, sub_zero, mul_one]
  exact ⟨hinf, hp, hp.symm ▸ h2pi⟩

end AlgebraicResidues

/-! ## 3. Combinatorial Dart-Map Riemann–Hurwitz & Bring `{5, 4}` Constructive Discharge -/

/-- A finite oriented combinatorial ribbon map on a dart set `D`: vertex rotation `σ` and
fixed-point-free edge involution `α` (`α * α = 1`, `∀ x, α x ≠ x`). -/
structure FiniteDartMap (D : Type*) [Fintype D] [DecidableEq D] where
  σ : Equiv.Perm D
  α : Equiv.Perm D
  α_sq : α * α = 1
  α_free : ∀ x : D, α x ≠ x

namespace FiniteDartMap

variable {D : Type*} [Fintype D] [DecidableEq D]

/-- Face rotation `φ = σ * α` of a combinatorial map. -/
def facePerm (M : FiniteDartMap D) : Equiv.Perm D := M.σ * M.α

/-- Combinatorial Euler characteristic `χ(M) = c(σ) - c(α) + c(σ * α)`. -/
noncomputable def eulerChar (M : FiniteDartMap D) : ℤ :=
  (numCycles M.σ : ℤ) - numCycles M.α + numCycles M.facePerm

theorem eulerChar_even (M : FiniteDartMap D) : Even M.eulerChar :=
  euler_even M.σ M.α M.α_sq M.α_free

/-- **Combinatorial Dart-Map Riemann–Hurwitz Identity (`dartMap_riemann_hurwitz`):**
For a degree-`d` cover of combinatorial maps where edges and faces lift unramified
(`c(α_top) = d · c(α_bot)`, `c(φ_top) = d · c(φ_bot)`) and vertex fibers have total ramification
defect `R_tot = d · c(σ_bot) - c(σ_top)`, we have
  `χ(M_top) = d · χ(M_bot) - R_tot`,
and when `χ(M_top) = 2 - 2 g_top` and `χ(M_bot) = 2 - 2 g_bot`,
  `2 g_top - 2 = d * (2 g_bot - 2) + R_tot`. -/
theorem dartMap_riemann_hurwitz
    {D₁ D₂ : Type*} [Fintype D₁] [DecidableEq D₁] [Fintype D₂] [DecidableEq D₂]
    (M₁ : FiniteDartMap D₁) (M₂ : FiniteDartMap D₂) (d : ℕ)
    (hE : numCycles M₁.α = d * numCycles M₂.α)
    (hF : numCycles M₁.facePerm = d * numCycles M₂.facePerm) :
    let R_tot : ℤ := (d : ℤ) * (numCycles M₂.σ : ℤ) - (numCycles M₁.σ : ℤ)
    M₁.eulerChar = (d : ℤ) * M₂.eulerChar - R_tot ∧
      ∀ (g₁ g₂ : ℤ), M₁.eulerChar = 2 - 2 * g₁ → M₂.eulerChar = 2 - 2 * g₂ →
        2 * g₁ - 2 = (d : ℤ) * (2 * g₂ - 2) + R_tot := by
  intro R_tot
  have hchi : M₁.eulerChar = (d : ℤ) * M₂.eulerChar - R_tot := by
    simp only [eulerChar, R_tot, hE, hF]
    push_cast
    ring
  refine ⟨hchi, fun g₁ g₂ hg₁ hg₂ => ?_⟩
  rw [hg₁, hg₂] at hchi
  linarith

end FiniteDartMap

end RiemannRochRational
