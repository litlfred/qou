import CompactQuantumMetrics.OqSLCyclicWord
import CompactQuantumMetrics.OqSLGeneration

/-!
# Raising and lowering one letter, over every commutative ring

* `raise q a b`: for neighbouring letters `a`, `b`, a family of triangular operators on `R × R` with the relations of
  `O_q(SL_n)`. Its corner changes one letter `b` to `a`, with a unit as coefficient (`strands_raise`).
* `Comm q X`: the operator `X` commutes with the coaction of `O_q(SL_n)` on words.
* `Comm.closed`: the words at which `X` vanishes form a closed set in the sense of `OqSLCyclicWord`.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat.WordTower

open Finset Function

variable {n M : ℕ} {R : Type*} [CommRing R] (q : Rˣ)

/-! ### Triangular operators on the plane -/

section Tri

/-- The triangular operator with diagonal entries `a`, `b` and corner `g`. -/
def tri (a b g : R) : Module.End R (R × R) where
  toFun v := (a * v.1 + g * v.2, b * v.2)
  map_add' v w := by ext <;> simp <;> ring
  map_smul' r v := by ext <;> simp <;> ring

theorem tri_mul (a b g a' b' g' : R) : tri a b g * tri a' b' g' = tri (a * a') (b * b') (a * g' + g * b') := by
  refine LinearMap.ext fun v => ?_
  ext <;> simp [tri] <;> ring

theorem tri_add (a b g a' b' g' : R) : tri a b g + tri a' b' g' = tri (a + a') (b + b') (g + g') := by
  refine LinearMap.ext fun v => ?_
  ext <;> simp [tri] <;> ring

theorem tri_smul (r a b g : R) : r • tri a b g = tri (r * a) (r * b) (r * g) := by
  refine LinearMap.ext fun v => ?_
  ext <;> simp [tri] <;> ring

theorem tri_one : tri (1 : R) 1 0 = 1 := by
  refine LinearMap.ext fun v => ?_
  ext <;> simp [tri]

theorem tri_zero : tri (0 : R) 0 0 = 0 := by
  refine LinearMap.ext fun v => ?_
  ext <;> simp [tri]

/-- The corner. -/
def corner : Module.End R (R × R) →ₗ[R] R where
  toFun f := (f (0, 1)).1
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

@[simp] theorem corner_tri (a b g : R) : corner (tri a b g) = g := by simp [corner, tri]

end Tri

/-- The torus part: `q` on the smaller of the letters `a`, `b` and `q⁻¹` on the larger. -/
def tor (a b i : Fin n) : Rˣ := if i = a then (if a < b then q else q⁻¹) else if i = b then (if a < b then q⁻¹ else q) else 1

/-- The family whose corner changes the letter `b` to `a`. -/
def raise (a b i j : Fin n) : Module.End R (R × R) :=
  tri (if i = j then (tor q a b i : R) else 0) (if i = j then 1 else 0) (if i = a ∧ j = b then 1 else 0)

theorem isFRT_raise {a b : Fin n} (h : Adj a b) : IsFRT (R := R) (q := q) (raise q a b) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hq' : ((q⁻¹ : Rˣ) : R) * (q : R) = 1 := q.inv_mul
  have h1 : ((1 : Rˣ) : R) = 1 := Units.val_one
  have hlt : a < b ∨ b < a := by unfold Adj at h; simp only [Fin.lt_def]; omega
  have hadj : ∀ c : Fin n, ¬ (a < c ∧ c < b) ∧ ¬ (b < c ∧ c < a) := by
    unfold Adj at h; intro c; simp only [Fin.lt_def]; omega
  constructor
  · intro i j l hjl
    simp only [raise, tri_mul, tri_smul, tor]
    congr 1 <;> grind
  · intro i k j hik
    simp only [raise, tri_mul, tri_smul, tor]
    congr 1 <;> grind
  · intro i k j l hik hlj
    simp only [raise, tri_mul, tor]
    congr 1 <;> grind
  · intro i k j l hik hjl
    have := hadj i
    have := hadj k
    have := hadj j
    have := hadj l
    simp only [raise, tri_mul, tri_smul, tri_add, tor]
    congr 1 <;> grind (splits := 30)

theorem update_con_zero (i a : Fin n) (d : W n M) : update (con i d) 0 a = con a d := Fin.update_cons_zero ..

theorem update_con_succ (i a : Fin n) (d : W n M) (t : Fin M) : update (con i d) t.succ a = con i (update d t a) :=
  (Fin.cons_update ..).symm

/-- The entries of a product of entries of `raise`. -/
theorem strands_raise {a b : Fin n} (hab : a ≠ b) : ∀ {M : ℕ} (c d : W n M), ∃ g : R,
    strands (raise q a b) c d = tri (if c = d then ∏ k, (tor q a b (d k) : R) else 0) (if c = d then 1 else 0) g ∧
      (g ≠ 0 → ∃ t, d t = b ∧ c = update d t a) ∧ (∀ t, d t = b → c = update d t a → IsUnit g)
  | 0, c, d => ⟨0, by rw [strands_zero, ite_eq_left (Subsingleton.elim _ _), ite_eq_left (Subsingleton.elim _ _), Fin.prod_univ_zero, tri_one],
      fun h => absurd rfl h, fun t => t.elim0⟩
  | M + 1, c, d => by
    revert c d
    refine forall_con.2 fun i c => forall_con.2 fun j d => ?_
    obtain ⟨g, h1, h2, h3⟩ := strands_raise hab c d
    refine ⟨(if i = j then (tor q a b i : R) else 0) * g + (if i = a ∧ j = b then 1 else 0) * (if c = d then 1 else 0), ?_, ?_, ?_⟩
    · rw [strands_con, h1, raise, tri_mul]
      congr 1
      · by_cases hi : i = j <;> by_cases hc : c = d <;> simp [hi, hc, Fin.prod_univ_succ, con]
      · by_cases hi : i = j <;> by_cases hc : c = d <;> simp [hi, hc]
    · intro hg
      by_cases hi : i = j
      · have h4 : ¬(i = a ∧ j = b) := fun h => hab (h.1.symm.trans (hi.trans h.2))
        rw [ite_eq_right h4, zero_mul, add_zero] at hg
        obtain ⟨t, ht, hc⟩ := h2 (right_ne_zero_of_mul hg)
        exact ⟨t.succ, ht, by rw [update_con_succ, hc, hi]⟩
      · rw [ite_eq_right hi, zero_mul, zero_add] at hg
        have h4 : i = a ∧ j = b := by by_contra h; exact hg (by rw [ite_eq_right h, zero_mul])
        have h5 : c = d := by by_contra h; exact hg (by rw [ite_eq_right h, mul_zero])
        exact ⟨0, h4.2, by rw [update_con_zero, h4.1, h5]⟩
    · refine Fin.cases ?_ fun t => ?_
      · intro ht hc
        rw [update_con_zero] at hc
        obtain ⟨h4, h5⟩ := con_inj.1 (hc : con i c = con a d)
        have h6 : j = b := ht
        subst h4 h5 h6
        simp [hab]
      · intro ht hc
        rw [update_con_succ] at hc
        obtain ⟨h4, h5⟩ := con_inj.1 (hc : con i c = con j (update d t a))
        have h6 : ¬(i = a ∧ j = b) := fun h => hab (h.1.symm.trans (h4.trans h.2))
        rw [ite_eq_right h6, zero_mul, add_zero, ite_eq_left h4]
        exact (Units.isUnit _).mul (h3 t ht h5)

theorem prod_tor {a b : Fin n} (hab : a ≠ b) : ∏ i, (tor q a b i : R) = 1 := by
  have h : ∏ i, tor q a b i = 1 := by
    rw [← Finset.prod_subset (Finset.subset_univ {a, b}) fun i _ hi => ?_, Finset.prod_pair hab]
    · simp only [tor, hab.symm, ite_true, ite_false]
      split_ifs <;> simp
    · simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hi
      rw [tor, ite_eq_right hi.1, ite_eq_right hi.2]
  rw [← Units.coe_prod, h, Units.val_one]

theorem det_raise {a b : Fin n} (hab : a ≠ b) : minor q (raise q a b) univ univ = 1 := by
  rw [det_eq_sum_perm, Finset.sum_eq_single 1]
  · obtain ⟨g, h1, h2, -⟩ := strands_raise q hab (fun i : Fin n => i) fun i => i
    have hg : g = 0 := by
      by_contra hg
      obtain ⟨t, ht, hc⟩ := h2 hg
      have := congrFun hc t
      rw [update_self] at this
      exact hab (this.symm.trans ht)
    have h3 : inversions (1 : Equiv.Perm (Fin n)) = 0 := by
      rw [inversions, Finset.card_eq_zero]
      exact Finset.filter_eq_empty_iff.2 fun _ _ h => absurd h.1 (not_lt_of_gt h.2)
    rw [h3, pow_zero, one_smul]
    change strands (raise q a b) (fun i : Fin n => i) (fun i => i) = 1
    rw [h1, hg, ite_eq_left rfl, ite_eq_left rfl, prod_tor q hab, tri_one]
  · intro σ _ hσ
    obtain ⟨g, h1, h2, -⟩ := strands_raise q hab (fun i : Fin n => i) σ
    have h4 : (fun i : Fin n => i) ≠ σ := fun h => hσ (Equiv.ext fun i => (congrFun h i).symm)
    have hg : g = 0 := by
      by_contra hg
      obtain ⟨t, ht, hc⟩ := h2 hg
      have h5 : ∀ i, i ≠ t → σ i = i := fun i hi => by
        have := congrFun hc i
        rw [update_of_ne hi] at this; exact this.symm
      have h6 : σ t = t := by
        by_contra h
        exact h (σ.injective (h5 _ h))
      have h7 : t = a := by simpa using congrFun hc t
      exact hab (h7.symm.trans (h6.symm.trans ht))
    change _ • strands (raise q a b) (fun i : Fin n => i) σ = 0
    rw [h1, hg, ite_eq_right h4, ite_eq_right h4, tri_zero, smul_zero]
  · exact fun h => absurd (mem_univ _) h

theorem map_strands {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B] (f : A →ₐ[R] B) (y : Fin n → Fin n → A)
    (c d : W n M) : f (strands y c d) = strands (fun i j => f (y i j)) c d := by
  rw [strands, map_list_prod, List.map_ofFn]; rfl

/-- `X` commutes with the coaction of `O_q(SL_n)`. -/
def Comm (X : Op R n M) : Prop := ∀ c d, ∑ e, ker X c e • strands (slx R q n) e d = ∑ e, ker X e d • strands (slx R q n) c e

variable {q}

/-- **The columns on which a homomorphism vanishes are closed under raising and lowering one letter.** -/
theorem Comm.closed {X : Op R n M} (hX : Comm q X) : Closed fun d => ∀ c, ker X c d = 0 := by
  intro d a t hadj hd hs c
  have hab : a ≠ d t := by intro h; rw [← h] at hadj; unfold Adj at hadj; omega
  let f : OqSL R q n →ₐ[R] Module.End R (R × R) := slLift (lift _ (isFRT_raise q hadj)) (det_raise q hab |> fun h => by
    have h1 := minor_map (q := q) (lift _ (isFRT_raise q hadj)) (x R q n) univ univ
    simp only [lift_x] at h1
    exact h1.trans h)
  have hf : (fun i j => f (slx R q n i j)) = raise q a (d t) := by
    funext i j
    exact (slLift_toSL _ _ _).trans (lift_x _ _ _ _)
  have h1 := congrArg (fun z => corner (f z)) (hX c d)
  simp only [map_sum, map_smul, map_strands, hf, hd, zero_smul, sum_const_zero, smul_eq_mul, map_zero] at h1
  choose g h2 h3 h4 using strands_raise (M := M) q hab
  simp only [h2, corner_tri] at h1
  rw [Finset.sum_eq_single (update d t a)] at h1
  · exact (h4 _ d t rfl rfl).mul_left_eq_zero.1 h1
  · intro e _ he
    by_cases hg : g e d = 0
    · rw [hg, mul_zero]
    · obtain ⟨s, hs', rfl⟩ := h3 e d hg
      rw [hs s (by rintro rfl; exact he rfl) hs', zero_mul]
  · exact fun h => absurd (mem_univ _) h

end QOU.AlgebraicSubstrate.OqMat.WordTower
