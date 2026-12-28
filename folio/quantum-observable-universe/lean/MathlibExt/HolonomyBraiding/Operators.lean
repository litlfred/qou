import MathlibExt.HolonomyBraiding.RelationX

/-!
# Operators on functions of two indices

Diagonal operators, shifts, the flip and tensor products on `R ^ N ⊗ R ^ N`, and the lemma of Schur
for the Weyl algebra (`scalar_of_commute`).
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.HolonomyBraiding

variable {R : Type*} [CommRing R] {N : ℕ} [NeZero N] {ψ : AddChar (ZMod N) Rˣ}

/-- The space `R ^ N ⊗ R ^ N`, as functions of two indices: `f` stands for
`Σ f(n₁, n₂) v_{n₁ n₂}`. -/
abbrev Sq (R : Type*) (N : ℕ) : Type _ := ZMod N × ZMod N → R

/-- The operator `v_p ↦ Σ_q K(p, q) v_q`. -/
def op (K : ZMod N × ZMod N → ZMod N × ZMod N → R) : Sq R N →ₗ[R] Sq R N where
  toFun f q := ∑ p, K p q * f p
  map_add' f g := by ext q; simp [mul_add, sum_add_distrib]
  map_smul' c f := by ext q; simp [mul_sum, mul_left_comm]

omit [NeZero N] in
/-- The operator `v_n ↦ d(n) v_n`. -/
def diag (d : ZMod N × ZMod N → Rˣ) : Sq R N →ₗ[R] Sq R N where
  toFun f q := (d q : R) * f q
  map_add' f g := by ext q; simp [mul_add]
  map_smul' c f := by ext q; simp [mul_left_comm]

omit [NeZero N] in
/-- The operator `v_n ↦ a v_{n - d}`. -/
def shift (a : R) (d : ZMod N × ZMod N) : Sq R N →ₗ[R] Sq R N where
  toFun f q := a * f (q + d)
  map_add' f g := by ext q; simp [mul_add]
  map_smul' c f := by ext q; simp [mul_left_comm]

omit [NeZero N] in
/-- The flip `v_{n₁ n₂} ↦ v_{n₂ n₁}`. -/
def flip : Sq R N →ₗ[R] Sq R N where
  toFun f q := f q.swap
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- The tensor product of the operators `v_n ↦ Σ A(n, n') v_{n'}` and `v_n ↦ Σ B(n, n') v_{n'}`. -/
def tens (A B : ZMod N → ZMod N → R) : Sq R N →ₗ[R] Sq R N :=
  op fun p q => A p.1 q.1 * B p.2 q.2

theorem op_apply (K : ZMod N × ZMod N → ZMod N × ZMod N → R) (f : Sq R N) (q) :
    op K f q = ∑ p, K p q * f p := rfl

theorem op_single (K : ZMod N × ZMod N → ZMod N × ZMod N → R) (p) :
    op K (Pi.single p 1) = K p := by
  ext q; simp [op_apply, Pi.single_apply]

theorem op_comp (K K' : ZMod N × ZMod N → ZMod N × ZMod N → R) :
    op K' ∘ₗ op K = op fun p q => ∑ x, K p x * K' x q := by
  ext p q
  simp [op_apply, Pi.single_apply, mul_comm]

/-- The basis vector `v_p`. -/
abbrev bas (p : ZMod N × ZMod N) : Sq R N := Pi.single p 1

omit [NeZero N] in
theorem diag_bas (d : ZMod N × ZMod N → Rˣ) (p) : diag d (bas p) = (d p : R) • bas p := by
  ext q; by_cases h : q = p <;> simp [diag, bas, h]

omit [NeZero N] in
theorem shift_bas (x : R) (d p : ZMod N × ZMod N) : shift x d (bas p) = x • bas (p - d) := by
  ext q; simp [shift, bas, Pi.single_apply, eq_sub_iff_add_eq]

theorem ext_bas {S T : Sq R N →ₗ[R] Sq R N} (h : ∀ p q, S (bas p) q = T (bas p) q) : S = T := by
  ext p q; exact h p q

/-- An operator which commutes with `y₁⁻¹`, `y₂`, `x₁` and `x₁ x₂` is a scalar. -/
theorem scalar_of_commute (hψ : ∀ j : ZMod N, j ≠ 0 → IsUnit (1 - (ψ j : R))) {b c a a' : Rˣ}
    {S : Sq R N →ₗ[R] Sq R N}
    (h1 : S ∘ₗ diag (fun n => ((b * ψ n.1)⁻¹ : Rˣ)) = diag (fun n => ((b * ψ n.1)⁻¹ : Rˣ)) ∘ₗ S)
    (h2 : S ∘ₗ diag (fun n => (c * ψ n.2 : Rˣ)) = diag (fun n => (c * ψ n.2 : Rˣ)) ∘ₗ S)
    (h3 : S ∘ₗ shift (a : R) (1, 0) = shift (a : R) (1, 0) ∘ₗ S)
    (h4 : S ∘ₗ shift (a' : R) (1, 1) = shift (a' : R) (1, 1) ∘ₗ S) :
    ∃ s : R, S = s • LinearMap.id := by
  have hsub : ∀ i j : ZMod N, i ≠ j → IsUnit ((ψ i : R) - ψ j) := fun i j hij => by
    have h := (ψ i).isUnit.mul (hψ (j - i) (sub_ne_zero.2 hij.symm))
    rwa [mul_sub, mul_one, ← Units.val_mul, ← AddChar.map_add_eq_mul, add_sub_cancel] at h
  have g1 : ∀ p q : ZMod N × ZMod N, p ≠ q → S (bas p) q = 0 := fun p q hpq => by
    by_cases h : p.2 = q.2
    · have h' : p.1 ≠ q.1 := fun h' => hpq (Prod.ext h' h)
      have e := congrFun (LinearMap.congr_fun h1 (bas p)) q
      simp only [LinearMap.comp_apply, diag_bas, map_smul, Pi.smul_apply, smul_eq_mul] at e
      change _ = (((b * ψ q.1)⁻¹ : Rˣ) : R) * _ at e
      have hu := hsub q.1 p.1 h'.symm
      refine (hu.mul_right_eq_zero).1 ?_
      have e1 := (b * ψ p.1).mul_inv
      have e2 := (b * ψ q.1).mul_inv
      have e3 := b.inv_mul
      simp only [Units.val_mul] at e1 e2
      generalize (((b * ψ p.1)⁻¹ : Rˣ) : R) = u at *
      generalize (((b * ψ q.1)⁻¹ : Rˣ) : R) = v at *
      grind
    · have e := congrFun (LinearMap.congr_fun h2 (bas p)) q
      simp only [LinearMap.comp_apply, diag_bas, map_smul, Pi.smul_apply, smul_eq_mul] at e
      change _ = ((c * ψ q.2 : Rˣ) : R) * _ at e
      have hu := (hsub p.2 q.2 h)
      refine (hu.mul_right_eq_zero).1 ((Units.mul_right_eq_zero c).1 ?_)
      simp only [Units.val_mul] at e
      linear_combination e
  have g2 : ∀ p d : ZMod N × ZMod N, ∀ x : Rˣ, S ∘ₗ shift (x : R) d = shift (x : R) d ∘ₗ S →
      S (bas (p - d)) (p - d) = S (bas p) p := fun p d x hx => by
    have e := congrFun (LinearMap.congr_fun hx (bas p)) (p - d)
    simp only [LinearMap.comp_apply, shift_bas, map_smul, Pi.smul_apply, smul_eq_mul] at e
    change _ = (x : R) * S (bas p) (p - d + d) at e
    rw [sub_add_cancel] at e
    exact (Units.mul_right_inj x).1 e
  have g3 : ∀ (k : ℕ) (p : ZMod N × ZMod N),
      S (bas (p - k • (1, 0))) (p - k • (1, 0)) = S (bas p) p := fun k p => by
    induction k with
    | zero => simp
    | succ k ih => rw [succ_nsmul, ← sub_sub, g2 _ _ _ h3, ih]
  have g4 : ∀ (k : ℕ) (p : ZMod N × ZMod N),
      S (bas (p - k • (1, 1))) (p - k • (1, 1)) = S (bas p) p := fun k p => by
    induction k with
    | zero => simp
    | succ k ih => rw [succ_nsmul, ← sub_sub, g2 _ _ _ h4, ih]
  have g5 : ∀ p, S (bas p) p = S (bas 0) 0 := fun p => by
    have h := g4 p.2.val p
    rw [← g3 (p.1 - p.2).val] at h
    rw [← h]
    have : p - p.2.val • ((1, 1) : ZMod N × ZMod N) - (p.1 - p.2).val • (1, 0) = 0 := by
      ext <;> simp
    rw [this]
  refine ⟨S (bas 0) 0, ?_⟩
  ext p q
  change S (bas p) q = S (bas 0) 0 * bas (R := R) p q
  by_cases h : p = q
  · subst h; simp [g5 p, bas]
  · simp [g1 p q h, bas, Ne.symm h]

end MathlibExt.HolonomyBraiding
