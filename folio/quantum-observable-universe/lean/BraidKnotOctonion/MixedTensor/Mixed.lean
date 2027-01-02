import BraidKnotOctonion.MixedTensor.DualLetter

/-!
# The mixed tensor space

`W = V* ⊗ det` (`dletter`), and `mixed q qi m n` is `V^{⊗m} ⊗ W^{⊗n}`, the mixed tensor space of `U_q(gl_d)` up to the
one-dimensional factor `det^n`.

* `dword`: `W^{⊗n}` in coordinates. Its operators are those of `V^{⊗n}` with `up` and `dn`, and `q` and `q⁻¹`, exchanged.
* `mixedSummand`: the mixed tensor space is a direct summand of `V^{⊗(m + (d−1)n)}`.
* `cup`, `cap`: `coev` and `ev` between the last letter in `V` and the first in `W`. They commute with the operators, and
  multiply the weights by `det`.
* `cap_cup`: `ev ∘ coev = [d]` in `q²`.
* `isHom_cup_cap`: so `e = coev ∘ ev` commutes with the representation.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MixedTensor

open Finset QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL

variable {R : Type*} [CommRing R] {d : ℕ} {q qi : R}

/-! ## The first letter -/

/-- `Δ⁽ⁿ⁾(f)` on words, the first letter split off. -/
theorem siteOp_cons (f : Module.End R (Fin d → R)) (w : Fin d → R) : ∀ {n : ℕ} (v : Tensor R d (n + 1)) (x : Fin d)
    (a : Fin n → Fin d), endOf R d (n + 1) (siteOp f.toMatrix' w) v (Fin.cons x a) =
      (∏ k, w (a k)) * f (fun y => v (Fin.cons y a)) x + endOf R d n (siteOp f.toMatrix' w) (fun b => v (Fin.cons x b)) a
  | 0, v, x, a => by
    have h : ∀ y : Fin d, (Fin.cons y a : Fin 1 → Fin d) = Fin.snoc a y := fun y => by
      funext k
      rw [Fin.fin_one_eq_zero k]
      rfl
    have h0 : ∀ (v : Tensor R d 0) (a), endOf R d 0 (siteOp f.toMatrix' w) v a = 0 := fun v a => by
      first | (rw [endOf_apply]; simp [siteOp]) | simp [endOf_apply, siteOp] | simp [endOf, siteOp]
    rw [h, siteOp_snoc, h0, h0, Fin.prod_univ_zero, one_mul]
    simp only [h]
    exact (congrArg (· + _) (mul_zero _)).trans (add_comm _ _)
  | n + 1, v, x, a => by
    obtain ⟨⟨a, z⟩, rfl⟩ := (snocE d n).surjective a
    rw [snocE_apply]
    simp only [Fin.cons_snoc_eq_snoc_cons]
    rw [siteOp_snoc, siteOp_snoc, siteOp_cons f w (fun b => v (Fin.snoc b z)) x a, Fin.prod_univ_castSucc]
    simp only [Fin.snoc_castSucc, Fin.snoc_last, Fin.cons_snoc_eq_snoc_cons]
    ring

theorem raiseEnd_cons (q qi : R) {n : ℕ} (i j : Fin d) (v : Tensor R d (n + 1)) (x : Fin d) (a : Fin n → Fin d) :
    raiseEnd q qi (n + 1) i j v (Fin.cons x a) = (∏ k, kap q qi i j (a k)) * (if x = j then v (Fin.cons i a) else 0) +
      raiseEnd q qi n i j (fun b => v (Fin.cons x b)) a := by
  rw [raiseEnd, raiseOp_eq, siteOp_cons, ← raiseOp_eq]; rfl

theorem lowerEnd_cons (q qi : R) {n : ℕ} (i j : Fin d) (v : Tensor R d (n + 1)) (x : Fin d) (a : Fin n → Fin d) :
    lowerEnd q qi (n + 1) i j v (Fin.cons x a) = (∏ k, kap q qi i j (a k)) * (if x = i then v (Fin.cons j a) else 0) +
      lowerEnd q qi n i j (fun b => v (Fin.cons x b)) a := by
  rw [lowerEnd, lowerOp_eq, siteOp_cons, ← lowerOp_eq]; rfl

/-! ## Tensor powers of `W` -/

/-- `W^{⊗n}`. -/
noncomputable def dword (q qi : R) (n : ℕ) : URep R d (Fin n → Fin d) where
  up i j := lowerEnd qi q n i j
  dn i j := raiseEnd qi q n i j
  wt h a := ∏ k, cowt h (a k)

theorem mul_cowt (h : Fin d → R) (x : Fin d) : h x * cowt h x = ∏ y, h y := mul_prod_erase univ h (mem_univ x)

theorem kap_mul_kap (hqi : q * qi = 1) (i j x : Fin d) : kap q qi i j x * kap qi q i j x = 1 := by
  unfold kap
  split_ifs
  · exact hqi
  · rw [mul_comm, hqi]
  · exact one_mul 1

theorem prod_kap (hqi : q * qi = 1) {i j : Fin d} (hij : i ≠ j) : ∏ x, kap q qi i j x = 1 := by
  have h1 : ∀ x, kap q qi i j x = (if x = j then q else 1) * if x = i then qi else 1 := fun x => by
    unfold kap
    by_cases hj : x = j
    · subst hj; rw [if_pos rfl, if_pos rfl, if_neg (Ne.symm hij), mul_one]
    · rw [if_neg hj, if_neg hj, one_mul]
  simp only [h1, prod_mul_distrib, prod_ite_eq', mem_univ, if_true, hqi]

/-- The torus element of `Δ` acts on `W` with `q` and `q⁻¹` exchanged. -/
theorem cowt_kap (hqi : q * qi = 1) {i j : Fin d} (hij : i ≠ j) (x : Fin d) : cowt (kap q qi i j) x = kap qi q i j x := by
  have h1 := mul_cowt (kap q qi i j) x
  rw [prod_kap hqi hij] at h1
  calc _ = (kap q qi i j x * kap qi q i j x) * cowt (kap q qi i j) x := by rw [kap_mul_kap hqi, one_mul]
    _ = _ := by linear_combination kap qi q i j x * h1

theorem ne_of_succ {i j : Fin d} (hij : (j : ℕ) = i + 1) : i ≠ j := fun h => by rw [h] at hij; omega

/-- `W^{⊗(n+1)} ≅ W^{⊗n} ⊗ W`. -/
noncomputable def dwordSnoc' (hqi : q * qi = 1) (n : ℕ) :
    Summand (dword (d := d) q qi (n + 1)) (tens q qi (dword q qi n) dletter) :=
  Summand.ofEquivSymm (snocE d n)
    (fun i j hij v ⟨a, x⟩ => by
      change cowt (kap q qi i j) x * lowerEnd qi q n i j (fun b => v (Fin.snoc b x)) a +
        (if x = i then v (Fin.snoc a j) else 0) = _
      rw [cowt_kap hqi (ne_of_succ hij)]
      exact (lowerEnd_snoc' qi q i j v a x).symm)
    (fun i j hij v ⟨a, x⟩ => by
      change cowt (kap q qi i j) x * raiseEnd qi q n i j (fun b => v (Fin.snoc b x)) a +
        (if x = j then v (Fin.snoc a i) else 0) = _
      rw [cowt_kap hqi (ne_of_succ hij)]
      exact (raiseEnd_snoc' qi q i j v a x).symm)
    fun h ⟨a, x⟩ => by
      change (∏ k, cowt h (a k)) * cowt h x = ∏ k, cowt h ((Fin.snoc a x : Fin (n + 1) → Fin d) k)
      rw [Fin.prod_univ_castSucc]
      simp only [Fin.snoc_castSucc, Fin.snoc_last]

/-- `W^{⊗n}` is a summand of `V^{⊗(d−1)n}`. -/
noncomputable def dwordSummand (hqi : q * qi = 1) {c : R} (hc : c * qfac q (d - 1) = 1) :
    ∀ n, Summand (dword (d := d) q qi n) (word q qi ((d - 1) * n))
  | 0 => Summand.ofEquiv (Equiv.refl _)
      (fun i j _ v a => by
        change endOf R d 0 (lowerOp qi q i j) v a = endOf R d 0 (raiseOp q qi i j) v a
        rw [endOf_lowerOp_zero, endOf_raiseOp_zero])
      (fun i j _ v a => by
        change endOf R d 0 (raiseOp qi q i j) v a = endOf R d 0 (lowerOp q qi i j) v a
        rw [endOf_raiseOp_zero, endOf_lowerOp_zero])
      fun h a => by
        change ∏ k : Fin 0, cowt h (a k) = ∏ k : Fin 0, h (a k)
        rw [Fin.prod_univ_zero, Fin.prod_univ_zero]
  | n + 1 => ((dwordSnoc' hqi n).trans ((dwordSummand hqi hc n).tens q qi (dletterSummand hqi hc))).trans
      (wordAppend q qi ((d - 1) * n) (d - 1))

/-- The mixed tensor space `V^{⊗m} ⊗ W^{⊗n}`. -/
noncomputable def mixed (q qi : R) (m n : ℕ) : URep R d ((Fin m → Fin d) × (Fin n → Fin d)) :=
  tens q qi (word q qi m) (dword q qi n)

/-- **The mixed tensor space is a summand of a tensor power of `V`** if `[d−1]!` in `q²` is a unit. -/
noncomputable def mixedSummand (hqi : q * qi = 1) {c : R} (hc : c * qfac q (d - 1) = 1) (m n : ℕ) :
    Summand (mixed (d := d) q qi m n) (word q qi (m + (d - 1) * n)) :=
  ((Summand.refl _).tens q qi (dwordSummand hqi hc n)).trans (wordAppend q qi m ((d - 1) * n))

/-! ## Contraction -/

/-- The coefficients of `coev` and `ev`. -/
def cf (q : R) (x : Fin d) : R := (-q) ^ (x : ℕ)

theorem cf_succ {i j : Fin d} (hij : (j : ℕ) = i + 1) : cf q j = -q * cf q i := by
  rw [cf, cf, hij, pow_succ']

variable {m n : ℕ}

/-- `coev`: a pair of equal letters is inserted, the last in `V` and the first in `W`. -/
def cup (q : R) (m n : ℕ) : ((Fin m → Fin d) × (Fin n → Fin d) → R) →ₗ[R]
    ((Fin (m + 1) → Fin d) × (Fin (n + 1) → Fin d) → R) where
  toFun v p := if p.1 (Fin.last m) = p.2 0 then cf q (p.2 0) * v (Fin.init p.1, Fin.tail p.2) else 0
  map_add' v w := funext fun p => by by_cases h : p.1 (Fin.last m) = p.2 0 <;> simp [h, mul_add]
  map_smul' c v := funext fun p => by by_cases h : p.1 (Fin.last m) = p.2 0 <;> simp [h, mul_left_comm]

/-- `ev`: the last letter in `V` is contracted with the first in `W`. -/
def cap (q : R) (m n : ℕ) : ((Fin (m + 1) → Fin d) × (Fin (n + 1) → Fin d) → R) →ₗ[R]
    ((Fin m → Fin d) × (Fin n → Fin d) → R) where
  toFun v p := ∑ x, cf q x * v (Fin.snoc p.1 x, Fin.cons x p.2)
  map_add' v w := funext fun p => by simp only [Pi.add_apply, mul_add, sum_add_distrib]
  map_smul' c v := funext fun p => by
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, mul_sum, mul_left_comm]

theorem cup_apply (v : (Fin m → Fin d) × (Fin n → Fin d) → R) (a : Fin m → Fin d) (x y : Fin d) (b : Fin n → Fin d) :
    cup q m n v (Fin.snoc a x, Fin.cons y b) = if x = y then cf q y * v (a, b) else 0 := by
  change (if (Fin.snoc a x : Fin (m + 1) → Fin d) (Fin.last m) = y then
    cf q y * v (Fin.init (Fin.snoc a x : Fin (m + 1) → Fin d), Fin.tail (Fin.cons y b : Fin (n + 1) → Fin d)) else 0) = _
  rw [Fin.snoc_last, Fin.init_snoc, Fin.tail_cons]

theorem cap_apply (v : (Fin (m + 1) → Fin d) × (Fin (n + 1) → Fin d) → R) (a : Fin m → Fin d) (b : Fin n → Fin d) :
    cap q m n v (a, b) = ∑ x, cf q x * v (Fin.snoc a x, Fin.cons x b) := rfl

/-- `ev ∘ coev = [d]`. -/
theorem cap_cup (v : (Fin m → Fin d) × (Fin n → Fin d) → R) :
    cap q m n (cup q m n v) = (∑ k ∈ range d, (q ^ 2) ^ k) • v := by
  funext ⟨a, b⟩
  rw [cap_apply, Pi.smul_apply, smul_eq_mul, sum_mul, ← Fin.sum_univ_eq_sum_range fun k => (q ^ 2) ^ k * v (a, b)]
  refine sum_congr rfl fun x _ => ?_
  rw [cup_apply, if_pos rfl, ← mul_assoc, cf, ← mul_pow]
  congr 2
  ring

/-- Every pair of nonempty words. -/
theorem pair_cases {P : (Fin (m + 1) → Fin d) × (Fin (n + 1) → Fin d) → Prop}
    (h : ∀ a x y b, P (Fin.snoc a x, Fin.cons y b)) (p) : P p := by
  obtain ⟨a, b⟩ := p
  have := h (Fin.init a) (a (Fin.last m)) (b 0) (Fin.tail b)
  rwa [Fin.snoc_init_self, Fin.cons_self_tail] at this

/-- The raising operators on the mixed tensor space, with two letters split off. -/
theorem mixed_up (hqi : q * qi = 1) {i j : Fin d} (hij : (j : ℕ) = i + 1)
    (v : (Fin (m + 1) → Fin d) × (Fin (n + 1) → Fin d) → R) (a : Fin m → Fin d) (x y : Fin d) (b : Fin n → Fin d) :
    (mixed q qi (m + 1) (n + 1)).up i j v (Fin.snoc a x, Fin.cons y b) =
      kap qi q i j y * (∏ k, kap qi q i j (b k)) *
        (kap q qi i j x * raiseEnd q qi m i j (fun a => v (Fin.snoc a x, Fin.cons y b)) a +
          if x = j then v (Fin.snoc a i, Fin.cons y b) else 0) +
      ((∏ k, kap qi q i j (b k)) * (if y = i then v (Fin.snoc a x, Fin.cons j b) else 0) +
        lowerEnd qi q n i j (fun b => v (Fin.snoc a x, Fin.cons y b)) b) := by
  change (∏ k, cowt (kap q qi i j) ((Fin.cons y b : Fin (n + 1) → Fin d) k)) * raiseEnd q qi (m + 1) i j _ _ +
    lowerEnd qi q (n + 1) i j _ _ = _
  rw [raiseEnd_snoc', lowerEnd_cons, Fin.prod_univ_succ]
  simp only [cowt_kap hqi (ne_of_succ hij), Fin.cons_zero, Fin.cons_succ]

/-- The lowering operators on the mixed tensor space, with two letters split off. -/
theorem mixed_dn (hqi : q * qi = 1) {i j : Fin d} (hij : (j : ℕ) = i + 1)
    (v : (Fin (m + 1) → Fin d) × (Fin (n + 1) → Fin d) → R) (a : Fin m → Fin d) (x y : Fin d) (b : Fin n → Fin d) :
    (mixed q qi (m + 1) (n + 1)).dn i j v (Fin.snoc a x, Fin.cons y b) =
      kap qi q i j y * (∏ k, kap qi q i j (b k)) *
        (kap q qi i j x * lowerEnd q qi m i j (fun a => v (Fin.snoc a x, Fin.cons y b)) a +
          if x = i then v (Fin.snoc a j, Fin.cons y b) else 0) +
      ((∏ k, kap qi q i j (b k)) * (if y = j then v (Fin.snoc a x, Fin.cons i b) else 0) +
        raiseEnd qi q n i j (fun b => v (Fin.snoc a x, Fin.cons y b)) b) := by
  change (∏ k, cowt (kap q qi i j) ((Fin.cons y b : Fin (n + 1) → Fin d) k)) * lowerEnd q qi (m + 1) i j _ _ +
    raiseEnd qi q (n + 1) i j _ _ = _
  rw [lowerEnd_snoc', raiseEnd_cons, Fin.prod_univ_succ]
  simp only [cowt_kap hqi (ne_of_succ hij), Fin.cons_zero, Fin.cons_succ]

theorem mixed_up_apply (hqi : q * qi = 1) {i j : Fin d} (hij : (j : ℕ) = i + 1)
    (v : (Fin m → Fin d) × (Fin n → Fin d) → R) (a : Fin m → Fin d) (b : Fin n → Fin d) :
    (mixed q qi m n).up i j v (a, b) = (∏ k, kap qi q i j (b k)) * raiseEnd q qi m i j (fun a => v (a, b)) a +
      lowerEnd qi q n i j (fun b => v (a, b)) b := by
  change (∏ k, cowt (kap q qi i j) (b k)) * _ + _ = _
  simp only [cowt_kap hqi (ne_of_succ hij)]
  rfl

theorem mixed_dn_apply (hqi : q * qi = 1) {i j : Fin d} (hij : (j : ℕ) = i + 1)
    (v : (Fin m → Fin d) × (Fin n → Fin d) → R) (a : Fin m → Fin d) (b : Fin n → Fin d) :
    (mixed q qi m n).dn i j v (a, b) = (∏ k, kap qi q i j (b k)) * lowerEnd q qi m i j (fun a => v (a, b)) a +
      raiseEnd qi q n i j (fun b => v (a, b)) b := by
  change (∏ k, cowt (kap q qi i j) (b k)) * _ + _ = _
  simp only [cowt_kap hqi (ne_of_succ hij)]
  rfl

theorem kap_i {i j : Fin d} (hij : (j : ℕ) = i + 1) : kap q qi i j i = qi := kap_left q qi (ne_of_succ hij)

theorem map_ite_mul (f : Tensor R d n →ₗ[R] Tensor R d n) (p : Prop) [Decidable p] (c : R) (u : Tensor R d n)
    (b : Fin n → Fin d) : f (fun b => if p then c * u b else 0) b = if p then c * f u b else 0 := by
  split_ifs
  · exact congrFun (map_smul f c u) b
  · exact congrFun (map_zero f) b

theorem cup_up (hqi : q * qi = 1) {i j : Fin d} (hij : (j : ℕ) = i + 1) (v : (Fin m → Fin d) × (Fin n → Fin d) → R) :
    cup q m n ((mixed q qi m n).up i j v) = (mixed q qi (m + 1) (n + 1)).up i j (cup q m n v) := by
  have hk := kap_mul_kap (d := d) hqi i j
  refine funext (pair_cases fun a x y b => ?_)
  rw [mixed_up hqi hij, cup_apply, mixed_up_apply hqi hij]
  simp only [cup_apply]
  rw [map_ite_mul _ _ _ (fun a => v (a, b)), map_ite_mul _ _ _ (fun b => v (a, b))]
  have h2 : kap qi q i j y * (if x = j then (if i = y then cf q y * v (a, b) else 0) else 0) +
      (if y = i then (if x = j then cf q j * v (a, b) else 0) else 0) = 0 := by
    by_cases hx : x = j
    · by_cases hy : y = i
      · subst hy
        rw [if_pos hx, if_pos rfl, if_pos rfl, if_pos hx, kap_i hij, cf_succ hij]; ring
      · rw [if_pos hx, if_neg (Ne.symm hy), if_neg hy]; ring
    · rw [if_neg hx, if_neg hx, ite_self]; ring
  split_ifs at h2 ⊢ with h
  all_goals first
    | (subst h; linear_combination (-(∏ k, kap qi q i j (b k))) * h2 -
        (∏ k, kap qi q i j (b k)) * cf q x * raiseEnd q qi m i j (fun a => v (a, b)) a * hk x)
    | linear_combination (-(∏ k, kap qi q i j (b k))) * h2

theorem cup_dn (hqi : q * qi = 1) {i j : Fin d} (hij : (j : ℕ) = i + 1) (v : (Fin m → Fin d) × (Fin n → Fin d) → R) :
    cup q m n ((mixed q qi m n).dn i j v) = (mixed q qi (m + 1) (n + 1)).dn i j (cup q m n v) := by
  have hk := kap_mul_kap (d := d) hqi i j
  refine funext (pair_cases fun a x y b => ?_)
  rw [mixed_dn hqi hij, cup_apply, mixed_dn_apply hqi hij]
  simp only [cup_apply]
  rw [map_ite_mul _ _ _ (fun a => v (a, b)), map_ite_mul _ _ _ (fun b => v (a, b))]
  have h2 : kap qi q i j y * (if x = i then (if j = y then cf q y * v (a, b) else 0) else 0) +
      (if y = j then (if x = i then cf q i * v (a, b) else 0) else 0) = 0 := by
    by_cases hx : x = i
    · by_cases hy : y = j
      · subst hy
        rw [if_pos hx, if_pos rfl, if_pos rfl, if_pos hx, kap_right, cf_succ hij]
        linear_combination -cf q i * v (a, b) * hqi
      · rw [if_pos hx, if_neg (Ne.symm hy), if_neg hy]; ring
    · rw [if_neg hx, if_neg hx, ite_self]; ring
  split_ifs at h2 ⊢ with h
  all_goals first
    | (subst h; linear_combination (-(∏ k, kap qi q i j (b k))) * h2 -
        (∏ k, kap qi q i j (b k)) * cf q x * lowerEnd q qi m i j (fun a => v (a, b)) a * hk x)
    | linear_combination (-(∏ k, kap qi q i j (b k))) * h2

theorem map_sum_mul (f : Tensor R d n →ₗ[R] Tensor R d n) (c : Fin d → R) (u : Fin d → Tensor R d n)
    (b : Fin n → Fin d) : f (fun b => ∑ x, c x * u x b) b = ∑ x, c x * f (u x) b := by
  have h : (fun b => ∑ x, c x * u x b) = ∑ x, c x • u x := by
    funext b
    rw [Finset.sum_apply]; rfl
  rw [h, map_sum, Finset.sum_apply]
  exact sum_congr rfl fun x _ => by rw [map_smul]; rfl

theorem cap_up (hqi : q * qi = 1) {i j : Fin d} (hij : (j : ℕ) = i + 1)
    (v : (Fin (m + 1) → Fin d) × (Fin (n + 1) → Fin d) → R) :
    cap q m n ((mixed q qi (m + 1) (n + 1)).up i j v) = (mixed q qi m n).up i j (cap q m n v) := by
  funext ⟨a, b⟩
  rw [mixed_up_apply hqi hij, cap_apply]
  simp only [cap_apply]
  rw [map_sum_mul _ _ (fun x a => v (Fin.snoc a x, Fin.cons x b)),
    map_sum_mul _ _ (fun x b => v (Fin.snoc a x, Fin.cons x b)), mul_sum, ← sum_add_distrib]
  have h2 : ∑ x, (∏ k, kap qi q i j (b k)) * (cf q x * (kap qi q i j x *
      (if x = j then v (Fin.snoc a i, Fin.cons x b) else 0) + if x = i then v (Fin.snoc a x, Fin.cons j b) else 0)) = 0 := by
    simp only [mul_add, mul_ite, mul_zero, sum_add_distrib, sum_ite_eq', mem_univ, if_true]
    rw [kap_right, cf_succ hij]
    linear_combination -(∏ k, kap qi q i j (b k)) * cf q i * v (Fin.snoc a i, Fin.cons j b) * hqi
  refine Eq.trans ?_ (add_zero _)
  rw [← h2, ← sum_add_distrib]
  refine sum_congr rfl fun x _ => ?_
  rw [mixed_up hqi hij]
  linear_combination cf q x * (∏ k, kap qi q i j (b k)) *
    raiseEnd q qi m i j (fun a => v (Fin.snoc a x, Fin.cons x b)) a * kap_mul_kap hqi i j x

theorem cap_dn (hqi : q * qi = 1) {i j : Fin d} (hij : (j : ℕ) = i + 1)
    (v : (Fin (m + 1) → Fin d) × (Fin (n + 1) → Fin d) → R) :
    cap q m n ((mixed q qi (m + 1) (n + 1)).dn i j v) = (mixed q qi m n).dn i j (cap q m n v) := by
  funext ⟨a, b⟩
  rw [mixed_dn_apply hqi hij, cap_apply]
  simp only [cap_apply]
  rw [map_sum_mul _ _ (fun x a => v (Fin.snoc a x, Fin.cons x b)),
    map_sum_mul _ _ (fun x b => v (Fin.snoc a x, Fin.cons x b)), mul_sum, ← sum_add_distrib]
  have h2 : ∑ x, (∏ k, kap qi q i j (b k)) * (cf q x * (kap qi q i j x *
      (if x = i then v (Fin.snoc a j, Fin.cons x b) else 0) + if x = j then v (Fin.snoc a x, Fin.cons i b) else 0)) = 0 := by
    simp only [mul_add, mul_ite, mul_zero, sum_add_distrib, sum_ite_eq', mem_univ, if_true]
    rw [kap_i hij, cf_succ hij]
    ring
  refine Eq.trans ?_ (add_zero _)
  rw [← h2, ← sum_add_distrib]
  refine sum_congr rfl fun x _ => ?_
  rw [mixed_dn hqi hij]
  linear_combination cf q x * (∏ k, kap qi q i j (b k)) *
    lowerEnd q qi m i j (fun a => v (Fin.snoc a x, Fin.cons x b)) a * kap_mul_kap hqi i j x

theorem mixed_wt_snoc_cons (h : Fin d → R) (a : Fin m → Fin d) (x : Fin d) (b : Fin n → Fin d) :
    (mixed q qi (m + 1) (n + 1)).wt h (Fin.snoc a x, Fin.cons x b) = (∏ y, h y) * (mixed q qi m n).wt h (a, b) := by
  change (∏ k, h ((Fin.snoc a x : Fin (m + 1) → Fin d) k)) * (∏ k, cowt h ((Fin.cons x b : Fin (n + 1) → Fin d) k)) =
    _ * ((∏ k, h (a k)) * ∏ k, cowt h (b k))
  rw [Fin.prod_univ_castSucc, Fin.prod_univ_succ, ← mul_cowt h x]
  simp only [Fin.snoc_castSucc, Fin.snoc_last, Fin.cons_zero, Fin.cons_succ]
  ring

/-- `coev` multiplies the weights by `det`. -/
theorem cup_wt (q qi : R) (h : Fin d → R) (v : (Fin m → Fin d) × (Fin n → Fin d) → R) :
    (fun p => (mixed q qi (m + 1) (n + 1)).wt h p * cup q m n v p) =
      (∏ y, h y) • cup q m n fun p => (mixed q qi m n).wt h p * v p := by
  refine funext (pair_cases fun a x y b => ?_)
  rw [cup_apply, Pi.smul_apply, cup_apply, smul_eq_mul]
  split_ifs with hx
  · subst hx
    rw [mixed_wt_snoc_cons]; ring
  · rw [mul_zero, mul_zero]

/-- `ev` divides the weights by `det`. -/
theorem cap_wt (q qi : R) (h : Fin d → R) (v : (Fin (m + 1) → Fin d) × (Fin (n + 1) → Fin d) → R) :
    cap q m n (fun p => (mixed q qi (m + 1) (n + 1)).wt h p * v p) =
      (∏ y, h y) • fun p => (mixed q qi m n).wt h p * cap q m n v p := by
  funext ⟨a, b⟩
  rw [cap_apply, Pi.smul_apply, cap_apply, smul_eq_mul, mul_sum, mul_sum]
  exact sum_congr rfl fun x _ => by rw [mixed_wt_snoc_cons]; ring

/-- **`e = coev ∘ ev` commutes with the representation.** -/
theorem isHom_cup_cap (hqi : q * qi = 1) (m n : ℕ) :
    IsHom (mixed (d := d) q qi (m + 1) (n + 1)) (mixed q qi (m + 1) (n + 1)) (cup q m n ∘ₗ cap q m n) where
  up i j hij v := by
    rw [LinearMap.comp_apply, cap_up hqi hij, cup_up hqi hij, LinearMap.comp_apply]
  dn i j hij v := by
    rw [LinearMap.comp_apply, cap_dn hqi hij, cup_dn hqi hij, LinearMap.comp_apply]
  wt h v := by
    rw [LinearMap.comp_apply, cap_wt, map_smul, ← cup_wt, LinearMap.comp_apply]

end QOU.SchurWeyl.MixedTensor
