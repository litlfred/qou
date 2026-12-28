import MathlibExt.StandardForm

/-!
# Values of the standard form on anticommuting elements

* `StandardForm.IsSpinFamily`: a family of anticommuting self-adjoint elements with square `1`.
* `StandardForm.IsSpinFamily.double`: a family with `n` members in `A` gives one with `n + 1` members in
  a ring that contains `A × A` and an element that exchanges the two factors.
* `StandardForm.IsSpinFamily.standardForm_cons`: with `2 m` members, the standard form of degree
  `2 m + 1` takes the value `(-1)^m (2m+1)! ω` on self-adjoint elements, if `star ω = (-1)^m ω`.
-/

open Equiv

namespace StandardForm

/-- A family of anticommuting self-adjoint elements with square `1`. -/
structure IsSpinFamily {ι A : Type*} [Ring A] [StarRing A] (v : ι → A) : Prop where
  star_eq (i : ι) : star (v i) = v i
  mul_self (i : ι) : v i * v i = 1
  anticommute (i j : ι) : i ≠ j → v i * v j = -(v j * v i)

namespace IsSpinFamily

variable {A : Type*} [Ring A] [StarRing A] {n : ℕ}

theorem comp {ι κ : Type*} {v : ι → A} (h : IsSpinFamily v) {f : κ → ι}
    (hf : Function.Injective f) : IsSpinFamily (v ∘ f) :=
  ⟨fun _ => h.1 _, fun _ => h.2 _, fun _ _ hij => h.3 _ _ (hf.ne hij)⟩

omit [StarRing A] in
theorem prod_mul (v : Fin n → A) (x : A) (h : ∀ i, v i * x = -(x * v i)) :
    (List.ofFn v).prod * x = (-1 : ℤˣ) ^ n • (x * (List.ofFn v).prod) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.ofFn_succ, List.prod_cons, mul_assoc, ih _ fun i => h _, mul_smul_comm, ← mul_assoc,
      h, pow_succ, mul_smul]
    simp [mul_assoc]

/-- The product of the family is self-adjoint up to a sign. -/
theorem star_prod : ∀ {n : ℕ} {v : Fin n → A} (_ : IsSpinFamily v),
    star (List.ofFn v).prod = Perm.sign (Fin.revPerm : Perm (Fin n)) • (List.ofFn v).prod
  | 0, _, _ => by simp [Subsingleton.elim (Fin.revPerm : Perm (Fin 0)) 1]
  | n + 1, v, h => by
    rw [List.ofFn_succ, List.prod_cons, star_mul,
      (show star (List.ofFn fun i => v (Fin.succ i)).prod = _ from
        star_prod (h.comp (Fin.succ_injective n))), h.1,
      smul_mul_assoc, prod_mul _ _ fun i => h.3 _ _ (Fin.succ_ne_zero i), smul_smul,
      sign_revPerm_succ, mul_comm]

/-- The square of the product of the family. -/
theorem prod_mul_prod : ∀ {n : ℕ} {v : Fin n → A} (_ : IsSpinFamily v),
    (List.ofFn v).prod * (List.ofFn v).prod =
      Perm.sign (Fin.revPerm : Perm (Fin n)) • (1 : A)
  | 0, _, _ => by simp [Subsingleton.elim (Fin.revPerm : Perm (Fin 0)) 1]
  | n + 1, v, h => by
    have h₁ := prod_mul_prod (h.comp (Fin.succ_injective n))
    rw [List.ofFn_succ, List.prod_cons, mul_assoc, ← mul_assoc _ (v 0),
      prod_mul _ _ fun i => h.3 _ _ (Fin.succ_ne_zero i), smul_mul_assoc, mul_smul_comm, mul_assoc,
      ← mul_assoc (v 0), h.2, one_mul, sign_revPerm_succ, mul_smul]
    exact congrArg _ h₁

/-- The product of an even number of elements of the family anticommutes with each of them. -/
theorem prod_mul_self {v : Fin n → A} (h : IsSpinFamily v) (hn : Even n) (i : Fin n) :
    (List.ofFn v).prod * v i = -(v i * (List.ofFn v).prod) := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Fin.pos i).ne'
  have h₁ := mul_prod_succAbove v h.3 i
  have h₂ := prod_mul (v ∘ i.succAbove) (v i) fun j => h.3 _ _ (Fin.succAbove_ne i j)
  have hn' : (-1 : ℤˣ) ^ n = -1 := Odd.neg_one_pow (by
    rcases Nat.even_or_odd n with h | h
    · exact absurd hn (Nat.not_even_iff_odd.2 h.add_one)
    · exact h)
  rw [hn', h₁] at h₂
  have h₃ : (List.ofFn v).prod = (-1 : ℤˣ) ^ (i : ℕ) • (v i * (List.ofFn (v ∘ i.succAbove)).prod) := by
    rw [h₁, smul_smul, Int.units_mul_self, one_smul]
  calc (List.ofFn v).prod * v i
      = (-1 : ℤˣ) ^ (i : ℕ) • (v i * ((List.ofFn (v ∘ i.succAbove)).prod * v i)) := by
        rw [h₃, smul_mul_assoc, mul_assoc]
    _ = -(v i * (List.ofFn v).prod) := by
        rw [h₂, mul_smul_comm, mul_smul_comm, smul_comm ((-1 : ℤˣ) ^ (i : ℕ)) (-1 : ℤˣ), smul_smul ((-1 : ℤˣ) ^ (i : ℕ)),
          Int.units_mul_self, one_smul]
        simp

variable (k : Type*) [CommRing k] [StarRing k] [Algebra k A] [StarModule k A]

/-- **The standard form on an odd number of self-adjoint elements** takes the value
`(-1)^m (2m+1)! ω` for each `ω` with `star ω = (-1)^m ω`. -/
theorem standardForm_cons {m : ℕ} {v : Fin (2 * m) → A} (h : IsSpinFamily v) {ω : k}
    (hω : star ω = (-1 : ℤˣ) ^ m • ω) :
    ∃ w : Fin (2 * m + 1) → A, (∀ i, star (w i) = w i) ∧
      standardForm k A (2 * m + 1) w = ((2 * m + 1).factorial : ℕ) • (-1 : ℤˣ) ^ m • ω • (1 : A) := by
  let P := (List.ofFn v).prod
  have h₁ (i : Fin (2 * m)) : P * v i = -(v i * P) := h.prod_mul_self (even_two_mul m) i
  have h₂ : star P = (-1 : ℤˣ) ^ m • P := h.star_prod.trans (by rw [sign_revPerm_even])
  have h₃ : P * P = (-1 : ℤˣ) ^ m • (1 : A) := h.prod_mul_prod.trans (by rw [sign_revPerm_even])
  let w : Fin (2 * m + 1) → A := Fin.cons (ω • P) v
  have hw : ∀ i, star (w i) = w i := by
    refine Fin.cases ?_ h.1
    change star (ω • P) = ω • P
    rw [star_smul, hω, h₂, smul_comm, smul_assoc, smul_smul, Int.units_mul_self, one_smul]
  refine ⟨w, hw, ?_⟩
  rw [standardForm_of_anticommute]
  · congr 1
    rw [List.ofFn_succ, List.prod_cons]
    change (ω • P) * P = _
    rw [smul_mul_assoc, h₃, smul_comm]
  · refine Fin.cases (Fin.cases (fun h => (h rfl).elim) fun j _ => ?_)
      fun i => Fin.cases (fun _ => ?_) fun j hij => h.3 i j fun e => hij (congrArg _ e)
    · change (ω • P) * v j = -(v j * (ω • P))
      rw [smul_mul_assoc, h₁, mul_smul_comm, smul_neg]
    · change v i * (ω • P) = -((ω • P) * v i)
      rw [smul_mul_assoc, h₁, mul_smul_comm, smul_neg, neg_neg]

end IsSpinFamily

/-- **Doubling a family.** Let `β` embed `A × A` in `B` and let `s` be a self-adjoint element with square
`1` that exchanges the two factors. A family `v` in `A` with `n` members gives the family
`β(1, -1), β(vᵢ, vᵢ) s` in `B` with `n + 1` members. -/
theorem IsSpinFamily.double {A B : Type*} [Ring A] [StarRing A] [Ring B] [StarRing B] {n : ℕ}
    {v : Fin n → A} (h : IsSpinFamily v) (β : A × A →+* B) (hβ : ∀ x, star (β x) = β (star x)) {s : B}
    (hs : star s = s) (hs₂ : s * s = 1) (hsβ : ∀ a b, s * β (a, b) = β (b, a) * s) :
    IsSpinFamily (Fin.cons (β (1, -1)) fun i => β (v i, v i) * s : Fin (n + 1) → B) := by
  have h₁ (a b c d : A) : β (a, b) * s * (β (c, d) * s) = β (a * d, b * c) := by
    rw [mul_assoc, ← mul_assoc s, hsβ, mul_assoc (β (d, c)), hs₂, mul_one, ← map_mul]
    rfl
  have h₂ (i : Fin n) : β (1, -1) * (β (v i, v i) * s) = -(β (v i, v i) * s * β (1, -1)) := by
    rw [mul_assoc (β (v i, v i)), hsβ, ← mul_assoc, ← mul_assoc, ← map_mul, ← map_mul, ← neg_mul,
      ← map_neg]
    simp
  refine ⟨Fin.cases ?_ fun i => ?_, Fin.cases ?_ fun i => ?_, Fin.cases (Fin.cases ?_ fun j => ?_)
    fun i => Fin.cases ?_ fun j => ?_⟩
  · refine (hβ _).trans (congrArg β (Prod.ext (star_one _) ?_))
    exact (star_neg _).trans (congrArg _ (star_one _))
  · change star (β (v i, v i) * s) = β (v i, v i) * s
    rw [star_mul, hs, hβ, ← hsβ]
    exact congrArg (s * β ·) (Prod.ext (h.1 i) (h.1 i))
  · refine (map_mul β _ _).symm.trans ((congrArg β ?_).trans (map_one β))
    exact Prod.ext (one_mul 1) ((neg_mul_neg _ _).trans (one_mul 1))
  · refine (h₁ _ _ _ _).trans ((congrArg β ?_).trans (map_one β))
    exact Prod.ext (h.2 i) (h.2 i)
  · exact fun h => (h rfl).elim
  · exact fun _ => h₂ j
  · exact fun _ => (neg_eq_iff_eq_neg.2 (h₂ i)).symm
  · intro hij
    refine (h₁ _ _ _ _).trans (Eq.trans ?_ (congrArg Neg.neg (h₁ _ _ _ _)).symm)
    have := h.3 i j fun e => hij (congrArg _ e)
    rw [← map_neg]
    exact congrArg β (Prod.ext this this)

end StandardForm
