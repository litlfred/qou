import MathlibExt.TileIntegral.DegreeConverse
import MathlibExt.TileIntegral.SphereCount

/-!
# All solutions of the equations of a diagram of degree `k`

Here the arcs of a diagram are known one by one: `Plane` is a diagram with the permutation `next` from each strand that leaves a crossing to the strand that enters
the next one, connected, and with two more regions than crossings.

* `inside_solved`: the shifts inside a crossing give the equations of `Inside.Solved`, so the values at each crossing come from a cell.
* `peak_iff_arcs`: what remains of an equation is a sum over the arcs.
* `exists_shift`: every change of the regions that keeps the colours belongs to a shift.
* `Plane.face_closed`: units on the arcs whose product round each region is one are quotients of units at the crossings.
* `all_solutions`: **a good point solves all equations that keep the colours if and only if it comes from cells that agree along the arcs.**
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.TileIntegral.Degree

variable {κ χ : Type*}

/-- The regions on the left and right of a strand that enters a crossing. `true` is the first strand. -/
def inn (c : χ → Crossing κ) (p : χ × Bool) : κ × κ := if p.2 then ((c p.1).lft, (c p.1).bot) else ((c p.1).bot, (c p.1).rgt)

/-- The regions on the left and right of a strand that leaves a crossing. -/
def outt (c : χ → Crossing κ) (p : χ × Bool) : κ × κ := if p.2 then ((c p.1).top, (c p.1).rgt) else ((c p.1).lft, (c p.1).top)

/-- **A connected diagram with its arcs, and with two more regions than crossings.** -/
structure Plane [Fintype χ] [Fintype κ] (c : χ → Crossing κ) where
  /-- The strand that enters a crossing at the end of an arc. -/
  next : Equiv.Perm (χ × Bool)
  side : ∀ p, outt c p = inn c (next p)
  linked : ∀ f : χ → ZMod 2, (∀ p, f p.1 = f (next p).1) → ∀ x x', f x = f x'
  onto : ∀ u, ∃ x, u = (c x).lft ∨ u = (c x).bot ∨ u = (c x).rgt ∨ u = (c x).top
  count : Fintype.card κ = Fintype.card χ + 2

section Values

variable {R : Type*} [CommRing R] {k : ℕ}

/-- The units of a region with the charges `w`. -/
def units (w : ℕ → Additive Rˣ) (a : ℕ) : Rˣ := ∏ i ∈ range a, (w i).toMul

theorem chg_units (w : ℕ → Additive Rˣ) (a : ℕ) : Cell.chg (units w) a = w a := by
  rw [Cell.chg, units, units, prod_range_succ, mul_div_cancel_left]; rfl

theorem chg_flip (c : Crossing κ) (w : ℕ → Additive Rˣ) {a : ℕ} (h : a < k) :
    Cell.chg (fun a => units w (flip k c a)) a = (c.s : ℤ) • w (lab k c a) := by
  rcases Int.units_eq_one_or c.s with hs | hs
  · rw [← chg_units w]; simp [Cell.chg, flip, lab, hs]
  · have h1 : k - a = k - 1 - a + 1 := by omega
    have h2 : k - (a + 1) = k - 1 - a := by omega
    have h3 : ¬ ((-1 : ℤˣ) = 1) := by decide
    rw [← chg_units w]
    simp only [Cell.chg, flip, lab, hs, h3, ite_false, h1, h2, ofMul_div, Units.val_neg, Units.val_one, neg_zsmul, one_zsmul]; abel

theorem units_ends {w : ℕ → Additive Rˣ} (h : ∑ a ∈ range k, w a = 0) (c : Crossing κ) :
    units w (flip k c 0) = 1 ∧ units w (flip k c k) = 1 := by
  have h1 : units w k = 1 := Additive.ofMul.injective (by rw [units, ofMul_prod]; exact h)
  have h0 : units w 0 = 1 := by simp [units]
  rw [flip, flip]; split_ifs <;> simp [h0, h1]

theorem jj_smul {A : Type*} [AddCommGroup A] (s : ℤ) (x : ℕ → A) (N : ℕ → ℕ → A) (i j : ℕ) :
    jj k (fun a => s • x a) (fun a b => s • N a b) i j = s • jj k x N i j := by
  simp only [jj, zsmul_sub, zsmul_add, smul_sum]

theorem rr_smul {A : Type*} [AddCommGroup A] (s : ℤ) (x : ℕ → A) (N : ℕ → ℕ → A) (i j : ℕ) :
    rr k (fun a => s • x a) (fun a b => s • N a b) i j = s • rr k x N i j := by
  simp only [rr, zsmul_sub, smul_sum]

theorem jj_cong {A : Type*} [AddCommGroup A] {x x' : ℕ → A} (N : ℕ → ℕ → A) (i : ℕ) {j : ℕ} (h : x j = x' j) : jj k x N i j = jj k x' N i j := by
  rw [jj, jj, h]

theorem unit_sign {u : Rˣ} (s : ℤˣ) (h : IsUnit (1 - (u : R))) : IsUnit (1 - ((u ^ (s : ℤ) : Rˣ) : R)) := by
  rcases Int.units_eq_one_or s with hs | hs
  · simpa [hs] using h
  · rw [hs, show ((1 : R) - ((u ^ ((-1 : ℤˣ) : ℤ) : Rˣ) : R)) = -(((u⁻¹ : Rˣ) : R)) * (1 - u) by simp [mul_sub]; ring]
    exact (Units.isUnit _).neg.mul h

variable {c : χ → Crossing κ}

/-- **The conditions on a point**: all tiles are good, the charges of each region add up to zero, and no state of the two strands beside the region on the right
of a crossing has the value one. -/
structure Proper (z : States k c (Additive Rˣ)) : Prop where
  good : GoodPoint z
  sum : ∀ u, ∑ a ∈ range k, z.1.1 u a = 0
  arcs : ∀ x, ∀ a < k, IsUnit (1 - ((z.1.1 (c x).top a - z.1.1 (c x).rgt a).toMul : R)) ∧
    IsUnit (1 - ((z.1.1 (c x).bot a - z.1.1 (c x).rgt a).toMul : R))

variable {z : States k c (Additive Rˣ)}

theorem lab_lt (c : Crossing κ) {a : ℕ} (h : a < k) : lab k c a < k := by rw [lab]; split_ifs <;> omega

theorem lab_lab (c : Crossing κ) {a : ℕ} (h : a < k) : lab k c (lab k c a) = a := by simp only [lab]; split_ifs <;> omega

theorem sum_lab' {A : Type*} [AddCommMonoid A] (c : Crossing κ) (f : ℕ → A) : ∑ a ∈ range k, f (lab k c a) = ∑ a ∈ range k, f a :=
  sum_nbij' (lab k c) (lab k c) (fun _ h => mem_range.2 (lab_lt c (mem_range.1 h))) (fun _ h => mem_range.2 (lab_lt c (mem_range.1 h)))
    (fun _ h => lab_lab c (mem_range.1 h)) (fun _ h => lab_lab c (mem_range.1 h)) fun _ _ => rfl

theorem chg_arc (c : Crossing κ) (w : κ → ℕ → Additive Rˣ) (u v : κ) {a : ℕ} (h : a < k) :
    Cell.chg (fun a => units (w u) (flip k c a)) a - Cell.chg (fun a => units (w v) (flip k c a)) a = (c.s : ℤ) • arc k c w u v a := by
  rw [chg_flip _ _ h, chg_flip _ _ h, arc, zsmul_sub]

variable (z) in
/-- The quanta at a crossing, with the sign. -/
def quant (x : χ) (i j : ℕ) : Additive Rˣ := ((c x).s : ℤ) • z.1.2 x i j

variable (z) in
theorem jj_z (x : χ) (i : ℕ) {j : ℕ} (h : j < k) :
    jj k (fun a => Cell.chg (fun a => units (z.1.1 (c x).lft) (flip k (c x) a)) a - Cell.chg (fun a => units (z.1.1 (c x).bot) (flip k (c x) a)) a)
      (quant z x) i j = ((c x).s : ℤ) • jj k (arc k (c x) z.1.1 (c x).lft (c x).bot) (z.1.2 x) i j :=
  (jj_cong _ i (chg_arc (c x) _ _ _ h)).trans (jj_smul _ _ _ i j)

variable (z) in
theorem rr_z (x : χ) {i : ℕ} (j : ℕ) (h : i < k) :
    rr k (fun a => Cell.chg (fun a => units (z.1.1 (c x).bot) (flip k (c x) a)) a - Cell.chg (fun a => units (z.1.1 (c x).rgt) (flip k (c x) a)) a)
      (quant z x) i j = ((c x).s : ℤ) • rr k (arc k (c x) z.1.1 (c x).bot (c x).rgt) (z.1.2 x) i j := by
  rw [← rr_smul, rr, rr, chg_arc (c x) _ _ _ h]; rfl

/-- The values of a point at one crossing. -/
def Proper.inside (h : Proper z) (x : χ) : Inside R k where
  l a := units (z.1.1 (c x).lft) (flip k (c x) a)
  b a := units (z.1.1 (c x).bot) (flip k (c x) a)
  r a := units (z.1.1 (c x).rgt) (flip k (c x) a)
  t a := units (z.1.1 (c x).top) (flip k (c x) a)
  N := quant z x
  ends u hu := by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hu
    rcases hu with rfl | rfl | rfl | rfl <;> exact units_ends (h.sum _) _
  out a ha := by
    rw [← jj_zero, jj_z z x 0 ha, jj_zero, (z.2 x a ha).1, chg_arc _ _ _ _ ha]
  uJ i j hij hj := by
    rw [jj_z z x i hj]
    rcases hij.lt_or_eq with hlt | rfl
    · exact h.good.j (x, ⟨(⟨i, hlt.trans hj⟩, ⟨j, hj⟩), hlt⟩)
    rcases i with _ | i
    · rw [jj_zero, (z.2 x 0 hj).1]
      exact unit_sign _ (h.arcs x _ (lab_lt _ hj)).1
    · rw [jj_step k _ _ i.lt_succ_self, zsmul_add, toMul_add, Units.val_mul]
      exact h.good.jn (x, ⟨(⟨i, by omega⟩, ⟨i + 1, hj⟩), i.lt_succ_self⟩)
  uQ i j hij hj := by
    rw [rr_z z x j (by omega)]
    rcases hj.lt_or_eq with hlt | rfl
    · exact h.good.r (x, ⟨(⟨i, hij.trans hlt⟩, ⟨j, hlt⟩), hij⟩)
    obtain ⟨j, rfl⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
    rcases (Nat.le_of_lt_succ hij).lt_or_eq with hlt | rfl
    · rw [rr_step _ _ _ j.lt_succ_self, zsmul_add, toMul_add, Units.val_mul]
      exact h.good.rn (x, ⟨(⟨i, by omega⟩, ⟨j, by omega⟩), hlt⟩)
    · rw [rr_end]
      exact unit_sign _ (h.arcs x _ (lab_lt _ i.lt_succ_self)).2
  uN i j hij hj := h.good.n (x, ⟨(⟨i, hij.trans hj⟩, ⟨j, hj⟩), hij⟩)

/-- **The points of `DegreeSolution` are proper**, if the units of each region are one at both ends. -/
theorem Solution.proper (S : Solution k c R) (h0 : ∀ u, S.D u 0 = 1 ∧ S.D u k = 1) : Proper S.states where
  good := S.good
  sum u := by
    have := sum_range_sub (fun a => (Additive.ofMul (S.D u a) : Additive Rˣ)) k
    rw [(h0 u).1, (h0 u).2, sub_self] at this; exact this
  arcs x a ha := by
    have key : ∀ (d d' : ℕ → Rˣ) (u v : κ) (w : Rˣ), (∀ a, d a = S.D u (flip k (c x) a)) → (∀ a, d' a = S.D v (flip k (c x) a)) →
        (w : R) = d' (lab k (c x) a + 1) * d (lab k (c x) a) - d' (lab k (c x) a) * d (lab k (c x) a + 1) →
        IsUnit (1 - ((S.w u a - S.w v a).toMul : R)) := fun d d' u v w hd hd' hw => by
      have h1 := S.chg_sub x (lab_lt (c x) ha) d d' u v hd hd'
      have h2 : S.w u a - S.w v a = ((c x).s : ℤ) • (Cell.chg d (lab k (c x) a) - Cell.chg d' (lab k (c x) a)) := by
        rw [h1, Solution.smul_smul', arc, lab_lab _ ha]
      rw [h2, toMul_zsmul]
      refine unit_sign _ ?_
      have h3 : (Cell.chg d (lab k (c x) a) - Cell.chg d' (lab k (c x) a)).toMul =
          d' (lab k (c x) a) * d (lab k (c x) a + 1) / (d' (lab k (c x) a + 1) * d (lab k (c x) a)) := Additive.ofMul.injective (by
        simp only [Cell.chg, ofMul_toMul, ofMul_div, ofMul_mul]; abel)
      generalize hA : d' (lab k (c x) a) * d (lab k (c x) a + 1) = A at h3
      generalize hB : d' (lab k (c x) a + 1) * d (lab k (c x) a) = B at h3
      have h4 : (w : R) = B - A := by rw [hw, ← hA, ← hB, Units.val_mul, Units.val_mul]
      rw [h3, show (1 : R) - ((A / B : Rˣ) : R) = ((w * B⁻¹ : Rˣ) : R) by
        rw [div_eq_mul_inv, Units.val_mul, Units.val_mul, h4, sub_mul, Units.mul_inv]]
      exact Units.isUnit _
    have hl := lab_lt (c x) ha
    refine ⟨key _ _ _ _ _ (S.t x) (S.r x) ((S.cell x).hW 0 (lab k (c x) a) (Nat.zero_le _) hl |>.trans ?_),
      key _ _ _ _ _ (S.b x) (S.r x) ((S.cell x).hZ (lab k (c x) a) k hl le_rfl |>.trans ?_)⟩
    · rw [(S.cell x).Yt _ hl.le, (S.cell x).Yt _ hl]
    · rw [(S.cell x).Yb _ hl.le, (S.cell x).Yb _ hl]

end Values

/-! ## The shifts inside a crossing -/

section Peak

variable {R : Type*} [CommRing R] {k : ℕ} {c : χ → Crossing κ} {z : States k c (Additive Rˣ)}

/-- The equation of a shift, from the values at the crossings. -/
theorem peak_sum [Fintype χ] (h : Proper z) (m : States k c ℤ) : DegreePeak h.good m ↔
    ∑ x, ∑ j ∈ range k, ∑ i ∈ range j, (h.inside x).term i j (jj k (arc k (c x) m.1.1 (c x).lft (c x).bot) (m.1.2 x) i j)
      (rr k (arc k (c x) m.1.1 (c x).bot (c x).rgt) (m.1.2 x) i j) (m.1.2 x i j) = 0 := by
  rw [degree_peak_iff, ← div_eq_one, ← prod_div_distrib, Fintype.prod_prod_type, ← Additive.ofMul.injective.eq_iff, ofMul_prod, ofMul_one]
  refine iff_of_eq (congrArg (· = 0) (sum_congr rfl fun x _ => ?_))
  rw [← sum_passes k fun i j => (h.inside x).term i j (jj k (arc k (c x) m.1.1 (c x).lft (c x).bot) (m.1.2 x) i j)
      (rr k (arc k (c x) m.1.1 (c x).bot (c x).rgt) (m.1.2 x) i j) (m.1.2 x i j), ofMul_prod]
  refine sum_congr rfl fun ij _ => ?_
  have hij : (ij.1.1 : ℕ) < ij.1.2 := ij.2
  have hj : (ij.1.2 : ℕ) < k := ij.1.2.2
  have e1 : (h.good.pass (x, ij)).j = ((h.inside x).J ij.1.1 ij.1.2).toMul := (congrArg Additive.toMul (jj_z z x ij.1.1 hj)).symm
  have e2 : (h.good.pass (x, ij)).r = ((h.inside x).Q ij.1.1 ij.1.2).toMul := (congrArg Additive.toMul (rr_z z x ij.1.2 (hij.trans hj))).symm
  have e3 : (h.good.pass (x, ij)).n = ((h.inside x).N ij.1.1 ij.1.2).toMul := rfl
  have f1 : (h.inside x).uj ij.1.1 ij.1.2 = (h.good.pass (x, ij)).j' := toU_eq (by rw [Pass.hj, e1])
  have f2 : (h.inside x).uq ij.1.1 ij.1.2 = (h.good.pass (x, ij)).r' := toU_eq (by rw [Pass.hr, e2])
  have f3 : (h.inside x).un ij.1.1 ij.1.2 = (h.good.pass (x, ij)).n' := toU_eq (by rw [Pass.hn, e3])
  have f4 : (h.inside x).uj (ij.1.1 + 1) ij.1.2 = (h.good.pass (x, ij)).jn' :=
    toU_eq (by rw [Pass.hjn, e1, e3, Inside.J_step _ hij, Inside.val_add])
  have f5 : (h.inside x).uq ij.1.1 (ij.1.2 + 1) = (h.good.pass (x, ij)).rn' :=
    toU_eq (by rw [Pass.hrn, e2, e3, Inside.Q_step _ hj, Inside.val_add])
  rw [Inside.term, f1, f2, f3, f4, f5, e1, e2]; rfl

/-- One at `i` and minus one at `i + 1`. -/
def dd (i a : ℕ) : ℤ := (if a = i then 1 else 0) - (if a = i + 1 then 1 else 0)

theorem sum_dd {A : Type*} [AddCommGroup A] (s : Finset ℕ) (i : ℕ) (F : ℕ → A) :
    ∑ a ∈ s, dd i a • F a = (if i ∈ s then F i else 0) - (if i + 1 ∈ s then F (i + 1) else 0) := by
  simp [dd, sub_smul, sum_sub_distrib, ite_smul]

theorem sum_dd' (s : Finset ℕ) (i : ℕ) : ∑ a ∈ s, dd i a = (if i ∈ s then 1 else 0) - (if i + 1 ∈ s then 1 else 0) := by
  simpa using sum_dd s i fun _ => (1 : ℤ)

/-- **A shift inside one crossing**: it changes the quanta on a square and no region. -/
def innerShift [DecidableEq χ] (c : χ → Crossing κ) {i j : ℕ} (hij : i < j) (hj : j + 1 < k) (x₀ : χ) : States k c ℤ :=
  ⟨(0, fun x => if x = x₀ then fun a b => dd i a * dd j b else 0), fun x a ha => by
    have h0 : ∀ u v, arc k (c x) (0 : κ → ℕ → ℤ) u v = 0 := fun u v => by ext; simp [arc]
    simp only [h0]
    by_cases hx : x = x₀
    · simp only [hx, ite_true, outX, outY, ← mul_sum, ← sum_mul, Pi.zero_apply, dd]
      constructor <;> split_ifs <;> (try simp) <;> (try split_ifs) <;> omega
    · simp [hx, outX, outY]⟩

/-- **The shifts inside a crossing give the equations inside the crossing.** -/
theorem inside_solved [Fintype χ] [DecidableEq χ] (h : Proper z) (hp : ∀ m, KeepsColours m → DegreePeak h.good m) (x : χ) : (h.inside x).Solved := by
  intro i j hij hj
  have h1 := (peak_sum h _).1 (hp (innerShift c hij hj x) fun u => by simp [innerShift])
  have h0 : ∀ y u v, arc k (c y) (innerShift c hij hj x).1.1 u v = 0 := fun y u v => by ext; simp [arc, innerShift]
  rw [Fintype.sum_eq_single x fun y hy => by
    refine sum_eq_zero fun b _ => sum_eq_zero fun a _ => ?_
    have h2 : (innerShift c hij hj x).1.2 y = 0 := by simp [innerShift, hy]
    simp [h0, h2, jj, rr, Inside.term]] at h1
  rw [(h.inside x).total, h0, h0] at h1
  have hM : (innerShift c hij hj x).1.2 x = fun a b => dd i a * dd j b := by simp [innerShift]
  have o : ∀ a ∈ range k, outX k (0 : ℕ → ℤ) ((innerShift c hij hj x).1.2 x) a = 0 := fun a ha => by
    have := ((innerShift c hij hj x).2 x a (mem_range.1 ha)).1
    rwa [h0, h0] at this
  have d : ∀ a ∈ range k, jj k (0 : ℕ → ℤ) ((innerShift c hij hj x).1.2 x) a a = (if a = i + 1 ∧ a = j then 1 else 0) ∧
      rr k (0 : ℕ → ℤ) ((innerShift c hij hj x).1.2 x) a (a + 1) = -(if a = i + 1 ∧ a = j then 1 else 0) := fun a _ => by
    simp only [hM, jj, rr, Ico_self, sum_empty, ← mul_sum, Pi.zero_apply, dd]
    constructor <;> split_ifs <;> (try simp) <;> (try split_ifs) <;> omega
  rw [sum_congr rfl fun a ha => by rw [o a ha, (d a ha).1, (d a ha).2]] at h1
  have s2 : ∑ b ∈ range k, ∑ a ∈ range b, (innerShift c hij hj x).1.2 x a b • (h.inside x).L a b =
      ((h.inside x).L i j - if i + 1 < j then (h.inside x).L (i + 1) j else 0) - ((h.inside x).L i (j + 1) - (h.inside x).L (i + 1) (j + 1)) := by
    have : ∀ b, ∑ a ∈ range b, (innerShift c hij hj x).1.2 x a b • (h.inside x).L a b =
        dd j b • ((if i < b then (h.inside x).L i b else 0) - if i + 1 < b then (h.inside x).L (i + 1) b else 0) := fun b => by
      have e := sum_dd (range b) i fun a => (h.inside x).L a b
      simp only [mem_range] at e
      rw [← e, ← sum_zsmul]
      exact sum_congr rfl fun a _ => by rw [hM]; rw [← mul_smul, mul_comm]
    rw [sum_congr rfl fun b _ => this b, sum_dd]
    simp [hij, hj, show j < k by omega, show i < j + 1 by omega]
  rw [s2] at h1
  by_cases hd : j = i + 1
  · subst hd
    rw [sum_eq_single (i + 1) (fun b _ hb => by simp [hb]) fun hb => absurd (mem_range.2 (by omega)) hb] at h1
    have e : (h.inside x).L (i + 1) (i + 1) = _ := ite_eq_left rfl
    simp only [and_self, ite_true, lt_irrefl, ite_false] at h1
    rw [e, ← sub_eq_zero, ← h1]; simp; abel
  · rw [sum_eq_zero fun b _ => by simp [show ¬ (b = i + 1 ∧ b = j) by omega]] at h1
    rw [ite_eq_left (show i + 1 < j by omega)] at h1
    rw [← sub_eq_zero, ← h1]; abel

end Peak

/-! ## What remains: a sum over the arcs -/

section Arcs

variable {R : Type*} [CommRing R] {k : ℕ} {c : χ → Crossing κ} {z : States k c (Additive Rˣ)}

/-- The units of the strand that enters a crossing. -/
def Cell.enters (e : Cell R k) (s : Bool) : ℕ → Rˣ := if s then e.lb else e.br

/-- The units of the strand that leaves a crossing. -/
def Cell.leaves (e : Cell R k) (s : Bool) : ℕ → Rˣ := if s then e.tr else e.lt

/-- **A cell has the values of the point** `z` at the crossing `x`. -/
structure Fits (z : States k c (Additive Rˣ)) (x : χ) (e : Cell R k) : Prop where
  l : e.l = fun a => units (z.1.1 (c x).lft) (flip k (c x) a)
  b : e.b = fun a => units (z.1.1 (c x).bot) (flip k (c x) a)
  r : e.r = fun a => units (z.1.1 (c x).rgt) (flip k (c x) a)
  t : e.t = fun a => units (z.1.1 (c x).top) (flip k (c x) a)
  N : ∀ i j, i < j → j < k → e.N i j = ((c x).s : ℤ) • z.1.2 x i j

theorem sum_arc (c : Crossing κ) (w : κ → ℕ → ℤ) (u v : κ) (g : ℕ → Additive Rˣ) :
    ∑ a ∈ range k, arc k c w u v a • g a = ∑ a ∈ range k, (w u a - w v a) • g (lab k c a) := by
  rw [← sum_lab' c fun a => (w u a - w v a) • g (lab k c a)]
  exact sum_congr rfl fun a ha => by rw [lab_lab c (mem_range.1 ha), arc]

/-- **The equation of a shift as a sum over the strands that leave and enter the crossings.** -/
theorem peak_iff_arcs [Fintype χ] (h : Proper z) {e : χ → Cell R k} (he : ∀ x, Fits z x (e x)) (m : States k c ℤ) : DegreePeak h.good m ↔
    ∑ p : χ × Bool, ∑ a ∈ range k, (m.1.1 (outt c p).1 a - m.1.1 (outt c p).2 a) • Additive.ofMul ((e p.1).leaves p.2 (lab k (c p.1) a)) =
      ∑ p : χ × Bool, ∑ a ∈ range k, (m.1.1 (inn c p).1 a - m.1.1 (inn c p).2 a) • Additive.ofMul ((e p.1).enters p.2 (lab k (c p.1) a)) := by
  rw [peak_sum h, ← sub_eq_zero (b := ∑ p : χ × Bool, _), ← sum_sub_distrib, Fintype.sum_prod_type]
  refine iff_of_eq (congrArg (· = 0) (sum_congr rfl fun x _ => ?_))
  have h1 := (e x).total (arc k (c x) m.1.1 (c x).lft (c x).bot) (arc k (c x) m.1.1 (c x).bot (c x).rgt) (m.1.2 x)
  rw [sum_congr rfl fun j hj => sum_congr rfl fun i hi => (h.inside x).term_eq (e x) (he x).l (he x).b (he x).r (he x).N
    (mem_range.1 hi) (mem_range.1 hj) _ _ _] at h1
  rw [h1, Fintype.sum_bool]
  simp only [outt, inn, Cell.enters, Cell.leaves, ite_true, Bool.false_eq_true, ite_false]
  have sa := fun u v (g : ℕ → Rˣ) => sum_arc (k := k) (c x) m.1.1 u v fun a => .ofMul (g a)
  rw [← sa, ← sa, ← sa, ← sa, ← sum_sub_distrib, ← sum_sub_distrib, ← sum_add_distrib]
  refine sum_congr rfl fun a ha => ?_
  obtain ⟨o1, o2⟩ := m.2 x a (mem_range.1 ha)
  rw [o1, o2]; abel

/-- **Every change of the regions that keeps the colours belongs to a shift.** -/
theorem exists_shift (c : χ → Crossing κ) (w : κ → ℕ → ℤ) (hw : ∀ u, ∑ a ∈ range k, w u a = 0) : ∃ m : States k c ℤ, m.1.1 = w := by
  let H : χ → ℕ → ℤ := fun x a => ∑ i ∈ range a, (arc k (c x) w (c x).top (c x).rgt i - arc k (c x) w (c x).lft (c x).bot i)
  have s0 : ∀ x u v, ∑ a ∈ range k, arc k (c x) w u v a = 0 := fun x u v =>
    (sum_lab' (k := k) (c x) fun a => w u a - w v a).trans (by rw [sum_sub_distrib, hw, hw, sub_self])
  refine ⟨⟨(w, fun x a b => if b = a + 1 then H x b else 0), fun x a ha => ?_⟩, rfl⟩
  have h1 : ∑ l ∈ Ico (a + 1) k, (if l = a + 1 then H x l else 0) = H x (a + 1) := by
    rw [sum_ite_eq']; split_ifs with h
    · rfl
    · have : a + 1 = k := by rw [mem_Ico] at h; omega
      rw [this]; simp only [H, sum_sub_distrib, s0, sub_self]
  have h2 : ∑ i ∈ range a, (if a = i + 1 then H x a else 0) = H x a := by
    rcases a with _ | a
    · simp [H]
    · simp [sum_ite_eq]
  have h3 : H x (a + 1) = H x a + _ := sum_range_succ _ _
  simp only [outX, outY, h1, h2, h3]
  simp only [arc]; constructor <;> abel

end Arcs

/-! ## Units on the arcs -/

namespace Plane

variable [Fintype χ] [Fintype κ] [DecidableEq χ] [DecidableEq κ] {c : χ → Crossing κ} (P : Plane c)

/-- The graph of the crossings, the arcs and the regions. -/
def graph : SphereGraph χ (χ × Bool) κ where
  a p := p.1
  b p := (P.next p).1
  s p := (outt c p).1
  t p := (outt c p).2
  connV := P.linked
  connF f h := by
    have h' : ∀ p, f (inn c p).1 = f (inn c p).2 := fun p => by
      have := h (P.next.symm p)
      rwa [P.side, Equiv.apply_symm_apply] at this
    have at' : ∀ x, f (c x).lft = f (c x).top ∧ f (c x).bot = f (c x).top ∧ f (c x).rgt = f (c x).top := fun x => by
      have h1 := h (x, true); have h2 := h (x, false); have h3 := h' (x, true)
      simp only [outt, inn, ite_true, Bool.false_eq_true, ite_false] at h1 h2 h3
      exact ⟨h2, h3.symm.trans h2, h1.symm⟩
    have all := P.linked (fun x => f (c x).top) fun p => by
      have h1 : f (outt c p).1 = f (c p.1).top := by obtain ⟨x, s⟩ := p; cases s <;> simp [outt, at' x]
      have h2 : f (inn c (P.next p)).1 = f (c (P.next p).1).top := by
        generalize P.next p = q; obtain ⟨x, s⟩ := q; cases s <;> simp [inn, at' x]
      rw [← h1, ← h2, P.side]
    have reg : ∀ u, ∃ x, f u = f (c x).top := fun u => by
      obtain ⟨x, h | h | h | h⟩ := P.onto u <;> exact ⟨x, by simp [h, at' x]⟩
    intro u v
    obtain ⟨x, hx⟩ := reg u
    obtain ⟨y, hy⟩ := reg v
    rw [hx, hy]; exact all x y
  inc u r := by
    have h1 : ∀ w : χ × Bool → ZMod 2, ∑ p : χ × Bool, (if p.1 = u then 1 else 0) * w p = w (u, true) + w (u, false) := fun w => by
      rw [Fintype.sum_prod_type]; simp [Finset.sum_ite_eq']
    have h2 : ∑ p : χ × Bool, (if (P.next p).1 = u then 1 else 0) * ((if (outt c p).1 = r then 1 else 0) + (if (outt c p).2 = r then 1 else 0)) =
        ∑ q : χ × Bool, (if q.1 = u then 1 else 0) * ((if (inn c q).1 = r then 1 else 0) + (if (inn c q).2 = r then 1 else 0) : ZMod 2) :=
      Fintype.sum_equiv P.next _ _ fun p => by rw [P.side]
    simp only [add_mul, sum_add_distrib]
    refine (congrArg₂ (· + ·) (h1 _) (h2.trans (h1 _))).trans ?_
    simp only [outt, inn, ite_true, Bool.false_eq_true, ite_false]
    generalize (if (c u).top = r then (1 : ZMod 2) else 0) = a; generalize (if (c u).lft = r then (1 : ZMod 2) else 0) = b
    generalize (if (c u).bot = r then (1 : ZMod 2) else 0) = d; generalize (if (c u).rgt = r then (1 : ZMod 2) else 0) = e
    revert a b d e; decide
  euler := by rw [P.count, Fintype.card_prod, Fintype.card_bool]; omega

/-- One for the region on the left, minus one for the region on the right. -/
def sgn (e : κ × κ) (u : κ) : ℤ := (if e.1 = u then 1 else 0) - (if e.2 = u then 1 else 0)

variable {A : Type*} [AddCommGroup A]

omit [DecidableEq χ] in
/-- A quotient of elements at the crossings has the sum zero round each region. -/
theorem sum_quotient (τ : χ → A) (u : κ) : ∑ p : χ × Bool, sgn (outt c p) u • (τ (P.next p).1 - τ p.1) = 0 := by
  simp only [smul_sub, sum_sub_distrib]
  rw [Fintype.sum_equiv P.next (fun p => sgn (outt c p) u • τ (P.next p).1) (fun q => sgn (inn c q) u • τ q.1) fun p => by rw [P.side], sub_eq_zero,
    Fintype.sum_prod_type, Fintype.sum_prod_type]
  refine sum_congr rfl fun x _ => ?_
  simp only [Fintype.sum_bool, outt, inn, ite_true, Bool.false_eq_true, ite_false, sgn]
  module

/-- **Elements on the arcs with the sum zero round each region** are differences of elements at the crossings. -/
theorem face_closed (f : χ × Bool → A) (hf : ∀ u, ∑ p, sgn (outt c p) u • f p = 0) : ∃ τ : χ → A, ∀ p, f p = τ (P.next p).1 - τ p.1 := by
  rcases isEmpty_or_nonempty χ with h | h
  · exact ⟨fun x => h.elim x, fun p => h.elim p.1⟩
  have : Nonempty κ := Nonempty.map (fun x : χ => (c x).lft) inferInstance
  obtain ⟨τ, hτ⟩ := P.graph.dual.trivial_of_ends (G := Multiplicative A) (fun p => .ofAdd (f p)) (by
    intro τ e u he hu
    by_contra hcon
    push Not at hcon
    obtain ⟨loop, other⟩ := hcon
    let f' : χ × Bool → A := fun p => (τ p.1).toAdd + f p - (τ (P.next p).1).toAdd
    have mv : ∀ p, P.graph.dual.move (fun p => .ofAdd (f p)) τ p = .ofAdd (f' p) := fun p => by
      simp [SphereGraph.move, SphereGraph.dual, graph, f', sub_eq_add_neg]
    have hc : ∑ p, sgn (outt c p) u • f' p = 0 := by
      have h1 := P.sum_quotient (fun x => (τ x).toAdd) u
      have h2 : ∀ p, sgn (outt c p) u • f' p = sgn (outt c p) u • f p - sgn (outt c p) u • ((τ (P.next p).1).toAdd - (τ p.1).toAdd) := fun p => by
        rw [← smul_sub]; congr 1; simp only [f']; abel
      rw [sum_congr rfl fun p _ => h2 p, sum_sub_distrib, hf, h1, sub_zero]
    change (outt c e).1 ≠ (outt c e).2 at loop
    change (outt c e).1 = u ∨ (outt c e).2 = u at hu
    rw [Fintype.sum_eq_single e fun p hp => by
      by_cases h0 : f' p = 0
      · rw [h0, smul_zero]
      · obtain ⟨n1, n2⟩ := other p hp (by rw [mv]; exact fun h => h0 (ofAdd_eq_one.1 h))
        change (outt c p).1 ≠ u at n1
        change (outt c p).2 ≠ u at n2
        simp [sgn, n1, n2]] at hc
    refine he (by
      rw [mv, ofAdd_eq_one]
      rcases hu with hu | hu
      · simpa [sgn, hu, (hu ▸ loop.symm : (outt c e).2 ≠ u)] using hc
      · simpa [sgn, hu, (hu ▸ loop : (outt c e).1 ≠ u)] using hc))
  refine ⟨fun x => (τ x).toAdd, fun p => ?_⟩
  have h1 := congrArg Multiplicative.toAdd (hτ p)
  simp only [SphereGraph.move, SphereGraph.dual, graph, toAdd_mul, toAdd_inv, toAdd_ofAdd, toAdd_one] at h1
  rw [← sub_eq_zero, ← h1]; abel

end Plane

/-! ## All solutions -/

section All

variable {R : Type*} [CommRing R] {k : ℕ} {c : χ → Crossing κ} {z : States k c (Additive Rˣ)}

theorem sum_const' {A : Type*} [AddCommGroup A] {w : ℕ → ℤ} (hw : ∑ a ∈ range k, w a = 0) (ζ : A) (G : ℕ → A) :
    ∑ a ∈ range k, w a • (ζ + G a) = ∑ a ∈ range k, w a • G a := by
  simp only [smul_add, sum_add_distrib, ← sum_smul, hw, zero_smul, zero_add]

theorem sum_point {A : Type*} [AddCommGroup A] (s : ℤ) (G : ℕ → A) {a : ℕ} (ha : a < k) (h0 : 0 < k) :
    ∑ b ∈ range k, (s * ((if b = a then 1 else 0) - (if b = 0 then 1 else 0))) • G b = s • (G a - G 0) := by
  simp [mul_smul, sub_smul, ← smul_sum, sum_sub_distrib, ha, h0]

theorem twist_mul (a b t : Rˣ) : a / t * (b * t) = a * b := by rw [mul_comm b, ← mul_assoc, div_mul_cancel]

/-- The same cell with other units for the strands. -/
def Cell.twist (e : Cell R k) (τ : ℕ → Rˣ) : Cell R k :=
  { e with
    p := fun a => e.p a / τ a
    q := fun a => e.q a / τ a
    lb := fun a => e.lb a * τ a
    br := fun a => e.br a * τ a
    lt := fun a => e.lt a * τ a
    tr := fun a => e.tr a * τ a
    hN := fun i j hij hj => by rw [← e.hN i j hij hj]; congr 1; rw [twist_mul, twist_mul]
    W0 := fun j hj => by rw [e.W0 j hj, twist_mul]
    Wd := fun j hj => by rw [e.Wd j hj, twist_mul]
    Zk := fun j hj => by rw [e.Zk j hj, twist_mul]
    Zd := fun j hj => by rw [e.Zd j hj, twist_mul] }

/-- **All solutions of the equations of degree `k`.** Take a connected diagram with two more regions than crossings, and a proper point. The point
solves the equations of all shifts that keep the colours if and only if it comes from cells at the crossings which agree, up to one unit for each
arc, along the arcs. -/
theorem all_solutions [Fintype χ] [Fintype κ] [DecidableEq χ] [DecidableEq κ] (P : Plane c) (h : Proper z) :
    (∀ m, KeepsColours m → DegreePeak h.good m) ↔
      ∃ e : χ → Cell R k, (∀ x, Fits z x (e x)) ∧ ∀ p, ∃ ζ : Rˣ, ∀ a < k,
        (e p.1).leaves p.2 (lab k (c p.1) a) = ζ * (e (P.next p).1).enters (P.next p).2 (lab k (c (P.next p).1) a) := by
  have re : ∀ (e : χ → Cell R k) (m : States k c ℤ),
      ∑ p : χ × Bool, ∑ a ∈ range k, (m.1.1 (inn c p).1 a - m.1.1 (inn c p).2 a) • Additive.ofMul ((e p.1).enters p.2 (lab k (c p.1) a)) =
      ∑ p : χ × Bool, ∑ a ∈ range k, (m.1.1 (outt c p).1 a - m.1.1 (outt c p).2 a) •
        Additive.ofMul ((e (P.next p).1).enters (P.next p).2 (lab k (c (P.next p).1) a)) := fun e m =>
    (Fintype.sum_equiv P.next _ _ fun p => by rw [P.side]).symm
  constructor
  · intro hp
    let e : χ → Cell R k := fun x => (h.inside x).toCell (inside_solved h hp x)
    have he : ∀ x, Fits z x (e x) := fun x => ⟨rfl, rfl, rfl, rfl, fun i j hij _ => (h.inside x).toCell_N _ hij⟩
    let g : χ × Bool → ℕ → Additive Rˣ := fun p a => .ofMul ((e p.1).leaves p.2 (lab k (c p.1) a)) -
      .ofMul ((e (P.next p).1).enters (P.next p).2 (lab k (c (P.next p).1) a))
    have hg : ∀ w : κ → ℕ → ℤ, (∀ u, ∑ a ∈ range k, w u a = 0) → ∑ p, ∑ a ∈ range k, (w (outt c p).1 a - w (outt c p).2 a) • g p a = 0 := fun w hw => by
      obtain ⟨m, rfl⟩ := exists_shift c w hw
      have := (peak_iff_arcs h he m).1 (hp m hw)
      rw [re, ← sub_eq_zero, ← sum_sub_distrib] at this
      rw [← this]
      exact sum_congr rfl fun p _ => by rw [← sum_sub_distrib]; exact sum_congr rfl fun a _ => zsmul_sub _ _ _
    obtain ⟨τ, hτ⟩ := P.face_closed (fun p a => if a < k then g p a - g p 0 else 0) fun u => by
      refine funext fun a => ?_
      rw [Finset.sum_apply]
      by_cases ha : a < k
      · have h0 : 0 < k := by omega
        have := hg (fun v b => if v = u then (if b = a then 1 else 0) - (if b = 0 then 1 else 0) else 0) fun v => by
          by_cases hv : v = u <;> simp [hv, ha, h0]
        refine Eq.trans (sum_congr rfl fun p _ => ?_) this
        have e1 : ∀ b, (((if (outt c p).1 = u then (if b = a then 1 else 0) - (if b = 0 then 1 else 0) else 0) -
            if (outt c p).2 = u then (if b = a then 1 else 0) - (if b = 0 then 1 else 0) else 0 : ℤ)) =
            Plane.sgn (outt c p) u * ((if b = a then 1 else 0) - (if b = 0 then 1 else 0)) := fun b => by
          simp only [Plane.sgn]; split_ifs <;> simp
        simp only [e1]
        exact ((sum_point _ (g p) ha h0).trans (by simp [ha])).symm
      · simp [ha]
    refine ⟨fun x => (e x).twist fun a => (τ x (lab k (c x) a)).toMul, fun x => ⟨rfl, rfl, rfl, rfl, (he x).N⟩, fun p => ⟨(g p 0).toMul, fun a ha => ?_⟩⟩
    have t1 : ∀ (f : Cell R k) (τ : ℕ → Rˣ) (s : Bool) (a : ℕ), (f.twist τ).leaves s a = f.leaves s a * τ a ∧
        (f.twist τ).enters s a = f.enters s a * τ a := fun f τ s a => by cases s <;> exact ⟨rfl, rfl⟩
    have h1 := congrFun (hτ p) a
    simp only [ha, ite_true, Pi.sub_apply] at h1
    rw [(t1 _ _ _ _).1, (t1 _ _ _ _).2, lab_lab _ ha, lab_lab _ ha]
    refine Additive.ofMul.injective ?_
    simp only [ofMul_mul, ofMul_toMul]
    have h2 : g p a = g p 0 + (τ (P.next p).1 a - τ p.1 a) := by rw [← h1]; abel
    have h3 : Additive.ofMul ((e p.1).leaves p.2 (lab k (c p.1) a)) = g p a +
      .ofMul ((e (P.next p).1).enters (P.next p).2 (lab k (c (P.next p).1) a)) := by simp only [g]; abel
    rw [h3, h2]; abel
  · rintro ⟨e, he, hζ⟩ m hm
    rw [peak_iff_arcs h he, re]
    refine sum_congr rfl fun p _ => ?_
    obtain ⟨ζ, hζ⟩ := hζ p
    exact (sum_congr rfl fun a ha => by rw [hζ a (mem_range.1 ha), ofMul_mul]).trans
      (sum_const' (w := fun a => m.1.1 (outt c p).1 a - m.1.1 (outt c p).2 a) (by rw [sum_sub_distrib, hm, hm, sub_self]) (.ofMul ζ) _)

end All

end MathlibExt.TileIntegral.Degree
