import Mathlib.Algebra.Module.Prod
import Mathlib.Algebra.Regular.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The weak triplet on the quadratic extension

Let `d` be the loop value and let `x` be a root of `x² - d x + 1`, so that `d = q + q⁻¹` and
`x` stands for `q`. The extension `E = R[x]` is free of rank 2; `a + b x` is written `(a, b)`.

* `mulX`, `mulXinv`, `conj`: multiplication by `x` and by `x⁻¹ = d - x`, and the conjugation,
  which exchanges them (`conj_mulX`). On a doublet `mulX` is `q` to the power `2 T₃`.
* `neutral`: multiplication by `x - x⁻¹`, which is `T₃` up to scale. `conj_neutral`: exchanging
  the sheets reverses it.
* `charged e`: conjugation followed by multiplication by `e`. `neutral_charged` and
  `charged_charged`: the neutral and the charged operators are closed under commutators, so they
  form the weak triplet, and the charged ones exchange the sheets.
* `commutant`: an `R`-linear operator that commutes with `mulX` and with `conj` is a scalar when
  `2` is regular. So on one copy of `E` hypercharge can act only by scalars.

No measured value enters.
-/

set_option autoImplicit false

namespace QOU.StandardModel.QuadraticExtensionTriplet

variable {R : Type*} [CommRing R] (d : R)

/-- Multiplication by `x`. -/
def mulX (v : R × R) : R × R := (-v.2, v.1 + d * v.2)

/-- Multiplication by `x⁻¹ = d - x`. -/
def mulXinv (v : R × R) : R × R := (d * v.1 + v.2, -v.1)

/-- The conjugation `x ↦ x⁻¹`. -/
def conj (v : R × R) : R × R := (v.1 + d * v.2, -v.2)

/-- Multiplication in the extension. -/
def mul (e v : R × R) : R × R := (e.1 * v.1 - e.2 * v.2, e.1 * v.2 + e.2 * v.1 + d * e.2 * v.2)

/-- Weak isospin up to scale: multiplication by `x - x⁻¹`. -/
def neutral (v : R × R) : R × R := mulX d v - mulXinv d v

/-- The charged operators: conjugate, then multiply by `e`. -/
def charged (e v : R × R) : R × R := mul d e (conj d v)

theorem mulX_mulXinv (v : R × R) : mulX d (mulXinv d v) = v ∧ mulXinv d (mulX d v) = v := by
  constructor <;> ext <;> simp [mulX, mulXinv]

theorem mulX_quadratic (v : R × R) : mulX d (mulX d v) - d • mulX d v + v = 0 := by
  ext <;> simp [mulX]

theorem conj_conj (v : R × R) : conj d (conj d v) = v := by ext <;> simp [conj]

theorem conj_mul (e v : R × R) : conj d (mul d e v) = mul d (conj d e) (conj d v) := by
  ext <;> simp [conj, mul] <;> ring

/-- The conjugation exchanges the two sheets. -/
theorem conj_mulX (v : R × R) : conj d (mulX d v) = mulXinv d (conj d v) := by
  ext <;> simp [conj, mulX, mulXinv]; ring

/-- Exchanging the sheets reverses weak isospin. -/
theorem conj_neutral (v : R × R) : conj d (neutral d v) = -neutral d (conj d v) := by
  ext <;> simp [conj, neutral, mulX, mulXinv] <;> ring

theorem neutral_neutral (v : R × R) : neutral d (neutral d v) = (d ^ 2 - 4) • v := by
  ext <;> simp [neutral, mulX, mulXinv] <;> ring

/-- A charged operator is an eigenvector of weak isospin over the extension: its commutator with
the neutral operator is the charged operator scaled by `2 (x - x⁻¹)`. -/
theorem neutral_charged (e v : R × R) :
    neutral d (charged d e v) - charged d e (neutral d v)
      = charged d ((2 : R) • neutral d e) v := by
  ext <;> simp [neutral, charged, mul, conj, mulX, mulXinv] <;> ring

/-- The commutator of two charged operators is a multiple of the neutral one. -/
theorem charged_charged (e f v : R × R) :
    charged d e (charged d f v) - charged d f (charged d e v)
      = (e.2 * f.1 - e.1 * f.2) • neutral d v := by
  ext <;> simp [neutral, charged, mul, conj, mulX, mulXinv] <;> ring

/-- **Only scalars commute with the triplet.** -/
theorem commutant (h2 : IsRegular (2 : R)) (f : R × R → R × R)
    (hadd : ∀ v w, f (v + w) = f v + f w) (hsmul : ∀ (c : R) v, f (c • v) = c • f v)
    (hx : ∀ v, f (mulX d v) = mulX d (f v)) (hc : ∀ v, f (conj d v) = conj d (f v)) :
    ∃ s : R, ∀ v, f v = s • v := by
  have c1 : conj d (1, 0) = ((1, 0) : R × R) := by ext <;> simp [conj]
  have h1 := congrArg Prod.snd (hc (1, 0))
  rw [c1] at h1
  have t0 : (f (1, 0)).2 = 0 := h2.left (by simp only [conj] at h1 ⊢; linear_combination h1)
  refine ⟨(f (1, 0)).1, fun v => ?_⟩
  have e : v = v.1 • (1, 0) + v.2 • mulX d (1, 0) := by ext <;> simp [mulX]
  conv_lhs => rw [e, hadd, hsmul, hsmul, hx]
  ext <;> simp [mulX, t0] <;> ring

/-- The conjugation is a charged map, and the neutral map is multiplication by `2x - d`. -/
theorem conj_eq_charged (v : R × R) :
    conj d v = charged d ((1, 0) : R × R) v ∧ neutral d v = (2 : R) • mulX d v - d • v := by
  constructor <;> ext <;> simp [conj, charged, neutral, mul, mulX, mulXinv] <;> ring

/-- Only scalars commute with all charged maps: `W_x W_1` is multiplication by `x`, and `W_1` is
the conjugation. -/
theorem commutant_charged (h2 : IsRegular (2 : R)) (f : R × R → R × R)
    (hadd : ∀ v w, f (v + w) = f v + f w) (hsmul : ∀ (c : R) v, f (c • v) = c • f v)
    (hW : ∀ e v, f (charged d e v) = charged d e (f v)) : ∃ s : R, ∀ v, f v = s • v := by
  have hx : ∀ v, mulX d v = charged d (0, 1) (charged d (1, 0) v) := fun v => by
    ext <;> simp [conj, charged, mul, mulX]
  have hc : ∀ v, conj d v = charged d (1, 0) v := fun v => (conj_eq_charged d v).1
  exact commutant d h2 f hadd hsmul (fun v => by rw [hx, hW, hW, ← hx])
    (fun v => by rw [hc, hW, ← hc])

/-- `prop:weak-triplet-quadratic-extension`: the items of the proposition together. -/
theorem weak_triplet_quadratic_extension :
    (∀ v, conj d (mulX d v) = mulXinv d (conj d v) ∧
      conj d (neutral d v) = -neutral d (conj d v)) ∧
    (∀ e f v,
      neutral d (charged d e v) - charged d e (neutral d v)
        = charged d ((2 : R) • neutral d e) v ∧
      charged d e (charged d f v) - charged d f (charged d e v)
        = (e.2 * f.1 - e.1 * f.2) • neutral d v) ∧
    (IsRegular (2 : R) → ∀ f : R × R → R × R, (∀ v w, f (v + w) = f v + f w) →
      (∀ (c : R) v, f (c • v) = c • f v) → (∀ v, f (mulX d v) = mulX d (f v)) →
      (∀ v, f (conj d v) = conj d (f v)) → ∃ s : R, ∀ v, f v = s • v) ∧
    (∀ v, conj d v = charged d ((1, 0) : R × R) v ∧ neutral d v = (2 : R) • mulX d v - d • v) ∧
    (IsRegular (2 : R) → ∀ f : R × R → R × R, (∀ v w, f (v + w) = f v + f w) →
      (∀ (c : R) v, f (c • v) = c • f v) →
      (∀ e v, f (charged d e v) = charged d e (f v)) → ∃ s : R, ∀ v, f v = s • v) :=
  ⟨fun v => ⟨conj_mulX d v, conj_neutral d v⟩,
    fun e f v => ⟨neutral_charged d e v, charged_charged d e f v⟩, commutant d, conj_eq_charged d, commutant_charged d⟩

end QOU.StandardModel.QuadraticExtensionTriplet
