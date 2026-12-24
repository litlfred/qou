import Mathlib.RingTheory.AdjoinRoot
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.ComputeDegree

/-!
# Perfect forms on finite free extensions of commutative rings

Let `ι : A → B` be a map of commutative rings. An `A`-linear form `τ : B → A` is *perfect* when
every `A`-linear form on `B` is `s ↦ τ (r s)` for exactly one `r`. Then `r ↦ τ (r ·)` identifies
`B` with `Hom_A(B, A)`: this is relative Gorenstein duality for `B` over `A`.

* `PerfectForm.trans`: perfect forms compose along a tower.
* `perfectForm_quadratic`, `perfectForm_cubic`: the leading coefficient is a perfect form on
  `A[x]` when `x` satisfies a monic equation of degree two or three.

Everything holds over arbitrary commutative rings, with explicit formulas and no division.
-/

namespace QOU

variable {A B C : Type*} [CommRing A] [CommRing B] [CommRing C]

/-- An `A`-linear form `τ` on `B` through which every `A`-linear form factors uniquely. -/
structure PerfectForm (ι : A →+* B) (τ : B →+ A) : Prop where
  /-- `τ` is `A`-linear. -/
  map_mul' : ∀ a b, τ (ι a * b) = a * τ b
  /-- Every `A`-linear form is `τ (r ·)` for exactly one `r`. -/
  existsUnique : ∀ φ : B →+ A, (∀ a b, φ (ι a * b) = a * φ b) → ∃! r, ∀ s, φ s = τ (r * s)

namespace PerfectForm

/-- A perfect form is non-degenerate. -/
theorem eq_of_forall {ι : A →+* B} {τ : B →+ A} (h : PerfectForm ι τ) {r r' : B}
    (hr : ∀ s, τ (r * s) = τ (r' * s)) : r = r' := by
  refine (h.existsUnique (τ.comp (AddMonoidHom.mulLeft r)) fun a b => ?_).unique
    (fun s => rfl) fun s => hr s
  change τ (r * (ι a * b)) = a * τ (r * b)
  rw [mul_left_comm, h.map_mul']

/-- Perfect forms compose along a tower `A → B → C`. -/
theorem trans {ι : A →+* B} {τ : B →+ A} {κ : B →+* C} {σ : C →+ B} (h : PerfectForm ι τ)
    (h' : PerfectForm κ σ) : PerfectForm (κ.comp ι) (τ.comp σ) where
  map_mul' a c := by
    change τ (σ (κ (ι a) * c)) = a * τ (σ c)
    rw [h'.map_mul', h.map_mul']
  existsUnique φ hφ := by
    have hφ' : ∀ a c, φ (κ (ι a) * c) = a * φ c := hφ
    have key : ∀ c, ∃! r, ∀ b, φ (κ b * c) = τ (r * b) := fun c =>
      h.existsUnique (φ.comp ((AddMonoidHom.mulRight c).comp κ.toAddMonoidHom)) fun a b => by
        change φ (κ (ι a * b) * c) = a * φ (κ b * c)
        rw [map_mul κ, mul_assoc, hφ']
    choose ψ hψ _ using key
    have hadd : ∀ c c', ψ (c + c') = ψ c + ψ c' := fun c c' => h.eq_of_forall fun b => by
      rw [← hψ, mul_add, map_add, hψ, hψ, add_mul, map_add]
    have hmul : ∀ b c, ψ (κ b * c) = b * ψ c := fun b c => h.eq_of_forall fun b' => by
      rw [← hψ, ← mul_assoc, ← map_mul, hψ]
      congr 1; ring
    obtain ⟨r, hr, _⟩ := h'.existsUnique (AddMonoidHom.mk' ψ hadd) hmul
    have hr' : ∀ s, ψ s = σ (r * s) := hr
    refine ⟨r, fun s => ?_, fun r' hs => ?_⟩
    · have := hψ s 1
      rw [map_one, one_mul, mul_one] at this
      rw [this, hr']; rfl
    · refine h'.eq_of_forall fun s => h.eq_of_forall fun b => ?_
      have e : ∀ t, σ (t * s) * b = σ (t * (κ b * s)) := fun t => by
        rw [mul_left_comm, h'.map_mul', mul_comm]
      have h1 : φ (κ b * s) = τ (σ (r' * (κ b * s))) := hs _
      rw [e, e, ← h1, ← hr', hmul, hψ, mul_comm]

/-- Perfect forms transport along ring isomorphisms. -/
theorem ofEquiv {ι : A →+* B} {τ : B →+ A} (h : PerfectForm ι τ) (e : B ≃+* C) :
    PerfectForm ((e : B →+* C).comp ι) (τ.comp (e.symm : C →+* B).toAddMonoidHom) where
  map_mul' a c := by
    change τ (e.symm (e (ι a) * c)) = a * τ (e.symm c)
    rw [map_mul, e.symm_apply_apply, h.map_mul']
  existsUnique φ hφ := by
    have hφ' : ∀ a c, φ (e (ι a) * c) = a * φ c := hφ
    obtain ⟨r, hr, hu⟩ := h.existsUnique (φ.comp (e : B →+* C).toAddMonoidHom) fun a b => by
      change φ (e (ι a * b)) = a * φ (e b)
      rw [map_mul, hφ']
    have hr' : ∀ s, φ (e s) = τ (r * s) := hr
    refine ⟨e r, fun s => ?_, fun r' hs => ?_⟩
    · change φ s = τ (e.symm (e r * s))
      rw [map_mul, e.symm_apply_apply, ← hr', e.apply_symm_apply]
    · have hs' : ∀ s, φ s = τ (e.symm (r' * s)) := hs
      have : e.symm r' = r := hu _ fun s => by
        change φ (e s) = _
        rw [hs', map_mul, e.symm_apply_apply]
      rw [← this, e.apply_symm_apply]

end PerfectForm

section Small

variable (ι : A →+* B) (x : B)

/-- The coefficient of `x` is a perfect form on `A ⊕ A x`, `x² + s x + p = 0`. -/
theorem perfectForm_quadratic {s p : A} (hx : x ^ 2 + ι s * x + ι p = 0) (c₀ c₁ : B →+ A)
    (hc : ∀ b, b = ι (c₀ b) + ι (c₁ b) * x) (h₁ : ∀ a₀ a₁, c₁ (ι a₀ + ι a₁ * x) = a₁) :
    PerfectForm ι c₁ where
  map_mul' a b := by
    conv_lhs => rw [hc b]
    rw [show ι a * (ι (c₀ b) + ι (c₁ b) * x) = ι (a * c₀ b) + ι (a * c₁ b) * x by
      simp only [map_mul]; ring, h₁]
  existsUnique φ hφ := by
    have hφ₀ : ∀ b, φ b = c₀ b * φ 1 + c₁ b * φ x := fun b => by
      conv_lhs => rw [hc b]
      rw [map_add, hφ, ← mul_one (ι (c₀ b)), hφ]
    have hτ : ∀ r₀ r₁ b, c₁ ((ι r₀ + ι r₁ * x) * b) =
        c₀ b * r₁ + c₁ b * (r₀ - s * r₁) := fun r₀ r₁ b => by
      conv_lhs => rw [hc b]
      rw [show (ι r₀ + ι r₁ * x) * (ι (c₀ b) + ι (c₁ b) * x) =
        ι (r₀ * c₀ b - p * r₁ * c₁ b) + ι (c₀ b * r₁ + c₁ b * (r₀ - s * r₁)) * x by
          simp only [map_mul, map_add, map_sub]
          linear_combination ι r₁ * ι (c₁ b) * hx, h₁]
    refine ⟨ι (φ x + s * φ 1) + ι (φ 1) * x, fun b => ?_, fun r hr => ?_⟩
    · rw [hτ, hφ₀ b]; ring
    · have e1 := hr 1
      have ex := hr x
      rw [hc r, mul_one, h₁] at e1
      rw [hc r, show (ι (c₀ r) + ι (c₁ r) * x) * x =
        ι (-(p * c₁ r)) + ι (c₀ r - s * c₁ r) * x by
          simp only [map_mul, map_neg, map_sub]
          linear_combination ι (c₁ r) * hx, h₁] at ex
      rw [e1, ex, sub_add_cancel]
      exact hc r

/-- The coefficient of `x²` is a perfect form on `A ⊕ A x ⊕ A x²`,
`x³ + h₁ x² + h₂ x + h₃ = 0`. -/
theorem perfectForm_cubic {h₁ h₂ h₃ : A} (hx : x ^ 3 + ι h₁ * x ^ 2 + ι h₂ * x + ι h₃ = 0)
    (c₀ c₁ c₂ : B →+ A) (hc : ∀ b, b = ι (c₀ b) + ι (c₁ b) * x + ι (c₂ b) * x ^ 2)
    (h : ∀ a₀ a₁ a₂, c₂ (ι a₀ + ι a₁ * x + ι a₂ * x ^ 2) = a₂) : PerfectForm ι c₂ := by
  have hl : ∀ a b, c₂ (ι a * b) = a * c₂ b := fun a b => by
    conv_lhs => rw [hc b]
    rw [show ι a * (ι (c₀ b) + ι (c₁ b) * x + ι (c₂ b) * x ^ 2) =
      ι (a * c₀ b) + ι (a * c₁ b) * x + ι (a * c₂ b) * x ^ 2 by simp only [map_mul]; ring, h]
  have h1 : ∀ r₀ r₁ r₂, c₂ ((ι r₀ + ι r₁ * x + ι r₂ * x ^ 2) * x) = r₁ - h₁ * r₂ :=
    fun r₀ r₁ r₂ => by
      rw [show (ι r₀ + ι r₁ * x + ι r₂ * x ^ 2) * x =
        ι (-(h₃ * r₂)) + ι (r₀ - h₂ * r₂) * x + ι (r₁ - h₁ * r₂) * x ^ 2 by
          simp only [map_mul, map_neg, map_sub]
          linear_combination ι r₂ * hx, h]
  have h2 : ∀ r₀ r₁ r₂, c₂ ((ι r₀ + ι r₁ * x + ι r₂ * x ^ 2) * x ^ 2) =
      r₀ - h₁ * r₁ + (h₁ ^ 2 - h₂) * r₂ := fun r₀ r₁ r₂ => by
    rw [show (ι r₀ + ι r₁ * x + ι r₂ * x ^ 2) * x ^ 2 =
      ι (-(h₃ * r₁) + h₁ * h₃ * r₂) + ι (-(h₂ * r₁) + (h₁ * h₂ - h₃) * r₂) * x +
        ι (r₀ - h₁ * r₁ + (h₁ ^ 2 - h₂) * r₂) * x ^ 2 by
        simp only [map_mul, map_neg, map_sub, map_add, map_pow]
        linear_combination (ι r₁ + ι r₂ * x - ι r₂ * ι h₁) * hx, h]
  refine ⟨hl, fun φ hφ => ?_⟩
  have hφ₀ : ∀ b, φ b = c₀ b * φ 1 + c₁ b * φ x + c₂ b * φ (x ^ 2) := fun b => by
    conv_lhs => rw [hc b]
    rw [map_add, map_add, hφ, hφ, ← mul_one (ι (c₀ b)), hφ]
  have hτ : ∀ r₀ r₁ r₂ b, c₂ ((ι r₀ + ι r₁ * x + ι r₂ * x ^ 2) * b) =
      c₀ b * r₂ + c₁ b * (r₁ - h₁ * r₂) + c₂ b * (r₀ - h₁ * r₁ + (h₁ ^ 2 - h₂) * r₂) :=
    fun r₀ r₁ r₂ b => by
      conv_lhs => rw [hc b]
      rw [show ∀ t : B, t * (ι (c₀ b) + ι (c₁ b) * x + ι (c₂ b) * x ^ 2) =
        ι (c₀ b) * t + ι (c₁ b) * (t * x) + ι (c₂ b) * (t * x ^ 2) from fun t => by ring,
        map_add, map_add, hl, hl, hl, h, h1, h2]
  refine ⟨ι (φ (x ^ 2) + h₁ * φ x + h₂ * φ 1) + ι (φ x + h₁ * φ 1) * x + ι (φ 1) * x ^ 2,
    fun b => ?_, fun r hr => ?_⟩
  · rw [hτ, hφ₀ b]; ring
  · have e0 := hr 1
    have e1 := hr x
    have e2 := hr (x ^ 2)
    rw [hc r, mul_one, h] at e0
    rw [hc r, h1] at e1
    rw [hc r, h2] at e2
    have r1 : φ x + h₁ * φ 1 = c₁ r := by rw [e0, e1]; ring
    have r0 : φ (x ^ 2) + h₁ * φ x + h₂ * φ 1 = c₀ r := by rw [e0, e1, e2]; ring
    rw [r1, r0, e0]
    exact hc r

end Small

end QOU

namespace QOU

section AdjoinRoot

open Polynomial

variable {A : Type*} [CommRing A] {f : A[X]}

/-- The `i`-th coefficient of an element of `A[X]/(f)`, `f` monic. -/
noncomputable def rootCoeff (hf : f.Monic) (i : ℕ) : AdjoinRoot f →+ A :=
  ((lcoeff A i).comp (AdjoinRoot.modByMonicHom hf)).toAddMonoidHom

theorem rootCoeff_mk (hf : f.Monic) (i : ℕ) (p : A[X]) :
    rootCoeff hf i (AdjoinRoot.mk f p) = (p %ₘ f).coeff i := rfl

theorem rootCoeff_mk_of_lt (hf : f.Monic) (i : ℕ) {p : A[X]} (hp : p.degree < f.degree) :
    rootCoeff hf i (AdjoinRoot.mk f p) = p.coeff i := by
  rw [rootCoeff_mk]
  nontriviality A
  rw [(modByMonic_eq_self_iff hf).2 hp]

theorem eq_sum_rootCoeff (hf : f.Monic) (h1 : f ≠ 1) (b : AdjoinRoot f) :
    b = ∑ i ∈ Finset.range f.natDegree,
      AdjoinRoot.of f (rootCoeff hf i b) * AdjoinRoot.root f ^ i := by
  obtain ⟨p, rfl⟩ := AdjoinRoot.mk_surjective b
  have h : AdjoinRoot.mk f p = AdjoinRoot.mk f (p %ₘ f) :=
    (AdjoinRoot.mk_leftInverse hf (AdjoinRoot.mk f p)).symm
  conv_lhs => rw [h, (p %ₘ f).as_sum_range_C_mul_X_pow' (natDegree_modByMonic_lt p hf h1)]
  simp only [map_sum, map_mul, map_pow, AdjoinRoot.mk_C, AdjoinRoot.mk_X, rootCoeff_mk]

theorem perfectForm_of_subsingleton {B : Type*} [CommRing B] [Subsingleton A] (ι : A →+* B)
    (τ : B →+ A) : PerfectForm ι τ where
  map_mul' _ _ := Subsingleton.elim _ _
  existsUnique _ _ := by
    have : Subsingleton B := ⟨fun a b => by
      rw [← one_mul a, ← one_mul b, ← map_one ι, Subsingleton.elim (1 : A) 0, map_zero, zero_mul,
        zero_mul]⟩
    exact ⟨0, fun _ => Subsingleton.elim _ _, fun _ _ => Subsingleton.elim _ _⟩

/-- `A[x]/(x² + s x + p)` with the coefficient of `x`. -/
theorem perfectForm_adjoinRoot_quadratic (s p : A) (hf : (X ^ 2 + C s * X + C p).Monic) :
    PerfectForm (AdjoinRoot.of (X ^ 2 + C s * X + C p)) (rootCoeff hf 1) := by
  rcases subsingleton_or_nontrivial A with _ | _
  · exact perfectForm_of_subsingleton _ _
  have hd : (X ^ 2 + C s * X + C p : A[X]).natDegree = 2 := by compute_degree!
  have hd' : (X ^ 2 + C s * X + C p : A[X]).degree = 2 := by compute_degree!
  have h1 : (X ^ 2 + C s * X + C p : A[X]) ≠ 1 := fun h => by simp [h] at hd
  refine perfectForm_quadratic (s := s) (p := p) _ (AdjoinRoot.root _) ?_ (rootCoeff hf 0) _
    (fun b => ?_) fun a₀ a₁ => ?_
  · have := AdjoinRoot.mk_self (f := X ^ 2 + C s * X + C p)
    simpa only [map_add, map_mul, map_pow, AdjoinRoot.mk_C, AdjoinRoot.mk_X] using this
  · conv_lhs => rw [eq_sum_rootCoeff hf h1 b, hd, Finset.sum_range_succ, Finset.sum_range_one]
    simp only [pow_zero, mul_one, pow_one]
  · rw [← AdjoinRoot.mk_C, ← AdjoinRoot.mk_C, ← AdjoinRoot.mk_X, ← map_mul, ← map_add,
      rootCoeff_mk_of_lt]
    · simp [coeff_C]
    · rw [hd']
      exact lt_of_le_of_lt (by compute_degree) (by decide : (1 : WithBot ℕ) < 2)

/-- `A[x]/(x³ + h₁ x² + h₂ x + h₃)` with the coefficient of `x²`. -/
theorem perfectForm_adjoinRoot_cubic (h₁ h₂ h₃ : A)
    (hf : (X ^ 3 + C h₁ * X ^ 2 + C h₂ * X + C h₃).Monic) :
    PerfectForm (AdjoinRoot.of (X ^ 3 + C h₁ * X ^ 2 + C h₂ * X + C h₃)) (rootCoeff hf 2) := by
  rcases subsingleton_or_nontrivial A with _ | _
  · exact perfectForm_of_subsingleton _ _
  have hd : (X ^ 3 + C h₁ * X ^ 2 + C h₂ * X + C h₃ : A[X]).natDegree = 3 := by compute_degree!
  have hd' : (X ^ 3 + C h₁ * X ^ 2 + C h₂ * X + C h₃ : A[X]).degree = 3 := by compute_degree!
  have h1 : (X ^ 3 + C h₁ * X ^ 2 + C h₂ * X + C h₃ : A[X]) ≠ 1 := fun h => by simp [h] at hd
  refine perfectForm_cubic (h₁ := h₁) (h₂ := h₂) (h₃ := h₃) _ (AdjoinRoot.root _) ?_
    (rootCoeff hf 0) (rootCoeff hf 1) _ (fun b => ?_) fun a₀ a₁ a₂ => ?_
  · have := AdjoinRoot.mk_self (f := X ^ 3 + C h₁ * X ^ 2 + C h₂ * X + C h₃)
    simpa only [map_add, map_mul, map_pow, AdjoinRoot.mk_C, AdjoinRoot.mk_X] using this
  · conv_lhs => rw [eq_sum_rootCoeff hf h1 b, hd, Finset.sum_range_succ, Finset.sum_range_succ,
      Finset.sum_range_one]
    simp only [pow_zero, mul_one, pow_one]
  · rw [← AdjoinRoot.mk_C, ← AdjoinRoot.mk_C, ← AdjoinRoot.mk_C, ← AdjoinRoot.mk_X, ← map_mul,
      ← map_pow, ← map_mul, ← map_add, ← map_add, rootCoeff_mk_of_lt]
    · simp
    · rw [hd']
      exact lt_of_le_of_lt (by compute_degree) (by decide : (2 : WithBot ℕ) < 3)

/-- Elements of `A[x]/(x² + s x + p)` are `a₀ + a₁ x`. -/
theorem exists_adjoinRoot_quadratic (s p : A) (b : AdjoinRoot (X ^ 2 + C s * X + C p)) :
    ∃ a₀ a₁, b = AdjoinRoot.of _ a₀ + AdjoinRoot.of _ a₁ * AdjoinRoot.root _ := by
  have hf : (X ^ 2 + C s * X + C p).Monic := by monicity!
  rcases subsingleton_or_nontrivial A with _ | _
  · have : Subsingleton (AdjoinRoot (X ^ 2 + C s * X + C p)) :=
      (AdjoinRoot.mk_surjective).subsingleton
    exact ⟨0, 0, Subsingleton.elim _ _⟩
  have hd : (X ^ 2 + C s * X + C p : A[X]).natDegree = 2 := by compute_degree!
  refine ⟨rootCoeff hf 0 b, rootCoeff hf 1 b, ?_⟩
  conv_lhs => rw [eq_sum_rootCoeff hf (fun h => by simp [h] at hd) b, hd, Finset.sum_range_succ,
    Finset.sum_range_one]
  simp only [pow_zero, mul_one, pow_one]

/-- Elements of `A[x]/(x³ + h₁ x² + h₂ x + h₃)` are `a₀ + a₁ x + a₂ x²`. -/
theorem exists_adjoinRoot_cubic (h₁ h₂ h₃ : A)
    (b : AdjoinRoot (X ^ 3 + C h₁ * X ^ 2 + C h₂ * X + C h₃)) :
    ∃ a₀ a₁ a₂, b = AdjoinRoot.of _ a₀ + AdjoinRoot.of _ a₁ * AdjoinRoot.root _ +
      AdjoinRoot.of _ a₂ * AdjoinRoot.root _ ^ 2 := by
  have hf : (X ^ 3 + C h₁ * X ^ 2 + C h₂ * X + C h₃).Monic := by monicity!
  rcases subsingleton_or_nontrivial A with _ | _
  · have : Subsingleton (AdjoinRoot (X ^ 3 + C h₁ * X ^ 2 + C h₂ * X + C h₃)) :=
      (AdjoinRoot.mk_surjective).subsingleton
    exact ⟨0, 0, 0, Subsingleton.elim _ _⟩
  have hd : (X ^ 3 + C h₁ * X ^ 2 + C h₂ * X + C h₃ : A[X]).natDegree = 3 := by compute_degree!
  refine ⟨rootCoeff hf 0 b, rootCoeff hf 1 b, rootCoeff hf 2 b, ?_⟩
  conv_lhs => rw [eq_sum_rootCoeff hf (fun h => by simp [h] at hd) b, hd, Finset.sum_range_succ,
    Finset.sum_range_succ, Finset.sum_range_one]
  simp only [pow_zero, mul_one, pow_one]

theorem rootCoeff_quadratic (s p : A) (hf : (X ^ 2 + C s * X + C p).Monic) (a₀ a₁ : A) :
    rootCoeff hf 1 (AdjoinRoot.of _ a₀ + AdjoinRoot.of _ a₁ * AdjoinRoot.root _) = a₁ := by
  rcases subsingleton_or_nontrivial A with _ | _
  · exact Subsingleton.elim _ _
  have hd' : (X ^ 2 + C s * X + C p : A[X]).degree = 2 := by compute_degree!
  rw [← AdjoinRoot.mk_C, ← AdjoinRoot.mk_C, ← AdjoinRoot.mk_X, ← map_mul, ← map_add,
    rootCoeff_mk_of_lt]
  · simp [coeff_C]
  · rw [hd']
    exact lt_of_le_of_lt (by compute_degree) (by decide : (1 : WithBot ℕ) < 2)

theorem rootCoeff_cubic (h₁ h₂ h₃ : A) (hf : (X ^ 3 + C h₁ * X ^ 2 + C h₂ * X + C h₃).Monic)
    (a₀ a₁ a₂ : A) : rootCoeff hf 2 (AdjoinRoot.of _ a₀ + AdjoinRoot.of _ a₁ * AdjoinRoot.root _ +
      AdjoinRoot.of _ a₂ * AdjoinRoot.root _ ^ 2) = a₂ := by
  rcases subsingleton_or_nontrivial A with _ | _
  · exact Subsingleton.elim _ _
  have hd' : (X ^ 3 + C h₁ * X ^ 2 + C h₂ * X + C h₃ : A[X]).degree = 3 := by compute_degree!
  rw [← AdjoinRoot.mk_C, ← AdjoinRoot.mk_C, ← AdjoinRoot.mk_C, ← AdjoinRoot.mk_X, ← map_mul,
    ← map_pow, ← map_mul, ← map_add, ← map_add, rootCoeff_mk_of_lt]
  · simp
  · rw [hd']
    exact lt_of_le_of_lt (by compute_degree) (by decide : (2 : WithBot ℕ) < 3)

/-- A polynomial of degree less than that of the monic `f` is determined by its class. -/
theorem eq_zero_of_mk_eq_zero (hf : f.Monic) {p : A[X]} (hp : p.degree < f.degree)
    (h : AdjoinRoot.mk f p = 0) : p = 0 := by
  ext i
  rw [← rootCoeff_mk_of_lt hf i hp, h, map_zero, coeff_zero]

/-- The coefficients of `a₀ + a₁ x` in `A[x]/(x² + s x + p)` are unique. -/
theorem adjoinRoot_quadratic_eq_zero (s p : A) {a₀ a₁ : A}
    (h : AdjoinRoot.of (X ^ 2 + C s * X + C p) a₀ +
      AdjoinRoot.of _ a₁ * AdjoinRoot.root _ = 0) : a₀ = 0 ∧ a₁ = 0 := by
  rcases subsingleton_or_nontrivial A with _ | _
  · exact ⟨Subsingleton.elim _ _, Subsingleton.elim _ _⟩
  have hf : (X ^ 2 + C s * X + C p).Monic := by monicity!
  have hd' : (X ^ 2 + C s * X + C p : A[X]).degree = 2 := by compute_degree!
  rw [← AdjoinRoot.mk_C, ← AdjoinRoot.mk_C, ← AdjoinRoot.mk_X, ← map_mul, ← map_add] at h
  have e := eq_zero_of_mk_eq_zero hf (by
    rw [hd']
    exact lt_of_le_of_lt (by compute_degree) (by decide : (1 : WithBot ℕ) < 2)) h
  exact ⟨by simpa using congrArg (coeff · 0) e, by simpa [coeff_C] using congrArg (coeff · 1) e⟩

/-- The coefficients of `a₀ + a₁ x + a₂ x²` in `A[x]/(x³ + h₁ x² + h₂ x + h₃)` are unique. -/
theorem adjoinRoot_cubic_eq_zero (h₁ h₂ h₃ : A) {a₀ a₁ a₂ : A}
    (h : AdjoinRoot.of (X ^ 3 + C h₁ * X ^ 2 + C h₂ * X + C h₃) a₀ +
      AdjoinRoot.of _ a₁ * AdjoinRoot.root _ + AdjoinRoot.of _ a₂ * AdjoinRoot.root _ ^ 2 = 0) :
    a₀ = 0 ∧ a₁ = 0 ∧ a₂ = 0 := by
  rcases subsingleton_or_nontrivial A with _ | _
  · exact ⟨Subsingleton.elim _ _, Subsingleton.elim _ _, Subsingleton.elim _ _⟩
  have hf : (X ^ 3 + C h₁ * X ^ 2 + C h₂ * X + C h₃).Monic := by monicity!
  have hd' : (X ^ 3 + C h₁ * X ^ 2 + C h₂ * X + C h₃ : A[X]).degree = 3 := by compute_degree!
  rw [← AdjoinRoot.mk_C, ← AdjoinRoot.mk_C, ← AdjoinRoot.mk_C, ← AdjoinRoot.mk_X, ← map_mul,
    ← map_pow, ← map_mul, ← map_add, ← map_add] at h
  have e := eq_zero_of_mk_eq_zero hf (by
    rw [hd']
    exact lt_of_le_of_lt (by compute_degree) (by decide : (2 : WithBot ℕ) < 3)) h
  exact ⟨by simpa using congrArg (coeff · 0) e,
    by simpa [coeff_C, coeff_X] using congrArg (coeff · 1) e,
    by simpa [coeff_C, coeff_X] using congrArg (coeff · 2) e⟩

end AdjoinRoot

end QOU
