import BraidKnotOctonion.Model.GLnTrace
import HeckeTemperleyLieb.BarAntiInvolution
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.RingTheory.Localization.Away.Basic

/-!
# The bar anti-involution over `ℤ[q, q⁻¹]` and the Markov trace with parameter `q³/(q² + 1)`

`kl_bar_hecke_anti_involution` is the statement of the proposition on the bar anti-involution of
the Hecke algebra `H` over `A = ℤ[q, q⁻¹]`, on `n ≥ 1` generators:

1. there is exactly one additive `S : H → H` that reverses products, is semilinear for `q ↦ q⁻¹`
   and sends `σ_i` to `σ_i⁻¹`; it is an involution, `S q = q⁻¹` and `S h = -h`;
2. no `A`-linear map that reverses products sends `σ_i` to `σ_i⁻¹`;
3. over `L = A[(q² + 1)⁻¹]` the Markov trace with parameter `z = q³/(q² + 1)` exists, and
   `tr (S x)` is `tr x` with `q` replaced by `q⁻¹`, for every `x` of `H`; on a generator it is
   `z - h = q⁻⁴ z`, which is not `z`;
4. `x + S x` is fixed by `S`, and `σ_i + σ_i⁻¹ = 2 σ_i - h`.

The general theorems are in `HeckeTemperleyLieb.BarAntiInvolution`, over any commutative ring with
an involution that exchanges `q` and `q⁻¹`.

Ref: [kazhdan-lusztig1979] §1.
-/

namespace QOU.Hecke.BarAntiLaurent

open LaurentPolynomial QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset HeckeTemperleyLieb.BarAntiInvolution

/-- `ℤ[q, q⁻¹]`. -/
abbrev A : Type := LaurentPolynomial ℤ

/-- The substitution `q ↦ q⁻¹`. -/
noncomputable def τ : A →+* A := (LaurentPolynomial.invert (R := ℤ)).toRingHom

theorem T_mul : (T 1 : A) * T (-1) = 1 := by rw [← T_add]; simp

theorem τ_q : τ (T 1 : A) = T (-1) := LaurentPolynomial.invert_T 1

theorem τ_qi : τ (T (-1) : A) = T 1 := by
  have h : τ (T (-1) : A) = T (-(-1)) := LaurentPolynomial.invert_T (-1)
  simpa using h

theorem τ_invol : Function.Involutive τ := LaurentPolynomial.involutive_invert

/-- `h = q - q⁻¹`. -/
noncomputable def h : A := T 1 - T (-1)

/-- The value at `q = 2` in the integers modulo `7`, where `q⁻¹ = 4`. -/
noncomputable def at2 : A →+* ZMod 7 :=
  LaurentPolynomial.eval₂ (Int.castRingHom (ZMod 7)) ⟨2, 4, by decide, by decide⟩

theorem at2_q : at2 (T 1) = 2 := by simp [at2]

theorem at2_qi : at2 (T (-1)) = 4 := by
  have e : (2 : ZMod 7) * at2 (T (-1)) = 1 := by rw [← at2_q, ← map_mul, T_mul, map_one]
  have e7 : (7 : ZMod 7) = 0 := by decide
  linear_combination 4 * e - at2 (T (-1)) * e7

theorem two_h_ne_zero : 2 * h ≠ 0 := by
  intro H
  have e := congrArg at2 H
  rw [h, map_mul, map_sub, at2_q, at2_qi, map_ofNat, map_zero] at e
  exact absurd e (by decide)

/-- `ℤ[q, q⁻¹, (q² + 1)⁻¹]`. -/
abbrev L : Type := Localization.Away ((T 1 : A) ^ 2 + 1)

/-- The inclusion of the coefficients. -/
noncomputable def ι : A →+* L := algebraMap A L

theorem isUnit_ι : IsUnit (ι ((T 1 : A) ^ 2 + 1)) := IsLocalization.Away.algebraMap_isUnit _

theorem isUnit_ι_τ : IsUnit ((ι.comp τ) ((T 1 : A) ^ 2 + 1)) := by
  have hT : IsUnit (ι (T (-1) : A)) :=
    (isUnit_of_mul_eq_one _ (T 1) (by rw [mul_comm, T_mul])).map ι
  have e : (ι.comp τ) ((T 1 : A) ^ 2 + 1) = ι (T (-1)) ^ 2 * ι ((T 1 : A) ^ 2 + 1) := by
    have e1 : ((T (-1) : A)) ^ 2 + 1 = T (-1) ^ 2 * (T 1 ^ 2 + 1) := by
      linear_combination -(T 1 * T (-1) + 1 : A) * T_mul
    rw [RingHom.comp_apply, map_add, map_pow, map_one, τ_q, e1, map_mul, map_pow]
  rw [e]
  exact (hT.pow 2).mul isUnit_ι

/-- The substitution `q ↦ q⁻¹` on `L`. -/
noncomputable def τL : L →+* L := IsLocalization.Away.lift ((T 1 : A) ^ 2 + 1) isUnit_ι_τ

theorem τL_ι (a : A) : τL (ι a) = ι (τ a) := IsLocalization.Away.lift_eq _ isUnit_ι_τ a

theorem τL_invol : Function.Involutive τL := by
  have e : τL.comp τL = RingHom.id L := by
    apply IsLocalization.ringHom_ext (Submonoid.powers ((T 1 : A) ^ 2 + 1))
    refine RingHom.ext fun a => ?_
    change τL (τL (ι a)) = ι a
    rw [τL_ι, τL_ι, τ_invol]
  exact fun x => RingHom.congr_fun e x

theorem ι_injective : Function.Injective ι := by
  refine IsLocalization.injective L (M := Submonoid.powers ((T 1 : A) ^ 2 + 1)) (powers_le_nonZeroDivisors_of_noZeroDivisors ?_)
  intro H
  have e := congrArg at2 H
  rw [map_add, map_pow, at2_q, map_one, map_zero] at e
  exact absurd e (by decide)

/-- The inverse of `q² + 1` in `L`. -/
noncomputable def u : L := ((isUnit_ι.unit⁻¹ : Lˣ) : L)

theorem ι_sq : ι ((T 1 : A) ^ 2 + 1) = ι (T 1) ^ 2 + 1 := by rw [map_add, map_pow, map_one]

theorem u_spec : (ι (T 1) ^ 2 + 1) * u = 1 := by rw [← ι_sq]; exact isUnit_ι.mul_val_inv

/-- The Markov parameter `z = q³/(q² + 1)`. -/
noncomputable def z : L := ι (T 1) ^ 3 * u

theorem z_spec : (ι (T 1) ^ 2 + 1) * z = ι (T 1) ^ 3 := by
  rw [z]; linear_combination ι (T 1) ^ 3 * u_spec

theorem ι_mul : ι (T 1) * ι (T (-1)) = 1 := by rw [← map_mul, T_mul, map_one]

/-- The Markov trace with parameter `q³/(q² + 1)`, from the quantum trace of the `GL₂` model. -/
theorem exists_markov : Nonempty (MarkovTraceFamily L (ι (T 1)) (ι (T (-1))) z) := by
  have hd : (∑ i, QOU.OrientedSkein.GLn.wt 2 (ι (T 1)) (ι (T (-1))) i) *
      (ι (T 1) * u) = 1 := by
    simp only [Fin.sum_univ_two, QOU.OrientedSkein.GLn.wt, QOU.OrientedSkein.GLn.W]
    simp
    linear_combination u_spec + u * ι_mul
  have e : ι (T 1) ^ 2 * (ι (T 1) * u) = z := by rw [z]; ring
  exact ⟨e ▸ QOU.OrientedSkein.GLn.markovFamily (n := 2) (ι (T 1)) (ι (T (-1))) ι_mul _ hd⟩

/-- The bar anti-involution over `ℤ[q, q⁻¹]`. -/
noncomputable def S (n : ℕ) : Hecke A (T 1) (T (-1)) n → Hecke A (T 1) (T (-1)) n :=
  barAnti T_mul τ τ_q τ_qi n

/-- **The proposition on the bar anti-involution**, for `n ≥ 1` generators (`i₀` is one of them).
The four parts are described at the top of the file. -/
theorem kl_bar_hecke_anti_involution (n : ℕ) (i₀ : Fin n) :
    ((∃! S' : Hecke A (T 1) (T (-1)) n → Hecke A (T 1) (T (-1)) n, IsBarAnti τ S') ∧
      IsBarAnti τ (S n) ∧ Function.Involutive (S n) ∧
      (∀ c : A, S n (algebraMap A _ c) = algebraMap A _ (τ c)) ∧ τ (T 1) = T (-1) ∧ τ h = -h) ∧
    (¬ ∃ φ : Hecke A (T 1) (T (-1)) n →ₗ[A] Hecke A (T 1) (T (-1)) n,
      (∀ x y, φ (x * y) = φ y * φ x) ∧
        ∃ i, φ (Hecke.σ A _ _ n i) = Hecke.σInv A _ _ n i) ∧
    (Nonempty (MarkovTraceFamily L (ι (T 1)) (ι (T (-1))) z) ∧
      ∀ T' : MarkovTraceFamily L (ι (T 1)) (ι (T (-1))) z,
        (∀ x, T'.tr n (baseMap ι _ _ n (S n x)) = τL (T'.tr n (baseMap ι _ _ n x))) ∧
        ∀ i, T'.tr n (baseMap ι _ _ n (S n (Hecke.σ A _ _ n i))) = z - ι h ∧
          z - ι h = τL z ∧ z - ι h = ι (T (-1)) ^ 4 * z ∧
          T'.tr n (baseMap ι _ _ n (Hecke.σ A _ _ n i)) = z ∧ z - ι h ≠ z) ∧
    (∀ x, S n (x + S n x) = x + S n x) ∧
    ∀ i, Hecke.σ A (T 1) (T (-1)) n i + Hecke.σInv A _ _ n i =
      (2 : A) • Hecke.σ A _ _ n i - h • 1 := by
  have hz := tau_param ι_mul τL (by rw [τL_ι, τ_q]) (ι_sq ▸ isUnit_ι) z_spec
  have hh : ι h = ι (T 1) - ι (T (-1)) := by rw [h, map_sub]
  have hSσ : ∀ i, S n (Hecke.σ A _ _ n i) = Hecke.σInv A _ _ n i :=
    (barAnti_isBarAnti T_mul τ τ_q τ_qi).sigma
  have hTr : ∀ (T' : MarkovTraceFamily L (ι (T 1)) (ι (T (-1))) z) (x),
      T'.tr n (baseMap ι _ _ n (S n x)) = τL (T'.tr n (baseMap ι _ _ n x)) := by
    intro T' x
    rw [S, ← barAnti_baseMap T_mul τ τ_q τ_qi ι τL τL_ι ι_mul (by rw [τL_ι, τ_q])
      (by rw [τL_ι, τ_qi]), trace_barAnti _ _ _ _ τL_invol hz.1]
  refine ⟨⟨existsUnique_barAnti T_mul τ τ_q τ_qi τ_invol i₀, barAnti_isBarAnti T_mul τ τ_q τ_qi,
    barAnti_involutive T_mul τ τ_q τ_qi τ_invol, barAnti_algebraMap T_mul τ τ_q τ_qi, τ_q, ?_⟩,
    ?_, ⟨exists_markov, fun T' => ⟨hTr T', fun i => ⟨?_, ?_, ?_, ?_, ?_⟩⟩⟩,
    barAnti_add_self T_mul τ τ_q τ_qi τ_invol, fun i => ?_⟩
  · rw [h, map_sub, τ_q, τ_qi, neg_sub]
  · rintro ⟨φ, hmul, i, hσ⟩
    exact two_h_ne_zero (two_mul_eq_zero_of_linear T_mul φ hmul i hσ)
  · rw [hTr, baseMap_σ, trace_sigma, hz.1, hh]
  · rw [hh, hz.1]
  · rw [hh, hz.2]
  · rw [baseMap_σ, trace_sigma]
  · intro H
    have h0 : ι h = 0 := by linear_combination -H
    exact two_h_ne_zero (by rw [ι_injective (h0.trans (map_zero ι).symm), mul_zero])
  · rw [← hSσ, S, sigma_add_barAnti, h]

end QOU.Hecke.BarAntiLaurent
