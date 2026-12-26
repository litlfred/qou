/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.ZeroColour
import Mathlib.GroupTheory.Perm.Closure

set_option autoImplicit false

/-!
# The `6j` symbol of a labelled tetrahedron: symmetry, one zero edge, four points on a line

A label `n a b` sits on each edge of a tetrahedron with vertices `0, 1, 2, 3`. The square of the
normalisation is `tetraNum / tetraDen`, and `tetraSum` is the Racah sum. All three are invariant under the
24 permutations of the vertices (`tetra_pull`), in every commutative ring. With one zero edge, or for four
points on a line, they are products of quantum factorials.
-/

namespace MathlibExt.QuantumSixJ

variable {R : Type*} [CommRing R]

/-- `[(x+y-z)/2]! [(x-y+z)/2]! [(-x+y+z)/2]!` -/
def triNum (δ : R) (x y z : ℕ) : R :=
  qFact δ ((x + y - z) / 2) * qFact δ ((x + z - y) / 2) * qFact δ ((y + z - x) / 2)

/-- `[(x+y+z)/2+1]!` -/
def triDen (δ : R) (x y z : ℕ) : R := qFact δ ((x + y + z) / 2 + 1)

/-- the product of `triNum` over the four faces -/
def tetraNum (δ : R) (n : Fin 4 → Fin 4 → ℕ) : R :=
  triNum δ (n 0 1) (n 1 2) (n 0 2) * triNum δ (n 0 1) (n 1 3) (n 0 3) *
    triNum δ (n 0 2) (n 2 3) (n 0 3) * triNum δ (n 1 2) (n 2 3) (n 1 3)

/-- the product of `triDen` over the four faces -/
def tetraDen (δ : R) (n : Fin 4 → Fin 4 → ℕ) : R :=
  triDen δ (n 0 1) (n 1 2) (n 0 2) * triDen δ (n 0 1) (n 1 3) (n 0 3) *
    triDen δ (n 0 2) (n 2 3) (n 0 3) * triDen δ (n 1 2) (n 2 3) (n 1 3)

/-- the Racah sum of a labelled tetrahedron -/
def tetraSum (δ : R) (n : Fin 4 → Fin 4 → ℕ) : R :=
  racahSum δ
    ![(n 0 1 + n 1 2 + n 0 2) / 2, (n 0 1 + n 1 3 + n 0 3) / 2,
      (n 0 2 + n 2 3 + n 0 3) / 2, (n 1 2 + n 2 3 + n 1 3) / 2]
    ![(n 0 1 + n 2 3 + n 1 2 + n 0 3) / 2, (n 0 1 + n 2 3 + n 0 2 + n 1 3) / 2,
      (n 1 2 + n 0 3 + n 0 2 + n 1 3) / 2]

theorem triNum_comm (δ : R) (x y z : ℕ) : triNum δ x y z = triNum δ y x z := by
  unfold triNum; rw [Nat.add_comm y x]; ring

theorem triNum_comm' (δ : R) (x y z : ℕ) : triNum δ x y z = triNum δ x z y := by
  unfold triNum; rw [Nat.add_comm z y]; ring

theorem triDen_comm (δ : R) (x y z : ℕ) : triDen δ x y z = triDen δ y x z := by
  unfold triDen; rw [Nat.add_comm y x]

theorem triDen_comm' (δ : R) (x y z : ℕ) : triDen δ x y z = triDen δ x z y := by
  unfold triDen; rw [show x + z + y = x + y + z by omega]

theorem racahSum_perm (δ : R) (σ : Equiv.Perm (Fin 4)) (τ : Equiv.Perm (Fin 3)) (a a' : Fin 4 → ℕ)
    (b b' : Fin 3 → ℕ) (ha : a' = a ∘ σ) (hb : b' = b ∘ τ) : racahSum δ a' b' = racahSum δ a b := by
  subst ha hb; exact racahSum_comp_perm δ a b σ τ

/-- the labels after a renumbering of the vertices -/
def pull (n : Fin 4 → Fin 4 → ℕ) (σ : Equiv.Perm (Fin 4)) : Fin 4 → Fin 4 → ℕ := fun a b => n (σ a) (σ b)

/-- a function of a face that does not depend on the order of its edges gives a function of the
tetrahedron that does not depend on the order of its vertices -/
theorem prod_faces_pull {f : ℕ → ℕ → ℕ → R} (f1 : ∀ x y z, f x y z = f y x z)
    (f2 : ∀ x y z, f x y z = f x z y) (σ : Equiv.Perm (Fin 4)) {n : Fin 4 → Fin 4 → ℕ}
    (hs : ∀ a b, n a b = n b a) :
    let F : (Fin 4 → Fin 4 → ℕ) → R := fun n => f (n 0 1) (n 1 2) (n 0 2) * f (n 0 1) (n 1 3) (n 0 3) *
      f (n 0 2) (n 2 3) (n 0 3) * f (n 1 2) (n 2 3) (n 1 3)
    F (pull n σ) = F n := by
  intro F
  have h : σ ∈ Submonoid.closure (Set.range fun i : Fin 3 ↦ Equiv.swap i.castSucc i.succ) := by
    rw [Equiv.Perm.mclosure_swap_castSucc_succ]; trivial
  induction h using Submonoid.closure_induction generalizing n with
  | mem σ h =>
    obtain ⟨i, rfl⟩ := h
    fin_cases i
    · change f (n 1 0) (n 0 2) (n 1 2) * f (n 1 0) (n 0 3) (n 1 3) * f (n 1 2) (n 2 3) (n 1 3) *
        f (n 0 2) (n 2 3) (n 0 3) = _
      rw [hs 1 0, f2 (n 0 1) (n 0 2), f2 (n 0 1) (n 0 3)]; ring
    · change f (n 0 2) (n 2 1) (n 0 1) * f (n 0 2) (n 2 3) (n 0 3) * f (n 0 1) (n 1 3) (n 0 3) *
        f (n 2 1) (n 1 3) (n 2 3) = _
      rw [hs 2 1, f2 (n 0 2) (n 1 2), f1 (n 0 2) (n 0 1), f2 (n 0 1) (n 0 2), f2 (n 1 2) (n 1 3)]; ring
    · change f (n 0 1) (n 1 3) (n 0 3) * f (n 0 1) (n 1 2) (n 0 2) * f (n 0 3) (n 3 2) (n 0 2) *
        f (n 1 3) (n 3 2) (n 1 2) = _
      rw [hs 3 2, f1 (n 0 3) (n 2 3), f2 (n 2 3) (n 0 3), f1 (n 2 3) (n 0 2), f1 (n 1 3) (n 2 3),
        f2 (n 2 3) (n 1 3), f1 (n 2 3) (n 1 2)]; ring
  | one => rfl
  | mul σ τ _ _ h1 h2 =>
    rw [show pull n (σ * τ) = pull (pull n σ) τ from rfl, h2 (n := pull n σ) fun a b => hs _ _, h1 hs]

theorem tetraSum_pull (δ : R) (σ : Equiv.Perm (Fin 4)) {n : Fin 4 → Fin 4 → ℕ}
    (hs : ∀ a b, n a b = n b a) : tetraSum δ (pull n σ) = tetraSum δ n := by
  have h : σ ∈ Submonoid.closure (Set.range fun i : Fin 3 ↦ Equiv.swap i.castSucc i.succ) := by
    rw [Equiv.Perm.mclosure_swap_castSucc_succ]; trivial
  induction h using Submonoid.closure_induction generalizing n with
  | mem σ h =>
    obtain ⟨i, rfl⟩ := h
    have s1 := hs 1 0
    have s2 := hs 2 1
    have s3 := hs 3 2
    unfold tetraSum pull
    fin_cases i
    · refine racahSum_perm _ (Equiv.swap 2 3) (Equiv.swap 0 1) _ _ _ _ ?_ ?_ <;> funext i <;> fin_cases i <;>
        simp [Equiv.swap_apply_def] <;> congr 1 <;> omega
    · refine racahSum_perm _ (Equiv.swap 1 2) (Equiv.swap 0 2) _ _ _ _ ?_ ?_ <;> funext i <;> fin_cases i <;>
        simp [Equiv.swap_apply_def] <;> congr 1 <;> omega
    · refine racahSum_perm _ (Equiv.swap 0 1) (Equiv.swap 0 1) _ _ _ _ ?_ ?_ <;> funext i <;> fin_cases i <;>
        simp [Equiv.swap_apply_def] <;> congr 1 <;> omega
  | one => rfl
  | mul σ τ _ _ h1 h2 =>
    rw [show pull n (σ * τ) = pull (pull n σ) τ from rfl, h2 (n := pull n σ) fun a b => hs _ _, h1 hs]

/-- **Invariance under the 24 permutations of the vertices.** -/
theorem tetra_pull (δ : R) (σ : Equiv.Perm (Fin 4)) {n : Fin 4 → Fin 4 → ℕ} (hs : ∀ a b, n a b = n b a) :
    tetraNum δ (pull n σ) = tetraNum δ n ∧ tetraDen δ (pull n σ) = tetraDen δ n ∧
      tetraSum δ (pull n σ) = tetraSum δ n :=
  ⟨prod_faces_pull (triNum_comm δ) (triNum_comm' δ) σ hs,
    prod_faces_pull (triDen_comm δ) (triDen_comm' δ) σ hs, tetraSum_pull δ σ hs⟩

/-- the factorials of a zero edge with neighbours `x, y`, or of four points on a line -/
structure SingleTerm (δ : R) (n : Fin 4 → Fin 4 → ℕ) (x y T : ℕ) : Prop where
  num : ∃ D, tetraNum δ n = qFact δ x * qFact δ y * D ^ 2 ∧ tetraSum δ n * D = (-1) ^ T * qFact δ (T + 1) ∧
    ∃ i j k, D = qFact δ i * qFact δ j * qFact δ k
  den : tetraDen δ n = qFact δ (x + 1) * qFact δ (y + 1) * qFact δ (T + 1) ^ 2

/-- twice the spins, on the edges of a tetrahedron, with whole triads -/
structure Labels (n : Fin 4 → Fin 4 → ℕ) : Prop where
  symm : ∀ a b, n a b = n b a
  diag : ∀ a, n a a = 0
  even : ∀ a b c, Even (n a b + n b c + n a c)
  tri : ∀ a b c, n a c ≤ n a b + n b c

theorem Labels.pull {n : Fin 4 → Fin 4 → ℕ} (h : Labels n) (σ : Equiv.Perm (Fin 4)) :
    Labels (pull n σ) :=
  ⟨fun _ _ => h.symm _ _, fun _ => h.diag _, fun _ _ _ => h.even _ _ _, fun _ _ _ => h.tri _ _ _⟩

theorem Labels.scale {n : Fin 4 → Fin 4 → ℕ} (h : Labels n) (k : ℕ) : Labels fun a b => k * n a b where
  symm a b := by simp only [h.symm a b]
  diag a := by simp only [h.diag a, mul_zero]
  even a b c := by simpa only [mul_add] using (h.even a b c).mul_left k
  tri a b c := by simpa only [mul_add] using Nat.mul_le_mul_left k (h.tri a b c)

theorem Labels.eq_of_zero {n : Fin 4 → Fin 4 → ℕ} (h : Labels n) {a b : Fin 4} (h0 : n a b = 0)
    (c : Fin 4) : n b c = n a c := by
  have h1 := h.tri b a c; have h2 := h.tri a b c; have := h.symm a b; omega

theorem SingleTerm.of_pull {δ : R} {n : Fin 4 → Fin 4 → ℕ} (hs : ∀ a b, n a b = n b a)
    (σ : Equiv.Perm (Fin 4)) {x y T : ℕ} (h : SingleTerm δ (QuantumSixJ.pull n σ) x y T) :
    SingleTerm δ n x y T := by
  obtain ⟨h1, h2, h3⟩ := tetra_pull δ σ hs
  exact ⟨by simpa only [h1, h3] using h.num, by simpa only [h2] using h.den⟩

theorem singleTerm_zero_edge (δ : R) {n : Fin 4 → Fin 4 → ℕ} (h : Labels n) (h0 : n 0 1 = 0) :
    SingleTerm δ n (n 0 2) (n 0 3) ((n 0 2 + n 2 3 + n 0 3) / 2) := by
  have h2 := h.eq_of_zero h0 2
  have h3 := h.eq_of_zero h0 3
  obtain ⟨T, hT⟩ := h.even 0 2 3
  have t1 := h.tri 0 2 3
  have t2 := h.tri 0 3 2
  have t3 := h.tri 2 0 3
  have s1 := h.symm 2 0
  have s2 := h.symm 3 2
  have key := racahSum_zero_edge δ (x := n 0 2) (y := n 0 3) (T := T) (by omega) (by omega) (by omega)
  rw [show (n 0 2 + n 2 3 + n 0 3) / 2 = T by omega]
  constructor
  · refine ⟨qFact δ (T - n 0 2) * qFact δ (T - n 0 3) * qFact δ (n 0 2 + n 0 3 - T),
      ?_, ?_, _, _, _, rfl⟩
    rotate_left
    · rw [← key]
      congr 1
      refine racahSum_perm _ 1 1 _ _ _ _ ?_ ?_ <;> funext i <;> fin_cases i <;> simp <;> omega
    unfold tetraNum triNum
    rw [h0, h2, h3]
    generalize n 0 2 = x at *
    generalize n 0 3 = y at *
    generalize n 2 3 = z at *
    rw [show (0 + x - x) / 2 = 0 by omega, show (x + x - 0) / 2 = x by omega,
      show (0 + y - y) / 2 = 0 by omega, show (y + y - 0) / 2 = y by omega,
      show (x + z - y) / 2 = T - y by omega, show (x + y - z) / 2 = x + y - T by omega,
      show (z + y - x) / 2 = T - x by omega, qFact_zero]
    ring
  · unfold tetraDen triDen
    rw [h0, h2, h3]
    generalize n 0 2 = x at *
    generalize n 0 3 = y at *
    generalize n 2 3 = z at *
    rw [show (0 + x + x) / 2 = x by omega, show (0 + y + y) / 2 = y by omega,
      show (x + z + y) / 2 = T by omega]
    ring

theorem singleTerm_line_0123 (δ : R) {n : Fin 4 → Fin 4 → ℕ} (h1 : n 0 2 = n 0 1 + n 1 2)
    (h2 : n 1 3 = n 1 2 + n 2 3) (h3 : n 0 3 = n 0 1 + n 1 2 + n 2 3) :
    SingleTerm δ n (n 0 2) (n 1 3) (n 0 3) := by
  have key := racahSum_zero_edge δ (x := n 0 2) (y := n 1 3) (T := n 0 3)
    (by omega) (by omega) (by omega)
  constructor
  · refine ⟨qFact δ (n 0 3 - n 0 2) * qFact δ (n 0 3 - n 1 3) * qFact δ (n 0 2 + n 1 3 - n 0 3),
      ?_, ?_, _, _, _, rfl⟩
    rotate_left
    · rw [← key]
      congr 1
      refine racahSum_perm _ (Equiv.swap 1 3) 1 _ _ _ _ ?_ ?_ <;> funext i <;> fin_cases i <;>
        simp [Equiv.swap_apply_def] <;> omega
    unfold tetraNum triNum
    rw [h1, h2, h3]
    generalize n 0 1 = x
    generalize n 1 2 = y
    generalize n 2 3 = z
    rw [show (x + y - (x + y)) / 2 = 0 by omega, show (x + (x + y) - y) / 2 = x by omega,
      show (y + (x + y) - x) / 2 = y by omega,
      show (x + (y + z) - (x + y + z)) / 2 = 0 by omega, show (x + (x + y + z) - (y + z)) / 2 = x by omega,
      show (y + z + (x + y + z) - x) / 2 = y + z by omega,
      show (x + y + z - (x + y + z)) / 2 = 0 by omega, show (x + y + (x + y + z) - z) / 2 = x + y by omega,
      show (z + (x + y + z) - (x + y)) / 2 = z by omega,
      show (y + z - (y + z)) / 2 = 0 by omega, show (y + (y + z) - z) / 2 = y by omega,
      show (z + (y + z) - y) / 2 = z by omega,
      show x + y + z - (x + y) = z by omega, show x + y + z - (y + z) = x by omega,
      show x + y + (y + z) - (x + y + z) = y by omega, qFact_zero]
    ring
  · unfold tetraDen triDen
    rw [h1, h2, h3]
    generalize n 0 1 = x
    generalize n 1 2 = y
    generalize n 2 3 = z
    rw [show (x + y + (x + y)) / 2 = x + y by omega, show (x + (y + z) + (x + y + z)) / 2 = x + y + z by omega,
      show (x + y + z + (x + y + z)) / 2 = x + y + z by omega, show (y + z + (y + z)) / 2 = y + z by omega]
    ring

/-- a renumbering of the vertices -/
theorem exists_perm {a b c d : Fin 4} (hn : [a, b, c, d].Nodup) :
    ∃ σ : Equiv.Perm (Fin 4), σ 0 = a ∧ σ 1 = b ∧ σ 2 = c ∧ σ 3 = d := by
  have hi : Function.Injective ![a, b, c, d] := by
    rw [← List.nodup_ofFn]; simpa using hn
  exact ⟨Equiv.ofBijective _ (Finite.injective_iff_bijective.1 hi), rfl, rfl, rfl, rfl⟩

/-- **One zero edge `ab`.** -/
theorem singleTerm_of_zero (δ : R) {n : Fin 4 → Fin 4 → ℕ} (h : Labels n) {a b c d : Fin 4}
    (hn : [a, b, c, d].Nodup) (h0 : n a b = 0) :
    SingleTerm δ n (n a c) (n a d) ((n a c + n c d + n a d) / 2) := by
  obtain ⟨σ, rfl, rfl, rfl, rfl⟩ := exists_perm hn
  exact .of_pull h.symm σ (singleTerm_zero_edge δ (h.pull σ) h0)

/-- **Four points `a, b, c, d` on a line, in this order.** -/
theorem singleTerm_of_line (δ : R) {n : Fin 4 → Fin 4 → ℕ} (hs : ∀ a b, n a b = n b a) {a b c d : Fin 4}
    (hn : [a, b, c, d].Nodup) (h1 : n a c = n a b + n b c) (h2 : n b d = n b c + n c d)
    (h3 : n a d = n a b + n b c + n c d) : SingleTerm δ n (n a c) (n b d) (n a d) := by
  obtain ⟨σ, rfl, rfl, rfl, rfl⟩ := exists_perm hn
  exact .of_pull hs σ (singleTerm_line_0123 δ (n := pull n σ) h1 h2 h3)

theorem half_mul {k s : ℕ} (h : Even s) : k * s / 2 = k * (s / 2) := by
  obtain ⟨m, rfl⟩ := h
  rw [show k * (m + m) = k * m * 2 by ring, Nat.mul_div_cancel _ two_pos, ← two_mul,
    Nat.mul_div_cancel_left _ two_pos]

end MathlibExt.QuantumSixJ
