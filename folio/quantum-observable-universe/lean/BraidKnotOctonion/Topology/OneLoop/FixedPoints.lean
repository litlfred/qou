import BraidKnotOctonion.Topology.OneLoop.Holonomy

/-!
# The fixed points of the strands of a 2-bridge knot

Let the segment variables `x` satisfy the recursion `IsRec`, and take the labels `Word.holonomy` of the regions. We
write a point of the projective line as a vector: `pt m = (m, 1)` and `inf = (1, 0)`. The outer regions fix `inf`.

* `lab c i`, `hol c i`, `sig c i`: the region in the inner column `c` below the crossing `i`, the parabolic element of
  the outer strand beside it, and its fixed point;
* `mu i`: the fixed point of the middle strand below the crossing `i`, which is an outer strand above it
  (`Word.fixes_mu`);
* `polar g = g⁻¹ inf`.

The determinant of `pt (mu i)` and `polar (lab c i)` is `- x i` for both columns (`Word.mu_polar`), and the one of
`pt (sig c i)` and `polar (lab c i)` is `- 1` (`Word.sig_polar`). This is the geometric meaning of the segment
variables. A crossing carries `mu i` to the new fixed point (`Word.hol_mu`). Any commutative ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open OneLoopTorsion

namespace Word

variable {n : ℕ} {S : Type*} [CommRing S]

section Points

/-- The point `m` of the affine line. -/
def pt (m : S) : S × S := (m, 1)

/-- The point at infinity. -/
def inf : S × S := (1, 0)

/-- The image of the point at infinity under `g⁻¹`. -/
def polar (g : SL2 S) : S × S := (g.d, -g.c)

theorem act_apply (g : SL2 S) (v : S × S) :
    SL2.act g v = (g.a * v.1 + g.b * v.2, g.c * v.1 + g.d * v.2) := rfl

theorem act_mul (g h : SL2 S) (v : S × S) : SL2.act (g * h) v = SL2.act g (SL2.act h v) := by
  rw [map_mul]; rfl

theorem act_inv {g : SL2 S} {v u : S × S} (h : SL2.act g v = u) : SL2.act g⁻¹ u = v := by
  rw [← h, ← act_mul, inv_mul_cancel, map_one]; rfl

theorem act_inv_inf (g : SL2 S) : SL2.act g⁻¹ inf = polar g := by
  simp [act_apply, inf, polar, SL2.inv_a, SL2.inv_b, SL2.inv_c, SL2.inv_d]

/-- `h⁻¹ g` carries the polar point of `g` to the one of `h`. -/
theorem act_polar (g h : SL2 S) : SL2.act (h⁻¹ * g) (polar g) = polar h := by
  rw [← act_inv_inf, ← act_mul, mul_inv_cancel_right, act_inv_inf]

/-- The fixed point of a parabolic element. -/
noncomputable def fixPt (g : SL2 S) : S := (g.a - 1) * Ring.inverse g.c

/-- `g` fixes the vector `(m, 1)`. -/
def Fixes (g : SL2 S) (m : S) : Prop := SL2.act g (pt m) = pt m

theorem fixes_iff {g : SL2 S} {m : S} : Fixes g m ↔ g.a * m + g.b = m ∧ g.c * m + g.d = 1 := by
  simp [Fixes, act_apply, pt, Prod.ext_iff]

theorem Fixes.inv {g : SL2 S} {m : S} (h : Fixes g m) : Fixes g⁻¹ m := act_inv h

theorem Fixes.eq {g : SL2 S} {m : S} (h : Fixes g m) (hu : IsUnit g.c) : fixPt g = m := by
  obtain ⟨h1, h2⟩ := fixes_iff.1 h
  have hd := g.det_eq
  have e : g.a - 1 = m * g.c := by linear_combination hd - g.a * h2 + g.c * h1
  rw [fixPt, e, mul_assoc, Ring.mul_inverse_cancel _ hu, mul_one]

/-- A fixed vector is a multiple of the fixed point. -/
theorem Fixes.vector {g : SL2 S} {m : S} (h : Fixes g m) (hu : IsUnit g.c) {v : S × S}
    (hv : SL2.act g v = v) : v = v.2 • pt m := by
  obtain ⟨-, h2⟩ := fixes_iff.1 h
  have hv2 : g.c * v.1 + g.d * v.2 = v.2 := congrArg Prod.snd hv
  refine Prod.ext (hu.mul_left_cancel ?_) (by simp [pt])
  change g.c * v.1 = g.c * (v.2 * m)
  linear_combination hv2 - v.2 * h2

theorem fixes_para (t f : S) : Fixes (para t f) f :=
  fixes_iff.2 ⟨by rw [para_a, para_b]; ring, by rw [para_c, para_d]; ring⟩

/-- An outer region, `1` or `B`, fixes the point at infinity. -/
theorem act_out_inf (b : Bool) : SL2.act (out (merB : SL2 S) b) inf = inf := by
  cases b
  · rw [out, if_neg (by decide), map_one]; rfl
  · simp [out, act_apply, inf, merB_a, merB_c]

theorem inv_out_mul_c (b : Bool) (g : SL2 S) : ((out merB b)⁻¹ * g).c = g.c := by
  cases b <;> simp [out, SL2.mul_c, SL2.inv_c, SL2.inv_d, merB_a, merB_c]

theorem inv_out_mul_d (b : Bool) (g : SL2 S) : ((out merB b)⁻¹ * g).d = g.d := by
  cases b <;> simp [out, SL2.mul_d, SL2.inv_c, SL2.inv_d, merB_a, merB_c]

end Points

/-! ## The points of a level -/

/-- The region in the inner column `c` below the crossing `i`. -/
def lab (w : Word n) (x : ℕ → S) (c : Bool) (i : ℕ) : SL2 S :=
  side c (w.lev merB (para (startZ w.lt x) 0) i)

/-- The element of the outer strand beside this region. -/
def hol (w : Word n) (x : ℕ → S) (c : Bool) (i : ℕ) : SL2 S := (out merB c)⁻¹ * w.lab x c i

/-- Its fixed point. -/
noncomputable def sig (w : Word n) (x : ℕ → S) (c : Bool) (i : ℕ) : S := fixPt (w.hol x c i)

/-- The fixed point of the middle strand below the crossing `i`. -/
noncomputable def mu (w : Word n) (x : ℕ → S) (i : ℕ) : S := w.sig x (w.lt i) (i - 1)

variable (w : Word n) {p : ℕ} {x : ℕ → S}

theorem lab_succ_not (x : ℕ → S) (i : ℕ) :
    w.lab x (!w.lt (i + 1)) (i + 1) = w.lab x (!w.lt (i + 1)) i := side_setSide_not _ _ _

theorem lab_succ_self (x : ℕ → S) (i : ℕ) : w.lab x (w.lt (i + 1)) (i + 1) =
    w.lab x (!w.lt (i + 1)) i * (w.lab x (w.lt (i + 1)) i)⁻¹ * out merB (w.lt (i + 1)) :=
  side_setSide_self _ _ _

/-- The middle strand below a crossing is the outer strand above it. -/
theorem lab_inv_mul (x : ℕ → S) (i : ℕ) :
    (w.lab x (w.lt (i + 1)) (i + 1))⁻¹ * w.lab x (!w.lt (i + 1)) (i + 1) =
      w.hol x (w.lt (i + 1)) i := by
  rw [lab_succ_not, lab_succ_self, hol]; group

theorem lab_zero (x : ℕ → S) : w.lab x false 0 = para (startZ w.lt x) 0 ∧
    w.lab x true 0 = para (startZ w.lt x) 0 * merB := ⟨rfl, rfl⟩

theorem hol_c (x : ℕ → S) (c : Bool) (i : ℕ) : (w.hol x c i).c = (w.lab x c i).c :=
  inv_out_mul_c _ _

theorem hol_d (x : ℕ → S) (c : Bool) (i : ℕ) : (w.hol x c i).d = (w.lab x c i).d :=
  inv_out_mul_d _ _

/-- The fixed points at a state. -/
theorem State.points {y : S} {i : ℕ} {A D g k : S}
    (h : State y (w.lev merB (para (startZ w.lt x) 0) i) A D g k) :
    (IsUnit (w.lab x false i).c ∧ Fixes (w.hol x false i) (g + k)) ∧
      IsUnit (w.lab x true i).c ∧ Fixes (w.hol x true i) (g - 1) := by
  have h1 : w.lab x false i = para A (g + k) := h.left
  have h2 : w.lab x true i = (para D g)⁻¹ * merB := h.right
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
  · rw [h1]; exact h.unitA
  · rw [hol, h1, out, if_neg (by decide), inv_one, one_mul]; exact fixes_para _ _
  · rw [h2]
    have : ((para D g)⁻¹ * merB).c = -D := by
      simp only [SL2.mul_c, SL2.inv_c, SL2.inv_d, para_c, para_a, merB_a, merB_c]; ring
    rw [this]; exact h.unitD.neg
  · rw [hol, h2, out, if_pos rfl, fixes_iff]
    simp only [SL2.mul_a, SL2.mul_b, SL2.mul_c, SL2.mul_d, SL2.inv_a, SL2.inv_b, SL2.inv_c, SL2.inv_d,
      para_a, para_b, para_c, para_d, merB_a, merB_b, merB_c, merB_d]
    constructor <;> ring

theorem isUnit_startZ (h : IsRec w.lt p x) : IsUnit (startZ w.lt x) := by
  unfold startZ
  split_ifs
  · have := h.unit_one.neg; rwa [neg_sub] at this
  · exact h.unit_one

theorem points_zero (h : IsRec w.lt p x) (c : Bool) :
    IsUnit (w.lab x c 0).c ∧ Fixes (w.hol x c 0) (if c then -1 else 0) := by
  have hz := w.isUnit_startZ h
  cases c
  · refine ⟨hz, ?_⟩
    rw [hol, (w.lab_zero x).1, out, if_neg (by decide), inv_one, one_mul]; exact fixes_para _ _
  · rw [hol, (w.lab_zero x).2, out, if_pos rfl]
    refine ⟨?_, ?_⟩
    · rw [SL2.mul_c, para_c, para_d, merB_a, merB_c]; simpa using hz
    · rw [fixes_iff]
      simp only [SL2.mul_a, SL2.mul_b, SL2.mul_c, SL2.mul_d, SL2.inv_a, SL2.inv_b, SL2.inv_c, SL2.inv_d,
        para_a, para_b, para_c, para_d, merB_a, merB_b, merB_c, merB_d]
      constructor <;> simp

theorem points (h : IsRec w.lt p x) {i : ℕ} (hi : i ≤ p) (c : Bool) :
    IsUnit (w.lab x c i).c ∧ Fixes (w.hol x c i) (w.sig x c i) := by
  have key : ∃ m, IsUnit (w.lab x c i).c ∧ Fixes (w.hol x c i) m := by
    cases i with
    | zero => exact ⟨_, w.points_zero h c⟩
    | succ i =>
      obtain ⟨A, D, g, k, hs, -⟩ := w.exists_state h i hi
      cases c
      · exact ⟨_, (hs.points w).1⟩
      · exact ⟨_, (hs.points w).2⟩
  obtain ⟨m, h1, h2⟩ := key
  refine ⟨h1, ?_⟩
  rw [sig, h2.eq (by rw [hol_c]; exact h1)]
  exact h2

/-- **The outer strand and its region.** -/
theorem sig_polar (h : IsRec w.lt p x) {i : ℕ} (hi : i ≤ p) (c : Bool) :
    w.sig x c i * (w.lab x c i).c + (w.lab x c i).d = 1 := by
  have := (fixes_iff.1 (w.points h hi c).2).2
  rw [hol_c, hol_d] at this
  linear_combination this

/-- **The middle strand** below a crossing fixes `mu`. -/
theorem fixes_mu (h : IsRec w.lt p x) {i : ℕ} (h1 : 1 ≤ i) (hi : i ≤ p) (c : Bool) :
    Fixes ((w.lab x c i)⁻¹ * w.lab x (!c) i) (w.mu x i) := by
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' h1
  have e : Fixes ((w.lab x (w.lt (i + 1)) (i + 1))⁻¹ * w.lab x (!w.lt (i + 1)) (i + 1))
      (w.mu x (i + 1)) := by
    rw [lab_inv_mul]; exact (w.points h (by omega) _).2
  by_cases hc : c = w.lt (i + 1)
  · rw [hc]; exact e
  · obtain rfl : c = !w.lt (i + 1) := Bool.eq_not.2 hc
    have := e.inv
    rwa [_root_.mul_inv_rev, inv_inv, ← Bool.not_not (w.lt (i + 1)), Bool.not_not (!w.lt (i + 1))] at this

/-- **The segment variable** as a determinant: the middle strand and the regions beside it. -/
theorem mu_polar (h : IsRec w.lt p x) {i : ℕ} (h1 : 1 ≤ i) (hi : i ≤ p) (c : Bool) :
    w.mu x i * (w.lab x c i).c + (w.lab x c i).d = x i := by
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' h1
  -- One of the two regions is the one above the crossing.
  have e : w.mu x (i + 1) * (w.lab x (!w.lt (i + 1)) (i + 1)).c +
      (w.lab x (!w.lt (i + 1)) (i + 1)).d = x (i + 1) := by
    rw [lab_succ_not]
    change w.sig x (w.lt (i + 1)) i * _ + _ = _
    cases i with
    | zero =>
      have hp := w.points_zero h (w.lt (0 + 1))
      rw [sig, hp.2.eq (by rw [hol_c]; exact hp.1)]
      change (if w.lt 1 then -1 else 0) * (w.lab x (!w.lt 1) 0).c + (w.lab x (!w.lt 1) 0).d = x 1
      have hz : startZ w.lt x = if w.lt 1 then 1 - x 1 else x 1 - 1 := rfl
      cases hl : w.lt 1 <;> rw [hl] at hz
      · change 0 * (w.lab x true 0).c + (w.lab x true 0).d = _
        rw [(w.lab_zero x).2, SL2.mul_d, para_c, para_d, merB_b, merB_d, hz]; simp
      · change -1 * (w.lab x false 0).c + (w.lab x false 0).d = _
        rw [(w.lab_zero x).1, para_c, para_d, hz]; simp
    | succ i =>
      obtain ⟨A, D, g, k, hs, he⟩ := w.exists_state h i (by omega)
      have hn := h.next (by omega) hs he
      obtain ⟨⟨u1, f1⟩, u2, f2⟩ := hs.points w
      have l1 : w.lab x false (i + 1) = para A (g + k) := hs.left
      have l2 : w.lab x true (i + 1) = (para D g)⁻¹ * merB := hs.right
      have hk := hs.hk
      rw [sig]
      cases hl : w.lt (i + 1 + 1) <;> rw [show i + 2 = i + 1 + 1 from rfl, hl] at hn
      · have hn' : x (i + 1 + 1) - 1 = -(D * x (i + 1) * k) := hn
        change fixPt (w.hol x false (i + 1)) * (w.lab x true (i + 1)).c + (w.lab x true (i + 1)).d = _
        rw [f1.eq (by rw [hol_c]; exact u1), l2]
        simp only [SL2.mul_c, SL2.mul_d, SL2.inv_c, SL2.inv_d, para_a, para_c, merB_a, merB_b, merB_c,
          merB_d]
        linear_combination D * hk - hn'
      · have hn' : x (i + 1 + 1) - 1 = -(A * x (i + 1) * k) := hn
        change fixPt (w.hol x true (i + 1)) * (w.lab x false (i + 1)).c + (w.lab x false (i + 1)).d = _
        rw [f2.eq (by rw [hol_c]; exact u2), l1, para_c, para_d]
        linear_combination A * hk - hn'
  by_cases hc : c = w.lt (i + 1)
  · -- The other one has the same value, because the middle strand fixes `mu`.
    subst hc
    have hf := w.fixes_mu h h1 hi (w.lt (i + 1))
    have h2 : SL2.act (w.lab x (!w.lt (i + 1)) (i + 1)) (pt (w.mu x (i + 1))) =
        SL2.act (w.lab x (w.lt (i + 1)) (i + 1)) (pt (w.mu x (i + 1))) := by
      conv_rhs => rw [← hf, ← act_mul, mul_inv_cancel_left]
    have h3 := congrArg Prod.snd h2
    simp only [act_apply, pt, mul_one] at h3
    linear_combination e - h3
  · obtain rfl : c = !w.lt (i + 1) := Bool.eq_not.2 hc
    exact e

/-- The difference of the fixed points of the middle and of an outer strand. -/
theorem mu_sub_sig (h : IsRec w.lt p x) {i : ℕ} (h1 : 1 ≤ i) (hi : i ≤ p) (c : Bool) :
    (w.mu x i - w.sig x c i) * (w.lab x c i).c = x i - 1 := by
  linear_combination w.mu_polar h h1 hi c - w.sig_polar h hi c

/-- The element of the new outer strand is conjugate to the one of the middle strand. -/
theorem hol_succ (x : ℕ → S) (i : ℕ) : w.hol x (w.lt (i + 1)) (i + 1) * w.hol x (w.lt (i + 1)) i =
    w.hol x (w.lt (i + 1)) i * ((w.lab x (w.lt (i + 1)) i)⁻¹ * w.lab x (!w.lt (i + 1)) i) := by
  rw [hol, hol, lab_succ_self]; group

/-- **A crossing carries the middle strand to the new outer strand.** -/
theorem hol_mu (h : IsRec w.lt p x) {i : ℕ} (h1 : 1 ≤ i) (hi : i + 1 ≤ p) :
    SL2.act (w.hol x (w.lt (i + 1)) i) (pt (w.mu x i)) =
      x i • pt (w.sig x (w.lt (i + 1)) (i + 1)) := by
  obtain ⟨hu, hf⟩ := w.points h hi (w.lt (i + 1))
  have hv := hf.vector (by rw [hol_c]; exact hu)
    (v := SL2.act (w.hol x (w.lt (i + 1)) i) (pt (w.mu x i))) (by
      rw [← act_mul, hol_succ, act_mul, w.fixes_mu h h1 (by omega)])
  rw [hv]
  congr 1
  simp only [act_apply, pt, hol_c, hol_d]
  linear_combination w.mu_polar h h1 (by omega) (w.lt (i + 1))

/-- Below the crossing `0` the middle strand carries one outer strand to the other. -/
theorem mid_zero (h : IsRec w.lt p x) (c : Bool) :
    SL2.act ((w.lab x (!c) 0)⁻¹ * w.lab x c 0) (pt (w.sig x c 0)) = pt (w.sig x (!c) 0) := by
  obtain ⟨e1, e2⟩ := w.lab_zero x
  have hs : ∀ c, w.sig x c 0 = if c then -1 else 0 := fun c =>
    (w.points_zero h c).2.eq (by rw [hol_c]; exact (w.points_zero h c).1)
  have hB : SL2.act (merB : SL2 S) (pt (-1)) = pt 0 := by simp [act_apply, pt, merB_a, merB_b, merB_c, merB_d]
  rw [hs, hs]
  cases c
  · change SL2.act ((w.lab x true 0)⁻¹ * w.lab x false 0) (pt 0) = pt (-1)
    rw [e1, e2, _root_.mul_inv_rev, inv_mul_cancel_right]; exact act_inv hB
  · change SL2.act ((w.lab x false 0)⁻¹ * w.lab x true 0) (pt (-1)) = pt 0
    rw [e1, e2, inv_mul_cancel_left]; exact hB

/-- The same at the crossing `1`: the middle strand below the crossing `0` is the one at infinity. -/
theorem hol_inf (h : IsRec w.lt p x) (h1 : 1 ≤ p) :
    SL2.act (w.hol x (w.lt 1) 0) inf = (w.lab x (w.lt 1) 0).c • pt (w.sig x (w.lt 1) 1) := by
  obtain ⟨hu, hf⟩ := w.points h h1 (w.lt 1)
  have hv := hf.vector (by rw [hol_c]; exact hu)
    (v := SL2.act (w.hol x (w.lt 1) 0) inf) (by
      rw [← act_mul, hol_succ, act_mul]
      congr 1
      obtain ⟨e1, e2⟩ := w.lab_zero x
      cases w.lt (0 + 1)
      · change SL2.act ((w.lab x false 0)⁻¹ * w.lab x true 0) inf = inf
        rw [e1, e2, inv_mul_cancel_left]; exact act_out_inf true
      · change SL2.act ((w.lab x true 0)⁻¹ * w.lab x false 0) inf = inf
        rw [e1, e2, _root_.mul_inv_rev, inv_mul_cancel_right]; exact act_inv (act_out_inf true))
  rw [hv]
  congr 1
  simp [act_apply, inf, hol_c]

/-- **The last equation**: the two outer strands have the same fixed point. -/
theorem sig_last (h : IsRec w.lt p x) (h1 : 1 ≤ p) (h0 : x p = 0) (c : Bool) :
    w.sig x c p = w.sig x false p := by
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' h1
  obtain ⟨A, D, g, k, hs, -⟩ := w.exists_state h i le_rfl
  obtain ⟨⟨u1, f1⟩, u2, f2⟩ := hs.points w
  have hk := hs.hk
  cases c
  · rfl
  · rw [sig, sig, f1.eq (by rw [hol_c]; exact u1), f2.eq (by rw [hol_c]; exact u2)]
    linear_combination hk - k * h0

end Word

end QOU.Core.OctahedralGluing
