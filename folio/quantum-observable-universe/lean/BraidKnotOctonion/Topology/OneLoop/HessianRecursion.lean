import BraidKnotOctonion.Topology.OneLoop.Recursion
import BraidKnotOctonion.Topology.OneLoop.OhtsukiTakata
import MathlibExt.OneLoopTorsion.DualUnit
import MathlibExt.OneLoopTorsion.FamilyDet

/-!
# The Hessian of the potential is the derivative of the last segment variable

At a solution of the critical point equations, move `x 1` by `ε` and let the recursion give the other segment variables
over the dual numbers (`Word.exists_dual`). The first `p - 2` equations still hold, and the last one fails by the
first-order term `δ` of `x p`. In logarithmic form this is the action of the Hessian on a vector
(`Word.hessian_dual`). As the Hessian is tridiagonal, its determinant is `± δ` divided by the factors
`1 - x i / x (i - 1)`, and these are the first normalizing function of Ohtsuki and Takata:

`Ω₁ det (Hessian) = ± δ` (`Word.exists_omegaOne_det_hessian`). Any commutative ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.CrushedGluing Diagram Finset OneLoopTorsion DualNumber

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)} {A : Type*} [CommRing A]

/-! ## The recursion over the dual numbers -/

/-- The sequence that the recursion gives from its first value. -/
noncomputable def recSeq {S : Type*} [CommRing S] (l : ℕ → Bool) (a : S) : ℕ → S
  | 0 => 0
  | 1 => a
  | 2 => if l 2 = l 1 then a + 1 else a + (a - 1) ^ 2
  | i + 3 => if l (i + 3) = l (i + 2) then
      recSeq l a (i + 2) + 1 - recSeq l a (i + 2) * Ring.inverse (recSeq l a (i + 1))
    else recSeq l a (i + 2) + (recSeq l a (i + 2) - 1) ^ 2 * recSeq l a (i + 1) *
      Ring.inverse (recSeq l a (i + 1) - recSeq l a (i + 2))

theorem isUnit_of_fst {u : A[ε]} (h : IsUnit u.fst) : IsUnit u := by
  obtain ⟨v, hv⟩ := h
  have : u = dualUnit v u.snd := by
    ext
    · rw [dualUnit_fst, hv]
    · rw [dualUnit_snd]
  rw [this]; exact Units.isUnit _

/-- **A solution of the recursion moves**: over the dual numbers there is a solution with the first value
`x 1 + ε`. -/
theorem exists_dual {l : ℕ → Bool} {p : ℕ} {x : ℕ → A} (h : IsRec l p x)
    (hsub : ∀ i, 1 ≤ i → i + 1 < p → IsUnit (x i - x (i + 1))) :
    ∃ y : ℕ → A[ε], IsRec l p y ∧ (∀ i, 1 ≤ i → i ≤ p → (y i).fst = x i) ∧ (y 1).snd = 1 := by
  let a : A[ε] := TrivSqZeroExt.inl (x 1) + ε
  have ha : a.fst = x 1 := by simp [a]
  let y := recSeq l a
  have y1 : y 1 = a := rfl
  have y2 : y 2 = if l 2 = l 1 then a + 1 else a + (a - 1) ^ 2 := rfl
  have y3 : ∀ i, y (i + 3) = if l (i + 3) = l (i + 2) then
      y (i + 2) + 1 - y (i + 2) * Ring.inverse (y (i + 1))
    else y (i + 2) + (y (i + 2) - 1) ^ 2 * y (i + 1) * Ring.inverse (y (i + 1) - y (i + 2)) := fun i => rfl
  -- One step of the recursion for the values at `ε = 0`.
  have hstep : ∀ i, i + 2 < p → (y (i + 1)).fst = x (i + 1) → (y (i + 2)).fst = x (i + 2) →
      (y (i + 3)).fst = x (i + 3) ∧
      (l (i + 3) = l (i + 2) → (y (i + 3) - y (i + 2) - 1) * y (i + 1) = -y (i + 2)) ∧
      (l (i + 3) ≠ l (i + 2) →
        (y (i + 3) - y (i + 2)) * (y (i + 1) - y (i + 2)) = y (i + 1) * (y (i + 2) - 1) ^ 2) := by
    intro i hi e1 e2
    have hu1 : IsUnit (y (i + 1)) := isUnit_of_fst (by rw [e1]; exact h.unit _ (by omega) (by omega))
    have hu2 : IsUnit (y (i + 1) - y (i + 2)) := isUnit_of_fst (by
      rw [TrivSqZeroExt.fst_sub, e1, e2]; exact hsub _ (by omega) (by omega))
    have m1 := Ring.inverse_mul_cancel _ hu1
    have m2 := Ring.inverse_mul_cancel _ hu2
    have s1 : l (i + 3) = l (i + 2) → (y (i + 3) - y (i + 2) - 1) * y (i + 1) = -y (i + 2) := fun hl => by
      rw [y3, if_pos hl]; linear_combination (-y (i + 2)) * m1
    have s2 : l (i + 3) ≠ l (i + 2) →
        (y (i + 3) - y (i + 2)) * (y (i + 1) - y (i + 2)) = y (i + 1) * (y (i + 2) - 1) ^ 2 := fun hl => by
      rw [y3, if_neg hl]; linear_combination ((y (i + 2) - 1) ^ 2 * y (i + 1)) * m2
    refine ⟨?_, s1, s2⟩
    by_cases hl : l (i + 3) = l (i + 2)
    · have c := congrArg TrivSqZeroExt.fst (s1 hl)
      simp only [TrivSqZeroExt.fst_mul, TrivSqZeroExt.fst_sub, TrivSqZeroExt.fst_neg,
        TrivSqZeroExt.fst_one, e1, e2] at c
      refine sub_eq_zero.1 ((h.unit (i + 1) (by omega) (by omega)).mul_right_cancel (c := 0) ?_)
      linear_combination c - h.same (i + 1) (by omega) hi hl
    · have c := congrArg TrivSqZeroExt.fst (s2 hl)
      simp only [TrivSqZeroExt.fst_mul, TrivSqZeroExt.fst_sub, pow_two,
        TrivSqZeroExt.fst_one, e1, e2] at c
      refine sub_eq_zero.1 ((hsub (i + 1) (by omega) hi).mul_right_cancel (c := 0) ?_)
      linear_combination c - h.ne (i + 1) (by omega) hi hl
  have hfst : ∀ i, (i + 1 ≤ p → (y (i + 1)).fst = x (i + 1)) ∧
      (i + 2 ≤ p → (y (i + 2)).fst = x (i + 2)) := by
    intro i
    induction i with
    | zero =>
      refine ⟨fun _ => ha, fun hp => ?_⟩
      rw [y2]
      split_ifs with hl
      · rw [TrivSqZeroExt.fst_add, ha, TrivSqZeroExt.fst_one, h.one_same hp hl]
      · rw [TrivSqZeroExt.fst_add, pow_two, TrivSqZeroExt.fst_mul, TrivSqZeroExt.fst_sub, ha,
          TrivSqZeroExt.fst_one, h.one_ne hp hl, pow_two]
    | succ i ih =>
      exact ⟨ih.2, fun hp => (hstep i (by omega) (ih.1 (by omega)) (ih.2 (by omega))).1⟩
  have hfst' : ∀ i, 1 ≤ i → i ≤ p → (y i).fst = x i := fun i a b => by
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' a
    exact (hfst j).1 b
  refine ⟨y, ⟨?_, fun i a b => ?_, fun a e => ?_, fun a e => ?_, fun i a b e => ?_,
    fun i a b e => ?_⟩, hfst', by simp [y1, a]⟩
  · exact isUnit_of_fst (by rw [TrivSqZeroExt.fst_sub, y1, ha]; exact h.unit_one)
  · exact isUnit_of_fst (by rw [hfst' i a b.le]; exact h.unit i a b)
  · rw [y2, if_pos e, y1]
  · rw [y2, if_neg e, y1]
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' a
    exact (hstep j b (hfst' _ (by omega) (by omega)) (hfst' _ (by omega) (by omega))).2.1 e
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' a
    exact (hstep j b (hfst' _ (by omega) (by omega)) (hfst' _ (by omega) (by omega))).2.2 e

/-! ## The Hessian on a vector -/

variable {s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ} {x : Fin (n + 1) → Aˣ}

/-- The units `1 - m` over the dual numbers. -/
def dualVal (w : Word n) (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ) (y : Fin (n + 1) → A[ε]ˣ)
    (c : Corner one p) : A[ε]ˣ :=
  dualUnit (val w s c) (-(monomial (fun l : Seg one p => y l.1) (expo c) : A[ε]).snd)

theorem unitBase_monomial (y : Fin (n + 1) → A[ε]ˣ) (e : Seg one p → ℤ) :
    unitBase (monomial (fun l : Seg one p => y l.1) e) = monomial (fun l => unitBase (y l.1)) e := by
  simp only [monomial, map_prod, map_zpow]

theorem dualVal_eq {y : Fin (n + 1) → A[ε]ˣ} (hy : ∀ i, unitBase (y i) = x i)
    (hv : ∀ c : Corner one p, ((val w s c : Aˣ) : A) = 1 - monomial (fun l : Seg one p => x l.1) (expo c))
    (c : Corner one p) :
    ((dualVal w s y c : A[ε]ˣ) : A[ε]) = 1 - monomial (fun l : Seg one p => y l.1) (expo c) := by
  ext
  · rw [dualVal, dualUnit_fst, hv, TrivSqZeroExt.fst_sub, TrivSqZeroExt.fst_one, ← unitBase_val,
      unitBase_monomial]
    simp only [hy]
  · rw [dualVal, dualUnit_snd, TrivSqZeroExt.snd_sub, TrivSqZeroExt.snd_one, zero_sub]

/-- **The Hessian is the logarithmic derivative** of the critical point functions along a deformation. -/
theorem hessian_dual {y : Fin (n + 1) → A[ε]ˣ} (hy : ∀ i, unitBase (y i) = x i) (i : Seg one p) :
    hessian (one := one) (p := p) w s x (fun j => (dlog (y j.1)).toAdd) i =
      (dlog (∏ c : Corner one p, dualVal w s y c ^ (-(sgn w c * expo c i)))).toAdd := by
  rw [toAdd_dlog_prod, hessian, LinearMap.pi_apply, LinearMap.sum_apply]
  simp only [LinearMap.smul_apply, LinearMap.proj_apply, smul_eq_mul, sum_mul]
  rw [sum_comm]
  refine sum_congr rfl fun c _ => ?_
  rw [toAdd_dlog_zpow, dualVal, toAdd_dlog_dualUnit]
  have hm : (dlog (monomial (fun l : Seg one p => y l.1) (expo c))).toAdd =
      ∑ j, (expo c j : A) * (dlog (y j.1)).toAdd := by
    rw [monomial, toAdd_dlog_prod]
    exact sum_congr rfl fun j _ => toAdd_dlog_zpow _ _
  rw [toAdd_dlog, unitBase_monomial] at hm
  simp only [hy] at hm
  have hu : (monomial (fun l : Seg one p => x l.1) (expo c) : A) *
    ↑(monomial (fun l : Seg one p => x l.1) (expo c))⁻¹ = 1 := Units.mul_inv _
  have h1 : ∀ j : Seg one p, (sgn w c : A) * expo c i * expo c j *
      monomial (fun l : Seg one p => x l.1) (expo c) * ↑(val w s c)⁻¹ * (dlog (y j.1)).toAdd =
      ((sgn w c : A) * expo c i * monomial (fun l : Seg one p => x l.1) (expo c) * ↑(val w s c)⁻¹) *
        ((expo c j : A) * (dlog (y j.1)).toAdd) := fun j => by ring
  rw [sum_congr rfl fun j _ => h1 j, ← mul_sum, ← hm]
  push_cast
  linear_combination ((sgn w c : A) * expo c i * ↑(val w s c)⁻¹ *
    (monomial (fun l : Seg one p => y l.1) (expo c) : A[ε]).snd) * hu

/-! ## The entries of the Hessian -/

/-- The entry of the Hessian. -/
theorem hessian_single (i j : Seg one p) :
    hessian (one := one) (p := p) w s x (Pi.single j 1) i = ∑ c : Corner one p, (sgn w c : A) *
      expo c i * expo c j * monomial (fun l : Seg one p => x l.1) (expo c) * ↑(val w s c)⁻¹ := by
  rw [hessian, LinearMap.pi_apply, LinearMap.sum_apply]
  simp [Pi.single_apply]

/-- **The Hessian is tridiagonal**: above the diagonal only the corner between two neighbouring segments counts. -/
theorem hessian_upper (h : w.Mixed one p) {i j : Seg one p} (hij : i.1 < j.1) :
    hessian (one := one) (p := p) w s x (Pi.single j 1) i =
      if hj : j.1.val = i.1.val + 1 then
        -(eps (w.letter j.1) : A) * ↑(x j.1 / x i.1) *
          ↑(val w s (.inr (.inr ⟨j.1, mem_Ioo.2 ⟨(mem_Ico.1 i.2).1.trans_lt hij,
            (mem_Ico.1 j.2).2⟩⟩) : Corner one p))⁻¹
      else 0 := by
  have hlt := Fin.lt_def.1 hij
  have hj1 : one < j.1 := (mem_Ico.1 i.2).1.trans_lt hij
  have hpr : pr j.1 = i.1 ↔ j.1.val = i.1.val + 1 := by
    rw [Fin.ext_iff]; simp only [pr]; omega
  rw [hessian_single]
  have hne : i.1 ≠ j.1 := hij.ne
  rw [Fintype.sum_eq_single (.inr (.inr ⟨j.1, mem_Ioo.2 ⟨hj1, (mem_Ico.1 j.2).2⟩⟩))]
  · split_ifs with hj
    · have e := hpr.2 hj
      have hjj : j.1 ≠ pr j.1 := fun e' => by rw [e] at e'; exact hne e'.symm
      rw [monomial_I x h]
      simp only [sgn, expo, e, if_true, if_neg hne, if_neg hne.symm]
      push_cast; ring
    · have e : i.1 ≠ pr j.1 := fun e => hj (hpr.1 e.symm)
      simp [expo, hne, e]
  · rintro (c | c | c) hc
    · by_cases e : i.1 = pr c.1
      · have : j.1 ≠ pr c.1 := fun e' => hne (e.trans e'.symm)
        simp [expo, this]
      · simp [expo, e]
    · by_cases e : i.1 = c.1
      · have : j.1 ≠ c.1 := fun e' => hne (e.trans e'.symm)
        simp [expo, this]
      · simp [expo, e]
    · have hcj : j.1 ≠ c.1 := fun e => hc (by
        congr 2; exact Subtype.ext e.symm)
      by_cases e : j.1 = pr c.1
      · have e1 : i.1 ≠ pr c.1 := fun e' => hne (e'.trans e.symm)
        have e2 : i.1 ≠ c.1 := fun e' => by
          have := congrArg Fin.val e; simp only [pr] at this; rw [← e'] at this; omega
        simp [expo, e1, e2]
      · simp [expo, hcj, e]

/-! ## The determinant -/

/-- The recursion, with the quotients of the equations. -/
theorem IsRec.quot {S : Type*} [CommRing S] {l : ℕ → Bool} {p : Fin (n + 1)} {y : ℕ → S}
    (h : IsRec l p.val y) (h1 : one.val = 1) {Y : Fin (n + 1) → Sˣ}
    (hY : ∀ i : Fin (n + 1), one ≤ i → i < p → (Y i : S) = y i.val) {i : Fin (n + 1)} (hi : one ≤ i)
    (hip : i < p) : if l (i.val + 1) = l i.val then y (i.val + 1) = Y i + 1 - upQuot one Y i
      else (y (i.val + 1) - Y i) * (1 - upQuot one Y i) = ((Y i : S) - 1) ^ 2 := by
  have hi' := Fin.le_def.1 hi
  have hip' := Fin.lt_def.1 hip
  rw [hY i hi hip]
  rcases eq_or_lt_of_le hi with e | hlt
  · have e1 : i.val = 1 := by rw [← e, h1]
    have hq : (upQuot one Y i : S) = 0 := if_neg (by rw [e]; exact lt_irrefl _)
    rw [hq, e1]
    split_ifs with hl
    · rw [h.one_same (by omega) hl, sub_zero]
    · rw [h.one_ne (by omega) hl]; ring
  · obtain ⟨j, hj⟩ := Nat.exists_eq_add_of_le' (show 2 ≤ i.val by have := Fin.lt_def.1 hlt; omega)
    have hpr : (pr i).val = j + 1 := by simp only [pr]; omega
    have hu : (Y (pr i) : S) = y (j + 1) := by
      rw [hY _ (Fin.le_def.2 (by omega)) (Fin.lt_def.2 (by omega)), hpr]
    have hq : (upQuot one Y i : S) * y (j + 1) = y (j + 2) := by
      rw [upQuot, if_pos hlt, ← hu, ← Units.val_mul, div_mul_cancel, hY i hi hip, hj]
    have hunit := h.unit (j + 1) (by omega) (by omega)
    rw [hj] at hip' ⊢
    split_ifs with hl
    · refine sub_eq_zero.1 (hunit.mul_right_cancel (c := 0) ?_)
      linear_combination h.same (j + 1) (by omega) hip' hl + hq
    · refine sub_eq_zero.1 (hunit.mul_right_cancel (c := 0) ?_)
      linear_combination h.ne (j + 1) (by omega) hip' hl - (y (j + 3) - y (j + 2)) * hq

/-- **The Hessian on the derivative of the segment variables** is the derivative of the last one, at the last
segment. -/
theorem hessian_dlog (h : w.Mixed one p)
    (hv : ∀ c : Corner one p, ((val w s c : Aˣ) : A) = 1 - monomial (fun l : Seg one p => x l.1) (expo c))
    {y : ℕ → A[ε]} (hy : IsRec w.lt p.val y)
    (hb : ∀ i, 1 ≤ i → i ≤ p.val → (y i).fst = segVal p x i) (i : Seg one p) :
    hessian (one := one) (p := p) w s x (fun j => (y j.1.val).snd * ↑(x j.1)⁻¹) i =
      if i.1.val + 1 = p.val then (eps (w.letter p) : A) * ((y p.val).snd * ↑(x i.1)⁻¹) else 0 := by
  have h1 := h.one_val
  have h2 := h.p_val
  obtain ⟨a, b⟩ := mem_Ico.1 i.2
  have a' := Fin.le_def.1 a
  have b' := Fin.lt_def.1 b
  let Y : Fin (n + 1) → A[ε]ˣ := fun i => dualUnit (x i) (y i.val).snd
  have hYb : ∀ i, unitBase (Y i) = x i := fun i => unitBase_dualUnit _ _
  have hYy : ∀ i : Fin (n + 1), one ≤ i → i < p → ((Y i : A[ε]ˣ) : A[ε]) = y i.val := fun i c d => by
    ext
    · rw [dualUnit_fst, hb _ (by have := Fin.le_def.1 c; omega) (Fin.lt_def.1 d).le, segVal_of_lt x d]
    · exact dualUnit_snd _ _
  have hsu : (su i.1).val = i.1.val + 1 := by simp only [su]; omega
  have hpr : pr (su i.1) = i.1 := Fin.ext (by simp only [pr]; omega)
  have hV := dualVal_eq hYb hv
  have hq := hy.quot h1 hYy a b
  rw [← hsu, lt_val, lt_val] at hq
  have hd := hessian_dual (w := w) (s := s) hYb i
  have hfun : (fun j : Seg one p => (dlog (Y j.1)).toAdd) = fun j => (y j.1.val).snd * ↑(x j.1)⁻¹ :=
    funext fun j => toAdd_dlog_dualUnit _ _
  rw [hfun] at hd
  rw [hd]
  by_cases hs : su i.1 ∈ Ioo one p
  · have hlt := Fin.lt_def.1 (mem_Ioo.1 hs).2
    have hc := (crit_row Y h hV i (t := y (su i.1).val) (b := dualVal w s Y (.inr (.inr ⟨su i.1, hs⟩)))
      (by rw [hV, monomial_I Y h]; simp only [hpr]
          rw [div_eq_mul_inv, Units.val_mul, hYy _ (mem_Ioo.1 hs).1.le (mem_Ioo.1 hs).2])
      fun _ => rfl).2 hq
    rw [if_pos hs, mul_one] at hc
    rw [hc, map_one, if_neg (by omega)]; rfl
  · have hsp : su i.1 = p := by
      refine Fin.ext ?_
      by_contra hne
      exact hs (mem_Ioo.2 ⟨Fin.lt_def.2 (by omega), Fin.lt_def.2 (by omega)⟩)
    have hyp : (y p.val).fst = 0 := by
      rw [hb _ (by omega) le_rfl]; exact segVal_p x
    have hc := (crit_row Y h hV i (t := y (su i.1).val)
      (b := dualUnit 1 (-((y p.val).snd * ↑(x i.1)⁻¹)))
      (by
        rw [hsp]
        ext
        · simp [dualUnit_fst, hyp]
        · have e : ((Y i.1)⁻¹ : A[ε]ˣ).val.fst = ↑(x i.1)⁻¹ := by
            rw [← unitBase_val, map_inv, hYb]
          simp [dualUnit_snd, hyp, e])
      fun hl => absurd hl hs).2 hq
    rw [if_neg hs] at hc
    have hc' := congrArg (fun u => (dlog u).toAdd) hc
    simp only [map_mul, toAdd_mul, toAdd_dlog_zpow, toAdd_dlog_dualUnit, map_one, toAdd_one, inv_one,
      Units.val_one, mul_one] at hc'
    rw [if_pos (by rw [← hsu, hsp])]
    rw [hsp] at hc'
    linear_combination hc'

/-- **`Ω₁` times the determinant of the Hessian is the derivative of the last segment variable**, up to sign. -/
theorem exists_omegaOne_det_hessian (h : w.Mixed one p)
    (hv : ∀ c : Corner one p, ((val w s c : Aˣ) : A) = 1 - monomial (fun l : Seg one p => x l.1) (expo c))
    {y : ℕ → A[ε]} (hy : IsRec w.lt p.val y)
    (hb : ∀ i, 1 ≤ i → i ≤ p.val → (y i).fst = segVal p x i) (hy1 : (y 1).snd = 1) :
    ∃ u : ℤˣ, omegaOne one p (fun i => (x i)⁻¹) *
      LinearMap.det (hessian (one := one) (p := p) w s x) = ((u : ℤ) : A) * (y p.val).snd := by
  have h1 := h.one_val
  have h2 := h.p_val
  have h3 := Fin.lt_def.1 h.one_lt
  obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le' (show 2 ≤ p.val by omega)
  let e : Fin (m + 1) ≃ Seg one p :=
    { toFun := fun i => ⟨⟨i.val + 1, by omega⟩, mem_Ico.2 ⟨Fin.le_def.2 (by simp; omega),
        Fin.lt_def.2 (by have := i.isLt; simp; omega)⟩⟩
      invFun := fun i => ⟨i.1.val - 1, by
        have := Fin.lt_def.1 (mem_Ico.1 i.2).2; have := Fin.le_def.1 (mem_Ico.1 i.2).1; omega⟩
      left_inv := fun i => Fin.ext (by simp)
      right_inv := fun i => Subtype.ext (Fin.ext (by
        have := Fin.le_def.1 (mem_Ico.1 i.2).1; simp; omega)) }
  have he : ∀ i, (e i).1.val = i.val + 1 := fun i => rfl
  set H := hessian (one := one) (p := p) w s x with hH
  -- The Hessian in the order of the segments.
  let E := LinearEquiv.funCongrLeft A A e
  let M : (Fin (m + 1) → A) →ₗ[A] Fin (m + 1) → A := E.conj H
  have hME : ∀ v i, M v i = H (fun j => v (e.symm j)) (e i) := fun v i => rfl
  have hM : ∀ i j, M (Pi.single j 1) i = H (Pi.single (e j) 1) (e i) := fun i j => by
    rw [hME]
    refine congrFun (congrArg H ?_) _
    ext k; simp [Pi.single_apply, Equiv.symm_apply_eq]
  have hdet : LinearMap.det M = LinearMap.det H := LinearMap.det_conj H E
  let v : Seg one p → A := fun j => (y j.1.val).snd * ↑(x j.1)⁻¹
  let r : A := (eps (w.letter p) : A) * ((y p.val).snd * ↑(x (e (Fin.last m)).1)⁻¹)
  have hMv : M (fun j => v (e j)) = Pi.single (Fin.last m) r := by
    ext i
    have hs : M (fun j => v (e j)) i = H v (e i) := by
      rw [hME]; simp only [Equiv.apply_symm_apply]
    rw [hs, hessian_dlog h hv hy hb, he]
    by_cases hi : i = Fin.last m
    · subst hi; rw [Pi.single_eq_same, if_pos (by rw [Fin.val_last]; omega)]
    · rw [Pi.single_eq_of_ne hi, if_neg fun hc => hi (Fin.ext (by rw [Fin.val_last]; omega))]
  have hup : ∀ i j : Fin (m + 1), i.val + 1 < j.val → M (Pi.single j 1) i = 0 := fun i j hij => by
    rw [hM, hessian_upper h (Fin.lt_def.2 (by rw [he, he]; omega)), dif_neg (by rw [he, he]; omega)]
  have hmain := mul_det_hessenberg M hup _ r hMv
  -- The superdiagonal.
  have hprod : omegaOne one p (fun i => (x i)⁻¹) * ∏ i : Fin m, M (Pi.single i.succ 1) i.castSucc =
      (∏ k ∈ Ioo one p, -(eps (w.letter k) : A)) * ↑(x (pr p) / x one) := by
    have e1 : ∏ i : Fin m, (1 - (↑(x (e i.succ).1 / x (pr (e i.succ).1)) : A)) * M (Pi.single i.succ 1) i.castSucc =
        ∏ i : Fin m, -(eps (w.letter (e i.succ).1) : A) * ↑(x (e i.succ).1 / x (pr (e i.succ).1)) := by
      refine prod_congr rfl fun i _ => ?_
      have hpr : pr (e i.succ).1 = (e i.castSucc).1 := Fin.ext (by
        change i.val + 1 + 1 - 1 = i.val + 1; omega)
      have hlt : (e i.castSucc).1 < (e i.succ).1 := Fin.lt_def.2 (by
        change i.val + 1 < i.val + 1 + 1; omega)
      rw [hM, hessian_upper h hlt,
        dif_pos (show (e i.succ).1.val = (e i.castSucc).1.val + 1 from rfl), hpr]
      have hu := hv (.inr (.inr ⟨(e i.succ).1, mem_Ioo.2 ⟨(mem_Ico.1 (e i.castSucc).2).1.trans_lt hlt,
        (mem_Ico.1 (e i.succ).2).2⟩⟩))
      rw [monomial_I x h] at hu
      simp only [hpr] at hu
      rw [← hu]
      have := Units.mul_inv (val w s (.inr (.inr ⟨(e i.succ).1, mem_Ioo.2
        ⟨(mem_Ico.1 (e i.castSucc).2).1.trans_lt hlt, (mem_Ico.1 (e i.succ).2).2⟩⟩) : Corner one p))
      linear_combination (-(eps (w.letter (e i.succ).1) : A) *
        ↑(x (e i.succ).1 / x (e i.castSucc).1)) * this
    have e2 : ∀ F : Fin (n + 1) → A, ∏ i : Fin m, F (e i.succ).1 = ∏ k ∈ Ioo one p, F k := fun F => by
      refine prod_nbij (fun i => (e i.succ).1) (fun i _ => mem_Ioo.2 ⟨Fin.lt_def.2 ?_, Fin.lt_def.2 ?_⟩)
        (fun i _ j _ hij => ?_) (fun k hk => ?_) fun i _ => rfl
      · change one.val < i.val + 1 + 1; omega
      · change i.val + 1 + 1 < p.val; have := i.isLt; omega
      · have := congrArg Fin.val hij
        change i.val + 1 + 1 = j.val + 1 + 1 at this
        exact Fin.ext (by omega)
      · obtain ⟨c, d⟩ := mem_Ioo.1 hk
        have c := Fin.lt_def.1 c; have d := Fin.lt_def.1 d
        exact ⟨⟨k.val - 2, by omega⟩, mem_coe.2 (mem_univ _), Fin.ext (by
          change k.val - 2 + 1 + 1 = k.val; omega)⟩
    rw [prod_mul_distrib, prod_mul_distrib, e2 fun k => 1 - ↑(x k / x (pr k)),
      e2 fun k => -(eps (w.letter k) : A), e2 fun k => ↑(x k / x (pr k))] at e1
    rw [omegaOne, prod_congr rfl fun k _ => by rw [inv_div_inv], e1, ← Units.coe_prod,
      prod_Ioo_div x one p.val p rfl h.one_lt]
  -- The signs.
  have hsign : ∀ b : Bool, ∃ u : ℤˣ, (eps b : A) = ((u : ℤ) : A) := fun b => by
    cases b
    · exact ⟨-1, by simp [eps]⟩
    · exact ⟨1, by simp [eps]⟩
  obtain ⟨u1, hu1⟩ : ∃ u : ℤˣ, (∏ k ∈ Ioo one p, -(eps (w.letter k) : A)) = ((u : ℤ) : A) := by
    refine prod_induction _ (fun a : A => ∃ u : ℤˣ, a = ((u : ℤ) : A)) ?_ ⟨1, by simp⟩ fun k _ => ?_
    · rintro _ _ ⟨a, rfl⟩ ⟨b, rfl⟩; exact ⟨a * b, by push_cast; rfl⟩
    · obtain ⟨u, hu⟩ := hsign (w.letter k); exact ⟨-u, by rw [hu]; push_cast; rfl⟩
  obtain ⟨u2, hu2⟩ := hsign (w.letter p)
  refine ⟨(-1) ^ m * u1 * u2, (Units.isUnit (x one)⁻¹).mul_left_cancel ?_⟩
  have hv0 : v (e 0) = ↑(x one)⁻¹ := by
    have h0 : (e 0).1 = one := Fin.ext (by rw [he, h1]; rfl)
    change (y (e 0).1.val).snd * _ = _
    rw [h0, h1, hy1, one_mul]
  have hlast : (e (Fin.last m)).1 = pr p := Fin.ext (by
    rw [he, Fin.val_last]; simp only [pr]; omega)
  rw [hv0, hdet] at hmain
  rw [hu1] at hprod
  have hxl : (↑(x (pr p))⁻¹ : A) * x (pr p) = 1 := Units.inv_mul _
  rw [div_eq_mul_inv, Units.val_mul] at hprod
  simp only [r, hlast, hu2] at hmain
  push_cast
  linear_combination (omegaOne one p (fun i => (x i)⁻¹)) * hmain +
    ((-1) ^ m * ((u2 : ℤ) : A) * ((y p.val).snd * ↑(x (pr p))⁻¹)) * hprod +
    ((-1) ^ m * ((u2 : ℤ) : A) * (y p.val).snd * ((u1 : ℤ) : A) * ↑(x one)⁻¹) * hxl

end Word

end QOU.Core.OctahedralGluing
