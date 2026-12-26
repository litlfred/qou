import HeckeTemperleyLieb.JonesClosedBraidValues
import QOU.BraidsAndKnots.LinkCarrierJones

/-!
# Degree bounds for the Jones polynomial of a closed braid, and mirror images

Let a braid on `m + 1` strands be given by a word with `b₊` positive and `b₋` negative letters. Only the powers `√t ^ j`
with

  `b₊ − 3 b₋ − m ≤ j ≤ 3 b₊ − b₋ + m`

occur in the Jones polynomial of its closure (`jones_lowDegree`, `jones_highDegree`). So if `b₊ − 3 b₋ − m > 0`, which with
`n = m + 1` strands is `b₊ − 3 b₋ − n + 1 > 0`, the closed braid is not equal to its mirror image, and it is not the
unknot. This is Jones 1985, Theorem 5 (`mirror_ne_of_word`, `ne_unknot_of_word`).

The bound is read off the spin-½ representation. The Kauffman trace `jones A` is the loop value `δ = −A² − A⁻²` times
the Jones polynomial at `√t = A⁻²` (`jones_eq_loop_mul`). In the spin basis the matrix entries of a crossing with its
framing factor have degree at most `−2` in `A` when it is positive and at most `6` when it is negative, and the weights of
the quantum trace have degree at most `2` for each strand.

Cited result: s0273-0979-1985-15304-2#theorem:5 (closed-braid form)
-/

namespace QOU.LinkCarrier

open LaurentPolynomial HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure

/-! ## The Kauffman trace is a multiple of the Jones polynomial -/

section Compare

variable {R : Type*} [CommRing R] (A : Rˣ)

theorem jones_close (m : ℕ) (b : Braid m) :
    jones A (close ⟨m, b⟩) = (((framingUnit R A)⁻¹ ^ Multiplicative.toAdd (writhe m b) : Rˣ) : R)
      * spinQTrace R A (m + 1) (kauffmanRep A m b) := by
  change (kauffmanTrace A).inv _ 1 _ = _
  simp only [MarkovTrace.inv, kauffmanTrace, Units.val_one, one_pow, mul_one]

theorem jones_stab (m : ℕ) (b : Braid m) :
    jones A (close ⟨m + 1, QOU.LinkCarrier.stab m b⟩) = tlLoop R A * jones A (close ⟨m, b⟩) := by
  rw [jones_close, jones_close, kauffmanRep_stab, spinQTrace_embEnd, writhe_stab_apply]; ring

theorem jones_unknot : jones A unknot = tlLoop R A := by
  change jones A (close ⟨0, 1⟩) = _
  rw [jones_close]
  simp only [_root_.map_one, toAdd_one, zpow_zero, Units.val_one, one_mul, spinQTrace, mul_one]
  simp [rawTrace, sumConfigs, weightEnd, configWeight, bitWeight, basisVec, eqConfig_refl, tlLoop, lastBit_snocBool, sub_eq_add_neg]

theorem jones_isSkein : IsSkein (↑(A⁻¹ ^ 2) : R) ↑(A⁻¹ ^ 2)⁻¹ ((A⁻¹ ^ 2)⁻¹ ^ 2) (jones A) := by
  refine isSkein_iff_jones.2 fun m β γ i => ?_
  have hA : (A : R) * ((A⁻¹ : Rˣ) : R) = 1 := Units.mul_inv A
  have ht : (A : R) * spinQTrace R A (m + 1) (kauffmanRep A m (β * σ i * γ))
      - ((A⁻¹ : Rˣ) : R) * spinQTrace R A (m + 1) (kauffmanRep A m (β * (σ i)⁻¹ * γ))
      = ((A : R) ^ 2 - ((A⁻¹ : Rˣ) : R) ^ 2) * spinQTrace R A (m + 1) (kauffmanRep A m (β * γ)) := by
    simp only [_root_.map_mul, _root_.map_inv, Units.val_mul, kauffmanRep_σ, kauffmanRep_σ_inv, spinCrossPos, spinCrossNeg,
      mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, spinQTrace_add, spinQTrace_smul]
    rw [show A.inv = ((A⁻¹ : Rˣ) : R) from rfl]
    ring
  have hf : (framingUnit R A)⁻¹ = -(A⁻¹ ^ 3) := by
    rw [inv_eq_iff_eq_inv]; ext1
    simp only [framingUnit, inv_neg, inv_pow, inv_inv, Units.val_neg, Units.val_pow_eq_pow_val]
  have wr : ∀ x : Braid m, Multiplicative.toAdd (writhe m (β * x * γ))
      = Multiplicative.toAdd (writhe m (β * γ)) + Multiplicative.toAdd (writhe m x) := fun x => by
    simp only [_root_.map_mul, toAdd_mul]; ring
  have wi : Multiplicative.toAdd (writhe m (σ i)⁻¹) = -1 := by rw [_root_.map_inv, writhe_σ]; rfl
  have c1 : (↑((A⁻¹ ^ 2)⁻¹ ^ 2) : R) * ((framingUnit R A)⁻¹ : Rˣ) = -(A : R) := by
    rw [hf, ← Units.val_mul, ← Units.val_neg]; congr 1; rw [mul_neg]; congr 1; group
  have c2 : (↑((A⁻¹ ^ 2) ^ 2) : R) * ((framingUnit R A)⁻¹⁻¹ : Rˣ) = -((A⁻¹ : Rˣ) : R) := by
    rw [hf, ← Units.val_mul, ← Units.val_neg]; congr 1; rw [inv_neg, mul_neg]; congr 1; group
  have c3 : (↑(A⁻¹ ^ 2) : R) = ((A⁻¹ : Rˣ) : R) ^ 2 := Units.val_pow_eq_pow_val _ _
  have c4 : (↑(A⁻¹ ^ 2)⁻¹ : R) = (A : R) ^ 2 := by rw [← Units.val_pow_eq_pow_val]; congr 1
  have e4 : (↑((A⁻¹ ^ 2)⁻¹⁻¹ ^ 2) : R) = ↑((A⁻¹ ^ 2) ^ 2) := by rw [inv_inv]
  simp only [jones_close, wr, wi, writhe_σ, toAdd_ofAdd, zpow_add, zpow_one, zpow_neg, Units.val_mul]
  set F := (((framingUnit R A)⁻¹ ^ Multiplicative.toAdd (writhe m (β * γ)) : Rˣ) : R)
  rw [c3, c4]
  linear_combination F * spinQTrace R A (m + 1) (kauffmanRep A m (β * σ i * γ)) * c1
    - F * spinQTrace R A (m + 1) (kauffmanRep A m (β * (σ i)⁻¹ * γ)) * c2 - F * ht

/-- **The Kauffman trace is the loop value times the Jones polynomial at `√t = A⁻²`.** -/
theorem jones_eq_loop_mul {V : BraidClosure → R} (h : IsJones (A⁻¹ ^ 2) V) (c : BraidClosure) :
    jones A c = tlLoop R A * V c := by
  refine congrFun ((jones_isSkein A).eq_of_stab (δ := tlLoop R A) (g := fun c => tlLoop R A * V c)
    (isSkein_iff_jones.2 fun m β γ i => ?_) (Units.mul_inv _) ?_ (jones_stab A) fun m b => ?_) c
  · linear_combination tlLoop R A * h.skein m β γ i
  · change jones A unknot = tlLoop R A * V unknot
    rw [jones_unknot, h.unknot, mul_one]
  · have e : -(((A⁻¹ ^ 2 : Rˣ) : R) + ↑(A⁻¹ ^ 2 : Rˣ)⁻¹) = tlLoop R A := by
      simp only [tlLoop, inv_inv, ← inv_pow, Units.val_pow_eq_pow_val]
      change _ = -(A : R) ^ 2 - ((A⁻¹ : Rˣ) : R) ^ 2
      ring
    simp only [h.stab, e, smul_eq_mul]

end Compare

/-! ## Degrees -/

/-- No power above `T ^ k` occurs in `p`. -/
def DegLE (k : ℤ) (p : ℤ[T;T⁻¹]) : Prop := ∀ n, k < n → p.coeff n = 0

theorem T_mul_apply (j : ℤ) (p : ℤ[T;T⁻¹]) (n : ℤ) : (T j * p : ℤ[T;T⁻¹]).coeff n = p.coeff (n - j) := by
  have := AddMonoidAlgebra.coeff_single_mul_apply p (1 : ℤ) j n
  rw [one_mul, neg_add_eq_sub] at this
  exact this

namespace DegLE

variable {k l : ℤ} {p q : ℤ[T;T⁻¹]}

theorem mono (h : DegLE k p) (hkl : k ≤ l) : DegLE l p := fun n hn => h n (hkl.trans_lt hn)

theorem zero : DegLE k 0 := fun _ _ => rfl

theorem add (hp : DegLE k p) (hq : DegLE k q) : DegLE k (p + q) := fun n hn => by
  erw [Finsupp.add_apply, hp n hn, hq n hn, add_zero]

theorem neg (hp : DegLE k p) : DegLE k (-p) := fun n hn => by
  erw [Finsupp.neg_apply, hp n hn, neg_zero]

theorem T_mul (j : ℤ) (hp : DegLE k p) : DegLE (j + k) (T j * p) := fun n hn => by
  rw [T_mul_apply]; exact hp _ (by omega)

theorem sumConfigs : ∀ (n : ℕ) (g : SpinConfig n → ℤ[T;T⁻¹]), (∀ v, DegLE k (g v)) →
    DegLE k (HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure.sumConfigs n g)
  | 0, _, h => h _
  | n + 1, _, h => DegLE.sumConfigs n _ fun _ => (h _).add (h _)

end DegLE

theorem sqrtT_val : (sqrtT : ℤ[T;T⁻¹]ˣ).val = T 1 := rfl
theorem sqrtT_inv : (sqrtT : ℤ[T;T⁻¹]ˣ).inv = T (-1) := rfl

theorem degLE_configWeight : ∀ (n : ℕ) (w : SpinConfig n) {k : ℤ} {p : ℤ[T;T⁻¹]}, DegLE k p →
    DegLE (2 * n + k) (configWeight sqrtT n w * p)
  | 0, _, k, p, h => by simpa [configWeight] using h
  | n + 1, w, k, p, h => by
    have hb : DegLE (2 + k) (bitWeight sqrtT (lastBit w) * p) := by
      unfold bitWeight
      split
      · rw [sqrtT_val, T_pow, neg_mul]
        exact ((h.T_mul _).mono (by push_cast; omega)).neg
      · rw [sqrtT_inv, T_pow, neg_mul]
        exact ((h.T_mul _).mono (by push_cast; omega)).neg
    rw [configWeight, mul_assoc]
    exact (degLE_configWeight n (initConfig w) hb).mono (by push_cast; omega)

theorem degLE_spinTLOp (m : ℕ) (i : Fin m) {k : ℤ} {ψ : SpinSpace ℤ[T;T⁻¹] (m + 1)} (h : ∀ w, DegLE k (ψ w))
    (w : SpinConfig (m + 1)) : DegLE (k + 2) (spinTLOp ℤ[T;T⁻¹] sqrtT (m + 1) i ψ w) := by
  obtain _ | m := m
  · exact i.elim0
  rw [spinTLOp_apply, sqrtT_val, sqrtT_inv, T_pow, T_pow]
  split
  · refine DegLE.add ?_ ((h _).mono (by omega))
    rw [neg_mul]
    exact (((h w).T_mul _).mono (by push_cast; omega)).neg
  · refine DegLE.add ?_ ((h _).mono (by omega))
    rw [neg_mul]
    exact (((h w).T_mul _).mono (by push_cast; omega)).neg
  · exact DegLE.zero

/-- The degree in `A` which a letter of the word adds, without its framing factor. -/
def letterDeg (b : Bool) : ℤ := if b then 1 else 3

theorem degLE_spinCross (m : ℕ) (c : Fin m × Bool) {k : ℤ} {ψ : SpinSpace ℤ[T;T⁻¹] (m + 1)} (h : ∀ w, DegLE k (ψ w))
    (w : SpinConfig (m + 1)) : DegLE (k + letterDeg c.2) (spinCross ℤ[T;T⁻¹] sqrtT (m + 1) c ψ w) := by
  obtain ⟨i, b⟩ := c
  have hE := degLE_spinTLOp m i h
  cases b
  · change DegLE (k + 3) ((T (-1) : ℤ[T;T⁻¹]) * ψ w + T 1 * spinTLOp ℤ[T;T⁻¹] sqrtT (m + 1) i ψ w)
    exact (((h w).T_mul _).mono (by omega)).add (((hE w).T_mul _).mono (by omega))
  · change DegLE (k + 1) ((T 1 : ℤ[T;T⁻¹]) * ψ w + T (-1) * spinTLOp ℤ[T;T⁻¹] sqrtT (m + 1) i ψ w)
    exact (((h w).T_mul _).mono (by omega)).add (((hE w).T_mul _).mono (by omega))

/-- The number of positive letters of a word. -/
def posCount {m : ℕ} (L : List (Fin m × Bool)) : ℕ := L.countP (·.2)

/-- The number of negative letters of a word. -/
def negCount {m : ℕ} (L : List (Fin m × Bool)) : ℕ := L.countP (!·.2)

theorem degLE_evalWord (m : ℕ) (L : List (Fin m × Bool)) {k : ℤ} {ψ : SpinSpace ℤ[T;T⁻¹] (m + 1)}
    (h : ∀ w, DegLE k (ψ w)) (w : SpinConfig (m + 1)) :
    DegLE (k + posCount L + 3 * negCount L) (evalWord ℤ[T;T⁻¹] sqrtT (m + 1) L ψ w) := by
  induction L generalizing w with
  | nil => simpa [evalWord, posCount, negCount] using h w
  | cons c L ih =>
    refine (degLE_spinCross m c ih w).mono ?_
    obtain ⟨i, b⟩ := c
    cases b <;> simp [posCount, negCount, letterDeg] <;> omega

theorem wordWrithe_eq {m : ℕ} (L : List (Fin m × Bool)) : wordWrithe L = posCount L - negCount L := by
  induction L with
  | nil => rfl
  | cons c L ih =>
    obtain ⟨i, b⟩ := c
    cases b <;> simp [wordWrithe, posCount, negCount] at ih ⊢ <;> rw [ih] <;> ring

/-- The braid of a word. -/
def ofWord {m : ℕ} (L : List (Fin m × Bool)) : Braid m := QuotientGroup.mk (FreeGroup.mk L)

theorem framing_zpow (n : ℤ) : (((framingUnit ℤ[T;T⁻¹] sqrtT)⁻¹ ^ n : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹])
    = LaurentPolynomial.C (n.negOnePow : ℤ) * T (-3 * n) := by
  have h1 : (framingUnit ℤ[T;T⁻¹] sqrtT)⁻¹ = (Units.map (LaurentPolynomial.C : ℤ →+* ℤ[T;T⁻¹]).toMonoidHom (-1)) * sqrtT ^ (-3 : ℤ) := by
    rw [inv_eq_iff_eq_inv]
    have e : framingUnit ℤ[T;T⁻¹] sqrtT = -sqrtT ^ 3 := by
      ext1
      simp only [framingUnit, Units.val_neg, Units.val_pow_eq_pow_val]
    have e1 : Units.map (LaurentPolynomial.C : ℤ →+* ℤ[T;T⁻¹]).toMonoidHom (-1) = -1 := by ext1; simp
    rw [e, e1, neg_one_mul, inv_neg]
    congr 1
  rw [h1, mul_zpow, Units.val_mul, ← zpow_mul, sqrtT_zpow, ← map_zpow]; rfl

theorem degLE_jones (m : ℕ) (L : List (Fin m × Bool)) :
    DegLE (6 * negCount L - 2 * posCount L + 2 * (m + 1)) (jones sqrtT (close ⟨m, ofWord L⟩)) := by
  rw [jones_close, ofWord, writhe_mk, kauffmanRep_mk, framing_zpow]
  have h1 : DegLE (2 * ((m + 1 : ℕ) : ℤ) + (0 + posCount L + 3 * negCount L))
      (spinQTrace ℤ[T;T⁻¹] sqrtT (m + 1) (evalWord ℤ[T;T⁻¹] sqrtT (m + 1) L)) := by
    refine DegLE.sumConfigs _ _ fun v => ?_
    change DegLE _ (configWeight sqrtT (m + 1) v * evalWord ℤ[T;T⁻¹] sqrtT (m + 1) L (basisVec _ v) v)
    refine degLE_configWeight _ _ (degLE_evalWord m L (fun w => ?_) v)
    intro n hn
    unfold basisVec
    split_ifs
    · exact Finsupp.single_eq_of_ne hn.ne'
    · rfl
  have h2 := h1.T_mul (-3 * wordWrithe L)
  rw [mul_assoc]
  intro n hn
  have h3 := h2 n (by rw [wordWrithe_eq]; push_cast; omega)
  have h4 : ∀ (a : ℤ) (p : ℤ[T;T⁻¹]) , (LaurentPolynomial.C a * p).coeff n = a * p.coeff n := fun a p =>
    AddMonoidAlgebra.coeff_single_zero_mul p a n
  rw [h4, h3, mul_zero]

/-- The top degree of a product with the loop value. -/
theorem DegLE.of_loop_mul {k : ℤ} {p : ℤ[T;T⁻¹]} (h : DegLE k (tlLoop ℤ[T;T⁻¹] sqrtT * p)) : DegLE (k - 2) p := by
  intro n hn
  by_contra hne
  obtain ⟨N, hN, hmax⟩ := p.coeff.support.exists_max_image id ⟨n, Finsupp.mem_support_iff.2 hne⟩
  have hNn : n ≤ N := hmax n (Finsupp.mem_support_iff.2 hne)
  have h1 := h (N + 2) (by omega)
  have h2 : p.coeff (N + 4) = 0 := by
    by_contra h'
    have := hmax (N + 4) (Finsupp.mem_support_iff.2 h')
    simp at this
  have e : tlLoop ℤ[T;T⁻¹] sqrtT * p = -(T 2 * p + T (-2) * p) := by
    rw [tlLoop, sqrtT_val, sqrtT_inv, T_pow, T_pow]; norm_num; ring
  rw [e] at h1
  rw [AddMonoidAlgebra.coeff_neg, AddMonoidAlgebra.coeff_add, Finsupp.neg_apply, Finsupp.add_apply,
    T_mul_apply, T_mul_apply] at h1
  rw [show N + 2 - 2 = N by ring, show N + 2 - -2 = N + 4 by ring, h2, add_zero, neg_eq_zero] at h1
  exact Finsupp.mem_support_iff.1 hN h1

/-- `√t ↦ A⁻²`. -/
noncomputable def toA : ℤ[T;T⁻¹] →+* ℤ[T;T⁻¹] := eval₂ (LaurentPolynomial.C : ℤ →+* ℤ[T;T⁻¹]) (sqrtT⁻¹ ^ 2)

theorem toA_apply (p : ℤ[T;T⁻¹]) (j : ℤ) : (toA p).coeff (-2 * j) = p.coeff j := by
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq =>
    rw [map_add, AddMonoidAlgebra.coeff_add, AddMonoidAlgebra.coeff_add, Finsupp.add_apply,
      Finsupp.add_apply, hp, hq]
  | C_mul_T k a =>
    have hT : (((sqrtT⁻¹ ^ 2) ^ k : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) = T (-2 * k) := by
      rw [← sqrtT_zpow, zpow_mul]; congr 2
    have e : toA (LaurentPolynomial.C a * T k) = LaurentPolynomial.C a * T (-2 * k) := by
      rw [toA, map_mul (eval₂ (LaurentPolynomial.C : ℤ →+* ℤ[T;T⁻¹]) (sqrtT⁻¹ ^ 2)), eval₂_C, eval₂_T, hT]
    rw [e, ← single_eq_C_mul_T, ← single_eq_C_mul_T, AddMonoidAlgebra.coeff_single,
      AddMonoidAlgebra.coeff_single, Finsupp.single_apply, Finsupp.single_apply]
    simp

/-- **Lower degree bound**: only `√t ^ j` with `b₊ − 3 b₋ − m ≤ j` occur in the Jones polynomial of the closure of a word
on `m + 1` strands. -/
theorem jones_lowDegree {V : BraidClosure → ℤ[T;T⁻¹]} (h : IsJones sqrtT V) (m : ℕ) (L : List (Fin m × Bool)) {j : ℤ}
    (hj : j < posCount L - 3 * negCount L - m) : (V (close ⟨m, ofWord L⟩)).coeff j = 0 := by
  have h1 := h.map toA
  have hs : Units.map toA.toMonoidHom sqrtT = sqrtT⁻¹ ^ 2 := by
    ext1
    change eval₂ (LaurentPolynomial.C : ℤ →+* ℤ[T;T⁻¹]) (sqrtT⁻¹ ^ 2) (T 1) = _
    rw [eval₂_T, zpow_one]
  rw [hs] at h1
  have h2 := degLE_jones m L
  rw [jones_eq_loop_mul sqrtT h1] at h2
  rw [← toA_apply]
  exact h2.of_loop_mul _ (by omega)

/-- `√t ↦ 1/√t`. -/
noncomputable def invT : ℤ[T;T⁻¹] →+* ℤ[T;T⁻¹] := eval₂ (LaurentPolynomial.C : ℤ →+* ℤ[T;T⁻¹]) sqrtT⁻¹

theorem invT_apply (p : ℤ[T;T⁻¹]) (j : ℤ) : (invT p).coeff (-j) = p.coeff j := by
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq =>
    rw [map_add, AddMonoidAlgebra.coeff_add, AddMonoidAlgebra.coeff_add, Finsupp.add_apply,
      Finsupp.add_apply, hp, hq]
  | C_mul_T k a =>
    have e : invT (LaurentPolynomial.C a * T k) = LaurentPolynomial.C a * T (-k) := by
      rw [invT, map_mul (eval₂ (LaurentPolynomial.C : ℤ →+* ℤ[T;T⁻¹]) sqrtT⁻¹), eval₂_C, eval₂_T, inv_zpow', sqrtT_zpow]
    rw [e, ← single_eq_C_mul_T, ← single_eq_C_mul_T, AddMonoidAlgebra.coeff_single,
      AddMonoidAlgebra.coeff_single, Finsupp.single_apply, Finsupp.single_apply]
    simp

/-- The mirror image has the coefficients in the reverse order: `V(1/t)`. -/
theorem jones_mirror_apply {V : BraidClosure → ℤ[T;T⁻¹]} (h : IsJones sqrtT V) (c : BraidClosure) (j : ℤ) :
    (V (mirror c)).coeff (-j) = (V c).coeff j := by
  have hs : Units.map invT.toMonoidHom sqrtT = sqrtT⁻¹ := by
    ext1
    change eval₂ (LaurentPolynomial.C : ℤ →+* ℤ[T;T⁻¹]) sqrtT⁻¹ (T 1) = _
    rw [eval₂_T, zpow_one]
  have h1 := h.map invT
  rw [hs] at h1
  rw [congrFun (h.mirror.unique h1) c, invT_apply]

/-- The word with every crossing reversed. -/
def flipWord {m : ℕ} (L : List (Fin m × Bool)) : List (Fin m × Bool) := L.map fun x => (x.1, !x.2)

theorem ofWord_cons {m : ℕ} (i : Fin m) (b : Bool) (L : List (Fin m × Bool)) :
    ofWord ((i, b) :: L) = (if b then σ i else (σ i)⁻¹) * ofWord L := by
  have e : FreeGroup.mk ((i, b) :: L) = FreeGroup.mk [(i, b)] * FreeGroup.mk L := by rw [FreeGroup.mul_mk]; rfl
  rw [ofWord, e, QuotientGroup.mk_mul]
  cases b
  · have : (FreeGroup.mk [(i, false)] : FreeGroup (Fin m)) = (FreeGroup.of i)⁻¹ := by
      change _ = (FreeGroup.mk [(i, true)])⁻¹
      rw [FreeGroup.inv_mk]; rfl
    rw [this]; rfl
  · rfl

theorem mirrorHom_ofWord {m : ℕ} (L : List (Fin m × Bool)) : mirrorHom m (ofWord L) = ofWord (flipWord L) := by
  induction L with
  | nil => exact _root_.map_one _
  | cons x L ih =>
    obtain ⟨i, b⟩ := x
    rw [flipWord, List.map_cons, ofWord_cons, ofWord_cons, _root_.map_mul, ih]
    cases b <;> simp [flipWord]

theorem posCount_flipWord {m : ℕ} (L : List (Fin m × Bool)) : posCount (flipWord L) = negCount L := by
  simp [posCount, negCount, flipWord, List.countP_map, Function.comp_def]

theorem negCount_flipWord {m : ℕ} (L : List (Fin m × Bool)) : negCount (flipWord L) = posCount L := by
  simp [posCount, negCount, flipWord, List.countP_map, Function.comp_def]

/-- **Upper degree bound**: only `√t ^ j` with `j ≤ 3 b₊ − b₋ + m` occur. -/
theorem jones_highDegree {V : BraidClosure → ℤ[T;T⁻¹]} (h : IsJones sqrtT V) (m : ℕ) (L : List (Fin m × Bool)) {j : ℤ}
    (hj : 3 * posCount L - negCount L + m < j) : (V (close ⟨m, ofWord L⟩)).coeff j = 0 := by
  rw [← jones_mirror_apply h, mirror_close, mirrorHom_ofWord]
  exact jones_lowDegree h m _ (by rw [posCount_flipWord, negCount_flipWord]; omega)

/-- The Jones polynomial of a closed braid is not zero: at `√t = −1` over the field with three elements it is `±1`. -/
theorem jones_ne_zero {V : BraidClosure → ℤ[T;T⁻¹]} (h : IsJones sqrtT V) (c : BraidClosure) : V c ≠ 0 := fun h0 => by
  have h1 := (h.map (eval₂ (Int.castRingHom (ZMod 3)) (-1))).eq_closureSign (by
    have hs : Units.map (eval₂ (Int.castRingHom (ZMod 3)) (-1)).toMonoidHom sqrtT = -1 := by
      ext1
      change eval₂ (Int.castRingHom (ZMod 3)) (-1) (T 1) = _
      rw [eval₂_T, zpow_one]
    rw [hs]; decide) c
  rw [h0, map_zero] at h1
  exact (((isUnit_one (M := ZMod 3)).neg.pow _).ne_zero) h1.symm

/-! ## Theorem 5 -/

/-- **Jones 1985, Theorem 5, on closed braids.** If `b₊ − 3 b₋ − n + 1 > 0` for a word on `n = m + 1` strands, its closure is
not equal to its mirror image. -/
theorem mirror_ne_of_word (m : ℕ) (L : List (Fin m × Bool)) (hL : 0 < (posCount L : ℤ) - 3 * negCount L - m) :
    mirror (close ⟨m, ofWord L⟩) ≠ close ⟨m, ofWord L⟩ := fun e => by
  obtain ⟨V, h⟩ := exists_isJones_laurent
  refine jones_ne_zero h (close ⟨m, ofWord L⟩) (LaurentPolynomial.ext fun j => ?_)
  change _ = (0 : ℤ)
  rcases lt_or_ge j (posCount L - 3 * negCount L - m) with hj | hj
  · exact jones_lowDegree h m L hj
  · rw [← jones_mirror_apply h, e]
    exact jones_lowDegree h m L (by omega)

/-- Under the same condition the closure is not the unknot. -/
theorem ne_unknot_of_word (m : ℕ) (L : List (Fin m × Bool)) (hL : 0 < (posCount L : ℤ) - 3 * negCount L - m) :
    close ⟨m, ofWord L⟩ ≠ QOU.LinkCarrier.unknot := fun e => by
  obtain ⟨V, h⟩ := exists_isJones_laurent
  have h1 := jones_lowDegree h m L hL
  rw [e, h.unknot] at h1
  exact one_ne_zero ((Finsupp.single_eq_same (a := (0 : ℤ)) (b := (1 : ℤ))).symm.trans h1)

end QOU.LinkCarrier
