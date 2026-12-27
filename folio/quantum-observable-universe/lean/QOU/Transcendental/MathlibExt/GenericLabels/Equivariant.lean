import QOU.Transcendental.MathlibExt.GenericLabels.AvoidQuadratic
import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.Data.Fintype.Parity

/-!
# Generic labels that are compatible with a group

Archimedean step: T1 exists_equivariant_labels
-/

set_option autoImplicit false

namespace MathlibExt.GenericLabels

open Set

variable {K : Type*} [NontriviallyNormedField K] [CompleteSpace K]

/-- **Generic compatible labels.** A countable group acts on a countable set `X`, and by matrices of determinant `1`, so that an element fixes a
point only if its matrix is `1`, and moves every point unless its matrix is `±1`. Then the points have labels in `K²`, compatible with the group,
in given nonempty open sets, such that two different points have linearly independent labels, also independent of the vectors of a given countable set. -/
theorem exists_equivariant_labels {Γ X : Type*} [Group Γ] [Countable Γ] [MulAction Γ X] [Countable X]
    (ρ : Γ →* Matrix.SpecialLinearGroup (Fin 2) K) (h1 : ∀ (g : Γ) (p : X), g • p = p → ρ g = 1)
    (h2 : ∀ (g : Γ) (p : X), g • p ≠ p → ρ g ≠ 1 ∧ ρ g ≠ -1) (O : X → Set (Fin 2 → K)) (hO : ∀ p, IsOpen (O p)) (hne : ∀ p, (O p).Nonempty)
    (hOg : ∀ (g : Γ) (p : X) (v w : Fin 2 → K), v ∈ O p → (∀ j, w 0 * ρ g 0 j + w 1 * ρ g 1 j = v j) → w ∈ O (g • p))
    {V : Set (Fin 2 → K)} (hV : V.Countable) (hV0 : (0 : Fin 2 → K) ∉ V)
    (hVg : ∀ (g : Γ) (v w : Fin 2 → K), w ∈ V → (∀ j, w 0 * ρ g 0 j + w 1 * ρ g 1 j = v j) → v ∈ V) :
    ∃ x : X → Fin 2 → K, (∀ g p j, x (g • p) 0 * ρ g 0 j + x (g • p) 1 * ρ g 1 j = x p j) ∧ (∀ p, x p ∈ O p) ∧
      (∀ p q, p ≠ q → x p 0 * x q 1 - x p 1 * x q 0 ≠ 0) ∧ ∀ p, ∀ v ∈ V, v 0 * x p 1 - v 1 * x p 0 ≠ 0 := by
  have hdet : ∀ g, ρ g 0 0 * ρ g 1 1 - ρ g 0 1 * ρ g 1 0 = 1 := fun g => by
    have := (ρ g).det_coe
    rwa [Matrix.det_fin_two] at this
  have hmul : ∀ (a b : Matrix.SpecialLinearGroup (Fin 2) K) i j, (a * b) i j = a i 0 * b 0 j + a i 1 * b 1 j := fun a b i j => by
    rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.mul_apply, Fin.sum_univ_two]
  -- the action on labels
  let R : Γ → (Fin 2 → K) → Fin 2 → K := fun g v => ![v 0 * ρ g 1 1 - v 1 * ρ g 1 0, v 1 * ρ g 0 0 - v 0 * ρ g 0 1]
  have hR : ∀ g v j, R g v 0 * ρ g 0 j + R g v 1 * ρ g 1 j = v j := fun g v j => by
    have := hdet g
    fin_cases j
    · show (v 0 * ρ g 1 1 - v 1 * ρ g 1 0) * ρ g 0 0 + (v 1 * ρ g 0 0 - v 0 * ρ g 0 1) * ρ g 1 0 = v 0
      linear_combination v 0 * this
    · show (v 0 * ρ g 1 1 - v 1 * ρ g 1 0) * ρ g 0 1 + (v 1 * ρ g 0 0 - v 0 * ρ g 0 1) * ρ g 1 1 = v 1
      linear_combination v 1 * this
  have hRu : ∀ g v w, (∀ j, w 0 * ρ g 0 j + w 1 * ρ g 1 j = v j) → w = R g v := fun g v w h => by
    have := hdet g
    have a := h 0
    have b := h 1
    funext j; fin_cases j
    · show w 0 = v 0 * ρ g 1 1 - v 1 * ρ g 1 0
      rw [← a, ← b]; linear_combination -w 0 * this
    · show w 1 = v 1 * ρ g 0 0 - v 0 * ρ g 0 1
      rw [← a, ← b]; linear_combination -w 1 * this
  have hRm : ∀ g h v, R (g * h) v = R g (R h v) := fun g h v => (hRu _ _ _ fun j => by
    rw [map_mul, hmul, hmul, ← hR h v j, ← hR g (R h v) 0, ← hR g (R h v) 1]; ring).symm
  have hRd : ∀ g v w, R g v 0 * R g w 1 - R g v 1 * R g w 0 = v 0 * w 1 - v 1 * w 0 := fun g v w => by
    show (v 0 * ρ g 1 1 - v 1 * ρ g 1 0) * (w 1 * ρ g 0 0 - w 0 * ρ g 0 1) - (v 1 * ρ g 0 0 - v 0 * ρ g 0 1) * (w 0 * ρ g 1 1 - w 1 * ρ g 1 0) = _
    linear_combination (v 0 * w 1 - v 1 * w 0) * hdet g
  have hRV : ∀ g v, v ∈ V → R g v ∈ V := fun g v hv => hVg g⁻¹ (R g v) v hv fun j => by
    have := hR g⁻¹ (R g v) j
    rwa [← hRm, inv_mul_cancel, show R 1 v = v from (hRu 1 v v fun j => by fin_cases j <;> simp).symm] at this
  have hR1 : ∀ v, R 1 v = v := fun v => (hRu 1 v v fun j => by fin_cases j <;> simp).symm
  -- representatives of the orbits
  let Q := MulAction.orbitRel.Quotient Γ X
  let s : Q → X := Quotient.out
  have hs : ∀ p : X, ∃ g : Γ, g • s (Quotient.mk _ p) = p := fun p => by
    have : MulAction.orbitRel Γ X (s (Quotient.mk _ p)) p := Quotient.exact (Quotient.out_eq _)
    exact MulAction.mem_orbit_symm.1 (MulAction.orbitRel_apply.1 this)
  have hsQ : ∀ i j (g : Γ), g • s i = s j → i = j := fun i j g h => by
    rw [← Quotient.out_eq i, ← Quotient.out_eq j]
    exact (Quotient.sound (MulAction.orbitRel_apply.2 ⟨g, h⟩ : MulAction.orbitRel Γ X (s j) (s i))).symm
  obtain ⟨e, he⟩ := Countable.exists_injective_nat Q
  -- one step of the choice
  have step : ∀ (i : Q) (y : ∀ j, e j < e i → Fin 2 → K), ∃ v ∈ O (s i), v ≠ 0 ∧ (∀ w ∈ V, w 0 * v 1 - w 1 * v 0 ≠ 0) ∧
      (∀ g : Γ, g • s i ≠ s i → v 0 * R g v 1 - v 1 * R g v 0 ≠ 0) ∧
      ∀ j (h : e j < e i), y j h ≠ 0 → ∀ g, R g (y j h) 0 * v 1 - R g (y j h) 1 * v 0 ≠ 0 := fun i y => by
    haveI : Countable V := hV.to_subtype
    let sq : (Fin 2 → K) → Fin 3 → K := fun w => ![w 1 ^ 2, -(2 * w 0 * w 1), w 0 ^ 2]
    have hsq : ∀ w, w ≠ 0 → sq w ≠ 0 := fun w hw h => hw (by
      have a := congrFun h 0
      have b := congrFun h 2
      have a' : w 1 ^ 2 = 0 := a
      have b' : w 0 ^ 2 = 0 := b
      funext j; fin_cases j
      exacts [pow_eq_zero_iff two_ne_zero |>.1 b', pow_eq_zero_iff two_ne_zero |>.1 a'])
    have hsq' : ∀ w v : Fin 2 → K, sq w 0 * v 0 ^ 2 + sq w 1 * (v 0 * v 1) + sq w 2 * v 1 ^ 2 = (w 0 * v 1 - w 1 * v 0) ^ 2 := fun w v => by
      show w 1 ^ 2 * v 0 ^ 2 + -(2 * w 0 * w 1) * (v 0 * v 1) + w 0 ^ 2 * v 1 ^ 2 = _; ring
    let I := Option V ⊕ {g : Γ // g • s i ≠ s i} ⊕ {t : {j // e j < e i} × Γ // y t.1.1 t.1.2 ≠ 0}
    let q : I → Fin 3 → K := Sum.elim (fun o => sq (o.elim ![0, 1] fun w => w.1))
      (Sum.elim (fun g => ![-ρ g.1 0 1, ρ g.1 0 0 - ρ g.1 1 1, ρ g.1 1 0]) fun t => sq (R t.1.2 (y t.1.1.1 t.1.1.2)))
    have hq : ∀ k, q k ≠ 0 := by
      rintro (o | g | t)
      · refine hsq _ ?_
        cases o with
        | none => exact fun h => one_ne_zero (congrFun h 1)
        | some w => exact fun h => hV0 (h ▸ w.2)
      · intro h
        have a : -ρ g.1 0 1 = 0 := congrFun h 0
        have b : ρ g.1 0 0 - ρ g.1 1 1 = 0 := congrFun h 1
        have c : ρ g.1 1 0 = 0 := congrFun h 2
        have d := hdet g.1
        have b' := sub_eq_zero.1 b
        rw [neg_eq_zero.1 a, c, ← b', mul_zero, sub_zero] at d
        rcases mul_self_eq_one_iff.1 d with d | d
        · refine (h2 _ _ g.2).1 (Matrix.SpecialLinearGroup.ext _ _ fun i j => ?_)
          fin_cases i <;> fin_cases j
          exacts [by simpa using d, by simpa using a, by simpa using c, by simpa using b' ▸ d]
        · refine (h2 _ _ g.2).2 (Matrix.SpecialLinearGroup.ext _ _ fun i j => ?_)
          fin_cases i <;> fin_cases j
          exacts [by simpa using d, by simpa using a, by simpa using c, by simpa using b' ▸ d]
      · refine hsq _ fun h => t.2 (funext fun j => ?_)
        rw [← hR t.1.2 (y t.1.1.1 t.1.1.2) j, h]; simp
    obtain ⟨v, hv, h⟩ := exists_quadratic_ne_zero q hq (hO (s i)) (hne _)
    have h' : ∀ w, sq w 0 * v 0 ^ 2 + sq w 1 * (v 0 * v 1) + sq w 2 * v 1 ^ 2 ≠ 0 → w 0 * v 1 - w 1 * v 0 ≠ 0 := fun w a b => a (by
      rw [hsq', b]; ring)
    refine ⟨v, hv, fun h0 => ?_, fun w hw => h' w (h (Sum.inl (some ⟨w, hw⟩))), fun g hg a => ?_, fun j hj hy g => h' _ (h (Sum.inr (Sum.inr ⟨⟨⟨j, hj⟩, g⟩, hy⟩)))⟩
    · exact h' _ (h (Sum.inl none)) (by rw [h0]; simp)
    · refine h (Sum.inr (Sum.inl ⟨g, hg⟩)) ?_
      show -ρ g 0 1 * v 0 ^ 2 + (ρ g 0 0 - ρ g 1 1) * (v 0 * v 1) + ρ g 1 0 * v 1 ^ 2 = 0
      have a' : v 0 * (v 1 * ρ g 0 0 - v 0 * ρ g 0 1) - v 1 * (v 0 * ρ g 1 1 - v 1 * ρ g 1 0) = 0 := a
      linear_combination a'
  choose F hF using step
  have wf : WellFounded fun j i : Q => e j < e i := InvImage.wf e Nat.lt_wfRel.wf
  let y : Q → Fin 2 → K := wf.fix F
  have hy : ∀ i, y i = F i fun j _ => y j := fun i => wf.fix_eq F i
  have Y := fun i => hF i fun j _ => y j
  simp only [← hy] at Y
  choose g hg using hs
  let x : X → Fin 2 → K := fun p => R (g p) (y (Quotient.mk _ p))
  -- the label does not depend on the choice of the group element
  have hx : ∀ i (k : Γ), x (k • s i) = R k (y i) := fun i k => by
    have hi : (Quotient.mk _ (k • s i) : Q) = i := (hsQ i _ (( g (k • s i))⁻¹ * k) (by rw [mul_smul, inv_smul_eq_iff]; exact (hg _).symm)).symm
    have e1 := hg (k • s i)
    show R (g (k • s i)) (y (Quotient.mk _ (k • s i))) = _
    rw [hi] at e1 ⊢
    have e2 : ρ (k⁻¹ * g (k • s i)) = 1 := h1 _ (s i) (by rw [mul_smul, e1, inv_smul_smul])
    have e3 : R (k⁻¹ * g (k • s i)) (y i) = y i := (hRu _ _ _ fun j => by rw [e2]; fin_cases j <;> simp).symm
    rw [show g (k • s i) = k * (k⁻¹ * g (k • s i)) by group, hRm, e3]
  have hp : ∀ p, ∃ i k, p = k • s i := fun p => ⟨_, _, (hg p).symm⟩
  refine ⟨x, fun k p => ?_, fun p => ?_, fun p q hpq => ?_, fun p v hv => ?_⟩
  · obtain ⟨i, m, rfl⟩ := hp p
    rw [← mul_smul, hx, hx, hRm]; exact hR _ _
  · obtain ⟨i, m, rfl⟩ := hp p
    rw [hx]; exact hOg _ _ _ _ (Y i).1 (hR _ _)
  · obtain ⟨i, m, rfl⟩ := hp p
    obtain ⟨j, n, rfl⟩ := hp q
    rw [hx, hx]
    rcases lt_trichotomy (e i) (e j) with h | h | h
    · have := (Y j).2.2.2.2 i h (Y i).2.1 (n⁻¹ * m)
      rwa [← hRd n, ← hRm, mul_inv_cancel_left] at this
    · obtain rfl := he h
      have := (Y i).2.2.2.1 (m⁻¹ * n) fun h => hpq (by rw [mul_smul, inv_smul_eq_iff] at h; exact h.symm)
      rwa [← hRd m, ← hRm, mul_inv_cancel_left] at this
    · have := (Y i).2.2.2.2 j h (Y j).2.1 (m⁻¹ * n)
      rw [← hRd m, ← hRm, mul_inv_cancel_left] at this
      exact fun a => this (by linear_combination -a)
  · obtain ⟨i, m, rfl⟩ := hp p
    have := (Y i).2.2.1 _ (hRV m⁻¹ v hv)
    rwa [← hRd m, ← hRm, mul_inv_cancel, hR1, ← hx] at this

end MathlibExt.GenericLabels
