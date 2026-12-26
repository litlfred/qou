/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.TetrahedronSymmetry

set_option autoImplicit false

/-!
# Labels on the edges of a tetrahedron

The labels of the edges `01; 23, 02, 12, 03, 13`, their parity condition, and the exchanges of two vertices.
-/

namespace MathlibExt.Tetrahedron

open MathlibExt.QuantumSixJ

/-- the labels of the edges `01; 23, 02, 12, 03, 13` -/
abbrev Lab := ℕ × (ℕ × ℕ × ℕ × ℕ × ℕ)

namespace Lab

variable {N : Lab}

/-- every face has an even sum -/
def Adm (N : Lab) : Prop := Even (N.1 + N.2.2.1 + N.2.2.2.1) ∧ Even (N.1 + N.2.2.2.2.1 + N.2.2.2.2.2) ∧
  Even (N.2.2.1 + N.2.1 + N.2.2.2.2.1) ∧ Even (N.2.2.2.1 + N.2.1 + N.2.2.2.2.2)

def swap12 (y : Lab) : Lab := (y.2.2.1, y.2.2.2.2.2, y.1, y.2.2.2.1, y.2.2.2.2.1, y.2.1)

def swap01 (y : Lab) : Lab := (y.1, y.2.1, y.2.2.2.1, y.2.2.1, y.2.2.2.2.2, y.2.2.2.2.1)

def swap23 (y : Lab) : Lab := (y.1, y.2.1, y.2.2.2.2.1, y.2.2.2.2.2, y.2.2.1, y.2.2.2.1)

theorem adm_swap12 (H : Adm N) : Adm (swap12 N) := by
  obtain ⟨h1, h2, h3, h4⟩ := H
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [swap12, Nat.even_iff] at * <;> omega

theorem adm_swap01 (H : Adm N) : Adm (swap01 N) := by
  obtain ⟨h1, h2, h3, h4⟩ := H
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [swap01, Nat.even_iff] at * <;> omega

theorem adm_swap23 (H : Adm N) : Adm (swap23 N) := by
  obtain ⟨h1, h2, h3, h4⟩ := H
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [swap23, Nat.even_iff] at * <;> omega

theorem adm_add {x : ℕ} {M : ℕ × ℕ × ℕ × ℕ × ℕ} (A : Adm (x, M)) {y : ℕ} (e : Even (x + y)) : Adm (y, M) := by
  obtain ⟨h1, h2, h3, h4⟩ := A
  refine ⟨?_, ?_, h3, h4⟩ <;> simp only [Nat.even_iff] at * <;> omega

end Lab

/-- the labels `n₀₁ = x`, `n₂₃ = f`, `n₀₂ = a`, `n₁₂ = b`, `n₀₃ = c`, `n₁₃ = d` -/
def six (x f a b c d : ℕ) : Fin 4 → Fin 4 → ℕ := ![![0, x, a, c], ![x, 0, b, d], ![a, b, 0, f], ![c, d, f, 0]]

theorem six_symm (x f a b c d : ℕ) (i j : Fin 4) : six x f a b c d i j = six x f a b c d j i := by
  fin_cases i <;> fin_cases j <;> rfl

/-- one label changed -/
def setE (n : Fin 4 → Fin 4 → ℕ) (v : ℕ) : Fin 4 → Fin 4 → ℕ :=
  fun i j => if (i = 0 ∧ j = 1) ∨ (i = 1 ∧ j = 0) then v else n i j

theorem setE_01 (n : Fin 4 → Fin 4 → ℕ) (v : ℕ) : setE n v 0 1 = v := by simp [setE]

theorem setE_02 (n : Fin 4 → Fin 4 → ℕ) (v : ℕ) : setE n v 0 2 = n 0 2 := by simp [setE]

theorem setE_03 (n : Fin 4 → Fin 4 → ℕ) (v : ℕ) : setE n v 0 3 = n 0 3 := by simp [setE]

theorem setE_12 (n : Fin 4 → Fin 4 → ℕ) (v : ℕ) : setE n v 1 2 = n 1 2 := by simp [setE]

theorem setE_13 (n : Fin 4 → Fin 4 → ℕ) (v : ℕ) : setE n v 1 3 = n 1 3 := by simp [setE]

theorem setE_23 (n : Fin 4 → Fin 4 → ℕ) (v : ℕ) : setE n v 2 3 = n 2 3 := by simp [setE]

theorem setE_six (v x f a b c d : ℕ) : setE (six x f a b c d) v = six v f a b c d := by
  funext i j; fin_cases i <;> fin_cases j <;> rfl

section
variable {A B F : ℕ}

/-- the labels with `n₀₁ = v` and isosceles faces -/
def isoLab (v A B F : ℕ) : Fin 4 → Fin 4 → ℕ := ![![0, v, A, B], ![v, 0, A, B], ![A, A, 0, F], ![B, B, F, 0]]

/-- the entries of `isoLab` -/
theorem isoLab_entries (P : (Fin 4 → Fin 4 → ℕ) → Prop) (h : ∀ m : Fin 4 → Fin 4 → ℕ, m 0 0 = 0 ∧ m 0 1 = 0 ∧ m 0 2 = A ∧ m 0 3 = B ∧ m 1 0 = 0 ∧ m 1 1 = 0 ∧
    m 1 2 = A ∧ m 1 3 = B ∧ m 2 0 = A ∧ m 2 1 = A ∧ m 2 2 = 0 ∧ m 2 3 = F ∧ m 3 0 = B ∧ m 3 1 = B ∧ m 3 2 = F ∧ m 3 3 = 0 → P m) :
    P (isoLab 0 A B F) :=
  h _ ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem isoLab_tri (t1 : A ≤ B + F) (t2 : B ≤ A + F) (t3 : F ≤ A + B) (a b c : Fin 4) :
    isoLab 0 A B F a c ≤ isoLab 0 A B F a b + isoLab 0 A B F b c := by
  refine isoLab_entries (fun m => m a c ≤ m a b + m b c) fun m h => ?_
  fin_cases a <;> fin_cases b <;> fin_cases c <;> simp only [Fin.reduceFinMk, Fin.zero_eta, Fin.mk_one, Fin.isValue] <;> omega

theorem isoLab_even (he : Even (A + F + B)) (a b c : Fin 4) :
    Even (isoLab 0 A B F a b + isoLab 0 A B F b c + isoLab 0 A B F a c) := by
  rw [Nat.even_iff] at *
  have w : ∀ a b : Fin 4, (isoLab 0 A B F a b + (![0, 0, A, B] : Fin 4 → ℕ) a + (![0, 0, A, B] : Fin 4 → ℕ) b) % 2 = 0 := by
    intro a b
    have h2 : (![0, 0, A, B] : Fin 4 → ℕ) 2 = A := rfl
    have h3 : (![0, 0, A, B] : Fin 4 → ℕ) 3 = B := rfl
    have h0 : (![0, 0, A, B] : Fin 4 → ℕ) 0 = 0 := rfl
    have h1 : (![0, 0, A, B] : Fin 4 → ℕ) 1 = 0 := rfl
    generalize (![0, 0, A, B] : Fin 4 → ℕ) = w at *
    refine isoLab_entries (fun m => (m a b + w a + w b) % 2 = 0) fun m h => ?_
    obtain ⟨e00, e01, e02, e03, e10, e11, e12, e13, e20, e21, e22, e23, e30, e31, e32, e33⟩ := h
    fin_cases a <;> fin_cases b <;> simp only [Fin.reduceFinMk, Fin.zero_eta, Fin.mk_one, Fin.isValue,
      e00, e01, e02, e03, e10, e11, e12, e13, e20, e21, e22, e23, e30, e31, e32, e33, h0, h1, h2, h3] <;> clear e00 e01 e02 e03 e10 e11 e12 e13 e20 e21 e22 e23 e30 e31 e32 e33 h0 h1 h2 h3 <;> omega
  have := w a b
  have := w b c
  have := w a c
  omega

theorem isoLab_labels (he : Even (A + F + B)) (t1 : A ≤ B + F) (t2 : B ≤ A + F) (t3 : F ≤ A + B) :
    Labels (isoLab 0 A B F) :=
  ⟨fun a b => by fin_cases a <;> fin_cases b <;> rfl, fun a => by fin_cases a <;> rfl, isoLab_even he,
    isoLab_tri t1 t2 t3⟩

end

/-- the labels `k n` -/
def labelsAt (n : Fin 4 → Fin 4 → ℕ) (k : ℕ) : Lab := (k * n 0 1, k * n 2 3, k * n 0 2, k * n 1 2, k * n 0 3, k * n 1 3)

theorem adm_labelsAt {n : Fin 4 → Fin 4 → ℕ} (h : Labels n) (k : ℕ) : Lab.Adm (labelsAt n k) := by
  have e : ∀ x y z : ℕ, Even (x + y + z) → Even (k * x + k * y + k * z) := fun x y z H => by
    rw [← mul_add, ← mul_add]; exact H.mul_left k
  refine ⟨e _ _ _ ?_, e _ _ _ ?_, e _ _ _ ?_, e _ _ _ ?_⟩
  · have := h.even 0 1 2; rwa [add_right_comm] at this
  · have := h.even 0 1 3; rwa [add_right_comm] at this
  · exact h.even 0 2 3
  · exact h.even 1 2 3

section
variable {R : Type*} [CommRing R] (δ : R)

theorem triNum_param (p q r : ℕ) : triNum δ (p + q) (q + r) (p + r) = qFact δ q * qFact δ p * qFact δ r := by
  unfold triNum
  rw [show (p + q + (q + r) - (p + r)) / 2 = q by omega, show (p + q + (p + r) - (q + r)) / 2 = p by omega,
    show (q + r + (p + r) - (p + q)) / 2 = r by omega]

theorem triDen_param (p q r : ℕ) : triDen δ (p + q) (q + r) (p + r) = qFact δ (p + q + r + 1) := by
  unfold triDen
  rw [show (p + q + (q + r) + (p + r)) / 2 = p + q + r by omega]

/-- one step in an edge of a face -/
theorem triNum_step (p q r : ℕ) :
    triNum δ (p + q + 2) (q + r + 1) (p + r + 1) * qInt δ (r + 1) =
      triNum δ (p + q) (q + r + 1) (p + r + 1) * (qInt δ (p + 1) * qInt δ (q + 1)) := by
  have h1 := triNum_param δ (p + 1) (q + 1) r
  have h2 := triNum_param δ p q (r + 1)
  rw [show p + 1 + (q + 1) = p + q + 2 by ring, show q + 1 + r = q + r + 1 by ring,
    show p + 1 + r = p + r + 1 by ring] at h1
  rw [← add_assoc, ← add_assoc] at h2
  rw [h1, h2, qFact_succ, qFact_succ, qFact_succ]; ring

theorem triDen_step (p q r : ℕ) :
    triDen δ (p + q + 2) (q + r + 1) (p + r + 1) =
      triDen δ (p + q) (q + r + 1) (p + r + 1) * qInt δ (p + q + r + 3) := by
  have h1 := triDen_param δ (p + 1) (q + 1) r
  have h2 := triDen_param δ p q (r + 1)
  rw [show p + 1 + (q + 1) = p + q + 2 by ring, show q + 1 + r = q + r + 1 by ring,
    show p + 1 + r = p + r + 1 by ring] at h1
  rw [← add_assoc, ← add_assoc] at h2
  rw [h1, h2, show p + q + 2 + r + 1 = p + q + r + 2 + 1 by ring, show p + q + (r + 1) + 1 = p + q + r + 2 by ring,
    qFact_succ]

end

end MathlibExt.Tetrahedron
