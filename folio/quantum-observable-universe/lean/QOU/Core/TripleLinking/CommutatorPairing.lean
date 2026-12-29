import Mathlib.Algebra.Group.Commutator
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Algebra.Module.NatInt
import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Group
import Mathlib.Tactic.Ring

/-!
# The pairing of commutators with values in an abelian group

Let `d` be a function on a group `P`, additive on a subset `C` that contains `1`, products, and all commutators, and unchanged by conjugation.
Then `(g, h) ↦ d ⁅g, h⁆` is additive in each variable and alternating (`dcomm_mul_left`, `dcomm_mul_right`, `dcomm_swap`), and the
elements `W` of a coset `C xᵐ yⁿ` have the numbers `z = d (W (xᵐ yⁿ)⁻¹)` with the composition law of the Heisenberg group (`dcomm_law`).

-- Ref: [milnor1954] J. Milnor, *Link groups*; the associated central extension.
-/

set_option autoImplicit false

namespace QOU.TripleLinking

open scoped commutatorElement

/-- `d` is additive on `C`, `C` contains the commutators, and `d` is unchanged by conjugation. -/
structure IsCommDeg {P A : Type*} [Group P] [AddCommGroup A] (C : Subgroup P) (d : P → A) : Prop where
  mul : ∀ {a b : P}, a ∈ C → b ∈ C → d (a * b) = d a + d b
  comm : ∀ g h : P, ⁅g, h⁆ ∈ C
  conj : ∀ (g : P) {a : P}, a ∈ C → d (g * a * g⁻¹) = d a

namespace IsCommDeg

variable {P A : Type*} [Group P] [AddCommGroup A] {C : Subgroup P} {d : P → A} (h : IsCommDeg C d)

include h

lemma conj_mem (g : P) {a : P} (ha : a ∈ C) : g * a * g⁻¹ ∈ C := by
  have := C.mul_mem (h.comm g a) ha
  rwa [commutatorElement_def, inv_mul_cancel_right] at this

lemma one : d 1 = 0 := by
  have := h.mul C.one_mem C.one_mem
  rwa [one_mul, left_eq_add] at this

lemma inv {a : P} (ha : a ∈ C) : d a⁻¹ = -d a := by
  rw [eq_neg_iff_add_eq_zero, ← h.mul (C.inv_mem ha) ha, inv_mul_cancel, h.one]

lemma dcomm_mul_left (g g' k : P) : d ⁅g * g', k⁆ = d ⁅g, k⁆ + d ⁅g', k⁆ := by
  rw [show ⁅g * g', k⁆ = g * ⁅g', k⁆ * g⁻¹ * ⁅g, k⁆ by simp only [commutatorElement_def]; group,
    h.mul (h.conj_mem _ (h.comm _ _)) (h.comm _ _), h.conj _ (h.comm _ _), add_comm]

lemma dcomm_swap (g k : P) : d ⁅k, g⁆ = -d ⁅g, k⁆ := by 
  rw [← h.inv (h.comm _ _), show ⁅g, k⁆⁻¹ = ⁅k, g⁆ by simp only [commutatorElement_def]; group]

lemma dcomm_mul_right (g k k' : P) : d ⁅g, k * k'⁆ = d ⁅g, k⁆ + d ⁅g, k'⁆ := by
  rw [h.dcomm_swap, h.dcomm_mul_left, h.dcomm_swap g k, h.dcomm_swap g k', neg_add, neg_neg, neg_neg]

lemma dcomm_zpow_left (g k : P) (n : ℤ) : d ⁅g ^ n, k⁆ = n • d ⁅g, k⁆ := by
  let φ : P →* Multiplicative A := MonoidHom.mk' (fun g => Multiplicative.ofAdd (d ⁅g, k⁆)) fun a b => congrArg _ (h.dcomm_mul_left a b k)
  exact congrArg Multiplicative.toAdd (map_zpow φ g n)

lemma dcomm_zpow_right (g k : P) (n : ℤ) : d ⁅g, k ^ n⁆ = n • d ⁅g, k⁆ := by
  rw [h.dcomm_swap, h.dcomm_zpow_left, h.dcomm_swap g k, smul_neg, neg_neg]

lemma dcomm_mem_left {c : P} (hc : c ∈ C) (k : P) : d ⁅c, k⁆ = 0 := by
  rw [show ⁅c, k⁆ = c * (k * c⁻¹ * k⁻¹) by simp only [commutatorElement_def]; group, h.mul hc (h.conj_mem _ (C.inv_mem hc)),
    h.conj _ (C.inv_mem hc), h.inv hc, add_neg_cancel]

/-- **The composition law.** -/
theorem dcomm_law {x y W W' : P} {m n m' n' : ℤ} (hW : W * (x ^ m * y ^ n)⁻¹ ∈ C) (hW' : W' * (x ^ m' * y ^ n')⁻¹ ∈ C) :
    W' * W * (x ^ (m + m') * y ^ (n + n'))⁻¹ ∈ C ∧
      d (W' * W * (x ^ (m + m') * y ^ (n + n'))⁻¹) = d (W * (x ^ m * y ^ n)⁻¹) + d (W' * (x ^ m' * y ^ n')⁻¹) + (m * n') • d ⁅y, x⁆ := by
  have e : W' * W * (x ^ (m + m') * y ^ (n + n'))⁻¹ = W' * (x ^ m' * y ^ n')⁻¹ *
      ((x ^ m' * y ^ n') * (W * (x ^ m * y ^ n)⁻¹) * (x ^ m' * y ^ n')⁻¹) * (x ^ m' * ⁅y ^ n', x ^ m⁆ * (x ^ m')⁻¹) := by
    rw [add_comm m, add_comm n, zpow_add, zpow_add, commutatorElement_def]; group
  have c1 := h.conj_mem (x ^ m' * y ^ n') hW
  have c2 := h.conj_mem (x ^ m') (h.comm (y ^ n') (x ^ m))
  rw [e]
  refine ⟨C.mul_mem (C.mul_mem hW' c1) c2, ?_⟩
  rw [h.mul (C.mul_mem hW' c1) c2, h.mul hW' c1, h.conj _ hW, h.conj _ (h.comm _ _), h.dcomm_zpow_left, h.dcomm_zpow_right, smul_smul,
    mul_comm m, add_comm (d (W' * _))]

end IsCommDeg

end QOU.TripleLinking
