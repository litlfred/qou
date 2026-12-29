import QOU.Core.LayeredGluing.Shapes

/-!
# Periodic labels from the shape parameters of the layers

Ptolemy's relation determines the labels of the edges of a layered triangulation from the quotients `r i = b i ^ 2 / a i ^ 2`, layer by layer, up to a common
factor. After one period the labels could return with a factor. They do not: the number `(a ^ 2 + b ^ 2 + d ^ 2) / (a b d)` is the same in all
layers, and a common factor of the labels would change it. If this number is not `0`, then it can be made `1`, and then the squares of the labels are

* `a ^ 2 = (1 + r + s) ^ 2 / (r s)`, `b ^ 2 = r a ^ 2`, `d ^ 2 = s a ^ 2`, where `s = d ^ 2 / a ^ 2` is the quotient from the layer below.

`squares` gives these labels. They are functions of the layer, so they are periodic.

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284. The number is the trace of the loop around a puncture in Markov's equation.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

variable {m : ℕ} {σ : Equiv.Perm (Fin m)} {w : Fin m → Bool} {R : Type*} [CommRing R]

/-- `d ^ 2 / a ^ 2` or `e ^ 2 / a ^ 2`, from the letter between two layers, the quotient `r` of the layer and the quotient `r'` of the other layer. -/
def quot {M : Type*} [Group M] (q : Bool) (r r' : M) : M := bif q then r' else r / r'

/-- The factor `a ^ 2` of the next layer. -/
theorem quot_next (q : Bool) {r r' s u u' : Rˣ} (hu : (u : R) = 1 + r + s) (hu' : (u' : R) = 1 + r' + (quot q r' r : Rˣ))
    (h : (s * quot q r r' : R) = (1 + r) ^ 2) :
    u' ^ 2 / (r' * quot q r' r) = (bif q then 1 else quot q r r') * (u ^ 2 / (r * s)) := by
  cases q
  · -- with `v = r' / r`
    obtain ⟨v, rfl⟩ : ∃ v, r' = v * r := ⟨r' / r, by rw [div_mul_cancel]⟩
    have e1 : quot false (v * r) r = v := by simp [quot]
    have e2 : quot false r (v * r) = v⁻¹ := by simp [quot]
    rw [e1] at hu' ⊢
    rw [e2, Units.mul_inv_eq_iff_eq_mul] at h
    have e3 : v⁻¹ * (u ^ 2 / (r * s)) = u ^ 2 / (v * (r * s)) := by rw [div_eq_mul_inv, div_eq_mul_inv, mul_inv v, mul_left_comm]
    rw [e2, cond_false, e3, div_eq_div_iff_mul_eq_mul]
    refine Units.ext ?_
    push_cast at hu' ⊢
    have h4 : (u : R) = (1 + r) * u' := by rw [hu, hu', h]; ring
    rw [h4, h]
    ring
  · have e : quot true r' r = r ∧ quot true r r' = r' := ⟨rfl, rfl⟩
    rw [e.1] at hu' ⊢
    rw [e.2] at h
    rw [cond_true, one_mul, div_eq_div_iff_mul_eq_mul]
    refine Units.ext ?_
    push_cast
    rw [hu, hu']
    linear_combination ((r : R) * (s - r')) * -h

/-- **The squares of the labels**, from the quotients `r i = b i ^ 2 / a i ^ 2`. -/
def squares (r u : Fin m → Rˣ) (hu : ∀ i, (u i : R) = 1 + r i + quot (w (σ.symm i)) (r i) (r (σ.symm i)))
    (h : ∀ i, (quot (w (σ.symm i)) (r i) (r (σ.symm i)) * quot (w i) (r i) (r (σ i)) : R) = (1 + r i) ^ 2) : Labels σ w Rˣ :=
  let a : Fin m → Rˣ := fun i => u i ^ 2 / (r i * quot (w (σ.symm i)) (r i) (r (σ.symm i)))
  have key : ∀ i, a (σ i) = (bif w i then 1 else quot (w i) (r i) (r (σ i))) * a i := fun i => by
    have h1 := hu (σ i)
    simp only [Equiv.symm_apply_apply] at h1
    simp only [a, Equiv.symm_apply_apply]
    exact quot_next (w i) (hu i) h1 (h i)
  { a := a
    b := fun i => r i * a i
    d := fun i => quot (w (σ.symm i)) (r i) (r (σ.symm i)) * a i
    e := fun i => quot (w i) (r i) (r (σ i)) * a i
    a_next := fun i => by
      have := key i
      cases hw : w i <;> simp only [hw, cond_true, cond_false, one_mul] at this ⊢ <;> exact this
    b_next := fun i => by
      have := key i
      cases hw : w i <;> simp only [hw, cond_true, cond_false, one_mul, quot] at this ⊢ <;> rw [this]
      rw [← mul_assoc, mul_div_cancel]
    d_next := fun i => by
      have := key i
      simp only [Equiv.symm_apply_apply]
      cases hw : w i <;> simp only [hw, cond_true, cond_false, one_mul, quot] at this ⊢ <;> rw [this]
      rw [← mul_assoc, div_mul_div_cancel, div_self', one_mul] }

end QOU.Core.LayeredGluing
