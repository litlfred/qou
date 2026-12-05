import HeckeTemperleyLieb.MarkovTraceSymmetries
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Convention D: the mirror of a word at `q` is the word at `q⁻¹`

`MarkovTraceSymmetries.mirror_law` sends the Markov trace with data `(a, z)` on the mirror of a
word to the trace with data `(−a, z − a)` on the word. For the Hecke parameter `a = q − q⁻¹` and
the convention-D Markov parameter `z(q) = q³/(q² + 1)` (the `ℂ²` quantum trace of Jimbo's `Ř`,
`#9862`), the mirror data are exactly the convention-D data at `q⁻¹`:

* `heckeParam_inv`: `a(q⁻¹) = −a(q)`;
* `zD_inv`: `z(q⁻¹) = z(q) − a(q)`, i.e. `q⁻¹/(q² + 1) = q³/(q² + 1) − (q − q⁻¹)`.

Hence `conventionD_mirror`: for convention-D traces `t` at `q` and `t'` at `q⁻¹`,
`t(mirror w) = t'(w)` for every braid word `w`.

**What this says about the time bit χ** (`q ↦ q⁻¹`, qou-pm7s). No convention-D trace can tell
the pair (word, `q`) from the pair (mirror word, `q⁻¹`). So χ is not seen on its own: only its
product with the orientation of the words is observable. In the corpus the words carry a fixed
orientation (the positive lepton ladder, named choice N5) and the pin fixes `q₀ > 1`; χ is the
relative orientation of those two existing choices, not a further independent bit for the trace
observables. Nothing here adopts a choice.

Any commutative ring with `q² + 1` a unit (§7c); no ordering, no analysis, no empirical input.
-/

namespace QOU.IwahoriHecke.ConventionDMirror

open QOU.IwahoriHecke.MarkovTraceSymmetries QOU.IwahoriHecke.JonesNormalForm

variable {K : Type*} [CommRing K]

/-- The Hecke parameter `a(q) = q − q⁻¹`. -/
def heckeParam (q : Kˣ) : K := (q : K) - ((q⁻¹ : Kˣ) : K)

/-- The convention-D Markov parameter `z = q³/(q² + 1)`, with `d = q² + 1` given as a unit
(division-free, §7c). -/
def zD (q d : Kˣ) : K := (q : K) ^ 3 * ((d⁻¹ : Kˣ) : K)

theorem heckeParam_inv (q : Kˣ) : heckeParam q⁻¹ = -heckeParam q := by
  simp [heckeParam]

/-- **The mirror data are the convention-D data at `q⁻¹`.** With `d = q² + 1` a unit, the unit
for `q⁻¹` is `q⁻²d = q⁻² + 1`, and `z(q⁻¹) = z(q) − a(q)`. -/
theorem zD_inv (q d : Kˣ) (hd : (d : K) = (q : K) ^ 2 + 1) :
    zD q⁻¹ (q⁻¹ ^ 2 * d) = zD q d - heckeParam q := by
  have hqi : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := by rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  have hdi : (d : K) * ((d⁻¹ : Kˣ) : K) = 1 := by rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  simp only [zD, heckeParam, mul_inv, inv_pow, inv_inv, Units.val_mul, Units.val_pow_eq_pow_val]
  set x : K := (q : K)
  set xi : K := ((q⁻¹ : Kˣ) : K)
  set y : K := (d : K)
  set yi : K := ((d⁻¹ : Kˣ) : K)
  linear_combination (xi * yi * (xi * x + 1) - yi * x) * hqi + (yi * (x - xi)) * hd
    - (x - xi) * hdi

theorem inv_unit_val (q d : Kˣ) (hd : (d : K) = (q : K) ^ 2 + 1) :
    ((q⁻¹ ^ 2 * d : Kˣ) : K) = ((q⁻¹ : Kˣ) : K) ^ 2 + 1 := by
  have hqi : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := by rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  rw [Units.val_mul, Units.val_pow_eq_pow_val, hd]
  linear_combination (((q⁻¹ : Kˣ) : K) * (q : K) + 1) * hqi

variable {N : ℕ} {A : Type*} [Ring A] [Algebra K A] {s : ℕ → A}

/-- **Convention-D mirror symmetry.** A cyclic, normalised convention-D Markov trace `t` at `q`
on the mirror of `w` equals one, `t'`, at `q⁻¹` on `w`. -/
theorem conventionD_mirror (q d : Kˣ) (hd : (d : K) = (q : K) ^ 2 + 1)
    (hs : HeckeFamily N (heckeParam q) 1 s) (t : A →ₗ[K] K) (ht1 : t 1 = 1)
    (hcyc : ∀ x y : A, t (x * y) = t (y * x))
    (hmark : ∀ k, k < N → ∀ x ∈ Algebra.adjoin K (s '' Set.Iio k), t (x * s k) = zD q d * t x)
    {B : Type*} [Ring B] [Algebra K B] {s' : ℕ → B} (hs' : HeckeFamily N (heckeParam q⁻¹) 1 s')
    (t' : B →ₗ[K] K) (ht1' : t' 1 = 1) (hcyc' : ∀ x y : B, t' (x * y) = t' (y * x))
    (hmark' : ∀ k, k < N → ∀ x ∈ Algebra.adjoin K (s' '' Set.Iio k),
      t' (x * s' k) = zD q⁻¹ (q⁻¹ ^ 2 * d) * t' x)
    (w : List (Fin N × Bool)) :
    t (evalWord (stdα (heckeParam q)) stdβ s (mirror w)) =
      t' (evalWord (stdα (-heckeParam q)) stdβ s' w) := by
  rw [heckeParam_inv] at hs'
  rw [zD_inv q d hd] at hmark'
  exact mirror_law hs (zD q d) t ht1 hcyc hmark hs' t' ht1' hcyc' hmark' w

end QOU.IwahoriHecke.ConventionDMirror
