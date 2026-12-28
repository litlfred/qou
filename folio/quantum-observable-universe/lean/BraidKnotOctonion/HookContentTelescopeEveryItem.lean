import BraidKnotOctonion.HookContentTelescope
import BraidKnotOctonion.OcneanuRingTransfer

/-!
# The hook-content telescope and the coefficients of the Markov trace, every item

Content block `prop:macdonald-hook-telescope`. The file joins two theorems of the corpus: the sum `Σ_μ f^μ s_{μ,X}(Q)` is a power
(`sum_dim_hookContent`), and every Markov trace is the weighted sum of the characters of the seminormal representations
(`eq_ocneanuWtraceOf_of_markov`). The weight of `λ` is then a single product over the boxes of `λ`.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HookContentTelescope

open QOU.QBeta.WenzlWeight QOU.Mathlib Finset QOU.SchurWeyl QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.WenzlRingTransfer
open QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.WenzlRingTransfer.SeminormalRep

variable {R : Type*} [CommRing R]

/-- For a unit `Q` the factors `Q^i - X Q^j` are `Q^i (1 - X Q^{j-i})`, so the product is `Q^{n(ν)} ∏ (1 - X Q^c) / (1 - Q^h)`. -/
theorem hookContent_eq_content (X : R) (Q : Rˣ) (ν : YoungDiagram) :
    hookContent X (Q : R) ν = (Q : R) ^ (∑ x ∈ ν.cells, x.1) *
      ∏ x ∈ ν.cells, (1 - X * ((Q ^ ((x.2 : ℤ) - x.1) : Rˣ) : R)) * Ring.inverse (1 - (Q : R) ^ hook ν x) := by
  rw [hookContent, ← prod_pow_eq_pow_sum, ← prod_mul_distrib]
  refine prod_congr rfl fun x _ => ?_
  have h : (Q : R) ^ x.1 * ((Q ^ ((x.2 : ℤ) - x.1) : Rˣ) : R) = (Q : R) ^ x.2 := by
    rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast, ← zpow_add, add_sub_cancel, zpow_natCast, Units.val_pow_eq_pow_val]
  rw [← mul_assoc]
  congr 1
  linear_combination X * h

/-- **`prop:macdonald-hook-telescope`, every item.** Let `R` be a commutative ring.
1. If `1 - Q^h` is a unit for `1 ≤ h ≤ n`, then `Σ_{μ ⊢ n} f^μ s_{μ,X}(Q) = ((1 - X)/(1 - Q))^n`. Here `s_{μ,X}(Q)` is
   `∏ (Q^i - X Q^j)/(1 - Q^h)`, and for a unit `Q` this is `Q^{n(μ)} ∏ (1 - X Q^c)/(1 - Q^h)`.
2. Let `Q = q²` with `q` and every `1 - q^m`, `m ≠ 0`, units, and let `X (1 - Q + q z) = q z`. Then `1 - X` is a unit. Every Markov trace
   with parameter `z` on the Hecke tower is the sum of the characters of the seminormal representations with the coefficients
   `y_λ = Q^{n(λ)} ((1 - Q)/(1 - X))^n ∏ (1 - X Q^c)/(1 - Q^h)`, and such a trace exists. -/
theorem macdonald_hook_telescope_every_item :
    (∀ (X Q : R) (n : ℕ), (∀ h : ℕ, 1 ≤ h → h ≤ n → IsUnit (1 - Q ^ h)) →
      ∑ ν : {ν : YoungDiagram // ν.cells.card = n}, (numStandardYoungTableaux ν.1 : R) * hookContent X Q ν.1
        = ((1 - X) * Ring.inverse (1 - Q)) ^ n) ∧
    (∀ (X : R) (Q : Rˣ) (ν : YoungDiagram), hookContent X (Q : R) ν = (Q : R) ^ (∑ x ∈ ν.cells, x.1) *
      ∏ x ∈ ν.cells, (1 - X * ((Q ^ ((x.2 : ℤ) - x.1) : Rˣ) : R)) * Ring.inverse (1 - (Q : R) ^ hook ν x)) ∧
    ∀ (q qi X z : R) (hqi : q * qi = 1) (hg : GenericUnits q), X * (1 - q ^ 2 + q * z) = q * z →
      IsUnit (1 - X) ∧ Nonempty (HeckeCoset.MarkovTraceFamily R q qi z) ∧
      ∀ (T : HeckeCoset.MarkovTraceFamily R q qi z) (m : ℕ) (x : Hecke R q qi m),
        T.tr m x = ∑ ν : {ν : YoungDiagram // ν.cells.card = m + 1},
          (((1 - q ^ 2) * Ring.inverse (1 - X)) ^ (m + 1) * hookContent X (q ^ 2) ν.1) *
            (seminormalRepOf q qi hqi hg m ν.2 x).trace := by
  refine ⟨fun X Q n h => ?_, hookContent_eq_content, fun q qi X z hqi hg hX => ?_⟩
  · have h1 := sum_dim_hookContent X Q n h
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simpa using h1
    · have hu : (1 - Q) * Ring.inverse (1 - Q) = 1 := Ring.mul_inverse_cancel _ (by simpa using h 1 le_rfl hn)
      have hp : (1 - Q) ^ n * Ring.inverse (1 - Q) ^ n = 1 := by rw [← mul_pow, hu, one_pow]
      rw [mul_pow, ← h1]; linear_combination (-(∑ ν : {ν : YoungDiagram // ν.cells.card = n},
        (numStandardYoungTableaux ν.1 : R) * hookContent X Q ν.1)) * hp
  · have hQ : ∀ h : ℕ, 1 ≤ h → IsUnit (1 - (q ^ 2) ^ h) := fun h hh => by
      rw [← pow_mul, ← rzpow_natCast]; exact hg.isUnit (by omega)
    have h1 : (1 - X) * (1 - q ^ 2 + q * z) = 1 - q ^ 2 := by linear_combination -hX
    have hX1 : IsUnit (1 - X) := by
      refine isUnit_of_mul_isUnit_left (y := 1 - q ^ 2 + q * z) ?_
      rw [h1]; simpa using hQ 1 le_rfl
    have h2 : 1 - q ^ 2 + q * z = (1 - q ^ 2) * Ring.inverse (1 - X) := by
      have := Ring.mul_inverse_cancel _ hX1
      linear_combination (-(1 - q ^ 2 + q * z)) * this + Ring.inverse (1 - X) * h1
    refine ⟨hX1, ⟨OcneanuRingTransfer.ocneanuMarkovTraceOf q qi hqi hg z⟩, fun T m x => ?_⟩
    rw [OcneanuRingTransfer.eq_ocneanuWtraceOf_of_markov q qi hqi hg T m x]
    show ∑ ν : {ν : YoungDiagram // ν.cells.card = m + 1}, ocneanuWeight q z ν.1 * (seminormalRepOf q qi hqi hg m ν.2 x).trace = _
    refine sum_congr rfl fun ν _ => ?_
    congr 1
    rw [ocneanuWeight_eq_hookContent hX ν.1 fun x hx => hQ _ (one_le_hook hx), ν.2, h2]

end QOU.SchurWeyl.HookContentTelescope
