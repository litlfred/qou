import QOU.QuantumGroup.SUqThreeConjugate
import QOU.QuantumGroup.SUqThreeHaarState

set_option autoImplicit false

/-!
# The Haar functional of `SU_q(3)` on words

A word in the letters `u`, `u*` of a given type `s` is an entry of a finite array over the algebra,
the tensor product of the fundamental matrices. After a diagonal rescaling (`rep s`) this array is
unitary (`isUnitary_rep`). The value `haarWord` on a word is the corresponding entry of the
orthogonal projection `P` onto the invariant vectors of `rep s`.

* `respects`: the functional is compatible with relations. A relation is an equation `W' t = t W`
  with a complex array `t`, and the projections then satisfy `P' t = t P`.
* `weight_rep`: `rep s` is unitary up to positive weights for the other order of the indices.
-/

namespace QOU.QuantumGroup.SUqThree

open Finset InvariantVectors

variable {E : Fin 3 → Fin 3 → Fin 3 → ℝ} {d w N : Fin 3 → ℝ}

/-! ### One letter -/

/-- The scaling of the index of a letter. -/
def dd (d : Fin 3 → ℝ) : Bool → Fin 3 → ℝ
  | true, _ => 1
  | false, i => d i

theorem dd_pos (hw : Weights E d w N) (b : Bool) (i : Fin 3) : 0 < dd d b i := by
  cases b
  · exact hw.d_pos i
  · exact one_pos

/-- The rescaled matrix of a letter. -/
noncomputable def lett (E : Fin 3 → Fin 3 → Fin 3 → ℝ) (d : Fin 3 → ℝ) (b : Bool) (i j : Fin 3) :
    Alg E := ((dd d b i / dd d b j : ℝ) : ℂ) • Alg.x E (i, j, b)

theorem lett_true (i j : Fin 3) : lett E d true i j = Alg.u E i j := by
  simp [lett, dd, Alg.u]

theorem star_lett (b : Bool) (i j : Fin 3) :
    star (lett E d b i j) = ((dd d b i / dd d b j : ℝ) : ℂ) • Alg.x E (i, j, !b) := by
  rw [lett, star_smul, Alg.star_x, Complex.star_def, Complex.conj_ofReal]

theorem isUnitary_lett (hw : Weights E d w N) (b : Bool) : IsUnitary (lett E d b) := by
  cases b
  · have hd : ∀ i, d i ≠ 0 := fun i => (hw.d_pos i).ne'
    constructor
    · intro i j
      have e : ∀ k, lett E d false i k * star (lett E d false j k) =
          ((d i * d j : ℝ) : ℂ) • (w k : ℂ) • (Alg.v E i k * Alg.u E j k) := fun k => by
        rw [star_lett, lett, smul_mul_smul_comm, smul_smul, ← Complex.ofReal_mul,
          ← Complex.ofReal_mul]
        congr 2
        have h1 : w k = (d k * d k)⁻¹ := (inv_eq_of_mul_eq_one_right (hw.d_w k)).symm
        rw [h1]
        change d i / d k * (d j / d k) = _
        rw [div_mul_div_comm, div_eq_mul_inv]
      simp only [e, ← smul_sum, Alg.sum_v_u hw]
      split_ifs with h
      · subst h
        rw [smul_smul, ← Complex.ofReal_mul, hw.d_w, Complex.ofReal_one, one_smul]
      · exact smul_zero _
    · intro i j
      have e : ∀ k, star (lett E d false k i) * lett E d false k j =
          (((d i * d j)⁻¹ : ℝ) : ℂ) • ((d k : ℂ) * (d k : ℂ)) • (Alg.u E k i * Alg.v E k j) :=
        fun k => by
        rw [star_lett, lett, smul_mul_smul_comm, smul_smul, ← Complex.ofReal_mul,
          ← Complex.ofReal_mul, ← Complex.ofReal_mul]
        congr 2
        change d k / d i * (d k / d j) = _
        rw [div_mul_div_comm, div_eq_mul_inv, mul_comm]
      simp only [e, ← smul_sum, Alg.sum_u_v hw]
      split_ifs with h
      · subst h
        rw [smul_smul, ← Complex.ofReal_mul, ← Complex.ofReal_mul,
          inv_mul_cancel₀ (mul_ne_zero (hd i) (hd i)), Complex.ofReal_one, one_smul]
      · exact smul_zero _
  · have : lett E d true = Alg.u E := funext fun i => funext fun j => lett_true i j
    rw [this]
    exact Alg.isUnitary_u

/-- The weights for the other order of the indices. -/
def wt (d w : Fin 3 → ℝ) : Bool → Fin 3 → ℝ
  | true, i => w i
  | false, i => d i * d i

theorem wt_pos (hw : Weights E d w N) (b : Bool) (i : Fin 3) : 0 < wt d w b i := by
  cases b
  · exact mul_pos (hw.d_pos i) (hw.d_pos i)
  · exact hw.w_pos i

theorem weight_lett (hw : Weights E d w N) (b : Bool) (i k : Fin 3) :
    ∑ j, (wt d w b j : ℂ) • (star (lett E d b i j) * lett E d b k j) =
      if i = k then (wt d w b i : ℂ) • 1 else 0 := by
  cases b
  · have hd : ∀ i, d i ≠ 0 := fun i => (hw.d_pos i).ne'
    have e : ∀ j, (wt d w false j : ℂ) • (star (lett E d false i j) * lett E d false k j) =
        ((d i * d k : ℝ) : ℂ) • (Alg.u E i j * Alg.v E k j) := fun j => by
      rw [star_lett, lett, smul_mul_smul_comm, smul_smul, ← Complex.ofReal_mul,
        ← Complex.ofReal_mul]
      congr 2
      change d j * d j * (d i / d j * (d k / d j)) = _
      rw [div_mul_div_comm, mul_div_cancel₀ _ (mul_ne_zero (hd j) (hd j))]
    simp only [e, ← smul_sum, (Alg.rels E).uv]
    split_ifs with h
    · subst h; rfl
    · exact smul_zero _
  · simp only [lett_true, Alg.star_u]
    exact Alg.sum_v_u hw i k

/-! ### Words -/

/-- Index tuples for the words of type `s`. -/
def Idx : List Bool → Type
  | [] => Unit
  | _ :: s => Fin 3 × Idx s

instance : ∀ s, Fintype (Idx s)
  | [] => inferInstanceAs (Fintype Unit)
  | _ :: s => haveI := instFintypeIdx s; inferInstanceAs (Fintype (Fin 3 × Idx s))

instance : ∀ s, DecidableEq (Idx s)
  | [] => inferInstanceAs (DecidableEq Unit)
  | _ :: s => haveI := instDecidableEqIdx s; inferInstanceAs (DecidableEq (Fin 3 × Idx s))

/-- The word of type `s` with row indices `i` and column indices `j`. -/
def wd : (s : List Bool) → Idx s → Idx s → List Gen
  | [], _, _ => []
  | b :: s, i, j => (i.1, j.1, b) :: wd s i.2 j.2

/-- The scaling of an index tuple. -/
def th (d : Fin 3 → ℝ) : (s : List Bool) → Idx s → ℝ
  | [], _ => 1
  | b :: s, i => dd d b i.1 * th d s i.2

theorem th_pos (hw : Weights E d w N) : ∀ s i, 0 < th d s i
  | [], _ => one_pos
  | b :: s, i => mul_pos (dd_pos hw b i.1) (th_pos hw s i.2)

/-- The array of the words of type `s`, rescaled. -/
noncomputable def rep (E : Fin 3 → Fin 3 → Fin 3 → ℝ) (d : Fin 3 → ℝ) :
    (s : List Bool) → Idx s → Idx s → Alg E
  | [] => fun _ _ => 1
  | b :: s => tens (lett E d b) (rep E d s)

theorem rep_eq (s : List Bool) (i j : Idx s) :
    rep E d s i j = ((th d s i / th d s j : ℝ) : ℂ) • val E (wd s i j) := by
  induction s with
  | nil => simp [rep, th, wd, val]
  | cons b s ih =>
    change lett E d b i.1 j.1 * rep E d s i.2 j.2 = _
    rw [ih, lett, smul_mul_smul_comm, ← Complex.ofReal_mul, div_mul_div_comm]
    exact congrArg _ (val_cons _ _).symm

theorem isUnitary_rep (hw : Weights E d w N) : ∀ s, IsUnitary (rep E d s)
  | [] => by
    have : IsUnitary (fun _ _ : Unit => (1 : Alg E)) := ⟨by simp, by simp⟩
    exact this
  | b :: s => (isUnitary_lett hw b).tens (isUnitary_rep hw s)

/-- The weights of an index tuple. -/
def wts (d w : Fin 3 → ℝ) : (s : List Bool) → Idx s → ℝ
  | [], _ => 1
  | b :: s, i => wt d w b i.1 * wts d w s i.2

theorem wts_pos (hw : Weights E d w N) : ∀ s i, 0 < wts d w s i
  | [], _ => one_pos
  | b :: s, i => mul_pos (wt_pos hw b i.1) (wts_pos hw s i.2)

theorem weight_rep (hw : Weights E d w N) (s : List Bool) (i k : Idx s) :
    ∑ j, (wts d w s j : ℂ) • (star (rep E d s i j) * rep E d s k j) =
      if i = k then (wts d w s i : ℂ) • 1 else 0 := by
  induction s with
  | nil =>
    have : i = k := rfl
    change ∑ j : Unit, ((1 : ℝ) : ℂ) • (star (1 : Alg E) * 1) = if i = k then ((1 : ℝ) : ℂ) • 1 else 0
    simp [this]
  | cons b s ih =>
    obtain ⟨i, i'⟩ := i
    obtain ⟨k, k'⟩ := k
    change ∑ j : Fin 3 × Idx s, ((wt d w b j.1 * wts d w s j.2 : ℝ) : ℂ) •
      (star (lett E d b i j.1 * rep E d s i' j.2) * (lett E d b k j.1 * rep E d s k' j.2)) =
      if ((i, i') : Fin 3 × Idx s) = (k, k') then ((wt d w b i * wts d w s i' : ℝ) : ℂ) • 1 else 0
    calc _ = ∑ j', (wts d w s j' : ℂ) • (star (rep E d s i' j') *
            (∑ j, (wt d w b j : ℂ) • (star (lett E d b i j) * lett E d b k j)) *
              rep E d s k' j') := by
          rw [Fintype.sum_prod_type_right]
          refine sum_congr rfl fun j' _ => ?_
          rw [mul_sum, sum_mul, smul_sum]
          refine sum_congr rfl fun j _ => ?_
          rw [star_mul, mul_smul_comm, smul_mul_assoc, smul_smul, Complex.ofReal_mul,
            mul_comm (wt d w b j : ℂ)]
          simp only [mul_assoc]
      _ = _ := by
          rw [weight_lett hw]
          by_cases h : i = k
          · subst h
            simp only [if_true, mul_smul_comm, smul_mul_assoc, mul_one, Prod.mk.injEq, true_and]
            simp only [smul_comm _ (wt d w b i : ℂ), ← smul_sum, ih]
            split_ifs
            · rw [smul_smul, Complex.ofReal_mul]
            · exact smul_zero _
          · simp [h]

/-! ### Joining words -/

/-- Joining index tuples. -/
def app : (s s' : List Bool) → Idx s × Idx s' ≃ Idx (s ++ s')
  | [], s' => Equiv.punitProd (Idx s')
  | _ :: s, s' => (Equiv.prodAssoc _ _ _).trans (Equiv.prodCongr (Equiv.refl _) (app s s'))

theorem wd_app : ∀ (s s' : List Bool) (i j : Idx s × Idx s'),
    wd (s ++ s') (app s s' i) (app s s' j) = wd s i.1 j.1 ++ wd s' i.2 j.2
  | [], _, _, _ => rfl
  | b :: s, s', i, j => congrArg ((i.1.1, j.1.1, b) :: ·) (wd_app s s' (i.1.2, i.2) (j.1.2, j.2))

theorem th_app : ∀ (s s' : List Bool) (i : Idx s × Idx s'),
    th d (s ++ s') (app s s' i) = th d s i.1 * th d s' i.2
  | [], _, _ => (one_mul _).symm
  | b :: s, s', i => by
    have := th_app s s' (i.1.2, i.2)
    change dd d b i.1.1 * th d (s ++ s') (app s s' (i.1.2, i.2)) = dd d b i.1.1 * _ * _
    rw [this, mul_assoc]

theorem rep_app : ∀ (s s' : List Bool) (i j : Idx s × Idx s'),
    rep E d (s ++ s') (app s s' i) (app s s' j) = tens (rep E d s) (rep E d s') i j
  | [], _, _, _ => (one_mul _).symm
  | b :: s, s', i, j => by
    have := rep_app s s' (i.1.2, i.2) (j.1.2, j.2)
    change lett E d b i.1.1 j.1.1 * rep E d (s ++ s') (app s s' (i.1.2, i.2))
      (app s s' (j.1.2, j.2)) = lett E d b i.1.1 j.1.1 * _ * _
    rw [this, mul_assoc]; rfl

/-- The type and the indices of a word. -/
def sig : List Gen → Σ s, Idx s × Idx s
  | [] => ⟨[], (), ()⟩
  | g :: v => ⟨g.2.2 :: (sig v).1, (g.1, (sig v).2.1), (g.2.1, (sig v).2.2)⟩

theorem sig_wd : ∀ (s : List Bool) (i j : Idx s), sig (wd s i j) = ⟨s, i, j⟩
  | [], _, _ => rfl
  | b :: s, i, j => by
    change (⟨b :: (sig (wd s i.2 j.2)).1, (i.1, (sig (wd s i.2 j.2)).2.1),
      (j.1, (sig (wd s i.2 j.2)).2.2)⟩ : Σ s, Idx s × Idx s) = _
    rw [sig_wd s i.2 j.2]
    rfl

theorem wd_sig : ∀ v : List Gen, wd (sig v).1 (sig v).2.1 (sig v).2.2 = v
  | [] => rfl
  | g :: v => congrArg (g :: ·) (wd_sig v)

/-! ### The functional on words -/

/-- The value on a word: an entry of the projection onto the invariant vectors. -/
noncomputable def haarWord (E : Fin 3 → Fin 3 → Fin 3 → ℝ) (d : Fin 3 → ℝ) (v : List Gen) : ℂ :=
  ((th d (sig v).1 (sig v).2.2 / th d (sig v).1 (sig v).2.1 : ℝ) : ℂ) *
    inv (rep E d (sig v).1) (sig v).2.1 (sig v).2.2

theorem haarWord_wd (s : List Bool) (i j : Idx s) :
    haarWord E d (wd s i j) = ((th d s j / th d s i : ℝ) : ℂ) * inv (rep E d s) i j := by
  rw [haarWord, sig_wd]

/-- The value on a product of three words. -/
theorem haarWord_three (hw : Weights E d w N) (s₁ m s₂ : List Bool)
    (i j : Idx s₁ × Idx m × Idx s₂) :
    haarWord E d (wd s₁ i.1 j.1 ++ wd m i.2.1 j.2.1 ++ wd s₂ i.2.2 j.2.2) =
      ((th d s₁ j.1 * (th d m j.2.1 * th d s₂ j.2.2) /
        (th d s₁ i.1 * (th d m i.2.1 * th d s₂ i.2.2)) : ℝ) : ℂ) *
        inv (tens (rep E d s₁) (tens (rep E d m) (rep E d s₂))) i j := by
  let e : Idx s₁ × Idx m × Idx s₂ ≃ Idx (s₁ ++ (m ++ s₂)) :=
    (Equiv.prodCongr (Equiv.refl _) (app m s₂)).trans (app s₁ (m ++ s₂))
  have h1 : ∀ i j, wd (s₁ ++ (m ++ s₂)) (e i) (e j) =
      wd s₁ i.1 j.1 ++ wd m i.2.1 j.2.1 ++ wd s₂ i.2.2 j.2.2 := fun i j => by
    rw [List.append_assoc, ← wd_app m s₂ i.2 j.2]
    exact wd_app s₁ (m ++ s₂) (i.1, app m s₂ i.2) (j.1, app m s₂ j.2)
  have h2 : ∀ i, th d (s₁ ++ (m ++ s₂)) (e i) = th d s₁ i.1 * (th d m i.2.1 * th d s₂ i.2.2) :=
    fun i => by
    rw [← th_app m s₂ i.2]
    exact th_app s₁ (m ++ s₂) (i.1, app m s₂ i.2)
  have h3 : ∀ i j, rep E d (s₁ ++ (m ++ s₂)) (e i) (e j) =
      tens (rep E d s₁) (tens (rep E d m) (rep E d s₂)) i j := fun i j => by
    change rep E d _ (app s₁ (m ++ s₂) (i.1, app m s₂ i.2))
      (app s₁ (m ++ s₂) (j.1, app m s₂ j.2)) = _
    rw [rep_app]
    change _ * rep E d (m ++ s₂) (app m s₂ i.2) (app m s₂ j.2) = _
    rw [rep_app]; rfl
  rw [← h1, haarWord_wd, h2, h2, inv_equiv
    ((isUnitary_rep hw s₁).tens ((isUnitary_rep hw m).tens (isUnitary_rep hw s₂)))
    (isUnitary_rep hw _) e h3]

/-- **The functional respects relations.** If a complex array `t` satisfies `W' t = t W` for the
arrays `W'`, `W` of words of types `m'`, `m`, the values of the functional satisfy the same
relation, between any two words. -/
theorem respects (hw : Weights E d w N) {m' m : List Bool} (t : Idx m' → Idx m → ℂ)
    (ht : ∀ a b, ∑ k, t k b • val E (wd m' a k) = ∑ k, t a k • val E (wd m k b))
    (y z : List Gen) (a : Idx m') (b : Idx m) :
    ∑ k, t k b * haarWord E d (y ++ wd m' a k ++ z) =
      ∑ k, t a k * haarWord E d (y ++ wd m k b ++ z) := by
  obtain ⟨s₁, i₁, j₁, rfl⟩ : ∃ s i j, wd s i j = y := ⟨_, _, _, wd_sig y⟩
  obtain ⟨s₂, i₂, j₂, rfl⟩ : ∃ s i j, wd s i j = z := ⟨_, _, _, wd_sig z⟩
  have hn : ∀ s i, ((th d s i : ℝ) : ℂ) ≠ 0 := fun s i =>
    Complex.ofReal_ne_zero.2 (th_pos hw s i).ne'
  let τ : Idx m' → Idx m → ℂ := fun k b => (th d m' k : ℂ) * t k b * (th d m b : ℂ)⁻¹
  have hτ : ∀ a b, ∑ k, τ k b • rep E d m' a k = ∑ k, τ a k • rep E d m k b := by
    intro a b
    have e := congrArg (fun x => ((th d m' a : ℂ) * (th d m b : ℂ)⁻¹) • x) (ht a b)
    simp only [smul_sum, smul_smul] at e
    simp only [rep_eq, smul_smul, τ]
    refine Eq.trans (sum_congr rfl fun k _ => ?_) (e.trans (sum_congr rfl fun k _ => ?_))
    · congr 1
      rw [Complex.ofReal_div, div_eq_mul_inv]
      linear_combination ((th d m' a : ℂ) * (th d m b : ℂ)⁻¹ * t k b) *
        mul_inv_cancel₀ (hn m' k)
    · congr 1
      rw [Complex.ofReal_div, div_eq_mul_inv]
      linear_combination (-(th d m' a : ℂ) * (th d m b : ℂ)⁻¹ * t a k) *
        mul_inv_cancel₀ (hn m k)
  let T : Idx s₁ × Idx m' × Idx s₂ → Idx s₁ × Idx m × Idx s₂ → ℂ := fun x y =>
    if x.1 = y.1 then (if x.2.2 = y.2.2 then τ x.2.1 y.2.1 else 0) else 0
  have hT := inv_intertwine
    ((isUnitary_rep hw s₁).tens ((isUnitary_rep hw m).tens (isUnitary_rep hw s₂)))
    ((isUnitary_rep hw s₁).tens ((isUnitary_rep hw m').tens (isUnitary_rep hw s₂)))
    (T := T) (fun x y => by
      obtain ⟨x₁, x₂, x₃⟩ := x
      obtain ⟨y₁, y₂, y₃⟩ := y
      have e := congrArg (fun z => rep E d s₁ x₁ y₁ * (z * rep E d s₂ x₃ y₃)) (hτ x₂ y₂)
      simp only [sum_mul, mul_sum, smul_mul_assoc, mul_smul_comm] at e
      simp only [T, tens, Fintype.sum_prod_type, ite_smul, zero_smul, sum_ite_eq, sum_ite_eq',
        sum_ite_irrel, sum_const_zero, mem_univ, if_true]
      exact e) (i₁, a, i₂) (j₁, b, j₂)
  simp only [T, Fintype.sum_prod_type, mul_ite, ite_mul, mul_zero, zero_mul, sum_ite_eq,
    sum_ite_eq', sum_ite_irrel, sum_const_zero, mem_univ, if_true] at hT
  set c : ℂ := (th d s₁ j₁ : ℂ) * (th d s₂ j₂ : ℂ) * (th d s₁ i₁ : ℂ)⁻¹ * (th d s₂ i₂ : ℂ)⁻¹ *
    (th d m b : ℂ) * (th d m' a : ℂ)⁻¹ with hc
  have e := congrArg (fun x => c * x) hT
  simp only [mul_sum] at e
  refine Eq.trans (sum_congr rfl fun k _ => ?_) (e.trans (sum_congr rfl fun k _ => ?_))
  · rw [haarWord_three hw s₁ m' s₂ (i₁, a, i₂) (j₁, k, j₂)]
    simp only [Complex.ofReal_mul, Complex.ofReal_inv, div_eq_mul_inv, mul_inv, τ, hc]
    linear_combination (-(th d s₁ j₁ : ℂ) * (th d s₂ j₂ : ℂ) * (th d s₁ i₁ : ℂ)⁻¹ *
      (th d s₂ i₂ : ℂ)⁻¹ * (th d m' a : ℂ)⁻¹ * (th d m' k : ℂ) * t k b *
      inv (tens (rep E d s₁) (tens (rep E d m') (rep E d s₂))) (i₁, a, i₂) (j₁, k, j₂)) *
      mul_inv_cancel₀ (hn m b)
  · rw [haarWord_three hw s₁ m s₂ (i₁, k, i₂) (j₁, b, j₂)]
    simp only [Complex.ofReal_mul, Complex.ofReal_inv, div_eq_mul_inv, mul_inv, τ, hc]
    linear_combination ((th d s₁ j₁ : ℂ) * (th d s₂ j₂ : ℂ) * (th d s₁ i₁ : ℂ)⁻¹ *
      (th d s₂ i₂ : ℂ)⁻¹ * (th d m k : ℂ)⁻¹ * (th d m b : ℂ) * t a k *
      inv (tens (rep E d s₁) (tens (rep E d m) (rep E d s₂))) (i₁, k, i₂) (j₁, b, j₂)) *
      mul_inv_cancel₀ (hn m' a)

end QOU.QuantumGroup.SUqThree
