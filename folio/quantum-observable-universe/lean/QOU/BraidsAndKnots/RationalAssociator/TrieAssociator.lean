import QOU.BraidsAndKnots.RationalAssociator.WordTrie
import QOU.BraidsAndKnots.RationalAssociator.NaturalDenominators
import QOU.BraidsAndKnots.RationalAssociator.AssociatorInduction
import QOU.BraidsAndKnots.RationalAssociator.GroupLikeK
import QOU.BraidsAndKnots.RationalAssociator.Homogeneity
import QOU.BraidsAndKnots.RationalAssociator.ExpHalfTrunc

/-!
# The associator equations as finite tests

Bean `qou-rat8`. A tree `φ : T2` (`WordTrie.lean`) with `φ = d · Φ` (`Rep d φ Φ`) turns each
associator equation for `Φ ∈ ℚ⟨X, Y⟩` modulo words of length `N` into one Boolean test on `φ`:

* `invTest` gives inversion, `inv512_of_test`;
* `hexTest` gives the hexagon for `expHalfTrunc N`, `hexagon_of_test`;
* `pentTest` gives the pentagon, `pentagon_sub_mem` (modulo `Fil M N` in every `U4 M`) and
  `pentagon_of_test`; when `Φ` is even, the test at `N` gives the pentagon modulo `N + 1` for `N`
  odd, `pentagon_of_test_even`;
* `glTest` gives group-likeness, `GL_of_test`.

## Why the pentagon test is small

`Φ(a, b)` does not change when an element commuting with `a` and `b` is added to `a`
(`T2.ev_shift`). Put `s = t₁₄ + t₂₄ + t₃₄`. Then `t₁₃ + t₂₃ + s` commutes with `t₁₃ + t₂₃` and with
`t₃₄`, and `t₁₂ + t₁₃ + s` commutes with `t₁₂ + t₁₃` and with `t₂₄ + t₃₄`. So the pentagon reads

  `Φ(t₁₂, t₂₃ + t₂₄) Φ(−s, t₃₄) = Φ(t₂₃, t₃₄) Φ(−s, t₂₄ + t₃₄) Φ(t₁₂, t₂₃)`,

which involves only `t₁₂, t₂₃` and the free letters `t₁₄, t₂₄, t₃₄`: the generator `t₁₃` is gone,
and two of the five factors live in the free algebra on three letters. The hexagon reduces in the
same way to two free letters, since `t₁₂ + t₁₃ + t₂₃` is central in three strands.
-/

namespace QOU.BraidsAndKnots.RationalAssociator.Trie

open TensorProduct Friedrichs Natural

local notation "F2" => FreeAlgebra ℚ (Fin 2)

/-- `φ` is the tree of `d · Φ`. -/
def Rep (d : ℕ) (φ : T2) (Φ : F2) : Prop :=
  ∀ {R : Type} [Ring R] [Algebra ℚ R] (a b : R), T2.ev a b φ = (d : ℚ) • eval a b Φ

/-! ### Building the tree of an integer polynomial -/

/-- One word with coefficient `p − m`. -/
def ins (p m : ℕ) : List (Fin 2) → T2
  | [] => .n p m .z .z
  | i :: w => if i.val == 0 then .n 0 0 (ins p m w) .z else .n 0 0 .z (ins p m w)

/-- `k` times an integer polynomial. -/
noncomputable def ofL (k : ℕ) : List (ℤ × String) → T2
  | [] => .z
  | (c, s) :: L => T2.add (ins (k * c.toNat) (k * (-c).toNat)
      (s.toList.map fun c => if c = 'X' then 0 else 1)) (ofL k L)

section
variable {R : Type*} [Ring R] [Algebra ℚ R] (a b : R)

theorem ev_ins (p m : ℕ) (w : List (Fin 2)) :
    T2.ev a b (ins p m w) = ((p : R) - (m : R)) * eval a b (word w) := by
  induction w with
  | nil => simp [ins, T2.ev_n, word]
  | cons i w ih =>
    have e : ∀ x : R, x * (((p : R) - m) * eval a b (word w)) =
        ((p : R) - m) * (x * eval a b (word w)) := fun x => by
      rw [← mul_assoc, ((Nat.cast_commute p x).sub_left (Nat.cast_commute m x)).symm.eq, mul_assoc]
    have hw : word (i :: w) = FreeAlgebra.ι ℚ i * word w := by simp [word]
    rw [hw, map_mul]
    fin_cases i
    · simp only [ins]; simp [T2.ev_n, ih, e]
    · simp only [ins]; simp [T2.ev_n, ih, e]

theorem ev_ofL (k : ℕ) (L : List (ℤ × String)) :
    T2.ev a b (ofL k L) = (k : ℚ) • eval a b (ofInt L) := by
  induction L with
  | nil => simp [ofL, ofInt]
  | cons x L ih =>
    obtain ⟨c, s⟩ := x
    have hc : ((c.toNat : ℕ) : R) - (((-c).toNat : ℕ) : R) = (c : R) := by
      have : ((c.toNat : ℤ) - ((-c).toNat : ℤ)) = c := by omega
      exact_mod_cast congrArg (Int.cast : ℤ → R) this
    have h1 : ofInt ((c, s) :: L) = c • wordS s + ofInt L := by simp [ofInt]
    rw [ofL, T2.ev_add, ih, ev_ins, h1, map_add, smul_add, map_zsmul]
    congr 1
    rw [Nat.cast_mul, Nat.cast_mul, ← mul_sub, hc, Nat.cast_smul_eq_nsmul, nsmul_eq_mul,
      zsmul_eq_mul, mul_assoc]
    rfl

end

/-! ### The exponential -/

/-- `Σ_k c_k x^k`. -/
def pw : List ℕ → T2
  | [] => .z
  | c :: l => .n c 0 (pw l) .z

/-- `e` lists the coefficients of `e₀ · exp(x/2)` below degree `N`. -/
def RepExp (e0 : ℕ) (e : List ℕ) (N : ℕ) : Prop :=
  ∀ {R : Type} [Ring R] [Algebra ℚ R] (x y : R),
    T2.ev x y (pw e) = (e0 : ℚ) • eval x 0 (expHalfTrunc N)

/-! ### The tests -/

open T3 in
/-- Left multiplication by `−(x + y)`. -/
noncomputable def opN (v : T3) : T3 := neg (add (opX v) (opY v))

/-- Left multiplication by `y + a₁`. -/
noncomputable def opQ1 (v : T3) : T3 := T3.add (T3.opQ v) (.n .z .z v .z)

/-- Left multiplication by `a₂`. -/
def opA2 (v : T3) : T3 := .n .z .z .z v

/-- Left multiplication by `a₁ + a₂`. -/
def opA12 (v : T3) : T3 := .n .z .z v v

/-- Left multiplication by `a₀`. -/
def opA0 (v : T3) : T3 := .n .z v .z .z

/-- Left multiplication by `a₁`. -/
def opA1 (v : T3) : T3 := .n .z .z v .z

open T3 in
/-- `φ(x, y) φ(y, x) = d²`. -/
noncomputable def invTest (N d : ℕ) (φ : T2) : Bool :=
  isZ (sub (act opX opY N φ (act opY opX N φ one)) (smulT (d * d) 0 N one))

open T3 in
/-- `d³ e₀ · E(x + y) = φ(x, −x−y) E(x) φ(y, x) E(y) φ(−x−y, y)`. -/
noncomputable def hexTest (N d e0 : ℕ) (φ E : T2) : Bool :=
  isZ (sub (smulT (d * d * d * e0) 0 N (act (fun v => add (opX v) (opY v)) opX N E one))
    (act opX opN N φ (act opX opX N E (act opY opX N φ (act opY opX N E (act opN opY N φ one))))))

open T3 in
/-- The pentagon without `t₁₃`. -/
noncomputable def pentTest (N d : ℕ) (φ : T2) : Bool :=
  isZ (sub (smulT d 0 N (act opP opQ1 N φ (act opS opA2 N φ one)))
    (act opQ opA2 N φ (act opS opA12 N φ (act opP opQ N φ one))))

open T3 in
/-- `d · φ(X⊗1 + 1⊗X, Y⊗1 + 1⊗Y) = φ(X⊗1, Y⊗1) φ(1⊗X, 1⊗Y)`. -/
noncomputable def glTest (N d : ℕ) (φ : T2) : Bool :=
  isZ (sub (smulT d 0 N (act (fun v => add (opX v) (opA0 v)) (fun v => add (opY v) (opA1 v))
    N φ one)) (act opX opY N φ (act opA0 opA1 N φ one)))

/-! ### Soundness: the operations -/

section Ops
variable {R : Type*} [Ring R] (a0 a1 a2 x y : R)

local notation "ε" => T3.ev a0 a1 a2 x y

theorem ev_opA0 (v : T3) : ε (opA0 v) = a0 * ε v := by
  simp [opA0, T3.ev_n]

theorem ev_opA1 (v : T3) : ε (opA1 v) = a1 * ε v := by
  simp [opA1, T3.ev_n]

theorem ev_opA2 (v : T3) : ε (opA2 v) = a2 * ε v := by
  simp [opA2, T3.ev_n]

theorem ev_opA12 (v : T3) : ε (opA12 v) = (a1 + a2) * ε v := by
  simp [opA12, T3.ev_n, add_mul]

end Ops

/-! ### Soundness of the pentagon test -/

section Pentagon
variable {R : Type} [Ring R] [Algebra ℚ R] {F : ℕ → AddSubgroup R}

/-- **The pentagon test is sound**: in any filtered `ℚ`-algebra, at any four-strand family in
`F 1`, the two sides of the pentagon, times `d³`, agree modulo `F N`. -/
theorem pentagon_of_filt (hF : Filt F) {t12 t13 t14 t23 t24 t34 : R}
    (h : DK4 t12 t13 t14 t23 t24 t34) (m12 : t12 ∈ F 1) (m14 : t14 ∈ F 1) (m23 : t23 ∈ F 1)
    (m24 : t24 ∈ F 1) (m34 : t34 ∈ F 1) {N d : ℕ} {φ : T2} {Φ : F2} (hφ : Rep d φ Φ)
    (hs : T2.noShift φ = true) (ht : pentTest N d φ = true) :
    ((d : ℚ) ^ 3) • (eval t12 (t23 + t24) Φ * eval (t13 + t23) t34 Φ -
      eval t23 t34 Φ * eval (t12 + t13) (t24 + t34) Φ * eval t12 t23 Φ) ∈ F N := by
  have hφ' : ∀ a b : R, T2.ev a b φ = (d : ℚ) • eval a b Φ := fun a b => hφ a b
  set s := t14 + t24 + t34 with hsdef
  have ms : -s ∈ F 1 := neg_mem (add_mem (add_mem m14 m24) m34)
  -- left multiplications
  have hP : ∀ v, T3.ev t14 t24 t34 t12 t23 (T3.opP v) = t12 * T3.ev t14 t24 t34 t12 t23 v := by
    refine T3.ev_opP _ _ _ _ _ ?_ ?_ h.f12_34
    · have := h.n14_2.eq; rw [mul_add, add_mul] at this
      rw [sub_eq_sub_iff_add_eq_add, ← this]; abel
    · have := h.n24_1.eq; rw [mul_add, add_mul] at this
      rw [sub_eq_sub_iff_add_eq_add, ← this]; abel
  have hQ : ∀ v, T3.ev t14 t24 t34 t12 t23 (T3.opQ v) = t23 * T3.ev t14 t24 t34 t12 t23 v := by
    refine T3.ev_opQ _ _ _ _ _ h.f14_23.symm ?_ ?_
    · have := h.n24_3.eq; rw [mul_add, add_mul] at this
      rw [sub_eq_sub_iff_add_eq_add, ← this]; abel
    · have := h.n34_2.eq; rw [mul_add, add_mul] at this
      rw [sub_eq_sub_iff_add_eq_add, ← this]; abel
  have hS := T3.ev_opS t14 t24 t34 t12 t23
  have hQ1 : ∀ v, T3.ev t14 t24 t34 t12 t23 (opQ1 v) =
      (t23 + t24) * T3.ev t14 t24 t34 t12 t23 v := by
    intro v
    rw [opQ1, T3.ev_add, hQ]; simp [T3.ev_n, add_mul]
  have h2 := ev_opA2 t14 t24 t34 t12 t23
  have h12 := ev_opA12 t14 t24 t34 t12 t23
  have one' := T3.ev_one t14 t24 t34 t12 t23
  -- the two shifts
  have c13s : Commute t13 s := by
    rw [hsdef, show t14 + t24 + t34 = t14 + t34 + t24 by abel]
    exact h.n13_4.add_right h.f13_24
  have c23s : Commute t23 s := by
    rw [hsdef, add_assoc]; exact h.f14_23.symm.add_right h.n23_4
  have c12s : Commute t12 s := h.n12_4.add_right h.f12_34
  have sh1 : T2.ev (t13 + t23) t34 φ = T2.ev (-s) t34 φ := by
    have e : t13 + t23 = -s + (t13 + t23 + s) := by abel
    rw [e]
    refine T2.ev_shift _ _ hs ?_ ?_
    · exact (((c13s.add_left c23s).add_left (Commute.refl s))).neg_right
    · rw [show t13 + t23 + s = (t13 + t14) + (t23 + t24) + t34 by rw [hsdef]; abel]
      exact ((h.n34_1.symm.add_left h.n34_2.symm).add_left (Commute.refl _))
  have sh2 : T2.ev (t12 + t13) (t24 + t34) φ = T2.ev (-s) (t24 + t34) φ := by
    have e : t12 + t13 = -s + (t12 + t13 + s) := by abel
    rw [e]
    refine T2.ev_shift _ _ hs ?_ ?_
    · exact (((c12s.add_left c13s).add_left (Commute.refl s))).neg_right
    · rw [show t12 + t13 + s = (t12 + t13 + t14) + (t24 + t34) by rw [hsdef]; abel]
      refine Commute.add_left (Commute.add_right ?_ ?_) (Commute.refl _)
      · rw [show t12 + t13 + t14 = t12 + t14 + t13 by abel]
        exact h.n24_1.symm.add_left h.f13_24
      · rw [show t12 + t13 + t14 = t13 + t14 + t12 by abel]
        exact h.n34_1.symm.add_left h.f12_34
  -- the four nontrivial products
  have m23' : t23 + t24 ∈ F 1 := add_mem m23 m24
  have m12' : t24 + t34 ∈ F 1 := add_mem m24 m34
  have ms' : -(t14 + t24 + t34) ∈ F 1 := ms
  have A := @T3.ev_act R _ F hF t14 t24 t34 t12 t23 m14 m24 m34 m12 m23
  have l1 := A ms' m34 hS h2 N φ T3.one
  have l2 := hF.comp (A m12 m23' hP hQ1 N φ (T3.act T3.opS opA2 N φ T3.one)) l1
  have r1 := A m12 m23 hP hQ N φ T3.one
  have r2 := hF.comp (A ms' m12' hS h12 N φ (T3.act T3.opP T3.opQ N φ T3.one)) r1
  have r3 := hF.comp (A m23 m34 hQ h2 N φ
    (T3.act T3.opS opA12 N φ (T3.act T3.opP T3.opQ N φ T3.one))) r2
  have l3 := T3.ev_smulT hF m14 m24 m34 m12 m23 d 0 N
    (T3.act T3.opP opQ1 N φ (T3.act T3.opS opA2 N φ T3.one))
  have l4 := hF.comp l3 l2
  have hz := T3.ev_isZ t14 t24 t34 t12 t23 ht
  rw [T3.ev_sub, sub_eq_zero] at hz
  rw [hz] at l4
  have key := sub_mem r3 l4
  rw [one', ← hsdef, ← sh1, ← sh2] at key
  simp only [hφ'] at key
  convert key using 1
  have ed : ((d : R) - ((0 : ℕ) : R)) = (d : ℚ) • (1 : R) := by
    rw [Nat.cast_smul_eq_nsmul]; simp
  rw [ed]
  simp only [smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul, smul_sub, mul_assoc]
  rw [show (d : ℚ) ^ 3 = d * (d * d) by ring]
  abel

end Pentagon

/-- The word filtration of `U4 M`. -/
theorem filt_Fil (M : ℕ) : Filt fun i => (Fil M i).toAddSubgroup :=
  ⟨mem_Fil_zero, fun hx hy => mul_mem_Fil' rfl hx hy⟩

/-- The pentagon defect of `Φ` in `U4 M` has only words of length `≥ N`. -/
theorem pentagon_sub_mem (M : ℕ) {N d : ℕ} (hd : d ≠ 0) {φ : T2} {Φ : F2} (hφ : Rep d φ Φ)
    (hs : T2.noShift φ = true) (ht : pentTest N d φ = true) :
    eval (t M 0) (t M 3 + t M 4) Φ * eval (t M 1 + t M 3) (t M 5) Φ -
      eval (t M 3) (t M 5) Φ * eval (t M 0 + t M 1) (t M 4 + t M 5) Φ * eval (t M 0) (t M 3) Φ ∈
        Fil M N := by
  have h := pentagon_of_filt (filt_Fil M) (dk4 M) (t_mem_Fil_one _) (t_mem_Fil_one _)
    (t_mem_Fil_one _) (t_mem_Fil_one _) (t_mem_Fil_one _) hφ hs ht
  have hd' : ((d : ℚ) ^ 3) ≠ 0 := by positivity
  exact (Submodule.smul_mem_iff _ hd').1 h

/-- **The pentagon modulo `N`** from one finite test. -/
theorem pentagon_of_test {N d : ℕ} (hd : d ≠ 0) {φ : T2} {Φ : F2} (hφ : Rep d φ Φ)
    (hs : T2.noShift φ = true) (ht : pentTest N d φ = true) :
    Pentagon Φ (t N 0) (t N 1) (t N 3) (t N 4) (t N 5) :=
  sub_eq_zero.1 (eq_zero_of_mem_Fil (pentagon_sub_mem N hd hφ hs ht))

/-- The scaling `t ↦ −t` acts on `Fil M k` as `(−1)^k` modulo `Fil M (k + 1)`. -/
theorem scU_neg_sub_mem {M k : ℕ} {X : U4 M} (hX : X ∈ Fil M k) :
    scU M (-1) X - (-1 : ℚ) ^ k • X ∈ Fil M (k + 1) := by
  unfold Fil at hX
  induction hX using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨w, hw, rfl⟩ := hx
    rw [scU_word]
    rcases eq_or_lt_of_le hw with h | h
    · rw [h, sub_self]; exact zero_mem _
    · exact sub_mem (Submodule.smul_mem _ _ (word_mem_Fil w h))
        (Submodule.smul_mem _ _ (word_mem_Fil w h))
  | zero => simp
  | add a b _ _ ha hb =>
    convert add_mem ha hb using 1
    rw [map_add, smul_add]; abel
  | smul r a _ ha =>
    convert Submodule.smul_mem _ r ha using 1
    rw [map_smul, smul_sub, smul_comm]

/-- **Even `Φ`, one degree for free.** If `Φ(−X, −Y) = Φ(X, Y)` and `N` is odd, the test at `N`
gives the pentagon modulo `N + 1`: the defect has even degree, so its degree-`N` part is zero. -/
theorem pentagon_of_test_even {N d : ℕ} (hN : Odd N) (hd : d ≠ 0) {φ : T2} {Φ : F2}
    (hφ : Rep d φ Φ) (hs : T2.noShift φ = true) (ht : pentTest N d φ = true)
    (ha : T2.isZ (T2.sub (T2.alt φ) φ) = true) :
    Pentagon Φ (t (N + 1) 0) (t (N + 1) 1) (t (N + 1) 3) (t (N + 1) 4) (t (N + 1) 5) := by
  have hd' : (d : ℚ) ≠ 0 := by positivity
  have hev : ∀ a b : U4 (N + 1), eval (-a) (-b) Φ = eval a b Φ := by
    intro a b
    have h0 := T2.ev_isZ a b ha
    rw [T2.ev_sub, T2.ev_alt, hφ, hφ] at h0
    exact (IsUnit.mk0 _ hd').smul_left_cancel.1 (sub_eq_zero.1 h0)
  have n1 : ∀ z : U4 (N + 1), (-1 : ℚ) • z = -z := fun z => neg_one_smul ℚ z
  have hm := pentagon_sub_mem (N + 1) hd hφ hs ht
  have hsc := scU_neg_sub_mem hm
  refine sub_eq_zero.1 ?_
  set X := eval (t (N + 1) 0) (t (N + 1) 3 + t (N + 1) 4) Φ *
      eval (t (N + 1) 1 + t (N + 1) 3) (t (N + 1) 5) Φ -
    eval (t (N + 1) 3) (t (N + 1) 5) Φ *
      eval (t (N + 1) 0 + t (N + 1) 1) (t (N + 1) 4 + t (N + 1) 5) Φ *
        eval (t (N + 1) 0) (t (N + 1) 3) Φ with hXdef
  have hX : scU (N + 1) (-1) X = X := by
    rw [hXdef]
    simp only [map_sub, map_mul, map_eval, map_add, scU_t, n1, ← neg_add, hev]
  rw [hX, hN.neg_one_pow, n1, sub_neg_eq_add, ← two_smul ℚ] at hsc
  exact eq_zero_of_mem_Fil ((Submodule.smul_mem_iff _ two_ne_zero).1 hsc)

/-! ### Soundness of the inversion and hexagon tests -/

section TwoLetters
variable {R : Type} [Ring R] [Algebra ℚ R] {F : ℕ → AddSubgroup R}

theorem inversion_of_filt (hF : Filt F) {x y : R} (mx : x ∈ F 1) (my : y ∈ F 1) {N d : ℕ}
    {φ : T2} {Φ : F2} (hφ : Rep d φ Φ) (ht : invTest N d φ = true) :
    ((d : ℚ) * d) • (eval x y Φ * eval y x Φ - 1) ∈ F N := by
  have hφ' : ∀ a b : R, T2.ev a b φ = (d : ℚ) • eval a b Φ := fun a b => hφ a b
  have m0 : (0 : R) ∈ F 1 := zero_mem _
  have hX := T3.ev_opX (0 : R) 0 0 x y (Commute.zero_right _) (Commute.zero_right _)
    (Commute.zero_right _)
  have hY := T3.ev_opY (0 : R) 0 0 x y (Commute.zero_right _) (Commute.zero_right _)
    (Commute.zero_right _)
  have A := @T3.ev_act R _ F hF 0 0 0 x y m0 m0 m0 mx my
  have l := hF.comp (A mx my hX hY N φ (T3.act T3.opY T3.opX N φ T3.one))
    (A my mx hY hX N φ T3.one)
  have r := T3.ev_smulT hF m0 m0 m0 mx my (d * d) 0 N T3.one
  have hz := T3.ev_isZ 0 0 0 x y ht
  rw [T3.ev_sub, sub_eq_zero] at hz
  rw [hz] at l
  have key := sub_mem r l
  rw [T3.ev_one] at key
  simp only [hφ'] at key
  convert key using 1
  have ed : (((d * d : ℕ) : R) - ((0 : ℕ) : R)) = ((d : ℚ) * d) • (1 : R) := by
    rw [← Nat.cast_mul, Nat.cast_smul_eq_nsmul]; simp
  rw [ed]
  simp only [smul_mul_assoc, mul_smul_comm, mul_one, smul_smul, smul_sub]
  abel

theorem hexagon_of_filt (hF : Filt F) {t12 t13 t23 : R} (h : DK3 t12 t13 t23) (mx : t13 ∈ F 1)
    (my : t23 ∈ F 1) {N d e0 : ℕ} {φ : T2} {Φ : F2} (hφ : Rep d φ Φ) {e : List ℕ}
    (he : RepExp e0 e N)
    (hs : T2.noShift φ = true) (hs' : T2.noShift (T2.swap φ) = true)
    (ht : hexTest N d e0 φ (pw e) = true) :
    ((d : ℚ) ^ 3 * (e0 : ℚ) ^ 2) • (eval (t13 + t23) 0 (expHalfTrunc N) -
      eval t13 t12 Φ * eval t13 0 (expHalfTrunc N) * eval t23 t13 Φ *
        eval t23 0 (expHalfTrunc N) * eval t12 t23 Φ) ∈ F N := by
  have hφ' : ∀ a b : R, T2.ev a b φ = (d : ℚ) • eval a b Φ := fun a b => hφ a b
  have he' : ∀ x y : R, T2.ev x y (pw e) = (e0 : ℚ) • eval x 0 (expHalfTrunc N) :=
    fun x y => he x y
  have m0 : (0 : R) ∈ F 1 := zero_mem _
  have mN : -(t13 + t23) ∈ F 1 := neg_mem (add_mem mx my)
  have hX := T3.ev_opX (0 : R) 0 0 t13 t23 (Commute.zero_right _) (Commute.zero_right _)
    (Commute.zero_right _)
  have hY := T3.ev_opY (0 : R) 0 0 t13 t23 (Commute.zero_right _) (Commute.zero_right _)
    (Commute.zero_right _)
  have hXY : ∀ v, T3.ev (0 : R) 0 0 t13 t23 (T3.add (T3.opX v) (T3.opY v)) =
      (t13 + t23) * T3.ev (0 : R) 0 0 t13 t23 v := by
    intro v; rw [T3.ev_add, hX, hY, add_mul]
  have hN : ∀ v, T3.ev (0 : R) 0 0 t13 t23 (opN v) =
      -(t13 + t23) * T3.ev (0 : R) 0 0 t13 t23 v := by
    intro v; rw [opN, T3.ev_neg, hXY, neg_mul]
  have c13 : Commute (t12 + t13 + t23) t13 := by
    rw [show t12 + t13 + t23 = (t12 + t23) + t13 by abel]
    exact h.n13_2.symm.add_left (Commute.refl _)
  have c23 : Commute (t12 + t13 + t23) t23 := h.n23_1.symm.add_left (Commute.refl _)
  have e12 : t12 = -(t13 + t23) + (t12 + t13 + t23) := by abel
  have sh1 : T2.ev t13 t12 φ = T2.ev t13 (-(t13 + t23)) φ := by
    rw [← T2.ev_swap t12 t13 φ, ← T2.ev_swap (-(t13 + t23)) t13 φ]
    conv_lhs => rw [e12]
    exact T2.ev_shift _ _ hs' (c13.add_right c23).neg_right c13
  have sh2 : T2.ev t12 t23 φ = T2.ev (-(t13 + t23)) t23 φ := by
    conv_lhs => rw [e12]
    exact T2.ev_shift _ _ hs (c13.add_right c23).neg_right c23
  have A := @T3.ev_act R _ F hF 0 0 0 t13 t23 m0 m0 m0 mx my
  have r1 := A mN my hN hY N φ T3.one
  have r2 := hF.comp (A my mx hY hX N (pw e) _) r1
  have r3 := hF.comp (A my mx hY hX N φ _) r2
  have r4 := hF.comp (A mx mx hX hX N (pw e) _) r3
  have r5 := hF.comp (A mx mN hX hN N φ _) r4
  have l1 := hF.comp (T3.ev_smulT hF m0 m0 m0 mx my (d * d * d * e0) 0 N _)
    (A (add_mem mx my) mx hXY hX N (pw e) T3.one)
  have hz := T3.ev_isZ 0 0 0 t13 t23 ht
  rw [T3.ev_sub, sub_eq_zero] at hz
  rw [hz] at l1
  have key := sub_mem r5 l1
  rw [T3.ev_one, ← sh1, ← sh2] at key
  simp only [hφ', he'] at key
  convert key using 1
  have ed : (((d * d * d * e0 : ℕ) : R) - ((0 : ℕ) : R)) = ((d : ℚ) * d * d * e0) • (1 : R) := by
    rw [← Nat.cast_mul, ← Nat.cast_mul, ← Nat.cast_mul, Nat.cast_smul_eq_nsmul]; simp
  rw [ed]
  simp only [smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul, smul_sub, mul_assoc]
  ring_nf
  abel

end TwoLetters

/-- **Drinfeld's inversion (5.12) modulo `N`** from one finite test. -/
theorem inv512_of_test {N d : ℕ} (hd : d ≠ 0) {φ : T2} {Φ : F2} (hφ : Rep d φ Φ)
    (ht : invTest N d φ = true) : Inv512 (Fil N 1) Φ := by
  intro a b ha hb
  have h := inversion_of_filt (filt_Fil N) (x := a) (y := b) ha hb hφ ht
  have hd' : ((d : ℚ) * d) ≠ 0 := by positivity
  exact sub_eq_zero.1 (eq_zero_of_mem_Fil ((Submodule.smul_mem_iff _ hd').1 h))

/-- **The hexagon modulo `N`** from one finite test. -/
theorem hexagon_of_test {N d e0 : ℕ} (hd : d ≠ 0) (he0 : e0 ≠ 0) {φ : T2} {Φ : F2}
    (hφ : Rep d φ Φ) {e : List ℕ} (he : RepExp e0 e N) (hs : T2.noShift φ = true)
    (hs' : T2.noShift (T2.swap φ) = true) (ht : hexTest N d e0 φ (pw e) = true) :
    Hexagon Φ (expHalfTrunc N) (t N 0) (t N 1) (t N 3) := by
  have dk := dk4 N
  have h := hexagon_of_filt (filt_Fil N) ⟨dk.n12_3, dk.n13_2, dk.n23_1⟩ (t_mem_Fil_one _)
    (t_mem_Fil_one _) hφ he hs hs' ht
  have hd' : ((d : ℚ) ^ 3 * (e0 : ℚ) ^ 2) ≠ 0 := by positivity
  exact sub_eq_zero.1 (eq_zero_of_mem_Fil ((Submodule.smul_mem_iff _ hd').1 h))

/-! ### Soundness of the group-likeness test -/

/-- The word filtration of `ℚ⟨X, Y⟩ ⊗ ℚ⟨X, Y⟩`. -/
theorem filt_FF2 : Filt fun i => (FF2 i).toAddSubgroup :=
  ⟨mem_FF2_zero, fun hx hy => mul_mem_FF2 hx hy⟩

/-- **Group-likeness modulo `FF2 N`** from one finite test. -/
theorem GL_of_test {N d : ℕ} (hd : d ≠ 0) {φ : T2} {Φ : F2} (hφ : Rep d φ Φ)
    (ht : glTest N d φ = true) : RationalAssociator.GL N Φ := by
  have hF := filt_FF2
  have hφ' : ∀ a b : F2 ⊗[ℚ] F2, T2.ev a b φ = (d : ℚ) • eval a b Φ := fun a b => hφ a b
  set x : F2 ⊗[ℚ] F2 := FreeAlgebra.ι ℚ 0 ⊗ₜ 1 with hx
  set y : F2 ⊗[ℚ] F2 := FreeAlgebra.ι ℚ 1 ⊗ₜ 1 with hy
  set a0 : F2 ⊗[ℚ] F2 := 1 ⊗ₜ FreeAlgebra.ι ℚ 0 with ha0
  set a1 : F2 ⊗[ℚ] F2 := 1 ⊗ₜ FreeAlgebra.ι ℚ 1 with ha1
  have one0 : (1 : F2) ∈ FF 0 := mem_FF_zero 1
  have mx : x ∈ FF2 1 := tmul_mem_FF2 (i := 1) (j := 0) (ι_mem_FF_one 0) one0
  have my : y ∈ FF2 1 := tmul_mem_FF2 (i := 1) (j := 0) (ι_mem_FF_one 1) one0
  have m0 : a0 ∈ FF2 1 := tmul_mem_FF2 (i := 0) (j := 1) one0 (ι_mem_FF_one 0)
  have m1 : a1 ∈ FF2 1 := tmul_mem_FF2 (i := 0) (j := 1) one0 (ι_mem_FF_one 1)
  have cc : ∀ p q : F2, Commute (p ⊗ₜ[ℚ] (1 : F2)) ((1 : F2) ⊗ₜ[ℚ] q) := fun p q => by
    simp [Commute, SemiconjBy, Algebra.TensorProduct.tmul_mul_tmul]
  have hX := T3.ev_opX a0 a1 0 x y (cc _ _) (cc _ _) (Commute.zero_right _)
  have hY := T3.ev_opY a0 a1 0 x y (cc _ _) (cc _ _) (Commute.zero_right _)
  have h0 := ev_opA0 a0 a1 0 x y
  have h1 := ev_opA1 a0 a1 0 x y
  have hX0 : ∀ v, T3.ev a0 a1 0 x y (T3.add (T3.opX v) (opA0 v)) =
      (x + a0) * T3.ev a0 a1 0 x y v := by
    intro v; rw [T3.ev_add, hX, h0, add_mul]
  have hY1 : ∀ v, T3.ev a0 a1 0 x y (T3.add (T3.opY v) (opA1 v)) =
      (y + a1) * T3.ev a0 a1 0 x y v := by
    intro v; rw [T3.ev_add, hY, h1, add_mul]
  have A := @T3.ev_act (F2 ⊗[ℚ] F2) _ _ hF a0 a1 0 x y m0 m1 (zero_mem _) mx my
  have l := hF.comp (T3.ev_smulT hF m0 m1 (zero_mem _) mx my d 0 N _)
    (A (add_mem mx m0) (add_mem my m1) hX0 hY1 N φ T3.one)
  have r := hF.comp (A mx my hX hY N φ _) (A m0 m1 h0 h1 N φ T3.one)
  have hz := T3.ev_isZ a0 a1 0 x y ht
  rw [T3.ev_sub, sub_eq_zero] at hz
  rw [hz] at l
  have key := sub_mem r l
  have ecop : eval (x + a0) (y + a1) Φ = cop Φ := by
    have : eval (x + a0) (y + a1) = cop := by
      apply FreeAlgebra.hom_ext; funext i; fin_cases i <;> simp [cop, hx, hy, ha0, ha1]
    rw [this]
  have el : eval x y Φ = Φ ⊗ₜ 1 := by
    have : eval x y = (Algebra.TensorProduct.includeLeft : F2 →ₐ[ℚ] F2 ⊗[ℚ] F2) := by
      apply FreeAlgebra.hom_ext; funext i; fin_cases i <;> simp [hx, hy]
    rw [this]; rfl
  have er : eval a0 a1 Φ = 1 ⊗ₜ Φ := by
    have : eval a0 a1 = (Algebra.TensorProduct.includeRight : F2 →ₐ[ℚ] F2 ⊗[ℚ] F2) := by
      apply FreeAlgebra.hom_ext; funext i; fin_cases i <;> simp [ha0, ha1]
    rw [this]; rfl
  rw [T3.ev_one] at key
  simp only [hφ', ecop, el, er] at key
  have hd' : ((d : ℚ) * d) ≠ 0 := by positivity
  refine (Submodule.smul_mem_iff _ hd').1 ?_
  convert key using 1
  have ed : ((d : F2 ⊗[ℚ] F2) - ((0 : ℕ) : F2 ⊗[ℚ] F2)) = (d : ℚ) • (1 : F2 ⊗[ℚ] F2) := by
    rw [Nat.cast_smul_eq_nsmul]; simp
  rw [ed]
  simp only [smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul, smul_sub,
    Algebra.TensorProduct.tmul_mul_tmul]
  abel

end QOU.BraidsAndKnots.RationalAssociator.Trie
