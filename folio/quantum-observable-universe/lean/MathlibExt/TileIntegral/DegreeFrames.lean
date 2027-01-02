import MathlibExt.TileIntegral.DegreeChainConverse

/-!
# Linear maps up to triangular changes on both sides

Two linear maps of `Rᵏ` are in the same frame class if they differ by a lower triangular map on the left and an upper triangular map on the right, both with ones
on the diagonal (`frames`). Leading minors do not change (`lead_act`), and neither do the coordinates of a covector (`coord_act`).

* `exists_frame`: a map whose leading minors are units is in the class of one diagonal map.
* `frame_unique`: there is only one change of frame that does this.
* `strand_unique`: a strand is a product with a map `1 + v x`. In the diagonal frame it is known from the leading minors and the
  coordinates of its covector, up to one unit.
-/

set_option autoImplicit false

open Finset MathlibExt.Elimination

namespace MathlibExt.TileIntegral.Degree

variable {R : Type*} [CommRing R] {k : ℕ}

local notation "E" => Module.End R (Fin k → R)

/-- The coefficient of a linear map. -/
def cf (g : E) (i j : Fin k) : R := g (Pi.single j 1) i

theorem cf_mul (g h : E) (i j : Fin k) : cf (g * h) i j = ∑ l, cf g i l * cf h l j := by
  rw [cf, Module.End.mul_apply, lin_sum g, Finset.sum_apply]
  exact sum_congr rfl fun l _ => by simp [cf, mul_comm]

theorem cf_one (i j : Fin k) : cf (1 : E) i j = if i = j then 1 else 0 := by simp [cf, Pi.single_apply]

theorem cf_ext {g h : E} (e : ∀ i j, cf g i j = cf h i j) : g = h := lin_ext fun j => funext fun i => e i j

/-- **Triangular with ones on the diagonal**, for a relation `le` on the coordinates. -/
def Tri (le : Fin k → Fin k → Prop) (g : E) : Prop := ∀ i j, le j i → cf g i j = if i = j then 1 else 0

/-- What we need from the relation: `≤` and `≥` have it. -/
structure Ord (le : Fin k → Fin k → Prop) : Prop where
  refl : ∀ i, le i i
  trans : ∀ i j l, le i j → le j l → le i l
  anti : ∀ i j, le i j → le j i → i = j
  total : ∀ i j, le i j ∨ le j i
  wf : WellFounded fun i j => le j i ∧ i ≠ j

theorem ord_le : Ord (k := k) (· ≤ ·) where
  refl := le_refl
  trans _ _ _ := le_trans
  anti _ _ := le_antisymm
  total := le_total
  wf := (wellFounded_gt (α := Fin k)).mono fun _ _ h => lt_of_le_of_ne h.1 h.2.symm

theorem ord_ge : Ord (k := k) (· ≥ ·) where
  refl := le_refl
  trans _ _ _ h h' := le_trans h' h
  anti _ _ h h' := le_antisymm h' h
  total i j := le_total j i
  wf := (wellFounded_lt (α := Fin k)).mono fun _ _ h => lt_of_le_of_ne h.1 h.2

section Order

variable {le : Fin k → Fin k → Prop} (o : Ord le)
include o

omit o in
theorem tri_one : Tri le (1 : E) := fun i j _ => cf_one i j

theorem tri_mul {g h : E} (hg : Tri le g) (hh : Tri le h) : Tri le (g * h) := fun i j hij => by
  rw [cf_mul]
  have key : ∀ l, cf g i l * cf h l j = if l = i ∧ i = j then 1 else 0 := fun l => by
    rcases o.total l i with h1 | h1
    · rw [hg i l h1]
      by_cases hl : i = l
      · subst hl; rw [hh _ _ hij]; simp
      · simp [hl, Ne.symm hl]
    · rw [hh l j (o.trans _ _ _ hij h1)]
      by_cases hl : l = j
      · subst hl
        have := o.anti _ _ hij h1
        subst this; simp [hg _ _ (o.refl _)]
      · have : ¬ (l = i ∧ i = j) := fun h => hl (h.1.trans h.2)
        simp [hl, this]
  rw [sum_congr rfl fun l _ => key l]
  by_cases h1 : i = j <;> simp [h1]

theorem tri_inv {g h : E} (hg : Tri le g) (e : g * h = 1) : Tri le h := fun i j hij => by
  induction i using o.wf.induction with
  | _ i ih =>
  have h1 := cf_mul g h i j
  rw [e, cf_one, sum_eq_single i (fun l _ hl => ?_) (by simp), hg i i (o.refl i), ite_eq_left rfl, one_mul] at h1
  · exact h1.symm
  · rcases o.total l i with h2 | h2
    · rw [hg i l h2, ite_eq_right hl.symm, zero_mul]
    · rw [ih l ⟨h2, hl⟩ (o.trans _ _ _ hij h2), ite_eq_right, mul_zero]
      rintro rfl; exact hl (o.anti _ _ h2 hij).symm

end Order

/-! ## Leading minors -/

theorem ofEnd_cf (g : E) {i j : ℕ} (hi : i < k) (hj : j < k) : ofEnd g i j = cf g ⟨i, hi⟩ ⟨j, hj⟩ := by simp [ofEnd, cf, hi, hj]

/-- A leading minor of a lower triangular map with ones on the diagonal. -/
theorem lead_low {f : ℕ → ℕ → R} {a : ℕ} (h : ∀ i < a, ∀ j < a, i ≤ j → f i j = if i = j then 1 else 0) : lead f a = 1 := by
  induction a with
  | zero => simp
  | succ a ih =>
    have h1 := ih fun i hi j hj => h i (by omega) j (by omega)
    rw [lead_succ (by rw [h1]; exact isUnit_one), h1, one_mul, cov, pair, show cut a (fun i => f i a) = 0 from
      funext fun i => (h i (by omega) a (by omega) i.2.le).trans (ite_eq_right i.2.ne), map_zero, map_zero, sub_zero, h a (by omega) a (by omega) le_rfl,
      ite_eq_left rfl]

/-- A leading minor of an upper triangular map with ones on the diagonal. -/
theorem lead_upp {f : ℕ → ℕ → R} {a : ℕ} (h : ∀ i < a, ∀ j < a, j ≤ i → f i j = if i = j then 1 else 0) : lead f a = 1 := by
  induction a with
  | zero => simp
  | succ a ih =>
    have h1 := ih fun i hi j hj => h i (by omega) j (by omega)
    rw [lead_succ (by rw [h1]; exact isUnit_one), h1, one_mul, cov, pair, dot_apply, sum_eq_zero, sub_zero, h a (by omega) a (by omega) le_rfl,
      ite_eq_left rfl]
    exact fun i _ => by rw [h a (by omega) i (by omega) i.2.le, ite_eq_right i.2.ne', zero_mul]

/-- The leading minor of a product, if the first `a` coordinates of the product need only the first `a` coordinates of the factors. -/
theorem lead_mul {f g h : ℕ → ℕ → R} {a : ℕ} (e : ∀ i < a, ∀ j < a, f i j = ∑ l ∈ range a, g i l * h l j) : lead f a = lead g a * lead h a := by
  rw [lead_eq_det, lead_eq_det, lead_eq_det, ← map_mul]
  congr 1
  refine LinearMap.ext fun s => funext fun i => ?_
  simp only [blk_apply, Module.End.mul_apply, mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun j _ => ?_
  rw [e i i.2 j j.2, sum_range, sum_mul]
  exact sum_congr rfl fun l _ => by ring

theorem sum_cut {a : ℕ} (ha : a ≤ k) (f : ℕ → R) (h : ∀ l, a ≤ l → l < k → f l = 0) : ∑ l : Fin k, f l = ∑ l ∈ range a, f l := by
  rw [← sum_range]
  exact (sum_subset (range_subset_range.2 ha) fun l h1 h2 => h l (by simpa using h2) (by simpa using h1)).symm

theorem ofEnd_mul (g h : E) {i j : ℕ} (hi : i < k) (hj : j < k) : ofEnd (g * h) i j = ∑ l : Fin k, ofEnd g i l * ofEnd h l j := by
  rw [ofEnd_cf _ hi hj, cf_mul]; exact sum_congr rfl fun l _ => by rw [ofEnd_cf _ hi l.2, ofEnd_cf _ l.2 hj]

theorem ofEnd_tri_low {n : E} (hn : Tri (· ≥ ·) n) {i j : ℕ} (hi : i < k) (hj : j < k) (h : i ≤ j) : ofEnd n i j = if i = j then 1 else 0 := by
  rw [ofEnd_cf _ hi hj, hn _ _ h]; simp

theorem ofEnd_tri_upp {n : E} (hn : Tri (· ≤ ·) n) {i j : ℕ} (hi : i < k) (hj : j < k) (h : j ≤ i) : ofEnd n i j = if i = j then 1 else 0 := by
  rw [ofEnd_cf _ hi hj, hn _ _ h]; simp

/-- **Changes of frame do not change the leading minors.** -/
theorem lead_frame {n m : E} (hn : Tri (· ≥ ·) n) (hm : Tri (· ≤ ·) m) (g : E) {a : ℕ} (ha : a ≤ k) : lead (ofEnd (n * g * m)) a = lead (ofEnd g) a := by
  rw [lead_mul (g := ofEnd (n * g)) (h := ofEnd m) fun i hi j hj => ?_, lead_mul (g := ofEnd n) (h := ofEnd g) fun i hi j hj => ?_,
    lead_low fun i hi j hj h => ofEnd_tri_low hn (by omega) (by omega) h, lead_upp fun i hi j hj h => ofEnd_tri_upp hm (by omega) (by omega) h,
    one_mul, mul_one]
  · rw [ofEnd_mul _ _ (by omega) (by omega)]
    exact sum_cut ha (fun l => ofEnd n i l * ofEnd g l j) fun l h1 h2 => by
      rw [ofEnd_tri_low hn (by omega) h2 (by omega), ite_eq_right (by omega), zero_mul]
  · rw [ofEnd_mul _ _ (by omega) (by omega)]
    exact sum_cut ha (fun l => ofEnd (n * g) i l * ofEnd m l j) fun l h1 h2 => by
      rw [ofEnd_tri_upp hm h2 (by omega) (by omega), ite_eq_right (by omega), mul_zero]

/-- The coordinate of a covector, times the leading minor, for any leading minor. -/
def rowc (g : ℕ → ℕ → R) (x : ℕ → R) (a : ℕ) : R := lead (fun i j => if i = a then x j else g i j) (a + 1)

/-- **Changes of frame do not change the coordinates of a covector.** -/
theorem rowc_frame {n m : E} (hn : Tri (· ≥ ·) n) (hm : Tri (· ≤ ·) m) (g : E) (x : Module.Dual R (Fin k → R)) {a : ℕ} (ha : a < k) :
    rowc (ofEnd (n * g * m)) (ofDual (x ∘ₗ m)) a = rowc (ofEnd g) (ofDual x) a := by
  rw [rowc, lead_mul (g := fun i j => if i = a then ofDual x j else ofEnd (n * g) i j) (h := ofEnd m) fun i hi j hj => ?_,
    lead_mul (g := fun i j => if i = a then (if j = a then 1 else 0) else ofEnd n i j) (h := fun i j => if i = a then ofDual x j else ofEnd g i j)
      fun i hi j hj => ?_, lead_low fun i hi j hj h => ?_, lead_upp fun i hi j hj h => ofEnd_tri_upp hm (by omega) (by omega) h, one_mul, mul_one, rowc]
  · by_cases h1 : i = a
    · simp only [h1, ite_true]; rw [show j = a by omega]
    · simp only [h1, ite_false]; exact ofEnd_tri_low hn (by omega) (by omega) h
  · by_cases h1 : i = a
    · rw [sum_eq_single a (fun l _ hl => by simp [h1, hl]) (by simp)]; simp [h1]
    · simp only [h1, ite_false]
      rw [ofEnd_mul _ _ (by omega) (by omega), sum_cut (a := a) ha.le (fun l => ofEnd n i l * ofEnd g l j) fun l h1 h2 => by
        rw [ofEnd_tri_low hn (by omega) h2 (by omega), ite_eq_right (by omega), zero_mul], sum_range_succ,
        ofEnd_tri_low hn (by omega) ha (by omega), ite_eq_right h1, zero_mul, add_zero]
      exact sum_congr rfl fun l hl => by rw [ite_eq_right (mem_range.1 hl).ne]
  · by_cases h1 : i = a
    · simp only [h1, ite_true]
      have e : ofDual (x ∘ₗ m) j = ∑ l : Fin k, ofDual x l * ofEnd m l j := by
        have hj' : j < k := by omega
        simp only [ofDual, ofVec, hj', dite_true, LinearMap.comp_apply]
        rw [lin_sum x]
        exact sum_congr rfl fun l _ => by rw [ofEnd_cf _ l.2 hj']; simp [cf, mul_comm]
      rw [e]
      exact sum_cut (a := a + 1) ha (fun l => ofDual x l * ofEnd m l j) fun l h1 h2 => by
        rw [ofEnd_tri_upp hm h2 (by omega) (by omega), ite_eq_right (by omega), mul_zero]
    · simp only [h1, ite_false]
      rw [ofEnd_mul _ _ (by omega) (by omega)]
      exact sum_cut (a := a + 1) ha (fun l => ofEnd (n * g) i l * ofEnd m l j) fun l h1 h2 => by
        rw [ofEnd_tri_upp hm h2 (by omega) (by omega), ite_eq_right (by omega), mul_zero]

/-! ## Frames -/

variable (R k) in
/-- **The changes of frame**: a lower and an upper triangular map, with ones on the diagonals. -/
def frames : Subgroup ((Module.End R (Fin k → R))ˣ × (Module.End R (Fin k → R))ˣ) where
  carrier := {h | Tri (· ≥ ·) (h.1 : E) ∧ Tri (· ≤ ·) (h.2 : E)}
  one_mem' := ⟨tri_one, tri_one⟩
  mul_mem' h h' := ⟨tri_mul ord_ge h.1 h'.1, tri_mul ord_le h.2 h'.2⟩
  inv_mem' h := ⟨tri_inv ord_ge h.1 (Units.mul_inv _), tri_inv ord_le h.2 (Units.mul_inv _)⟩

/-- The action of a change of frame. -/
def act (h : frames R k) (g : E) : E := h.1.1 * g * (h.1.2⁻¹ : (E)ˣ)

theorem act_mul (h h' : frames R k) (g : E) : act (h * h') g = act h (act h' g) := by
  simp [act, mul_assoc]

theorem act_one (g : E) : act 1 g = g := by simp [act]

theorem act_inv {h : frames R k} {g g' : E} (e : act h g = g') : act h⁻¹ g' = g := by rw [← e, ← act_mul, inv_mul_cancel, act_one]

theorem low (h : frames R k) : Tri (· ≥ ·) (h.1.1 : E) := h.2.1

theorem upp (h : frames R k) : Tri (· ≤ ·) ((h.1.2⁻¹ : (E)ˣ) : E) := (h⁻¹).2.2

theorem lead_act (h : frames R k) (g : E) {a : ℕ} (ha : a ≤ k) : lead (ofEnd (act h g)) a = lead (ofEnd g) a := lead_frame (low h) (upp h) g ha

/-- A unit from a triangular map. -/
theorem isUnit_low {n : E} (hn : Tri (· ≥ ·) n) : IsUnit n := (LinearMap.isUnit_iff_isUnit_det _).2 (by
  rw [← lead_ofEnd, lead_low fun i hi j hj h => ofEnd_tri_low hn hi hj h]; exact isUnit_one)

theorem isUnit_upp {n : E} (hn : Tri (· ≤ ·) n) : IsUnit n := (LinearMap.isUnit_iff_isUnit_det _).2 (by
  rw [← lead_ofEnd, lead_upp fun i hi j hj h => ofEnd_tri_upp hn hi hj h]; exact isUnit_one)

/-- The diagonal map whose leading minors are `D`. -/
def dg (D : ℕ → Rˣ) : E where
  toFun v i := (D (i + 1) / D i : Rˣ) * v i
  map_add' v w := by ext i; simp [mul_add]
  map_smul' c v := by ext i; simp [mul_left_comm]

theorem cf_dg (D : ℕ → Rˣ) (i j : Fin k) : cf (dg D) i j = if i = j then ((D (i + 1) / D i : Rˣ) : R) else 0 := by
  simp [cf, dg, Pi.single_apply]

/-- A linear map from its coefficients. -/
def mk (f : Fin k → Fin k → R) : E where
  toFun v i := ∑ j, f i j * v j
  map_add' v w := by ext i; simp [mul_add, sum_add_distrib]
  map_smul' c v := by ext i; simp [mul_sum, mul_left_comm]

theorem cf_mk (f : Fin k → Fin k → R) (i j : Fin k) : cf (mk f) i j = f i j := by simp [cf, mk, Pi.single_apply]

/-- **A map whose leading minors are units is a diagonal map in some frame.** -/
theorem exists_frame {g : E} {D : ℕ → Rˣ} (hD : ∀ a ≤ k, lead (ofEnd g) a = D a) : ∃ h : frames R k, act h g = dg D := by
  have hu : ∀ a ≤ k, IsUnit (lead (ofEnd g) a) := fun a ha => by rw [hD a ha]; exact Units.isUnit _
  let s : ∀ j : Fin k, Fin j → R := fun j => Ring.inverse (blk (ofEnd g) j) (cut j fun i => ofEnd g i j)
  let m : E := mk fun i j => if h : (i : ℕ) < j then -s j ⟨i, h⟩ else if i = j then 1 else 0
  have hm : Tri (· ≤ ·) m := fun i j hij => by rw [cf_mk, dite_eq_right (by simpa using hij)]
  have pr : ∀ i j : Fin k, cf (g * m) i j = ofEnd g i j - ∑ l : Fin j, ofEnd g i l * s j l := fun i j => by
    let F : ℕ → R := fun l => ofEnd g i l * (if h : l < j then -s j ⟨l, h⟩ else 0)
    have h1 : cf (g * m) i j = (∑ l : Fin k, F l) + ofEnd g i j := by
      have h2 : cf (g * m) i j = ∑ l : Fin k, (F l + if l = j then ofEnd g i l else 0) := by
        rw [cf_mul]
        refine sum_congr rfl fun l _ => ?_
        rw [cf_mk, ← ofEnd_cf g i.2 l.2]
        by_cases h : (l : ℕ) < j
        · simp [F, h, show l ≠ j from fun e => by simp [e] at h]
        · by_cases h' : l = j <;> simp [F, h, h']
      rw [h2, sum_add_distrib]; simp
    rw [h1, sum_cut (a := j) j.2.le F fun l h1 _ => by simp [F, not_lt.2 h1], sum_range, add_comm, sub_eq_add_neg, ← sum_neg_distrib]
    exact congrArg _ (sum_congr rfl fun l _ => by simp [F])
  have low' : ∀ i j : Fin k, i ≤ j → cf (g * m) i j = if i = j then ((D (j + 1) / D j : Rˣ) : R) else 0 := fun i j hij => by
    rw [pr]
    rcases hij.lt_or_eq with h | rfl
    · have h1 := congrFun (solve (hu j j.2.le) (cut j fun i => ofEnd g i j)) ⟨i, h⟩
      rw [blk_apply] at h1
      rw [ite_eq_right h.ne]; exact sub_eq_zero.2 h1.symm
    · rw [ite_eq_left rfl]
      have h1 := lead_succ (hu i i.2.le)
      rw [hD _ i.2.le, hD _ i.2] at h1
      refine ucancel' (D i) ?_
      rw [← Units.val_mul, mul_div_cancel, h1]; rfl
  let n : E := mk fun i j => cf (g * m) i j * ((D (j + 1) / D j)⁻¹ : Rˣ)
  have hn : Tri (· ≥ ·) n := fun i j hij => by
    rw [cf_mk, low' i j hij]
    by_cases h : i = j
    · rw [ite_eq_left h, ite_eq_left h, ← Units.val_mul, mul_inv_cancel, Units.val_one]
    · rw [ite_eq_right h, ite_eq_right h, zero_mul]
  have e : n * dg D = g * m := cf_ext fun i j => by
    rw [cf_mul, sum_eq_single j (fun l _ hl => by rw [cf_dg, ite_eq_right hl, mul_zero]) (by simp), cf_dg, ite_eq_left rfl, cf_mk, mul_assoc,
      ← Units.val_mul, inv_mul_cancel, Units.val_one, mul_one]
  obtain ⟨n', rfl' : (n' : E) = n⟩ := isUnit_low hn
  obtain ⟨m', em : (m' : E) = m⟩ := isUnit_upp hm
  refine ⟨⟨(n'⁻¹, m'⁻¹), tri_inv ord_ge hn (by rw [← rfl', Units.mul_inv]), tri_inv ord_le hm (by rw [← em, Units.mul_inv])⟩, ?_⟩
  rw [act]
  change ((n'⁻¹ : (E)ˣ) : E) * g * ((m'⁻¹⁻¹ : (E)ˣ) : E) = dg D
  rw [inv_inv, em, mul_assoc, ← e, ← rfl', ← mul_assoc, Units.inv_mul, one_mul]
where
  ucancel' (u : Rˣ) {x y : R} (h : (u : R) * x = u * y) : x = y := u.isUnit.mul_left_cancel h

/-- **There is only one such change of frame.** -/
theorem frame_unique {g : E} {D : ℕ → Rˣ} {h h' : frames R k} (e : act h g = dg D) (e' : act h' g = dg D) : h = h' := by
  have key : ∀ q : frames R k, act q (dg D) = dg D → q = 1 := fun q hq => by
    have h1 : (q.1.1 : E) * dg D = dg D * (q.1.2 : E) := by
      have := congrArg (· * (q.1.2 : E)) hq
      simpa [act, mul_assoc] using this
    have h2 : ∀ i j, cf (q.1.1 : E) i j * (D (j + 1) / D j : Rˣ) = (D (i + 1) / D i : Rˣ) * cf (q.1.2 : E) i j := fun i j => by
      have := congrArg (fun f => cf f i j) h1
      simpa [cf_mul, cf_dg, mul_ite, ite_mul, sum_ite_eq, sum_ite_eq'] using this
    have hn := q.2.1
    have hm := q.2.2
    refine Subtype.ext (Prod.ext (Units.ext (cf_ext fun i j => ?_)) (Units.ext (cf_ext fun i j => ?_)))
    · change cf (q.1.1 : E) i j = cf 1 i j
      rw [cf_one]
      rcases le_total i j with hij | hij
      · exact hn i j hij
      · have := h2 i j
        rw [hm i j hij] at this
        by_cases h : i = j
        · subst h; exact hn i i le_rfl
        · rw [ite_eq_right h] at this ⊢
          rw [mul_zero] at this; exact (Units.isUnit _).mul_left_eq_zero.1 this
    · change cf (q.1.2 : E) i j = cf 1 i j
      rw [cf_one]
      rcases le_total j i with hij | hij
      · exact hm i j hij
      · have := h2 i j
        rw [hn i j hij] at this
        by_cases h : i = j
        · subst h; exact hm i i le_rfl
        · rw [ite_eq_right h] at this ⊢
          rw [zero_mul] at this; exact (Units.isUnit _).mul_right_eq_zero.1 this.symm
  have := key (h' * h⁻¹) (by rw [act_mul, act_inv e, e'])
  exact (mul_inv_eq_one.1 this).symm

/-! ## Strands -/

/-- **A strand** between the regions with the maps `g` and `g'`: a map `1 + v x` on the right, with the coordinates `X` of its covector. -/
def Strand (g g' : E) (X : ℕ → R) : Prop :=
  ∃ (v : Fin k → R) (x : Module.Dual R (Fin k → R)), g' = g * transv v x ∧ ∀ a < k, rowc (ofEnd g) (ofDual x) a = X a

theorem act_transv (h : frames R k) (g : E) (v : Fin k → R) (x : Module.Dual R (Fin k → R)) :
    act h (g * transv v x) = act h g * transv ((h.1.2 : E) v) (x ∘ₗ ((h.1.2⁻¹ : (E)ˣ) : E)) := by
  refine LinearMap.ext fun w => ?_
  have e : ((h.1.2⁻¹ : (E)ˣ) : E) ((h.1.2 : E) v) = v := LinearMap.congr_fun (Units.inv_mul h.1.2) v
  simp [act, LinearMap.transvection.apply, e]

theorem Strand.act {g g' : E} {X : ℕ → R} (s : Strand g g' X) (h : frames R k) : Strand (act h g) (act h g') X := by
  obtain ⟨v, x, rfl, hx⟩ := s
  exact ⟨_, _, act_transv h g v x, fun a ha => by rw [← hx a ha]; exact rowc_frame (low h) (upp h) g x ha⟩

theorem lead_dg {D : ℕ → Rˣ} (hD : D 0 = 1) {a : ℕ} (ha : a ≤ k) : lead (ofEnd (dg D : E)) a = D a := by
  have h1 := Local.lead_diag (fun i => D (i + 1) / D i) a
  rw [prod_range_div, hD, div_one] at h1
  rw [← h1, lead_eq_det, lead_eq_det]
  refine congrArg _ (blk_congr fun i hi j hj => ?_)
  rw [ofEnd_cf _ (by omega) (by omega), cf_dg, Local.diag]; simp

theorem rowc_dg {D : ℕ → Rˣ} (hD : D 0 = 1) (x : ℕ → R) {a : ℕ} (ha : a < k) : rowc (ofEnd (dg D : E)) x a = D a * x a := by
  rw [rowc, ← lead_mul_cov _ (by rw [lead_dg hD ha.le]; exact Units.isUnit _), lead_dg hD ha.le, cov,
    Local.pair_zero_right x (fun i => ofEnd (dg D : E) i a) fun i hi => ?_, sub_zero]
  rw [ofEnd_cf _ (by omega) ha, cf_dg, ite_eq_right (by simpa using hi.ne)]

theorem pair_dg {D : ℕ → Rˣ} (hD : D 0 = 1) (x : ℕ → R) (v : Fin k → R) {a : ℕ} (ha : a ≤ k) :
    pair (ofEnd (dg D : E)) x (ofVec (dg D v)) a = ∑ i ∈ range a, x i * ofVec v i := by
  rw [pair_eq x (by rw [lead_dg hD ha]; exact Units.isUnit _) (s := cut a (ofVec v)) ?_, dot_apply, sum_range]; · rfl
  funext i
  have hi : (i : ℕ) < k := by omega
  rw [blk_apply, sum_eq_single i (fun l _ hl => ?_) (by simp), ofEnd_cf _ hi hi, cf_dg, ite_eq_left rfl]
  · simp [cut, ofVec, hi, dg]
  · rw [ofEnd_cf _ hi (by omega), cf_dg, ite_eq_right (by simpa [Fin.ext_iff] using Ne.symm (Fin.val_ne_of_ne hl)), zero_mul]

/-- **A strand in the diagonal frame is known from its leading minors and the coordinates of its covector.** -/
theorem strand_unique {D : ℕ → Rˣ} {g g' : E} {X : ℕ → Rˣ} {ζ : Rˣ} (s : Strand (dg D) g fun a => X a) (s' : Strand (dg D) g' fun a => ζ * X a)
    (hD : D 0 = 1) (h : ∀ a ≤ k, lead (ofEnd g) a = lead (ofEnd g') a) : g = g' := by
  obtain ⟨v, x, rfl, hx⟩ := s
  obtain ⟨v', x', rfl, hx'⟩ := s'
  have hs : ∀ a ≤ k, ∑ i ∈ range a, ofDual x i * ofVec v i = ∑ i ∈ range a, ofDual x' i * ofVec v' i := fun a ha => by
    have hu : IsUnit (lead (ofEnd (dg D : E)) a) := by rw [lead_dg hD ha]; exact Units.isUnit _
    have h1 := h a ha
    rw [ofEnd_transv, ofEnd_transv, lead_add _ _ hu, lead_add _ _ hu, pair_dg hD _ _ ha, pair_dg hD _ _ ha] at h1
    exact add_left_cancel (hu.mul_left_cancel h1)
  have hp : ∀ i < k, ofDual x i * ofVec v i = ofDual x' i * ofVec v' i := fun i hi => by
    have h1 := hs (i + 1) hi
    rw [sum_range_succ, sum_range_succ, hs i hi.le] at h1
    exact add_left_cancel h1
  have hc : ∀ i < k, (D i * ofDual x i : R) = X i ∧ ofDual x' i = ζ * ofDual x i := fun i hi => by
    have h1 := (rowc_dg hD _ hi).symm.trans (hx i hi)
    have h2 := (rowc_dg hD _ hi).symm.trans (hx' i hi)
    exact ⟨h1, ucancel (D i) (by linear_combination h2 - (ζ : R) * h1)⟩
  have ex : x' = ζ • x := lin_ext fun j => by
    have := (hc j j.2).2
    simpa [ofDual, ofVec, Units.smul_def] using this
  have ev : v = (ζ : R) • v' := funext fun i => by
    have h1 := hp i i.2
    have u : IsUnit (ofDual x i) := isUnit_of_mul_isUnit_right (x := (D i : R)) (by rw [(hc i i.2).1]; exact Units.isUnit _)
    rw [(hc i i.2).2] at h1
    refine u.mul_left_cancel ?_
    simp only [ofVec, i.2, dite_true] at h1
    rw [h1, Pi.smul_apply, smul_eq_mul]; ring
  refine congrArg _ (LinearMap.ext fun w => ?_)
  rw [LinearMap.transvection.apply, LinearMap.transvection.apply, ex, ev, LinearMap.smul_apply, Units.smul_def, smul_smul, smul_eq_mul,
    mul_comm (x w)]

end MathlibExt.TileIntegral.Degree
