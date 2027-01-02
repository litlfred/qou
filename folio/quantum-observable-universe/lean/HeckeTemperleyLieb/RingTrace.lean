import HeckeTemperleyLieb.BorromeanVanishing

/-!
# Closing the strands inside a ring

`closure_habR`: over any commutative ring with a unit `A`, `a = A²`,
`closure (R_n (ring 2n)) = [2n+1] ∏_{i<n} (s_{2n} + a^{2i+1} + a^{-(2i+1)})`, with `R_n` Habiro's polynomial.

**Why.** Let `r` be the ring around `W` and `M` the double crossing of `W` with one more strand. Both the ring around
`W ⊗ 1` and `M²` are combinations of `1` and `M` with coefficients in `K[r]` (`ring_succ`, `dbl_sq`). So a polynomial `p`
of the ring around `W ⊗ 1` is `α(r) + β(r) M`, and closing the last strand gives the polynomial `D p = δ α + X β` of `r`.
At `r = s_k` the two roots of the equation of `M` belong to the eigenvalues `s_{k+1}` and `s_{k-1}` of the larger ring, so the
weights `w_k(p) = (-1)^k [k+1] p(s_k)` satisfy `w_k(D p) = w_{k+1}(p) + w_{k-1}(p)`. Closing all `N` strands then gives
`w_N(p)` whenever `w_k(p) = 0` for `k < N` of the parity of `N`. No quantum integer is inverted.

-- Ref: [habiro2000] §5.
-/

open CategoryTheory MonoidalCategory Polynomial

namespace QOU.HeckeTemperleyLieb.RingAround

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] {I : C}
variable {K : Type*} [CommRing K] [Preadditive C] [Linear K C] [MonoidalPreadditive C] [MonoidalLinear K C]

/-- **The quadratic equation of the double crossing.** The cup is transparent, so going around its two legs is trivial;
smoothing the one crossing that remains gives the equation. -/
theorem mono_sq {η : 𝟙_ C ⟶ I ⊗ I} {ε : I ⊗ I ⟶ 𝟙_ C} {A B c : K}
    (h2 : η ▷ I ⊗≫ I ◁ ε = (λ_ I).hom ≫ (ρ_ I).inv)
    (hσ : (β_ I I).hom = A • 𝟙 _ + B • (ε ≫ η)) (hc : η ≫ (β_ I I).hom = c • η) (W : C) :
    A • (mono W I ≫ mono W I) + B • (ringAt η ε W ▷ I ≫ mono W I) = c • 𝟙 (W ⊗ I) := by
  have h1 : 𝟙 W ⊗≫ W ◁ η ⊗≫ mono W I ▷ I ⊗≫ W ◁ (β_ I I).hom ⊗≫ mono W I ▷ I ⊗≫ 𝟙 ((W ⊗ I) ⊗ I) =
      𝟙 W ⊗≫ W ◁ (η ≫ (β_ I I).hom) ⊗≫ 𝟙 ((W ⊗ I) ⊗ I) := by
    have n : W ◁ η ≫ mono W (I ⊗ I) = W ◁ η := by
      unfold mono
      rw [BraidedCategory.braiding_naturality_right_assoc, BraidedCategory.braiding_naturality_left]
      simp
    calc _ = 𝟙 W ⊗≫ (W ◁ η ≫ (𝟙 (W ⊗ (I ⊗ I)) ⊗≫ mono W I ▷ I ⊗≫ W ◁ (β_ I I).hom ⊗≫ mono W I ▷ I ⊗≫ W ◁ (β_ I I).inv ⊗≫ 𝟙 (W ⊗ (I ⊗ I)))) ⊗≫
          W ◁ (β_ I I).hom ⊗≫ 𝟙 ((W ⊗ I) ⊗ I) := by
            have e : mono W I ▷ I ⊗≫ 𝟙 ((W ⊗ I) ⊗ I) = mono W I ▷ I ⊗≫ W ◁ ((β_ I I).inv ≫ (β_ I I).hom) ⊗≫ 𝟙 ((W ⊗ I) ⊗ I) := by
              rw [Iso.inv_hom_id]; monoidal
            rw [e]; monoidal
      _ = _ := by rw [← mono_tensor_right, n]; monoidal
  have bend : ∀ f : W ⊗ I ⟶ W ⊗ I, 𝟙 (W ⊗ I) ⊗≫ (𝟙 W ⊗≫ W ◁ η ⊗≫ f ▷ I ⊗≫ 𝟙 ((W ⊗ I) ⊗ I)) ▷ I ⊗≫ (W ⊗ I) ◁ ε ⊗≫ 𝟙 (W ⊗ I) = f := by
    intro f
    calc _ = 𝟙 (W ⊗ I) ⊗≫ W ◁ η ▷ I ⊗≫ (f ▷ (I ⊗ I) ≫ (W ⊗ I) ◁ ε) ⊗≫ 𝟙 (W ⊗ I) := by monoidal
      _ = 𝟙 (W ⊗ I) ⊗≫ W ◁ (η ▷ I ⊗≫ I ◁ ε) ⊗≫ f := by rw [← whisker_exchange]; monoidal
      _ = _ := by rw [h2]; monoidal
  have t1 : 𝟙 W ⊗≫ W ◁ η ⊗≫ mono W I ▷ I ⊗≫ W ◁ 𝟙 (I ⊗ I) ⊗≫ mono W I ▷ I ⊗≫ 𝟙 ((W ⊗ I) ⊗ I) =
      𝟙 W ⊗≫ W ◁ η ⊗≫ (mono W I ≫ mono W I) ▷ I ⊗≫ 𝟙 ((W ⊗ I) ⊗ I) := by monoidal
  have t2 : 𝟙 W ⊗≫ W ◁ η ⊗≫ mono W I ▷ I ⊗≫ W ◁ (ε ≫ η) ⊗≫ mono W I ▷ I ⊗≫ 𝟙 ((W ⊗ I) ⊗ I) =
      𝟙 W ⊗≫ W ◁ η ⊗≫ (ringAt η ε W ▷ I ≫ mono W I) ▷ I ⊗≫ 𝟙 ((W ⊗ I) ⊗ I) := by
    calc _ = 𝟙 W ⊗≫ (ringAt η ε W ▷ 𝟙_ C ≫ W ◁ η) ⊗≫ mono W I ▷ I ⊗≫ 𝟙 ((W ⊗ I) ⊗ I) := by unfold ringAt; monoidal
      _ = _ := by rw [← whisker_exchange]; monoidal
  have t3 : 𝟙 W ⊗≫ W ◁ η ⊗≫ 𝟙 ((W ⊗ I) ⊗ I) = 𝟙 W ⊗≫ W ◁ η ⊗≫ 𝟙 (W ⊗ I) ▷ I ⊗≫ 𝟙 ((W ⊗ I) ⊗ I) := by monoidal
  rw [hc, hσ] at h1
  have h3 := congrArg (fun f => 𝟙 (W ⊗ I) ⊗≫ f ▷ I ⊗≫ (W ⊗ I) ◁ ε ⊗≫ 𝟙 (W ⊗ I)) h1
  have b1 := bend (mono W I ≫ mono W I)
  have b2 := bend (ringAt η ε W ▷ I ≫ mono W I)
  have b3 := bend (𝟙 (W ⊗ I))
  rw [← t1] at b1; rw [← t2] at b2; rw [← t3] at b3
  simp only [monoidalComp, MonoidalPreadditive.whiskerLeft_add, MonoidalPreadditive.add_whiskerRight,
    MonoidalLinear.whiskerLeft_smul, MonoidalLinear.smul_whiskerRight, Preadditive.add_comp, Preadditive.comp_add,
    Linear.smul_comp, Linear.comp_smul] at b1 b2 b3 h3
  rw [b1, b2, b3] at h3
  exact h3

omit [BraidedCategory C] in
/-- Closing a strand on its own is a loop. -/
theorem ptr_one {η : 𝟙_ C ⟶ I ⊗ I} {ε : I ⊗ I ⟶ 𝟙_ C} {d : K} (h : η ≫ ε = d • 𝟙 _) (W : C) :
    ptr η ε (𝟙 (W ⊗ I)) = d • 𝟙 W := by
  have : ptr η ε (𝟙 (W ⊗ I)) = 𝟙 _ ⊗≫ W ◁ (η ≫ ε) ⊗≫ 𝟙 _ := by unfold ptr; monoidal
  rw [this, h]
  simp only [monoidalComp, MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul]
  congr 1; monoidal

end QOU.HeckeTemperleyLieb.RingAround

namespace QOU.HeckeTemperleyLieb.TLRect

open RTL RTL.Assoc RingAround

universe u

variable {K : Type u} [CommRing K] {δ : K} (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2))

/-- `M² + A⁻² r M + A⁻⁴ = 0`. -/
theorem dbl_sq (n : ℕ) : dbl A hδ n ≫ dbl A hδ n =
    -(((A⁻¹ : Kˣ) : K) ^ 2 • ((ring A hδ n ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) ≫ dbl A hδ n)) -
      ((A⁻¹ : Kˣ) : K) ^ 4 • 𝟙 (obj δ (n + 1)) := by
  letI := kaufBraided A hδ
  have hab : (A : K) * ((A⁻¹ : Kˣ) : K) = 1 := A.mul_inv
  have hσ : (β_ (obj δ 1) (obj δ 1)).hom = (A : K) • 𝟙 (obj δ 1 ⊗ obj δ 1) + ((A⁻¹ : Kˣ) : K) • (capU ≫ cupU) :=
    (kaufBraided_one_one A hδ).trans (kauf_eq A)
  have hl : (cupU ≫ capU : 𝟙_ (TLCat K δ) ⟶ 𝟙_ (TLCat K δ)) = δ • 𝟙 (𝟙_ (TLCat K δ)) := cupH_capH 0
  have hc : (cupU ≫ (β_ (obj δ 1) (obj δ 1)).hom : 𝟙_ (TLCat K δ) ⟶ _) = (-((A⁻¹ : Kˣ) : K) ^ 3) • cupU := by
    rw [hσ, Preadditive.comp_add, Linear.comp_smul, Linear.comp_smul, Category.comp_id, ← Category.assoc, hl,
      Linear.smul_comp, Category.id_comp, smul_smul, ← add_smul]
    congr 1; rw [hδ]; linear_combination (-(A : K)) * hab
  have h := mono_sq (K := K) zag hσ hc (obj δ n)
  have h' := congrArg (((A⁻¹ : Kˣ) : K) • ·) h
  simp only [smul_add, smul_smul] at h'
  rw [mul_comm, hab, one_smul] at h'
  have h2 := eq_sub_of_add_eq h'
  refine h2.trans ?_
  have e1 : ((A⁻¹ : Kˣ) : K) * -((A⁻¹ : Kˣ) : K) ^ 3 = -((A⁻¹ : Kˣ) : K) ^ 4 := by ring
  have e2 : ((A⁻¹ : Kˣ) : K) * ((A⁻¹ : Kˣ) : K) = ((A⁻¹ : Kˣ) : K) ^ 2 := by ring
  rw [e1, e2, neg_smul, sub_eq_add_neg, sub_eq_add_neg, add_comm]; rfl

/-- `s_{k-1}`, also for `k = 0`. -/
def sPred (k : ℕ) : K := -((A : K) ^ (2 * k) + ((A⁻¹ : Kˣ) : K) ^ (2 * k))

theorem closeLast_add (n : ℕ) (f g : obj δ (n + 1) ⟶ obj δ (n + 1)) : closeLast n (f + g) = closeLast n f + closeLast n g := by
  rw [closeLast_eq, closeLast_eq, closeLast_eq]; unfold ptr
  simp only [monoidalComp, MonoidalPreadditive.add_whiskerRight, Preadditive.add_comp, Preadditive.comp_add]

theorem closeLast_one (n : ℕ) : closeLast n (𝟙 (obj δ (n + 1))) = δ • 𝟙 (obj δ n) := by
  have hl : (cupU ≫ capU : 𝟙_ (TLCat K δ) ⟶ 𝟙_ (TLCat K δ)) = δ • 𝟙 (𝟙_ (TLCat K δ)) := cupH_capH 0
  rw [closeLast_eq]
  exact ptr_one hl (obj δ n)

theorem closeLast_dbl (n : ℕ) : closeLast n (dbl A hδ n) = ring A hδ n := by
  rw [closeLast_eq]; rfl

theorem closeLast_left (n : ℕ) (f : obj δ n ⟶ obj δ n) (g : obj δ (n + 1) ⟶ obj δ (n + 1)) :
    closeLast n ((f ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) ≫ g) = f ≫ closeLast n g := by
  rw [closeLast_eq, closeLast_eq]; exact ptr_comp_left _ _ f g

/-- A polynomial in the ring, as a morphism. -/
noncomputable abbrev pr (n : ℕ) (p : K[X]) : obj δ n ⟶ obj δ n := (aeval (ringE A hδ n) p : End (obj δ n)).asHom

theorem pr_mul_X (n : ℕ) (p : K[X]) : pr A hδ n (p * X) = pr A hδ n p ≫ ring A hδ n := by
  unfold pr
  rw [map_mul, aeval_X, End.mul_def]
  exact aeval_natural A hδ p (ring A hδ n)

theorem pr_smul (n : ℕ) (c : K) (p : K[X]) : pr A hδ n (c • p) = c • pr A hδ n p :=
  congrArg End.asHom (map_smul (aeval (ringE A hδ n)) c p)
theorem pr_add (n : ℕ) (p q : K[X]) : pr A hδ n (p + q) = pr A hδ n p + pr A hδ n q :=
  congrArg End.asHom (map_add (aeval (ringE A hδ n)) p q)
theorem pr_C (n : ℕ) (c : K) : pr A hδ n (C c) = c • 𝟙 _ := by
  unfold pr; rw [aeval_C, Algebra.algebraMap_eq_smul_one]; rfl

/-- **A polynomial in the larger ring is `α(r) + β(r) M`**, and at `r = s_k` the two roots of the equation of `M` give the
values at `s_{k+1}` and `s_{k-1}`. -/
theorem exists_pair (p : K[X]) : ∃ α β : K[X],
    (∀ n, pr A hδ (n + 1) p = (pr A hδ n α ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) +
      (pr A hδ n β ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) ≫ dbl A hδ n) ∧
    ∀ k, α.eval (sVal A k) + β.eval (sVal A k) * (A : K) ^ (2 * k) = p.eval (sVal A (k + 1)) ∧
      α.eval (sVal A k) + β.eval (sVal A k) * ((A⁻¹ : Kˣ) : K) ^ (2 * k + 4) = p.eval (sPred A k) := by
  have hab : (A : K) * ((A⁻¹ : Kˣ) : K) = 1 := A.mul_inv
  have hc : ∀ c : K, ∃ α β : K[X],
      (∀ n, pr A hδ (n + 1) (C c) = (pr A hδ n α ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) +
        (pr A hδ n β ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) ≫ dbl A hδ n) ∧
      ∀ k, α.eval (sVal A k) + β.eval (sVal A k) * (A : K) ^ (2 * k) = (C c).eval (sVal A (k + 1)) ∧
        α.eval (sVal A k) + β.eval (sVal A k) * ((A⁻¹ : Kˣ) : K) ^ (2 * k + 4) = (C c).eval (sPred A k) := by
    intro c
    refine ⟨C c, 0, fun n => ?_, fun k => by simp⟩
    have h0 : pr A hδ n (0 : K[X]) = 0 := congrArg End.asHom (map_zero (aeval (ringE A hδ n)))
    rw [h0, pr_C, pr_C, MonoidalPreadditive.zero_whiskerRight]
    erw [Limits.zero_comp]
    rw [add_zero, MonoidalLinear.smul_whiskerRight, MonoidalCategory.id_whiskerRight]; rfl
  induction p using Polynomial.induction_on with
  | C c => exact hc c
  | add p q hp hq =>
    obtain ⟨α, β, h1, h2⟩ := hp
    obtain ⟨α', β', h1', h2'⟩ := hq
    refine ⟨α + α', β + β', fun n => ?_, fun k => ?_⟩
    · rw [pr_add, pr_add, pr_add, h1, h1', MonoidalPreadditive.add_whiskerRight, MonoidalPreadditive.add_whiskerRight]
      erw [Preadditive.add_comp]; abel
    · simp only [eval_add]
      exact ⟨by linear_combination (h2 k).1 + (h2' k).1, by linear_combination (h2 k).2 + (h2' k).2⟩
  | monomial m c ih =>
    obtain ⟨α, β, h1, h2⟩ := ih
    rw [pow_succ, ← mul_assoc]
    generalize C c * X ^ m = p at h1 h2 ⊢
    refine ⟨((A⁻¹ : Kˣ) : K) ^ 2 • (α * X) + (-((1 - (A : K) ^ 4) * ((A⁻¹ : Kˣ) : K) ^ 4)) • β,
      (1 - (A : K) ^ 4) • α + (((A⁻¹ : Kˣ) : K) ^ 2 - (1 - (A : K) ^ 4) * ((A⁻¹ : Kˣ) : K) ^ 2) • (β * X), fun n => ?_, fun k => ?_⟩
    · have hM : (ring A hδ n ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) ≫ dbl A hδ n =
          dbl A hδ n ≫ (ring A hδ n ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) :=
        letI := kaufBraided A hδ
        mono_natural (ring A hδ n) (obj δ 1)
      have hw : ∀ f g : obj δ n ⟶ obj δ n, ((f ≫ g) ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) =
          (f ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) ≫ (g ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) :=
        fun f g => MonoidalCategory.comp_whiskerRight f g _
      have ha : ∀ f g : obj δ n ⟶ obj δ n, ((f + g) ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) =
          (f ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) + (g ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) :=
        fun f g => MonoidalPreadditive.add_whiskerRight f g
      have hs : ∀ (c : K) (f : obj δ n ⟶ obj δ n), ((c • f) ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) =
          c • (f ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) := fun c f => MonoidalLinear.smul_whiskerRight c f _
      rw [pr_mul_X, h1, ring_succ, pr_add, pr_add, pr_smul, pr_smul, pr_smul, pr_smul, pr_mul_X, pr_mul_X]
      simp only [ha, hs, hw]
      generalize (pr A hδ n α ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) = a
      generalize (pr A hδ n β ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) = b
      have hq := dbl_sq A hδ n
      generalize (ring A hδ n ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) = r at hM hq ⊢
      generalize dbl A hδ n = M at hM hq ⊢
      have hb : (b ≫ 𝟙 (obj δ (n + 1)) : obj δ (n + 1) ⟶ obj δ (n + 1)) = b := Category.comp_id b
      simp only [Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul, Category.assoc, hq, ← hM,
        Preadditive.comp_sub, Preadditive.comp_neg]
      erw [hb]
      module
    · have p1 : (A : K) ^ (2 * k) * ((A⁻¹ : Kˣ) : K) ^ (2 * k) = 1 := by rw [← mul_pow, hab, one_pow]
      obtain ⟨e1, e2⟩ := h2 k
      simp only [eval_add, eval_smul, eval_mul, eval_X, smul_eq_mul, ← e1, ← e2]
      unfold sVal sPred
      rw [show 2 * (k + 1) = 2 * k + 2 by ring, show 2 * (k + 1 + 1) = 2 * k + 4 by ring]
      simp only [pow_add]
      generalize (A : K) ^ (2 * k) = P at p1 ⊢
      generalize ((A⁻¹ : Kˣ) : K) ^ (2 * k) = Q at p1 ⊢
      generalize eval _ α = a
      generalize eval _ β = b
      generalize ((A⁻¹ : Kˣ) : K) = B at hab ⊢
      have h2 : (A : K) ^ 2 * B ^ 2 = 1 := by rw [← mul_pow, hab, one_pow]
      have h4 : (A : K) ^ 4 * B ^ 4 = 1 := by rw [← mul_pow, hab, one_pow]
      constructor
      · linear_combination (-(A : K) ^ 5 * B * P ^ 2 * b - (A : K) ^ 4 * P ^ 2 * b - (A : K) ^ 3 * B ^ 3 * P * Q * b +
          (A : K) ^ 3 * B ^ 3 * b - (A : K) ^ 2 * B ^ 2 * P * Q * b + (A : K) ^ 2 * B ^ 2 * b - A * B * P * Q * b - A * B * P * a +
          A * B * b - P * Q * b - P * a + b) * hab + (B ^ 4 * b - b) * p1
      · linear_combination (-(A : K) ^ 5 * B ^ 5 * P * Q * b - (A : K) ^ 4 * B ^ 4 * P * Q * b - (A : K) ^ 3 * B ^ 7 * Q ^ 2 * b -
          (A : K) ^ 3 * B ^ 3 * P * Q * b - (A : K) ^ 3 * B ^ 3 * Q * a + (A : K) ^ 3 * B ^ 3 * b - (A : K) ^ 2 * B ^ 6 * Q ^ 2 * b -
          (A : K) ^ 2 * B ^ 2 * P * Q * b - (A : K) ^ 2 * B ^ 2 * Q * a + (A : K) ^ 2 * B ^ 2 * b - A * B ^ 5 * Q ^ 2 * b -
          A * B * P * Q * b - A * B * P * a - A * B * Q * a + A * B * b - B ^ 4 * Q ^ 2 * b - P * Q * b - P * a - Q * a + b) * hab +
          (B ^ 4 * b - b) * p1

/-! ## Closing all the strands -/

theorem aInt_succ (k : ℕ) : aInt A (k + 1) = (A : K) ^ 2 * aInt A k + ((A⁻¹ : Kˣ) : K) ^ (2 * k) := by
  unfold aInt
  rw [Finset.sum_range_succ, Finset.mul_sum, show k + 1 - 1 - k = 0 by omega, Nat.mul_zero, pow_zero, one_mul]
  congr 1
  refine Finset.sum_congr rfl fun i hi => ?_
  have hi' := Finset.mem_range.mp hi
  rw [show 2 * (k + 1 - 1 - i) = 2 + 2 * (k - 1 - i) by omega, pow_add]; ring

theorem aInt_succ' (k : ℕ) : aInt A (k + 1) = ((A⁻¹ : Kˣ) : K) ^ 2 * aInt A k + (A : K) ^ (2 * k) := by
  unfold aInt
  rw [Finset.sum_range_succ', Finset.mul_sum, Nat.mul_zero, pow_zero, mul_one, show k + 1 - 1 - 0 = k by omega]
  congr 1
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [show k + 1 - 1 - (i + 1) = k - 1 - i by omega, show 2 * (i + 1) = 2 * i + 2 by ring, pow_add]; ring

/-- The weight `w_k(p) = (-1)^k [k+1] p(s_k)`. -/
noncomputable def wt (k : ℕ) (p : K[X]) : K := (-1) ^ k * aInt A (k + 1) * p.eval (sVal A k)

include hδ in
theorem exists_step (p : K[X]) : ∃ p' : K[X], (∀ n, closeLast n (pr A hδ (n + 1) p) = pr A hδ n p') ∧
    wt A 0 p' = wt A 1 p ∧ ∀ k, wt A (k + 1) p' = wt A (k + 2) p + wt A k p := by
  have hab : (A : K) * ((A⁻¹ : Kˣ) : K) = 1 := A.mul_inv
  obtain ⟨α, β, h1, h2⟩ := exists_pair A hδ p
  have key : ∀ k, aInt A (k + 1) * (δ • α + β * X).eval (sVal A k) =
      -(aInt A (k + 2) * p.eval (sVal A (k + 1)) + aInt A k * p.eval (sPred A k)) := by
    intro k
    have p1 : (A : K) ^ (2 * k) * ((A⁻¹ : Kˣ) : K) ^ (2 * k) = 1 := by rw [← mul_pow, hab, one_pow]
    obtain ⟨e1, e2⟩ := h2 k
    have i1 := aInt_succ A k
    have i2 := aInt_succ' A k
    have i3 := aInt_succ A (k + 1)
    simp only [eval_add, eval_smul, eval_mul, eval_X, smul_eq_mul, ← e1, ← e2, hδ]
    unfold sVal
    rw [show k + 2 = k + 1 + 1 by ring, i3]
    rw [show 2 * (k + 1) = 2 * k + 2 by ring]
    simp only [pow_add]
    generalize aInt A (k + 1) = y at i1 i2 ⊢
    generalize aInt A k = x at i1 i2 ⊢
    generalize (A : K) ^ (2 * k) = P at i1 i2 ⊢
    generalize ((A⁻¹ : Kˣ) : K) ^ (2 * k) = Q at i1 i2 ⊢
    generalize eval _ α = a
    generalize eval _ β = b
    generalize ((A⁻¹ : Kˣ) : K) = B at hab i1 i2 ⊢
    linear_combination (-B ^ 2 * Q * b - B ^ 2 * a) * i1 + (-B ^ 2 * Q * b) * (i2 - i1) + (-(A : K) * B * a * x - a * x) * hab
  refine ⟨δ • α + β * X, fun n => ?_, ?_, fun k => ?_⟩
  · rw [h1, closeLast_add]
    have e : (pr A hδ n α ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) =
        (pr A hδ n α ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) ≫ 𝟙 (obj δ (n + 1)) := (Category.comp_id _).symm
    rw [e, closeLast_left, closeLast_left, closeLast_one, closeLast_dbl, pr_add, pr_smul, pr_mul_X, Linear.comp_smul,
      Category.comp_id]
  · have := key 0
    unfold wt
    rw [show aInt A 0 = 0 by simp [aInt]] at this
    linear_combination this
  · have := key (k + 1)
    unfold wt
    rw [show sPred A (k + 1) = sVal A k from rfl] at this
    rw [show k + 1 + 1 = k + 2 by ring, pow_succ, pow_add]
    linear_combination (-(-1) ^ k) * this

/-- **Closing `N` strands** gives the weight at `s_N` when the lower weights of the same parity vanish. -/
theorem closure_pr : ∀ (N : ℕ) (p : K[X]), (∀ k < N, k % 2 = N % 2 → wt A k p = 0) → closure N (pr A hδ N p) = wt A N p
  | 0, p, _ => by
    have h : pr A hδ 0 p = p.eval (sVal A 0) • 𝟙 _ := by
      have hr : ringE A hδ 0 = algebraMap K _ (sVal A 0) := by
        have h := ring_sub_mem A hδ 0
        have : low δ 0 = ⊥ := by
          rw [low, Submodule.span_eq_bot]; rintro x ⟨k, hk, -⟩; omega
        rw [this, Submodule.mem_bot, sub_eq_zero] at h
        rw [Algebra.algebraMap_eq_smul_one]; exact End.ext h
      unfold pr; rw [hr, aeval_algebraMap_apply, Algebra.algebraMap_eq_smul_one]; rfl
    rw [h, closure_smul]
    have : closure 0 (𝟙 (obj δ 0)) = 1 := by
      show (𝟙 (obj δ 0) : obj δ 0 ⟶ obj δ 0) (TLDiagram.id 0) = 1
      show (dg (TLDiagram.id 0) : obj δ 0 ⟶ obj δ 0) (TLDiagram.id 0) = 1
      simp [dg]
    rw [this]; simp [wt, aInt]
  | N + 1, p, h => by
    obtain ⟨p', h1, h2, h3⟩ := exists_step A hδ p
    show closure N (closeLast N _) = _
    rw [h1, closure_pr N p' ?_]
    · cases N with
      | zero => exact h2
      | succ N => rw [h3, h N (by omega) (by omega), add_zero]
    · intro k hk hp
      cases k with
      | zero => rw [h2]; exact h 1 (by omega) (by omega)
      | succ k => rw [h3, h (k + 2) (by omega) (by omega), h k (by omega) (by omega), add_zero]

/-- **Closing `2n` strands inside `R_n`.** -/
theorem closure_habR (n : ℕ) : closure (n + n) (pr A hδ (n + n) (habR A n)) =
    aInt A (2 * n + 1) * ∏ i ∈ Finset.range n, (sVal A (2 * n) + aSum A (2 * i + 1)) := by
  have ev : ∀ x : K, (habR A n).eval x = ∏ i ∈ Finset.range n, (x + aSum A (2 * i + 1)) := by
    intro x; unfold habR; rw [eval_prod]; simp
  rw [closure_pr]
  · unfold wt; rw [ev, ← two_mul, pow_mul]; simp
  · intro k hk hp
    obtain ⟨i, rfl⟩ : ∃ i, k = 2 * i := ⟨k / 2, by omega⟩
    unfold wt
    rw [ev, Finset.prod_eq_zero (Finset.mem_range.mpr (show i < n by omega)), mul_zero]
    unfold sVal aSum; ring

end QOU.HeckeTemperleyLieb.TLRect
