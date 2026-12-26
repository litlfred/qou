import QOU.Transcendental.BraidKnotOctonion.WenzlPath.CoefficientsReal
import QOU.Transcendental.BraidKnotOctonion.WenzlPath.CoefficientsCircle

/-!
# Wenzl 1988, Lemma 2.1

All six parts of the lemma on the coefficients `a_d(q)` in one statement. Parts (i), (ii), (iii) and
(vi) hold over a commutative ring, part (iv) is about real `q ≥ 1` and part (v) about
`q = e^{2πix}`.

Archimedean step: T3 wenzl_lemma_2_1
-/

set_option autoImplicit false

namespace QOU.WenzlPath.LemmaTwoOne

open Filter Topology Complex

/-- **Wenzl 1988, Lemma 2.1.** The conjuncts are

* (i), (ii), (iii), (vi) over a commutative ring in which `1 + q` and the q-integers in the
  denominators are units (`wenzl_lemma_2_1_algebraic`);
* (iv) for real `q ≥ 1` (`wenzl_lemma_2_1_iv`);
* (v) for `q = e^{2πix}`, `0 < x < 1/2` (`wenzl_lemma_2_1_v`). For `x = 0` it is (iv) at `q = 1`.

Cited result: wenzl1988#lemma:2.1 -/
theorem wenzl_lemma_2_1 {R : Type*} [CommRing R] :
    (∀ q : Rˣ, IsUnit (1 + (q : R)) →
      (∀ d : ℤ, IsUnit (qInt q d) → aCoeff q d + aCoeff q (-d) = 1) ∧
      (∀ k m l : ℤ, k + m = l → IsUnit (qInt q k) → IsUnit (qInt q m) → IsUnit (qInt q l) →
        (1 + (q : R)) ^ 2 * (aCoeff q k * aCoeff q (-l) + aCoeff q (-k) * aCoeff q (-m)
          - aCoeff q (-l) * aCoeff q (-m)) = q ∧
        (1 + (q : R)) ^ 2 * (aCoeff q (-k) * aCoeff q l + aCoeff q k * aCoeff q m
          - aCoeff q l * aCoeff q m) = q ∧
        (1 + (q : R)) ^ 2 * (aCoeff q k * aCoeff q (-l) + aCoeff q l * aCoeff q (-m)
          - aCoeff q k * aCoeff q (-m)) = q) ∧
      (∀ d : ℤ, IsUnit (qInt q d) → IsUnit (qInt q (d + 1)) →
        (1 + (q : R)) ^ 2 * (aCoeff q d * aCoeff q (-d - 1)) = q) ∧
      (∀ d : ℤ, IsUnit (qInt q d) → aCoeff q⁻¹ d = aCoeff q d) ∧
      ((∀ r : R, (1 - (q : R)) * r = 0 → r = 0) → ∀ m n : ℤ, IsUnit (qInt q m) → IsUnit (qInt q n) →
        (aCoeff q m = aCoeff q n ↔ q ^ (m - n) = 1))) ∧
    (∀ q : ℝˣ, 1 ≤ (q : ℝ) →
      StrictAnti (fun d : ℕ => aCoeff q ((d : ℤ) + 1)) ∧
      Tendsto (fun d : ℕ => aCoeff q ((d : ℤ) + 1)) atTop (𝓝 (q / (1 + q))) ∧
      StrictMono (fun d : ℕ => aCoeff q (-((d : ℤ) + 1))) ∧
      Tendsto (fun d : ℕ => aCoeff q (-((d : ℤ) + 1))) atTop (𝓝 (1 / (1 + q))) ∧
      ∀ d : ℤ, d ≠ 0 → 0 ≤ aCoeff q d) ∧
    (∀ (x : ℝ), 0 < x → x < 1 / 2 → ∀ q : ℂˣ, (q : ℂ) = exp (2 * Real.pi * I * x) →
      ∃ a : ℕ → ℝ, (∀ d : ℕ, 1 ≤ d → d * x < 1 → aCoeff q d = (a d : ℂ)) ∧
        ((∀ n : ℕ, 1 / x ≠ n) →
          (∀ d : ℕ, 1 ≤ d → d + 1 ≤ ⌊1 / x⌋₊ → a (d + 1) < a d) ∧
          2 ≤ ⌊1 / x⌋₊ ∧ ⌊1 / x⌋₊ * x < 1 ∧ 0 < a (⌊1 / x⌋₊ - 1) ∧ a ⌊1 / x⌋₊ < 0) ∧
        ∀ n : ℕ, x = 1 / n →
          (∀ d : ℕ, 1 ≤ d → d + 1 ≤ n - 1 → a (d + 1) < a d) ∧ a (n - 1) = 0) :=
  ⟨fun _ hq => wenzl_lemma_2_1_algebraic hq, wenzl_lemma_2_1_iv, wenzl_lemma_2_1_v⟩

end QOU.WenzlPath.LemmaTwoOne
