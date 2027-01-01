import MathlibExt.ValuationOfRoots
import QOU.Observations.SpectralNormalForm
import Mathlib.Algebra.Order.Ring.Archimedean

/-!
# The spectral normal form is a theorem for the archimedean leading exponent

Content block: [`prop:spectral-normal-form`](../../../appendix-surreals/spectral-normal-form.md).

`SpectralNormalForm K Γ` says that the order of `K` and a leading exponent `Ow` agree: a non-zero
`x` is infinitesimal exactly when `Ow x < 0`, and it is not finite exactly when `0 < Ow x`.

* `spectral_exponents` is the statement of the block; it collects the results below.
* `archimedeanOw` is the leading exponent that the order of `K` itself defines: the archimedean
  class of `x`, with the sign reversed so that large elements have a large exponent.
  `archimedeanOmegaOrder` proves the axioms of `OmegaOrder` for it, for every `SurrealBase K`.
* `spectralNormalForm_archimedean` proves `SpectralNormalForm` for this exponent.
* `not_spectralNormalForm_trivial` shows that the choice of exponent matters: for the trivial
  exponent (`0` on every non-zero element), which also satisfies `OmegaOrder`, the class is empty.
* `exists_nsmul_archimedeanOw_eq` treats eigenvalues. The eigenvalues of a matrix whose
  entries are rational in an infinitesimal `e` are roots of its characteristic polynomial. Each
  non-zero one has an exponent that is a rational multiple of the exponent of `e`, with
  denominator at most the degree. So there are no transfinite
  exponents.
* `two_nsmul_archimedeanOw_eq` and `archimedeanOw_ne_zsmul_of_sq` show that the denominator is
  needed: if `x ^ 2 = e`, as for the eigenvalues of `[[0, 1], [e, 0]]`, then the exponent of `x`
  is half that of `e`, and it is not an integer multiple of it. So an eigenvalue need not be a
  rational function of `e`.
-/

namespace QOU.AppendixSurreals

open SurrealField OmegaOrder Polynomial

universe u

variable {K : Type u} [SurrealBase K]

/-- The exponent group: the archimedean classes of the non-zero elements of `K`, with the
order reversed. -/
abbrev ArchimedeanExponent (K : Type u) [SurrealBase K] : Type u :=
  (AddUnits (ArchimedeanClass K))ᵒᵈ

/-- The archimedean class of a non-zero element, as an additive unit. -/
noncomputable def classUnit (x : K) (hx : x ≠ 0) : AddUnits (ArchimedeanClass K) where
  val := ArchimedeanClass.mk x
  neg := ArchimedeanClass.mk x⁻¹
  val_neg := by rw [← ArchimedeanClass.mk_mul, mul_inv_cancel₀ hx, ArchimedeanClass.mk_one]
  neg_val := by rw [← ArchimedeanClass.mk_mul, inv_mul_cancel₀ hx, ArchimedeanClass.mk_one]

/-- The leading exponent defined by the order of `K`. -/
noncomputable def archimedeanOw (x : K) : WithTop (ArchimedeanExponent K) :=
  if hx : x = 0 then ⊤ else ((OrderDual.toDual (classUnit x hx) : ArchimedeanExponent K) :
    WithTop (ArchimedeanExponent K))

theorem archimedeanOw_zero : archimedeanOw (0 : K) = ⊤ := dif_pos rfl

theorem archimedeanOw_of_ne {x : K} (hx : x ≠ 0) :
    archimedeanOw x = ((OrderDual.toDual (classUnit x hx) : ArchimedeanExponent K) :
      WithTop (ArchimedeanExponent K)) := dif_neg hx

theorem classUnit_mul {x y : K} (hx : x ≠ 0) (hy : y ≠ 0) :
    classUnit (x * y) (mul_ne_zero hx hy) = classUnit x hx + classUnit y hy :=
  AddUnits.ext (ArchimedeanClass.mk_mul x y)

theorem archimedeanOw_mul (x y : K) :
    archimedeanOw (x * y) = archimedeanOw x + archimedeanOw y := by
  by_cases hx : x = 0
  · rw [hx, zero_mul, archimedeanOw_zero, top_add]
  by_cases hy : y = 0
  · rw [hy, mul_zero, archimedeanOw_zero, add_top]
  rw [archimedeanOw_of_ne hx, archimedeanOw_of_ne hy, archimedeanOw_of_ne (mul_ne_zero hx hy),
    classUnit_mul hx hy]
  rfl

/-- The archimedean class of a non-zero embedded real is `0`. -/
theorem mk_ofReal {r : ℝ} (hr : r ≠ 0) : ArchimedeanClass.mk (ofReal (K := K) r) = 0 :=
  ArchimedeanClass.mk_map_of_archimedean' ⟨ofReal, ofReal_strictMono.monotone⟩ hr

theorem archimedeanOw_eq_zero_iff {x : K} (hx : x ≠ 0) :
    archimedeanOw x = 0 ↔ ArchimedeanClass.mk x = 0 := by
  rw [archimedeanOw_of_ne hx, ← WithTop.coe_zero, WithTop.coe_inj]
  exact ⟨fun h => congrArg (fun g => (OrderDual.ofDual g).val) h, fun h => AddUnits.ext h⟩

theorem archimedeanOw_neg_iff {x : K} (hx : x ≠ 0) :
    archimedeanOw x < 0 ↔ 0 < ArchimedeanClass.mk x := by
  rw [archimedeanOw_of_ne hx, ← WithTop.coe_zero, WithTop.coe_lt_coe]
  exact Iff.rfl

theorem archimedeanOw_pos_iff {x : K} (hx : x ≠ 0) :
    0 < archimedeanOw x ↔ ArchimedeanClass.mk x < 0 := by
  rw [archimedeanOw_of_ne hx, ← WithTop.coe_zero, WithTop.coe_lt_coe]
  exact Iff.rfl

/-- **The order of `K` defines a leading exponent.** -/
noncomputable def archimedeanOmegaOrder (K : Type u) [SurrealBase K] :
    OmegaOrder K ℝ (ArchimedeanExponent K) where
  Ow := archimedeanOw
  Ow_zero := archimedeanOw_zero
  Ow_mul := archimedeanOw_mul
  Ow_algebraMap_mul r x hr := by
    have hr0 : r ≠ 0 := by rintro rfl; exact hr (map_zero _)
    rw [archimedeanOw_mul, (archimedeanOw_eq_zero_iff hr).mpr (mk_ofReal hr0), zero_add]

theorem isFinite_iff {x : K} : IsFinite x ↔ 0 ≤ ArchimedeanClass.mk x := by
  rw [← ArchimedeanClass.mk_one, ArchimedeanClass.mk_le_mk]
  simp only [abs_one, nsmul_eq_mul, mul_one]
  exact Iff.rfl

theorem isInfinitesimal_iff {x : K} : IsInfinitesimal x ↔ 0 < ArchimedeanClass.mk x := by
  rw [← ArchimedeanClass.mk_one, ArchimedeanClass.mk_lt_mk]
  simp only [abs_one, nsmul_eq_mul]
  constructor
  · intro h n
    have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    have h1 := h ((n : ℝ) + 1)⁻¹ (inv_pos.mpr hn)
    have hK : (0 : K) < (n : K) + 1 := by positivity
    rw [map_inv₀, map_add, map_natCast, map_one] at h1
    have h2 := mul_lt_mul_of_pos_left h1 hK
    rw [mul_inv_cancel₀ hK.ne'] at h2
    linarith [abs_nonneg x]
  · intro h ε hε
    obtain ⟨n, hn⟩ := exists_nat_gt ε⁻¹
    have hn0 : (0 : ℝ) < n := (inv_pos.mpr hε).trans hn
    have h1 : 1 < (n : ℝ) * ε := by
      have := mul_lt_mul_of_pos_right hn hε
      rwa [inv_mul_cancel₀ hε.ne'] at this
    have h2 := ofReal_strictMono (K := K) h1
    rw [map_one, map_mul, map_natCast] at h2
    exact lt_of_mul_lt_mul_left ((h n).trans h2) (Nat.cast_nonneg n)

-- Ref: [conway1976] §III (Conway normal form)
/-- **The spectral normal form holds** for the exponent that the order defines, for every `K`. -/
theorem spectralNormalForm_archimedean (K : Type u) [SurrealBase K] :
    @SpectralNormalForm K _ (ArchimedeanExponent K) _ _ (archimedeanOmegaOrder K) :=
  letI := archimedeanOmegaOrder K
  { infinitesimal_iff_Ow_neg := fun _ hx =>
      isInfinitesimal_iff.trans (archimedeanOw_neg_iff hx).symm
    not_finite_iff_Ow_pos := fun _ hx =>
      (not_congr isFinite_iff).trans (not_le.trans (archimedeanOw_pos_iff hx).symm) }

/-- The trivial exponent: `0` on every non-zero element. -/
noncomputable def trivialOmegaOrder (K : Type u) [SurrealBase K] : OmegaOrder K ℝ ℤ where
  Ow x := if x = 0 then ⊤ else 0
  Ow_zero := if_pos rfl
  Ow_mul x y := by
    by_cases hx : x = 0
    · simp [hx]
    · by_cases hy : y = 0 <;> simp [hx, hy]
  Ow_algebraMap_mul r x hr := by
    by_cases hx : x = 0 <;> simp [hx, hr]

/-- **The exponent cannot be arbitrary.** The trivial exponent satisfies `OmegaOrder`, and
`SpectralNormalForm` fails for it, on every `K`. -/
theorem not_spectralNormalForm_trivial (K : Type u) [SurrealBase K] :
    ¬ @SpectralNormalForm K _ ℤ _ _ (trivialOmegaOrder K) := by
  intro h
  letI := trivialOmegaOrder K
  have hω : (omegaSurreal : K) ≠ 0 := by
    have := omegaSurreal_gt_natCast (K := K) 0
    rw [Nat.cast_zero] at this
    exact this.ne'
  have hnf : ¬ IsFinite (omegaSurreal : K) := fun ⟨n, hn⟩ =>
    absurd ((le_abs_self _).trans hn) (not_le.mpr (omegaSurreal_gt_natCast n))
  have h1 := (h.not_finite_iff_Ow_pos _ hω).mp hnf
  have h2 : Ow (S := ℝ) (Γ := ℤ) (omegaSurreal : K) = 0 := if_neg hω
  rw [h2] at h1
  exact lt_irrefl _ h1

section Exponents

variable {e : K}

theorem archimedeanOw_nsmul_eq_zsmul_iff {x : K} (hx : x ≠ 0) (he : e ≠ 0) (n : ℕ) (m : ℤ) :
    n • classUnit x hx = m • classUnit e he ↔
      n • ArchimedeanClass.mk x = m • ArchimedeanClass.mk e := by
  rw [← AddUnits.val_inj]
  push_cast
  exact Iff.rfl

-- Ref: [conway1976] §III (Conway normal form)
/-- **Exponents of eigenvalues are rational.** Let `e ≠ 0` be infinitesimal and let every
coefficient of `p` be a quotient `r(e) / s(e)` of real polynomials. For a non-zero root `x` of
`p`, there are `m` and `1 ≤ n ≤ natDegree p` with `n • class x = m • class e`. -/
theorem exists_nsmul_archimedeanOw_eq (he : e ≠ 0) (hinf : IsInfinitesimal e) {p : K[X]}
    (hp : p ≠ 0)
    (hrat : ∀ i, ∃ r s : ℝ[X], aeval e s ≠ 0 ∧ p.coeff i * aeval e s = aeval e r)
    {x : K} (hx : x ≠ 0) (hroot : p.IsRoot x) :
    ∃ (n : ℕ) (m : ℤ), 0 < n ∧ n ≤ p.natDegree ∧
      n • classUnit x hx = m • classUnit e he := by
  obtain ⟨n, m, hn, hle, h⟩ :=
    (ArchimedeanClass.addValuation K).exists_nsmul_eq_zsmul_of_isRoot_of_rational (S := ℝ)
      (fun _ h => ArchimedeanClass.mk_eq_top_iff.mp h) (fun s hs => mk_ofReal hs)
      (fun h => he (ArchimedeanClass.mk_eq_top_iff.mp h)) (isInfinitesimal_iff.mp hinf) hp hrat
      (fun h => hx (ArchimedeanClass.mk_eq_top_iff.mp h)) hroot
  exact ⟨n, m, hn, hle, (archimedeanOw_nsmul_eq_zsmul_iff hx he n m).mpr h⟩

/-- If `x ^ 2 = e`, then twice the exponent of `x` is the exponent of `e`. -/
theorem two_nsmul_archimedeanOw_eq {x : K} (hx : x ≠ 0) (he : e ≠ 0) (h : x ^ 2 = e) :
    2 • classUnit x hx = classUnit e he := by
  subst h
  rw [two_nsmul, ← classUnit_mul hx hx]
  exact AddUnits.ext (congrArg ArchimedeanClass.mk (sq x).symm)

/-- **The denominator is needed.** If `x ^ 2 = e` with `e ≠ 0` infinitesimal, then the exponent of
`x` is not an integer multiple of the exponent of `e`. -/
theorem archimedeanOw_ne_zsmul_of_sq {x : K} (hx : x ≠ 0) (he : e ≠ 0) (hinf : IsInfinitesimal e)
    (h : x ^ 2 = e) (m : ℤ) : classUnit x hx ≠ m • classUnit e he := by
  intro hm
  have h2 := two_nsmul_archimedeanOw_eq hx he h
  rw [hm, ← natCast_zsmul, ← mul_zsmul] at h2
  have h3 : ((((2 : ℕ) : ℤ) * m) - 1) • classUnit e he = 0 := by
    rw [sub_zsmul, one_zsmul, h2]; exact add_neg_cancel _
  have hne : ((2 : ℕ) : ℤ) * m - 1 ≠ 0 := by omega
  have h4 : (((2 : ℕ) : ℤ) * m - 1).natAbs • classUnit e he = 0 := by
    rcases Int.natAbs_eq (((2 : ℕ) : ℤ) * m - 1) with hk | hk
    · rw [← natCast_zsmul, ← hk, h3]
    · rw [← natCast_zsmul, ← neg_eq_zero, ← neg_zsmul, ← hk, h3]
  have h5 := congrArg AddUnits.val h4
  rw [AddUnits.val_nsmul_eq_nsmul_val] at h5
  exact (nsmul_pos (isInfinitesimal_iff.mp hinf) (Int.natAbs_ne_zero.mpr hne)).ne' h5

end Exponents

-- Ref: [gonshor1986] (exponents in the normal form)
/-- **Exponents of eigenvalues.** Signs of exponents detect infinitesimal and infinite elements.
Let `e ≠ 0` be infinitesimal. The exponent of a non-zero root of a polynomial of degree `N`, with
coefficients rational in `e`, is `m / n` times the exponent of `e` with `1 ≤ n ≤ N`. If `x ^ 2 = e`,
then it is half the exponent of `e` and not an integer multiple of it. -/
theorem spectral_exponents (K : Type u) [SurrealBase K] :
    (∀ x : K, x ≠ 0 → (IsInfinitesimal x ↔ archimedeanOw x < 0) ∧
      (¬ IsFinite x ↔ 0 < archimedeanOw x)) ∧
    ∀ (e : K) (he : e ≠ 0), IsInfinitesimal e →
      (∀ p : K[X], p ≠ 0 →
        (∀ i, ∃ r s : ℝ[X], aeval e s ≠ 0 ∧ p.coeff i * aeval e s = aeval e r) →
        ∀ (x : K) (hx : x ≠ 0), p.IsRoot x → ∃ (n : ℕ) (m : ℤ), 0 < n ∧ n ≤ p.natDegree ∧
          n • classUnit x hx = m • classUnit e he) ∧
      ∀ (x : K) (hx : x ≠ 0), x ^ 2 = e → 2 • classUnit x hx = classUnit e he ∧
        ∀ m : ℤ, classUnit x hx ≠ m • classUnit e he :=
  ⟨fun _ hx => ⟨isInfinitesimal_iff.trans (archimedeanOw_neg_iff hx).symm,
      (not_congr isFinite_iff).trans (not_le.trans (archimedeanOw_pos_iff hx).symm)⟩,
    fun _ he hinf => ⟨fun _ hp hrat _ hx hroot => exists_nsmul_archimedeanOw_eq he hinf hp hrat hx hroot,
      fun _ hx h => ⟨two_nsmul_archimedeanOw_eq hx he h, archimedeanOw_ne_zsmul_of_sq hx he hinf h⟩⟩⟩

end QOU.AppendixSurreals
