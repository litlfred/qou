import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogAltFive
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FluxSimplex

/-!
# The order of four labelled points

The corrected Rogers dilogarithm of four vectors changes its sign when two neighbours change places, up to a constant. The case of a real cross
ratio follows from the five-term relation with a further vector.

Archimedean step: T3 rogAlt_swap_all
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex ExtendedBloch MathlibExt.FlagTetrahedron

theorem labelP_plucker {A : Type*} (x : A → Fin 2 → ℂ) (i j k l : A) : Plucker (labelP x) i j k l := by
  unfold Plucker labelP
  ring

theorem labelP_swap {A : Type*} (x : A → Fin 2 → ℂ) (a b : A) : labelP x b a = -labelP x a b := by
  unfold labelP
  ring

/-- A number that makes two given products not real. -/
theorem exists_im_ne_zero {α β : ℂ} (ha : α ≠ 0) (hb : β ≠ 0) : ∃ t : ℂ, t ≠ 0 ∧ (t * α).im ≠ 0 ∧ (t * β).im ≠ 0 := by
  have h : ∀ {γ : ℂ}, γ ≠ 0 → γ.im ≠ 0 ∨ γ.re ≠ 0 := fun hγ => by
    by_contra hc
    push_neg at hc
    exact hγ (Complex.ext hc.2 hc.1)
  by_cases a : α.im = 0
  · have a' := (h ha).resolve_left (not_not.2 a)
    by_cases b : β.re = 0
    · have b' := (h hb).resolve_right (not_not.2 b)
      exact ⟨1 + I, fun e => by simpa using congrArg Complex.re e, by simpa [a] using a', by simpa [b] using b'⟩
    · exact ⟨I, I_ne_zero, by simpa [a] using a', by simpa using b⟩
  · by_cases b : β.im = 0
    · have b' := (h hb).resolve_left (not_not.2 b)
      by_cases a2 : α.re = 0
      · exact ⟨1 + I, fun e => by simpa using congrArg Complex.re e, by simpa [a2] using a, by simpa [b] using b'⟩
      · exact ⟨I, I_ne_zero, by simpa using a2, by simpa [b] using b'⟩
    · exact ⟨1, one_ne_zero, by simpa using a, by simpa using b⟩

/-- A further label in general position to four labels. -/
theorem exists_generic_label {A : Type*} {x : A → Fin 2 → ℂ} {c : A → A → ℂ} (hc : ∀ a b, c b a = c a b) {i j k l : A} (h01 : IsLogPair (labelP x) c i j)
    (h02 : IsLogPair (labelP x) c i k) (h03 : IsLogPair (labelP x) c i l) (h12 : IsLogPair (labelP x) c j k) (h13 : IsLogPair (labelP x) c j l) :
    ∃ (y : Option A → Fin 2 → ℂ) (d : Option A → Option A → ℂ), (∀ a b, d b a = d a b) ∧
      (∀ a b e f, rogAlt (labelP y) d (some a) (some b) (some e) (some f) = rogAlt (labelP x) c a b e f) ∧
      (∀ a b, IsLogPair (labelP x) c a b → IsLogPair (labelP y) d (some a) (some b)) ∧ IsLogPair (labelP y) d (some i) none ∧
      IsLogPair (labelP y) d (some j) none ∧ IsLogPair (labelP y) d (some k) none ∧ IsLogPair (labelP y) d (some l) none ∧
      (labelP y (some i) none * labelP y (some j) (some k) / (labelP y (some i) (some k) * labelP y (some j) none)).im ≠ 0 ∧
      (labelP y (some i) none * labelP y (some j) (some l) / (labelP y (some i) (some l) * labelP y (some j) none)).im ≠ 0 := by
  obtain ⟨t, ht, t1, t2⟩ := exists_im_ne_zero (α := labelP x j k / labelP x i k) (β := labelP x j l / labelP x i l) (div_ne_zero h12.1 h02.1) (div_ne_zero h13.1 h03.1)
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

theorem isLogPair_symm {A : Type*} {x : A → Fin 2 → ℂ} {c : A → A → ℂ} (hc : ∀ a b, c b a = c a b) {i j : A} (h : IsLogPair (labelP x) c i j) :
    IsLogPair (labelP x) c j i :=
  ⟨by rw [labelP_swap]; exact neg_ne_zero.2 h.1, by rw [hc, labelP_swap, neg_sq]; exact h.2⟩

/-- **The first two points change places.** -/
theorem rogAlt_swap_first {A : Type*} {x : A → Fin 2 → ℂ} {c : A → A → ℂ} (hc : ∀ a b, c b a = c a b) {i j k l : A} (h01 : IsLogPair (labelP x) c i j)
    (h02 : IsLogPair (labelP x) c i k) (h03 : IsLogPair (labelP x) c i l) (h12 : IsLogPair (labelP x) c j k) (h13 : IsLogPair (labelP x) c j l)
    (h23 : IsLogPair (labelP x) c k l) : rogAlt (labelP x) c j i k l = -rogAlt (labelP x) c i j k l := by
  obtain ⟨y, d, hd, hr, up, mi, mj, mk, ml, k2, l2⟩ := exists_generic_label hc h01 h02 h03 h12 h13
  have P := labelP_plucker y
  have f1 := rogAlt_five (up _ _ h01) (up _ _ h02) (up _ _ h03) mi (up _ _ h12) (up _ _ h13) mj (up _ _ h23) mk ml (P _ _ _ _) (P _ _ _ _) (P _ _ _ _)
  have f2 := rogAlt_five (isLogPair_symm hd (up _ _ h01)) (up _ _ h12) (up _ _ h13) mj (up _ _ h02) (up _ _ h03) mi (up _ _ h23) mk ml
    (P _ _ _ _) (P _ _ _ _) (P _ _ _ _)
  have s1 := (rogAlt_swap (labelP_swap y) hd (up _ _ h01) (up _ _ h02) mi (up _ _ h12) mj mk (P _ _ _ _) k2).1
  have s2 := (rogAlt_swap (labelP_swap y) hd (up _ _ h01) (up _ _ h03) mi (up _ _ h13) mj ml (P _ _ _ _) l2).1
  unfold Five at f1 f2
  rw [s1, s2] at f2
  rw [← hr, ← hr]
  linear_combination (norm := module) (1 : ℤ) • f1 + (1 : ℤ) • f2

/-- **The second and the third point change places.** -/
theorem rogAlt_swap_second {A : Type*} {x : A → Fin 2 → ℂ} {c : A → A → ℂ} (hc : ∀ a b, c b a = c a b) {i j k l : A} (h01 : IsLogPair (labelP x) c i j)
    (h02 : IsLogPair (labelP x) c i k) (h03 : IsLogPair (labelP x) c i l) (h12 : IsLogPair (labelP x) c j k) (h13 : IsLogPair (labelP x) c j l)
    (h23 : IsLogPair (labelP x) c k l) : rogAlt (labelP x) c i k j l = -rogAlt (labelP x) c i j k l - cls (Real.pi ^ 2 / 3) := by
  obtain ⟨y, d, hd, hr, up, mi, mj, mk, ml, k2, -⟩ := exists_generic_label hc h01 h02 h03 h12 h13
  have P := labelP_plucker y
  have hs := fun {a b} => isLogPair_symm (x := y) (i := a) (j := b) hd
  have f1 := rogAlt_five (up _ _ h01) (up _ _ h02) (up _ _ h03) mi (up _ _ h12) (up _ _ h13) mj (up _ _ h23) mk ml (P _ _ _ _) (P _ _ _ _) (P _ _ _ _)
  have f2 := rogAlt_five (up _ _ h02) (up _ _ h01) (up _ _ h03) mi (hs (up _ _ h12)) (up _ _ h23) mk (up _ _ h13) mj ml (P _ _ _ _) (P _ _ _ _) (P _ _ _ _)
  have s1 := (rogAlt_swap (labelP_swap y) hd (up _ _ h01) (up _ _ h02) mi (up _ _ h12) mj mk (P _ _ _ _) k2).1
  have s2 := (rogAlt_swap (labelP_swap y) hd (hs (up _ _ h01)) (up _ _ h12) mj (up _ _ h02) mi mk (P _ _ _ _) (by
    rw [mul_comm (labelP y (some j) none), mul_comm (labelP y (some j) (some k)), ← inv_div, inv_im]
    exact div_ne_zero (neg_ne_zero.2 k2) (normSq_pos.2 fun h => k2 (by rw [h, zero_im])).ne')).2
  have s3 := rogAlt_swap_first hd (hs (up _ _ h02)) (hs (up _ _ h12)) mk (up _ _ h01) mi mj
  have s4 := rogAlt_swap_first hd (up _ _ h12) (up _ _ h13) mj (up _ _ h23) mk ml
  unfold Five at f1 f2
  rw [s4, s3, s2, s1] at f2
  rw [← hr, ← hr]
  linear_combination (norm := module) (1 : ℤ) • f1 + (1 : ℤ) • f2

end QOU.HyperbolicVolume.Neumann
