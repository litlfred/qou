import QOU.FluidDynamics.q_ns_haar_field_invariance_full
import QOU.FluidDynamics.q_ns_qlegendre_recurrence

/-!
# QOU.FluidDynamics.q_ns_spin_chain — the `U_q(sl₂)` relation and the spin chains of an eigenvector

Bean `qou-q3dc` (q-NS Part A). Step 2 of the triple-product positivity
(`q_ns_triple_product_positivity`).

The left-invariant fields `E = X₊`, `F = X₋` of `OqSU2OffDiagonal` are twisted derivations with
twist `k = θ_{q⁻¹,q}` (`field_leibniz`). Together with `k` they satisfy the `U_q(sl₂)` relations
in the form

* `k E = q⁻² E k`, `k F = q² F k` (`tw_fieldPlus`, `tw_fieldMinus`),
* `(1 − q⁻²)(E F − q² F E) = 1 − k²` (`comm_rel`).

Starting from a `k`-invariant eigenvector `p` of the Casimir `L = E F` with eigenvalue `λ`
(for example a little q-Legendre polynomial in `ζ`), the vectors `F^i p` and `E^i p` form the two
halves of a spin chain:

* `k (F^i p) = q^{2i} F^i p`, `k (E^i p) = q^{−2i} E^i p`;
* `E (F^{i+1} p) = μ_i F^i p` with `μ_i = q^{2i} (λ − λ_i)` (`fieldPlus_chainF`);
* `F (E^{i+1} p) = ν_i E^i p` with `ν_i = q^{−2i−2} (λ − λ_i)` (`fieldMinus_chainE`);

where `λ_i = lam q i = [i]_{q⁻²}[i+1]_{q²}` is the Casimir spectrum. So `μ_m = ν_m = 0` when
`λ = λ_m`. Finally `lap_mul_of_weight` is the Leibniz rule of `L` on a product whose right factor
is a `k`-weight vector, and `counit_eq_zero_of_chain` says the counit kills `F^i p` and `E^i p`
for `i ≥ 1`.

Everything is algebraic. No empirical value enters any proof. Sorry-free.

-- Ref: [woronowicz1987-twisted-su2]
-/

namespace QOU.FluidDynamics.SpinChain

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.FluidDynamics.HaarFieldInvarianceFull

section General

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "qiR" => (((q⁻¹ : Rˣ) : R))
local notation "twR" => torusScaleAlgHom q q⁻¹ q⁻¹⁻¹
local notation "tw2" => AlgHom.comp (torusScaleAlgHom q q⁻¹ q⁻¹⁻¹) (torusScaleAlgHom q q⁻¹ q⁻¹⁻¹)

/-- `k E = q⁻² E k`. -/
theorem tw_fieldPlus (x : OqSU2 R q) : twR (fieldPlus q x) = (qiR * qiR) • fieldPlus q (twR x) := by
  rw [torus_fieldPlus]; simp

/-- `k F = q² F k`. -/
theorem tw_fieldMinus (x : OqSU2 R q) :
    twR (fieldMinus q x) = ((q : R) * q) • fieldMinus q (twR x) := by
  rw [torus_fieldMinus]; simp

theorem fieldPlus_tw (x : OqSU2 R q) : fieldPlus q (twR x) = ((q : R) * q) • twR (fieldPlus q x) := by
  rw [tw_fieldPlus, smul_smul,
    show (q : R) * q * (qiR * qiR) = 1 by
      rw [show (q : R) * q * (qiR * qiR) = ((q : R) * qiR) * ((q : R) * qiR) by ring]; simp,
    one_smul]

/-- The Casimir-type combination `D = E F − q² F E`. -/
noncomputable def commD : OqSU2 R q →ₗ[R] OqSU2 R q :=
  fieldPlus q ∘ₗ fieldMinus q - ((q : R) * q) • (fieldMinus q ∘ₗ fieldPlus q)

theorem commD_apply (x : OqSU2 R q) :
    commD q x = fieldPlus q (fieldMinus q x) - ((q : R) * q) • fieldMinus q (fieldPlus q x) := rfl

/-- `D` is a `k²`-twisted derivation. -/
theorem commD_leibniz (f g : OqSU2 R q) :
    commD q (f * g) = commD q f * twR (twR g) + f * commD q g := by
  have e1 := field_leibniz q 0 0 1 f g
  have e2 := field_leibniz q 0 1 0 f g
  have e3 := field_leibniz q 0 1 0 (fieldMinus q f) (twR g)
  have e4 := field_leibniz q 0 1 0 f (fieldMinus q g)
  have e5 := field_leibniz q 0 0 1 (fieldPlus q f) (twR g)
  have e6 := field_leibniz q 0 0 1 f (fieldPlus q g)
  have t1 := fieldPlus_tw q g
  have t2 := tw_fieldMinus q g
  simp only [fieldPlus, fieldMinus] at *
  rw [commD_apply, commD_apply, commD_apply]
  simp only [fieldPlus, fieldMinus]
  rw [e1, e2, map_add, map_add, e3, e4, e5, e6, t1, t2]
  simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, smul_add]
  module

/-- `1 − k²` as a linear map. -/
noncomputable def oneSubK2 : OqSU2 R q →ₗ[R] OqSU2 R q :=
  LinearMap.id - AlgHom.toLinearMap tw2

theorem oneSubK2_apply (x : OqSU2 R q) : oneSubK2 q x = x - twR (twR x) := rfl

theorem tw_tw_leibniz (f g : OqSU2 R q) :
    oneSubK2 q (f * g) =
      oneSubK2 q f * tw2 g +
        (AlgHom.id R (OqSU2 R q)) f * oneSubK2 q g := by
  simp only [oneSubK2_apply, AlgHom.comp_apply, map_mul, AlgHom.id_apply, mul_sub, sub_mul]
  abel

/-- **The `U_q(sl₂)` relation.** `(1 − q⁻²)(E F − q² F E) = 1 − k²`. -/
theorem comm_rel (x : OqSU2 R q) :
    (1 - qiR * qiR) • commD q x = x - twR (twR x) := by
  obtain ⟨pa, pb, pg, pd⟩ := fieldPlus_generators (R := R) q
  obtain ⟨ma, mb, mg, md⟩ := fieldMinus_generators (R := R) q
  obtain ⟨ta, tb, tg, td⟩ := field_twist_generators (R := R) q
  have hqq : (q : R) * qiR = 1 := by simp
  have key := twistedLeibniz_ext q (AlgHom.id R (OqSU2 R q)) tw2
    ((1 - qiR * qiR) • commD q) (oneSubK2 q)
    (fun f g => by
      simp only [LinearMap.smul_apply, commD_leibniz, smul_add, smul_mul_assoc, AlgHom.comp_apply,
        AlgHom.id_apply, mul_smul_comm])
    (tw_tw_leibniz q) ?_ ?_ ?_ ?_ x
  · simpa [oneSubK2_apply] using key
  all_goals
    simp only [LinearMap.smul_apply, commD_apply, oneSubK2_apply, pa, pb, pg, pd, ma, mb, mg, md,
      ta, tb, tg, td, map_zero, smul_zero, sub_zero, zero_sub, map_smul, smul_smul,
      smul_neg]
  all_goals (match_scalars; first | ring1 | linear_combination ((q : R) * qiR + 1) * hqq)

end General

/-! ## The Leibniz rule of `L = E F` on a weight product -/

section Leibniz

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "twR" => torusScaleAlgHom q q⁻¹ q⁻¹⁻¹

/-- **Leibniz rule of the Casimir on a weight product.** If `k b = κ b`, then
`L(a b) = κ² (L a) b + κ (F a)(E b) + q² κ (E a)(F b) + a (L b)`. -/
theorem lap_mul_of_weight (a b : OqSU2 R q) (κ : R) (hb : twR b = κ • b) :
    fieldPlus q (fieldMinus q (a * b)) =
      (κ * κ) • (fieldPlus q (fieldMinus q a) * b) + κ • (fieldMinus q a * fieldPlus q b) +
        ((q : R) * q * κ) • (fieldPlus q a * fieldMinus q b) +
          a * fieldPlus q (fieldMinus q b) := by
  have e1 := field_leibniz q 0 0 1 a b
  have e2 := field_leibniz q 0 1 0 (fieldMinus q a) b
  have e3 := field_leibniz q 0 1 0 a (fieldMinus q b)
  have t2 := tw_fieldMinus q b
  simp only [fieldPlus, fieldMinus] at *
  rw [e1, hb, mul_smul_comm, map_add, map_smul, e2, e3, t2, hb]
  simp only [map_smul, mul_smul_comm, smul_smul, smul_add]
  module

end Leibniz

/-! ## The spin chains of a Casimir eigenvector -/

section Chain

variable {K : Type*} [Field K] (q : Kˣ)

local notation "qi" => (((q⁻¹ : Kˣ) : K))
local notation "tw" => torusScaleAlgHom q q⁻¹ q⁻¹⁻¹
local notation "PP" => ((q : K) * q)

/-- `F^i p`. -/
noncomputable def chainF (p : OqSU2 K q) (i : ℕ) : OqSU2 K q := (⇑(fieldMinus q))^[i] p

/-- `E^i p`. -/
noncomputable def chainE (p : OqSU2 K q) (i : ℕ) : OqSU2 K q := (⇑(fieldPlus q))^[i] p

theorem chainF_zero (p : OqSU2 K q) : chainF q p 0 = p := rfl
theorem chainE_zero (p : OqSU2 K q) : chainE q p 0 = p := rfl

theorem chainF_succ (p : OqSU2 K q) (i : ℕ) :
    chainF q p (i + 1) = fieldMinus q (chainF q p i) :=
  Function.iterate_succ_apply' _ _ _

theorem chainE_succ (p : OqSU2 K q) (i : ℕ) :
    chainE q p (i + 1) = fieldPlus q (chainE q p i) :=
  Function.iterate_succ_apply' _ _ _

/-- `μ_i = q^{2i} (λ − λ_i)`. -/
noncomputable def muC (lamv : K) (i : ℕ) : K := PP ^ i * (lamv - lam q i)

/-- `ν_i = q^{−2i−2} (λ − λ_i)`. -/
noncomputable def nuC (lamv : K) (i : ℕ) : K := (qi * qi) ^ (i + 1) * (lamv - lam q i)

theorem qi_sq_mul : qi * qi * PP = 1 := by
  rw [show qi * qi * ((q : K) * q) = (qi * q) * (qi * q) by ring]; simp

section Weights

variable (p : OqSU2 K q) (hk : torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ p = p)
include hk

theorem tw_chainF (i : ℕ) : tw (chainF q p i) = PP ^ i • chainF q p i := by
  induction i with
  | zero => simpa [chainF_zero] using hk
  | succ i ih => rw [chainF_succ, tw_fieldMinus, ih, map_smul, smul_smul, pow_succ, mul_comm]

theorem tw_chainE (i : ℕ) : tw (chainE q p i) = (qi * qi) ^ i • chainE q p i := by
  induction i with
  | zero => simpa [chainE_zero] using hk
  | succ i ih => rw [chainE_succ, tw_fieldPlus, ih, map_smul, smul_smul, pow_succ, mul_comm]

end Weights

/-! ## The counit kills the chain away from its start -/

section Counit

/-- The torus `θ_{1,b}` preserves the counit. -/
theorem counit_torus_one (b : Kˣ) (x : OqSU2 K q) :
    counit q (torusScaleAlgHom q 1 b x) = counit q x := by
  have h : (counit q).comp (torusScaleAlgHom q 1 b) = counit q := by
    apply algHom_ext <;> simp [torusScaleAlgHom, counit, diagCharAlgHom]
  exact AlgHom.congr_fun h x

variable (p : OqSU2 K q) (hθ : torusScaleAlgHom q 1 q p = p)
include hθ

theorem torus_chainF (i : ℕ) :
    torusScaleAlgHom q 1 q (chainF q p i) = (q : K) ^ i • chainF q p i := by
  induction i with
  | zero => simpa [chainF_zero] using hθ
  | succ i ih =>
    rw [chainF_succ, torus_fieldMinus, ih, map_smul, smul_smul, pow_succ]
    simp [mul_comm]

theorem torus_chainE (i : ℕ) :
    torusScaleAlgHom q 1 q (chainE q p i) = qi ^ i • chainE q p i := by
  induction i with
  | zero => simpa [chainE_zero] using hθ
  | succ i ih =>
    rw [chainE_succ, torus_fieldPlus, ih, map_smul, smul_smul, pow_succ]
    simp [mul_comm]

variable (hp : ∀ m : ℕ, ((q : K) * q) ^ (m + 1) ≠ 1)
include hp

omit hθ in
theorem q_pow_ne_one (i : ℕ) : (q : K) ^ (i + 1) ≠ 1 := by
  intro h
  apply hp i
  rw [mul_pow, h, one_mul]

/-- `ε(F^{i+1} p) = 0`. -/
theorem counit_chainF (i : ℕ) : counit q (chainF q p (i + 1)) = 0 := by
  have h := counit_torus_one q q (chainF q p (i + 1))
  rw [torus_chainF q p hθ, map_smul, smul_eq_mul] at h
  have h' : ((q : K) ^ (i + 1) - 1) * counit q (chainF q p (i + 1)) = 0 := by
    linear_combination h
  exact (mul_eq_zero.mp h').resolve_left (sub_ne_zero.mpr (q_pow_ne_one q hp i))

/-- `ε(E^{i+1} p) = 0`. -/
theorem counit_chainE (i : ℕ) : counit q (chainE q p (i + 1)) = 0 := by
  have h := counit_torus_one q q (chainE q p (i + 1))
  rw [torus_chainE q p hθ, map_smul, smul_eq_mul] at h
  have hne : qi ^ (i + 1) ≠ 1 := by
    intro h1
    apply q_pow_ne_one q hp i
    have : (q : K) ^ (i + 1) * qi ^ (i + 1) = 1 := by rw [← mul_pow]; simp
    rw [h1, mul_one] at this
    exact this
  have h' : (qi ^ (i + 1) - 1) * counit q (chainE q p (i + 1)) = 0 := by
    linear_combination h
  exact (mul_eq_zero.mp h').resolve_left (sub_ne_zero.mpr hne)

end Counit

variable (hp : ∀ m : ℕ, ((q : K) * q) ^ (m + 1) ≠ 1)
include hp

theorem one_sub_ne : 1 - qi * qi ≠ 0 := by
  intro h
  apply hp 0
  have h1 : qi * qi = 1 := by linear_combination -h
  have := qi_sq_mul q
  rw [h1, one_mul] at this
  rw [zero_add, pow_one, this]

/-- `(1 − q⁻²) q^{2i+2} (λ_{i+1} − λ_i) = q^{4i+4} − 1`. -/
theorem lam_gap (i : ℕ) :
    (1 - qi * qi) * PP ^ (i + 1) * (lam q (i + 1) - lam q i) = (PP ^ (i + 1)) ^ 2 - 1 := by
  have h1 := QLegendreNorm.hp1 q hp
  have hz : PP ^ i ≠ 0 := pow_ne_zero _ (QLegendreNorm.P_ne_zero q)
  have hr := qi_sq_mul q
  rw [QLegendreNorm.lam_succ_sub q hp i, pow_succ]
  generalize PP ^ i = z at hz ⊢
  generalize qi * qi = r at hr ⊢
  generalize (q : K) * q = P at h1 hr ⊢
  calc (1 - r) * (z * P) * ((P ^ 2 * z ^ 2 - 1) / ((P - 1) * z))
      = r * P * (P ^ 2 * z ^ 2 - 1) * (((P - 1) * z) / ((P - 1) * z)) +
          (1 - r * P) * (z * P) * ((P ^ 2 * z ^ 2 - 1) / ((P - 1) * z)) := by ring
    _ = (z * P) ^ 2 - 1 := by
        rw [div_self (mul_ne_zero h1 hz), hr, sub_self, zero_mul, zero_mul, add_zero, one_mul,
          mul_one]
        ring

section Eigen

variable (p : OqSU2 K q) (hk : torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ p = p) (lamv : K)
  (hL : fieldPlus q (fieldMinus q p) = lamv • p)
include hk hL

/-- **Lowering then raising along the `F`-chain.** `E (F^{i+1} p) = μ_i F^i p`. -/
theorem fieldPlus_chainF (i : ℕ) :
    fieldPlus q (chainF q p (i + 1)) = muC q lamv i • chainF q p i := by
  induction i with
  | zero => rw [chainF_succ, chainF_zero, hL, muC, pow_zero, lam_zero, sub_zero, one_mul]
  | succ i ih =>
    have hc := comm_rel q (chainF q p (i + 1))
    rw [commD_apply, ← chainF_succ, ih, map_smul, ← chainF_succ, tw_chainF q p hk, map_smul,
      tw_chainF q p hk, smul_smul] at hc
    apply smul_right_injective (OqSU2 K q) (one_sub_ne q hp)
    have g := lam_gap q hp i
    simp only [muC] at *
    linear_combination (norm := module) hc + g • chainF q p (i + 1)

/-- **Raising then lowering along the `E`-chain.** `F (E^{i+1} p) = ν_i E^i p`. -/
theorem fieldMinus_chainE (i : ℕ) :
    fieldMinus q (chainE q p (i + 1)) = nuC q lamv i • chainE q p i := by
  have hr := qi_sq_mul q
  induction i with
  | zero =>
    have hc := comm_rel q p
    rw [commD_apply, hL, hk, hk, sub_self] at hc
    rw [chainE_succ, chainE_zero, nuC, zero_add, pow_one, lam_zero, sub_zero]
    have h0 := (eq_zero_or_eq_zero_of_smul_eq_zero hc).resolve_left (one_sub_ne q hp)
    linear_combination (norm := module) (-(qi * qi)) • h0 - hr • fieldMinus q (fieldPlus q p)
  | succ i ih =>
    have hc := comm_rel q (chainE q p (i + 1))
    rw [commD_apply, ih, map_smul, ← chainE_succ, ← chainE_succ, tw_chainE q p hk, map_smul,
      tw_chainE q p hk, smul_smul] at hc
    have g := lam_gap q hp i
    have h2 : PP ^ (i + 1) * (qi * qi) ^ (i + 1) = 1 := by
      rw [← mul_pow, mul_comm, hr, one_pow]
    apply smul_right_injective (OqSU2 K q)
      (mul_ne_zero (one_sub_ne q hp) (QLegendreNorm.P_ne_zero q))
    simp only [nuC] at *
    linear_combination (norm := module) -hc - ((-((qi * qi) ^ (i + 1) * (qi * qi) ^ (i + 1))) * g
      + ((1 - qi * qi) * (qi * qi) ^ (i + 1) * (lamv - lam q (i + 1))) * hr
      + (-(lam q i * (1 - qi * qi) * (qi * qi) ^ (i + 1)) +
          (1 - qi * qi) * lam q (i + 1) * (qi * qi) ^ (i + 1) -
          ((qi * qi) ^ (i + 1) * PP ^ (i + 1) + 1)) * h2) • chainE q p (i + 1)

end Eigen

end Chain

end QOU.FluidDynamics.SpinChain
