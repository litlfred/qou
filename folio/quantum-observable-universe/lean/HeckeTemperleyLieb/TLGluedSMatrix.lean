/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import HeckeTemperleyLieb.TLGluedHopfLink
import Mathlib.Tactic.LinearCombination

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The Hopf link of two Jones–Wenzl objects

In the ribbon category `TLMonObj T hε` (`δ = A² + A⁻²`, `ι² = -1`) the Jones–Wenzl object `p_n`
has `n + 1` strands and only scalar endomorphisms (`end_jw`). A circle around it is therefore a
scalar `s_n(Y)`, and the general facts of `MathlibExt/RibbonPartialTrace.lean` say that
`Y ↦ s_n(Y)` is additive over splittings and multiplicative over tensor products.

* `openHopf_strand`: a one-strand circle around `N = n + 1` strands projected by `p_n` is the scalar
  `v_N = (-1)^N (A^{2(N+1)} + A^{-2(N+1)})`;
* `openHopf_jw`: the fusion rule `p_m ⊗ V ≅ p_{m+1} ⊕ p_{m-1}` turns additivity and multiplicativity
  into the Chebyshev recursion, so a `p_m`-circle around `p_n` is `[m + 2]` evaluated at `v_N`;
* `sR_jw_jw`: **`sR(p_n, p_m) = (-1)^{NM} [(N+1)(M+1)]`** with `N = n + 1`, `M = m + 1`.

Everything is over a commutative ring in which the quantum integers `[1], …, [n + 2]` are units.

-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, Ch. XII
-- Ref: [kauffman-lins1994] Kauffman–Lins, Temperley–Lieb Recoupling Theory, Princeton 1994
-/

namespace QOU.HeckeTemperleyLieb.TLGluedBraided

open CategoryTheory MonoidalCategory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLCableBraiding QOU.HeckeTemperleyLieb.TLZigzag
open QOU.HeckeTemperleyLieb.TLRectHom QOU.HeckeTemperleyLieb.TLQuotientTensor
open QOU.HeckeTemperleyLieb.TLQuotientBraiding QOU.HeckeTemperleyLieb.TLGluedAssoc
open QOU.HeckeTemperleyLieb.TLSlideIso QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLNegligible QOU.HeckeTemperleyLieb.TLQuotientModular
open QOU.HeckeTemperleyLieb.TLGluedMonoidal
open QOU.HeckeTemperleyLieb.KaroubiTLJW (iP gL rem capI xF yF aug)
open MathlibExt.RibbonTrace

/-! ## Quantum integers over a commutative ring -/

section QuantumIntegers

variable {K : Type*} [CommRing K]

/-- `[n + 1] = u [n] + w^n` for `u w = 1`. -/
theorem qint_succ_left {u w : K} (h : u * w = 1) :
    ∀ n, qint (u + w) (n + 1) = u * qint (u + w) n + w ^ n
  | 0 => by simp
  | 1 => by rw [qint_two, qint_one]; ring
  | n + 2 => by
    have h1 := qint_succ_left h (n + 1)
    have h0 := qint_succ_left h n
    rw [qint_add_two (u + w) (n + 1), h1]
    rw [h0] at h1 ⊢
    linear_combination (qint (u + w) n * u + w ^ n) * h

theorem qint_succ_right {u w : K} (h : u * w = 1) (n : ℕ) :
    qint (u + w) (n + 1) = w * qint (u + w) n + u ^ n := by
  have := qint_succ_left (show w * u = 1 by rw [mul_comm, h]) n
  rwa [add_comm w u] at this

/-- `[a + b] = u^a [b] + w^b [a]`. -/
theorem qint_add {u w : K} (h : u * w = 1) (a b : ℕ) :
    qint (u + w) (a + b) = u ^ a * qint (u + w) b + w ^ b * qint (u + w) a := by
  induction a with
  | zero => simp
  | succ a ih =>
    have hw : ∀ b, w ^ b = u * w ^ (b + 1) := fun b => by
      rw [pow_succ]; linear_combination -w ^ b * h
    rw [show a + 1 + b = a + b + 1 by omega, qint_succ_left h, ih, qint_succ_left h a, pow_add]
    ring

/-- **Product of quantum integers at `u` and `u^r`**: `[k]_{u^r} [r]_u = [r k]_u`. -/
theorem qint_mul {u w : K} (h : u * w = 1) (r : ℕ) :
    ∀ k, qint (u ^ r + w ^ r) k * qint (u + w) r = qint (u + w) (r * k)
  | 0 => by simp
  | k + 1 => by
    have hr : u ^ r * w ^ r = 1 := by rw [← mul_pow, h, one_pow]
    rw [qint_succ_left hr, add_mul, mul_assoc, qint_mul h r k, mul_add, mul_one,
      add_comm (r * k) r, qint_add h, ← pow_mul]

/-- `u^N [N + 2] + w^{N + 2} [N] = [N + 1] (u^{N + 1} + w^{N + 1})`. -/
theorem qint_balance {u w : K} (h : u * w = 1) (N : ℕ) :
    u ^ N * qint (u + w) (N + 2) + w ^ (N + 2) * qint (u + w) N =
      qint (u + w) (N + 1) * (u ^ (N + 1) + w ^ (N + 1)) := by
  have h1 := qint_succ_left h (N + 1)
  have h2 := qint_succ_right h N
  have h3 : u ^ N * w ^ N = 1 := by rw [← mul_pow, h, one_pow]
  rw [h1]
  linear_combination -w ^ (N + 1) * h2

theorem qint_neg' (d : K) : ∀ m, qint (-d) m = (-1) ^ (m + 1) * qint d m
  | 0 => by simp
  | 1 => by simp
  | m + 2 => by
    rw [qint_add_two, qint_add_two, qint_neg' d (m + 1), qint_neg' d m]; ring

/-- The sign `(-1)^N` in the argument of `[M + 1]` comes out as `(-1)^{N M}`. -/
theorem qint_sign (d : K) (N M : ℕ) :
    qint ((-1) ^ N * d) (M + 1) = (-1) ^ (N * M) * qint d (M + 1) := by
  rcases Nat.even_or_odd N with hN | hN
  · rw [hN.neg_one_pow, one_mul, (hN.mul_right M).neg_one_pow, one_mul]
  · rw [hN.neg_one_pow, neg_one_mul, qint_neg', pow_mul, hN.neg_one_pow]
    ring

end QuantumIntegers

section SMatrix

variable {K : Type*} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1}

/-! ## Scalar endomorphisms -/

/-- Every endomorphism of `[n]` comes from `TL_{n+1}`. -/
theorem exists_glE (n : ℕ) (f : (GObj.mk n : GObj T hε) ⟶ GObj.mk n) :
    ∃ x : TLFin K δ n, f = glE T hε n x := by
  obtain ⟨φ, hφ⟩ := (endEquiv T hε n).surjective (End.of f)
  obtain ⟨x, rfl⟩ := coe_surj T φ
  exact ⟨x, (congrArg End.asHom hφ).symm⟩

/-- Two elements of `TL_{n+1}` with the same morphism differ by a negligible element. -/
theorem glE_eq_iff (n : ℕ) (x y : TLFin K δ n) :
    glE T hε n x = glE T hε n y ↔ (x : Q T n) = (y : Q T n) :=
  ⟨fun h => (endEquiv T hε n).injective (End.ext h),
    fun h => congrArg End.asHom (congrArg (endEquiv T hε n) h)⟩

/-- **`p_n` has only scalar endomorphisms.** -/
theorem end_jw (n : ℕ) (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) (f : jwM T hε n hg ⟶ jwM T hε n hg) :
    ∃ c : K, f = c • 𝟙 _ := by
  obtain ⟨x, hx⟩ := exists_glE n f.f
  refine ⟨aug n x, TLMonHom.ext ?_⟩
  have h : glE T hε n (jw δ n) ≫ f.f ≫ glE T hε n (jw δ n) = f.f := f.comm
  rw [smul_f, id_f, ← h, hx, glE_comp, glE_comp, QOU.HeckeTemperleyLieb.KaroubiTLJW.jw_mul_mul_jw n hg,
    glE_smul]
  rfl

/-- Scalar endomorphisms of a corner `([n], x)` determine the scalar when `τ(x)` is a unit. -/
theorem corner_scalar_injective (n : ℕ) (x : TLFin K δ n) (hx : x * x = x) (hτ : IsUnit (T.τ n x)) :
    Function.Injective fun r : K => r • 𝟙 (cornerM T hε n x hx) := by
  intro r s hrs
  have h1 : glE T hε n (r • x) = glE T hε n (s • x) := by
    rw [glE_smul, glE_smul]
    exact congrArg TLMonHom.f hrs
  have h2 := congrArg (tauQ T n) ((glE_eq_iff n _ _).1 h1)
  rw [tauQ_coe, tauQ_coe, map_smul, map_smul, smul_eq_mul, smul_eq_mul] at h2
  exact hτ.mul_right_cancel h2

/-- The trace of the vacuum idempotent `δ⁻¹ e_0` is the unit `ε²`. -/
theorem isUnit_tau_vacTL (hε : δ * ε = 1) : IsUnit (T.τ 1 (vacTL δ)) := by
  have hδ : IsUnit δ := IsUnit.of_mul_eq_one (a := δ) ε hε
  have hε' : IsUnit ε := IsUnit.of_mul_eq_one (a := ε) δ (by rw [mul_comm, hε])
  have h := T.tr_markov 0 1
  rw [map_one, one_mul, T.tr_one, mul_one] at h
  have hg : gen δ 1 0 = e K δ adjFin (Fin.last 0) := gen_of_lt (by norm_num)
  rw [vacTL, map_smul, hg, h, smul_eq_mul]
  exact hδ.ringInverse.mul hε'

theorem unit_scalar_injective :
    Function.Injective fun r : K => r • 𝟙 (𝟙_ (TLMonObj T hε)) :=
  corner_scalar_injective 1 (vacTL δ) (vacTL_idem (IsUnit.of_mul_eq_one (a := δ) ε hε))
    (isUnit_tau_vacTL hε)

/-! ## A one-strand circle around `p_n` -/

variable {A ι : K} (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hι : ι ^ 2 = -1)

/-- The scalar `v_N = (-1)^N (A^{2(N+1)} + A^{-2(N+1)})` of a one-strand circle around `N`
projected strands. -/
noncomputable def circ (A : K) (N : ℕ) : K :=
  (-1) ^ N * ((A ^ 2) ^ (N + 1) + (Ring.inverse A ^ 2) ^ (N + 1))

include hA hδ hι in
/-- **A one-strand circle around `p_n` is the scalar `v_{n+1}`.** It is some scalar `c`; closing
`p_n` as well gives `c [n + 2]`, which the balancing formula computes. -/
theorem openHopf_strand (n : ℕ) (hg : ∀ k ≤ n + 1, IsUnit (qint δ (k + 1)))
    (hg' : ∀ k ≤ n, IsUnit (qint δ (k + 1))) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    openHopf (jwM T hε n hg') (strand T hε) = circ A (n + 1) • 𝟙 _ := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  obtain ⟨c, hc⟩ := end_jw n hg' (openHopf (jwM T hε n hg') (strand T hε))
  have hs := sR_eq_smul_dimR hc
  rw [dimR_jw hA hδ hι n hg', smul_smul] at hs
  have hAB : A * Ring.inverse A = 1 := Ring.mul_inverse_cancel A hA
  have hιu : IsUnit ι := IsUnit.of_mul_eq_one (a := ι) (-ι) (by linear_combination -hι)
  have huw : A ^ 2 * Ring.inverse A ^ 2 = 1 := by rw [← mul_pow, hAB, one_pow]
  set B := Ring.inverse A with hB
  have hbal := qint_balance huw (n + 1)
  rw [← hδ] at hbal
  suffices h : (ι ^ ((n + 1) * (n + 1)) * θjw A n * (ι * A ^ 3) * qint δ (n + 2)) * c =
      (ι ^ ((n + 1) * (n + 1)) * θjw A n * (ι * A ^ 3) * qint δ (n + 2)) * circ A (n + 1) by
    rw [hc, IsUnit.mul_left_cancel ?_ h]
    exact ((((hιu.pow _).mul (((hA.pow 3).pow _).mul (hA.pow _))).mul (hιu.mul (hA.pow 3))).mul
      (hg (n + 1) le_rfl))
  have hsign : ι ^ ((n + 1) * (n + 1)) * ι * (-1) ^ (n + 1) = ι ^ ((n + 1 + 1) * (n + 1 + 1)) := by
    rw [← hι, ← pow_mul, ← pow_succ, ← pow_add]; congr 1; ring
  rcases n with _ | m
  · have h := sR_jw_strand_zero (T := T) (hε := hε) hA hδ hι hg
    rw [hs, smul_smul] at h
    have h := unit_scalar_injective h
    have e1 : θjw A (0 + 1) = θjw A 0 * A ^ 3 * (A ^ 2) ^ (0 + 1) := by simp only [θjw]; ring
    have e2 : (1 : K) = ι ^ ((0 + 1 + 1) * (0 + 1 + 1)) * (θjw A 0 * A ^ 3 * (B ^ 2) ^ (0 + 1 + 2)) := by
      have h4 : ι ^ ((0 + 1 + 1) * (0 + 1 + 1)) = 1 := by
        rw [show (0 + 1 + 1) * (0 + 1 + 1) = 2 * 2 from rfl, pow_mul, hι]; norm_num
      have h5 : θjw A 0 * A ^ 3 = (A ^ 2) ^ (0 + 1 + 2) := by simp only [θjw]; ring
      rw [h4, h5, ← mul_pow, huw, one_pow, one_mul]
    (try simp only at h)
    rw [e1] at h
    simp only [circ]
    rw [qint_one] at hbal
    linear_combination h + e2 + ι ^ ((0 + 1 + 1) * (0 + 1 + 1)) * θjw A 0 * A ^ 3 * hbal
      - θjw A 0 * A ^ 3 * qint δ (0 + 2) *
        ((A ^ 2) ^ (0 + 1 + 1) + (B ^ 2) ^ (0 + 1 + 1)) * hsign
  · have h := sR_jw_strand_succ (T := T) (hε := hε) hA hδ hι m hg
    rw [hs, smul_smul] at h
    have h := unit_scalar_injective h
    have e1 : θjw A (m + 1 + 1) = θjw A (m + 1) * A ^ 3 * (A ^ 2) ^ (m + 1 + 1) := by
      simp only [θjw]; ring
    have e2 : θjw A m = θjw A (m + 1) * A ^ 3 * (B ^ 2) ^ (m + 1 + 1 + 2) := by
      have : θjw A (m + 1) * A ^ 3 = θjw A m * (A ^ 2) ^ (m + 1 + 1 + 2) := by
        simp only [θjw]; ring
      rw [this, mul_assoc, ← mul_pow, huw, one_pow, mul_one]
    (try simp only at h)
    rw [e1, e2] at h
    simp only [circ]
    linear_combination h + ι ^ ((m + 1 + 1 + 1) * (m + 1 + 1 + 1)) * θjw A (m + 1) * A ^ 3 * hbal
      - θjw A (m + 1) * A ^ 3 * qint δ (m + 1 + 2) *
        ((A ^ 2) ^ (m + 1 + 1 + 1) + (B ^ 2) ^ (m + 1 + 1 + 1)) * hsign

/-! ## A `p_m`-circle around any object -/

theorem corner_congr {X : GObj T hε} {p q : X ⟶ X} (hp : p ≫ p = p) (hq : q ≫ q = q) (h : p = q) :
    (⟨X, p, hp⟩ : TLMonObj T hε) = ⟨X, q, hq⟩ := by
  subst h; rfl

/-- `s_{m+1}`, the second summand of `p_{m+1} ⊗ V`, is `p_m`. -/
theorem cornerM_capI_succ (m : ℕ) (hg : ∀ k ≤ m + 1 + 1, IsUnit (qint δ (k + 1)))
    (hg' : ∀ k ≤ m, IsUnit (qint δ (k + 1))) :
    cornerM T hε (m + 1 + 1) (capI (m + 1)) (KaroubiTLJW.capI_idem (m + 1) hg) =
      jwM T hε m hg' ⊗ 𝟙_ (TLMonObj T hε) := by
  have h : glE T hε (m + 1 + 1) (capI (m + 1)) = tensHom (glE T hε m (jw δ m)) vacIdem := by
    rw [tensHom_glE_vac, capI_succ m hg]
  exact corner_congr _ _ h

/-- `r_n ≅ s_n`. -/
theorem isSplit_capI (n : ℕ) (hg : ∀ k ≤ n + 1, IsUnit (qint δ (k + 1)))
    (hg' : ∀ k ≤ n, IsUnit (qint δ (k + 1))) :
    IsSplit (jwM T hε n hg' ⊗ strand T hε) (jwM T hε (n + 1) hg)
      (cornerM T hε (n + 1) (capI n) (KaroubiTLJW.capI_idem n hg)) := by
  have h₁ : xF (δ := δ) n * yF n * (xF n * yF n) = xF n * yF n := by
    rw [KaroubiTLJW.xF_mul_yF n hg, KaroubiTLJW.rem_idem n hg]
  have h₂ : yF (δ := δ) n * xF n * (yF n * xF n) = yF n * xF n := by
    rw [KaroubiTLJW.yF_mul_xF n hg, KaroubiTLJW.capI_idem n hg]
  exact (isSplit_rem n hg hg').congr (Iso.refl _) (Iso.refl _)
    (eqToIso (cornerM_congr _ h₁ (KaroubiTLJW.xF_mul_yF n hg).symm) ≪≫ cornerMvnIso _ _ h₁ h₂ ≪≫
      eqToIso (cornerM_congr h₂ _ (KaroubiTLJW.yF_mul_xF n hg)))

/-- **`p_0 ⊗ V ≅ p_1 ⊕ 𝟙`.** -/
theorem isSplit_jw_zero (hg : ∀ k ≤ 1, IsUnit (qint δ (k + 1)))
    (hg' : ∀ k ≤ 0, IsUnit (qint δ (k + 1))) :
    IsSplit (jwM T hε 0 hg' ⊗ strand T hε) (jwM T hε 1 hg) (𝟙_ (TLMonObj T hε)) :=
  (isSplit_capI 0 hg hg').congr (Iso.refl _) (Iso.refl _)
    (eqToIso ((cornerM_congr _ (vacTL_idem (IsUnit.of_mul_eq_one (a := δ) ε hε)) (capI_zero hg)).trans
      cornerM_vacTL))

/-- **`p_{m+1} ⊗ V ≅ p_{m+2} ⊕ p_m`.** -/
theorem isSplit_jw_succ (m : ℕ) (hg : ∀ k ≤ m + 2, IsUnit (qint δ (k + 1)))
    (hg' : ∀ k ≤ m + 1, IsUnit (qint δ (k + 1))) (hg'' : ∀ k ≤ m, IsUnit (qint δ (k + 1))) :
    IsSplit (jwM T hε (m + 1) hg' ⊗ strand T hε) (jwM T hε (m + 2) hg) (jwM T hε m hg'') :=
  (isSplit_capI (m + 1) hg hg').congr (Iso.refl _) (Iso.refl _)
    (eqToIso (cornerM_capI_succ m hg hg'') ≪≫ ρ_ _)

theorem jwM_zero (hg : ∀ k ≤ 0, IsUnit (qint δ (k + 1))) : jwM T hε 0 hg = strand T hε :=
  corner_congr _ _ (glE_one 0)

/-- **Chebyshev recursion.** If a one-strand circle around `X` is the scalar `v`, then a circle
coloured `p_m` around `X` is `[m + 2]` evaluated at `v`: circles multiply over `p_m ⊗ V` and add over
`p_m ⊗ V ≅ p_{m+1} ⊕ p_{m-1}`. -/
theorem openHopf_jw (X : TLMonObj T hε) (v : K)
    (hv : letI := braidedCategory (T := T) (hε := hε) hA hδ hι
      letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
      openHopf X (strand T hε) = v • 𝟙 X) :
    ∀ (m : ℕ) (hg : ∀ k ≤ m, IsUnit (qint δ (k + 1))),
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    openHopf X (jwM T hε m hg) = qint v (m + 2) • 𝟙 X := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  intro m
  induction m using Nat.twoStepInduction with
  | zero => intro hg; rw [jwM_zero, qint_two]; exact hv
  | one =>
    intro hg
    have h := openHopf_split (X := X) (isSplit_jw_zero hg (fun k hk => hg k (by omega)))
    rw [openHopf_unit, jwM_zero, openHopf_tensor_scalar hv hv] at h
    rw [eq_sub_of_add_eq h.symm, qint_add_two, qint_two, qint_one, sub_smul, one_smul]
  | more m ih0 ih1 =>
    intro hg
    have h := openHopf_split (X := X) (isSplit_jw_succ m hg (fun k hk => hg k (by omega))
      (fun k hk => hg k (by omega)))
    rw [openHopf_tensor_scalar (ih1 _) hv, ih0] at h
    rw [eq_sub_of_add_eq h.symm, qint_add_two v (m + 2), sub_smul, mul_comm]

/-! ## The Hopf link of two Jones–Wenzl objects -/

/-- `[M]` at `v_N` against `[N + 1]`: `[M]_{v_N} [N + 1] = (-1)^{N (M + 1)} [(N + 1) M]`, stated for
`M + 1`. -/
theorem qint_circ (hA : IsUnit A) (N M : ℕ) :
    qint (circ A N) (M + 1) * qint (A ^ 2 + Ring.inverse A ^ 2) (N + 1) =
      (-1) ^ (N * M) * qint (A ^ 2 + Ring.inverse A ^ 2) ((N + 1) * (M + 1)) := by
  have huw : A ^ 2 * Ring.inverse A ^ 2 = 1 := by
    rw [← mul_pow, Ring.mul_inverse_cancel A hA, one_pow]
  rw [circ, qint_sign, mul_assoc, qint_mul huw]

include hA hδ hι in
/-- **The Hopf link of `p_n` and `p_m`** is `(-1)^{(n+1)(m+1)} [(n+2)(m+2)]`. -/
theorem sR_jw_jw (n m : ℕ) (hg : ∀ k ≤ n + 1, IsUnit (qint δ (k + 1)))
    (hg' : ∀ k ≤ n, IsUnit (qint δ (k + 1))) (hm : ∀ k ≤ m, IsUnit (qint δ (k + 1))) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    sR (jwM T hε n hg') (jwM T hε m hm) =
      ((-1) ^ ((n + 1) * (m + 1)) * qint δ ((n + 2) * (m + 2))) • 𝟙 (𝟙_ (TLMonObj T hε)) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  have h := openHopf_jw hA hδ hι (jwM T hε n hg') _ (openHopf_strand hA hδ hι n hg hg') m hm
  rw [sR_eq_smul_dimR h, dimR_jw hA hδ hι n hg', smul_smul]
  congr 1
  have := qint_circ hA (n + 1) (m + 1)
  rwa [← hδ] at this

end SMatrix

end QOU.HeckeTemperleyLieb.TLGluedBraided
