import MathlibExt.InvariantFunctionalPositive
import MathlibExt.PresentedFunctional
import QOU.QuantumGroup.SUqThreeHaarWords

set_option autoImplicit false

/-!
# The Haar state of `SU_q(3)` exists and is unique

`exists_haarState`: for every real `q ≠ 0` there is a Haar state on the `*`-algebra `SUq3 q`.
`haarState_unique`: there is at most one, for every tensor `E`.

The construction is algebraic and uses no norm. The value of the state on a word is an entry of the
projection `P` onto the invariant vectors of the array `W` of all words of the same type
(`haarWord`).

* The functional is well defined on the algebra, because `P` is compatible with the four defining
  relations (`respects`, `respects_rel`).
* It is invariant, because `W P = P = P W`.
* It is positive by `InvariantFunctional.Data.nonneg_sum`.

Woronowicz (1987) proves the existence for every compact matrix quantum group, with C*-algebras and
a limit of convolution powers.
-/

namespace QOU.QuantumGroup.SUqThree

open Finset InvariantVectors PresentedFunctional StateOnWords

variable {E : Fin 3 → Fin 3 → Fin 3 → ℝ} {d w N : Fin 3 → ℝ}

/-! ### Extension to the algebra -/

theorem mk_word (v : List Gen) : Alg.mk E (word v) = val E v := by
  rw [word, map_list_prod, List.map_map]; rfl

theorem word_two (g₁ g₂ : Gen) :
    word [g₁, g₂] = FreeAlgebra.ι ℂ g₁ * FreeAlgebra.ι ℂ g₂ := by simp [word]

theorem word_three (g₁ g₂ g₃ : Gen) :
    word [g₁, g₂, g₃] = FreeAlgebra.ι ℂ g₁ * FreeAlgebra.ι ℂ g₂ * FreeAlgebra.ι ℂ g₃ := by
  simp [word, mul_assoc]

theorem val_two (g₁ g₂ : Gen) : val E [g₁, g₂] = Alg.x E g₁ * Alg.x E g₂ := by simp [val]

theorem val_three (g₁ g₂ g₃ : Gen) :
    val E [g₁, g₂, g₃] = Alg.x E g₁ * Alg.x E g₂ * Alg.x E g₃ := by simp [val, mul_assoc]

theorem sum_reverse {M : Type*} [AddCommMonoid M] (F : Fin 3 → Fin 3 → Fin 3 → M) :
    ∑ a, ∑ b, ∑ c, F a b c = ∑ c, ∑ b, ∑ a, F a b c := by
  rw [sum_comm, sum_congr rfl fun b _ => sum_comm, sum_comm]

theorem sum_idx_one {M : Type*} [AddCommMonoid M] (F : Idx [] → M) : ∑ k, F k = F () :=
  Fintype.sum_unique (ι := Unit) F

theorem sum_idx_two {M : Type*} [AddCommMonoid M] (b c : Bool) (F : Idx [b, c] → M) :
    ∑ k, F k = ∑ k₁, ∑ k₂, F (k₁, k₂, ()) := by
  have : ∑ k, F k = ∑ k : Fin 3 × Fin 3 × Unit, F k := rfl
  rw [this, Fintype.sum_prod_type]
  refine sum_congr rfl fun k₁ _ => ?_
  rw [Fintype.sum_prod_type]
  exact sum_congr rfl fun k₂ _ => Fintype.sum_unique _

theorem sum_idx_three {M : Type*} [AddCommMonoid M] (a b c : Bool) (F : Idx [a, b, c] → M) :
    ∑ k, F k = ∑ k₁, ∑ k₂, ∑ k₃, F (k₁, k₂, k₃, ()) := by
  have : ∑ k, F k = ∑ k : Fin 3 × Fin 3 × Fin 3 × Unit, F k := rfl
  rw [this, Fintype.sum_prod_type]
  refine sum_congr rfl fun k₁ _ => ?_
  rw [Fintype.sum_prod_type]
  refine sum_congr rfl fun k₂ _ => ?_
  rw [Fintype.sum_prod_type]
  exact sum_congr rfl fun k₃ _ => Fintype.sum_unique _

/-- The functional is compatible with each defining relation of the algebra. -/
theorem respects_rel (hw : Weights E d w N) (L : FreeAlgebra ℂ Gen → ℂ)
    (ha : ∀ a b, L (a + b) = L a + L b) (hs : ∀ (c : ℂ) a, L (c • a) = c * L a)
    (hL : ∀ v, L (word v) = haarWord E d v) (a b : FreeAlgebra ℂ Gen) (r : Rel E a b)
    (y z : List Gen) : L (word y * a * word z) = L (word y * b * word z) := by
  have h0 : L 0 = 0 := by simpa using hs 0 0
  have hsum : ∀ (s : Finset (Fin 3)) (f : Fin 3 → FreeAlgebra ℂ Gen),
      L (∑ k ∈ s, f k) = ∑ k ∈ s, L (f k) :=
    fun s f => map_sum (AddMonoidHom.mk ⟨L, h0⟩ ha) f s
  have hw3 : ∀ m : List Gen, L (word y * word m * word z) = haarWord E d (y ++ m ++ z) := fun m => by
    rw [← word_append, ← word_append, hL]
  have hw1 : L (word y * 1 * word z) = haarWord E d (y ++ [] ++ z) := hw3 []
  cases r with
  | uv i j =>
    have h := respects hw (m' := [true, false]) (m := [])
      (fun k _ => if k.1 = k.2.1 then 1 else 0) (fun a b => by
        obtain ⟨a₁, a₂, a₃⟩ := a
        simp only [sum_idx_one, sum_idx_two, ite_smul, zero_smul, one_smul, sum_ite_eq, mem_univ,
          if_true, wd, val_two]
        exact ((Alg.rels E).uv a₁ a₂).trans (by simp [val])) y z (i, j, ()) ()
    simp only [sum_idx_one, sum_idx_two, ite_mul, zero_mul, one_mul, sum_ite_eq, mem_univ,
      if_true, wd] at h
    simp only [mul_sum, sum_mul, hsum, gen, ← word_two, hw3, h]
    split_ifs
    · exact hw1.symm
    · rw [mul_zero, zero_mul, h0]
  | vu i j =>
    have h := respects hw (m' := []) (m := [false, true])
      (fun _ k => if k.1 = k.2.1 then 1 else 0) (fun a b => by
        obtain ⟨a₁, a₂, a₃⟩ := b
        simp only [sum_idx_one, sum_idx_two, ite_smul, zero_smul, one_smul, sum_ite_eq, mem_univ,
          if_true, wd, val_two]
        exact (by simp [val] : _ = _).trans ((Alg.rels E).vu a₁ a₂).symm) y z () (i, j, ())
    simp only [sum_idx_one, sum_idx_two, ite_mul, zero_mul, one_mul, sum_ite_eq, mem_univ,
      if_true, wd] at h
    simp only [mul_sum, sum_mul, hsum, gen, ← word_two, hw3, ← h]
    split_ifs
    · exact hw1.symm
    · rw [mul_zero, zero_mul, h0]
  | det i j k =>
    have h := respects hw (m' := [true, true, true]) (m := [])
      (fun k _ => (E k.1 k.2.1 k.2.2.1 : ℂ)) (fun a b => by
        obtain ⟨a₁, a₂, a₃, a₄⟩ := a
        simp only [sum_idx_one, sum_idx_three, wd, val_three]
        exact (Alg.rels E).det a₁ a₂ a₃) y z (i, j, k, ()) ()
    simp only [sum_idx_one, sum_idx_three, wd] at h
    simp only [mul_sum, sum_mul, hsum, gen, ← word_three, mul_smul_comm, smul_mul_assoc, hs, hw3,
      hw1, h]
  | det' i j k =>
    have h := respects hw (m' := [false, false, false]) (m := [])
      (fun k _ => (E k.2.2.1 k.2.1 k.1 : ℂ)) (fun a b => by
        obtain ⟨a₁, a₂, a₃, a₄⟩ := a
        simp only [sum_idx_one, sum_idx_three, wd, val_three]
        exact (sum_reverse _).trans ((Alg.rels E).det' a₃ a₂ a₁)) y z (k, j, i, ()) ()
    simp only [sum_idx_one, sum_idx_three, wd] at h
    simp only [mul_sum, sum_mul, hsum, gen, ← word_three, mul_smul_comm, smul_mul_assoc, hs, hw3,
      hw1]
    rw [← h]
    exact sum_reverse _

/-- The functional on the algebra. -/
theorem exists_haar_functional (hw : Weights E d w N) : ∃ h : Alg E → ℂ,
    (∀ a b, h (a + b) = h a + h b) ∧ (∀ (c : ℂ) a, h (c • a) = c * h a) ∧
      ∀ v, h (val E v) = haarWord E d v := by
  obtain ⟨h, h1, h2, h3⟩ := exists_functional (r := Rel E) (haarWord E d) (respects_rel hw)
  exact ⟨h, h1, h2, fun v => by rw [← mk_word]; exact h3 v⟩

/-! ### The comultiplication on words -/

theorem conv_wd {B : Type*} [AddCommMonoid B] (f : List Gen → List Gen → B) (s : List Bool)
    (i j : Idx s) : conv f (wd s i j) = ∑ k, f (wd s i k) (wd s k j) := by
  induction s generalizing f with
  | nil => exact (sum_idx_one (fun k => f (wd [] i k) (wd [] k j))).symm
  | cons b s ih =>
    have : ∑ k, f (wd (b :: s) i k) (wd (b :: s) k j) =
        ∑ k : Fin 3 × Idx s, f (wd (b :: s) i k) (wd (b :: s) k j) := rfl
    rw [this, Fintype.sum_prod_type]
    exact sum_congr rfl fun k _ => ih _ i.2 j.2

theorem conv_append {B : Type*} [AddCommMonoid B] (f : List Gen → List Gen → B)
    (v v' : List Gen) :
    conv f (v ++ v') = conv (fun a b => conv (fun a' b' => f (a ++ a') (b ++ b')) v') v := by
  induction v generalizing f with
  | nil => rfl
  | cons g v ih => simp only [List.cons_append, conv, ih]

theorem conv_sum {B : Type*} [AddCommMonoid B] (f : Fin 3 → List Gen → List Gen → B)
    (v : List Gen) : conv (fun a b => ∑ k, f k a b) v = ∑ k, conv (f k) v := by
  induction v generalizing f with
  | nil => rfl
  | cons g v ih =>
    simp only [conv, ih]
    exact sum_comm

/-- The adjoint of a word. -/
def flipw (v : List Gen) : List Gen := (v.map fun g => (g.1, g.2.1, !g.2.2)).reverse

theorem star_val (v : List Gen) : star (val E v) = val E (flipw v) := by
  induction v with
  | nil => simp [flipw, val]
  | cons g v ih =>
    have h : flipw (g :: v) = flipw v ++ [(g.1, g.2.1, !g.2.2)] := by simp [flipw]
    have h2 : ∀ a b : List Gen, val E (a ++ b) = val E a * val E b := fun a b => by simp [val]
    have h3 : star (Alg.x E g) = Alg.x E (g.1, g.2.1, !g.2.2) := Alg.star_x g.1 g.2.1 g.2.2
    rw [val_cons, star_mul, ih, h, h2, h3]
    simp [val]

theorem conv_flipw {B : Type*} [AddCommMonoid B] (f : List Gen → List Gen → B) (v : List Gen) :
    conv f (flipw v) = conv (fun a b => f (flipw a) (flipw b)) v := by
  induction v generalizing f with
  | nil => rfl
  | cons g v ih =>
    have h : ∀ (g : Gen) v, flipw (g :: v) = flipw v ++ [(g.1, g.2.1, !g.2.2)] := by simp [flipw]
    rw [h, conv_append, ih]
    simp only [conv, conv_sum, h]

theorem conv_star_mul {B : Type*} [AddCommMonoid B] (f : List Gen → List Gen → B)
    (s s' : List Bool) (i j : Idx s) (k l : Idx s') :
    conv f (flipw (wd s i j) ++ wd s' k l) = ∑ m, ∑ n,
      f (flipw (wd s i m) ++ wd s' k n) (flipw (wd s m j) ++ wd s' n l) := by
  rw [conv_append, conv_flipw, conv_wd]
  exact sum_congr rfl fun m _ => conv_wd _ s' k l

theorem val_append (a b : List Gen) : val E (a ++ b) = val E a * val E b := by simp [val]

theorem star_rep_mul (s s' : List Bool) (i j : Idx s) (k l : Idx s') :
    star (rep E d s i j) * rep E d s' k l =
      ((th d s i / th d s j * (th d s' k / th d s' l) : ℝ) : ℂ) •
        val E (flipw (wd s i j) ++ wd s' k l) := by
  rw [rep_eq, rep_eq, star_smul, star_val, Complex.star_def, Complex.conj_ofReal,
    smul_mul_smul_comm, val_append, Complex.ofReal_mul]

/-! ### Existence -/

theorem ratio (hw : Weights E d w N) (s : List Bool) (i m j : Idx s) :
    th d s i / th d s m * (th d s m / th d s j) = th d s i / th d s j :=
  div_mul_div_cancel₀ (th_pos hw s m).ne'

/-- **Existence of the Haar state**, for every tensor with weights. -/
theorem exists_isHaarState (hw : Weights E d w N) : ∃ h : Alg E → ℂ, IsHaarState h := by
  obtain ⟨h, ha, hs, hv⟩ := exists_haar_functional hw
  have hn : ∀ s i, th d s i ≠ 0 := fun s i => (th_pos hw s i).ne'
  have hP : ∀ s i j, h (val E (wd s i j)) =
      ((th d s j / th d s i : ℝ) : ℂ) * inv (rep E d s) i j := fun s i j => by
    rw [hv, haarWord_wd]
  have h1 : h 1 = 1 := by
    have e : h (val E (wd [] () ())) = _ := hP [] () ()
    have e2 : inv (rep E d []) () () = 1 := by
      have := inv_trivial (A := Alg E) () ()
      simp only [if_true] at this
      exact this
    rw [e2] at e
    simpa [val, wd, th] using e
  have hleft : ∀ v, conv (fun a b => h (val E b) • val E a) v = h (val E v) • 1 := by
    intro v
    obtain ⟨s, i, j, rfl⟩ : ∃ s i j, wd s i j = v := ⟨_, _, _, wd_sig v⟩
    rw [conv_wd]
    have e := congrArg (((th d s j / th d s i : ℝ) : ℂ) • ·) (sum_inv_right (rep E d s) i j)
    simp only [smul_sum, smul_smul] at e
    rw [hP, ← e]
    refine sum_congr rfl fun k _ => ?_
    rw [hP, rep_eq, smul_smul]
    congr 1
    have : th d s j / th d s k = th d s j / th d s i * (th d s i / th d s k) :=
      (ratio hw s j i k).symm
    rw [this, Complex.ofReal_mul]; ring
  have hright : ∀ v, conv (fun a b => h (val E a) • val E b) v = h (val E v) • 1 := by
    intro v
    obtain ⟨s, i, j, rfl⟩ : ∃ s i j, wd s i j = v := ⟨_, _, _, wd_sig v⟩
    rw [conv_wd]
    have e := congrArg (((th d s j / th d s i : ℝ) : ℂ) • ·)
      (sum_inv_left (isUnitary_rep hw s) i j)
    simp only [smul_sum, smul_smul] at e
    rw [hP, ← e]
    refine sum_congr rfl fun k _ => ?_
    rw [hP, rep_eq, smul_smul]
    congr 1
    have : th d s k / th d s i = th d s j / th d s i * (th d s k / th d s j) := by
      rw [mul_comm, ratio hw s k j i]
    rw [this, Complex.ofReal_mul]; ring
  have hpos : ∀ a, 0 ≤ (h (star a * a)).re ∧ (h (star a * a)).im = 0 := by
    intro a
    obtain ⟨n, c, v, e⟩ := exists_words (r := Rel E) a
    let σ : Fin n → List Bool := fun t => (sig (v t)).1
    let i : ∀ t, Idx (σ t) := fun t => (sig (v t)).2.1
    let j : ∀ t, Idx (σ t) := fun t => (sig (v t)).2.2
    have data := InvariantFunctional.Data.block (h := InvariantFunctional.lin h ha hs)
      (W := fun t => rep E d (σ t)) (ρ := fun t => wts d w (σ t)) h1
      (fun t => (isUnitary_rep hw _).uv) (fun t => wts_pos hw _) (fun t => weight_rep hw _)
      (fun t t' i j k l => by
        change ∑ m, ∑ n, h (star (rep E d (σ t) i m) * rep E d (σ t') k n) •
          (star (rep E d (σ t) m j) * rep E d (σ t') n l) =
          h (star (rep E d (σ t) i j) * rep E d (σ t') k l) • 1
        have e := congrArg (((th d (σ t) i / th d (σ t) j *
          (th d (σ t') k / th d (σ t') l) : ℝ) : ℂ) • ·)
          (hright (flipw (wd (σ t) i j) ++ wd (σ t') k l))
        simp only [conv_star_mul, smul_sum, smul_smul] at e
        simp only [star_rep_mul, hs, smul_smul]
        rw [← e]
        refine sum_congr rfl fun m _ => sum_congr rfl fun n _ => ?_
        congr 1
        rw [← ratio hw (σ t) i m j, ← ratio hw (σ t') k n l]
        push_cast; ring)
      (fun t t' i j k l => by
        change ∑ m, ∑ n, h (star (rep E d (σ t) m j) * rep E d (σ t') n l) •
          (star (rep E d (σ t) i m) * rep E d (σ t') k n) =
          h (star (rep E d (σ t) i j) * rep E d (σ t') k l) • 1
        have e := congrArg (((th d (σ t) i / th d (σ t) j *
          (th d (σ t') k / th d (σ t') l) : ℝ) : ℂ) • ·)
          (hleft (flipw (wd (σ t) i j) ++ wd (σ t') k l))
        simp only [conv_star_mul, smul_sum, smul_smul] at e
        simp only [star_rep_mul, hs, smul_smul]
        rw [← e]
        refine sum_congr rfl fun m _ => sum_congr rfl fun n _ => ?_
        congr 1
        rw [← ratio hw (σ t) i m j, ← ratio hw (σ t') k n l]
        push_cast; ring)
    have e2 : a = ∑ t, (c t * ((th d (σ t) (j t) / th d (σ t) (i t) : ℝ) : ℂ)) •
        rep E d (σ t) (i t) (j t) := by
      rw [e]
      refine sum_congr rfl fun t _ => ?_
      have e3 : RingQuot.mkAlgHom ℂ (Rel E) (word (v t)) = val E (v t) := mk_word (v t)
      have e4 : wd (σ t) (i t) (j t) = v t := wd_sig (v t)
      rw [rep_eq, e4, smul_smul, mul_assoc, ← Complex.ofReal_mul, ratio hw,
        div_self (hn _ _), Complex.ofReal_one, mul_one]
      exact congrArg (c t • ·) e3
    rw [e2]
    exact data.nonneg_sum _ i j
  exact ⟨h, { add := ha, smul := hs, one := h1, im_eq := fun a => (hpos a).2,
              nonneg := fun a => (hpos a).1, left := hleft, right := hright }⟩

/-- **The Haar state of `SU_q(3)` exists**, for every real `q ≠ 0`. -/
theorem exists_haarState {q : ℝ} (hq : q ≠ 0) : ∃ h : SUq3 q → ℂ, IsHaarState h :=
  exists_isHaarState (weights_epsq hq)

/-- **There is at most one Haar state.** -/
theorem haarState_unique {h h' : Alg E → ℂ} (hh : IsHaarState h) (hh' : IsHaarState h') :
    h = h' := by
  have key : ∀ v, h (val E v) = h' (val E v) := by
    intro v
    have hz : ∀ {h : Alg E → ℂ}, IsHaarState h → h 0 = 0 := fun hh => by simpa using hh.smul 0 0
    have e1 := map_conv (AddMonoidHom.mk ⟨h', hz hh'⟩ hh'.add)
      (fun a b => h (val E b) • val E a) v
    have e2 := map_conv (AddMonoidHom.mk ⟨h, hz hh⟩ hh.add)
      (fun a b => h' (val E a) • val E b) v
    rw [hh.left] at e1
    rw [hh'.right] at e2
    change h' (h (val E v) • 1) = conv (fun a b => h' (h (val E b) • val E a)) v at e1
    change h (h' (val E v) • 1) = conv (fun a b => h (h' (val E a) • val E b)) v at e2
    simp only [hh'.smul, hh'.one, mul_one] at e1
    simp only [hh.smul, hh.one, mul_one] at e2
    rw [e1, e2]
    simp only [mul_comm]
  funext a
  obtain ⟨n, c, v, e⟩ := exists_words (r := Rel E) a
  have e3 : ∀ t, RingQuot.mkAlgHom ℂ (Rel E) (word (v t)) = val E (v t) := fun t => mk_word (v t)
  have e4 : a = ∑ t, c t • val E (v t) := e.trans (sum_congr rfl fun t _ => congrArg _ (e3 t))
  rw [e4, hh.toIsState.sum, hh'.toIsState.sum]
  exact sum_congr rfl fun t _ => by rw [hh.smul, hh'.smul, key]

end QOU.QuantumGroup.SUqThree
