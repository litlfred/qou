import QOU.FluidDynamics.q_ns_component_lap_quadrants
import QOU.FluidDynamics.q_ns_haar_field_invariance_full
import QOU.QuantumGroup.QuantumPlaneSchurOrthogonality
import QOU.QuantumGroup.QuantumPlaneSchurPairing

/-!
# QOU.FluidDynamics.q_ns_component_haar_biorth — Haar biorthogonality of dual components

Thread "Audit the q-Bessel special-function dictionary" (2026-11-27), Peter–Weyl step 3,
bean `qou-kdh5`.

`L = X₊X₋` is not symmetric for the Haar state `h`, but it has a transpose. With
`S = X₊X₋ − q² X₋X₊` and the twist `R = θ_{q, q⁻¹}`:

* `lapS_mul`: `S` is an `R²`-twisted derivation, `S(fg) = S f · R²g + f · S g`.
* `haar_lap_transpose`: `h(x · L y) = h((L x − S x) · R² y)` (for `q` not a root of unity,
  from `h ∘ X± = 0`).
* `haarState_mul_eq_zero_of_eigen`: if `x`, `y` are `L`-eigenvectors, `x` is an `S`-eigenvector
  and `y` an `R`-eigenvector, and `μ ≠ (λ − s) d²`, then `h(x y) = 0`.

The component eigenbases of `q_ns_component_lap` / `q_ns_component_lap_quadrants` meet these
hypotheses: the `ζ`-polynomial factor is killed by `S` and fixed by `R`, so `S` and `R` see only
the monomial prefix. The eigenvalues match across two dual pairs (`eig_match_dg`,
`eig_match_db`), and `cdiag_injective` finishes:

* `haarState_compPoly_compPolyDG`: `α^a β^m p_{n'}(ζ)` and `δ^a γ^m p^{DG}_n(ζ)` are
  Haar-orthogonal for `n ≠ n'`;
* `haarState_compPolyAG_compPolyDB`: the same for `α^a γ^m` and `δ^a β^m`.

Not stated here: the diagonal pairings `h(x_n y_n) ≠ 0` (checked in sympy for `a, m, n ≤ 3`,
not proved), and the assembly of the four quadrants into one Peter–Weyl decomposition.
Everything is over a generic field `K`; the only hypothesis is that `q` is not a root of unity.
-/

namespace QOU.FluidDynamics.ComponentLap

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 QOU.FluidDynamics.HaarFieldInvariance
  QOU.FluidDynamics.HaarCoproductInvariance QOU.FluidDynamics.HaarFieldInvarianceFull

section Commutator

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "qi" => (((q⁻¹ : Rˣ) : R))
local notation "tw" => torusScaleAlgHom q q⁻¹ q⁻¹⁻¹

/-- `X₊ ∘ R = q² R ∘ X₊` for the twist `R`. -/
theorem fieldPlus_tw (x : OqSU2 R q) :
    fieldPlus q (tw x) = ((q : R) * q) • tw (fieldPlus q x) := by
  have h := torus_fieldPlus q q⁻¹ q⁻¹⁻¹ x
  simp only [inv_inv] at h ⊢
  rw [h, smul_smul, show (q : R) * q * (qi * qi) = 1 by
    linear_combination ((q : R) * qi + 1) * q_mul_qi q, one_smul]

/-- `X₋ ∘ R = q⁻² R ∘ X₋` for the twist `R`. -/
theorem fieldMinus_tw (x : OqSU2 R q) :
    fieldMinus q (tw x) = (qi * qi) • tw (fieldMinus q x) := by
  have h := torus_fieldMinus q q⁻¹ q⁻¹⁻¹ x
  simp only [inv_inv] at h ⊢
  rw [h, smul_smul, show qi * qi * ((q : R) * q) = 1 by
    linear_combination (qi * (q : R) + 1) * qi_mul_q q, one_smul]

theorem fieldPlus_mul' (f g : OqSU2 R q) :
    fieldPlus q (f * g) = fieldPlus q f * tw g + f * fieldPlus q g := field_leibniz q 0 1 0 f g

theorem fieldMinus_mul' (f g : OqSU2 R q) :
    fieldMinus q (f * g) = fieldMinus q f * tw g + f * fieldMinus q g := field_leibniz q 0 0 1 f g

/-- The `q`-commutator `S = X₊X₋ − q² X₋X₊`. -/
noncomputable def lapS : OqSU2 R q →ₗ[R] OqSU2 R q :=
  lap q - ((q : R) * q) • (fieldMinus q ∘ₗ fieldPlus q)

theorem lapS_apply (x : OqSU2 R q) :
    lapS q x = lap q x - ((q : R) * q) • fieldMinus q (fieldPlus q x) := rfl

/-- **`S` is a twisted derivation with twist `R²`.** `S(fg) = S f · R²g + f · S g`. -/
theorem lapS_mul (f g : OqSU2 R q) :
    lapS q (f * g) = lapS q f * tw (tw g) + f * lapS q g := by
  have hq : (q : R) * q * (qi * qi) = 1 := by
    linear_combination ((q : R) * qi + 1) * q_mul_qi q
  simp only [lapS_apply, lap_apply, fieldPlus_mul', fieldMinus_mul', map_add, fieldPlus_tw, fieldMinus_tw,
    mul_smul_comm, smul_mul_assoc, smul_add, smul_smul, sub_mul, mul_sub]
  linear_combination (norm := module) -hq • (fieldPlus q f * tw (fieldMinus q g))


/-! ### `S` on generators, products and powers -/

theorem lapS_alpha : lapS q (α q) = α (R := R) q := by
  rw [lapS_apply, lap_apply, (fieldMinus_generators q).1, (fieldPlus_generators q).2.1,
    (fieldPlus_generators q).1, map_zero, smul_zero, sub_zero]

theorem lapS_gamma : lapS q (γ q) = γ (R := R) q := by
  rw [lapS_apply, lap_apply, (fieldMinus_generators q).2.2.1, (fieldPlus_generators q).2.2.2,
    (fieldPlus_generators q).2.2.1, map_zero, smul_zero, sub_zero]

theorem lapS_beta : lapS q (β q) = (-((q : R) * q)) • β (R := R) q := by
  rw [lapS_apply, lap_apply, (fieldMinus_generators q).2.1, map_zero,
    (fieldPlus_generators q).2.1, (fieldMinus_generators q).1, zero_sub]
  module

theorem lapS_delta : lapS q (δ q) = (-((q : R) * q)) • δ (R := R) q := by
  rw [lapS_apply, lap_apply, (fieldMinus_generators q).2.2.2, map_zero,
    (fieldPlus_generators q).2.2.2, (fieldMinus_generators q).2.2.1, zero_sub]
  module

/-- `S(uv) = (s e + t) uv` when `S u = s u`, `S v = t v` and `R² v = e v`. -/
theorem lapS_mul_eigen {u v : OqSU2 R q} {s t e : R} (hu : lapS q u = s • u)
    (hv : lapS q v = t • v) (he : tw (tw v) = e • v) :
    lapS q (u * v) = (s * e + t) • (u * v) := by
  rw [lapS_mul, hu, hv, he, smul_mul_smul_comm, mul_smul_comm]
  module

/-- `S(u^n) = s [n]_e u^n` when `S u = s u` and `R² u = e u`. -/
theorem lapS_pow_eigen {u : OqSU2 R q} {s e : R} (hu : lapS q u = s • u)
    (he : tw (tw u) = e • u) (n : ℕ) :
    lapS q (u ^ n) = (s * jk e n) • u ^ n := by
  induction n with
  | zero =>
    have h := lapS_mul q (1 : OqSU2 R q) 1
    simp only [mul_one, map_one] at h
    rw [pow_zero, jk_zero, mul_zero, zero_smul]
    simpa using h
  | succ n ih =>
    rw [pow_succ, lapS_mul_eigen q ih hu he, jk_succ', ← pow_succ]
    congr 1; ring

theorem tw_tw_pow {u : OqSU2 R q} {e : R} (he : tw (tw u) = e • u) (n : ℕ) :
    tw (tw (u ^ n)) = e ^ n • u ^ n := by
  rw [map_pow, map_pow, he, smul_pow]

theorem tw_tw_alpha : tw (tw (α q)) = (qi * qi) • α (R := R) q := by
  rw [(field_twist_generators q).1, map_smul, (field_twist_generators q).1, smul_smul]

theorem tw_tw_beta : tw (tw (β q)) = ((q : R) * q) • β (R := R) q := by
  rw [(field_twist_generators q).2.1, map_smul, (field_twist_generators q).2.1, smul_smul]

theorem tw_tw_gamma : tw (tw (γ q)) = (qi * qi) • γ (R := R) q := by
  rw [(field_twist_generators q).2.2.1, map_smul, (field_twist_generators q).2.2.1, smul_smul]

theorem tw_tw_delta : tw (tw (δ q)) = ((q : R) * q) • δ (R := R) q := by
  rw [(field_twist_generators q).2.2.2, map_smul, (field_twist_generators q).2.2.2, smul_smul]

/-- `S ζ = 0`. -/
theorem lapS_zeta : lapS q (zetaB (R := R) q) = 0 := by
  rw [zetaB, lapS_mul_eigen q (lapS_beta q) (t := 1) (by rw [lapS_gamma, one_smul]) (tw_tw_gamma q),
    show -((q : R) * q) * (qi * qi) + 1 = 0 by
      linear_combination (-((q : R) * qi) - 1) * q_mul_qi q, zero_smul]

theorem lapS_zeta_pow (k : ℕ) : lapS q (zetaB (R := R) q ^ k) = 0 := by
  rw [lapS_pow_eigen q (s := 0) (e := 1) (by rw [lapS_zeta, zero_smul])
    (by rw [tw_zeta, tw_zeta, one_smul]) k, zero_mul, zero_smul]

end Commutator


section Haar

open Polynomial

variable {K : Type*} [Field K] (q : Kˣ)

local notation "qi" => (((q⁻¹ : Kˣ) : K))
local notation "tw" => torusScaleAlgHom q q⁻¹ q⁻¹⁻¹

/-! ### The `ζ`-polynomial factor is invisible to `R` and `S` -/

theorem tw_ev (P : K[X]) : tw (ev q P) = ev q P := by
  rw [ev, ← Polynomial.aeval_algHom_apply, tw_zeta]

theorem lapS_ev (P : K[X]) : lapS q (ev q P) = 0 := by
  induction P using Polynomial.induction_on' with
  | add p r hp hr => rw [map_add, map_add, hp, hr, add_zero]
  | monomial n c => rw [ev_monomial, map_smul, lapS_zeta_pow, smul_zero]

theorem lapS_mul_ev {u : OqSU2 K q} {s : K} (hu : lapS q u = s • u) (P : K[X]) :
    lapS q (u * ev q P) = s • (u * ev q P) := by
  rw [lapS_mul, hu, tw_ev, tw_ev, lapS_ev, mul_zero, add_zero, smul_mul_assoc]

theorem tw_mul_ev {u : OqSU2 K q} {d : K} (hu : tw u = d • u) (P : K[X]) :
    tw (u * ev q P) = d • (u * ev q P) := by
  rw [map_mul, hu, tw_ev, smul_mul_assoc]

/-! ### Eigenvalue bookkeeping on the two dual pairs -/

theorem jk_eq_div {z : K} (hz : z ≠ 1) (n : ℕ) : jk z n = (z ^ n - 1) / (z - 1) :=
  eq_div_of_mul_eq (sub_ne_zero.2 hz) (jk_mul_sub_one z n)

/-- `[k]_{x⁻¹} = x (x^k − 1) / (x^k (x − 1))`. -/
theorem jk_inv_div {x : K} (hx0 : x ≠ 0) (hx : x ≠ 1) (k : ℕ) :
    jk x⁻¹ k = x * (x ^ k - 1) / (x ^ k * (x - 1)) := by
  rw [eq_div_iff (mul_ne_zero (pow_ne_zero _ hx0) (sub_ne_zero.2 hx))]
  cases k with
  | zero => simp
  | succ n =>
    have h1 := jk_reverse (y := x) (z := x⁻¹) (mul_inv_cancel₀ hx0) n
    have h2 := jk_mul_sub_one x (n + 1)
    rw [pow_succ]
    linear_combination (x - 1) * x * h1 + x * h2

/-- The matching identity behind `α^a β^m ↔ δ^a γ^m`, in `x = q²`. -/
theorem match_dg_x {x : K} (hx0 : x ≠ 0) (hx : x ≠ 1) (a m n : ℕ) :
    (jk x⁻¹ (a + n) * jk x (m + n + 1) - (jk x⁻¹ a * x ^ m - x * jk x m)) *
        (x ^ a * (x ^ m)⁻¹) = jk x⁻¹ (m + n) * jk x (a + n + 1) := by
  have hx' : x - 1 ≠ 0 := sub_ne_zero.2 hx
  have e : x * x⁻¹ = 1 := mul_inv_cancel₀ hx0
  have ew : (x - 1) * (x - 1)⁻¹ = 1 := mul_inv_cancel₀ hx'
  have ea : x ^ a * x⁻¹ ^ a = 1 := by rw [← mul_pow, e, one_pow]
  have em : x ^ m * x⁻¹ ^ m = 1 := by rw [← mul_pow, e, one_pow]
  have en : x ^ n * x⁻¹ ^ n = 1 := by rw [← mul_pow, e, one_pow]
  have jkx : ∀ k, jk x k = (x ^ k - 1) * (x - 1)⁻¹ := fun k => by
    linear_combination (-(jk x k)) * ew + (x - 1)⁻¹ * jk_mul_sub_one x k
  have jku : ∀ k, jk x⁻¹ k = (x⁻¹ ^ k - 1) * (-x * (x - 1)⁻¹) := fun k => by
    linear_combination (jk x⁻¹ k * (x - 1)⁻¹) * e - jk x⁻¹ k * ew -
      (x * (x - 1)⁻¹) * jk_mul_sub_one x⁻¹ k
  simp only [jkx, jku, pow_add, pow_one]
  linear_combination (-(x⁻¹ ^ a)*(x⁻¹ ^ m)*(x⁻¹ ^ n)*((x - 1)⁻¹)*(x ^ a)*(x ^ m)*(x ^ n)*(x) - (x⁻¹ ^ a)*(x⁻¹ ^ m)*(x⁻¹ ^ n)*((x - 1)⁻¹)*(x ^ a)*(x ^ m)*(x ^ n) + (x⁻¹ ^ a)*(x⁻¹ ^ m)*(x⁻¹ ^ n)*((x - 1)⁻¹)*(x ^ a) - (x⁻¹ ^ a)*(x⁻¹ ^ m)*(x⁻¹ ^ n)*(x ^ a)*(x ^ m)*(x ^ n) + (x⁻¹ ^ a)*(x⁻¹ ^ m)*(x ^ a)*(x ^ m) + (x⁻¹ ^ m)*(x⁻¹ ^ n)*((x - 1)⁻¹)*(x ^ a)*(x ^ n)*(x) + (x⁻¹ ^ m)*(x⁻¹ ^ n)*((x - 1)⁻¹)*(x ^ a)*(x ^ n) - (x⁻¹ ^ m)*(x⁻¹ ^ n)*((x - 1)⁻¹) + (x⁻¹ ^ m)*(x⁻¹ ^ n)*(x ^ a)*(x ^ n) + (x⁻¹ ^ m)*((x - 1)⁻¹)*(x ^ a)*(x ^ m)*(x ^ n)*(x) + (x⁻¹ ^ m)*((x - 1)⁻¹)*(x ^ a)*(x ^ m)*(x ^ n) - (x⁻¹ ^ m)*((x - 1)⁻¹)*(x ^ a) + (x⁻¹ ^ m)*(x ^ a)*(x ^ m)*(x ^ n) - (x⁻¹ ^ m)*(x ^ a) - ((x - 1)⁻¹)*(x ^ a)*(x ^ n)*(x) - ((x - 1)⁻¹)*(x ^ a)*(x ^ n) + ((x - 1)⁻¹) - (x ^ a)*(x ^ n)) * ew + (-(x⁻¹ ^ m)*(((x - 1)⁻¹) + 1)*((x⁻¹ ^ n)*((x - 1)⁻¹)*(x ^ m)*(x ^ n) - (x⁻¹ ^ n)*((x - 1)⁻¹) + (x⁻¹ ^ n)*(x ^ m)*(x ^ n) - (x ^ m))) * ea + (-(((x - 1)⁻¹) + 1)*((x⁻¹ ^ n)*((x - 1)⁻¹)*(x ^ n) + (x⁻¹ ^ n)*(x ^ n) - ((x - 1)⁻¹)*(x ^ a)*(x ^ n) - (x ^ a)*(x ^ n) - 1)) * em + ((((x - 1)⁻¹) + 1)^2*((x⁻¹ ^ m)*(x ^ a) - 1)) * en

/-- The matching identity behind `α^a γ^m ↔ δ^a β^m`, in `x = q²`. -/
theorem match_db_x {x : K} (hx0 : x ≠ 0) (hx : x ≠ 1) (a m n : ℕ) :
    (jk x⁻¹ (a + m + n) * jk x (0 + n + 1) - (jk x⁻¹ a * x⁻¹ ^ m + jk x⁻¹ m)) *
        (x ^ a * x ^ m) = jk x⁻¹ (0 + n) * jk x (a + m + n + 1) := by
  have hx' : x - 1 ≠ 0 := sub_ne_zero.2 hx
  have e : x * x⁻¹ = 1 := mul_inv_cancel₀ hx0
  have ew : (x - 1) * (x - 1)⁻¹ = 1 := mul_inv_cancel₀ hx'
  have ea : x ^ a * x⁻¹ ^ a = 1 := by rw [← mul_pow, e, one_pow]
  have em : x ^ m * x⁻¹ ^ m = 1 := by rw [← mul_pow, e, one_pow]
  have en : x ^ n * x⁻¹ ^ n = 1 := by rw [← mul_pow, e, one_pow]
  have jkx : ∀ k, jk x k = (x ^ k - 1) * (x - 1)⁻¹ := fun k => by
    linear_combination (-(jk x k)) * ew + (x - 1)⁻¹ * jk_mul_sub_one x k
  have jku : ∀ k, jk x⁻¹ k = (x⁻¹ ^ k - 1) * (-x * (x - 1)⁻¹) := fun k => by
    linear_combination (jk x⁻¹ k * (x - 1)⁻¹) * e - jk x⁻¹ k * ew -
      (x * (x - 1)⁻¹) * jk_mul_sub_one x⁻¹ k
  simp only [jkx, jku, pow_add, pow_one, zero_add]
  linear_combination (-(x⁻¹ ^ a)*(x⁻¹ ^ m)*(x⁻¹ ^ n)*((x - 1)⁻¹)*(x ^ a)*(x ^ m)*(x ^ n)*(x) - (x⁻¹ ^ a)*(x⁻¹ ^ m)*(x⁻¹ ^ n)*((x - 1)⁻¹)*(x ^ a)*(x ^ m)*(x ^ n) + (x⁻¹ ^ a)*(x⁻¹ ^ m)*(x⁻¹ ^ n)*((x - 1)⁻¹)*(x ^ a)*(x ^ m) - (x⁻¹ ^ a)*(x⁻¹ ^ m)*(x⁻¹ ^ n)*(x ^ a)*(x ^ m)*(x ^ n) + (x⁻¹ ^ a)*(x⁻¹ ^ m)*(x ^ a)*(x ^ m) + (x⁻¹ ^ n)*((x - 1)⁻¹)*(x ^ a)*(x ^ m)*(x ^ n)*(x) + (x⁻¹ ^ n)*((x - 1)⁻¹)*(x ^ a)*(x ^ m)*(x ^ n) - (x⁻¹ ^ n)*((x - 1)⁻¹) + (x⁻¹ ^ n)*(x ^ a)*(x ^ m)*(x ^ n) - ((x - 1)⁻¹)*(x ^ a)*(x ^ m) + ((x - 1)⁻¹) - (x ^ a)*(x ^ m)) * ew + (-(x⁻¹ ^ m)*(x ^ m)*(((x - 1)⁻¹) + 1)*((x⁻¹ ^ n)*((x - 1)⁻¹)*(x ^ n) - (x⁻¹ ^ n)*((x - 1)⁻¹) + (x⁻¹ ^ n)*(x ^ n) - 1)) * ea + (-(((x - 1)⁻¹) + 1)*((x⁻¹ ^ n)*((x - 1)⁻¹)*(x ^ n) - (x⁻¹ ^ n)*((x - 1)⁻¹) + (x⁻¹ ^ n)*(x ^ n) - 1)) * em + ((((x - 1)⁻¹) + 1)^2*((x ^ a)*(x ^ m) - 1)) * en

theorem qi_sq : qi * qi = ((q : K) * q)⁻¹ := by
  rw [Units.val_inv_eq_inv_val, mul_inv]

/-- Dual pair `α^a β^m ↔ δ^a γ^m`: `(λ_n − s) d² = μ_n`, with `λ`, `μ` the two component
diagonals, `s` the `S`-eigenvalue of `α^a β^m` and `d` the twist of `δ^a γ^m`. -/
theorem eig_match_dg (hx : (q : K) * q ≠ 1) (a m n : ℕ) :
    (cdiag q a m n - (jk (qi * qi) a * ((q : K) * q) ^ m - (q : K) * q * jk ((q : K) * q) m)) *
        ((q : K) ^ a * qi ^ m * ((q : K) ^ a * qi ^ m)) = cdiag q m a n := by
  have hd : (q : K) ^ a * qi ^ m * ((q : K) ^ a * qi ^ m) =
      ((q : K) * q) ^ a * (((q : K) * q) ^ m)⁻¹ := by
    rw [Units.val_inv_eq_inv_val]; ring
  rw [hd, cdiag, cdiag, qi_sq]
  exact match_dg_x (mul_ne_zero q.ne_zero q.ne_zero) hx a m n

/-- Dual pair `α^a γ^m ↔ δ^a β^m`. -/
theorem eig_match_db (hx : (q : K) * q ≠ 1) (a m n : ℕ) :
    (cdiag q (a + m) 0 n - (jk (qi * qi) a * (qi * qi) ^ m + jk (qi * qi) m)) *
        ((q : K) ^ a * (q : K) ^ m * ((q : K) ^ a * (q : K) ^ m)) = cdiag q 0 (a + m) n := by
  have hd : (q : K) ^ a * (q : K) ^ m * ((q : K) ^ a * (q : K) ^ m) =
      ((q : K) * q) ^ a * ((q : K) * q) ^ m := by ring
  rw [hd, cdiag, cdiag, qi_sq]
  exact match_db_x (mul_ne_zero q.ne_zero q.ne_zero) hx a m n

/-! ### Integration by parts against the Haar state -/

section IBP

variable (hq : ∀ n : ℕ, 0 < n → (q : K) ^ n ≠ 1)
include hq

theorem haar_ibp_plus (x z : OqSU2 K q) :
    haarState q (x * fieldPlus q z) = -haarState q (fieldPlus q x * tw z) := by
  have h := haarState_fieldPlus_eq_zero q (fun n hn => (sub_ne_zero.2 (hq n hn)).isUnit) (x * z)
  rw [fieldPlus_mul', map_add] at h
  linear_combination h

theorem haar_ibp_minus (x z : OqSU2 K q) :
    haarState q (x * fieldMinus q z) = -haarState q (fieldMinus q x * tw z) := by
  have h := haarState_fieldMinus_eq_zero q (fun n hn => (sub_ne_zero.2 (hq n hn)).isUnit) (x * z)
  rw [fieldMinus_mul', map_add] at h
  linear_combination h

/-- **`L` moved across the Haar state.** `h(x · L y) = h((L x − S x) · R² y)`. -/
theorem haar_lap_transpose (x y : OqSU2 K q) :
    haarState q (x * lap q y) = haarState q ((lap q x - lapS q x) * tw (tw y)) := by
  have htw : tw (fieldMinus q y) = ((q : K) * q) • fieldMinus q (tw y) := by
    rw [fieldMinus_tw, smul_smul, show (q : K) * q * (qi * qi) = 1 by
      linear_combination ((q : K) * qi + 1) * q_mul_qi q, one_smul]
  rw [lap_apply, haar_ibp_plus q hq, htw, mul_smul_comm, map_smul, haar_ibp_minus q hq,
    lapS_apply, sub_sub_cancel, smul_mul_assoc, map_smul, smul_eq_mul, smul_eq_mul]
  ring

/-- **Biorthogonality from the eigenvalues.** If `L x = λ x`, `S x = s x`, `L y = μ y`,
`R y = d y` and `μ ≠ (λ − s) d²`, then `h(x y) = 0`. -/
theorem haarState_mul_eq_zero_of_eigen {x y : OqSU2 K q} {l s m d : K}
    (hx : lap q x = l • x) (hs : lapS q x = s • x) (hy : lap q y = m • y) (hd : tw y = d • y)
    (hne : m ≠ (l - s) * (d * d)) : haarState q (x * y) = 0 := by
  have h := haar_lap_transpose q hq x y
  rw [hy, hx, hs, hd, map_smul, hd, smul_smul] at h
  simp only [sub_mul, mul_smul_comm, smul_mul_assoc, map_sub, map_smul, smul_eq_mul] at h
  have h' : (m - (l - s) * (d * d)) * haarState q (x * y) = 0 := by linear_combination h
  exact (mul_eq_zero.1 h').resolve_left (sub_ne_zero.2 hne)

/-! ### The two dual pairs -/

theorem sq_pow_ne_one (n : ℕ) : ((q : K) * q) ^ (n + 1) ≠ 1 := by
  rw [← pow_two, ← pow_mul]; exact hq _ (by omega)

/-- **Haar biorthogonality, `α^a β^m ↔ δ^a γ^m`.** The `n'`-th eigenvector on the first-quadrant
component and the `n`-th on the dual component `δ^a γ^m K[ζ]` are Haar-orthogonal for
`n ≠ n'`. -/
theorem haarState_compPoly_compPolyDG (a m : ℕ) {n n' : ℕ} (hnn : n ≠ n') :
    haarState q ((α q ^ a * β q ^ m * ev q (compPoly q a m n')) *
      (δ q ^ a * γ q ^ m * ev q (compPolyDG q a m n))) = 0 := by
  have hS : lapS q (α (R := K) q ^ a * β q ^ m) =
      ((1 * jk (qi * qi) a) * ((q : K) * q) ^ m + -((q : K) * q) * jk ((q : K) * q) m) •
        (α q ^ a * β q ^ m) :=
    lapS_mul_eigen q (lapS_pow_eigen q (s := 1) (by rw [lapS_alpha, one_smul]) (tw_tw_alpha q) a)
      (lapS_pow_eigen q (lapS_beta q) (tw_tw_beta q) m) (tw_tw_pow q (tw_tw_beta q) m)
  have hT : tw (δ (R := K) q ^ a * γ q ^ m) = ((q : K) ^ a * qi ^ m) • (δ q ^ a * γ q ^ m) := by
    rw [map_mul, map_pow, map_pow, (field_twist_generators q).2.2.2,
      (field_twist_generators q).2.2.1, smul_pow, smul_pow, smul_mul_smul_comm]
  refine haarState_mul_eq_zero_of_eigen q hq (lap_compPoly q a m n') (lapS_mul_ev q hS _)
    (lap_compPolyDG q a m n) (tw_mul_ev q hT _) ?_
  have hx : (q : K) * q ≠ 1 := by simpa using sq_pow_ne_one q hq 0
  rw [show (1 * jk (qi * qi) a) * ((q : K) * q) ^ m + -((q : K) * q) * jk ((q : K) * q) m =
      jk (qi * qi) a * ((q : K) * q) ^ m - (q : K) * q * jk ((q : K) * q) m by ring,
    eig_match_dg q hx]
  rcases Nat.lt_or_gt_of_ne hnn with h | h
  · exact (cdiag_injective q (sq_pow_ne_one q hq) m a h).symm
  · exact cdiag_injective q (sq_pow_ne_one q hq) m a h

/-- **Haar biorthogonality, `α^a γ^m ↔ δ^a β^m`.** -/
theorem haarState_compPolyAG_compPolyDB (a m : ℕ) {n n' : ℕ} (hnn : n ≠ n') :
    haarState q ((α q ^ a * γ q ^ m * ev q (compPolyAG q a m n')) *
      (δ q ^ a * β q ^ m * ev q (compPolyDB q a m n))) = 0 := by
  have hS : lapS q (α (R := K) q ^ a * γ q ^ m) =
      ((1 * jk (qi * qi) a) * (qi * qi) ^ m + 1 * jk (qi * qi) m) • (α q ^ a * γ q ^ m) :=
    lapS_mul_eigen q (lapS_pow_eigen q (s := 1) (by rw [lapS_alpha, one_smul]) (tw_tw_alpha q) a)
      (lapS_pow_eigen q (s := 1) (by rw [lapS_gamma, one_smul]) (tw_tw_gamma q) m)
      (tw_tw_pow q (tw_tw_gamma q) m)
  have hT : tw (δ (R := K) q ^ a * β q ^ m) =
      ((q : K) ^ a * (q : K) ^ m) • (δ q ^ a * β q ^ m) := by
    rw [map_mul, map_pow, map_pow, (field_twist_generators q).2.2.2,
      (field_twist_generators q).2.1, smul_pow, smul_pow, smul_mul_smul_comm]
  refine haarState_mul_eq_zero_of_eigen q hq (lap_compPolyAG q a m n') (lapS_mul_ev q hS _)
    (lap_compPolyDB q a m n) (tw_mul_ev q hT _) ?_
  have hx : (q : K) * q ≠ 1 := by simpa using sq_pow_ne_one q hq 0
  rw [show (1 * jk (qi * qi) a) * (qi * qi) ^ m + 1 * jk (qi * qi) m =
      jk (qi * qi) a * (qi * qi) ^ m + jk (qi * qi) m by ring, eig_match_db q hx]
  rcases Nat.lt_or_gt_of_ne hnn with h | h
  · exact (cdiag_injective q (sq_pow_ne_one q hq) 0 (a + m) h).symm
  · exact cdiag_injective q (sq_pow_ne_one q hq) 0 (a + m) h

/-! ### Schur orthogonality of the coaction coefficients -/

/-- The Haar state is an invariant functional in the sense of `QuantumPlaneSchurOrthogonality`. -/
theorem haarState_isInvariant :
    QOU.QuantumGroup.QuantumPlaneSchurOrthogonality.IsInvariant q (haarState q) where
  add x y := map_add _ x y
  smul r x := by rw [map_smul, smul_eq_mul]
  plus := haarState_fieldPlus_eq_zero q (fun n hn => (sub_ne_zero.2 (hq n hn)).isUnit)
  minus := haarState_fieldMinus_eq_zero q (fun n hn => (sub_ne_zero.2 (hq n hn)).isUnit)
  torus u v x := zeroWeightFunctional_torus q (haarMoment q) u v x

/-- **Haar orthogonality of the coaction coefficients across degrees**: `h(t_{ab,j} t_{a'b',j'}) = 0`
when `a + b ≠ a' + b'`. -/
theorem haarState_mc_mul_eq_zero {a b a' b' : ℕ} (hk : a + b ≠ a' + b') (j j' : ℕ) :
    haarState q (QOU.QuantumGroup.QuantumPlaneCoactionSpectrum.mc (q := q) a b j *
      QOU.QuantumGroup.QuantumPlaneCoactionSpectrum.mc (q := q) a' b' j') = 0 :=
  QOU.QuantumGroup.QuantumPlaneSchurOrthogonality.mc_mul_eq_zero hq
    (haarState_isInvariant q hq) hk j j'

/-- `[m+1]_{q²} ≠ 0` when `q` is not a root of unity. -/
theorem qSqNum_ne_zero (m : ℕ) : qSqNum q m ≠ 0 := by
  intro h0
  have g := geom_sum_mul ((q : K) ^ 2) (m + 1)
  simp only [qSqNum, mul_comm 2] at h0
  simp only [← pow_mul, mul_comm 2] at g
  rw [h0, zero_mul] at g
  exact hq (2 * (m + 1)) (by omega) (by rw [mul_comm]; linear_combination -g)

/-- The Haar moments in division-free form: `[m+1]_{q²} h(ζ^m) = (−q)^m`. -/
theorem haarState_moment (m : ℕ) : qSqNum q m * haarState q (zetaB q ^ m) = (-(q : K)) ^ m := by
  rw [haarState_zetaB_pow, haarMoment, mul_left_comm,
    Ring.mul_inverse_cancel _ (isUnit_iff_ne_zero.2 (qSqNum_ne_zero q hq m)), mul_one]

/-- **Schur orthogonality within one degree for the Haar state.** -/
theorem haarState_pair_closed (a b : ℕ) {j : ℕ} (hj : j ≤ a + b) :
    QOU.QuantumGroup.QuantumPlaneSchurPairing.qsqFact q (a + b + 1) *
        QOU.QuantumGroup.QuantumPlaneSchurPairing.symFact q j *
        haarState q (QOU.QuantumGroup.QuantumPlaneCoactionSpectrum.mc (q := q) a b j *
          QOU.QuantumGroup.QuantumPlaneCoactionSpectrum.mc (q := q) b a (a + b - j)) =
      (-1) ^ j * (∏ i ∈ Finset.range j,
          QOU.QuantumGroup.QuantumPlaneSchurPairing.ladderRatio q (a + b) i) *
        ((((q : K) * q) ^ (a * b)) * (-(q : K)) ^ b *
          QOU.QuantumGroup.QuantumPlaneSchurPairing.qsqFact q a *
          QOU.QuantumGroup.QuantumPlaneSchurPairing.qsqFact q b) :=
  QOU.QuantumGroup.QuantumPlaneSchurPairing.pair_closed q (haarState_isInvariant q hq)
    (haarState_moment q hq) a b hj

/-- Within one degree the Haar state pairs `t_{(a,b),j}` only with `t_{(b,a),a+b-j}`. -/
theorem haarState_pair_eq_zero_of_ne {a b a' b' j j' : ℕ}
    (hne : ¬ (a' = b ∧ b' = a ∧ j + j' = a + b)) :
    haarState q (QOU.QuantumGroup.QuantumPlaneCoactionSpectrum.mc (q := q) a b j *
      QOU.QuantumGroup.QuantumPlaneCoactionSpectrum.mc (q := q) a' b' j') = 0 :=
  QOU.QuantumGroup.QuantumPlaneSchurPairing.pair_eq_zero_of_ne q hq (haarState_isInvariant q hq) hne

end IBP

end Haar

end QOU.FluidDynamics.ComponentLap
