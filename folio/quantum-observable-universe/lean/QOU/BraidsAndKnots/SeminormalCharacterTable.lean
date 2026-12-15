import QOU.BraidsAndKnots.SeminormalCharacterCount

/-!
# The symbolic character table: products of generators and small shapes

Traces of products of distinct Hoefsmit generators in the tableau basis, and the
values of the character table of `conj:symbolic-character-table` that a finite count
settles.

* `diag_gen_gen`, `diag_gen_gen_gen` — for two (three) generators whose swaps compose to
  no identity, the diagonal coefficient at `v_T` is the product of the diagonal entries:
  every other path returns to a tableau `T ∘ π` with `π ≠ 1`, which is not `T`.
* `chi21`, `chi311` — `χ_[2,1](σ₁) = h` and `χ_[3,1,1](σ₁) = 3h`.
* `chi311_pair`, `chi311_far`, `chi311_triple` — on `[3,1,1]`:
  `χ(σ₁σ₂) = h²`, `χ(σ₁σ₃) = h² − 2`, `χ(σ₁σ₂σ₃) = −h`. The first and last use the
  three-term identity `yb` of the seminormal data (`a₁a₁ = a₂(2a₁ − h)`,
  `a₂a₁ = a₃(a₂ + a₁ − h)`); the middle one only `a ρ + a(−ρ) = h`.

The tableau data of the two shapes are finite facts, checked by the kernel
(`decide +kernel`; no `native_decide`).
-/

set_option autoImplicit false

namespace QOU.BraidKnot.SeminormalCharacter

open QOU.BraidKnot.SeminormalGeneral Finset

variable {μ : YoungDiagram} {n : ℕ} {R : Type*} [CommRing R] (D : SeminormalData R)

/-- A tableau moved by a non-identity permutation of its entries is a different tableau. -/
theorem vec_comp_eq_zero (T S : SYT μ n) (π : Equiv.Perm (Fin n)) (hπ : π ≠ 1)
    (hS : S.1 = T.1 ∘ ⇑π) : vec R T S = 0 := by
  unfold vec
  rw [if_neg]
  intro he
  apply hπ
  ext k
  have h1 := congrFun hS k
  rw [he] at h1
  exact congrArg Fin.val (T.2.injective h1).symm

/-- The value of Hoefsmit's operator at a tableau, by definition. -/
theorem gen_apply (i j : Fin n) (f : SYT μ n → R) (T : SYT μ n) :
    gen μ D i j f T = D.a (rho T.1 i j) * f T +
      (if h : IsStd μ n (T.1 ∘ Equiv.swap i j) then D.c (-rho T.1 i j) * f ⟨_, h⟩ else 0) :=
  rfl

/-- **Two generators.** -/
theorem diag_gen_gen (i j k l : Fin n) (T : SYT μ n)
    (ha : Equiv.swap i j ≠ 1) (hb : Equiv.swap k l ≠ 1)
    (hab : Equiv.swap i j * Equiv.swap k l ≠ 1) :
    gen μ D i j (gen μ D k l (vec R T)) T = D.a (rho T.1 i j) * D.a (rho T.1 k l) := by
  have hT : vec R T T = 1 := by simp [vec]
  rw [gen_apply, gen_apply, hT]
  have z1 : ∀ h : IsStd μ n (T.1 ∘ Equiv.swap k l), vec R T ⟨_, h⟩ = 0 :=
    fun h => vec_comp_eq_zero T _ _ hb rfl
  have z2 : ∀ h : IsStd μ n (T.1 ∘ Equiv.swap i j),
      gen μ D k l (vec R T) ⟨_, h⟩ = 0 := by
    intro h
    rw [gen_apply, vec_comp_eq_zero T _ _ ha rfl, mul_zero, zero_add]
    split_ifs with h'
    · rw [vec_comp_eq_zero T _ (Equiv.swap i j * Equiv.swap k l) hab rfl, mul_zero]
    · rfl
  simp only [z1, mul_zero, dite_eq_ite, ite_self, add_zero]
  split_ifs with h
  · rw [z2 h, mul_zero, add_zero, mul_one]
  · rw [add_zero, mul_one]

/-- **Three generators.** -/
theorem diag_gen_gen_gen (i j k l r s : Fin n) (T : SYT μ n)
    (ha : Equiv.swap i j ≠ 1) (hb : Equiv.swap k l ≠ 1) (hc : Equiv.swap r s ≠ 1)
    (hab : Equiv.swap i j * Equiv.swap k l ≠ 1) (hac : Equiv.swap i j * Equiv.swap r s ≠ 1)
    (hbc : Equiv.swap k l * Equiv.swap r s ≠ 1)
    (habc : Equiv.swap i j * Equiv.swap k l * Equiv.swap r s ≠ 1) :
    gen μ D i j (gen μ D k l (gen μ D r s (vec R T))) T =
      D.a (rho T.1 i j) * D.a (rho T.1 k l) * D.a (rho T.1 r s) := by
  have hT : vec R T T = 1 := by simp [vec]
  -- the inner two levels at `T`
  have inner : gen μ D k l (gen μ D r s (vec R T)) T = D.a (rho T.1 k l) * D.a (rho T.1 r s) :=
    diag_gen_gen D k l r s T hb hc hbc
  -- the inner two levels at `T ∘ (i j)` vanish
  have z : ∀ h : IsStd μ n (T.1 ∘ Equiv.swap i j),
      gen μ D k l (gen μ D r s (vec R T)) ⟨_, h⟩ = 0 := by
    intro h
    rw [gen_apply, gen_apply, vec_comp_eq_zero T _ _ ha rfl, mul_zero, zero_add]
    have e1 : ∀ h1 : IsStd μ n ((T.1 ∘ Equiv.swap i j) ∘ Equiv.swap r s),
        vec R T ⟨_, h1⟩ = 0 :=
      fun h1 => vec_comp_eq_zero T _ (Equiv.swap i j * Equiv.swap r s) hac rfl
    simp only [e1, mul_zero, dite_eq_ite, ite_self, mul_zero, zero_add]
    split_ifs with h2
    · rw [gen_apply, vec_comp_eq_zero T _ (Equiv.swap i j * Equiv.swap k l) hab rfl, mul_zero,
        zero_add]
      split_ifs with h3
      · rw [vec_comp_eq_zero T _ (Equiv.swap i j * Equiv.swap k l * Equiv.swap r s) habc rfl,
          mul_zero, mul_zero]
      · rw [mul_zero]
    · rfl
  rw [gen_apply, inner]
  split_ifs with h
  · rw [z h, mul_zero, add_zero]; ring
  · rw [add_zero]; ring

/-- The trace of a product of two generators. -/
theorem trace_gen_gen (i j k l : Fin n) (ha : Equiv.swap i j ≠ 1) (hb : Equiv.swap k l ≠ 1)
    (hab : Equiv.swap i j * Equiv.swap k l ≠ 1) :
    trace (fun f => gen μ D i j (gen μ D k l f)) =
      ∑ T : SYT μ n, D.a (rho T.1 i j) * D.a (rho T.1 k l) :=
  Finset.sum_congr rfl fun T _ => diag_gen_gen D i j k l T ha hb hab

/-- The trace of a product of three generators. -/
theorem trace_gen_gen_gen (i j k l r s : Fin n)
    (ha : Equiv.swap i j ≠ 1) (hb : Equiv.swap k l ≠ 1) (hc : Equiv.swap r s ≠ 1)
    (hab : Equiv.swap i j * Equiv.swap k l ≠ 1) (hac : Equiv.swap i j * Equiv.swap r s ≠ 1)
    (hbc : Equiv.swap k l * Equiv.swap r s ≠ 1)
    (habc : Equiv.swap i j * Equiv.swap k l * Equiv.swap r s ≠ 1) :
    trace (fun f => gen μ D i j (gen μ D k l (gen μ D r s f))) =
      ∑ T : SYT μ n, D.a (rho T.1 i j) * D.a (rho T.1 k l) * D.a (rho T.1 r s) :=
  Finset.sum_congr rfl fun T _ => diag_gen_gen_gen D i j k l r s T ha hb hc hab hac hbc habc

/-! ## The shapes `[2,1]` and `[3,1,1]` -/

/-- The shape `[2,1]`. -/
def sh21 : YoungDiagram := YoungDiagram.ofRowLens [2, 1] (by decide)
/-- The shape `[3,1,1]`. -/
def sh311 : YoungDiagram := YoungDiagram.ofRowLens [3, 1, 1] (by decide)

set_option maxRecDepth 100000 in
/-- The axial distance of the pair `0, 1` over the two tableaux of `[2,1]`. -/
theorem rho21 : (univ : Finset (SYT sh21 3)).val.map (fun T => rho T.1 0 1) = {1, -1} := by
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- The axial distances `(ρ₀₁, ρ₁₂, ρ₂₃)` over the six tableaux of `[3,1,1]`. -/
theorem rho311 : (univ : Finset (SYT sh311 5)).val.map
    (fun T => (rho T.1 0 1, rho T.1 1 2, rho T.1 2 3)) =
      {(1, 1, -3), (1, -2, 3), (1, -2, -1), (-1, 2, 1), (-1, 2, -3), (-1, -1, 3)} := by
  decide +kernel

/-- Sum a function of the three axial distances over the tableaux of `[3,1,1]`. -/
theorem sum311 (f : ℤ × ℤ × ℤ → R) :
    ∑ T : SYT sh311 5, f (rho T.1 0 1, rho T.1 1 2, rho T.1 2 3) =
      f (1, 1, -3) + f (1, -2, 3) + f (1, -2, -1) + f (-1, 2, 1) + f (-1, 2, -3) +
        f (-1, -1, 3) := by
  rw [Finset.sum_eq_multiset_sum]
  have e : (fun T : SYT sh311 5 => f (rho T.1 0 1, rho T.1 1 2, rho T.1 2 3)) =
      f ∘ (fun T : SYT sh311 5 => (rho T.1 0 1, rho T.1 1 2, rho T.1 2 3)) := rfl
  rw [e, ← Multiset.map_map, rho311]
  simp only [Multiset.insert_eq_cons, Multiset.map_cons, Multiset.sum_cons,
    Multiset.map_singleton, Multiset.sum_singleton]
  ring

private theorem a_two (D : SeminormalData R) : D.a 2 * (D.q + D.qi) = D.q * D.q := by
  have := D.yb 1 1 one_ne_zero one_ne_zero (by norm_num)
  rw [D.a_one] at this; norm_num at this
  linear_combination -this

private theorem a_three (D : SeminormalData R) :
    D.a 3 * (D.a 2 + D.qi) = D.q * D.a 2 := by
  have := D.yb 2 1 (by norm_num) one_ne_zero (by norm_num)
  rw [D.a_one] at this; norm_num at this
  linear_combination -this

private theorem a_neg (D : SeminormalData R) (x : ℤ) (hx : x ≠ 0) :
    D.a (-x) = (D.q - D.qi) - D.a x := by
  have := D.a_add_neg x hx; linear_combination this

/-- **`χ_[2,1](σ₁) = h`.** -/
theorem chi21 : trace (gen sh21 D (0 : Fin 3) 1) = D.q - D.qi := by
  rw [trace_gen sh21 D (by decide), Finset.sum_eq_multiset_sum]
  have e : (fun T : SYT sh21 3 => D.a (rho T.1 0 1)) =
      D.a ∘ (fun T : SYT sh21 3 => rho T.1 0 1) := rfl
  rw [e, ← Multiset.map_map, rho21]
  simp only [Multiset.insert_eq_cons, Multiset.map_cons, Multiset.sum_cons,
    Multiset.map_singleton, Multiset.sum_singleton, D.a_one, a_neg_one]
  ring

/-- **`χ_[3,1,1](σ₁) = 3h`.** -/
theorem chi311 : trace (gen sh311 D (0 : Fin 5) 1) = 3 * (D.q - D.qi) := by
  rw [trace_gen sh311 D (by decide)]
  have := sum311 (R := R) (fun t => D.a t.1)
  simp only at this
  rw [this, D.a_one, a_neg_one]; ring

/-- **`χ_[3,1,1](σ₁σ₂) = h²`.** -/
theorem chi311_pair :
    trace (fun f => gen sh311 D (0 : Fin 5) 1 (gen sh311 D 1 2 f)) = (D.q - D.qi) ^ 2 := by
  rw [trace_gen_gen D _ _ _ _ (by decide) (by decide) (by decide)]
  have := sum311 (R := R) (fun t => D.a t.1 * D.a t.2.1)
  simp only at this
  rw [this, D.a_one, a_neg_one, a_neg D 2 (by norm_num)]
  have h2 := a_two D
  linear_combination (-2 : R) * h2

/-- **`χ_[3,1,1](σ₁σ₃) = h² − 2`.** -/
theorem chi311_far :
    trace (fun f => gen sh311 D (0 : Fin 5) 1 (gen sh311 D 2 3 f)) = (D.q - D.qi) ^ 2 - 2 := by
  rw [trace_gen_gen D _ _ _ _ (by decide) (by decide) (by decide)]
  have := sum311 (R := R) (fun t => D.a t.1 * D.a t.2.2)
  simp only at this
  rw [this, D.a_one, a_neg_one, a_neg D 3 (by norm_num)]
  have hq := D.q_mul_qi
  linear_combination (-2 : R) * hq

/-- **`χ_[3,1,1](σ₁σ₂σ₃) = −h`.** -/
theorem chi311_triple :
    trace (fun f => gen sh311 D (0 : Fin 5) 1 (gen sh311 D 1 2 (gen sh311 D 2 3 f))) =
      -(D.q - D.qi) := by
  rw [trace_gen_gen_gen D _ _ _ _ _ _ (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide) (by decide)]
  have := sum311 (R := R) (fun t => D.a t.1 * D.a t.2.1 * D.a t.2.2)
  simp only at this
  rw [this, D.a_one, a_neg_one, a_neg D 2 (by norm_num), a_neg D 3 (by norm_num)]
  have h2 := a_two D
  have h3 := a_three D
  have hq := D.q_mul_qi
  linear_combination (-(D.q - D.qi)) * h2 - (D.q - D.qi) * h3 - (D.q - D.qi) * hq

end QOU.BraidKnot.SeminormalCharacter
