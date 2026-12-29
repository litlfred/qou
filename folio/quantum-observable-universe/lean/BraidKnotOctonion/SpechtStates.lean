import BraidKnotOctonion.FourEqualRows
import QOU.Nuclear.EvenPairCount
import HeckeTemperleyLieb.OVBaseSeminormalVector
import HeckeTemperleyLieb.SpechtCrossKappa
import HeckeTemperleyLieb.ExteriorSquareSpechtHooks

/-!
# Nucleon states of a given spin–isospin shape

The labels `(↑, p), (↓, p), (↑, n), (↓, n)` number the rows `0, 1, 2, 3` of a Young diagram. Sending a tabloid to the
labelling that gives each nucleon the label of its row turns the Specht module of a shape with at most four rows into
states. On a polytabloid the raising operators of spin and isospin vanish, because two nucleons in one column would get
equal labels, and the state is odd under their exchange. So the polytabloid has the highest weights
`2S = λ₁ - λ₂ + λ₃ - λ₄` and `2T = λ₁ + λ₂ - λ₃ - λ₄`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.SpechtStates

open Finset Equiv QOU.Nuclear.NucleonPairSums
open QOU.BraidKnot QOU.BraidKnot.Specht QOU.BraidKnot.SpechtClassification

/-- The row of a label: `(↑, p), (↓, p), (↑, n), (↓, n)` have the rows `0, 1, 2, 3`. -/
def code (a : Lab) : ℕ := (if a.2 then 0 else 2) + if a.1 then 0 else 1

theorem code_injective : Function.Injective code := by decide

theorem exists_code {r : ℕ} (hr : r < 4) : ∃ a, code a = r := by
  interval_cases r <;> decide

theorem code_lt (a : Lab) : code a < 4 := by revert a; decide

variable {lam : YoungDiagram}

/-- The rows of the labels of a tabloid. -/
def tabRow : Tabloid lam → Fin (nOf lam) → ℕ := Quotient.lift rowPattern fun _ _ h => h

theorem tabRow_smul (σ : Perm (Fin (nOf lam))) (d : Tabloid lam) : tabRow (σ • d) = tabRow d ∘ σ.symm := by
  induction d using Quotient.ind; rfl

/-- The labelling function of a vector of the permutation module. -/
noncomputable def lab (v : Mtab (k := ℚ) lam) (w : Fin (nOf lam) → Lab) : ℚ :=
  ∑ d, if tabRow d = code ∘ w then v d else 0

theorem lab_add (u v : Mtab (k := ℚ) lam) (w : Fin (nOf lam) → Lab) : lab (u + v) w = lab u w + lab v w := by
  rw [lab, lab, lab, ← sum_add_distrib]
  exact sum_congr rfl fun d _ => by split_ifs <;> simp

theorem lab_smul (c : ℚ) (v : Mtab (k := ℚ) lam) (w : Fin (nOf lam) → Lab) : lab (c • v) w = c * lab v w := by
  rw [lab, lab, mul_sum]
  exact sum_congr rfl fun d _ => by split_ifs <;> simp

theorem lab_rep (σ : Perm (Fin (nOf lam))) (v : Mtab (k := ℚ) lam) (w : Fin (nOf lam) → Lab) :
    lab (Mtab.rep lam σ v) w = lab v (w ∘ σ) := by
  rw [lab, lab]
  refine (Fintype.sum_equiv (MulAction.toPerm σ) _ _ fun d => ?_).symm
  rw [MulAction.toPerm_apply, tabRow_smul, QOU.MassTheory.ExteriorSquareSpecht.rep_apply, inv_smul_smul]
  refine if_congr ⟨fun h => ?_, fun h => ?_⟩ rfl rfl
  · rw [h]; funext l; simp
  · have h2 := congrArg (· ∘ σ) h
    funext l; simpa using congrFun h2 l

variable (t : Tableau lam)

theorem swap_mem_colStab {i j : Fin (nOf lam)} (h : colPattern t i = colPattern t j) : swap i j ∈ colStab t := by
  rw [mem_colStab]
  funext l
  show colPattern t ((swap i j).symm l) = _
  rw [symm_swap]
  by_cases h1 : l = i
  · subst h1; rw [swap_apply_left, h]
  · by_cases h2 : l = j
    · subst h2; rw [swap_apply_right, h]
    · rw [swap_apply_of_ne_of_ne h1 h2]

/-- A polytabloid is odd under the exchange of two nucleons in one column. -/
theorem lab_swap {i j : Fin (nOf lam)} (hij : i ≠ j) (h : colPattern t i = colPattern t j)
    (w : Fin (nOf lam) → Lab) : lab (polytabloid (k := ℚ) t) (w ∘ swap i j) = -lab (polytabloid (k := ℚ) t) w := by
  rw [← lab_rep, OVBaseSeminormalVector.rep_colStab_polytabloid t (swap_mem_colStab t h), Perm.sign_swap hij]
  rw [← Int.cast_smul_eq_zsmul ℚ, lab_smul]; simp

/-- Where a polytabloid does not vanish, each column holds the labels of its rows, once each. -/
theorem lab_support {w : Fin (nOf lam) → Lab} (h : lab (polytabloid (k := ℚ) t) w ≠ 0) :
    ∃ π ∈ colStab t, ∀ l, code (w l) = rowPattern t (π.symm l) := by
  obtain ⟨d, -, hd⟩ := exists_ne_zero_of_sum_ne_zero h
  have h1 : tabRow d = code ∘ w := by by_contra h2; exact hd (if_neg h2)
  rw [if_pos h1, polytabloid, Finsupp.coe_finset_sum, Finset.sum_apply] at hd
  obtain ⟨π, -, hπ⟩ := exists_ne_zero_of_sum_ne_zero hd
  refine ⟨π, π.2, fun l => ?_⟩
  have h2 : Tabloid.mk ((π : Perm (Fin (nOf lam))) • t) = d := by
    by_contra h2
    exact hπ (by rw [Finsupp.smul_apply, Mtab.of, Finsupp.single_apply, if_neg h2, smul_zero])
  exact (congrFun h1 l).symm.trans (by rw [← h2]; rfl)

theorem colPattern_symm {π : Perm (Fin (nOf lam))} (h : π ∈ colStab t) (l : Fin (nOf lam)) :
    colPattern t (π.symm l) = colPattern t l := congrFun (mem_colStab.1 h) l

theorem cell_mem (l : Fin (nOf lam)) : (rowPattern t l, colPattern t l) ∈ lam := (t l).2

theorem exists_label {w : Fin (nOf lam) → Lab} (h : lab (polytabloid (k := ℚ) t) w ≠ 0) {r c : ℕ}
    (hrc : (r, c) ∈ lam) : ∃ l, colPattern t l = c ∧ code (w l) = r := by
  obtain ⟨π, hπ, hw⟩ := lab_support t h
  have e : t (t.symm ⟨(r, c), hrc⟩) = ⟨(r, c), hrc⟩ := t.apply_symm_apply _
  refine ⟨π (t.symm ⟨(r, c), hrc⟩), ?_, ?_⟩
  · rw [← colPattern_symm t hπ, symm_apply_apply, colPattern, e]
  · rw [hw, symm_apply_apply, rowPattern, e]

/-- The label of the row `r` occurs `λ_r` times. -/
theorem count_label {w : Fin (nOf lam) → Lab} (h : lab (polytabloid (k := ℚ) t) w ≠ 0) (a : Lab) :
    cnt a w = lam.rowLen (code a) := by
  obtain ⟨π, hπ, hw⟩ := lab_support t h
  have e : ∀ l, (if w l = a then (1 : ℤ) else 0) = if rowPattern t (π.symm l) = code a then 1 else 0 := fun l =>
    if_congr (by rw [← hw]; exact code_injective.eq_iff.symm) rfl rfl
  rw [cnt, sum_congr rfl fun l _ => e l, Equiv.sum_comp π.symm fun l => if rowPattern t l = code a then (1 : ℤ) else 0,
    YoungDiagram.rowLen_eq_card, YoungDiagram.row, card_eq_sum_ones, sum_filter, ← sum_coe_sort lam.cells]
  push_cast
  exact Fintype.sum_equiv t _ _ fun l => rfl

/-- **The raising operators vanish on a polytabloid.** -/
theorem raise_zero {a b : Lab} (hab : code a < code b) (w : Fin (nOf lam) → Lab) :
    repl a b (lab (polytabloid (k := ℚ) t)) w = 0 := by
  by_contra h
  obtain ⟨i, -, hi⟩ := exists_ne_zero_of_sum_ne_zero h
  have hw : w i = a := by by_contra h2; exact hi (if_neg h2)
  rw [if_pos hw] at hi
  -- the label `a` occurs in the column of `i`
  obtain ⟨π, hπ, hu⟩ := lab_support t hi
  have h1 : (code b, colPattern t i) ∈ lam := by
    have := cell_mem t (π.symm i)
    rwa [← hu, Function.update_self, colPattern_symm t hπ] at this
  obtain ⟨j, hj, hj2⟩ := exists_label t hi (lam.up_left_mem hab.le le_rfl h1)
  have hij : i ≠ j := by
    rintro rfl
    rw [Function.update_self] at hj2
    exact hab.ne' hj2
  rw [Function.update_of_ne hij.symm] at hj2
  have hwj : w j = a := code_injective hj2
  -- so exchanging `i` and `j` fixes `w` and changes the sign
  have e1 : ∀ l, (if w l = a then lab (polytabloid (k := ℚ) t) (Function.update w l b) else 0)
      = -if w (swap i j l) = a then lab (polytabloid (k := ℚ) t) (Function.update w (swap i j l) b) else 0 := by
    intro l
    have h3 : w ∘ swap i j = w := by
      funext l
      rw [Function.comp_apply]
      by_cases h1 : l = i
      · subst h1; rw [swap_apply_left, hwj, hw]
      · by_cases h2 : l = j
        · subst h2; rw [swap_apply_right, hwj, hw]
        · rw [swap_apply_of_ne_of_ne h1 h2]
    have h4 : w (swap i j l) = w l := congrFun h3 l
    rw [h4]
    by_cases h5 : w l = a
    · rw [if_pos h5, if_pos h5, ← neg_eq_iff_eq_neg, ← lab_swap t hij hj.symm]
      congr 1
      funext m
      rw [Function.comp_apply]
      by_cases h6 : m = swap i j l
      · rw [h6, swap_apply_self, Function.update_self, Function.update_self]
      · rw [Function.update_of_ne h6, Function.update_of_ne (fun h7 => h6 (by rw [← h7, swap_apply_self]))]
        exact congrFun h3 m
    · rw [if_neg h5, if_neg h5, neg_zero]
  have e2 : repl a b (lab (polytabloid (k := ℚ) t)) w = -repl a b (lab (polytabloid (k := ℚ) t)) w := by
    conv_lhs => rw [repl, sum_congr rfl fun l _ => e1 l, sum_neg_distrib,
      Equiv.sum_comp (swap i j) fun l => if w l = a then lab (polytabloid (k := ℚ) t) (Function.update w l b) else 0]
    rfl
  exact h (self_eq_neg.1 e2)

theorem lab_ne_zero (hlam : lam.colLen 0 ≤ 4) : ∃ w, lab (polytabloid (k := ℚ) t) w ≠ 0 := by
  obtain ⟨d, hd⟩ := Finsupp.ne_iff.1 (SpechtCrossKappa.polytabloid_ne_zero (K := ℚ) lam t)
  have hr : ∀ l, tabRow d l < 4 := by
    induction d using Quotient.ind with
    | _ s =>
      intro l
      have h1 := cell_mem s l
      exact lt_of_lt_of_le (YoungDiagram.mem_iff_lt_colLen.1 (lam.up_left_mem le_rfl (Nat.zero_le _) h1)) hlam
  choose w hw using fun l => exists_code (hr l)
  refine ⟨w, ?_⟩
  have e : code ∘ w = tabRow d := funext hw
  rw [lab, sum_eq_single d]
  · rw [if_pos e.symm]; simpa using hd
  · intro d' _ h
    refine if_neg fun h2 => h ?_
    rw [e] at h2
    revert h2
    induction d using Quotient.ind
    induction d' using Quotient.ind
    exact fun h2 => Quotient.sound h2
  · simp

/-! ### Weights -/

/-- The state with the given labelling function. -/
def ofLab {A : ℕ} {M : Type*} (f : (Fin A → Lab) → M) : State A M := fun x y => f fun i => (x i, y i)

theorem fourS_ofLab {A : ℕ} (f : (Fin A → Lab) → ℚ) (z : ℤ) (h1 : ∀ b w, repl (true, b) (false, b) f w = 0)
    (h2 : ∀ w, f w ≠ 0 → ∑ i, sg (w i).1 = z) : fourS (ofLab f) = (z ^ 2 + 2 * z) • ofLab f := by
  refine fourSpinSq_of_highest ?_ ?_ <;> funext x y
  · rw [← sub_eq_zero]
    simp only [Pi.neg_apply, Finset.sum_apply, pauliX, pauliW, Pi.smul_apply, sub_neg_eq_add, ← sum_add_distrib]
    have e : ∀ i, sg (x i) • ofLab f (flip i x) y + ofLab f (flip i x) y
        = ∑ b, 2 * if ((x i, y i) : Lab) = (true, b) then f (Function.update (fun i => (x i, y i)) i (false, b)) else 0 := by
      intro i
      have h3 : ofLab f (flip i x) y = f (Function.update (fun i => (x i, y i)) i (!x i, y i)) :=
        (onLab_spin (ofLab f) x y i _).symm
      rw [h3, Fintype.sum_bool]
      cases hx : x i <;> cases hy : y i <;> simp [sg, two_mul]
    rw [sum_congr rfl fun i _ => e i, sum_comm]
    refine sum_eq_zero fun b _ => ?_
    rw [← mul_sum]
    exact mul_eq_zero_of_right _ (h1 b fun i => (x i, y i))
  · simp only [Finset.sum_apply, pauliZ, Pi.smul_apply, ← sum_smul]
    by_cases h : ofLab f x y = 0
    · rw [h, smul_zero, smul_zero]
    · rw [h2 _ h]

theorem fourT_ofLab {A : ℕ} (f : (Fin A → Lab) → ℚ) (z : ℤ) (h1 : ∀ b w, repl (b, true) (b, false) f w = 0)
    (h2 : ∀ w, f w ≠ 0 → ∑ i, sg (w i).2 = z) : fourT (ofLab f) = (z ^ 2 + 2 * z) • ofLab f := by
  funext x
  refine fourSpinSq_of_highest (f := ofLab f x) ?_ ?_ <;> funext y
  · rw [← sub_eq_zero]
    simp only [Pi.neg_apply, Finset.sum_apply, pauliX, pauliW, sub_neg_eq_add, ← sum_add_distrib]
    have e : ∀ i, sg (y i) • ofLab f x (flip i y) + ofLab f x (flip i y)
        = ∑ b, 2 * if ((x i, y i) : Lab) = (b, true) then f (Function.update (fun i => (x i, y i)) i (b, false)) else 0 := by
      intro i
      have h3 : ofLab f x (flip i y) = f (Function.update (fun i => (x i, y i)) i (x i, !y i)) :=
        (onLab_iso (ofLab f) x y i _).symm
      rw [h3, Fintype.sum_bool]
      cases hx : x i <;> cases hy : y i <;> simp [sg, two_mul]
    rw [sum_congr rfl fun i _ => e i, sum_comm]
    refine sum_eq_zero fun b _ => ?_
    rw [← mul_sum]
    exact mul_eq_zero_of_right _ (h1 b fun i => (x i, y i))
  · simp only [Finset.sum_apply, pauliZ, Pi.smul_apply, ← sum_smul]
    by_cases h : ofLab f x y = 0
    · rw [h, smul_zero, smul_zero]
    · rw [h2 _ h]

/-- Twice the spin of the highest weight: `λ₁ - λ₂ + λ₃ - λ₄`. -/
def twoS (lam : YoungDiagram) : ℤ := lam.rowLen 0 - lam.rowLen 1 + lam.rowLen 2 - lam.rowLen 3

/-- Twice the isospin of the highest weight: `λ₁ + λ₂ - λ₃ - λ₄`. -/
def twoT (lam : YoungDiagram) : ℤ := lam.rowLen 0 + lam.rowLen 1 - lam.rowLen 2 - lam.rowLen 3

theorem fourS_polytabloid : fourS (ofLab (lab (polytabloid (k := ℚ) t)))
    = (twoS lam ^ 2 + 2 * twoS lam) • ofLab (lab (polytabloid (k := ℚ) t)) := by
  refine fourS_ofLab _ _ (fun b w => raise_zero t (by revert b; decide) w) fun w hw => ?_
  rw [sum_cnt_mul fun a => sg a.1]
  simp only [count_label t hw, Fintype.sum_prod_type, Fintype.sum_bool, sg, code, twoS]
  norm_num; ring

theorem fourT_polytabloid : fourT (ofLab (lab (polytabloid (k := ℚ) t)))
    = (twoT lam ^ 2 + 2 * twoT lam) • ofLab (lab (polytabloid (k := ℚ) t)) := by
  refine fourT_ofLab _ _ (fun b w => raise_zero t (by revert b; decide) w) fun w hw => ?_
  rw [sum_cnt_mul fun a => sg a.2]
  simp only [count_label t hw, Fintype.sum_prod_type, Fintype.sum_bool, sg, code, twoT]
  norm_num; ring

/-! ### States of a given shape -/

section Shape

variable {A : ℕ} {N : Type*} [AddCommGroup N] [Module ℚ N]

/-- **States of shape `λ`**: sums of images of the Specht module of `λ` under linear maps that are equivariant for the joint
permutation of spin and isospin labels. -/
def HasShape (lam : YoungDiagram) (h : nOf lam = A) (ψ : State A N) : Prop :=
  ψ ∈ Submodule.span ℚ {χ | ∃ φ : SpechtSubmodule (k := ℚ) lam → State A N, IsLinearMap ℚ φ ∧
    (∀ g v, φ (spechtRepAt (k := ℚ) h g v) = permuteBoth g (φ v)) ∧ ∃ v, φ v = χ}

/-- On a state of shape `λ` the exchanges sum to the content sum of `λ`. -/
theorem HasShape.sum_exchange {h : nOf lam = A} {ψ : State A N} (hψ : HasShape lam h ψ) :
    ∑ p ∈ pairs A, spinEx p (isoEx p ψ) = ((∑ x ∈ lam.cells, JucysMurphy.cellContent x : ℤ) : ℚ) • ψ := by
  refine Submodule.span_induction ?_ ?_ ?_ ?_ hψ
  · rintro _ ⟨φ, h1, h2, v, rfl⟩
    exact GelfandZetlinTrace.sum_swap_of_shape h permuteBoth φ h1 h2 v
  · funext x y; simp [spinEx, isoEx]
  · intro a b _ _ ha hb
    rw [smul_add, ← ha, ← hb, ← sum_add_distrib]; rfl
  · intro c a _ ha
    rw [smul_comm, ← ha, smul_sum]; rfl

theorem spechtRepAt_rfl (g : Perm (Fin (nOf lam))) (v : SpechtSubmodule (k := ℚ) lam) :
    ((spechtRepAt (k := ℚ) (rfl : nOf lam = nOf lam) g v : SpechtSubmodule (k := ℚ) lam) : Mtab (k := ℚ) lam)
      = Mtab.rep lam g v := by
  have e : transportPermHom (rfl : nOf lam = nOf lam) g = g := by ext; simp [transportPermHom]
  show Mtab.rep lam (transportPermHom _ g) (v : Mtab (k := ℚ) lam) = _
  rw [e]

/-- **At most four rows.** There are four labels, so a nonzero state has a shape with at most four rows. -/
theorem HasShape.rows {h : nOf lam = A} {ψ : State A N} (hψ : HasShape lam h ψ) (h0 : ψ ≠ 0) : lam.colLen 0 ≤ 4 := by
  subst h
  by_contra hlam
  refine h0 (Submodule.span_induction (p := fun ψ _ => ψ = 0) ?_ rfl (fun a b _ _ ha hb => (congrArg₂ (· + ·) ha hb).trans (add_zero 0))
    (fun c a _ ha => (congrArg (c • ·) ha).trans (smul_zero c)) hψ)
  rintro _ ⟨φ, h1, h2, ⟨v, hv⟩, rfl⟩
  refine Submodule.span_induction (p := fun v hv => φ ⟨v, hv⟩ = 0) ?_ h1.map_zero
    (fun a b ha hb h3 h4 => (h1.map_add ⟨a, ha⟩ ⟨b, hb⟩).trans ((congrArg₂ (· + ·) h3 h4).trans (add_zero 0)))
    (fun c a ha h3 => (h1.map_smul c ⟨a, ha⟩).trans ((congrArg (c • ·) h3).trans (smul_zero c))) hv
  rintro _ ⟨t, rfl⟩
  funext x y
  -- five nucleons of the first column share four labels
  have hc : ∀ r : Fin 5, ((r : ℕ), 0) ∈ lam := fun r => YoungDiagram.mem_iff_lt_colLen.2 (by omega)
  let c : Fin 5 → Fin (nOf lam) := fun r => t.symm ⟨((r : ℕ), 0), hc r⟩
  have ht : ∀ r, t (c r) = ⟨((r : ℕ), 0), hc r⟩ := fun r => t.apply_symm_apply _
  obtain ⟨r, s, hrs, hl⟩ := Fintype.exists_ne_map_eq_of_card_lt
    (fun r => ((x (c r), y (c r)) : Lab)) (by decide)
  have hne : c r ≠ c s := fun h3 => hrs (by
    have h4 := (ht r).symm.trans ((congrArg t h3).trans (ht s))
    exact Fin.ext (congrArg (fun z : lam.cells => (z : ℕ × ℕ).1) h4))
  have hcol : colPattern t (c r) = colPattern t (c s) := by rw [colPattern, colPattern, ht, ht]
  have hx : ∀ z : Fin (nOf lam) → Bool, z (c r) = z (c s) → z ∘ swap (c r) (c s) = z := by
    intro z hz
    funext l
    rw [Function.comp_apply]
    by_cases h1 : l = c r
    · rw [h1, swap_apply_left, hz]
    · by_cases h2 : l = c s
      · rw [h2, swap_apply_right, hz]
      · rw [swap_apply_of_ne_of_ne h1 h2]
  have e : spechtRepAt (k := ℚ) (rfl : nOf lam = nOf lam) (swap (c r) (c s)) ⟨polytabloid t, polytabloid_mem_specht t⟩
      = (-1 : ℚ) • ⟨polytabloid t, polytabloid_mem_specht t⟩ := by
    apply Subtype.ext
    rw [spechtRepAt_rfl, OVBaseSeminormalVector.rep_colStab_polytabloid t (swap_mem_colStab t hcol), Perm.sign_swap hne]
    simp
  have h3 := h2 (swap (c r) (c s)) ⟨polytabloid t, polytabloid_mem_specht t⟩
  rw [e, h1.map_smul] at h3
  have h4 := congrFun (congrFun h3 x) y
  rw [permuteBoth, hx x (congrArg Prod.fst hl), hx y (congrArg Prod.snd hl), neg_one_smul] at h4
  haveI := HasUniqueDiv.of_module_rat N
  exact self_eq_neg.1 h4.symm

end Shape

/-! ### Content sum and size by rows -/

theorem sum_cells {B : Type*} [AddCommMonoid B] (h4 : lam.colLen 0 ≤ 4) (f : ℕ × ℕ → B) :
    ∑ x ∈ lam.cells, f x = ∑ i ∈ range 4, ∑ j ∈ range (lam.rowLen i), f (i, j) := by
  rw [sum_sigma']
  refine sum_nbij' (fun x => ⟨x.1, x.2⟩) (fun y => (y.1, y.2)) ?_ ?_ (fun _ _ => rfl) (fun _ _ => rfl) fun _ _ => rfl
  · intro x hx
    rw [mem_sigma, mem_range, mem_range]
    have hx' : (x.1, x.2) ∈ lam := hx
    exact ⟨lt_of_lt_of_le (YoungDiagram.mem_iff_lt_colLen.1 (lam.up_left_mem le_rfl (Nat.zero_le _) hx')) h4,
      YoungDiagram.mem_iff_lt_rowLen.1 hx'⟩
  · rintro ⟨i, j⟩ hy
    rw [mem_sigma, mem_range, mem_range] at hy
    exact YoungDiagram.mem_iff_lt_rowLen.2 hy.2

theorem size_rows (h4 : lam.colLen 0 ≤ 4) :
    nOf lam = lam.rowLen 0 + lam.rowLen 1 + lam.rowLen 2 + lam.rowLen 3 := by
  have h := sum_cells h4 fun _ => 1
  simpa [sum_range_succ] using h

theorem two_mul_sum_content (h4 : lam.colLen 0 ≤ 4) :
    2 * ∑ x ∈ lam.cells, JucysMurphy.cellContent x
      = EvenPairCount.twiceContent (lam.rowLen 0 : ℤ) (lam.rowLen 1) (lam.rowLen 2) (lam.rowLen 3) := by
  have e : ∀ i n : ℕ, 2 * ∑ j ∈ range n, ((j : ℤ) - i) = n * (n - (2 * i + 1)) := by
    intro i n
    induction n with
    | zero => simp
    | succ n ih => rw [sum_range_succ, mul_add, ih]; push_cast; ring
  rw [sum_cells h4]
  rw [sum_range_succ, sum_range_succ, sum_range_succ, sum_range_one]
  simp only [JucysMurphy.cellContent_apply, EvenPairCount.twiceContent]
  linear_combination e 0 (lam.rowLen 0) + e 1 (lam.rowLen 1) + e 2 (lam.rowLen 2) + e 3 (lam.rowLen 3)

/-! ### Existence -/

section Existence

theorem fourSpinSq_sum {A : ℕ} {ι M : Type*} [Fintype ι] [AddCommGroup M] (F : ι → (Fin A → Bool) → M) :
    fourSpinSq (∑ g, F g) = ∑ g, fourSpinSq (F g) := by
  have h := fourSpinSq_map (AddMonoidHom.mk' (fun v : ι → M => ∑ g, v g) fun a b => by
    simp only [Pi.add_apply, sum_add_distrib]) fun x g => F g x
  have e : (∑ g, F g) = fun x => ∑ g, F g x := by funext x; rw [Finset.sum_apply]
  rw [e]
  refine h.trans ?_
  funext x
  rw [Finset.sum_apply]
  exact sum_congr rfl fun g _ => (congrFun (fourSpinSq_map (Pi.evalAddMonoidHom (fun _ : ι => M) g) fun x g => F g x) x).symm

theorem fourT_sum {A : ℕ} {ι M : Type*} [Fintype ι] [AddCommGroup M] (F : ι → State A M) :
    fourT (∑ g, F g) = ∑ g, fourT (F g) := by
  funext x
  rw [fourT, Finset.sum_apply, fourSpinSq_sum, Finset.sum_apply]
  rfl

variable {N : Type*} [AddCommGroup N] [Module ℚ N]

/-- The state of a polytabloid, times a vector `u`. -/
noncomputable def tensorState (u : N) : State (nOf lam) N := fun x y => ofLab (lab (polytabloid (k := ℚ) t)) x y • u

theorem fourS_tensorState (u : N) : fourS (tensorState t u) = (twoS lam ^ 2 + 2 * twoS lam) • tensorState t u := by
  have h := fourS_map (LinearMap.toSpanSingleton ℚ N u).toAddMonoidHom (ofLab (lab (polytabloid (k := ℚ) t)))
  refine h.trans ?_
  rw [fourS_polytabloid]
  funext x y
  exact map_zsmul (LinearMap.toSpanSingleton ℚ N u).toAddMonoidHom _ _

theorem fourT_tensorState (u : N) : fourT (tensorState t u) = (twoT lam ^ 2 + 2 * twoT lam) • tensorState t u := by
  have h := fourT_map (LinearMap.toSpanSingleton ℚ N u).toAddMonoidHom (ofLab (lab (polytabloid (k := ℚ) t)))
  refine h.trans ?_
  rw [fourT_polytabloid]
  funext x y
  exact map_zsmul (LinearMap.toSpanSingleton ℚ N u).toAddMonoidHom _ _

theorem hasShape_tensorState (u : N) : HasShape lam rfl (tensorState t u) := by
  refine Submodule.subset_span ⟨fun v x y => lab (v : Mtab (k := ℚ) lam) (fun i => (x i, y i)) • u, ⟨?_, ?_⟩, ?_,
    ⟨polytabloid t, polytabloid_mem_specht t⟩, rfl⟩
  · intro a b; funext x y
    show lab ((a : Mtab (k := ℚ) lam) + (b : Mtab (k := ℚ) lam)) _ • u = _ • u + _ • u
    rw [lab_add, add_smul]
  · intro c a; funext x y
    show lab (c • (a : Mtab (k := ℚ) lam)) _ • u = c • _ • u
    rw [lab_smul, mul_smul]
  · intro g v; funext x y
    show lab ((spechtRepAt (k := ℚ) (rfl : nOf lam = nOf lam) g v : SpechtSubmodule (k := ℚ) lam) :
      Mtab (k := ℚ) lam) _ • u = lab (v : Mtab (k := ℚ) lam) _ • u
    rw [spechtRepAt_rfl, lab_rep]; rfl

variable {R : Type*} [CommRing R] [Nontrivial R] [Algebra ℚ R] {Q : Type*} [DecidableEq Q]

/-- **States of every shape with at most four rows.** For such a shape there is a nonzero state of nucleons, with positions,
that changes sign under exchanges, has this shape, and has the spin and the isospin of the highest weight. -/
theorem exists_state [Infinite Q] {A : ℕ} (hA : nOf lam = A) (h4 : lam.colLen 0 ≤ 4) :
    ∃ Ψ : State A ((Fin A → Q) → R), Ψ ≠ 0 ∧
      (∀ (h : Perm (Fin A)) x y r, Ψ (x ∘ h) (y ∘ h) (r ∘ h) = ((Perm.sign h : ℤ) : R) * Ψ x y r) ∧
      HasShape lam hA Ψ ∧ fourS Ψ = (twoS lam ^ 2 + 2 * twoS lam) • Ψ ∧ fourT Ψ = (twoT lam ^ 2 + 2 * twoT lam) • Ψ := by
  subst hA
  let t : Tableau lam := lam.cells.equivFin.symm
  let r₀ : Fin (nOf lam) → Q := fun i => Infinite.natEmbedding Q i
  have hr₀ : Function.Injective r₀ := fun i j h => Fin.ext ((Infinite.natEmbedding Q).injective h)
  let u : Perm (Fin (nOf lam)) → (Fin (nOf lam) → Q) → R := fun g r =>
    if r ∘ g = r₀ then ((Perm.sign g : ℤ) : R) else 0
  let Ψ : State (nOf lam) ((Fin (nOf lam) → Q) → R) := ∑ g : Perm (Fin (nOf lam)), tensorState (g • t) (u g)
  have hΨ : ∀ x y r, Ψ x y r = ∑ g : Perm (Fin (nOf lam)), lab (polytabloid (k := ℚ) t) ((fun i => (x i, y i)) ∘ g) • u g r := by
    intro x y r
    simp only [Ψ, Finset.sum_apply]
    refine sum_congr rfl fun g _ => ?_
    show lab (polytabloid (k := ℚ) (g • t)) _ • u g r = _
    rw [← rep_polytabloid, lab_rep]
  refine ⟨Ψ, ?_, ?_, ?_, ?_, ?_⟩
  · obtain ⟨w, hw⟩ := lab_ne_zero t h4
    intro h
    have h1 := (hΨ (fun i => (w i).1) (fun i => (w i).2) r₀).symm.trans (by rw [h]; rfl : _ = (0 : R))
    rw [sum_eq_single (1 : Perm (Fin (nOf lam)))] at h1
    · simp only [u, Perm.coe_one, Function.comp_id, if_true, Perm.sign_one, Units.val_one, Int.cast_one,
        Algebra.smul_def, mul_one] at h1
      exact hw ((algebraMap ℚ R).injective (h1.trans (map_zero _).symm))
    · intro g _ hg
      have : ¬ r₀ ∘ g = r₀ := fun h2 => hg (Equiv.ext fun i => hr₀ (congrFun h2 i))
      simp only [u, if_neg this, smul_zero]
    · simp
  · intro h x y r
    rw [hΨ, hΨ, mul_sum]
    refine Fintype.sum_equiv (Equiv.mulLeft h) _ _ fun g => ?_
    have e : u (h * g) r = ((Perm.sign h : ℤ) : R) * u g (r ∘ h) := by
      simp only [u, Perm.coe_mul, Function.comp_assoc, mul_ite, mul_zero, Perm.sign_mul, Units.val_mul, Int.cast_mul]
    have e2 : ((Perm.sign h : ℤ) : R) * ((Perm.sign h : ℤ) : R) = 1 := by
      rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
    rw [Equiv.coe_mulLeft, e, mul_smul_comm, ← mul_assoc, e2, one_mul]; rfl
  · refine Submodule.sum_mem _ fun g _ => hasShape_tensorState (g • t) (u g)
  · show fourSpinSq (∑ g : Perm (Fin (nOf lam)), tensorState (g • t) (u g)) = _
    rw [fourSpinSq_sum, smul_sum]
    exact sum_congr rfl fun g _ => fourS_tensorState (g • t) (u g)
  · rw [fourT_sum, smul_sum]
    exact sum_congr rfl fun g _ => fourT_tensorState (g • t) (u g)

end Existence

end QOU.Nuclear.SpechtStates
