import MathlibExt.QMat.GlAlgebra
import MathlibExt.QMat.SkewDerivation

/-!
# The generators of `U_q(𝔤𝔩)` as operators on functions of a quantum matrix

For a pair `a = (i < i')` of neighbours among the rows, `opE a` is the skew derivation with `E_a
X_{i'j} = X_ij`, and `opF a` the one with `F_a X_ij = X_{i'j}`. All other entries go to `0`. `opK i`
multiplies the row `i` by `q`, and `opD i` is the derivation with `D_i X_ij = X_ij`.

* `opE_mul`, `opF_mul`, `opD_mul`: the product rules, with the coproduct of `U_q(𝔤𝔩)`.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), §5, (5.23)–(5.27).
-/

set_option autoImplicit false

namespace QMat

variable {R : Type*} [CommRing R] {q qi : R} {I J : Type*} [LinearOrder I] [LinearOrder J]

variable (q qi) in
/-- `E_a` on the entries. -/
noncomputable def entE (a : Adj I) (i : I) (j : J) : Alg R q qi I J :=
  if i = a.1.2 then X R q qi a.1.1 j else 0

variable (q qi) in
/-- `F_a` on the entries. -/
noncomputable def entF (a : Adj I) (i : I) (j : J) : Alg R q qi I J :=
  if i = a.1.1 then X R q qi a.1.2 j else 0

variable (q qi) in
/-- `D_c` on the entries. -/
noncomputable def entD (c : I) (i : I) (j : J) : Alg R q qi I J :=
  if i = c then X R q qi i j else 0

/-- A triangular family is a quantum matrix if its corner satisfies the mixed relations. -/
theorem isQMat_tri {s t : I → R} {Z : I → J → Alg R q qi I J}
    (h : ∀ i k j l,
      (if i = k then q else 1) • (s i • (X R q qi i j * Z k l) + t k • (Z i j * X R q qi k l)) +
        (if i < k then q - qi else 0) •
          (s k • (X R q qi k j * Z i l) + t i • (Z k j * X R q qi i l)) =
      (if j = l then q else 1) • (s k • (X R q qi k l * Z i j) + t i • (Z k l * X R q qi i j)) +
        (if l < j then q - qi else 0) •
          (s k • (X R q qi k j * Z i l) + t i • (Z k j * X R q qi i l))) :
    IsQMat q qi (tri s t Z) := by
  intro i k j l
  refine LinearMap.ext fun u => ?_
  have h1 := congrArg (· * u.1) (isQMat_scale (R := R) (q := q) (qi := qi) (J := J) s i k j l)
  have h2 := congrArg (· * u.2) (isQMat_scale (R := R) (q := q) (qi := qi) (J := J) t i k j l)
  have h3 := congrArg (· * u.2) (h i k j l)
  simp only [LinearMap.add_apply, LinearMap.smul_apply, Module.End.mul_apply, tri_apply,
    Prod.smul_mk, Prod.mk_add_mk, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, mul_assoc]
    at h1 h2 h3 ⊢
  refine Prod.ext ?_ h2
  linear_combination (norm := module) h1 + h3

theorem adj_lt (a : Adj I) {c : I} (h1 : c ≠ a.1.1) (h2 : c ≠ a.1.2) :
    (c < a.1.1 ↔ c < a.1.2) ∧ (a.1.1 < c ↔ a.1.2 < c) := by
  refine ⟨⟨fun h => h.trans a.2.1, fun h => ?_⟩, ⟨fun h => ?_, fun h => a.2.1.trans h⟩⟩
  · exact (not_lt.1 fun h' => a.2.2 h' h).lt_of_ne h1
  · exact (not_lt.1 fun h' => a.2.2 h h').lt_of_ne h2.symm

/-- The blocks of `E_a`. -/
theorem isQMat_E (hq : q * qi = 1) (a : Adj I) :
    IsQMat q qi (tri (J := J) (fun _ => 1) (fun i => wt q qi i a) (entE q qi a)) := by
  refine isQMat_tri fun i k j l => ?_
  have hX := fun i k => isQMat_X (R := R) (q := q) (qi := qi) (I := I) (J := J) i k j l
  generalize (if j = l then q else 1) = μ at hX ⊢
  generalize (if l < j then q - qi else 0) = ν at hX ⊢
  have h0 := a.2.1
  have h3 := h0.ne
  have h4 := h0.ne'
  have h5 := h0.not_gt
  by_cases hi : i = a.1.2
  · by_cases hk : k = a.1.2
    · have e1 := hX a.1.1 a.1.2
      have e2 := hX a.1.2 a.1.1
      simp only [h0, h3, h4, h5, hi, hk, entE, wt, if_true, if_false, lt_irrefl] at e1 e2 ⊢
      linear_combination (norm := skip) e1 + qi • e2
      match_scalars <;> grind
    · by_cases hk' : k = a.1.1
      · have e1 := hX a.1.1 a.1.1
        simp only [h3, h4, h5, hi, hk', entE, wt, if_true, if_false, lt_irrefl, mul_zero,
            zero_mul] at e1 ⊢
        linear_combination (norm := module) e1
      · have e1 := hX a.1.1 k
        have h6 := (adj_lt a hk' hk).2
        simp only [h6, h4, hi, hk, hk', Ne.symm hk, Ne.symm hk', entE, wt, if_true,
          if_false, mul_zero, zero_mul] at e1 ⊢
        linear_combination (norm := module) e1
  · by_cases hk : k = a.1.2
    · by_cases hi' : i = a.1.1
      · have e1 := hX a.1.1 a.1.1
        simp only [h0, h3, h4, hi', hk, entE, wt, if_true, if_false, lt_irrefl, mul_zero,
            zero_mul] at e1 ⊢
        linear_combination (norm := skip) q • e1
        match_scalars <;> grind
      · have e1 := hX i a.1.1
        have h6 := (adj_lt a hi' hi).1
        simp only [h6, h4, hi, hk, hi', entE, wt, if_true, if_false, mul_zero,
            zero_mul] at e1 ⊢
        linear_combination (norm := module) e1
    · simp only [hi, hk, entE, if_false, zero_mul, mul_zero, smul_zero, add_zero]

/-- The blocks of `F_a`. -/
theorem isQMat_F (hq : q * qi = 1) (a : Adj I) :
    IsQMat q qi (tri (J := J) (fun i => wt qi q i a) (fun _ => 1) (entF q qi a)) := by
  refine isQMat_tri fun i k j l => ?_
  have hX := fun i k => isQMat_X (R := R) (q := q) (qi := qi) (I := I) (J := J) i k j l
  generalize (if j = l then q else 1) = μ at hX ⊢
  generalize (if l < j then q - qi else 0) = ν at hX ⊢
  have h0 := a.2.1
  have h3 := h0.ne
  have h4 := h0.ne'
  have h5 := h0.not_gt
  by_cases hi : i = a.1.1
  · by_cases hk : k = a.1.1
    · have e1 := hX a.1.1 a.1.2
      have e2 := hX a.1.2 a.1.1
      simp only [h0, h3, h4, h5, hi, hk, entF, wt, if_true, if_false, lt_irrefl] at e1 e2 ⊢
      linear_combination (norm := skip) e1 + qi • e2
      match_scalars <;> grind
    · by_cases hk' : k = a.1.2
      · have e1 := hX a.1.2 a.1.2
        simp only [h0, h3, h4, hi, hk', entF, wt, if_true, if_false, lt_irrefl, mul_zero,
            zero_mul] at e1 ⊢
        linear_combination (norm := skip) q • e1
        match_scalars <;> grind
      · have e1 := hX a.1.2 k
        have h6 := (adj_lt a hk hk').2
        simp only [h6, h3, hi, hk, hk', Ne.symm hk, Ne.symm hk', entF, wt, if_true,
          if_false, mul_zero, zero_mul] at e1 ⊢
        linear_combination (norm := module) e1
  · by_cases hk : k = a.1.1
    · by_cases hi' : i = a.1.2
      · have e1 := hX a.1.2 a.1.2
        simp only [h3, h4, h5, hi', hk, entF, wt, if_true, if_false, lt_irrefl, mul_zero,
            zero_mul] at e1 ⊢
        linear_combination (norm := module) e1
      · have e1 := hX i a.1.2
        have h6 := (adj_lt a hi hi').1
        simp only [h6, h3, hi, hk, hi', entF, wt, if_true, if_false, mul_zero,
            zero_mul] at e1 ⊢
        linear_combination (norm := module) e1
    · simp only [hi, hk, entF, if_false, zero_mul, mul_zero, smul_zero, add_zero]

/-- The blocks of `D_c`. -/
theorem isQMat_D (c : I) :
    IsQMat q qi (tri (J := J) (fun _ => 1) (fun _ => 1) (entD q qi c)) := by
  refine isQMat_tri fun i k j l => ?_
  have hX := isQMat_X (R := R) (q := q) (qi := qi) (I := I) (J := J) i k j l
  simp only [entD]
  by_cases hi : i = c <;> by_cases hk : k = c <;>
    simp only [hi, hk, if_true, if_false, mul_zero, zero_mul, smul_zero, add_zero, zero_add,
      one_smul] at hX ⊢
  · linear_combination (norm := module) (2 : R) • hX
  · linear_combination (norm := module) hX
  · linear_combination (norm := module) hX

/-! ### The operators -/

variable (R J) in
/-- The action of the generators on the rows, as linear maps. -/
noncomputable def rowOp (hq : q * qi = 1) : GlGen I → Module.End R (Alg R q qi I J)
  | .k c => (scale J fun i => if i = c then q else 1).toLinearMap
  | .k' c => (scale J fun i => if i = c then qi else 1).toLinearMap
  | .d c => skew (isQMat_D c)
  | .e a => skew (isQMat_E hq a)
  | .f a => skew (isQMat_F hq a)

variable (hq : q * qi = 1)

theorem rowOp_k_mul (c : I) (x y : Alg R q qi I J) :
    rowOp R J hq (.k c) (x * y) = rowOp R J hq (.k c) x * rowOp R J hq (.k c) y :=
  map_mul (scale J fun i => if i = c then q else 1) x y

theorem rowOp_k'_mul (c : I) (x y : Alg R q qi I J) :
    rowOp R J hq (.k' c) (x * y) = rowOp R J hq (.k' c) x * rowOp R J hq (.k' c) y :=
  map_mul (scale J fun i => if i = c then qi else 1) x y

/-- `H_a` multiplies the row `i` by the weight of `E_a`. -/
theorem gH_rowOp (a : Adj I) :
    gH (rowOp (q := q) (qi := qi) R J hq) a = (scale J fun i => wt q qi i a).toLinearMap := by
  refine LinearMap.ext fun x => (scale_scale _ _ x).trans ?_
  refine congrArg (fun s => scale J s x) (funext fun i => ?_)
  have h := a.2.1.ne'
  rw [wt]
  split_ifs with h1 h2 <;> simp_all

theorem gH'_rowOp (a : Adj I) :
    gH' (rowOp (q := q) (qi := qi) R J hq) a = (scale J fun i => wt qi q i a).toLinearMap := by
  refine LinearMap.ext fun x => (scale_scale _ _ x).trans ?_
  refine congrArg (fun s => scale J s x) (funext fun i => ?_)
  have h := a.2.1.ne'
  rw [wt]
  split_ifs with h1 h2 <;> simp_all

theorem rowOp_d_mul (c : I) (x y : Alg R q qi I J) :
    rowOp R J hq (.d c) (x * y) = rowOp R J hq (.d c) x * y + x * rowOp R J hq (.d c) y := by
  refine (skew_mul (isQMat_D c) x y).trans ?_
  rw [scale_one, scale_one]; rfl

theorem rowOp_e_mul (a : Adj I) (x y : Alg R q qi I J) :
    rowOp R J hq (.e a) (x * y) =
      rowOp R J hq (.e a) x * gH (rowOp R J hq) a y + x * rowOp R J hq (.e a) y := by
  refine (skew_mul (isQMat_E hq a) x y).trans ?_
  rw [scale_one, gH_rowOp]; rfl

theorem rowOp_f_mul (a : Adj I) (x y : Alg R q qi I J) :
    rowOp R J hq (.f a) (x * y) =
      rowOp R J hq (.f a) x * y + gH' (rowOp R J hq) a x * rowOp R J hq (.f a) y := by
  refine (skew_mul (isQMat_F hq a) x y).trans ?_
  rw [scale_one, gH'_rowOp]; rfl

theorem rowOp_k_X (c i : I) (j : J) :
    rowOp R J hq (.k c) (X R q qi i j) = (if i = c then q else 1) • X R q qi i j := scale_X _ _ _

theorem rowOp_k'_X (c i : I) (j : J) :
    rowOp R J hq (.k' c) (X R q qi i j) = (if i = c then qi else 1) • X R q qi i j := scale_X _ _ _

theorem rowOp_d_X (c i : I) (j : J) :
    rowOp R J hq (.d c) (X R q qi i j) = if i = c then X R q qi i j else 0 := skew_X _ _ _

theorem rowOp_e_X (a : Adj I) (i : I) (j : J) :
    rowOp R J hq (.e a) (X R q qi i j) = if i = a.1.2 then X R q qi a.1.1 j else 0 := skew_X _ _ _

theorem rowOp_f_X (a : Adj I) (i : I) (j : J) :
    rowOp R J hq (.f a) (X R q qi i j) = if i = a.1.1 then X R q qi a.1.2 j else 0 := skew_X _ _ _

theorem rowOp_one : ∀ x : GlGen I, rowOp (q := q) (qi := qi) R J hq x 1 =
    match x with | .k _ => 1 | .k' _ => 1 | _ => 0
  | .k _ => map_one (scale J _)
  | .k' _ => map_one (scale J _)
  | .d _ => skew_one _
  | .e _ => skew_one _
  | .f _ => skew_one _

end QMat
