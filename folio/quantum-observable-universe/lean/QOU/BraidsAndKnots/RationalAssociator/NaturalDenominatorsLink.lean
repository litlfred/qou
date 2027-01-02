import QOU.BraidsAndKnots.RationalAssociator.ExplicitLevelFive
import QOU.BraidsAndKnots.RationalAssociator.NaturalDenominators
import QOU.LiftingDescent.ChenMultiplicativeIntegralBridge

/-!
# The explicit associator `Φ₅` is natural, and the APŠ statement as a named hypothesis

Bean `qou-rat8`. Companion of `NaturalDenominators.lean`.

* `phi5Poly_eq`: `phi5Poly = 1 + Φ₂ + Φ₄` with `Φ₂ = phiDeg2`, `Φ₄ = phiDeg4`, so the explicit
  rational associator modulo `6` of `ExplicitLevelFive.lean` (`assocU4_five`) has natural
  denominators: `24 = D(2)` in degree `2` and `5760 = D(4)` in degree `4`, both attained.
* `NaturalAssociatorsAPS` (**named hypothesis, no instance**): for every level `N` there is a
  group-like rational associator modulo `N` whose degree-`n` part has denominators dividing `D(n)`.
  This is the truncated form of Alekseev–Podkopaeva–Ševera, Thm 4.2 (arXiv:1002.2331). Their proof
  passes through `GT_p` and Drinfeld's surjectivity of the cyclotomic character, which uses the KZ
  associator, so it sits beside, not inside, the algebraic tower: it does not discharge the
  open degree-`≥ 6` step of `GeneralStep.lean`.
* `naturalAssociatorsAPS_five`: the level-`5` instance, witnessed by `phi5Poly`.
* `coeffW w p`: the coefficient of the word `w` in `p`. `pairW_cop`: the coproduct `Δ` is dual to
  the shuffle product. `shuffleEval_of_groupLike`: the coefficients of an element that is
  group-like modulo length `n` multiply like shuffles below length `n`.

No `axiom`, no `sorry`, no analysis.
-/

namespace QOU.BraidsAndKnots.RationalAssociator

local notation "F2" => FreeAlgebra ℚ (Fin 2)

namespace Natural

/-- `Φ₂ = [X, Y]/24` is the degree-`2` part of `phiPoly (1/24)`. -/
theorem phiPoly_eq : phiPoly (1 / 24) = 1 + phiDeg2 := by
  simp only [phiPoly, phiDeg2, ofInt, numDeg2]
  simp [wordS, word, smul_sub, ← Int.cast_smul_eq_zsmul ℚ]
  module

/-- `Φ₄` is the degree-`4` part `phi5Deg4` of `phi5Poly`. -/
theorem phi5Deg4_eq : phi5Deg4 = phiDeg4 := by
  simp only [phi5Deg4, phiDeg4, LXY, brF, ofInt, numDeg4]
  simp [wordS, word, ← Int.cast_smul_eq_zsmul ℚ, smul_smul, mul_sub, sub_mul, mul_assoc,
    smul_sub, smul_add]
  module

/-- **`phi5Poly = 1 + Φ₂ + Φ₄`.** -/
theorem phi5Poly_eq : phi5Poly = 1 + phiDeg2 + phiDeg4 := by
  rw [phi5Poly, phiPoly_eq, phi5Deg4_eq]

/-- Homogeneous elements of degree `n`: the `ℚ`-span of the words of length `n`. -/
def HomDeg (n : ℕ) : Submodule ℚ F2 :=
  Submodule.span ℚ {x | ∃ l : List (Fin 2), l.length = n ∧ x = word l}

theorem ofInt_mem_HomDeg {n : ℕ} (L : List (ℤ × String))
    (h : ∀ kw ∈ L, kw.2.length = n) : ofInt L ∈ HomDeg n := by
  unfold ofInt
  induction L with
  | nil => simp
  | cons kw L ih =>
    simp only [List.map_cons, List.sum_cons]
    refine Submodule.add_mem _ ?_ (ih fun k hk => h k (List.mem_cons_of_mem _ hk))
    rw [← Int.cast_smul_eq_zsmul ℚ]
    refine Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, ?_, rfl⟩)
    simpa [String.length] using h kw (List.mem_cons_self ..)

/-- **APŠ natural associators, truncated (named hypothesis).** For every `N` there are
homogeneous `x n` of degree `n` with denominators dividing `D(n)`, `x 0 = 1`, whose sum below
`N` is a group-like rational associator modulo `N`. -/
def NaturalAssociatorsAPS : Prop :=
  ∀ N : ℕ, ∃ x : ℕ → F2, x 0 = 1 ∧ (∀ n, 1 ≤ n → x n ∈ HomDeg n ∧ NaturalDeg n (x n)) ∧
    AssocU4 N (expHalfTrunc N) (∑ n ∈ Finset.range N, x n) ∧
    RationalAssociator.GL N (∑ n ∈ Finset.range N, x n)

/-- The parts of `phi5Poly`, indexed by degree. -/
noncomputable def phi5Parts (n : ℕ) : F2 :=
  if n = 0 then 1 else if n = 2 then phiDeg2 else if n = 4 then phiDeg4 else 0

theorem natural_zero (n : ℕ) : NaturalDeg n 0 := by
  simp [NaturalDeg]

/-- **Level `5`: `phi5Poly` is a natural associator modulo `5`.** -/
theorem naturalAssociatorsAPS_five : ∃ x : ℕ → F2, x 0 = 1 ∧
    (∀ n, 1 ≤ n → x n ∈ HomDeg n ∧ NaturalDeg n (x n)) ∧
    AssocU4 5 (expHalfTrunc 5) (∑ n ∈ Finset.range 5, x n) ∧
    RationalAssociator.GL 5 (∑ n ∈ Finset.range 5, x n) := by
  have hsum : ∑ n ∈ Finset.range 5, phi5Parts n = phi5Poly := by
    simp [Finset.sum_range_succ, phi5Parts, phi5Poly_eq]
  refine ⟨phi5Parts, by simp [phi5Parts], fun n hn => ?_, ?_, ?_⟩
  · by_cases h2 : n = 2
    · subst h2
      refine ⟨?_, natural_phiDeg2⟩
      simp only [phi5Parts, phiDeg2]
      exact Submodule.smul_mem _ _ (ofInt_mem_HomDeg _ (by decide))
    by_cases h4 : n = 4
    · subst h4
      refine ⟨?_, natural_phiDeg4⟩
      simp only [phi5Parts, phiDeg4]
      exact Submodule.smul_mem _ _ (ofInt_mem_HomDeg _ (by decide))
    have h0 : n ≠ 0 := by omega
    simp only [phi5Parts, h0, h2, h4, if_false]
    exact ⟨Submodule.zero_mem _, natural_zero n⟩
  · rw [hsum]; exact assocU4_five
  · rw [hsum]; exact GL_five

end Natural

/-! ### Coefficients of words -/

section Coefficients
open TensorProduct Friedrichs Natural QOU.Torsion.ChenMultiplicativeIntegralBridge

/-- The coefficient of the word `w`. -/
noncomputable def coeffW (w : List (Fin 2)) (p : F2) : ℚ :=
  (FreeAlgebra.equivMonoidAlgebraFreeMonoid p : MonoidAlgebra ℚ (FreeMonoid (Fin 2))).coeff
    (FreeMonoid.ofList w)

theorem coeffW_add (w : List (Fin 2)) (p q : F2) :
    coeffW w (p + q) = coeffW w p + coeffW w q := by
  simp [coeffW]

theorem coeffW_smul (w : List (Fin 2)) (r : ℚ) (p : F2) :
    coeffW w (r • p) = r * coeffW w p := by
  simp [coeffW]

theorem coeffW_zero (w : List (Fin 2)) : coeffW w 0 = 0 := by simp [coeffW]

theorem equiv_word (v : List (Fin 2)) :
    (FreeAlgebra.equivMonoidAlgebraFreeMonoid (word v) : MonoidAlgebra ℚ (FreeMonoid (Fin 2))) =
      MonoidAlgebra.of ℚ _ (FreeMonoid.ofList v) := by
  induction v with
  | nil => simp [word]; rfl
  | cons i v ih =>
    have hw : word (i :: v) = FreeAlgebra.ι ℚ i * word v := by simp [word]
    rw [hw, map_mul, ih, FreeMonoid.ofList_cons, map_mul]
    congr 1
    simp [FreeAlgebra.equivMonoidAlgebraFreeMonoid]

theorem coeffW_word (w v : List (Fin 2)) : coeffW w (word v) = if v = w then 1 else 0 := by
  rw [coeffW, equiv_word, MonoidAlgebra.of_apply]
  split_ifs with h
  · subst h; exact Finsupp.single_eq_same
  · exact Finsupp.single_eq_of_ne fun e => h (FreeMonoid.ofList.injective e).symm

theorem coeffW_nil_word_cons (i : Fin 2) (v : List (Fin 2)) : coeffW [] (word (i :: v)) = 0 := by
  rw [coeffW_word]; simp

theorem coeffW_cons_word_cons (a i : Fin 2) (u v : List (Fin 2)) :
    coeffW (a :: u) (word (i :: v)) = if i = a then coeffW u (word v) else 0 := by
  simp only [coeffW_word, List.cons.injEq]
  split_ifs <;> simp_all

theorem coeffW_nil_mul (i : Fin 2) (p : F2) : coeffW [] (Friedrichs.g i * p) = 0 := by
  induction p using word_induction with
  | hw v =>
    have hw : Friedrichs.g i * word v = word (i :: v) := by simp [word, Friedrichs.g]
    rw [hw, coeffW_nil_word_cons]
  | h0 => rw [mul_zero, coeffW_zero]
  | hadd p q hp hq => rw [mul_add, coeffW_add, hp, hq, add_zero]
  | hsmul r p hp => rw [mul_smul_comm, coeffW_smul, hp, mul_zero]

theorem coeffW_cons_mul (a i : Fin 2) (u : List (Fin 2)) (p : F2) :
    coeffW (a :: u) (Friedrichs.g i * p) = if i = a then coeffW u p else 0 := by
  induction p using word_induction with
  | hw v =>
    have hw : Friedrichs.g i * word v = word (i :: v) := by simp [word, Friedrichs.g]
    rw [hw, coeffW_cons_word_cons]
  | h0 => rw [mul_zero, coeffW_zero, coeffW_zero, ite_self]
  | hadd p q hp hq => rw [mul_add, coeffW_add, hp, hq, coeffW_add]; split_ifs <;> simp
  | hsmul r p hp => rw [mul_smul_comm, coeffW_smul, hp, coeffW_smul]; split_ifs <;> simp

/-- Words of length `≥ m` have no coefficient at a shorter word. -/
theorem coeffW_eq_zero_of_mem_FF {m : ℕ} {p : F2} (hp : p ∈ FF m) {w : List (Fin 2)}
    (hw : w.length < m) : coeffW w p = 0 := by
  unfold FF at hp
  induction hp using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨v, hv, rfl⟩ := hx
    refine (coeffW_word w v).trans (if_neg ?_)
    rintro rfl; omega
  | zero => exact coeffW_zero w
  | add x y _ _ hx hy => rw [coeffW_add, hx, hy, add_zero]
  | smul r x _ hx => rw [coeffW_smul, hx, mul_zero]

/-! ### The coproduct is dual to the shuffle product -/

/-- `⟨x, u ⊗ v⟩`. -/
noncomputable def pairW (u v : List (Fin 2)) : F2 ⊗[ℚ] F2 →+ ℚ :=
  TensorProduct.liftAddHom
    { toFun := fun p =>
        { toFun := fun q => coeffW u p * coeffW v q
          map_zero' := by rw [coeffW_zero, mul_zero]
          map_add' := fun q q' => by rw [coeffW_add, mul_add] }
      map_zero' := by ext q; simp [coeffW_zero]
      map_add' := fun p p' => by ext q; simp [coeffW_add, add_mul] }
    (fun r p q => by simp only [AddMonoidHom.coe_mk, ZeroHom.coe_mk, coeffW_smul]; ring)

@[simp] theorem pairW_tmul (u v : List (Fin 2)) (p q : F2) :
    pairW u v (p ⊗ₜ q) = coeffW u p * coeffW v q := rfl

theorem pairW_left_nil (i : Fin 2) (v : List (Fin 2)) (x : F2 ⊗[ℚ] F2) :
    pairW [] v ((Friedrichs.g i ⊗ₜ 1) * x) = 0 := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul p q => simp [Algebra.TensorProduct.tmul_mul_tmul, coeffW_nil_mul]
  | add x y hx hy => rw [mul_add, map_add, hx, hy, add_zero]

theorem pairW_left_cons (a i : Fin 2) (u v : List (Fin 2)) (x : F2 ⊗[ℚ] F2) :
    pairW (a :: u) v ((Friedrichs.g i ⊗ₜ 1) * x) = if i = a then pairW u v x else 0 := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul p q => simp [Algebra.TensorProduct.tmul_mul_tmul, coeffW_cons_mul]
  | add x y hx hy => rw [mul_add, map_add, hx, hy, map_add]; split_ifs <;> simp

theorem pairW_right_nil (i : Fin 2) (u : List (Fin 2)) (x : F2 ⊗[ℚ] F2) :
    pairW u [] ((1 ⊗ₜ Friedrichs.g i) * x) = 0 := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul p q => simp [Algebra.TensorProduct.tmul_mul_tmul, coeffW_nil_mul]
  | add x y hx hy => rw [mul_add, map_add, hx, hy, add_zero]

theorem pairW_right_cons (b i : Fin 2) (u v : List (Fin 2)) (x : F2 ⊗[ℚ] F2) :
    pairW u (b :: v) ((1 ⊗ₜ Friedrichs.g i) * x) = if i = b then pairW u v x else 0 := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul p q => simp [Algebra.TensorProduct.tmul_mul_tmul, coeffW_cons_mul]
  | add x y hx hy => rw [mul_add, map_add, hx, hy, map_add]; split_ifs <;> simp

theorem shuffleEval_zero (u v : List (Fin 2)) :
    shuffleEval (fun _ => (0 : ℚ)) u v = 0 := by
  simp [shuffleEval]

theorem sigShift_ite (a i : Fin 2) (z : List (Fin 2)) :
    sigShift a (fun t => coeffW t (word (i :: z))) =
      if i = a then (fun t => coeffW t (word z)) else fun _ => 0 := by
  funext t
  rw [sigShift, coeffW_cons_word_cons]
  split_ifs <;> rfl

theorem pairW_cop_word : ∀ z u v : List (Fin 2),
    pairW u v (cop (word z)) = shuffleEval (fun t => coeffW t (word z)) u v
  | [], u, v => by
    have h1 : cop (word []) = (1 : F2) ⊗ₜ[ℚ] (1 : F2) := cop_one
    have hw : (1 : F2) = word [] := rfl
    rw [h1, pairW_tmul, hw]
    cases u with
    | nil => simp [coeffW_word]
    | cons a u =>
      cases v with
      | nil => simp [coeffW_word]
      | cons b v =>
        have hz : ∀ c : Fin 2, sigShift c (fun t => coeffW t (word [])) = fun _ => (0 : ℚ) := by
          intro c; funext t; simp [sigShift, coeffW_word]
        rw [shuffleEval_cons_cons, hz, hz, shuffleEval_zero, shuffleEval_zero]
        simp [coeffW_word]
  | i :: z, u, v => by
    have hw : word (i :: z) = Friedrichs.g i * word z := by simp [word, Friedrichs.g]
    rw [hw, cop_g_mul, add_mul, map_add, ← hw]
    cases u with
    | nil =>
      rw [pairW_left_nil, zero_add, shuffleEval_nil_left]
      cases v with
      | nil => rw [pairW_right_nil, coeffW_nil_word_cons]
      | cons b v =>
        rw [pairW_right_cons, pairW_cop_word z, shuffleEval_nil_left, coeffW_cons_word_cons]
    | cons a u =>
      rw [pairW_left_cons]
      cases v with
      | nil =>
        rw [pairW_right_nil, add_zero, pairW_cop_word z, shuffleEval_nil_right,
          shuffleEval_nil_right, coeffW_cons_word_cons]
      | cons b v =>
        rw [pairW_right_cons, shuffleEval_cons_cons, sigShift_ite, sigShift_ite,
          pairW_cop_word z, pairW_cop_word z]
        congr 1 <;> split_ifs <;> simp [shuffleEval_zero]

/-- **Duality**: `⟨Δ p, u ⊗ v⟩ = ⟨p, u ⧢ v⟩`. -/
theorem pairW_cop (p : F2) (u v : List (Fin 2)) :
    pairW u v (cop p) = shuffleEval (fun t => coeffW t p) u v := by
  induction p using word_induction with
  | hw z => exact pairW_cop_word z u v
  | h0 => simp [coeffW_zero, shuffleEval_zero]
  | hadd p q hp hq =>
    rw [map_add, map_add, hp, hq, ← shuffleEval_add]; congr 1; funext t; rw [coeffW_add]
  | hsmul r p hp =>
    rw [map_smul, show (pairW u v) (r • cop p) = r • pairW u v (cop p) from
      map_rat_smul (pairW u v) r (cop p), hp, smul_eq_mul, ← shuffleEval_const_mul]
    congr 1; funext t; rw [coeffW_smul]

theorem length_of_mem_shuffles : ∀ (u v t : List (Fin 2)), t ∈ shuffles u v →
    t.length = u.length + v.length
  | [], v, t, h => by simp [shuffles] at h; simp [h]
  | a :: u, [], t, h => by simp [shuffles] at h; simp [h]
  | a :: u, b :: v, t, h => by
    simp only [shuffles, List.mem_append, List.mem_map] at h
    rcases h with ⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩
    · have := length_of_mem_shuffles _ _ _ hs; simp only [List.length_cons] at this ⊢; omega
    · have := length_of_mem_shuffles _ _ _ hs; simp only [List.length_cons] at this ⊢; omega
termination_by u v => u.length + v.length

/-- **Group-like elements are shuffle characters**: if `Δ p ≡ p ⊗ p` modulo words of total length
`≥ n`, then `⟨p, u ⧢ v⟩ = ⟨p, u⟩ ⟨p, v⟩` for `|u| + |v| < n`. -/
theorem shuffleEval_of_groupLike {n : ℕ} {p : F2} (h : RationalAssociator.GL n p) {u v : List (Fin 2)}
    (huv : u.length + v.length < n) :
    shuffleEval (fun t => coeffW t p) u v = coeffW u p * coeffW v p := by
  rw [← pairW_cop, ← pairW_tmul, ← sub_eq_zero, ← map_sub]
  unfold RationalAssociator.GL FF2 at h
  generalize cop p - p ⊗ₜ[ℚ] p = x at h ⊢
  induction h using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨a, b, hab, rfl⟩ := hx
    change coeffW u (word a) * coeffW v (word b) = 0
    rw [coeffW_word, coeffW_word]
    by_cases ha : a = u
    · by_cases hb : b = v
      · subst ha; subst hb; omega
      · simp [hb]
    · simp [ha]
  | zero => simp
  | add a b _ _ ha hb => rw [map_add, ha, hb, add_zero]
  | smul r a _ ha => rw [map_rat_smul, ha, smul_zero]

end Coefficients

end QOU.BraidsAndKnots.RationalAssociator
