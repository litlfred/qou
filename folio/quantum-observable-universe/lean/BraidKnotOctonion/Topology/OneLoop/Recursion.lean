import BraidKnotOctonion.Topology.OneLoop.ArcHessian
import BraidKnotOctonion.Topology.OneLoop.Holonomy

/-!
# The critical point equations are the recursion of the segment variables

The equation of the segment `i` of the Yokota potential involves the segments `i - 1`, `i`, `i + 1` only, and gives
`x (i + 1)` from the other two (`Word.crit_iff`). With the convention `x p = 0` this holds for the last segment as well.
So a solution of the equations satisfies `Word.IsRec` (`Word.isRec_segVal`), and gives a representation of the knot
group.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.CrushedGluing Diagram Finset OneLoopTorsion

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

/-! ## Products over the corners -/

/-- **A product over the corners** that only sees the segment `l` has at most four factors. -/
theorem prod_corner {M : Type*} [CommMonoid M] (h : w.Mixed one p) (F : Corner one p → M) (l : Seg one p)
    (hF : ∀ c, expo c l = 0 → F c = 1) :
    ∏ c, F c = F (.inl ⟨su l.1, by
      have h1 := h.one_val; have h2 := h.p_val; obtain ⟨a, b⟩ := mem_Ico.1 l.2
      rw [Fin.le_def] at a; rw [Fin.lt_def] at b
      exact mem_Ioc.2 ⟨Fin.lt_def.2 (by simp only [su]; omega), Fin.le_def.2 (by simp only [su]; omega)⟩⟩) *
      F (.inr (.inl l)) * (if hl : l.1 ∈ Ioo one p then F (.inr (.inr ⟨l.1, hl⟩)) else 1) *
      (if hl : su l.1 ∈ Ioo one p then F (.inr (.inr ⟨su l.1, hl⟩)) else 1) := by
  obtain ⟨l, hl⟩ := l
  obtain ⟨a, b⟩ := mem_Ico.1 hl
  have h1 := h.one_val
  have h2 := h.p_val
  have a' := Fin.le_def.1 a
  have b' := Fin.lt_def.1 b
  have hsu : (su l).val = l.val + 1 := by simp only [su]; omega
  have hpr : ∀ i : Fin (n + 1), one < i → l = pr i → su l = i := fun i hi e => by
    have := Fin.lt_def.1 hi
    have e' := congrArg Fin.val e
    simp only [pr] at e'
    exact Fin.ext (by omega)
  have hne : l ≠ su l := fun e => by have := congrArg Fin.val e; omega
  rw [Fintype.prod_sum_type, Fintype.prod_sum_type]
  have eN : ∏ c : {i // i ∈ Ioc one p}, F (.inl c) = F (.inl ⟨su l, by
      exact mem_Ioc.2 ⟨Fin.lt_def.2 (by omega), Fin.le_def.2 (by omega)⟩⟩) := by
    refine Fintype.prod_eq_single _ fun c hc => hF _ ?_
    simp only [expo]
    exact if_neg fun e => hc (Subtype.ext (hpr c.1 (mem_Ioc.1 c.2).1 e).symm)
  have eS : ∏ c : {i // i ∈ Ico one p}, F (.inr (.inl c)) = F (.inr (.inl ⟨l, hl⟩)) := by
    refine Fintype.prod_eq_single _ fun c hc => hF _ ?_
    simp only [expo]
    exact if_neg fun e => hc (Subtype.ext e.symm)
  have eI : ∏ c : {i // i ∈ Ioo one p}, F (.inr (.inr c)) =
      (if hl : l ∈ Ioo one p then F (.inr (.inr ⟨l, hl⟩)) else 1) *
        (if hl : su l ∈ Ioo one p then F (.inr (.inr ⟨su l, hl⟩)) else 1) := by
    let G : Fin (n + 1) → M := fun i => if hi : i ∈ Ioo one p then F (.inr (.inr ⟨i, hi⟩)) else 1
    have e1 : ∏ c : {i // i ∈ Ioo one p}, F (.inr (.inr c)) = ∏ c : {i // i ∈ Ioo one p}, G c.1 :=
      prod_congr rfl fun c _ => by simp only [G]; rw [dif_pos c.2]
    have e2 : ∏ i ∈ Ioo one p, G i = ∏ i, G i :=
      prod_subset (subset_univ _) fun i _ hi => dif_neg hi
    rw [e1, prod_coe_sort (Ioo one p) G, e2,
      ← prod_subset (subset_univ {l, su l}) fun i _ hi => ?_, prod_pair hne]
    simp only [mem_insert, mem_singleton, not_or] at hi
    simp only [G]
    split_ifs with hi'
    · refine hF _ ?_
      simp only [expo]
      rw [if_neg (Ne.symm hi.1), if_neg fun e => hi.2 (hpr i (mem_Ioo.1 hi').1 e).symm, sub_zero]
    · rfl
  rw [eN, eS, eI]
  simp only [mul_assoc]

/-! ## The monomials -/

section Ring

variable {S : Type*} [CommRing S] (x : Fin (n + 1) → Sˣ)

theorem monomial_ite {r : Fin (n + 1)} (hr : r ∈ Ico one p) (k : ℤ) :
    ∏ l : Seg one p, x l.1 ^ (if l.1 = r then k else 0) = x r ^ k := by
  rw [prod_eq_single (⟨r, hr⟩ : Seg one p)]
  · rw [if_pos rfl]
  · intro l _ hl; rw [if_neg fun e => hl (Subtype.ext e), zpow_zero]
  · intro hc; exact absurd (mem_univ _) hc

theorem pr_mem (h : w.Mixed one p) {i : Fin (n + 1)} (a : one < i) (b : i ≤ p) : pr i ∈ Ico one p := by
  have h1 := h.one_val
  have a := Fin.lt_def.1 a; have b := Fin.le_def.1 b
  refine mem_Ico.2 ⟨Fin.le_def.2 ?_, Fin.lt_def.2 ?_⟩ <;> simp only [pr] <;> omega

theorem monomial_N (h : w.Mixed one p) (i : {i // i ∈ Ioc one p}) :
    monomial (fun l : Seg one p => x l.1) (expo (.inl i)) = ↑(x (pr i.1))⁻¹ := by
  simp only [monomial, expo]
  rw [monomial_ite x (pr_mem h (mem_Ioc.1 i.2).1 (mem_Ioc.1 i.2).2), zpow_neg_one]

theorem monomial_S (i : Seg one p) :
    monomial (fun l : Seg one p => x l.1) (expo (.inr (.inl i))) = x i.1 := by
  simp only [monomial, expo]
  rw [monomial_ite x i.2, zpow_one]

theorem monomial_I (h : w.Mixed one p) (i : {i // i ∈ Ioo one p}) :
    monomial (fun l : Seg one p => x l.1) (expo (.inr (.inr i))) = ↑(x i.1 / x (pr i.1)) := by
  obtain ⟨a, b⟩ := mem_Ioo.1 i.2
  simp only [monomial, expo, zpow_sub, prod_mul_distrib, prod_inv_distrib]
  rw [monomial_ite x (mem_Ico.2 ⟨a.le, b⟩), monomial_ite x (pr_mem h a b.le), zpow_one, zpow_one,
    div_eq_mul_inv]

/-! ## One equation -/

/-- **One critical point equation**: with the units `m = 1 - x⁻¹`, `s = 1 - x`, `a = 1 - q`, `b = 1 - t x⁻¹`,
it gives the next value `t`. -/
theorem crit_iff (c c' : Bool) {x m s a b : Sˣ} {q t : S} (hm : (m : S) = 1 - ↑x⁻¹)
    (hs : (s : S) = 1 - x) (ha : (a : S) = 1 - q) (hb : (b : S) = 1 - t * ↑x⁻¹) :
    m ^ (-eps c') * s ^ eps c * a ^ (-eps c) * b ^ eps c' = 1 ↔
      if c' = c then t = x + 1 - q else (t - x) * (1 - q) = (x - 1) ^ 2 := by
  have hx : (x : S) * ↑x⁻¹ = 1 := Units.mul_inv x
  have same : s * b = m * a ↔ t = x + 1 - q := by
    rw [Units.ext_iff, Units.val_mul, Units.val_mul, hs, hb, ha]
    constructor
    · intro e
      refine sub_eq_zero.1 (m.isUnit.mul_left_cancel (b := t - (x + 1 - q)) (c := 0) ?_)
      rw [hm] at e ⊢; linear_combination e + (1 - t) * hx
    · rintro rfl; rw [hm]; linear_combination ((x : S) - q) * hx
  have diff : m * s = a * b ↔ (t - x) * (1 - q) = (x - 1) ^ 2 := by
    rw [Units.ext_iff, Units.val_mul, Units.val_mul, hs, hb, ha, hm]
    constructor
    · intro e; linear_combination (x : S) * e + (-(x : S) + q * t - t + 1) * hx
    · intro e
      refine x.isUnit.mul_left_cancel ?_
      linear_combination e + ((x : S) - q * t + t - 1) * hx
  cases c <;> cases c' <;> simp only [eps, if_true, if_false, Bool.false_eq_true, neg_neg, zpow_neg,
    zpow_one, reduceCtorEq]
  · rw [← same, ← div_eq_one (a := s * b), ← inv_eq_one (a := s * b / _)]
    refine Eq.congr ?_ rfl
    rw [div_eq_mul_inv]; simp only [mul_inv, inv_inv]; ac_rfl
  · rw [← diff, eq_comm (a := m * s), ← div_eq_one (a := a * b)]
    refine Eq.congr ?_ rfl
    rw [div_eq_mul_inv]; simp only [mul_inv]; ac_rfl
  · rw [← diff, ← div_eq_one (a := m * s)]
    refine Eq.congr ?_ rfl
    rw [div_eq_mul_inv]; simp only [mul_inv]; ac_rfl
  · rw [← same, ← div_eq_one (a := s * b)]
    refine Eq.congr ?_ rfl
    rw [div_eq_mul_inv]; simp only [mul_inv]; ac_rfl

/-- The quotient of a segment variable by the one above it, `0` at the first segment. -/
def upQuot (one : Fin (n + 1)) (x : Fin (n + 1) → Sˣ) (l : Fin (n + 1)) : S :=
  if one < l then ↑(x l / x (pr l)) else 0

/-- **The equation of a segment**, for units `V c` with the values `1 - m` at the corners, and a next value `t`. At
the last segment the corner to the next one is missing; its factor `b` is added. -/
theorem crit_row (h : w.Mixed one p) {V : Corner one p → Sˣ}
    (hV : ∀ c, (V c : S) = 1 - monomial (fun l : Seg one p => x l.1) (expo c)) (l : Seg one p) {t : S}
    {b : Sˣ} (hb : (b : S) = 1 - t * ↑(x l.1)⁻¹) (hbI : ∀ hl, b = V (.inr (.inr ⟨su l.1, hl⟩))) :
    (∏ c, V c ^ (-(sgn w c * expo c l))) *
      (if su l.1 ∈ Ioo one p then 1 else b ^ eps (w.letter (su l.1))) = 1 ↔
      if w.letter (su l.1) = w.letter l.1 then t = x l.1 + 1 - upQuot one x l.1
      else (t - x l.1) * (1 - upQuot one x l.1) = ((x l.1 : S) - 1) ^ 2 := by
  have h1 := h.one_val
  have h2 := h.p_val
  obtain ⟨a', b'⟩ := mem_Ico.1 l.2
  have a := Fin.le_def.1 a'
  have b'' := Fin.lt_def.1 b'
  have hsu : (su l.1).val = l.1.val + 1 := by simp only [su]; omega
  have hpr : pr (su l.1) = l.1 := Fin.ext (by simp only [pr]; omega)
  have hne : l.1 ≠ su l.1 := fun e => by have := congrArg Fin.val e; omega
  let a₀ : Sˣ := if hl : l.1 ∈ Ioo one p then V (.inr (.inr ⟨l.1, hl⟩)) else 1
  have ha₀ : (a₀ : S) = 1 - upQuot one x l.1 := by
    simp only [a₀, upQuot]
    by_cases hl : one < l.1
    · rw [dif_pos (mem_Ioo.2 ⟨hl, b'⟩), if_pos hl, hV, monomial_I x h]
    · rw [dif_neg fun hc => hl (mem_Ioo.1 hc).1, if_neg hl, sub_zero, Units.val_one]
  have hN := hV (.inl ⟨su l.1, mem_Ioc.2 ⟨Fin.lt_def.2 (by omega), Fin.le_def.2 (by omega)⟩⟩)
  have hS := hV (.inr (.inl l))
  rw [monomial_N x h] at hN
  rw [monomial_S x] at hS
  simp only [hpr] at hN
  rw [← crit_iff (w.letter l.1) (w.letter (su l.1)) hN hS ha₀ hb]
  refine Eq.congr ?_ rfl
  rw [prod_corner h _ l fun c hc => by rw [hc, mul_zero, neg_zero, zpow_zero]]
  have e1 : (V (.inl ⟨su l.1, mem_Ioc.2 ⟨Fin.lt_def.2 (by omega), Fin.le_def.2 (by omega)⟩⟩)) ^
      (-(sgn w (.inl ⟨su l.1, mem_Ioc.2 ⟨Fin.lt_def.2 (by omega), Fin.le_def.2 (by omega)⟩⟩ :
        Corner one p) * expo (.inl ⟨su l.1, mem_Ioc.2 ⟨Fin.lt_def.2 (by omega),
          Fin.le_def.2 (by omega)⟩⟩) l)) =
      (V (.inl ⟨su l.1, mem_Ioc.2 ⟨Fin.lt_def.2 (by omega), Fin.le_def.2 (by omega)⟩⟩)) ^
        (-eps (w.letter (su l.1))) := by
    simp only [sgn, expo, hpr, if_true]; congr 1; ring
  have e2 : V (.inr (.inl l)) ^ (-(sgn w (.inr (.inl l) : Corner one p) * expo (.inr (.inl l)) l)) =
      V (.inr (.inl l)) ^ eps (w.letter l.1) := by
    simp only [sgn, expo, if_true]; congr 1; ring
  have e3 : (if hl : l.1 ∈ Ioo one p then V (.inr (.inr ⟨l.1, hl⟩)) ^
      (-(sgn w (.inr (.inr ⟨l.1, hl⟩) : Corner one p) * expo (.inr (.inr ⟨l.1, hl⟩)) l)) else 1) =
      a₀ ^ (-eps (w.letter l.1)) := by
    simp only [a₀]
    split_ifs with hl
    · have hp : l.1 ≠ pr l.1 := fun e => by
        have := congrArg Fin.val e; simp only [pr] at this; omega
      simp only [sgn, expo, if_true, if_neg hp]; congr 1; ring
    · rw [one_zpow]
  have e4 : (if hl : su l.1 ∈ Ioo one p then V (.inr (.inr ⟨su l.1, hl⟩)) ^
      (-(sgn w (.inr (.inr ⟨su l.1, hl⟩) : Corner one p) * expo (.inr (.inr ⟨su l.1, hl⟩)) l)) else 1) *
      (if su l.1 ∈ Ioo one p then 1 else b ^ eps (w.letter (su l.1))) = b ^ eps (w.letter (su l.1)) := by
    split_ifs with hl
    · rw [mul_one, ← hbI hl]
      simp only [sgn, expo, hpr, if_true, if_neg hne]; congr 1; ring
    · rw [one_mul]
  rw [mul_assoc, e4, e1, e2, e3]

/-! ## The recursion -/

/-- **The segment variables as a sequence**, with the value `0` from `p` on. -/
def segVal (p : Fin (n + 1)) (x : Fin (n + 1) → Sˣ) (i : ℕ) : S :=
  if h : i < p.val then ↑(x ⟨i, h.trans p.isLt⟩) else 0

theorem segVal_of_lt {i : Fin (n + 1)} (h : i < p) : segVal p x i.val = x i :=
  dif_pos (Fin.lt_def.1 h)

theorem segVal_p : segVal p x p.val = 0 := dif_neg (lt_irrefl _)

/-- **The critical point equations give the recursion**, with the last equation as `x p = 0`. -/
theorem isRec_segVal (h : w.Mixed one p) {V : Corner one p → Sˣ}
    (hV : ∀ c, (V c : S) = 1 - monomial (fun l : Seg one p => x l.1) (expo c))
    (hE : ∀ l : Seg one p, ∏ c, V c ^ (-(sgn w c * expo c l)) = 1) :
    IsRec w.lt p.val (segVal p x) := by
  have h1 := h.one_val
  have h2 := h.p_val
  have h3 := Fin.lt_def.1 h.one_lt
  -- The equation of each segment.
  have key : ∀ i, 1 ≤ i → (hi : i < p.val) →
      if w.lt (i + 1) = w.lt i then
        segVal p x (i + 1) = segVal p x i + 1 - upQuot one x ⟨i, hi.trans p.isLt⟩
      else (segVal p x (i + 1) - segVal p x i) * (1 - upQuot one x ⟨i, hi.trans p.isLt⟩) =
        (segVal p x i - 1) ^ 2 := fun i hi1 hi => by
    set l : Fin (n + 1) := ⟨i, hi.trans p.isLt⟩ with hl
    have hlm : l ∈ Ico one p := mem_Ico.2 ⟨Fin.le_def.2 (by simp [hl]; omega), Fin.lt_def.2 hi⟩
    have hsu : (su l).val = i + 1 := by simp only [su, hl]; omega
    have hpr : pr (su l) = l := Fin.ext (by change (su l).val - 1 = i; omega)
    have e1 : w.lt i = w.letter l := w.lt_val l
    have e2 : w.lt (i + 1) = w.letter (su l) := by rw [← hsu]; exact w.lt_val _
    have e3 : segVal p x i = x l := dif_pos hi
    rw [e1, e2, e3]
    by_cases hs : su l ∈ Ioo one p
    · have e4 : segVal p x (i + 1) = x (su l) := by
        rw [← hsu]; exact segVal_of_lt x (mem_Ioo.1 hs).2
      have := crit_row x h hV ⟨l, hlm⟩ (t := x (su l)) (b := V (.inr (.inr ⟨su l, hs⟩)))
        (by rw [hV, monomial_I x h]; simp only [hpr]; rw [div_eq_mul_inv, Units.val_mul])
        fun _ => rfl
      rw [if_pos hs, mul_one] at this
      rw [e4]; exact this.1 (hE _)
    · have e4 : segVal p x (i + 1) = 0 := dif_neg fun hc => hs (mem_Ioo.2
        ⟨Fin.lt_def.2 (by omega), Fin.lt_def.2 (by omega)⟩)
      have := crit_row x h hV ⟨l, hlm⟩ (t := 0) (b := 1) (by simp) fun hl => absurd hl hs
      rw [if_neg hs, one_zpow, mul_one] at this
      rw [e4]; exact this.1 (hE _)
  have q1 : ∀ hi, upQuot one x ⟨1, hi⟩ = 0 := fun hi =>
    if_neg fun hc => by have hc : one.val < 1 := Fin.lt_def.1 hc; omega
  have q2 : ∀ i (hi : i + 2 < n + 1) (hi' : i + 1 < p.val), upQuot one x ⟨i + 2, hi⟩ * segVal p x (i + 1) =
      ↑(x ⟨i + 2, hi⟩) := fun i hi hi' => by
    have e : pr (⟨i + 2, hi⟩ : Fin (n + 1)) = ⟨i + 1, by omega⟩ := Fin.ext (by simp [pr])
    rw [upQuot, if_pos (Fin.lt_def.2 (by simp; omega)), e, segVal, dif_pos hi', ← Units.val_mul,
      div_mul_cancel]
  refine ⟨?_, fun i a b => ?_, fun a e => ?_, fun a e => ?_, fun i a b e => ?_, fun i a b e => ?_⟩
  · have hm : one ∈ Ico one p := mem_Ico.2 ⟨le_rfl, h.one_lt⟩
    have hS := hV (.inr (.inl ⟨one, hm⟩))
    rw [monomial_S x] at hS
    have e : segVal p x 1 = x one := by rw [← h1]; exact segVal_of_lt x h.one_lt
    rw [e, ← neg_sub, ← hS]
    exact (V _).isUnit.neg
  · rw [segVal, dif_pos b]; exact (x _).isUnit
  · have := key 1 le_rfl a
    rw [if_pos e, q1, sub_zero] at this; exact this
  · have := key 1 le_rfl a
    rw [if_neg e, q1, sub_zero, mul_one] at this; linear_combination this
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' a
    have := key (j + 2) (by omega) b
    rw [if_pos e] at this
    have hq := q2 j (by omega) (by omega)
    have e3 : segVal p x (j + 2) = x ⟨j + 2, by omega⟩ := dif_pos b
    change (segVal p x (j + 3) - segVal p x (j + 2) - 1) * segVal p x (j + 1) = -segVal p x (j + 2)
    linear_combination (segVal p x (j + 1)) * this - hq + e3
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' a
    have := key (j + 2) (by omega) b
    rw [if_neg e] at this
    have hq := q2 j (by omega) (by omega)
    have e3 : segVal p x (j + 2) = x ⟨j + 2, by omega⟩ := dif_pos b
    change (segVal p x (j + 3) - segVal p x (j + 2)) * (segVal p x (j + 1) - segVal p x (j + 2)) =
      segVal p x (j + 1) * (segVal p x (j + 2) - 1) ^ 2
    linear_combination (segVal p x (j + 1)) * this +
      (segVal p x (j + 3) - segVal p x (j + 2)) * (hq - e3)

end Ring

end Word

end QOU.Core.OctahedralGluing
