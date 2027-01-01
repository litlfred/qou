import CompactQuantumMetrics.OqSLStrand
import MathlibExt.KoszulPair.NoSelfPairing

/-!
# The crossing form of `O_q(SL_n)`

`R` is a commutative ring, `q` and `r` are units with `r ^ n * q = 1`, for example `q = (t ^ n)⁻¹` and `r = t` for a
unit `t`. Then `O_q(SL_n)` is dual quasitriangular (`slQuasitriangular`), for every `n`: there is an invertible
functional `R` on `O_q(SL_n) ⊗ O_q(SL_n)`, multiplicative in the first slot and anti-multiplicative in the second, with
`y₁ x₁ R(x₂, y₂) = R(x₁, y₁) x₂ y₂`. On generators it is the crossing of `KoszulPair`:
`R(x_ki, x_lj) = crossing q r i j l k`. So its comodules form a braided category.

* `slotHom`: `x ↦ R(x, x_lj)` is an algebra map to the endomorphisms of `Rⁿ`. The crossing satisfies the FRT relations, and
  `r ^ n * q = 1` says that their quantum determinant is one.
* `isFRT_slot`, `slot_det`: these functionals satisfy the FRT relations in the opposite convolution algebra, with
  quantum determinant one. Both sides are matrices of algebra maps, so generators are enough (`MulFam.intertwine`).
* `formHom`: so `y ↦ R(·, y)` is an algebra map to the opposite convolution algebra.
* `comm_right`: the commutation rule, from the generators (`comm_gen`).
* `crossForm_mul_inv`, `crossForm_inv_mul`: the inverse is `R(S x, y)`.
-/

set_option autoImplicit false

open TensorProduct MulOpposite

namespace QOU.AlgebraicSubstrate.OqMat

open MathlibExt.KoszulPair

variable {R : Type*} [CommRing R] {n : ℕ} (q r : Rˣ)

/-! ### Endomorphisms of `Rⁿ` by their entries -/

section Entries

/-- The endomorphism `e_j ↦ ∑ c_lj e_l`. -/
def ofEntries (c : Fin n → Fin n → R) : Module.End R (Fin n → R) where
  toFun v l := ∑ j, c l j * v j
  map_add' v w := funext fun l => by simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]
  map_smul' t v := funext fun l => by
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => mul_left_comm _ _ _

/-- The coefficient of `e_l` in the image of `e_j`. -/
def endEntry (l j : Fin n) : Module.End R (Fin n → R) →ₗ[R] R where
  toFun f := f (Pi.single j 1) l
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem endEntry_apply (l j : Fin n) (f : Module.End R (Fin n → R)) : endEntry l j f = f (Pi.single j 1) l := rfl

theorem endEntry_ofEntries (c : Fin n → Fin n → R) (l j : Fin n) : endEntry l j (ofEntries c) = c l j := by
  change ∑ m, c l m * (Pi.single j 1 : Fin n → R) m = _
  rw [Finset.sum_eq_single j (fun m _ hm => by rw [Pi.single_eq_of_ne hm, mul_zero]) (by simp), Pi.single_eq_same, mul_one]

theorem end_ext {f g : Module.End R (Fin n → R)} (h : ∀ l j, endEntry l j f = endEntry l j g) : f = g :=
  (Pi.basisFun R (Fin n)).ext fun j => funext fun l => by rw [Pi.basisFun_apply]; exact h l j

theorem endEntry_one (l j : Fin n) : endEntry l j (1 : Module.End R (Fin n → R)) = if l = j then 1 else 0 :=
  Pi.single_apply _ _ _

theorem endEntry_mul (l j : Fin n) (f g : Module.End R (Fin n → R)) :
    endEntry l j (f * g) = ∑ m, endEntry l m f * endEntry m j g := by
  have h : g (Pi.single j 1) = ∑ m, endEntry m j g • (Pi.single m 1 : Fin n → R) := by
    conv_lhs => rw [← Finset.univ_sum_single (g (Pi.single j 1))]
    exact Finset.sum_congr rfl fun m _ => by rw [← Pi.single_smul, smul_eq_mul, mul_one]; rfl
  change f (g (Pi.single j 1)) l = _
  rw [h, map_sum, Finset.sum_apply]
  exact Finset.sum_congr rfl fun m _ => by rw [map_smul, Pi.smul_apply, smul_eq_mul, mul_comm]; rfl

/-- The endomorphism `e_j ↦ d_j e_j`. -/
def diagEnd (d : Fin n → R) : Module.End R (Fin n → R) := ofEntries fun l j => if l = j then d l else 0

/-- The endomorphism `e_b ↦ c e_a`, zero on the other basis vectors. -/
def unitEnd (a b : Fin n) (c : R) : Module.End R (Fin n → R) := ofEntries fun l j => if a = l ∧ b = j then c else 0

theorem diagEnd_mul_diagEnd (d d' : Fin n → R) : diagEnd d * diagEnd d' = diagEnd fun l => d l * d' l :=
  end_ext fun l j => by
    rw [endEntry_mul]; simp only [diagEnd, endEntry_ofEntries]
    rw [Finset.sum_eq_single l (fun m _ hm => by rw [ite_eq_right hm.symm, zero_mul]) (by simp), ite_eq_left rfl]
    split_ifs <;> simp

theorem diagEnd_one : diagEnd (fun _ => 1 : Fin n → R) = 1 :=
  end_ext fun l j => by rw [diagEnd, endEntry_ofEntries, endEntry_one]

theorem diagEnd_mul_unitEnd (d : Fin n → R) (a b : Fin n) (c : R) : diagEnd d * unitEnd a b c = unitEnd a b (d a * c) :=
  end_ext fun l j => by
    rw [endEntry_mul]; simp only [diagEnd, unitEnd, endEntry_ofEntries]
    rw [Finset.sum_eq_single l (fun m _ hm => by rw [ite_eq_right hm.symm, zero_mul]) (by simp), ite_eq_left rfl]
    split_ifs with h
    · rw [h.1]
    · rw [mul_zero]

theorem unitEnd_mul_diagEnd (d : Fin n → R) (a b : Fin n) (c : R) : unitEnd a b c * diagEnd d = unitEnd a b (c * d b) :=
  end_ext fun l j => by
    rw [endEntry_mul]; simp only [diagEnd, unitEnd, endEntry_ofEntries]
    rw [Finset.sum_eq_single j (fun m _ hm => by rw [ite_eq_right hm, mul_zero]) (by simp), ite_eq_left rfl]
    split_ifs with h
    · rw [h.2]
    · rw [zero_mul]

theorem unitEnd_mul_same (a b e : Fin n) (c c' : R) : unitEnd a b c * unitEnd b e c' = unitEnd a e (c * c') :=
  end_ext fun l j => by
    rw [endEntry_mul]; simp only [unitEnd, endEntry_ofEntries]
    rw [Finset.sum_eq_single b (fun m _ hm => by rw [ite_eq_right fun h => hm h.2.symm, zero_mul]) (by simp)]
    by_cases h1 : a = l <;> by_cases h2 : e = j <;> simp [h1, h2]

theorem unitEnd_mul_of_ne {a b b' e : Fin n} (h : b ≠ b') (c c' : R) : unitEnd a b c * unitEnd b' e c' = 0 :=
  end_ext fun l j => by
    rw [endEntry_mul, map_zero]; simp only [unitEnd, endEntry_ofEntries]
    refine Finset.sum_eq_zero fun m _ => ?_
    by_cases hm : b = m
    · rw [ite_eq_right fun h' : b' = m ∧ e = j => h (hm.trans h'.1.symm), mul_zero]
    · rw [ite_eq_right fun h' : a = l ∧ b = m => hm h'.2, zero_mul]

theorem smul_unitEnd (t : R) (a b : Fin n) (c : R) : t • unitEnd a b c = unitEnd a b (t * c) :=
  end_ext fun l j => by
    rw [map_smul]; simp only [unitEnd, endEntry_ofEntries]
    split_ifs <;> simp

@[simp] theorem unitEnd_zero (a b : Fin n) : unitEnd a b (0 : R) = 0 :=
  end_ext fun l j => by rw [unitEnd, endEntry_ofEntries, map_zero, ite_self]

end Entries

/-- The crossing with a generator in the first slot, `e_j ↦ ∑ R(x_ki, x_lj) e_l`. -/
def crossEnd (k i : Fin n) : Module.End R (Fin n → R) := ofEntries fun l j => crossing q r i j l k

theorem crossEnd_self (i : Fin n) : crossEnd q r i i = diagEnd fun l => if l = i then (r * q : R) else r := by
  refine end_ext fun l j => ?_
  rw [crossEnd, diagEnd, endEntry_ofEntries, endEntry_ofEntries]
  rcases eq_or_ne l j with rfl | h
  · rcases eq_or_ne l i with rfl | h'
    · simp [crossing]
    · simp [crossing, h', h'.symm]
  · rcases eq_or_ne i j with rfl | h'
    · simp [crossing, h]
    · simp [crossing, h, h']

/-- The scale of the off-diagonal entries. -/
def offScale (k i : Fin n) : R := if i < k then r * (q - (q⁻¹ : Rˣ)) else 0

theorem offScale_eq_zero {k i : Fin n} (h : ¬ i < k) : offScale q r k i = 0 := ite_eq_right h

theorem crossEnd_ne {k i : Fin n} (h : k ≠ i) : crossEnd q r k i = unitEnd i k (offScale q r k i) := by
  refine end_ext fun l j => ?_
  rw [crossEnd, unitEnd, endEntry_ofEntries, endEntry_ofEntries]
  simp only [crossing, h, and_false, ite_false, zero_add, offScale]
  by_cases h1 : l = i
  · by_cases h2 : k = j
    · subst h1 h2; simp
    · simp [h1, h2]
  · simp [h1, Ne.symm h1]

/-- **The crossing satisfies the FRT relations**, as an array of endomorphisms. -/
theorem isFRT_crossEnd : IsFRT (R := R) (q := q) (crossEnd (n := n) q r) where
  row {i j l} h := by
    rcases eq_or_ne i j with rfl | hj
    · rw [crossEnd_ne q r h.ne, offScale_eq_zero q r h.not_gt]; simp
    · rcases eq_or_ne i l with rfl | hl
      · rw [crossEnd_ne q r hj, crossEnd_self, unitEnd_mul_diagEnd, diagEnd_mul_unitEnd, smul_unitEnd]
        congr 1; simp [hj.symm]; ring
      · rw [crossEnd_ne q r hj, crossEnd_ne q r hl, unitEnd_mul_of_ne hl _ _,
          unitEnd_mul_of_ne hj _ _, smul_zero]
  col {i k j} h := by
    rcases eq_or_ne i j with rfl | hi
    · rw [crossEnd_ne q r h.ne', crossEnd_self, unitEnd_mul_diagEnd, diagEnd_mul_unitEnd, smul_unitEnd]
      congr 1; simp [h.ne']; ring
    · rcases eq_or_ne k j with rfl | hk
      · rw [crossEnd_ne q r h.ne, offScale_eq_zero q r h.not_gt]; simp
      · rw [crossEnd_ne q r hi, crossEnd_ne q r hk, unitEnd_mul_of_ne hi _ _,
          unitEnd_mul_of_ne hk _ _, smul_zero]
  anti {i k j l} h h' := by
    rcases eq_or_ne i j with rfl | hi
    · rw [crossEnd_ne q r (h'.trans h).ne', crossEnd_self, unitEnd_mul_diagEnd, diagEnd_mul_unitEnd]
      congr 1; simp [h'.ne, h.ne']; ring
    · by_cases hj : j < i
      · rw [crossEnd_ne q r hi, crossEnd_ne q r (h'.trans (hj.trans h)).ne', unitEnd_mul_of_ne (h'.trans hj).ne' _ _, unitEnd_mul_of_ne (hj.trans h).ne' _ _]
      · rw [crossEnd_ne q r hi, offScale_eq_zero q r hj]; simp
  diag {i k j l} h h' := by
    rcases eq_or_ne i j with rfl | hi
    · rw [crossEnd_ne q r h'.ne, offScale_eq_zero q r h'.not_gt]
      rcases eq_or_ne k l with rfl | hk
      · rw [crossEnd_self, crossEnd_self, diagEnd_mul_diagEnd, diagEnd_mul_diagEnd]
        simp [mul_comm]
      · rw [crossEnd_ne q r hk, crossEnd_self, unitEnd_mul_diagEnd, diagEnd_mul_unitEnd]
        simp [h'.ne', h.ne', mul_comm]
    · rcases eq_or_ne k l with rfl | hk
      · rw [crossEnd_ne q r h.ne, offScale_eq_zero q r h.not_gt, crossEnd_ne q r hi, crossEnd_self, unitEnd_mul_diagEnd,
          diagEnd_mul_unitEnd]
        simp [h'.ne, h.ne, mul_comm]
      · by_cases hj : j < i
        · rw [crossEnd_ne q r hi, crossEnd_ne q r hk, unitEnd_mul_of_ne (hj.trans h).ne' _ _, zero_add]
          rcases eq_or_ne i l with rfl | hl
          · rw [crossEnd_ne q r (hj.trans h).ne', crossEnd_self, unitEnd_mul_same, diagEnd_mul_unitEnd,
              smul_unitEnd]
            congr 1; simp [offScale, hj, h, hj.trans h, hj.ne]; ring
          · rw [unitEnd_mul_of_ne hl _ _, crossEnd_ne q r hl, crossEnd_ne q r (hj.trans h).ne',
              unitEnd_mul_of_ne hi _ _, smul_zero]
        · rw [crossEnd_ne q r hi, offScale_eq_zero q r hj, crossEnd_ne q r (fun e => hj (e ▸ h') : i ≠ l),
            offScale_eq_zero q r fun e => hj (h'.trans e)]
          simp

/-- A triangular array with the FRT relations has the determinant of its diagonal. -/
theorem det_of_lower {B : Type*} [Ring B] [Algebra R B] (y : Fin n → Fin n → B) (hy : ∀ k i, k < i → y k i = 0) :
    minor q y Finset.univ Finset.univ = (List.ofFn fun i => y i i).prod := by
  rw [det_eq_sum_perm, Finset.sum_eq_single 1]
  · have h0 : inversions (1 : Equiv.Perm (Fin n)) = 0 := by
      rw [inversions, Finset.filter_false_of_mem, Finset.card_empty]
      rintro ⟨a, b⟩ - ⟨h1, h2⟩
      exact lt_asymm h1 h2
    rw [h0, pow_zero, one_smul]; rfl
  · intro σ _ hσ
    obtain ⟨i, hi⟩ : ∃ i, i < σ i := by
      by_contra hc
      push Not at hc
      have key : ∀ (m : ℕ) (i : Fin n), (i : ℕ) = m → σ i = i := fun m => by
        induction m using Nat.strong_induction_on with
        | _ m ih =>
          intro i him
          refine (hc i).eq_or_lt.resolve_right fun hlt => hlt.ne (σ.injective (ih _ ?_ (σ i) rfl))
          rw [← him]; exact hlt
      exact hσ (Equiv.ext fun i => key i i rfl)
    have h0 : (0 : B) ∈ List.ofFn fun i => y i (σ i) := (List.mem_ofFn' _ _).2 ⟨i, hy _ _ hi⟩
    rw [List.prod_eq_zero h0, smul_zero]
  · simp

theorem crossEnd_det (hr : (r : R) ^ n * q = 1) : minor q (crossEnd (n := n) q r) Finset.univ Finset.univ = 1 := by
  rw [det_of_lower q _ fun k i h => by rw [crossEnd_ne q r h.ne, offScale_eq_zero q r h.not_gt, unitEnd_zero]]
  simp only [crossEnd_self]
  have h : ∀ (m : ℕ) (d : Fin m → Fin n → R), (List.ofFn fun i => diagEnd (d i)).prod =
      diagEnd fun l => ∏ i, d i l := fun m d => by
    induction m with
    | zero => simp [diagEnd_one]
    | succ m ih => rw [List.ofFn_succ, List.prod_cons, ih, diagEnd_mul_diagEnd]; simp [Fin.prod_univ_succ]
  rw [h, ← diagEnd_one]
  congr 1
  funext l
  have h1 : ∀ i : Fin n, (if l = i then (r * q : R) else r) = r * if l = i then (q : R) else 1 := fun i => by
    split_ifs <;> simp
  simp only [h1, Finset.prod_mul_distrib, Finset.prod_ite_eq, Finset.mem_univ, ite_true, Finset.prod_const,
    Finset.card_univ, Fintype.card_fin, hr]

/-- An algebra map out of `O_q(M_n)` sends the determinant to the determinant of the array. -/
theorem lift_qdet {B : Type*} [Ring B] [Algebra R B] {y : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y) :
    lift y hy (qdet R q n) = minor q y Finset.univ Finset.univ := by
  rw [qdet_eq_sum_perm, det_eq_sum_perm, map_sum]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [map_smul, map_list_prod, List.map_ofFn]
  simp only [Function.comp_def, lift_x]

/-- **The first slot of the crossing form**: `x ↦ R(x, x_lj)`, an algebra map to the endomorphisms of `Rⁿ`. -/
noncomputable def slotHom (hr : (r : R) ^ n * q = 1) : OqSL R q n →ₐ[R] Module.End R (Fin n → R) :=
  slLift (lift _ (isFRT_crossEnd q r)) ((lift_qdet q _).trans (crossEnd_det q r hr))

theorem slotHom_slx (hr : (r : R) ^ n * q = 1) (k i : Fin n) : slotHom q r hr (slx R q n k i) = crossEnd q r k i := by
  rw [slotHom, slx, slLift_toSL, lift_x]

/-! ### Multiplicative families of functionals -/

section Families

open DualQuasiBialgebra

variable {H : Type*} [Ring H] [Bialgebra R H] {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]

/-- A matrix of functionals that is a map of algebras to matrices. -/
structure MulFam (u : α → α → Functional R H) : Prop where
  one : ∀ a b, u a b 1 = if a = b then 1 else 0
  mul : ∀ a b x y, u a b (x * y) = ∑ c, u a c x * u c b y

omit [DecidableEq α] [DecidableEq β] in
/-- The convolution of two functionals on a product. -/
theorem conv_mul_apply {u v : Functional R H} {a a' : α → Functional R H} {b b' : β → Functional R H}
    (hu : ∀ x y, u (x * y) = ∑ c, a c x * a' c y) (hv : ∀ x y, v (x * y) = ∑ d, b d x * b' d y) (x y : H) :
    (u * v) (x * y) = ∑ c, ∑ d, (a c * b d) x * (a' c * b' d) y := by
  simp only [functional_mul_apply, Bialgebra.comul_mul]
  generalize Coalgebra.comul (R := R) x = s
  generalize Coalgebra.comul (R := R) y = t
  induction s with
  | add s s' h h' => simp only [add_mul, map_add, h, h', Finset.sum_add_distrib]
  | tmul x₁ x₂ =>
    induction t with
    | add t t' h h' => simp only [mul_add, map_add, h, h', Finset.sum_add_distrib]
    | tmul y₁ y₂ =>
      simp only [Algebra.TensorProduct.tmul_mul_tmul, TensorProduct.map_tmul, TensorProduct.lid_tmul, smul_eq_mul,
        Convolution.lin_apply, hu, hv, Finset.sum_mul_sum]
      exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring

theorem conv_one_apply (u v : Functional R H) : (u * v) 1 = u 1 * v 1 := by
  rw [functional_mul_apply, Bialgebra.comul_one, Algebra.TensorProduct.one_def]; rfl

/-- The convolution of two multiplicative families. -/
theorem MulFam.conv {u : α → α → Functional R H} {v : β → β → Functional R H} (hu : MulFam u) (hv : MulFam v) :
    MulFam fun p p' : α × β => u p.1 p'.1 * v p.2 p'.2 where
  one p p' := by
    rw [conv_one_apply, hu.one, hv.one]
    by_cases h1 : p.1 = p'.1 <;> by_cases h2 : p.2 = p'.2 <;> simp [h1, h2, Prod.ext_iff]
  mul p p' x y := by rw [conv_mul_apply (hu.mul _ _) (hv.mul _ _), Fintype.sum_prod_type]

omit [Fintype α] in
/-- The counit, as a family of any size. -/
theorem counit_mul_apply (x y : H) : (1 : Functional R H) (x * y) = (1 : Functional R H) x * (1 : Functional R H) y :=
  Bialgebra.counit_mul x y

/-- **The intertwiner principle**: a matrix that intertwines two families on generators intertwines them. -/
theorem MulFam.intertwine {u : α → α → Functional R H} {v : β → β → Functional R H} (hu : MulFam u) (hv : MulFam v)
    (T : α → β → R) {s : Set H} (hs : Algebra.adjoin R s = ⊤)
    (h : ∀ x ∈ s, ∀ a b, ∑ c, u a c x * T c b = ∑ d, T a d * v d b x) (x : H) (a : α) (b : β) :
    ∑ c, u a c x * T c b = ∑ d, T a d * v d b x := by
  have hx : x ∈ Algebra.adjoin R s := hs ▸ Algebra.mem_top
  induction hx using Algebra.adjoin_induction generalizing a b with
  | mem x hx => exact h x hx a b
  | algebraMap c =>
    simp only [Algebra.algebraMap_eq_smul_one, map_smul, hu.one, hv.one]
    simp [mul_comm]
  | add x y _ _ hx hy => simp only [map_add, add_mul, mul_add, Finset.sum_add_distrib, hx, hy]
  | mul x y _ _ hx hy =>
    calc ∑ c, u a c (x * y) * T c b = ∑ e, u a e x * ∑ c, u e c y * T c b := by
          simp only [hu.mul, Finset.sum_mul, Finset.mul_sum, mul_assoc]; exact Finset.sum_comm
      _ = ∑ d, (∑ e, u a e x * T e d) * v d b y := by
          simp only [hy, Finset.sum_mul, Finset.mul_sum, mul_assoc]; exact Finset.sum_comm
      _ = _ := by
          simp only [hx, hv.mul, Finset.sum_mul, Finset.mul_sum, mul_assoc]; exact Finset.sum_comm

end Families

/-! ### The second slot -/

section SecondSlot

open DualQuasiBialgebra

variable (hr : (r : R) ^ n * q = 1)

/-- The functional `x ↦ R(x, x_lj)`. -/
noncomputable def slot (l j : Fin n) : Functional R (OqSL R q n) :=
  Convolution.of (endEntry l j ∘ₗ (slotHom q r hr).toLinearMap)

theorem slot_apply (l j : Fin n) (x : OqSL R q n) : slot q r hr l j x = endEntry l j (slotHom q r hr x) := rfl

theorem slot_slx (l j k i : Fin n) : slot q r hr l j (slx R q n k i) = crossing q r i j l k := by
  rw [slot_apply, slotHom_slx, crossEnd, endEntry_ofEntries]

theorem mulFam_slot : MulFam (slot q r hr) where
  one a b := by rw [slot_apply, map_one, endEntry_one]
  mul a b x y := by rw [slot_apply, map_mul, endEntry_mul]; rfl

theorem conv_slx (u v : Functional R (OqSL R q n)) (k i : Fin n) :
    (u * v) (slx R q n k i) = ∑ m, u (slx R q n k m) * v (slx R q n m i) := by
  rw [functional_mul_apply, sl_comul_x]
  simp only [map_sum]
  rfl

/-- The values of a functional on the generators, as a linear map. -/
noncomputable def genLin : (Functional R (OqSL R q n))ᵐᵒᵖ →ₗ[R] Module.End R (Fin n → R) where
  toFun u := ofEntries fun i k => unop u (slx R q n k i)
  map_add' u v := end_ext fun i k => by rw [map_add]; simp only [endEntry_ofEntries]; rfl
  map_smul' c u := end_ext fun i k => by rw [map_smul]; simp only [endEntry_ofEntries]; rfl

theorem endEntry_genLin (u : (Functional R (OqSL R q n))ᵐᵒᵖ) (i k : Fin n) :
    endEntry i k (genLin q u) = unop u (slx R q n k i) := endEntry_ofEntries _ _ _

/-- The values of a functional on the generators, an algebra map to the endomorphisms of `Rⁿ`. -/
noncomputable def genHom : (Functional R (OqSL R q n))ᵐᵒᵖ →ₐ[R] Module.End R (Fin n → R) :=
  AlgHom.ofLinearMap (genLin q)
    (end_ext fun i k => by
      rw [endEntry_genLin, endEntry_one]
      change Coalgebra.counit (R := R) (slx R q n k i) = _
      rw [sl_counit_x]; simp [eq_comm])
    (fun u v => end_ext fun i k => by
      rw [endEntry_mul]
      simp only [endEntry_genLin]
      change (unop v * unop u) (slx R q n k i) = _
      rw [conv_slx]
      exact Finset.sum_congr rfl fun _ _ => mul_comm _ _)

theorem genHom_apply (u : (Functional R (OqSL R q n))ᵐᵒᵖ) (i k : Fin n) :
    endEntry i k (genHom q u) = unop u (slx R q n k i) := endEntry_genLin q u i k

theorem crossing_symm (i j a b : Fin n) : crossing q r i j a b = crossing q r a b i j := by
  have e1 : (a = j ∧ b = i) ↔ (i = b ∧ j = a) := by rw [and_comm, eq_comm, @eq_comm _ a]
  have e2 : (a = i ∧ b = j ∧ i < j) ↔ (i = a ∧ j = b ∧ a < b) :=
    ⟨fun ⟨h1, h2, h3⟩ => ⟨h1.symm, h2.symm, h1 ▸ h2 ▸ h3⟩, fun ⟨h1, h2, h3⟩ => ⟨h1.symm, h2.symm, h1 ▸ h2 ▸ h3⟩⟩
  unfold crossing
  simp only [e1, e2]
  congr 1
  split_ifs with h h1 h2 h2 <;> first | rfl | (exfalso; omega)

theorem genHom_slot (l j : Fin n) : genHom q (op (slot q r hr l j)) = crossEnd q r j l :=
  end_ext fun i k => by
    rw [genHom_apply, crossEnd, endEntry_ofEntries]
    exact (slot_slx q r hr l j k i).trans (crossing_symm q r _ _ _ _)

/-- **The functionals of the second slot satisfy the FRT relations**, in the opposite algebra. -/
theorem isFRT_slot : IsFRT (R := R) (q := q) fun l j => op (slot q r hr l j) := by
  rw [isFRT_iff]
  intro i k j l
  let T : Fin n × Fin n → Fin n × Fin n → R := fun p p' =>
    (if p' = p then braidDiag q p.2 p.1 else 0) + if p' = p.swap then braidSwap R p.2 p.1 else 0
  have hT1 : ∀ (f : Fin n × Fin n → R) p, ∑ c, T p c * f c = braidDiag q p.2 p.1 * f p + braidSwap R p.2 p.1 * f p.swap :=
    fun f p => by simp [T, add_mul, Finset.sum_add_distrib, ite_mul]
  have hT2 : ∀ (f : Fin n × Fin n → R) p, ∑ c, f c * T c p = braidDiag q p.2 p.1 * f p + braidSwap R p.2 p.1 * f p.swap :=
    fun f p => by
      have e : ∀ c : Fin n × Fin n, (p = c.swap) ↔ (c = p.swap) := fun c =>
        ⟨fun h => by rw [h, Prod.swap_swap], fun h => by rw [h, Prod.swap_swap]⟩
      simp only [T, mul_add, Finset.sum_add_distrib, mul_ite, mul_zero, e, Finset.sum_ite_eq, Finset.sum_ite_eq',
        Finset.mem_univ, ite_true, Prod.fst_swap, Prod.snd_swap, braidSwap_comm p.1 p.2]
      ring
  have h := fun x => ((mulFam_slot q r hr).conv (mulFam_slot q r hr)).intertwine
    ((mulFam_slot q r hr).conv (mulFam_slot q r hr)) T (adjoin_slx R q n) (by
      rintro _ ⟨⟨c, d⟩, rfl⟩ ⟨k, i⟩ ⟨l, j⟩
      rw [hT1, hT2]
      have h1 := congrArg (endEntry d c) ((isFRT_iff _).1 (isFRT_crossEnd (n := n) q r).transpose i k j l)
      simp only [← genHom_slot q r hr, ← map_mul, ← map_smul, ← map_add] at h1
      rw [genHom_apply, genHom_apply] at h1
      exact h1.symm) x (k, i) (l, j)
  refine unop_injective (Convolution.ext fun x => ?_)
  have h2 := h x
  rw [hT1, hT2] at h2
  exact h2.symm

/-- Products of the functionals of the second slot. -/
noncomputable def slotWord (m : ℕ) (f g : Fin m → Fin n) : Functional R (OqSL R q n) :=
  unop (List.ofFn fun i => op (slot q r hr (f i) (g i))).prod

theorem slotWord_succ (m : ℕ) (f g : Fin (m + 1) → Fin n) : slotWord q r hr (m + 1) f g =
    slotWord q r hr m (fun i => f i.succ) (fun i => g i.succ) * slot q r hr (f 0) (g 0) := by
  rw [slotWord, List.ofFn_succ, List.prod_cons]; rfl

theorem mulFam_slotWord : ∀ m, MulFam (slotWord q r hr m)
  | 0 => ⟨fun a b => by
      rw [Subsingleton.elim a b, ite_eq_left rfl]; exact Bialgebra.counit_one, fun a b x y => by
      rw [Fintype.sum_unique]; exact Bialgebra.counit_mul x y⟩
  | m + 1 => by
    have h := (mulFam_slotWord m).conv (mulFam_slot q r hr)
    refine ⟨fun a b => ?_, fun a b x y => ?_⟩
    · rw [slotWord_succ]
      refine (h.one (fun i => a i.succ, a 0) (fun i => b i.succ, b 0)).trans (if_congr ?_ rfl rfl)
      rw [Prod.ext_iff]
      exact ⟨fun ⟨h1, h2⟩ => funext (Fin.cases h2 (congrFun h1)), fun h => h ▸ ⟨rfl, rfl⟩⟩
    · rw [slotWord_succ]
      refine (h.mul (fun i => a i.succ, a 0) (fun i => b i.succ, b 0) x y).trans ?_
      rw [← ((Equiv.prodComm _ _).trans (Fin.consEquiv fun _ : Fin (m + 1) => Fin n)).sum_comp]
      refine Finset.sum_congr rfl fun c _ => ?_
      rw [slotWord_succ, slotWord_succ]; rfl

/-- The determinant as a sum over words. -/
theorem minor_eq_sum_words {B : Type*} [Ring B] [Algebra R B] (y : Fin n → Fin n → B) :
    minor q y Finset.univ Finset.univ = ∑ w : Fin n → Fin n, MathlibExt.RegularRank.quantumForm (fun _ _ => q) (List.ofFn w) •
      (List.ofFn fun i => y i (w i)).prod := by
  rw [det_eq_sum_perm]
  refine Finset.sum_of_injOn (fun σ => ⇑σ) (fun a _ b _ h => DFunLike.coe_injective h)
    (fun _ _ => Finset.mem_coe.2 (Finset.mem_univ _)) ?_ ?_
  · intro f _ hf
    rw [MathlibExt.RegularRank.quantumForm_ofFn, ite_eq_right fun h => hf ⟨Equiv.ofBijective f
      (Finite.injective_iff_bijective.1 h), Finset.mem_coe.2 (Finset.mem_univ _), rfl⟩, zero_smul]
  · intro σ _
    rw [MathlibExt.RegularRank.quantumForm_ofFn, ite_eq_left σ.injective]; rfl

theorem slot_det : minor q (fun l j => op (slot q r hr l j)) Finset.univ Finset.univ = 1 := by
  refine unop_injective (Convolution.ext fun x => ?_)
  have hc : MulFam fun _ _ : Unit => (1 : Functional R (OqSL R q n)) :=
    ⟨fun _ _ => by rw [ite_eq_left (Subsingleton.elim _ _)]; exact Bialgebra.counit_one,
      fun _ _ x y => by rw [Fintype.sum_unique]; exact Bialgebra.counit_mul x y⟩
  have h := (mulFam_slotWord q r hr n).intertwine hc
    (fun w _ => MathlibExt.RegularRank.quantumForm (fun _ _ => q) (List.ofFn w)) (adjoin_slx R q n) (by
      rintro _ ⟨⟨c, d⟩, rfl⟩ v -
      have h1 := congrArg (endEntry d c) (sum_quantumForm_row (isFRT_crossEnd (n := n) q r).transpose
        ((minor_transpose (isFRT_crossEnd q r) _ _).trans (crossEnd_det q r hr)) v)
      simp only [← genHom_slot q r hr] at h1
      have h2 : ∀ w : Fin n → Fin n, (List.ofFn fun i => genHom q (op (slot q r hr (v i) (w i)))).prod =
          genHom q (op (slotWord q r hr n v w)) := fun w => by
        rw [slotWord, op_unop, map_list_prod, List.map_ofFn]; rfl
      simp only [h2, map_sum, map_smul, genHom_apply, endEntry_one, smul_eq_mul, unop_op] at h1
      rw [Fintype.sum_unique (fun _ : Unit => _)]
      refine (Finset.sum_congr rfl fun w _ => mul_comm _ _).trans (h1.trans ?_)
      congr 1
      change _ = Coalgebra.counit (R := R) (slx R q n c d)
      rw [sl_counit_x]; simp [eq_comm]) x id ()
  rw [Fintype.sum_unique (fun _ : Unit => _)] at h
  have h3 : MathlibExt.RegularRank.quantumForm (fun _ _ => q) (List.ofFn (id : Fin n → Fin n)) = (1 : R) := by
    rw [MathlibExt.RegularRank.quantumForm_ofFn, ite_eq_left Function.injective_id, Finset.filter_false_of_mem,
      Finset.card_empty, pow_zero]
    rintro ⟨a, b⟩ - ⟨h1, h2⟩
    exact lt_asymm h1 h2
  rw [h3, _root_.one_mul] at h
  rw [minor_eq_sum_words]
  refine Eq.trans ?_ h
  refine (map_sum ((Convolution.evalHom x).comp (opLinearEquiv R).symm.toLinearMap) _ _).trans ?_
  exact Finset.sum_congr rfl fun w _ => mul_comm _ _

/-- **The second slot**, an algebra map from `O_q(SL_n)` to the opposite of its convolution algebra. -/
noncomputable def formHom : OqSL R q n →ₐ[R] (Functional R (OqSL R q n))ᵐᵒᵖ :=
  slLift (lift _ (isFRT_slot q r hr)) ((lift_qdet q _).trans (slot_det q r hr))

theorem formHom_slx (l j : Fin n) : formHom q r hr (slx R q n l j) = op (slot q r hr l j) := by
  rw [formHom, slx, slLift_toSL, lift_x]

/-- **The crossing form**: `R(x, y)`, multiplicative in `x` and anti-multiplicative in `y`. -/
noncomputable def crossForm : Functional R (OqSL R q n ⊗[R] OqSL R q n) :=
  Convolution.of (TensorProduct.lift (LinearMap.flip
    ((opLinearEquiv R).symm.toLinearMap ∘ₗ (formHom q r hr).toLinearMap :
      OqSL R q n →ₗ[R] (OqSL R q n →ₗ[R] R))))

theorem crossForm_tmul (x y : OqSL R q n) : crossForm q r hr (x ⊗ₜ y) = unop (formHom q r hr y) x := rfl

theorem crossForm_slx (k i l j : Fin n) :
    crossForm q r hr (slx R q n k i ⊗ₜ slx R q n l j) = crossing q r i j l k := by
  rw [crossForm_tmul, formHom_slx]; exact slot_slx q r hr l j k i

theorem crossForm_slot (x : OqSL R q n) (l j : Fin n) :
    crossForm q r hr (x ⊗ₜ slx R q n l j) = slot q r hr l j x := by
  rw [crossForm_tmul, formHom_slx]; rfl

theorem crossForm_right (a b c : OqSL R q n) : crossForm q r hr (a ⊗ₜ (b * c)) =
    TensorProduct.lid R R (TensorProduct.map ((crossForm q r hr).lin ∘ₗ (TensorProduct.mk R _ _).flip c)
      ((crossForm q r hr).lin ∘ₗ (TensorProduct.mk R _ _).flip b) (Coalgebra.comul (R := R) a)) := by
  rw [crossForm_tmul, map_mul, unop_mul, functional_mul_apply]; rfl

theorem crossForm_right_one (a : OqSL R q n) : crossForm q r hr (a ⊗ₜ 1) = Coalgebra.counit (R := R) a := by
  rw [crossForm_tmul, map_one]; rfl

/-- A coproduct is a finite sum of pure tensors. -/
theorem exists_comul {H : Type*} [Ring H] [Bialgebra R H] (x : H) : ∃ (k : ℕ) (f g : Fin k → H),
    Coalgebra.comul (R := R) x = ∑ i, f i ⊗ₜ[R] g i := by
  let P := Coalgebra.Repr.arbitrary R x
  refine ⟨P.index.card, fun i => P.left (P.index.equivFin.symm i), fun i => P.right (P.index.equivFin.symm i), ?_⟩
  rw [← P.eq, P.index.equivFin.symm.sum_comp fun i => P.left i ⊗ₜ[R] P.right i]
  exact (Finset.sum_coe_sort P.index fun i => P.left i ⊗ₜ[R] P.right i).symm

theorem comul_mul_sum {H : Type*} [Ring H] [Bialgebra R H] {ι κ : Type*} [Fintype ι] [Fintype κ] {x y : H}
    {f g : ι → H} {f' g' : κ → H} (hx : Coalgebra.comul (R := R) x = ∑ i, f i ⊗ₜ[R] g i)
    (hy : Coalgebra.comul (R := R) y = ∑ j, f' j ⊗ₜ[R] g' j) :
    Coalgebra.comul (R := R) (x * y) = ∑ i, ∑ j, (f i * f' j) ⊗ₜ[R] (g i * g' j) := by
  rw [Bialgebra.comul_mul, hx, hy, Finset.sum_mul_sum]
  simp only [Algebra.TensorProduct.tmul_mul_tmul]

/-- The functional `x ↦ R(x, y)`. -/
noncomputable def right (y : OqSL R q n) : Functional R (OqSL R q n) := unop (formHom q r hr y)

theorem right_mul (y z : OqSL R q n) : right q r hr (y * z) = right q r hr z * right q r hr y := by
  rw [right, map_mul, unop_mul]; rfl

theorem right_one : right q r hr 1 = 1 := by rw [right, map_one]; rfl
theorem right_add (y z : OqSL R q n) : right q r hr (y + z) = right q r hr y + right q r hr z := by
  rw [right, map_add]; rfl
theorem right_smul (c : R) (y : OqSL R q n) : right q r hr (c • y) = c • right q r hr y := by
  rw [right, map_smul]; rfl
theorem right_slx (l j : Fin n) : right q r hr (slx R q n l j) = slot q r hr l j := by
  rw [right, formHom_slx]; rfl

/-- Multiplicativity in the first slot, on a coproduct written as a sum. -/
theorem right_apply_mul (c : OqSL R q n) : ∀ {k : ℕ} {f g : Fin k → OqSL R q n},
    Coalgebra.comul (R := R) c = ∑ i, f i ⊗ₜ[R] g i → ∀ a b,
      right q r hr c (a * b) = ∑ i, right q r hr (f i) a * right q r hr (g i) b := by
  let Φ : OqSL R q n → OqSL R q n → OqSL R q n ⊗[R] OqSL R q n →ₗ[R] R := fun a b =>
    (TensorProduct.lid R R).toLinearMap ∘ₗ TensorProduct.map ((crossForm q r hr).lin ∘ₗ TensorProduct.mk R _ _ a)
      ((crossForm q r hr).lin ∘ₗ TensorProduct.mk R _ _ b)
  have hΦ : ∀ a b x y, Φ a b (x ⊗ₜ y) = right q r hr x a * right q r hr y b := fun _ _ _ _ => rfl
  have key : ∀ a b, right q r hr c (a * b) = Φ a b (Coalgebra.comul (R := R) c) := by
    have hc : c ∈ Algebra.adjoin R (Set.range fun p : Fin n × Fin n => slx R q n p.1 p.2) :=
      adjoin_slx R q n ▸ Algebra.mem_top
    induction hc using Algebra.adjoin_induction with
    | mem c hc =>
      intro a b
      obtain ⟨⟨l, j⟩, rfl⟩ := hc
      rw [right_slx, (mulFam_slot q r hr).mul, sl_comul_x, map_sum]
      simp only [hΦ, right_slx]
    | algebraMap t =>
      intro a b
      rw [Algebra.algebraMap_eq_smul_one, right_smul, right_one, map_smul, map_smul, Bialgebra.comul_one,
        Algebra.TensorProduct.one_def, hΦ, right_one]
      exact congrArg (t * ·) (Bialgebra.counit_mul a b)
    | add c c' _ _ h h' => intro a b; rw [right_add, map_add, map_add, ← h, ← h']; rfl
    | mul c c' _ _ h h' =>
      intro a b
      obtain ⟨N, f, g, e⟩ := exists_comul (R := R) c
      obtain ⟨N', f', g', e'⟩ := exists_comul (R := R) c'
      have k : ∀ a b, right q r hr c (a * b) = ∑ i, right q r hr (f i) a * right q r hr (g i) b := fun a b => by
        rw [h, e, map_sum]; rfl
      have k' : ∀ a b, right q r hr c' (a * b) = ∑ i, right q r hr (f' i) a * right q r hr (g' i) b := fun a b => by
        rw [h', e', map_sum]; rfl
      rw [right_mul, conv_mul_apply k' k, comul_mul_sum e e', Finset.sum_comm]
      simp only [map_sum, hΦ, right_mul]
  intro k f g e a b
  rw [key, e, map_sum]; rfl

theorem right_apply_one (c : OqSL R q n) : right q r hr c 1 = Coalgebra.counit (R := R) c := by
  have hc : c ∈ Algebra.adjoin R (Set.range fun p : Fin n × Fin n => slx R q n p.1 p.2) :=
    adjoin_slx R q n ▸ Algebra.mem_top
  induction hc using Algebra.adjoin_induction with
  | mem c hc =>
    obtain ⟨⟨l, j⟩, rfl⟩ := hc
    rw [right_slx, (mulFam_slot q r hr).one, sl_counit_x]
  | algebraMap t => rw [Algebra.algebraMap_eq_smul_one, right_smul, right_one, map_smul]; rfl
  | add c c' _ _ h h' => rw [right_add, map_add, ← h, ← h']; rfl
  | mul c c' _ _ h h' => rw [right_mul, conv_one_apply, h, h', Bialgebra.counit_mul, mul_comm]

/-! ### Commutation up to the form -/

theorem actR_conv_mul {H α : Type*} [Ring H] [Bialgebra R H] [Fintype α] {u : Functional R H}
    {v v' : α → Functional R H} (hu : ∀ x y, u (x * y) = ∑ c, v c x * v' c y) (x y : H) :
    actR u (x * y) = ∑ c, actR (v c) x * actR (v' c) y := by
  simp only [actR_apply, Bialgebra.comul_mul]
  generalize Coalgebra.comul (R := R) x = s
  generalize Coalgebra.comul (R := R) y = t
  induction s with
  | add s s' h h' => simp only [add_mul, map_add, h, h', Finset.sum_add_distrib]
  | tmul x₁ x₂ =>
    induction t with
    | add t t' h h' => simp only [mul_add, map_add, h, h', Finset.sum_add_distrib]
    | tmul y₁ y₂ =>
      simp only [Algebra.TensorProduct.tmul_mul_tmul, TensorProduct.map_tmul, TensorProduct.rid_tmul,
        Convolution.lin_apply, hu, LinearMap.id_apply, Finset.sum_smul, smul_mul_smul_comm]

theorem actL_conv_mul {H α : Type*} [Ring H] [Bialgebra R H] [Fintype α] {u : Functional R H}
    {v v' : α → Functional R H} (hu : ∀ x y, u (x * y) = ∑ c, v c x * v' c y) (x y : H) :
    actL u (x * y) = ∑ c, actL (v c) x * actL (v' c) y := by
  simp only [actL_apply, Bialgebra.comul_mul]
  generalize Coalgebra.comul (R := R) x = s
  generalize Coalgebra.comul (R := R) y = t
  induction s with
  | add s s' h h' => simp only [add_mul, map_add, h, h', Finset.sum_add_distrib]
  | tmul x₁ x₂ =>
    induction t with
    | add t t' h h' => simp only [mul_add, map_add, h, h', Finset.sum_add_distrib]
    | tmul y₁ y₂ =>
      simp only [Algebra.TensorProduct.tmul_mul_tmul, TensorProduct.map_tmul, TensorProduct.lid_tmul,
        Convolution.lin_apply, hu, LinearMap.id_apply, Finset.sum_smul, smul_mul_smul_comm]

theorem actR_add_apply {H : Type*} [Ring H] [Bialgebra R H] (u v : Functional R H) (x : H) :
    actR (u + v) x = actR u x + actR v x := by
  simp only [actR_apply]
  generalize Coalgebra.comul (R := R) x = t
  induction t with
  | add s t h h' => simp only [map_add, h, h']; abel
  | tmul b c => exact add_smul _ _ _

theorem actR_smul_apply {H : Type*} [Ring H] [Bialgebra R H] (c : R) (u : Functional R H) (x : H) :
    actR (c • u) x = c • actR u x := by
  simp only [actR_apply]
  generalize Coalgebra.comul (R := R) x = t
  induction t with
  | add s t h h' => simp only [map_add, h, h', smul_add]
  | tmul b d => exact mul_smul c (u _) _

theorem actL_add_apply {H : Type*} [Ring H] [Bialgebra R H] (u v : Functional R H) (x : H) :
    actL (u + v) x = actL u x + actL v x := by
  simp only [actL_apply]
  generalize Coalgebra.comul (R := R) x = t
  induction t with
  | add s t h h' => simp only [map_add, h, h']; abel
  | tmul b c => exact add_smul _ _ _

theorem actL_smul_apply {H : Type*} [Ring H] [Bialgebra R H] (c : R) (u : Functional R H) (x : H) :
    actL (c • u) x = c • actL u x := by
  simp only [actL_apply]
  generalize Coalgebra.comul (R := R) x = t
  induction t with
  | add s t h h' => simp only [map_add, h, h', smul_add]
  | tmul b d => exact mul_smul c (u _) _

theorem comul_tmul_sum {H : Type*} [Ring H] [Bialgebra R H] {x y : H} {k m : ℕ}
    {f g : Fin k → H} {f' g' : Fin m → H} (hx : Coalgebra.comul (R := R) x = ∑ i, f i ⊗ₜ[R] g i)
    (hy : Coalgebra.comul (R := R) y = ∑ j, f' j ⊗ₜ[R] g' j) :
    Coalgebra.comul (R := R) (x ⊗ₜ[R] y) = ∑ i, ∑ j, (f i ⊗ₜ[R] f' j) ⊗ₜ[R] (g i ⊗ₜ[R] g' j) := by
  rw [TensorProduct.comul_tmul, hx, hy, TensorProduct.sum_tmul]
  simp only [TensorProduct.tmul_sum, map_sum]
  rfl

theorem actR_of_one {H : Type*} [Ring H] [Bialgebra R H] (u : Functional R H) : actR u 1 = u 1 • (1 : H) := by
  rw [actR_apply, Bialgebra.comul_one, Algebra.TensorProduct.one_def]; rfl

theorem actL_of_one {H : Type*} [Ring H] [Bialgebra R H] (u : Functional R H) : actL u 1 = u 1 • (1 : H) := by
  rw [actL_apply, Bialgebra.comul_one, Algebra.TensorProduct.one_def]; rfl

theorem actR_slx (u : Functional R (OqSL R q n)) (k i : Fin n) :
    actR u (slx R q n k i) = ∑ m, u (slx R q n m i) • slx R q n k m := by
  rw [actR_apply, sl_comul_x]; simp only [map_sum]; rfl

theorem actL_slx (u : Functional R (OqSL R q n)) (k i : Fin n) :
    actL u (slx R q n k i) = ∑ m, u (slx R q n k m) • slx R q n m i := by
  rw [actL_apply, sl_comul_x]; simp only [map_sum]; rfl

/-- The commutation rule on the generators. -/
theorem comm_gen (k i l j : Fin n) : ∑ m, slx R q n l m * actR (slot q r hr m j) (slx R q n k i) =
    ∑ m, actL (slot q r hr l m) (slx R q n k i) * slx R q n m j := by
  have e1 : ∀ m p, crossing q r i j m p • (slx R q n l m * slx R q n k p) =
      (if p = i then if m = j then (if i = j then r * q else r : R) • (slx R q n l m * slx R q n k p) else 0 else 0) +
      if p = j then if m = i then offScale q r j i • (slx R q n l m * slx R q n k p) else 0 else 0 := fun m p => by
    rw [crossing, add_smul]
    congr 1
    · by_cases h1 : m = j
      · by_cases h2 : p = i
        · subst h1 h2; simp
        · simp [h2]
      · simp [h1]
    · by_cases h1 : m = i
      · by_cases h2 : p = j
        · subst h1 h2; simp [offScale]
        · simp [h2]
      · simp [h1]
  have e2 : ∀ m p, crossing q r p m l k • (slx R q n p i * slx R q n m j) =
      (if p = k then if m = l then (if k = l then r * q else r : R) • (slx R q n p i * slx R q n m j) else 0 else 0) +
      if p = l then if m = k then offScale q r k l • (slx R q n p i * slx R q n m j) else 0 else 0 := fun m p => by
    rw [crossing, add_smul]
    congr 1
    · by_cases h1 : m = l
      · by_cases h2 : p = k
        · subst h1 h2; simp [eq_comm]
        · simp [h2, Ne.symm h2]
      · simp [h1, Ne.symm h1]
    · by_cases h1 : m = k
      · by_cases h2 : p = l
        · subst h1 h2; simp [offScale]
        · simp [h2, Ne.symm h2]
      · simp [h1, Ne.symm h1]
  simp only [actR_slx, actL_slx, slot_slx, Finset.mul_sum, Finset.sum_mul, mul_smul_comm, smul_mul_assoc, e1, e2,
    Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  have hx := isFRT_slx (R := R) (q := q) (n := n)
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rcases lt_trichotomy i j with hij | rfl | hij <;> rcases lt_trichotomy k l with hkl | rfl | hkl
  · rw [ite_eq_right hij.ne, ite_eq_right hkl.ne, offScale_eq_zero q r hkl.not_gt, offScale, ite_eq_left hij,
      hx.diag hkl hij, hx.anti hkl hij]
    module
  · rw [ite_eq_right hij.ne, ite_eq_left rfl, offScale_eq_zero q r (lt_irrefl _), offScale, ite_eq_left hij, hx.row hij]
    match_scalars
    linear_combination (-(r : R)) * hq
  · rw [ite_eq_right hij.ne, ite_eq_right hkl.ne', offScale, offScale, ite_eq_left hij, ite_eq_left hkl, hx.anti hkl hij]
  · rw [ite_eq_left rfl, ite_eq_right hkl.ne, offScale_eq_zero q r hkl.not_gt, offScale_eq_zero q r (lt_irrefl _), hx.col hkl]
    module
  · simp [offScale]
  · rw [ite_eq_left rfl, ite_eq_right hkl.ne', offScale_eq_zero q r (lt_irrefl _), offScale, ite_eq_left hkl, hx.col hkl]
    match_scalars
    linear_combination (r : R) * hq
  · rw [ite_eq_right hij.ne', ite_eq_right hkl.ne, offScale_eq_zero q r hkl.not_gt, offScale_eq_zero q r hij.not_gt,
      hx.anti hkl hij]
  · rw [ite_eq_right hij.ne', ite_eq_left rfl, offScale_eq_zero q r (lt_irrefl _), offScale_eq_zero q r hij.not_gt, hx.row hij]
    module
  · rw [ite_eq_right hij.ne', ite_eq_right hkl.ne', offScale_eq_zero q r hij.not_gt, offScale, ite_eq_left hkl,
      hx.diag hkl hij]
    module

/-- **The commutation rule**: `Σ y₁ x₁ R(x₂, y₂) = Σ R(x₁, y₁) x₂ y₂`. -/
theorem comm_right (y : OqSL R q n) : ∀ {k : ℕ} {f g : Fin k → OqSL R q n},
    Coalgebra.comul (R := R) y = ∑ i, f i ⊗ₜ[R] g i → ∀ a,
      ∑ i, f i * actR (right q r hr (g i)) a = ∑ i, actL (right q r hr (f i)) a * g i := by
  let Φ : OqSL R q n → OqSL R q n ⊗[R] OqSL R q n →ₗ[R] OqSL R q n := fun a =>
    TensorProduct.lift (LinearMap.mk₂ R (fun x y => x * actR (right q r hr y) a) (fun _ _ _ => add_mul _ _ _)
      (fun _ _ _ => smul_mul_assoc _ _ _)
      (fun x y z => by rw [right_add, actR_add_apply, mul_add])
      (fun t x y => by rw [right_smul, actR_smul_apply, mul_smul_comm]))
  let Ψ : OqSL R q n → OqSL R q n ⊗[R] OqSL R q n →ₗ[R] OqSL R q n := fun a =>
    TensorProduct.lift (LinearMap.mk₂ R (fun x y => actL (right q r hr x) a * y)
      (fun x y z => by rw [right_add, actL_add_apply, add_mul])
      (fun t x y => by rw [right_smul, actL_smul_apply, smul_mul_assoc])
      (fun _ _ _ => mul_add _ _ _) (fun _ _ _ => mul_smul_comm _ _ _))
  have hΦ : ∀ a x y, Φ a (x ⊗ₜ y) = x * actR (right q r hr y) a := fun _ _ _ => rfl
  have hΨ : ∀ a x y, Ψ a (x ⊗ₜ y) = actL (right q r hr x) a * y := fun _ _ _ => rfl
  have key : ∀ a, Φ a (Coalgebra.comul (R := R) y) = Ψ a (Coalgebra.comul (R := R) y) := by
    have hc : y ∈ Algebra.adjoin R (Set.range fun p : Fin n × Fin n => slx R q n p.1 p.2) :=
      adjoin_slx R q n ▸ Algebra.mem_top
    induction hc using Algebra.adjoin_induction with
    | mem y hy =>
      obtain ⟨⟨l, j⟩, rfl⟩ := hy
      intro a
      rw [sl_comul_x, map_sum, map_sum]
      simp only [hΦ, hΨ, right_slx]
      have ha : a ∈ Algebra.adjoin R (Set.range fun p : Fin n × Fin n => slx R q n p.1 p.2) :=
        adjoin_slx R q n ▸ Algebra.mem_top
      induction ha using Algebra.adjoin_induction generalizing l j with
      | mem a ha => obtain ⟨⟨k, i⟩, rfl⟩ := ha; exact comm_gen q r hr k i l j
      | algebraMap t =>
        simp only [Algebra.algebraMap_eq_smul_one, map_smul, actR_of_one, actL_of_one, (mulFam_slot q r hr).one]
        simp
      | add a b _ _ h h' => simp only [map_add, mul_add, add_mul, Finset.sum_add_distrib, h, h']
      | mul a b _ _ h h' =>
        calc ∑ m, slx R q n l m * actR (slot q r hr m j) (a * b)
            = ∑ e, (∑ m, slx R q n l m * actR (slot q r hr m e) a) * actR (slot q r hr e j) b := by
              simp only [actR_conv_mul ((mulFam_slot q r hr).mul _ _), Finset.mul_sum, Finset.sum_mul, mul_assoc]
              exact Finset.sum_comm
          _ = ∑ m, actL (slot q r hr l m) a * ∑ e, slx R q n m e * actR (slot q r hr e j) b := by
              simp only [h, Finset.mul_sum, Finset.sum_mul, mul_assoc]; exact Finset.sum_comm
          _ = _ := by
              simp only [h', actL_conv_mul ((mulFam_slot q r hr).mul _ _), Finset.mul_sum, Finset.sum_mul, mul_assoc]
              exact Finset.sum_comm
    | algebraMap t =>
      intro a
      rw [Algebra.algebraMap_eq_smul_one, map_smul, map_smul, map_smul, Bialgebra.comul_one,
        Algebra.TensorProduct.one_def, hΦ, hΨ, right_one, actR_one, actL_one, _root_.one_mul, _root_.mul_one]
    | add c c' _ _ h h' => intro a; rw [map_add, map_add, map_add, h, h']
    | mul c c' _ _ h h' =>
      intro a
      obtain ⟨N, f, g, e⟩ := exists_comul (R := R) c
      obtain ⟨N', f', g', e'⟩ := exists_comul (R := R) c'
      have k : ∀ a, ∑ i, f i * actR (right q r hr (g i)) a = ∑ i, actL (right q r hr (f i)) a * g i := fun a => by
        have := h a; rw [e, map_sum, map_sum] at this; exact this
      have k' : ∀ a, ∑ i, f' i * actR (right q r hr (g' i)) a = ∑ i, actL (right q r hr (f' i)) a * g' i := fun a => by
        have := h' a; rw [e', map_sum, map_sum] at this; exact this
      rw [comul_mul_sum e e']
      simp only [map_sum, hΦ, hΨ, right_mul, actR_mul, actL_mul]
      calc ∑ i, ∑ j, f i * f' j * actR (right q r hr (g' j)) (actR (right q r hr (g i)) a)
          = ∑ i, f i * ∑ j, f' j * actR (right q r hr (g' j)) (actR (right q r hr (g i)) a) := by
            simp only [Finset.mul_sum, mul_assoc]
        _ = ∑ j, (∑ i, f i * actR (right q r hr (g i)) (actL (right q r hr (f' j)) a)) * g' j := by
            simp only [k', actL_actR, Finset.mul_sum, Finset.sum_mul, mul_assoc]; exact Finset.sum_comm
        _ = _ := by
            simp only [k, Finset.sum_mul, mul_assoc]; exact Finset.sum_comm
  intro k f g e a
  have h := key a
  rw [e, map_sum, map_sum] at h; exact h

/-! ### The inverse, and the quasitriangular structure -/

/-- The form with the antipode in the first slot. -/
noncomputable def crossFormInv : Functional R (OqSL R q n ⊗[R] OqSL R q n) :=
  Convolution.of ((crossForm q r hr).lin ∘ₗ TensorProduct.map (HopfAlgebra.antipode R) LinearMap.id)

theorem conv_tmul {H : Type*} [Ring H] [Bialgebra R H] (u v : Functional R (H ⊗[R] H)) {x y : H} {k m : ℕ}
    {f g : Fin k → H} {f' g' : Fin m → H} (hx : Coalgebra.comul (R := R) x = ∑ i, f i ⊗ₜ[R] g i)
    (hy : Coalgebra.comul (R := R) y = ∑ j, f' j ⊗ₜ[R] g' j) :
    (u * v) (x ⊗ₜ y) = ∑ i, ∑ j, u (f i ⊗ₜ f' j) * v (g i ⊗ₜ g' j) := by
  rw [functional_mul_apply, comul_tmul_sum hx hy]
  simp only [map_sum]
  rfl

theorem sum_antipode_right {H : Type*} [Ring H] [HopfAlgebra R H] {x : H} {k : ℕ} {f g : Fin k → H}
    (hx : Coalgebra.comul (R := R) x = ∑ i, f i ⊗ₜ[R] g i) :
    ∑ i, f i * HopfAlgebra.antipode R (g i) = algebraMap R H (Coalgebra.counit (R := R) x) := by
  have h := HopfAlgebra.mul_antipode_lTensor_comul_apply (R := R) x
  rw [hx] at h
  simpa only [map_sum, LinearMap.lTensor_tmul, LinearMap.mul'_apply] using h

theorem sum_antipode_left {H : Type*} [Ring H] [HopfAlgebra R H] {x : H} {k : ℕ} {f g : Fin k → H}
    (hx : Coalgebra.comul (R := R) x = ∑ i, f i ⊗ₜ[R] g i) :
    ∑ i, HopfAlgebra.antipode R (f i) * g i = algebraMap R H (Coalgebra.counit (R := R) x) := by
  have h := HopfAlgebra.mul_antipode_rTensor_comul_apply (R := R) x
  rw [hx] at h
  simpa only [map_sum, LinearMap.rTensor_tmul, LinearMap.mul'_apply] using h

theorem crossForm_mul_inv : crossForm q r hr * crossFormInv q r hr = 1 := by
  refine Convolution.ext (LinearMap.congr_fun (TensorProduct.ext' fun x y => ?_))
  obtain ⟨N, f, g, e⟩ := exists_comul (R := R) x
  obtain ⟨N', f', g', e'⟩ := exists_comul (R := R) y
  refine (conv_tmul _ _ e e').trans ?_
  have h := sum_antipode_right e
  calc _ = ∑ i, right q r hr y (f i * HopfAlgebra.antipode R (g i)) :=
        Finset.sum_congr rfl fun i _ => (right_apply_mul q r hr y e' _ _).symm
    _ = right q r hr y (∑ i, f i * HopfAlgebra.antipode R (g i)) := (map_sum (right q r hr y).lin _ _).symm
    _ = _ := by
      rw [h, Algebra.algebraMap_eq_smul_one, map_smul, right_apply_one]
      exact (mul_comm _ _).trans (TensorProduct.counit_tmul (R := R) (S := R) x y).symm

theorem crossForm_inv_mul : crossFormInv q r hr * crossForm q r hr = 1 := by
  refine Convolution.ext (LinearMap.congr_fun (TensorProduct.ext' fun x y => ?_))
  obtain ⟨N, f, g, e⟩ := exists_comul (R := R) x
  obtain ⟨N', f', g', e'⟩ := exists_comul (R := R) y
  refine (conv_tmul _ _ e e').trans ?_
  have h := sum_antipode_left e
  calc _ = ∑ i, right q r hr y (HopfAlgebra.antipode R (f i) * g i) :=
        Finset.sum_congr rfl fun i _ => (right_apply_mul q r hr y e' _ _).symm
    _ = right q r hr y (∑ i, HopfAlgebra.antipode R (f i) * g i) := (map_sum (right q r hr y).lin _ _).symm
    _ = _ := by
      rw [h, Algebra.algebraMap_eq_smul_one, map_smul, right_apply_one]
      exact (mul_comm _ _).trans (TensorProduct.counit_tmul (R := R) (S := R) x y).symm

/-- The crossing form, as a unit of the convolution algebra. -/
noncomputable def crossUnit : (Functional R (OqSL R q n ⊗[R] OqSL R q n))ˣ :=
  ⟨crossForm q r hr, crossFormInv q r hr, crossForm_mul_inv q r hr, crossForm_inv_mul q r hr⟩

/-- **The dual quasitriangular structure of `O_q(SL_n)`**, for a unit `r` with `r ^ n * q = 1`. -/
noncomputable def slQuasitriangular : Quasitriangular (ofBialgebra R (OqSL R q n)) :=
  Quasitriangular.ofBialgebra (crossUnit q r hr)
    (fun a b c => by
      obtain ⟨N, f, g, e⟩ := exists_comul (R := R) c
      rw [e, map_sum, map_sum]
      exact right_apply_mul q r hr c e a b)
    (fun a b c => crossForm_right q r hr a b c)
    (LinearMap.congr_fun (f := (mulHom R (OqSL R q n)).toLinearMap ∘ₗ
        (swap R (OqSL R q n) (OqSL R q n)).toLinearMap ∘ₗ actR (crossForm q r hr))
      (g := (mulHom R (OqSL R q n)).toLinearMap ∘ₗ actL (crossForm q r hr)) (TensorProduct.ext' fun x y => by
        change mulHom R _ (swap R _ _ (actR (crossForm q r hr) (x ⊗ₜ y))) = mulHom R _ (actL (crossForm q r hr) (x ⊗ₜ y))
        obtain ⟨N, f, g, e⟩ := exists_comul (R := R) x
        obtain ⟨N', f', g', e'⟩ := exists_comul (R := R) y
        rw [actR_apply, actL_apply, comul_tmul_sum e e']
        have h := comm_right q r hr y e' x
        simp only [actR_apply, actL_apply, e, map_sum, TensorProduct.map_tmul, TensorProduct.rid_tmul,
          TensorProduct.lid_tmul, LinearMap.id_apply, Finset.mul_sum, Finset.sum_mul, mul_smul_comm, smul_mul_assoc] at h
        simp only [map_sum]
        rw [Finset.sum_comm]
        refine Eq.trans ?_ (h.trans ?_)
        · exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ =>
            map_smul ((mulHom R (OqSL R q n)).toLinearMap ∘ₗ (swap R (OqSL R q n) (OqSL R q n)).toLinearMap)
              (right q r hr (g' j) (g i)) (f i ⊗ₜ[R] f' j)
        · rw [Finset.sum_comm]
          exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ =>
            (map_smul (mulHom R (OqSL R q n)).toLinearMap (right q r hr (f' j) (f i)) (g i ⊗ₜ[R] g' j)).symm))

end SecondSlot

end QOU.AlgebraicSubstrate.OqMat
