import MathlibExt.ComplexIm
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogAltFive
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FluxSimplex

/-!
# The order of four labelled points: `exists_generic_label`

Archimedean step: T3 exists_generic_label
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex ExtendedBloch MathlibExt.FlagTetrahedron

/-- A further label in general position to four labels. -/
theorem exists_generic_label {A : Type*} {x : A → Fin 2 → ℂ} {c : A → A → ℂ} (hc : ∀ a b, c b a = c a b) {i j k l : A} (h01 : IsLogPair (labelP x) c i j)
    (h02 : IsLogPair (labelP x) c i k) (h03 : IsLogPair (labelP x) c i l) (h12 : IsLogPair (labelP x) c j k) (h13 : IsLogPair (labelP x) c j l) :
    ∃ (y : Option A → Fin 2 → ℂ) (d : Option A → Option A → ℂ), (∀ a b, d b a = d a b) ∧
      (∀ a b e f, rogAlt (labelP y) d (some a) (some b) (some e) (some f) = rogAlt (labelP x) c a b e f) ∧
      (∀ a b, IsLogPair (labelP x) c a b → IsLogPair (labelP y) d (some a) (some b)) ∧ IsLogPair (labelP y) d (some i) none ∧
      IsLogPair (labelP y) d (some j) none ∧ IsLogPair (labelP y) d (some k) none ∧ IsLogPair (labelP y) d (some l) none ∧
      (labelP y (some i) none * labelP y (some j) (some k) / (labelP y (some i) (some k) * labelP y (some j) none)).im ≠ 0 ∧
      (labelP y (some i) none * labelP y (some j) (some l) / (labelP y (some i) (some l) * labelP y (some j) none)).im ≠ 0 := by
  obtain ⟨t, ht, t1, t2⟩ := MathlibExt.ComplexIm.exists_im_ne_zero (α := labelP x j k / labelP x i k) (β := labelP x j l / labelP x i l) (div_ne_zero h12.1 h02.1) (div_ne_zero h13.1 h03.1)
  let y : Option A → Fin 2 → ℂ := fun a => a.elim (fun e => x i e + t * x j e) x
  let d : Option A → Option A → ℂ := fun a b => a.elim (b.elim 0 fun b => log (labelP y (some b) none)) fun a => b.elim (log (labelP y (some a) none)) (c a)
  have hd : ∀ a b, d b a = d a b := by
    rintro (_ | a) (_ | b)
    · rfl
    · rfl
    · rfl
    · exact hc a b
  have up : ∀ {a b}, IsLogPair (labelP x) c a b → IsLogPair (labelP y) d (some a) (some b) := fun h => h
  have m : ∀ a, labelP y (some a) none ≠ 0 → IsLogPair (labelP y) d (some a) none := fun a h => ⟨h, by
    show exp (2 * log _) = _
    rw [two_mul, Complex.exp_add, exp_log h, sq]⟩
  have e : ∀ a, labelP y (some a) none = labelP x a i + t * labelP x a j := fun a => by
    show x a 0 * (x i 1 + t * x j 1) - x a 1 * (x i 0 + t * x j 0) = _
    unfold labelP
    ring
  have hi : labelP y (some i) none = t * labelP x i j := by rw [e]; unfold labelP; ring
  have hj : labelP y (some j) none = -labelP x i j := by rw [e]; unfold labelP; ring
  have mi := m i (by rw [hi]; exact mul_ne_zero ht h01.1)
  have mj := m j (by rw [hj]; exact neg_ne_zero.2 h01.1)
  have gen : ∀ a, IsLogPair (labelP x) c i a → IsLogPair (labelP x) c j a → (t * (labelP x j a / labelP x i a)).im ≠ 0 →
      labelP y (some a) none ≠ 0 ∧ (labelP y (some i) none * labelP y (some j) (some a) / (labelP y (some i) (some a) * labelP y (some j) none)).im ≠ 0 :=
    fun a h1 h2 h3 => by
      constructor
      · intro h
        rw [e] at h
        have : t * (labelP x j a / labelP x i a) = -1 := by
          rw [labelP_swap x i a, labelP_swap x j a] at h
          have := h1.1
          field_simp
          linear_combination -h
        rw [this] at h3
        simp at h3
      · have : labelP y (some i) none * labelP y (some j) (some a) / (labelP y (some i) (some a) * labelP y (some j) none) =
            -(t * (labelP x j a / labelP x i a)) := by
          rw [hi, hj]
          show t * labelP x i j * labelP x j a / (labelP x i a * -labelP x i j) = _
          have := h1.1
          have := h01.1
          field_simp
        rw [this, neg_im]
        exact neg_ne_zero.2 h3
  obtain ⟨k1, k2⟩ := gen k h02 h12 t1
  obtain ⟨l1, l2⟩ := gen l h03 h13 t2
  exact ⟨y, d, hd, fun _ _ _ _ => rfl, fun _ _ => up, mi, mj, m k k1, m l l1, k2, l2⟩

end QOU.HyperbolicVolume.Neumann
