import QOU.Core.TwoBridgeGluingEquations
import Mathlib.Algebra.Group.Basic

/-!
# QOU.Core.TwoBridgeSegmentVariables — solving the C, R and meridian equations

For the collapsed triangulation of a mixed 2-bridge word, the equations of the C- and R-edges and
the completeness equation of a meridian involve only the parameters `z x` at the axis and its
opposite edge. We solve them in any commutative group (`Word.exists_segments`): there is one free
variable `x i` for each segment of the middle column, between the crossings `i` and `i + 1`, and

* `z (N i) = x (i - 1) ^ ε`, `z (S i) = x i ^ (-ε)`, `z (I i) = (x i / x (i - 1)) ^ ε`,

with `ε = ±1` given by the letter of the crossing `i`. This is the variable reduction of
Garoufalidis–Yoon (arXiv 2411.03801, §4.3); the `x i` are the variables of the Yokota potential.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram Finset

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)} {M : Type*} [CommGroup M]

/-- `g` or `g⁻¹`, according to a letter. -/
def pw (b : Bool) (g : M) : M := if b then g else g⁻¹

theorem pw_mul (b : Bool) (g h : M) : pw b (g * h) = pw b g * pw b h := by
  cases b
  · exact mul_inv g h
  · rfl

theorem pw_inv (b : Bool) (g : M) : pw b g⁻¹ = (pw b g)⁻¹ := by cases b <;> rfl

theorem pw_not (b : Bool) (g : M) : pw (!b) g = (pw b g)⁻¹ := by
  cases b
  · exact (inv_inv g).symm
  · rfl

theorem pw_pw (b : Bool) (g : M) : pw b (pw b g) = g := by
  cases b
  · exact inv_inv g
  · rfl

/-- A telescoping product along the crossings between `g` and `i`. -/
theorem prod_Ioo_div (F : Fin (n + 1) → M) (g : Fin (n + 1)) : ∀ (m : ℕ) (i : Fin (n + 1)),
    i.val = m → g < i → ∏ k ∈ Ioo g i, F k / F (pr k) = F (pr i) / F g := by
  intro m
  induction m with
  | zero => intro i hi hg; have := Fin.lt_def.1 hg; omega
  | succ m ih =>
    intro i hi hg
    have hg' := Fin.lt_def.1 hg
    have hpi : (pr i).val + 1 = i.val := by change i.val - 1 + 1 = _; omega
    rcases eq_or_ne g (pr i) with e | e
    · have : Ioo g i = ∅ := by
        ext k
        simp only [mem_Ioo, notMem_empty, iff_false, not_and, not_lt]
        intro h
        have h1 := Fin.lt_def.1 h
        rw [e] at h1
        exact Fin.le_def.2 (by omega)
      rw [this, prod_empty, ← e, div_self']
    · have hlt : g < pr i := Fin.lt_def.2 (by
        have : g.val ≠ (pr i).val := fun h => e (Fin.ext h)
        omega)
      have : Ioo g i = insert (pr i) (Ioo g (pr i)) := by
        ext k
        simp only [mem_Ioo, mem_insert, Fin.lt_def, Fin.ext_iff]
        have := Fin.lt_def.1 hlt
        omega
      rw [this, prod_insert (by simp), ih (pr i) (by omega) hlt, div_mul_div_cancel]

/-- The crossings that see the region below `i` at their inner corners. -/
theorem inner_region {i j : Fin (n + 1)} (h0 : 0 < i) (hi : one ≤ i) (hij : w.Next i j)
    (hj : j ≤ p) : (Ioo one p).filter (fun k => w.before (!w.letter k) k = i) = Ioo i j := by
  ext k
  simp only [mem_filter, mem_Ioo]
  constructor
  · rintro ⟨-, e⟩
    rcases w.before_cases (!w.letter k) k with ⟨h1, -⟩ | ⟨-, h2, h3, h4⟩
    · exact absurd (h1.symm.trans e) h0.ne
    · rw [e] at h2 h3 h4
      refine ⟨h2, not_le.1 fun hc => ?_⟩
      rcases hc.eq_or_lt with rfl | hc
      · have := hij.2.1.trans h3
        revert this; cases w.letter j <;> decide
      · exact h4 j hij.1 hc (hij.2.1.trans h3)
  · rintro ⟨a, b⟩
    have hk : w.letter i = !w.letter k := by
      have : w.letter k ≠ w.letter i := fun e => absurd (hij.2.2 k a e) (not_le.2 b)
      revert this; cases w.letter k <;> cases w.letter i <;> simp
    exact ⟨⟨hi.trans_lt a, b.trans_le hj⟩, w.before_eq h0 a hk fun m c d e =>
      absurd (hij.2.2 m c (e.trans hk.symm)) (not_le.2 (d.trans b))⟩

/-- The crossing `t` is the first one after `1` with another letter. -/
def First (w : Word n) (one t : Fin (n + 1)) : Prop :=
  one < t ∧ w.letter t ≠ w.letter one ∧ ∀ m, one < m → w.letter m ≠ w.letter one → t ≤ m

/-- The crossings that see the inner region beside the crossing `1` at their inner corners. -/
theorem inner_region_zero (h : w.Mixed one p) {t : Fin (n + 1)} (ht : w.First one t) (hp : t ≤ p) :
    (Ioo one p).filter (fun k => w.before (!w.letter k) k = 0) = Ioo one t := by
  ext k
  simp only [mem_filter, mem_Ioo]
  constructor
  · rintro ⟨⟨a, -⟩, e⟩
    refine ⟨a, not_le.1 fun hc => ?_⟩
    rcases w.before_cases (!w.letter k) k with ⟨-, h2⟩ | ⟨h1, -⟩
    · have h3 := h2 one h.zero_lt_one a
      rcases hc.eq_or_lt with rfl | hc
      · have := ht.2.1
        revert this h3; cases w.letter t <;> cases w.letter one <;> decide
      · have h4 := h2 t (h.zero_lt_one.trans ht.1) hc
        have := ht.2.1
        revert this h3 h4; cases w.letter k <;> cases w.letter t <;> cases w.letter one <;> decide
    · exact absurd e h1.ne'
  · rintro ⟨a, b⟩
    refine ⟨⟨a, b.trans_le hp⟩, w.before_eq_zero fun m c d => ?_⟩
    have hs : ∀ m, one ≤ m → m < t → w.letter m = w.letter one := fun m c d => by
      rcases c.eq_or_lt with rfl | c
      · rfl
      · by_contra e; exact absurd (ht.2.2 m c e) (not_le.2 d)
    have hm : one ≤ m := Fin.le_def.2 (by
      have := Fin.lt_def.1 c; rw [Fin.val_zero] at this; rw [h.one_val]; exact this)
    rw [hs m hm (d.trans b), hs k a.le b]
    cases w.letter one <;> decide

/-- **The C-, R- and meridian equations** for the parameters `z` at the axis and its opposite edge.
The first two are `edgeProd = 1` at the C- and R-edges (`Word.edgeProd_C`, `Word.edgeProd_R`). The
last one is the completeness equation of a meridian, written along the inner region beside
the crossing `1`. -/
structure Reduced (w : Word n) (one p : Fin (n + 1)) (z : Fin (n + 1) × Fin 4 → M) : Prop where
  c_eq : ∀ i, one < i → i < p → z (w.N i) * (z (w.S i) * z (w.I i)) = 1
  r_eq : ∀ i j, one ≤ i → w.Next i j → j ≤ p →
    z (w.N j) * (z (w.S i) * ∏ k ∈ Ioo i j, z (w.I k)) = 1
  meridian : ∀ t, w.First one t → t ≤ p → z (w.N t) * ∏ k ∈ Ioo one t, z (w.I k) = z (w.S one)

/-- The parameters `z` are given by the segment variables `x`. -/
structure Param (w : Word n) (one p : Fin (n + 1)) (z : Fin (n + 1) × Fin 4 → M)
    (x : Fin (n + 1) → M) : Prop where
  north : ∀ i, one < i → i ≤ p → z (w.N i) = pw (w.letter i) (x (pr i))
  south : ∀ i, one ≤ i → i < p → z (w.S i) = pw (w.letter i) (x i)⁻¹
  inner : ∀ i, one < i → i < p → z (w.I i) = pw (w.letter i) (x i / x (pr i))

/-- Along crossings of one letter, the inner parameters telescope. -/
theorem prod_inner {z : Fin (n + 1) × Fin 4 → M} {x : Fin (n + 1) → M} {b : Bool}
    {i j : Fin (n + 1)} (hij : i < j)
    (hz : ∀ k ∈ Ioo i j, z (w.I k) = pw b (x k / x (pr k))) :
    ∏ k ∈ Ioo i j, z (w.I k) = pw b (x (pr j) / x i) := by
  rw [prod_congr rfl hz]
  have key : ∀ s : Finset (Fin (n + 1)), ∏ k ∈ s, pw b (x k / x (pr k)) =
      pw b (∏ k ∈ s, x k / x (pr k)) := fun s => by
    induction s using Finset.cons_induction with
    | empty => cases b <;> simp [pw]
    | cons a s ha ih => rw [prod_cons, prod_cons, ih, pw_mul]
  rw [key, prod_Ioo_div x i _ j rfl hij]

theorem letter_between {i j : Fin (n + 1)} (hij : w.Next i j) {k : Fin (n + 1)}
    (hk : k ∈ Ioo i j) : w.letter k = !w.letter j := by
  have hk := mem_Ioo.1 hk
  have : w.letter k ≠ w.letter i := fun e => absurd (hij.2.2 k hk.1 e) (not_le.2 hk.2)
  rw [hij.2.1]
  revert this; cases w.letter k <;> cases w.letter i <;> simp

theorem letter_first {t : Fin (n + 1)} (ht : w.First one t) {k : Fin (n + 1)}
    (hk : k ∈ Ioo one t) : w.letter k = w.letter one := by
  have hk := mem_Ioo.1 hk
  by_contra e
  exact absurd (ht.2.2 k hk.1 e) (not_le.2 hk.2)

/-- **Segment variables solve the equations.** -/
theorem Param.reduced {z : Fin (n + 1) × Fin 4 → M} {x : Fin (n + 1) → M}
    (hz : w.Param one p z x) : w.Reduced one p z where
  c_eq i h1 h2 := by
    rw [hz.north i h1 h2.le, hz.south i h1.le h2, hz.inner i h1 h2, ← pw_mul, ← pw_mul,
      show x (pr i) * ((x i)⁻¹ * (x i / x (pr i))) = 1 by
        rw [div_eq_mul_inv, inv_mul_cancel_left, mul_inv_cancel]]
    cases w.letter i <;> simp [pw]
  r_eq i j h1 hij h2 := by
    rw [prod_inner (b := !w.letter j) hij.1 fun k hk => by
        rw [hz.inner k (h1.trans_lt (mem_Ioo.1 hk).1) ((mem_Ioo.1 hk).2.trans_le h2),
          letter_between hij hk],
      hz.north j (h1.trans_lt hij.1) h2, hz.south i h1 (hij.1.trans_le h2), hij.2.1, pw_not,
      ← pw_inv, ← pw_mul, ← pw_mul,
      show x (pr j) * ((x i)⁻¹ * (x (pr j) / x i)⁻¹) = 1 by
        rw [inv_div, div_eq_mul_inv, inv_mul_cancel_left, mul_inv_cancel]]
    cases w.letter i <;> simp [pw]
  meridian t ht h2 := by
    have hl : w.letter t = !w.letter one := Bool.eq_not.2 ht.2.1
    rw [prod_inner (b := w.letter one) ht.1 fun k hk => by
        rw [hz.inner k (mem_Ioo.1 hk).1 ((mem_Ioo.1 hk).2.trans_le h2), letter_first ht hk],
      hz.north t ht.1 h2, hz.south one le_rfl (ht.1.trans_le h2), hl, pw_not, ← pw_inv, ← pw_mul,
      div_eq_mul_inv, inv_mul_cancel_left]

/-- **Every solution comes from segment variables.** -/
theorem Reduced.exists_segments {z : Fin (n + 1) × Fin 4 → M} (h : w.Mixed one p)
    (hz : w.Reduced one p z) : ∃ x, w.Param one p z x := by
  let x : Fin (n + 1) → M := fun i => (pw (w.letter i) (z (w.S i)))⁻¹
  have hS : ∀ i, z (w.S i) = pw (w.letter i) (x i)⁻¹ := fun i => by
    simp only [x, inv_inv, pw_pw]
  have hI : ∀ i, one < i → i < p → z (w.N i) = pw (w.letter i) (x (pr i)) →
      z (w.I i) = pw (w.letter i) (x i / x (pr i)) := fun i h1 h2 hN => by
    have := hz.c_eq i h1 h2
    rw [hN, hS i, ← mul_assoc, ← pw_mul] at this
    rw [eq_inv_of_mul_eq_one_right this, ← pw_inv]
    congr 1
    rw [_root_.mul_inv_rev, inv_inv, div_eq_mul_inv]
  have hN : ∀ (m : ℕ) (i : Fin (n + 1)), i.val ≤ m → one < i → i ≤ p →
      z (w.N i) = pw (w.letter i) (x (pr i)) := by
    intro m
    induction m with
    | zero => intro i hi h1; have := Fin.lt_def.1 h1; omega
    | succ m ih =>
      intro i hi h1 h2
      have hin : ∀ k, one < k → k < i → z (w.I k) = pw (w.letter k) (x k / x (pr k)) :=
        fun k a b => hI k a (b.trans_le h2)
          (ih k (by have := Fin.lt_def.1 b; omega) a (b.le.trans h2))
      rcases w.before_cases (w.letter i) i with ⟨h3, -⟩ | ⟨h3, h4, h5, h6⟩
      · obtain ⟨a, b⟩ := edges_first_outer' h h1 h3
        have ht : w.First one i := ⟨h1, a, b⟩
        have e := hz.meridian i ht h2
        rw [prod_inner (b := w.letter one) h1 fun k hk => by
          rw [hin k (mem_Ioo.1 hk).1 (mem_Ioo.1 hk).2, letter_first ht hk], hS one] at e
        rw [eq_div_of_mul_eq' e, Bool.eq_not.2 a, pw_not, div_eq_mul_inv, ← pw_inv, ← pw_mul,
          ← pw_inv]
        congr 1
        rw [inv_div, div_eq_mul_inv, inv_mul_cancel_left]
      · have hij : w.Next (w.before (w.letter i) i) i := ⟨h4, h5.symm, fun m a b => by
          by_contra hc; exact h6 m a (not_le.1 hc) (b.trans h5)⟩
        have hoi : one ≤ w.before (w.letter i) i := Fin.le_def.2 (by
          have := Fin.lt_def.1 h3; rw [Fin.val_zero] at this; rw [h.one_val]; exact this)
        have e := hz.r_eq _ i hoi hij h2
        rw [prod_inner (b := !w.letter i) h4 fun k hk => by
          rw [hin k (hoi.trans_lt (mem_Ioo.1 hk).1) (mem_Ioo.1 hk).2, letter_between hij hk],
          hS _, h5, pw_not, ← pw_inv, ← pw_mul] at e
        rw [eq_inv_of_mul_eq_one_left e, ← pw_inv]
        congr 1
        rw [mul_inv, inv_inv, inv_inv, mul_div_cancel]
  exact ⟨x, fun i a b => hN _ i le_rfl a b, fun i _ _ => hS i,
    fun i a b => hI i a b (hN _ i le_rfl a b.le)⟩

/-- **The variable reduction** (Garoufalidis–Yoon, §4.3). -/
theorem reduced_iff {z : Fin (n + 1) × Fin 4 → M} (h : w.Mixed one p) :
    w.Reduced one p z ↔ ∃ x, w.Param one p z x :=
  ⟨Reduced.exists_segments h, fun ⟨_, hz⟩ => hz.reduced⟩

end Word

end QOU.Core.OctahedralGluing
