/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import MathlibExt.QuantumTensorSquare.Basic
import Mathlib.Order.Fin.Basic
import Mathlib.Tactic.Linarith

/-!
# Paths between the colour pairs

A submodule of the tensor square is stable if it is preserved by all raising and lowering operators.
`Moves q X x y x' y'` says that the operator `X` preserves every stable submodule and moves the
weight of the pair `x, y` to the weight of the pair `x', y'`. Between any two pairs there is such an
operator that sends the `q`-symmetric vector of the first pair to a unit multiple of the
`q`-symmetric vector of the second pair, if `q² + 1` is a unit. The same holds for the
`q`-antisymmetric vectors, without a condition.
-/

namespace MathlibExt.QuantumTensorSquare

variable {R : Type*} [CommRing R] {n : ℕ} (q : Rˣ)

/-- Preserved by all raising and lowering operators. -/
def Stable (M : Submodule R (Fin n → Fin n → R)) : Prop :=
  ∀ a b : Fin n, (a : ℕ) = b + 1 → ∀ v ∈ M, raise q a b v ∈ M ∧ lower q a b v ∈ M

/-- Every table is a combination of the basis vectors. -/
theorem table_eq (v : Fin n → Fin n → R) : v = ∑ i, ∑ j, v i j • e i j := by
  funext u w
  simp only [Finset.sum_apply, Pi.smul_apply, e, smul_eq_mul, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_eq_single u, Finset.sum_eq_single w]
  · simp
  · intro j _ h; simp [h.symm]
  · simp
  · intro i _ h; simp [h.symm]
  · simp

/-- The operator `X` preserves stable submodules and moves the weight of `x, y` to that of
`x', y'`. -/
structure Moves (X : (Fin n → Fin n → R) →ₗ[R] (Fin n → Fin n → R)) (x y x' y' : Fin n) :
    Prop where
  stable : ∀ M, Stable q M → ∀ v ∈ M, X v ∈ M
  shift : ∀ (φ : Fin n → ℤ) (i j u w : Fin n), X (e i j) u w ≠ 0 →
    φ u + φ w + (φ x + φ y) = φ i + φ j + (φ x' + φ y')

variable {q}

/-- An entry of `X v` comes from an entry of `v`. -/
theorem exists_entry {X : (Fin n → Fin n → R) →ₗ[R] (Fin n → Fin n → R)}
    {v : Fin n → Fin n → R} {u w : Fin n} (h : X v u w ≠ 0) :
    ∃ i j, v i j ≠ 0 ∧ X (e i j) u w ≠ 0 := by
  by_contra H
  push_neg at H
  refine h ?_
  rw [table_eq v, map_sum, Finset.sum_apply, Finset.sum_apply]
  refine Finset.sum_eq_zero fun i _ => ?_
  rw [map_sum, Finset.sum_apply, Finset.sum_apply]
  refine Finset.sum_eq_zero fun j _ => ?_
  rw [map_smul, Pi.smul_apply, Pi.smul_apply, smul_eq_mul]
  by_cases hv : v i j = 0
  · rw [hv, zero_mul]
  · rw [H i j hv, mul_zero]

theorem Moves.id (x y : Fin n) : Moves q (LinearMap.id : _ →ₗ[R] _) x y x y where
  stable _ _ _ hv := hv
  shift φ i j u w h := by
    have : u = i ∧ w = j := by
      by_contra H; exact h (by simp [e, H])
    rw [this.1, this.2]

theorem Moves.comp {X Z : (Fin n → Fin n → R) →ₗ[R] (Fin n → Fin n → R)}
    {x y x' y' x'' y'' : Fin n} (hZ : Moves q Z x' y' x'' y'') (hX : Moves q X x y x' y') :
    Moves q (Z ∘ₗ X) x y x'' y'' where
  stable M hM v hv := hZ.stable M hM _ (hX.stable M hM v hv)
  shift φ i j u w h := by
    obtain ⟨p, r, h1, h2⟩ := exists_entry (X := Z) (v := X (e i j)) h
    linarith [hX.shift φ i j p r h1, hZ.shift φ p r u w h2]

theorem raise_shift {a b : Fin n} (φ : Fin n → ℤ) (i j u w : Fin n)
    (h : raise q a b (e i j : Fin n → Fin n → R) u w ≠ 0) : φ u + φ w + φ b = φ i + φ j + φ a := by
  rw [raise_e] at h
  by_cases h1 : i = b ∧ u = a ∧ w = j
  · obtain ⟨rfl, rfl, rfl⟩ := h1; ring
  by_cases h2 : j = b ∧ u = i ∧ w = a
  · obtain ⟨rfl, rfl, rfl⟩ := h2; ring
  refine absurd ?_ h
  by_cases p : i = b <;> by_cases r : j = b <;> simp_all [e]
  rw [if_neg fun t => h1 t.1 t.2, if_neg fun t => h2 t.1 t.2, add_zero] at h
  exact h rfl

theorem lower_shift {a b : Fin n} (φ : Fin n → ℤ) (i j u w : Fin n)
    (h : lower q a b (e i j : Fin n → Fin n → R) u w ≠ 0) : φ u + φ w + φ a = φ i + φ j + φ b := by
  rw [lower_e] at h
  by_cases h1 : i = a ∧ u = b ∧ w = j
  · obtain ⟨rfl, rfl, rfl⟩ := h1; ring
  by_cases h2 : j = a ∧ u = i ∧ w = b
  · obtain ⟨rfl, rfl, rfl⟩ := h2; ring
  refine absurd ?_ h
  by_cases p : i = a <;> by_cases r : j = a <;> simp_all [e]
  rw [if_neg fun t => h1 t.1 t.2, if_neg fun t => h2 t.1 t.2, add_zero] at h
  exact h rfl

theorem Moves.raise {a b : Fin n} (h : (a : ℕ) = b + 1) {x y x' y' : Fin n}
    (hs : ∀ φ : Fin n → ℤ, φ x + φ y + φ a = φ x' + φ y' + φ b) :
    Moves q (raise q a b : _ →ₗ[R] _) x y x' y' where
  stable _ hM v hv := (hM a b h v hv).1
  shift φ i j u w hu := by linarith [raise_shift φ i j u w hu, hs φ]

theorem Moves.lower {a b : Fin n} (h : (a : ℕ) = b + 1) {x y x' y' : Fin n}
    (hs : ∀ φ : Fin n → ℤ, φ x + φ y + φ b = φ x' + φ y' + φ a) :
    Moves q (lower q a b : _ →ₗ[R] _) x y x' y' where
  stable _ hM v hv := (hM a b h v hv).2
  shift φ i j u w hu := by linarith [lower_shift φ i j u w hu, hs φ]

variable (q)

/-- Some operator sends the vector `s x y` to a unit multiple of `s x' y'`. -/
def To (s : Fin n → Fin n → Fin n → Fin n → R) (x y x' y' : Fin n) : Prop :=
  ∃ (X : (Fin n → Fin n → R) →ₗ[R] (Fin n → Fin n → R)) (u : R),
    Moves q X x y x' y' ∧ IsUnit u ∧ X (s x y) = u • s x' y'

variable {q}

theorem To.refl (s : Fin n → Fin n → Fin n → Fin n → R) (x y : Fin n) : To q s x y x y :=
  ⟨_, 1, Moves.id x y, isUnit_one, by simp⟩

theorem To.trans {s : Fin n → Fin n → Fin n → Fin n → R} {x y x' y' x'' y'' : Fin n}
    (h : To q s x y x' y') (h' : To q s x' y' x'' y'') : To q s x y x'' y'' := by
  obtain ⟨X, u, hX, hu, e1⟩ := h
  obtain ⟨Z, u', hZ, hu', e2⟩ := h'
  refine ⟨_, u * u', hZ.comp hX, hu.mul hu', ?_⟩
  rw [LinearMap.comp_apply, e1, map_smul, e2, smul_smul]

/-- Both directions. -/
def Both (s : Fin n → Fin n → Fin n → Fin n → R) (q : Rˣ) (x y x' y' : Fin n) : Prop :=
  To q s x y x' y' ∧ To q s x' y' x y

theorem Both.trans {s : Fin n → Fin n → Fin n → Fin n → R} {x y x' y' x'' y'' : Fin n}
    (h : Both s q x y x' y') (h' : Both s q x' y' x'' y'') : Both s q x y x'' y'' :=
  ⟨h.1.trans h'.1, h'.2.trans h.2⟩

section Steps

variable {a b : Fin n} (h : (a : ℕ) = b + 1)

include h

theorem sym_right {x : Fin n} (hx : x ≤ b) (hq : IsUnit ((q : R) ^ 2 + 1)) :
    Both (sym q) q x a x b := by
  rcases hx.lt_or_eq with l | rfl
  · exact ⟨⟨_, 1, .lower h fun φ => by ring, isUnit_one, by rw [lower_sym_right h l, one_smul]⟩,
      ⟨_, 1, .raise h fun φ => by ring, isUnit_one, by rw [raise_sym_right h l, one_smul]⟩⟩
  · exact ⟨⟨_, _, .lower h fun φ => by ring, hq, lower_sym_pair h⟩,
      ⟨_, _, .raise h fun φ => by ring, q⁻¹.isUnit, raise_sym_diag h⟩⟩

theorem sym_left {y : Fin n} (hy : a ≤ y) (hq : IsUnit ((q : R) ^ 2 + 1)) :
    Both (sym q) q a y b y := by
  rcases hy.lt_or_eq with l | rfl
  · exact ⟨⟨_, 1, .lower h fun φ => by ring, isUnit_one, by rw [lower_sym_left h l, one_smul]⟩,
      ⟨_, 1, .raise h fun φ => by ring, isUnit_one, by rw [raise_sym_left h l, one_smul]⟩⟩
  · exact ⟨⟨_, _, .lower h fun φ => by ring, q⁻¹.isUnit, lower_sym_diag h⟩,
      ⟨_, _, .raise h fun φ => by ring, hq, raise_sym_pair h⟩⟩

theorem alt_right {x : Fin n} (hx : x < b) : Both (alt (R := R) q) q x a x b :=
  ⟨⟨_, 1, .lower h fun φ => by ring, isUnit_one, by rw [lower_alt_right h hx, one_smul]⟩,
    ⟨_, 1, .raise h fun φ => by ring, isUnit_one, by rw [raise_alt_right h hx, one_smul]⟩⟩

theorem alt_left {y : Fin n} (hy : a < y) : Both (alt (R := R) q) q a y b y :=
  ⟨⟨_, 1, .lower h fun φ => by ring, isUnit_one, by rw [lower_alt_left h hy, one_smul]⟩,
    ⟨_, 1, .raise h fun φ => by ring, isUnit_one, by rw [raise_alt_left h hy, one_smul]⟩⟩

end Steps

/-- All `q`-symmetric vectors are joined to `e_0 ⊗ e_0`. -/
theorem sym_zero {m : ℕ} (hq : IsUnit ((q : R) ^ 2 + 1)) (k : ℕ) : ∀ x y : Fin (m + 1), x ≤ y →
    (x : ℕ) + y = k → Both (sym q) q x y 0 0 := by
  induction k with
  | zero =>
    intro x y _ hk
    have hx : x = 0 := Fin.ext (by rw [Fin.val_zero]; omega)
    have hy : y = 0 := Fin.ext (by rw [Fin.val_zero]; omega)
    subst hx hy
    exact ⟨.refl _ _ _, .refl _ _ _⟩
  | succ k ih =>
    intro x y hxy hk
    have hxy' : (x : ℕ) ≤ y := hxy
    rcases Nat.eq_zero_or_pos (x : ℕ) with h0 | h0
    · have h : (y : ℕ) = (⟨y - 1, by omega⟩ : Fin (m + 1)) + 1 := by simp only; omega
      have l : x ≤ (⟨y - 1, by omega⟩ : Fin (m + 1)) := by
        rw [Fin.le_def]; simp only; omega
      exact (sym_right h l hq).trans (ih _ _ l (by simp only; omega))
    · have h : (x : ℕ) = (⟨x - 1, by omega⟩ : Fin (m + 1)) + 1 := by simp only; omega
      exact (sym_left h hxy hq).trans
        (ih _ _ (by rw [Fin.le_def]; simp only; omega) (by simp only; omega))

/-- All `q`-antisymmetric vectors are joined to the one of the colours `0` and `1`. -/
theorem alt_zero {m : ℕ} (k : ℕ) : ∀ x y : Fin (m + 2), x < y →
    (x : ℕ) + y = k + 1 → Both (alt (R := R) q) q x y 0 1 := by
  induction k with
  | zero =>
    intro x y hxy hk
    have hxy' : (x : ℕ) < y := hxy
    have hx : x = 0 := Fin.ext (by rw [Fin.val_zero]; omega)
    have hy : y = 1 := Fin.ext (by rw [Fin.val_one]; omega)
    subst hx hy
    exact ⟨.refl _ _ _, .refl _ _ _⟩
  | succ k ih =>
    intro x y hxy hk
    have hxy' : (x : ℕ) < y := hxy
    rcases Nat.eq_zero_or_pos (x : ℕ) with h0 | h0
    · have h : (y : ℕ) = (⟨y - 1, by omega⟩ : Fin (m + 2)) + 1 := by simp only; omega
      have l : x < (⟨y - 1, by omega⟩ : Fin (m + 2)) := by
        rw [Fin.lt_def]; simp only; omega
      exact (alt_right h l).trans (ih _ _ l (by simp only; omega))
    · have h : (x : ℕ) = (⟨x - 1, by omega⟩ : Fin (m + 2)) + 1 := by simp only; omega
      exact (alt_left h hxy).trans
        (ih _ _ (by rw [Fin.lt_def]; simp only; omega) (by simp only; omega))

end MathlibExt.QuantumTensorSquare
