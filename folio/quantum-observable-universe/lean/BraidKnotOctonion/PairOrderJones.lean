import BraidKnotOctonion.jet_filtered_knot_factor
import HeckeTemperleyLieb.JonesKnotModEight
import HeckeTemperleyLieb.JonesThreeBraidKnot

/-!
# The pairs of three nucleons do not determine a link

Content block:
[`prop:jet-filtered-knot-factor`](../../../quantum-observable-universe/mass-archimedean-realisation/jet-filtered-knot-factor.md).

Suppose that the knot factor `a(Z, N)` were the Jones polynomial of a braid that has one crossing for
each of the `A (A - 1) / 2` pairs of nucleons. For `A = 3` these are the pairs `01`, `12` and `02`.
The crossing of the strands `0` and `2` is the band `σ₁ σ₀ σ₁⁻¹`.

* `trace_ordered` and `trace_banded` compute the trace of the reduced Burau matrix for the two
  orders `01, 12, 02` and `01, 02, 12`: it is `-(x ^ 3 + 1)` for the first and `0` for the second.
* `jones_sub_eq` computes the difference of the two Jones polynomials, at every unit `√t = s`.
* `jones_ordered_ne_banded`: the Jones polynomials with integer coefficients are different.
* `no_factor_of_pairs`: so no function of the number of nucleons, or of `(Z, N)`, is the Jones
  polynomial of the closure for both orders.
-/

namespace QOU.BraidKnot.PairOrderJones

open QOU.LinkCarrier LaurentPolynomial QOU.SchurWeyl.MarkovTraceAtOne

/-- The positive crossing of the strands `0` and `2`. -/
def band : Braid 2 := σ 1 * σ 0 * (σ 1)⁻¹

/-- The pairs `01`, `12`, `02`, in this order. -/
def ordered : Braid 2 := σ 0 * σ 1 * band

/-- The pairs `01`, `02`, `12`, in this order. -/
def banded : Braid 2 := σ 0 * band * σ 1

theorem banded_eq : banded = σ 0 * σ 1 * σ 0 := by
  simp [banded, band, mul_assoc]

theorem writhe_ordered : Multiplicative.toAdd (writhe 2 ordered) = 3 := by
  simp [ordered, band, _root_.map_mul, _root_.map_inv, writhe_σ]

theorem writhe_banded : Multiplicative.toAdd (writhe 2 banded) = 3 := by
  simp [banded_eq, _root_.map_mul, writhe_σ]

section Trace

variable {R : Type*} [CommRing R]

theorem trace_ordered (x : Rˣ) :
    LinearMap.trace R _ (burau x ordered : Op R (Fin 2)) = -((x : R) ^ 3 + 1) := by
  have hx : (x : R) * ↑x⁻¹ = 1 := Units.mul_inv x
  simp only [ordered, band, _root_.map_mul, _root_.map_inv, burau_σ0, burau_σ1, Units.val_mul]
  change LinearMap.trace R _ (op2 (x : R) 1 0 1 * op2 1 0 (-(x : R)) x *
    (op2 1 0 (-(x : R)) x * op2 (x : R) 1 0 1 * op2 1 0 1 (↑x⁻¹ : R))) = _
  rw [op2_mul, op2_mul, op2_mul, op2_mul, trace_op2]
  linear_combination -hx

theorem trace_banded (x : Rˣ) :
    LinearMap.trace R _ (burau x banded : Op R (Fin 2)) = 0 := by
  simp only [banded_eq, _root_.map_mul, burau_σ0, burau_σ1, Units.val_mul]
  change LinearMap.trace R _ (op2 (x : R) 1 0 1 * op2 1 0 (-(x : R)) x * op2 (x : R) 1 0 1) = _
  rw [op2_mul, op2_mul, trace_op2]
  ring

variable {s : Rˣ}

-- Ref: [jones1987] (the Jones polynomial of a closed 3-braid by the Burau trace)
/-- The difference of the Jones polynomials of the two closures, at `√t = s`. -/
theorem jones_sub_eq {V : BraidClosure → R} (hV : IsJones s V) :
    V (close ⟨2, ordered⟩) - V (close ⟨2, banded⟩) = (s : R) ^ 3 - (s : R) ^ 9 := by
  have hi : (s : R) * ↑s⁻¹ = 1 := Units.mul_inv s
  have h1 := jones_eq_burau_trace hV ordered
  have h2 := jones_eq_burau_trace hV banded
  rw [writhe_ordered, trace_ordered] at h1
  rw [writhe_banded, trace_banded] at h2
  have e3 : ∀ u : Rˣ, u ^ (3 : ℤ) = u ^ 3 := fun u => by exact_mod_cast zpow_natCast u 3
  simp only [e3, Units.val_pow_eq_pow_val, Units.val_neg] at h1 h2
  have h6 : (s : R) ^ 6 * (↑s⁻¹ : R) ^ 6 = 1 := by rw [← mul_pow, hi, one_pow]
  linear_combination (s : R) ^ 6 * (h1 - h2) -
    (V (close ⟨2, ordered⟩) - V (close ⟨2, banded⟩)) * h6 + (s : R) ^ 3 * h6

end Trace

-- Ref: [jones1987] (the Jones polynomial of a closed 3-braid by the Burau trace)
/-- **The order of the pairs matters.** The two closures have different Jones polynomials. -/
theorem jones_ordered_ne_banded {V : BraidClosure → ℤ[T;T⁻¹]} (hV : IsJones sqrtT V) :
    V (close ⟨2, ordered⟩) ≠ V (close ⟨2, banded⟩) := by
  intro h
  have h1 := jones_sub_eq hV
  rw [h, sub_self] at h1
  have e1 : ((sqrtT : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) = T 1 := rfl
  have e2 : (T 9 : ℤ[T;T⁻¹]) = T 3 := by
    rw [e1, T_pow, T_pow] at h1
    exact (sub_eq_zero.mp h1.symm).symm
  exact absurd ((AddMonoidAlgebra.single_left_inj (one_ne_zero (α := ℤ))).1 e2) (by decide)

/-- **No factor of `(Z, N)`.** No table is the Jones polynomial of the quotient braid for both
orders of the pairs of three nucleons. -/
theorem no_factor_of_pairs {V : BraidClosure → ℤ[T;T⁻¹]} (hV : IsJones sqrtT V) :
    ¬ ∃ a : ℕ → ℕ → ℤ[T;T⁻¹], ∀ Z N, Z + N = 3 →
      a Z N = V (close ⟨2, ordered⟩) ∧ a Z N = V (close ⟨2, banded⟩) := by
  rintro ⟨a, ha⟩
  exact jones_ordered_ne_banded hV ((ha 1 2 rfl).1.symm.trans (ha 1 2 rfl).2)

-- Ref: [jones1987] (the Jones polynomial of a closed braid on three strands)
/-- **The pairs of nucleons do not determine a link.** The Jones polynomials at `√t = s` of the two
orders differ by `s ^ 3 - s ^ 9`, and no function of `(Z, N)` gives the polynomial for both. -/
theorem pairs_do_not_determine_link :
    (∀ {R : Type*} [CommRing R] {s : Rˣ} {V : BraidClosure → R}, IsJones s V →
      V (close ⟨2, ordered⟩) - V (close ⟨2, banded⟩) = (s : R) ^ 3 - (s : R) ^ 9) ∧
    ∀ {V : BraidClosure → ℤ[T;T⁻¹]}, IsJones sqrtT V →
      ¬ ∃ a : ℕ → ℕ → ℤ[T;T⁻¹], ∀ Z N, Z + N = 3 →
        a Z N = V (close ⟨2, ordered⟩) ∧ a Z N = V (close ⟨2, banded⟩) :=
  ⟨fun hV => jones_sub_eq hV, fun hV => no_factor_of_pairs hV⟩

end QOU.BraidKnot.PairOrderJones
