import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.Tactic.LinearCombination
import Mathlib.RingTheory.Polynomial.UniqueFactorization

/-!
# Coprime polynomial pairs and the `x`-coordinate addition forms

For a Weierstrass curve over a field `F` with `Δ ≠ 0`, the `x`-coordinates of `P + Q` and `P - Q`,
where `Q = (t, y)` is the generic point, are the roots of a binary quadratic form whose
coefficients `formA`, `formB`, `formC` are polynomials in `t` and the coordinates `(X : Z)` of
`x(P)`. This file proves that a coprime pair gives a primitive triple of coefficients
(`span_forms`, from the discriminant identity `disc_identity`), and deduces the parallelogram law
`d₁ + d₂ = 2 d + 2` for degrees (`parallelogram`).

The degree of a pair counts both entries, so the place at infinity needs no separate argument.
-/

set_option autoImplicit false

open Polynomial

namespace WeierstrassCurve.Manin

variable {F : Type*} [Field F]

/-- `d` is the exact degree of the pair `(X, Z)`. -/
def IsDeg (X Z : F[X]) (d : ℕ) : Prop :=
  X.natDegree ≤ d ∧ Z.natDegree ≤ d ∧ (X.coeff d ≠ 0 ∨ Z.coeff d ≠ 0)

noncomputable def formA (X Z : F[X]) : F[X] := (X - Polynomial.X * Z) ^ 2
noncomputable def formB (W : WeierstrassCurve F) (X Z : F[X]) : F[X] :=
  2 * X * Polynomial.X * (X + Polynomial.X * Z) + C W.b₂ * X * Z * Polynomial.X
    + C W.b₄ * Z * (X + Polynomial.X * Z) + C W.b₆ * Z ^ 2
noncomputable def formC (W : WeierstrassCurve F) (X Z : F[X]) : F[X] :=
  X ^ 2 * Polynomial.X ^ 2 - C W.b₄ * X * Z * Polynomial.X
    - C W.b₆ * Z * (X + Polynomial.X * Z) - C W.b₈ * Z ^ 2

theorem disc_identity {R : Type*} [CommRing R] (W : WeierstrassCurve R) (x : R) :
    (W.b₂ ^ 2 - 8 * W.b₂ * x - 32 * W.b₄ - 48 * x ^ 2)
        * (x ^ 4 - W.b₄ * x ^ 2 - 2 * W.b₆ * x - W.b₈)
      + (W.b₂ * W.b₄ - W.b₂ * x ^ 2 - 10 * W.b₄ * x - 27 * W.b₆ + 12 * x ^ 3)
        * (4 * x ^ 3 + W.b₂ * x ^ 2 + 2 * W.b₄ * x + W.b₆) = W.Δ := by
  rw [WeierstrassCurve.Δ]
  linear_combination (2 * (W.b₂ * x + 4 * W.b₄ + 6 * x ^ 2)) * W.b_relation

theorem span_forms (W : WeierstrassCurve F) (hW : W.Δ ≠ 0) {X Z : F[X]} (h : IsCoprime X Z) :
    ∃ a b c, a * formA X Z + b * formB W X Z + c * formC W X Z = 1 := by
  by_contra hne
  have hI : Ideal.span {formA X Z, formB W X Z, formC W X Z} ≠ ⊤ := by
    intro ht
    have h1 : (1 : F[X]) ∈ Ideal.span {formA X Z, formB W X Z, formC W X Z} := by simp [ht]
    rw [Ideal.mem_span_insert] at h1
    obtain ⟨a, z, hz, h1⟩ := h1
    rw [Ideal.mem_span_pair] at hz
    obtain ⟨b, c, rfl⟩ := hz
    exact hne ⟨a, b, c, by rw [h1]; ring⟩
  obtain ⟨M, hM, hle⟩ := Ideal.exists_le_maximal _ hI
  have hA : formA X Z ∈ M := hle (Ideal.subset_span (by simp))
  have hB : formB W X Z ∈ M := hle (Ideal.subset_span (by simp))
  have hC : formC W X Z ∈ M := hle (Ideal.subset_span (by simp))
  have hXZ : X - Polynomial.X * Z ∈ M := hM.isPrime.mem_of_pow_mem 2 hA
  set t : F[X] := Polynomial.X
  have hZ : Z ∉ M := by
    intro hZ
    have hX : X ∈ M := by
      have := M.add_mem hXZ (M.mul_mem_left t hZ)
      simpa using this
    obtain ⟨u, v, huv⟩ := h
    exact hM.ne_top ((Ideal.eq_top_iff_one _).2
      (huv ▸ M.add_mem (M.mul_mem_left _ hX) (M.mul_mem_left _ hZ)))
  have hB' : Z ^ 2 * (4 * t ^ 3 + C W.b₂ * t ^ 2 + 2 * C W.b₄ * t + C W.b₆) ∈ M := by
    have := M.sub_mem hB (M.mul_mem_left
      (2 * t * (X + t * Z) + 2 * t ^ 2 * Z + C W.b₂ * Z * t + C W.b₄ * Z) hXZ)
    convert this using 1
    simp only [formB]; ring
  have hC' : Z ^ 2 * (t ^ 4 - C W.b₄ * t ^ 2 - 2 * C W.b₆ * t - C W.b₈) ∈ M := by
    have := M.sub_mem hC (M.mul_mem_left
      (t ^ 2 * (X + t * Z) - C W.b₄ * Z * t - C W.b₆ * Z) hXZ)
    convert this using 1
    simp only [formC]; ring
  have hZ2 : Z ^ 2 ∉ M := fun h => hZ (hM.isPrime.mem_of_pow_mem 2 h)
  have hB2 := (hM.isPrime.mem_or_mem hB').resolve_left hZ2
  have hC2 := (hM.isPrime.mem_or_mem hC').resolve_left hZ2
  have hd := disc_identity (W.map (C : F →+* F[X])) t
  simp only [WeierstrassCurve.map_b₂, WeierstrassCurve.map_b₄, WeierstrassCurve.map_b₆,
    WeierstrassCurve.map_b₈, WeierstrassCurve.map_Δ] at hd
  have : C W.Δ ∈ M := hd ▸ M.add_mem (M.mul_mem_left _ hC2) (M.mul_mem_left _ hB2)
  exact hM.ne_top (M.eq_top_of_isUnit_mem this (isUnit_C.2 hW.isUnit))

theorem span_prod {X₁ Z₁ X₂ Z₂ : F[X]} (h₁ : IsCoprime X₁ Z₁) (h₂ : IsCoprime X₂ Z₂) :
    ∃ a b c, a * (Z₁ * Z₂) + b * (X₁ * Z₂ + X₂ * Z₁) + c * (X₁ * X₂) = 1 := by
  by_contra hne
  have hI : Ideal.span {Z₁ * Z₂, X₁ * Z₂ + X₂ * Z₁, X₁ * X₂} ≠ ⊤ := by
    intro ht
    have h1 : (1 : F[X]) ∈ Ideal.span {Z₁ * Z₂, X₁ * Z₂ + X₂ * Z₁, X₁ * X₂} := by simp [ht]
    rw [Ideal.mem_span_insert] at h1
    obtain ⟨a, z, hz, h1⟩ := h1
    rw [Ideal.mem_span_pair] at hz
    obtain ⟨b, c, rfl⟩ := hz
    exact hne ⟨a, b, c, by rw [h1]; ring⟩
  obtain ⟨M, hM, hle⟩ := Ideal.exists_le_maximal _ hI
  have hA : Z₁ * Z₂ ∈ M := hle (Ideal.subset_span (by simp))
  have hB : X₁ * Z₂ + X₂ * Z₁ ∈ M := hle (Ideal.subset_span (by simp))
  have hC : X₁ * X₂ ∈ M := hle (Ideal.subset_span (by simp))
  have key : ∀ {X Z : F[X]}, IsCoprime X Z → X ∈ M → Z ∈ M → False := by
    rintro X Z ⟨u, v, huv⟩ hX hZ
    exact hM.ne_top ((Ideal.eq_top_iff_one _).2
      (huv ▸ M.add_mem (M.mul_mem_left _ hX) (M.mul_mem_left _ hZ)))
  rcases hM.isPrime.mem_or_mem hA with hz | hz
  · have hx := (hM.isPrime.mem_or_mem hC).resolve_left (fun hx => key h₁ hx hz)
    have := (Ideal.add_mem_iff_left M (M.mul_mem_right Z₁ hx)).1 hB
    rcases hM.isPrime.mem_or_mem this with h | h
    · exact key h₁ h hz
    · exact key h₂ hx h
  · have hx := (hM.isPrime.mem_or_mem hC).resolve_right (fun hx => key h₂ hx hz)
    have := (Ideal.add_mem_iff_right M (M.mul_mem_left X₁ hz)).1 hB
    rcases hM.isPrime.mem_or_mem this with h | h
    · exact key h₂ h hz
    · exact key h₁ hx h

theorem coeff_forms (W : WeierstrassCurve F) {X Z : F[X]} {d : ℕ} (h : IsDeg X Z d) :
    (formA X Z).natDegree ≤ 2 * d + 2 ∧ (formB W X Z).natDegree ≤ 2 * d + 2 ∧
    (formC W X Z).natDegree ≤ 2 * d + 2 ∧
    ((formA X Z).coeff (2 * d + 2) ≠ 0 ∨ (formC W X Z).coeff (2 * d + 2) ≠ 0) := by
  obtain ⟨hX, hZ, hc⟩ := h
  have ht : (Polynomial.X : F[X]).natDegree ≤ 1 := natDegree_X_le
  have htZ : (Polynomial.X * Z).natDegree ≤ d + 1 :=
    (natDegree_mul_le_of_le ht hZ).trans (by omega)
  have hX' : X.natDegree ≤ d + 1 := by omega
  have hl : (X - Polynomial.X * Z).natDegree ≤ d + 1 :=
    (natDegree_sub_le_of_le hX' htZ).trans (by simp)
  have hp : (X + Polynomial.X * Z).natDegree ≤ d + 1 :=
    (natDegree_add_le_of_le hX' htZ).trans (by simp)
  have hXt : (X * Polynomial.X).natDegree ≤ d + 1 :=
    (natDegree_mul_le_of_le hX ht).trans (by omega)
  have eC : formC W X Z = (X * Polynomial.X) ^ 2 - (C W.b₄ * (X * (Polynomial.X * Z))
      + C W.b₆ * (Z * (X + Polynomial.X * Z)) + C W.b₈ * (Z * Z)) := by simp only [formC]; ring
  have eB : formB W X Z = C 2 * ((X * Polynomial.X) * (X + Polynomial.X * Z))
      + C W.b₂ * (X * (Polynomial.X * Z)) + C W.b₄ * (Z * (X + Polynomial.X * Z))
      + C W.b₆ * (Z * Z) := by
    simp only [formB, map_ofNat]; ring
  have h1 : (X * (Polynomial.X * Z)).natDegree ≤ 2 * d + 1 :=
    (natDegree_mul_le_of_le hX htZ).trans (by omega)
  have h2 : (Z * (X + Polynomial.X * Z)).natDegree ≤ 2 * d + 1 :=
    (natDegree_mul_le_of_le hZ hp).trans (by omega)
  have h3 : (Z * Z).natDegree ≤ 2 * d + 1 := (natDegree_mul_le_of_le hZ hZ).trans (by omega)
  have cC : ∀ (a : F) {p : F[X]} {n : ℕ}, p.natDegree ≤ n → (C a * p).natDegree ≤ n :=
    fun a p n h => (natDegree_C_mul_le a p).trans h
  have hlow : (C W.b₄ * (X * (Polynomial.X * Z)) + C W.b₆ * (Z * (X + Polynomial.X * Z))
      + C W.b₈ * (Z * Z)).natDegree ≤ 2 * d + 1 :=
    natDegree_add_le_of_degree_le (natDegree_add_le_of_degree_le (cC _ h1) (cC _ h2)) (cC _ h3)
  have hsq : ((X * Polynomial.X) ^ 2).natDegree ≤ 2 * d + 2 :=
    (natDegree_pow_le_of_le 2 hXt).trans (by omega)
  refine ⟨(natDegree_pow_le_of_le 2 hl).trans (by omega), ?_, ?_, ?_⟩
  · rw [eB]
    have h4 : ((X * Polynomial.X) * (X + Polynomial.X * Z)).natDegree ≤ 2 * d + 2 :=
      (natDegree_mul_le_of_le hXt hp).trans (by omega)
    refine natDegree_add_le_of_degree_le (natDegree_add_le_of_degree_le
      (natDegree_add_le_of_degree_le (cC _ h4) ?_) ?_) ?_
    · exact cC _ (by omega)
    · exact cC _ (by omega)
    · exact cC _ (by omega)
  · rw [eC]
    exact (natDegree_sub_le_of_le hsq hlow).trans (by simp)
  · have e2 : 2 * d + 2 = 2 * (d + 1) := by ring
    rcases hc with hc | hc
    · right
      rw [eC, coeff_sub, coeff_eq_zero_of_natDegree_lt (n := 2 * d + 2)
        (lt_of_le_of_lt hlow (by omega)), sub_zero, e2, coeff_pow_of_natDegree_le hXt,
        coeff_mul_X]
      exact pow_ne_zero 2 hc
    · left
      rw [formA, e2, coeff_pow_of_natDegree_le hl, coeff_sub, coeff_X_mul,
        coeff_eq_zero_of_natDegree_lt (lt_of_le_of_lt hX (Nat.lt_succ_self d)), zero_sub]
      exact pow_ne_zero 2 (neg_ne_zero.2 hc)

theorem coeff_prod {X₁ Z₁ X₂ Z₂ : F[X]} {d₁ d₂ : ℕ} (h₁ : IsDeg X₁ Z₁ d₁) (h₂ : IsDeg X₂ Z₂ d₂) :
    (Z₁ * Z₂).natDegree ≤ d₁ + d₂ ∧ (X₁ * Z₂ + X₂ * Z₁).natDegree ≤ d₁ + d₂ ∧
    (X₁ * X₂).natDegree ≤ d₁ + d₂ ∧
    ((Z₁ * Z₂).coeff (d₁ + d₂) ≠ 0 ∨ (X₁ * Z₂ + X₂ * Z₁).coeff (d₁ + d₂) ≠ 0 ∨
      (X₁ * X₂).coeff (d₁ + d₂) ≠ 0) := by
  obtain ⟨a1, b1, c1⟩ := h₁
  obtain ⟨a2, b2, c2⟩ := h₂
  refine ⟨natDegree_mul_le_of_le b1 b2, natDegree_add_le_of_degree_le
    (natDegree_mul_le_of_le a1 b2) ((natDegree_mul_le_of_le a2 b1).trans (by omega)),
    natDegree_mul_le_of_le a1 a2, ?_⟩
  have e : (X₂ * Z₁).coeff (d₁ + d₂) = X₂.coeff d₂ * Z₁.coeff d₁ := by
    rw [add_comm, coeff_mul_add_eq_of_natDegree_le a2 b1]
  rw [coeff_add, e, coeff_mul_add_eq_of_natDegree_le b1 b2, coeff_mul_add_eq_of_natDegree_le a1 b2,
    coeff_mul_add_eq_of_natDegree_le a1 a2]
  by_contra hcon
  push_neg at hcon
  obtain ⟨p, r, s⟩ := hcon
  rcases mul_eq_zero.1 p with p | p <;> rcases mul_eq_zero.1 s with s | s <;> simp_all

/-- Two proportional primitive triples differ by a unit. -/
theorem triple_unit {a b c a' b' c' : F[X]} (h1 : a * b' = a' * b) (h2 : a * c' = a' * c)
    (h3 : b * c' = b' * c) (h : ∃ u v w, u * a + v * b + w * c = 1)
    (h' : ∃ u v w, u * a' + v * b' + w * c' = 1) :
    ∃ r : F, r ≠ 0 ∧ a' = C r * a ∧ b' = C r * b ∧ c' = C r * c := by
  obtain ⟨u, v, w, e⟩ := h
  obtain ⟨u', v', w', e'⟩ := h'
  have ha : a' = (u * a' + v * b' + w * c') * a := by
    linear_combination (-a') * e - v * h1 - w * h2
  have hb : b' = (u * a' + v * b' + w * c') * b := by
    linear_combination (-b') * e + u * h1 - w * h3
  have hc : c' = (u * a' + v * b' + w * c') * c := by
    linear_combination (-c') * e + u * h2 + v * h3
  have hu : IsUnit (u * a' + v * b' + w * c') := by
    refine isUnit_iff_exists_inv.2 ⟨u' * a + v' * b + w' * c, ?_⟩
    linear_combination e' - u' * ha - v' * hb - w' * hc
  obtain ⟨r, hr, hr'⟩ := Polynomial.isUnit_iff.1 hu
  exact ⟨r, hr.ne_zero, by rw [hr']; exact ha, by rw [hr']; exact hb, by rw [hr']; exact hc⟩

theorem parallelogram (W : WeierstrassCurve F) (hW : W.Δ ≠ 0) {X Z X₁ Z₁ X₂ Z₂ : F[X]}
    {d d₁ d₂ : ℕ} (h : IsCoprime X Z) (h₁ : IsCoprime X₁ Z₁) (h₂ : IsCoprime X₂ Z₂)
    (hd : IsDeg X Z d) (hd₁ : IsDeg X₁ Z₁ d₁) (hd₂ : IsDeg X₂ Z₂ d₂)
    (e1 : formA X Z * (X₁ * Z₂ + X₂ * Z₁) = Z₁ * Z₂ * formB W X Z)
    (e2 : formA X Z * (X₁ * X₂) = Z₁ * Z₂ * formC W X Z)
    (e3 : formB W X Z * (X₁ * X₂) = (X₁ * Z₂ + X₂ * Z₁) * formC W X Z) :
    d₁ + d₂ = 2 * d + 2 := by
  obtain ⟨r, hr, ha, hb, hc⟩ := triple_unit e1 e2 e3 (span_forms W hW h) (span_prod h₁ h₂)
  obtain ⟨A1, A2, A3, A4⟩ := coeff_forms W hd
  obtain ⟨B1, B2, B3, B4⟩ := coeff_prod hd₁ hd₂
  rw [ha, hb, hc] at B4
  rw [ha] at B1
  rw [hc] at B3
  rw [natDegree_C_mul hr] at B1 B3
  simp only [coeff_C_mul] at B4
  refine le_antisymm ?_ ?_
  · rcases B4 with B4 | B4 | B4
    · exact (le_natDegree_of_ne_zero (right_ne_zero_of_mul B4)).trans A1
    · exact (le_natDegree_of_ne_zero (right_ne_zero_of_mul B4)).trans A2
    · exact (le_natDegree_of_ne_zero (right_ne_zero_of_mul B4)).trans A3
  · rcases A4 with A4 | A4
    · exact (le_natDegree_of_ne_zero A4).trans B1
    · exact (le_natDegree_of_ne_zero A4).trans B3

theorem exists_isDeg {X Z : F[X]} (h : IsCoprime X Z) : ∃ d, IsDeg X Z d := by
  refine ⟨max X.natDegree Z.natDegree, le_max_left _ _, le_max_right _ _, ?_⟩
  by_contra hcon
  push_neg at hcon
  have hne : X ≠ 0 ∨ Z ≠ 0 := by
    by_contra h0; push_neg at h0
    obtain ⟨rfl, rfl⟩ := h0
    exact not_isCoprime_zero_zero h
  rcases le_total X.natDegree Z.natDegree with hl | hl
  · rw [max_eq_right hl] at hcon
    have hz : Z = 0 := leadingCoeff_eq_zero.1 hcon.2
    subst hz
    have : X.natDegree = 0 := by simpa using hl
    have hx : X = 0 := leadingCoeff_eq_zero.1 (by simpa [leadingCoeff, this] using hcon.1)
    simp_all
  · rw [max_eq_left hl] at hcon
    have hz : X = 0 := leadingCoeff_eq_zero.1 hcon.1
    subst hz
    have : Z.natDegree = 0 := by simpa using hl
    have hx : Z = 0 := leadingCoeff_eq_zero.1 (by simpa [leadingCoeff, this] using hcon.2)
    simp_all

theorem isDeg_unique {X Z X' Z' : F[X]} {d d' : ℕ} (h : IsCoprime X Z) (h' : IsCoprime X' Z')
    (e : X * Z' = X' * Z) (hd : IsDeg X Z d) (hd' : IsDeg X' Z' d') : d = d' := by
  obtain ⟨u, v, huv⟩ := h
  obtain ⟨u', v', huv'⟩ := h'
  obtain ⟨r, hr, ha, hb, -⟩ := triple_unit (a := X) (b := Z) (c := 0) (a' := X') (b' := Z')
    (c' := 0) e (by simp) (by simp) ⟨u, v, 0, by simpa using huv⟩ ⟨u', v', 0, by simpa using huv'⟩
  subst ha; subst hb
  obtain ⟨a1, a2, a3⟩ := hd
  obtain ⟨b1, b2, b3⟩ := hd'
  rw [natDegree_C_mul hr] at b1 b2
  simp only [coeff_C_mul] at b3
  refine le_antisymm ?_ ?_
  · rcases a3 with a3 | a3
    · exact (le_natDegree_of_ne_zero a3).trans b1
    · exact (le_natDegree_of_ne_zero a3).trans b2
  · rcases b3 with b3 | b3
    · exact (le_natDegree_of_ne_zero (right_ne_zero_of_mul b3)).trans a1
    · exact (le_natDegree_of_ne_zero (right_ne_zero_of_mul b3)).trans a2

end WeierstrassCurve.Manin
