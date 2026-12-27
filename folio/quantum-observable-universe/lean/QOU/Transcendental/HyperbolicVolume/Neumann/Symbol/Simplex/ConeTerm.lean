import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogQuad

/-!
# The Rogers dilogarithm of a vector and three linear forms

Let `x a` be linear forms on `ℂ²` and let `e` be a vector. Choose logarithms `L a` of the values `± x a (e)`, and logarithms `c a b` of the
determinants. Then `(e, a, b, d)` gives a point of the cover on which the Rogers dilogarithm is defined.

Archimedean step: T3 isLift_cone
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open ExtendedBloch

variable {A : Type*}

/-- The determinants of a vector `e` (the label `none`) and of linear forms `x a`. -/
def coneP (x : A → Fin 2 → ℂ) (e : Fin 2 → ℂ) : Option A → Option A → ℂ
  | none, some a => x a 0 * e 0 + x a 1 * e 1
  | some a, some b => x a 0 * x b 1 - x a 1 * x b 0
  | _, none => 0

/-- The logarithms that belong to `coneP`. -/
def coneC (c : A → A → ℂ) (L : A → ℂ) : Option A → Option A → ℂ
  | none, some a => L a
  | some a, some b => c a b
  | _, none => 0

/-- The sum over the pairs of three labels that corrects the Rogers dilogarithm. -/
noncomputable def pairSum (c : A → A → ℂ) (L : A → ℂ) (a b d : A) : ℂ :=
  (c a b * (L b - L a) - c a d * (L d - L a) + c b d * (L d - L b)) / 2

/-- The 1-form `½ (f dg - g df)` on a line. -/
noncomputable def theta (f g : ℝ → ℂ) (t : ℝ) : ℂ := (f t * deriv g t - g t * deriv f t) / 2

/-- The dilogarithm of a vector and three linear forms, with the correction. -/
noncomputable def coneTerm (x : A → Fin 2 → ℂ) (c : A → A → ℂ) (e : Fin 2 → ℂ) (L : A → ℂ) (a b d : A) : CModPiSq :=
  rogQuad (coneP x e) (coneC c L) none (some a) (some b) (some d) + cls (pairSum c L a b d)

/-- The logarithm of the cross ratio of a vector and three linear forms. -/
def coneA (c : A → A → ℂ) (L : A → ℂ) (a b d : A) : ℂ := L d + c a b - L b - c a d

/-- Minus the logarithm of the complement of the cross ratio. -/
def coneB (c : A → A → ℂ) (L : A → ℂ) (a b d : A) : ℂ := -(L a + c b d - L b - c a d)

/-- The cross ratio. -/
noncomputable def coneZ (x : A → Fin 2 → ℂ) (e : Fin 2 → ℂ) (a b d : A) : ℂ :=
  coneP x e none (some d) * coneP x e (some a) (some b) / (coneP x e none (some b) * coneP x e (some a) (some d))

/-- **The point of the cover.** -/
theorem isLift_cone {x : A → Fin 2 → ℂ} {c : A → A → ℂ} {e : Fin 2 → ℂ} {L : A → ℂ} {a b d : A} (ha : IsLogPair (coneP x e) (coneC c L) none (some a))
    (hb : IsLogPair (coneP x e) (coneC c L) none (some b)) (hd : IsLogPair (coneP x e) (coneC c L) none (some d))
    (hab : IsLogPair (coneP x e) (coneC c L) (some a) (some b)) (had : IsLogPair (coneP x e) (coneC c L) (some a) (some d))
    (hbd : IsLogPair (coneP x e) (coneC c L) (some b) (some d)) : IsLift (coneZ x e a b d, coneA c L a b d, coneB c L a b d) := by
  obtain ⟨na, ea⟩ := ha
  obtain ⟨nb, eb⟩ := hb
  obtain ⟨nd, ed⟩ := hd
  obtain ⟨nab, eab⟩ := hab
  obtain ⟨nad, ead⟩ := had
  obtain ⟨nbd, ebd⟩ := hbd
  have h1 : 1 - coneZ x e a b d = coneP x e none (some a) * coneP x e (some b) (some d) / (coneP x e none (some b) * coneP x e (some a) (some d)) := by
    rw [coneZ, eq_div_iff (mul_ne_zero nb nad), sub_mul, div_mul_cancel₀ _ (mul_ne_zero nb nad)]
    simp only [coneP]; ring
  refine isLift_of_exp (div_ne_zero (mul_ne_zero nd nab) (mul_ne_zero nb nad)) (by
    rw [h1]; exact div_ne_zero (mul_ne_zero na nbd) (mul_ne_zero nb nad)) ?_ ?_
  · rw [show 2 * coneA c L a b d = 2 * L d + 2 * c a b - 2 * L b - 2 * c a d by simp only [coneA]; ring, Complex.exp_sub, Complex.exp_sub,
      Complex.exp_add, show Complex.exp (2 * L d) = _ from ed, show Complex.exp (2 * c a b) = _ from eab, show Complex.exp (2 * L b) = _ from eb,
      show Complex.exp (2 * c a d) = _ from ead, coneZ, div_div, div_pow, mul_pow, mul_pow]
  · rw [h1, show 2 * -coneB c L a b d = 2 * L a + 2 * c b d - 2 * L b - 2 * c a d by simp only [coneB]; ring, Complex.exp_sub, Complex.exp_sub,
      Complex.exp_add, show Complex.exp (2 * L a) = _ from ea, show Complex.exp (2 * c b d) = _ from ebd, show Complex.exp (2 * L b) = _ from eb,
      show Complex.exp (2 * c a d) = _ from ead, div_div, div_pow, mul_pow, mul_pow]

end QOU.HyperbolicVolume.Neumann
