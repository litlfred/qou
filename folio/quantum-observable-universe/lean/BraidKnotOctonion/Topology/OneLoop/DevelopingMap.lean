import BraidKnotOctonion.Topology.OneLoop.FixedPoints
import BraidKnotOctonion.Topology.OneLoop.Torsion
import QOU.Core.TwoBridgeFlat

/-!
# The representation of a 2-bridge knot is the holonomy of its ideal tetrahedra

Let the segment variables `x` satisfy the recursion `IsRec` with the last equation `x p = 0`. `Word.dev` gives each
ideal vertex of each tetrahedron of the collapsed triangulation a point of the projective line, written as a vector.

* The four points of a tetrahedron are in general position: the determinant of each pair is a unit (`Word.dev_unit`).
* Their cross ratio is the shape parameter of the tetrahedron (`Word.dev_shape`).
* The element of the flat cocycle at a face carries the three points of the face to the points of the tetrahedron on the
  other side (`Word.dev_glue`).

So the points are a developing map of the glued tetrahedra, and the representation given by the labels
`Word.holonomy` of the regions is their holonomy (`Word.exists_developingMap`). Any commutative ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open OneLoopTorsion QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram

namespace Word

variable {n : ℕ} {S : Type*} [CommRing S]

section Vectors

/-- The determinant of two vectors. -/
def dt (u v : S × S) : S := u.1 * v.2 - u.2 * v.1

theorem dt_comm (u v : S × S) : dt u v = -dt v u := by unfold dt; ring

theorem dt_pt (a b : S) : dt (pt a) (pt b) = a - b := by simp [dt, pt]

theorem dt_pt_inf (a : S) : dt (pt a) inf = -1 := by simp [dt, pt, inf]

theorem dt_pt_polar (a : S) (g : SL2 S) : dt (pt a) (polar g) = -(a * g.c + g.d) := by
  simp [dt, pt, polar]; ring

theorem dt_polar_inf (g : SL2 S) : dt (polar g) inf = g.c := by simp [dt, inf, polar]

/-- Two vectors give the same point of the projective line. -/
def SamePoint (u v : S × S) : Prop := ∃ c : S, IsUnit c ∧ u = c • v

theorem SamePoint.of_eq {u v : S × S} (h : u = v) : SamePoint u v := ⟨1, isUnit_one, by rw [h, one_smul]⟩

theorem SamePoint.symm {u v : S × S} (h : SamePoint u v) : SamePoint v u := by
  obtain ⟨c, ⟨c, rfl⟩, rfl⟩ := h
  exact ⟨↑c⁻¹, c⁻¹.isUnit, by rw [smul_smul, Units.inv_mul, one_smul]⟩

theorem SamePoint.act {u v : S × S} (h : SamePoint u v) (g : SL2 S) :
    SamePoint (SL2.act g u) (SL2.act g v) := by
  obtain ⟨c, hc, rfl⟩ := h
  exact ⟨c, hc, map_smul _ _ _⟩

theorem SamePoint.act_inv {u v : S × S} {g : SL2 S} (h : SamePoint (SL2.act g u) v) :
    SamePoint u (SL2.act g⁻¹ v) := by
  have := h.act g⁻¹
  rwa [Word.act_inv rfl] at this

/-- If the determinant of `(m, 1)` and `g⁻¹ inf` vanishes, they give the same point. -/
theorem samePoint_polar {m : S} {g : SL2 S} (hu : IsUnit g.c) (h : m * g.c + g.d = 0) :
    SamePoint (pt m) (polar g) := by
  refine SamePoint.symm ⟨-g.c, hu.neg, Prod.ext ?_ ?_⟩
  · change g.d = -g.c * m
    linear_combination h
  · change -g.c = -g.c * 1
    ring

/-- The points at the ideal vertices `0`, `1`, `fa b`, `fb b`. -/
def tet (b : Bool) (v₀ v₁ va vb : S × S) : Fin 4 → S × S :=
  ![v₀, v₁, if b then va else vb, if b then vb else va]

section Tet

variable {b b' : Bool} {u₀ u₁ ua ub v₀ v₁ va vb : S × S} {g : SL2 S} {f : Fin 4}

theorem tet_unit (h01 : IsUnit (dt u₀ u₁)) (h0a : IsUnit (dt u₀ ua)) (h0b : IsUnit (dt u₀ ub))
    (h1a : IsUnit (dt u₁ ua)) (h1b : IsUnit (dt u₁ ub)) (hab : IsUnit (dt ua ub)) :
    ∀ k l, k ≠ l → IsUnit (dt (tet b u₀ u₁ ua ub k) (tet b u₀ u₁ ua ub l)) := by
  have hs : ∀ {u v : S × S}, IsUnit (dt u v) → IsUnit (dt v u) := fun {u v} h => by
    rw [dt_comm]; exact h.neg
  intro k l hkl
  cases b <;> fin_cases k <;> fin_cases l <;>
    first
      | exact absurd rfl hkl
      | exact h01 | exact h0a | exact h0b | exact h1a | exact h1b | exact hab
      | exact hs h01 | exact hs h0a | exact hs h0b | exact hs h1a | exact hs h1b | exact hs hab

theorem tet_round (h0 : SamePoint (SL2.act g u₀) v₀) (h1 : SamePoint (SL2.act g u₁) v₁)
    (ha : fa b ≠ f → SamePoint (SL2.act g ua) vb) (hb : fb b ≠ f → SamePoint (SL2.act g ub) va) (k : Fin 4)
    (hk : k ≠ f) :
    SamePoint (SL2.act g (tet b u₀ u₁ ua ub k)) (tet b v₀ v₁ va vb ((![0, 1, 3, 2] : Fin 4 → Fin 4) k)) := by
  cases b <;> fin_cases k <;> first | exact h0 | exact h1 | exact ha hk | exact hb hk

theorem tet_middle (h0 : 0 ≠ f → SamePoint (SL2.act g u₀) v₁) (h1 : 1 ≠ f → SamePoint (SL2.act g u₁) v₀)
    (hs : b' = b → SamePoint (SL2.act g ua) va ∧ SamePoint (SL2.act g ub) vb)
    (hn : b' ≠ b → SamePoint (SL2.act g ua) vb ∧ SamePoint (SL2.act g ub) va) (k : Fin 4) (hk : k ≠ f) :
    SamePoint (SL2.act g (tet b u₀ u₁ ua ub k)) (tet b' v₀ v₁ va vb ((![1, 0, 2, 3] : Fin 4 → Fin 4) k)) := by
  cases b <;> cases b' <;> fin_cases k <;>
    first
      | exact h0 hk | exact h1 hk
      | exact (hs rfl).1 | exact (hs rfl).2 | exact (hn (by decide)).1 | exact (hn (by decide)).2

/-- At the first crossing the gluing takes `0`, `1`, `fa b` to `fa b`, `0`, `fb b`. -/
theorem tet_firstInner (h0 : SamePoint (SL2.act g u₀) (tet b' v₀ v₁ va vb (fa b)))
    (h1 : SamePoint (SL2.act g u₁) v₀) (ha : SamePoint (SL2.act g ua) (tet b' v₀ v₁ va vb (fb b))) (k : Fin 4)
    (hk : k ≠ fb b) :
    SamePoint (SL2.act g (tet b u₀ u₁ ua ub k)) (tet b' v₀ v₁ va vb (permFirstInner b k)) := by
  cases b <;> fin_cases k <;> first | exact absurd rfl hk | exact h0 | exact h1 | exact ha

theorem tet_lastInner (h0 : SamePoint (SL2.act g u₀) v₁)
    (h1 : SamePoint (SL2.act g u₁) (tet b' v₀ v₁ va vb (fb b)))
    (hb : SamePoint (SL2.act g ub) (tet b' v₀ v₁ va vb (fa b))) (k : Fin 4) (hk : k ≠ fa b) :
    SamePoint (SL2.act g (tet b u₀ u₁ ua ub k)) (tet b' v₀ v₁ va vb (permLastInner b k)) := by
  cases b <;> fin_cases k <;> first | exact absurd rfl hk | exact h0 | exact h1 | exact hb

theorem tet_firstOuter (h0 : SamePoint (SL2.act g u₀) (tet b' v₀ v₁ va vb (fa b)))
    (h1 : SamePoint (SL2.act g u₁) v₁) (hb : SamePoint (SL2.act g ub) (tet b' v₀ v₁ va vb (fb b))) (k : Fin 4)
    (hk : k ≠ fa b) :
    SamePoint (SL2.act g (tet b u₀ u₁ ua ub k)) (tet b' v₀ v₁ va vb (permFirstOuter b k)) := by
  cases b <;> fin_cases k <;> first | exact absurd rfl hk | exact h0 | exact h1 | exact hb

theorem tet_lastOuter (h0 : SamePoint (SL2.act g u₀) v₀)
    (h1 : SamePoint (SL2.act g u₁) (tet b' v₀ v₁ va vb (fb b)))
    (ha : SamePoint (SL2.act g ua) (tet b' v₀ v₁ va vb (fa b))) (k : Fin 4) (hk : k ≠ fb b) :
    SamePoint (SL2.act g (tet b u₀ u₁ ua ub k)) (tet b' v₀ v₁ va vb (permLastOuter b k)) := by
  cases b <;> fin_cases k <;> first | exact absurd rfl hk | exact h0 | exact h1 | exact ha

theorem tet_self (b : Bool) (v₀ v₁ va vb : S × S) :
    tet b v₀ v₁ va vb (fa b) = va ∧ tet b v₀ v₁ va vb (fb b) = vb := by cases b <;> exact ⟨rfl, rfl⟩

theorem tet_other (h : b' ≠ b) : tet b' v₀ v₁ va vb (fa b) = vb ∧ tet b' v₀ v₁ va vb (fb b) = va := by
  obtain rfl : b' = !b := Bool.eq_not.2 h
  cases b <;> exact ⟨rfl, rfl⟩

end Tet

end Vectors

/-! ## The regions between two crossings -/

section Between

variable (w : Word n) (x : ℕ → S)

theorem lab_const {c : Bool} {i : ℕ} : ∀ j, i ≤ j → (∀ m, i < m → m ≤ j → w.lt m ≠ c) →
    w.lab x c j = w.lab x c i := by
  intro j hj
  induction j, hj using Nat.le_induction with
  | base => exact fun _ => rfl
  | succ j hj ih =>
    intro h
    obtain rfl : c = !w.lt (j + 1) := Bool.eq_not.2 (h _ (by omega) le_rfl).symm
    rw [lab_succ_not, ih fun m a b => h m a (by omega)]

theorem sig_const {c : Bool} {i j : ℕ} (hj : i ≤ j) (h : ∀ m, i < m → m ≤ j → w.lt m ≠ c) :
    w.sig x c j = w.sig x c i := by
  rw [sig, sig, hol, hol, w.lab_const x j hj h]

end Between

/-! ## The points -/

/-- **The developing map**: the points of the projective line at the ideal vertices of a tetrahedron. -/
noncomputable def dev (w : Word n) (x : ℕ → S) (y : Fin (n + 1) × Fin 4) : Fin 4 → S × S :=
  if y.2 = north (w.letter y.1) then
    tet (w.letter y.1) (pt (w.mu x (y.1.val - 1))) (pt (w.mu x y.1.val))
      (polar (w.lab x (w.letter y.1) (y.1.val - 1))) inf
  else if y.2 = south (w.letter y.1) then
    tet (w.letter y.1) (pt (w.sig x (w.letter y.1) y.1.val)) (pt (w.mu x y.1.val))
      (polar (w.lab x (w.letter y.1) y.1.val)) inf
  else tet (w.letter y.1) (pt (w.mu x (y.1.val - 1))) (pt (w.mu x y.1.val)) inf
      (polar (w.lab x (!w.letter y.1) y.1.val))

section Dev

variable (w : Word n) (x : ℕ → S) (i : Fin (n + 1))

theorem dev_N : w.dev x (w.N i) = tet (w.letter i) (pt (w.mu x (i.val - 1))) (pt (w.mu x i.val))
    (polar (w.lab x (w.letter i) (i.val - 1))) inf := if_pos rfl

theorem dev_S : w.dev x (w.S i) = tet (w.letter i) (pt (w.sig x (w.letter i) i.val)) (pt (w.mu x i.val))
    (polar (w.lab x (w.letter i) i.val)) inf := by
  have h : ∀ b, south b ≠ north b := by decide
  rw [dev, if_neg (show ¬ (w.S i).2 = north (w.letter (w.S i).1) from h _)]
  exact if_pos rfl

theorem dev_I : w.dev x (w.I i) = tet (w.letter i) (pt (w.mu x (i.val - 1))) (pt (w.mu x i.val)) inf
    (polar (w.lab x (!w.letter i) i.val)) := by
  have h : ∀ b, inner b ≠ north b ∧ inner b ≠ south b := by decide
  rw [dev, if_neg (show ¬ (w.I i).2 = north (w.letter (w.I i).1) from (h _).1),
    if_neg (show ¬ (w.I i).2 = south (w.letter (w.I i).1) from (h _).2)]
  rfl

end Dev

variable {w : Word n} {one p : Fin (n + 1)} {x : ℕ → S}

theorem mu_val (x : ℕ → S) (i : Fin (n + 1)) : w.mu x i.val = w.sig x (w.letter i) (i.val - 1) := by
  rw [mu, lt_val]

theorem lab_pred (x : ℕ → S) {i : Fin (n + 1)} (hi : 0 < i) :
    w.lab x (!w.letter i) i.val = w.lab x (!w.letter i) (i.val - 1) := by
  obtain ⟨j, hj⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.pos_iff_ne_zero.1 (Fin.lt_def.1 hi))
  rw [← w.lt_val i, hj]; exact w.lab_succ_not x j

/-! ### Elements of the faces -/

theorem underN_inv (x : ℕ → S) {i : Fin (n + 1)} (hi : 0 < i) :
    (underN w (w.holonomy x) i)⁻¹ = w.hol x (w.letter i) (i.val - 1) := by
  have hv := Fin.lt_def.1 hi
  rw [Fin.val_zero] at hv
  rw [underN, holonomy, above_openLabels w _ _ _ (i.val - 1) i (by omega), _root_.mul_inv_rev, inv_inv]
  rfl

theorem underS_eq (x : ℕ → S) {i : Fin (n + 1)} (hi : 0 < i) :
    underS w (w.holonomy x) i = (w.lab x (w.letter i) i.val)⁻¹ * w.lab x (!w.letter i) i.val := by
  have hv := Fin.lt_def.1 hi
  rw [Fin.val_zero] at hv
  rw [underS, holonomy, above_openLabels w _ _ _ (i.val - 1) i (by omega), lab_pred x hi]
  rfl

theorem underS_hol (x : ℕ → S) {i : Fin (n + 1)} (hi : 0 < i) :
    underS w (w.holonomy x) i = w.hol x (w.letter i) (i.val - 1) := by
  obtain ⟨j, hj⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.pos_iff_ne_zero.1 (Fin.lt_def.1 hi))
  rw [underS_eq x hi, ← w.lt_val i, hj]; exact w.lab_inv_mul x j

/-! ### Position and shape -/

section Shape

variable (hr : IsRec w.lt p.val x)
include hr

theorem isUnit_mu_sub {i : ℕ} (h1 : 1 ≤ i) (hi : i ≤ p) (c : Bool) (hx : IsUnit (x i - 1)) :
    IsUnit (w.mu x i - w.sig x c i) :=
  isUnit_of_mul_isUnit_left (by rw [w.mu_sub_sig hr h1 hi c]; exact hx)

/-- The determinants of the points of `N_i`. -/
theorem dev_N_dt {i : Fin (n + 1)} (h1 : 2 ≤ i.val) (hi : i ≤ p) :
    dt (pt (w.mu x (i.val - 1))) (polar (w.lab x (w.letter i) (i.val - 1))) = -x (i.val - 1) ∧
      dt (pt (w.mu x i.val)) (polar (w.lab x (w.letter i) (i.val - 1))) = -1 := by
  have := Fin.le_def.1 hi
  rw [dt_pt_polar, dt_pt_polar, w.mu_polar hr (by omega) (by omega), mu_val, w.sig_polar hr (by omega)]
  exact ⟨rfl, rfl⟩

theorem dev_S_dt {i : Fin (n + 1)} (h1 : 1 ≤ i.val) (hi : i ≤ p) :
    dt (pt (w.sig x (w.letter i) i.val)) (polar (w.lab x (w.letter i) i.val)) = -1 ∧
      dt (pt (w.mu x i.val)) (polar (w.lab x (w.letter i) i.val)) = -x i.val := by
  rw [dt_pt_polar, dt_pt_polar, w.mu_polar hr h1 hi, w.sig_polar hr hi]
  exact ⟨rfl, rfl⟩

theorem dev_I_dt {i : Fin (n + 1)} (h1 : 2 ≤ i.val) (hi : i ≤ p) :
    dt (pt (w.mu x (i.val - 1))) (polar (w.lab x (!w.letter i) i.val)) = -x (i.val - 1) ∧
      dt (pt (w.mu x i.val)) (polar (w.lab x (!w.letter i) i.val)) = -x i.val := by
  have := Fin.le_def.1 hi
  have h0 : 0 < i := Fin.lt_def.2 (by rw [Fin.val_zero]; omega)
  rw [dt_pt_polar, dt_pt_polar, w.mu_polar hr (by omega) hi, lab_pred x h0,
    w.mu_polar hr (by omega) (by omega)]
  exact ⟨rfl, rfl⟩

/-- **General position**: the four points of a tetrahedron are different, over any ring. -/
theorem dev_unit (h : w.Mixed one p) (hx : ∀ i, 1 ≤ i → i < p.val → IsUnit (x i - 1))
    {y : Fin (n + 1) × Fin 4} (hy : ¬ w.Removed y) (k l : Fin 4) (hkl : k ≠ l) :
    IsUnit (dt (w.dev x y k) (w.dev x y l)) := by
  have h1 := h.one_val
  have hneg : IsUnit (-1 : S) := isUnit_one.neg
  rcases (isTet_iff h y).2 hy with ⟨i, a, b, rfl⟩ | ⟨i, a, b, rfl⟩ | ⟨i, a, b, rfl⟩
  · have a' := Fin.lt_def.1 a; have b' := Fin.le_def.1 b
    obtain ⟨e1, e2⟩ := dev_N_dt hr (by omega) b
    rw [dev_N]
    refine tet_unit ?_ ?_ ?_ ?_ ?_ ?_ k l hkl
    · rw [dt_pt, mu_val x i]
      exact isUnit_mu_sub hr (by omega) (by omega) _ (hx _ (by omega) (by omega))
    · rw [e1]; exact (hr.unit _ (by omega) (by omega)).neg
    · rw [dt_pt_inf]; exact hneg
    · rw [e2]; exact hneg
    · rw [dt_pt_inf]; exact hneg
    · rw [dt_polar_inf]; exact (w.points hr (by omega) _).1
  · have a' := Fin.le_def.1 a; have b' := Fin.lt_def.1 b
    obtain ⟨e1, e2⟩ := dev_S_dt hr (by omega) b.le
    rw [dev_S]
    refine tet_unit ?_ ?_ ?_ ?_ ?_ ?_ k l hkl
    · rw [dt_comm, dt_pt]
      exact (isUnit_mu_sub hr (by omega) (by omega) _ (hx _ (by omega) (by omega))).neg
    · rw [e1]; exact hneg
    · rw [dt_pt_inf]; exact hneg
    · rw [e2]; exact (hr.unit _ (by omega) (by omega)).neg
    · rw [dt_pt_inf]; exact hneg
    · rw [dt_polar_inf]; exact (w.points hr (by omega) _).1
  · have a' := Fin.lt_def.1 a; have b' := Fin.lt_def.1 b
    obtain ⟨e1, e2⟩ := dev_I_dt hr (by omega) b.le
    rw [dev_I]
    refine tet_unit ?_ ?_ ?_ ?_ ?_ ?_ k l hkl
    · rw [dt_pt, mu_val x i]
      exact isUnit_mu_sub hr (by omega) (by omega) _ (hx _ (by omega) (by omega))
    · rw [dt_pt_inf]; exact hneg
    · rw [e1]; exact (hr.unit _ (by omega) (by omega)).neg
    · rw [dt_pt_inf]; exact hneg
    · rw [e2]; exact (hr.unit _ (by omega) (by omega)).neg
    · rw [dt_comm, dt_polar_inf]; exact (w.points hr (by omega) _).1.neg

/-- **The cross ratio** of the four points is the shape parameter. -/
theorem dev_shape (h : w.Mixed one p) {z : Fin (n + 1) × Fin 4 → Sˣ} {v : Fin (n + 1) → Sˣ}
    (hz : w.Param one p z v) (hv : ∀ i, one ≤ i → i < p → x i.val = v i)
    {y : Fin (n + 1) × Fin 4} (hy : ¬ w.Removed y) :
    dt (w.dev x y 0) (w.dev x y 2) * dt (w.dev x y 1) (w.dev x y 3) =
      z y * (dt (w.dev x y 0) (w.dev x y 3) * dt (w.dev x y 1) (w.dev x y 2)) := by
  have h1 := h.one_val
  -- The two orders of the last two vertices give a parameter and its inverse.
  have key : ∀ (b : Bool) (u₀ u₁ ua ub : S × S) (s t c : Sˣ), dt u₀ ua * dt u₁ ub = c * s →
      dt u₀ ub * dt u₁ ua = c * t →
      dt (tet b u₀ u₁ ua ub 0) (tet b u₀ u₁ ua ub 2) * dt (tet b u₀ u₁ ua ub 1) (tet b u₀ u₁ ua ub 3) =
        ↑(pw b (s / t)) * (dt (tet b u₀ u₁ ua ub 0) (tet b u₀ u₁ ua ub 3) *
          dt (tet b u₀ u₁ ua ub 1) (tet b u₀ u₁ ua ub 2)) := by
    intro b u₀ u₁ ua ub s t c e1 e2
    have hs : (s : S) * ↑s⁻¹ = 1 := s.mul_inv
    have ht : (t : S) * ↑t⁻¹ = 1 := t.mul_inv
    cases b
    · change dt u₀ ub * dt u₁ ua = ↑(s / t)⁻¹ * (dt u₀ ua * dt u₁ ub)
      rw [e1, e2, inv_div, div_eq_mul_inv, Units.val_mul]
      linear_combination -(c : S) * t * hs
    · change dt u₀ ua * dt u₁ ub = ↑(s / t) * (dt u₀ ub * dt u₁ ua)
      rw [e1, e2, div_eq_mul_inv, Units.val_mul]
      linear_combination -(c : S) * s * ht
  have hpr : ∀ i : Fin (n + 1), (pr i).val = i.val - 1 := fun _ => rfl
  have hv' : ∀ i : Fin (n + 1), one < i → i ≤ p → x (i.val - 1) = v (pr i) := fun i a b => by
    have a' := Fin.lt_def.1 a; have b' := Fin.le_def.1 b
    rw [← hpr]
    exact hv _ (Fin.le_def.2 (by rw [hpr]; omega)) (Fin.lt_def.2 (by rw [hpr]; omega))
  rcases (isTet_iff h y).2 hy with ⟨i, a, b, rfl⟩ | ⟨i, a, b, rfl⟩ | ⟨i, a, b, rfl⟩
  · have a' := Fin.lt_def.1 a
    obtain ⟨e1, e2⟩ := dev_N_dt hr (by omega) b
    rw [dev_N, hz.north i a b, ← div_one (v (pr i))]
    refine key _ _ _ _ _ _ _ 1 ?_ ?_ <;>
      simp only [e1, e2, dt_pt_inf, hv' i a b, Units.val_one] <;> ring
  · have a' := Fin.le_def.1 a
    obtain ⟨e1, e2⟩ := dev_S_dt hr (by omega) b.le
    rw [dev_S, hz.south i a b, ← one_div (v i)]
    refine key _ _ _ _ _ _ _ 1 ?_ ?_ <;>
      simp only [e1, e2, dt_pt_inf, hv i a b, Units.val_one] <;> ring
  · have a' := Fin.lt_def.1 a
    obtain ⟨e1, e2⟩ := dev_I_dt hr (by omega) b.le
    rw [dev_I, hz.inner i a b]
    refine key _ _ _ _ _ _ _ 1 ?_ ?_ <;>
      simp only [e1, e2, dt_pt_inf, hv i a.le b, hv' i a b.le, Units.val_one] <;> ring

end Shape

/-! ### The gluing -/

section Glue

variable (hr : IsRec w.lt p.val x)
include hr

theorem hol_mu_val {i : Fin (n + 1)} (h1 : 2 ≤ i.val) (hi : i ≤ p) :
    SamePoint (SL2.act (w.hol x (w.letter i) (i.val - 1)) (pt (w.mu x (i.val - 1))))
      (pt (w.sig x (w.letter i) i.val)) := by
  obtain ⟨j, hj⟩ := Nat.exists_eq_add_of_le' (show 1 ≤ i.val by omega)
  have := Fin.le_def.1 hi
  refine ⟨x j, hr.unit _ (by omega) (by omega), ?_⟩
  rw [← w.lt_val i, hj]
  exact w.hol_mu hr (by omega) (by omega)

theorem hol_fix_mu {i : Fin (n + 1)} (h1 : 1 ≤ i.val) (hi : i ≤ p) :
    SL2.act (w.hol x (w.letter i) (i.val - 1)) (pt (w.mu x i.val)) = pt (w.mu x i.val) := by
  have := Fin.le_def.1 hi
  rw [mu_val]
  exact (w.points hr (by omega) _).2

/-- The middle strand at the last crossing meets the regions beside it. -/
theorem mu_last (h1 : 1 ≤ p.val) (h0 : x p.val = 0) (c : Bool) :
    SamePoint (pt (w.mu x p.val)) (polar (w.lab x c p.val)) :=
  samePoint_polar (w.points hr le_rfl c).1 (by rw [w.mu_polar hr h1 le_rfl, h0])

/-- **The gluing**: the element of a face carries the points of the face to the points on the other side. -/
theorem dev_glue (h : w.Mixed one p) (h0 : x p.val = 0) {y z : Fin (n + 1) × Fin 4} {f g : Fin 4}
    {σ : Fin 4 → Fin 4} (t : w.Table one p y f z g σ) (k : Fin 4) (hk : k ≠ f) :
    SamePoint (SL2.act (dehnEl w (w.holonomy x) one y f)⁻¹ (w.dev x y k)) (w.dev x z (σ k)) := by
  have h1 := h.one_val
  have hp := Fin.lt_def.1 h.one_lt
  have h01 : (0 : Fin (n + 1)) < one := h.zero_lt_one
  have hone : ∀ v : S × S, SL2.act (1 : SL2 S)⁻¹ v = v := fun v => by rw [inv_one, map_one]; rfl
  have hrefl : ∀ v : S × S, SamePoint (SL2.act (1 : SL2 S)⁻¹ v) v := fun v => .of_eq (hone v)
  have hpolN : ∀ i : Fin (n + 1), SL2.act (w.hol x (w.letter i) (i.val - 1))
      (polar (w.lab x (w.letter i) (i.val - 1))) = inf := fun i => by
    rw [hol, ← act_inv_inf, ← act_mul, mul_inv_cancel_right]
    exact act_inv (act_out_inf _)
  have hpolS : ∀ i : Fin (n + 1), 0 < i → SL2.act (w.hol x (w.letter i) (i.val - 1))⁻¹
      (polar (w.lab x (w.letter i) i.val)) = polar (w.lab x (!w.letter i) i.val) := fun i hi => by
    rw [← underS_hol x hi, underS_eq x hi, _root_.mul_inv_rev, inv_inv]
    exact act_polar _ _
  have hfirst : SamePoint (SL2.act (w.hol x (w.letter one) (one.val - 1))⁻¹
      (pt (w.sig x (w.letter one) one.val))) inf := by
    have e := w.hol_inf hr (by omega)
    rw [← w.lt_val one, h1]
    exact (SamePoint.act_inv ⟨_, (w.points hr (Nat.zero_le _) _).1, e⟩).symm
  have hne : ∀ {a b : Bool}, a ≠ b → (!a) = b := fun {a b} => by cases a <;> cases b <;> simp
  cases t with
  | @north_inner i a b =>
    rw [dev_N, dev_I, dehnEl_N_fa]
    exact tet_round (hrefl _) (hrefl _) (fun e => absurd rfl e) (fun _ => hrefl _) k hk
  | @south_inner i a b =>
    have a' := Fin.lt_def.1 a
    rw [dev_S, dev_I, dehnEl_S_fb, underS_hol x (h01.trans a)]
    refine tet_round (hol_mu_val hr (by omega) b.le).act_inv.symm (.of_eq ?_) (fun _ => .of_eq ?_)
      (fun e => absurd rfl e) k hk
    · exact act_inv (hol_fix_mu hr (by omega) b.le)
    · exact hpolS i (h01.trans a)
  | @north_south i a b =>
    have a' := Fin.lt_def.1 a
    rw [dev_N, dev_S, dehnEl_N_fb, underN_inv x (h01.trans a)]
    exact tet_round (hol_mu_val hr (by omega) b.le) (.of_eq (hol_fix_mu hr (by omega) b.le))
      (fun _ => .of_eq (hpolN i)) (fun e => absurd rfl e) k hk
  | @middle_SN i j a b c d =>
    rw [dev_S, dev_N, (dehnEl_S_middle _ _).1, ← a, Nat.add_sub_cancel, d]
    exact tet_middle (fun e => absurd rfl e) (fun _ => hrefl _) (fun _ => ⟨hrefl _, hrefl _⟩)
      (fun e => absurd rfl e) k hk
  | @middle_SI i j a b c d =>
    have hj : w.lab x (!w.letter j) j.val = w.lab x (w.letter i) i.val := by
      rw [lab_pred x (Fin.lt_def.2 (by rw [Fin.val_zero]; omega)), ← a, Nat.add_sub_cancel, hne d]
    rw [dev_S, dev_I, (dehnEl_S_middle _ _).1, hj, ← a, Nat.add_sub_cancel]
    exact tet_middle (fun e => absurd rfl e) (fun _ => hrefl _) (fun e => absurd e d)
      (fun _ => ⟨hrefl _, hrefl _⟩) k hk
  | @middle_II i j a b c d =>
    have hj : w.lab x (!w.letter j) j.val = w.lab x (!w.letter i) i.val := by
      rw [lab_pred x (Fin.lt_def.2 (by rw [Fin.val_zero]; omega)), ← a, Nat.add_sub_cancel, d]
    rw [dev_I, dev_I, dehnEl_I, hj, ← a, Nat.add_sub_cancel]
    exact tet_middle (fun e => absurd rfl e) (fun _ => hrefl _) (fun _ => ⟨hrefl _, hrefl _⟩)
      (fun e => absurd d e) k hk
  | @middle_IN i j a b c d =>
    rw [dev_I, dev_N, dehnEl_I, ← a, Nat.add_sub_cancel, ← hne d.symm]
    exact tet_middle (fun e => absurd rfl e) (fun _ => hrefl _) (fun e => absurd e (by simp))
      (fun _ => ⟨hrefl _, hrefl _⟩) k hk
  | @outer i j a b c =>
    have a1 := Fin.lt_def.1 a.1
    have hb : ∀ m, i.val < m → m ≤ j.val - 1 → w.lt m ≠ w.letter i := fun m m1 m2 e => by
      have hm : m < n + 1 := by omega
      have := Fin.le_def.1 (a.2.2 ⟨m, hm⟩ (Fin.lt_def.2 m1) (by rw [← w.lt_val]; exact e))
      change j.val ≤ m at this
      omega
    rw [dev_S, dev_N, (dehnEl_S_middle _ _).2, mu_val x j, a.2.1, w.lab_const x _ (by omega) hb,
      w.sig_const x (by omega) hb]
    exact tet_middle (fun _ => hrefl _) (fun e => absurd rfl e) (fun _ => ⟨hrefl _, hrefl _⟩)
      (fun e => absurd rfl e) k hk
  | @first_inner_I j a b =>
    have hj : w.lab x (!w.letter j) j.val = w.lab x (!w.letter one) one.val := by
      rw [lab_pred x (Fin.lt_def.2 (by rw [Fin.val_zero]; omega)), ← a, Nat.add_sub_cancel, b]
    rw [dev_S, dev_I, dehnEl_S_fb, underS_hol x h01, hj, ← a, Nat.add_sub_cancel, b]
    refine tet_firstInner ?_ (.of_eq (act_inv (hol_fix_mu hr (by omega) h.one_lt.le))) ?_ k hk
    · rw [(tet_self _ _ _ _ _).1]; exact hfirst
    · rw [(tet_self _ _ _ _ _).2]; exact .of_eq (hpolS one h01)
  | @first_inner_N j a b =>
    rw [dev_S, dev_N, dehnEl_S_fb, underS_hol x h01, ← a, Nat.add_sub_cancel]
    refine tet_firstInner ?_ (.of_eq (act_inv (hol_fix_mu hr (by omega) h.one_lt.le))) ?_ k hk
    · rw [(tet_other b).1]; exact hfirst
    · rw [(tet_other b).2, ← hne b.symm]; exact .of_eq (hpolS one h01)
  | @last_inner_I i a b =>
    have hj : w.lab x (!w.letter p) p.val = w.lab x (!w.letter i) i.val := by
      rw [lab_pred x (h01.trans h.one_lt), ← a, Nat.add_sub_cancel, b]
    rw [dev_N, dev_I, dehnEl_N_fa, ← hj, ← b]
    refine tet_lastInner ?_ ?_ ?_ k hk
    · rw [← a]; exact hrefl _
    · rw [(tet_self _ _ _ _ _).2, hone]; exact mu_last hr (by omega) h0 _
    · rw [(tet_self _ _ _ _ _).1]; exact hrefl _
  | @last_inner_S i a b =>
    have hj : w.lab x (!w.letter p) p.val = w.lab x (w.letter i) i.val := by
      rw [lab_pred x (h01.trans h.one_lt), ← a, Nat.add_sub_cancel, hne b]
    rw [dev_N, dev_S, dehnEl_N_fa, ← hj]
    refine tet_lastInner ?_ ?_ ?_ k hk
    · rw [← a]; exact hrefl _
    · rw [(tet_other b.symm).2, hone]; exact mu_last hr (by omega) h0 _
    · rw [(tet_other b.symm).1]; exact hrefl _
  | @first_outer t a b c =>
    have a' := Fin.lt_def.1 a
    have hb : ∀ m, 0 < m → m ≤ t.val - 1 → w.lt m ≠ w.letter t := fun m m1 m2 e => by
      have hm : m < n + 1 := by omega
      rcases Nat.lt_or_ge 1 m with m3 | m3
      · have := Fin.le_def.1 (c ⟨m, hm⟩ (Fin.lt_def.2 (by rw [h1]; exact m3))
          (by rw [← w.lt_val]; exact fun e' => b (e.symm.trans e')))
        change t.val ≤ m at this
        omega
      · obtain rfl : m = one.val := by omega
        rw [lt_val] at e; exact b e.symm
    have ht : w.letter t = !w.letter one := (hne b.symm).symm
    rw [dev_S, dev_N, dehnEl_S_first, mu_val x t, w.lab_const x _ (Nat.zero_le _) hb,
      w.sig_const x (Nat.zero_le _) hb, ht]
    have hw : ∀ v : S × S, SL2.act (underFirst w (w.holonomy x) one)⁻¹ v =
        SL2.act ((w.lab x (!w.letter one) 0)⁻¹ * w.lab x (w.letter one) 0)
          (SL2.act (w.hol x (w.letter one) (one.val - 1))⁻¹ v) := fun v => by
      rw [← act_mul, h1, hol]
      congr 2
      change ((out merB (w.letter one))⁻¹ * w.lab x (!w.letter one) 0)⁻¹ = _
      group
    have hin : ∀ c : Bool, SL2.act ((w.lab x (!c) 0)⁻¹ * w.lab x c 0) inf = inf := fun c => by
      obtain ⟨e1, e2⟩ := w.lab_zero x
      cases c
      · change SL2.act ((w.lab x true 0)⁻¹ * w.lab x false 0) inf = inf
        rw [e1, e2, _root_.mul_inv_rev, inv_mul_cancel_right]; exact act_inv (act_out_inf true)
      · change SL2.act ((w.lab x false 0)⁻¹ * w.lab x true 0) inf = inf
        rw [e1, e2, inv_mul_cancel_left]; exact act_out_inf true
    refine tet_firstOuter ?_ (.of_eq ?_) ?_ k hk
    · rw [(tet_other (by simp)).1, hw, ← hin (w.letter one)]
      exact hfirst.act _
    · rw [hw, act_inv (hol_fix_mu hr (by omega) h.one_lt.le), mu_val, h1]
      exact w.mid_zero hr (w.letter one)
    · rw [(tet_other (by simp)).2]
      refine .of_eq ?_
      change SL2.act ((out merB (w.letter one))⁻¹ * w.lab x (!w.letter one) 0)⁻¹ inf = _
      rw [_root_.mul_inv_rev, inv_inv, act_mul, act_out_inf, act_inv_inf]
  | last_outer =>
    obtain ⟨t1, t2, t3⟩ := h.turn_spec
    have t4 := Fin.lt_def.1 t1
    have t5 := Fin.le_def.1 t3
    have hb : ∀ m, (w.turn p).val < m → m ≤ p.val → w.lt m ≠ !w.letter p := fun m m1 m2 e => by
      have hm : m < n + 1 := by omega
      rcases m2.eq_or_lt with rfl | m2
      · rw [lt_val] at e; revert e; cases w.letter p <;> decide
      · rcases w.before_cases (!w.letter p) p with ⟨-, h6⟩ | ⟨-, -, -, h6⟩
        · exact h6 ⟨m, hm⟩ (Fin.lt_def.2 (Nat.lt_of_le_of_lt (Nat.zero_le _) m1)) (Fin.lt_def.2 m2)
            (by rw [← w.lt_val]; exact e)
        · exact h6 ⟨m, hm⟩ (Fin.lt_def.2 m1) (Fin.lt_def.2 m2) (by rw [← w.lt_val]; exact e)
    rw [dev_N, dev_S, dehnEl_N_fb, underN_inv x (h01.trans h.one_lt), t2,
      ← w.lab_const x _ t4.le hb, ← w.sig_const x t4.le hb]
    refine tet_lastOuter ?_ ?_ ?_ k hk
    · rw [w.sig_last hr (by omega) h0 (!w.letter p), ← w.sig_last hr (by omega) h0 (w.letter p)]
      exact hol_mu_val hr (by omega) le_rfl
    · rw [(tet_other (by simp)).2, hol_fix_mu hr (by omega) le_rfl]
      exact mu_last hr (by omega) h0 _
    · rw [(tet_other (by simp)).1]; exact .of_eq (hpolN p)

end Glue

/-! ### Solutions of the gluing equations -/

section Solution

variable {A : Type*} [CommRing A] {s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ} {v : Fin (n + 1) → Aˣ}

/-- The segment variables of shape parameters are not `1`, over any ring. -/
theorem isUnit_segVal_sub_one (h : w.Mixed one p) (hs : ∀ y, ¬ w.Removed y → IsShape (s y))
    (hx : w.Param one p (fun y => s y 0) v) {i : ℕ} (h1 : 1 ≤ i) (hi : i < p.val) :
    IsUnit (segVal p v i - 1) := by
  have hone := h.one_val
  have hin : i < n + 1 := by omega
  have ho : one ≤ ⟨i, hin⟩ := Fin.le_def.2 (by rw [hone]; exact h1)
  have hp : (⟨i, hin⟩ : Fin (n + 1)) < p := Fin.lt_def.2 hi
  have e : segVal p v i = v ⟨i, hin⟩ := segVal_of_lt v hp
  have h2 := (hs _ ((isTet_iff h _).1 (.inr (.inl ⟨_, ho, hp, rfl⟩)))).one
  have h3 : s (w.S ⟨i, hin⟩) 0 = pw (w.letter ⟨i, hin⟩) (v ⟨i, hin⟩)⁻¹ := hx.south _ ho hp
  have h4 : IsUnit (1 - (s (w.S ⟨i, hin⟩) 0 : A)) := by rw [← h2]; exact Units.isUnit _
  rw [e]
  rw [h3] at h4
  revert h4
  cases w.letter ⟨i, hin⟩ <;> intro h4
  · change IsUnit (1 - ((v ⟨i, hin⟩)⁻¹⁻¹ : Aˣ) : A) at h4
    rw [inv_inv] at h4
    rw [← neg_sub]; exact h4.neg
  · change IsUnit (1 - ((v ⟨i, hin⟩)⁻¹ : Aˣ) : A) at h4
    have := (v ⟨i, hin⟩).isUnit.mul h4
    rwa [mul_sub, mul_one, Units.mul_inv] at this

/-- The segment variables of a solution of the gluing equations satisfy the recursion. -/
theorem isRec_of_shape [DecidablePred w.Removed] (h : w.Mixed one p) (hk : w.diagram.IsKnot)
    (hs : ∀ y, ¬ w.Removed y → IsShape (s y)) (hx : w.Param one p (fun y => s y 0) v)
    (hU : ∀ a : Arc p, w.edgeProd one p s (EdgeName.U a.1) = 1) : IsRec w.lt p.val (segVal p v) :=
  isRec_segVal v h (val_eq h hs hx) fun l => by
    rw [crit_eq_seg h s l]
    exact seg_eq_one h hk hs hx hU l.1 (Finset.mem_Ico.1 l.2).1 (Finset.mem_Ico.1 l.2).2

/-- **The representation is the holonomy of the glued tetrahedra.** Let the shape parameters `s`, given by the segment
variables `v`, solve the gluing equations of a 2-bridge knot, over any commutative ring. Take the flat cocycle `c` of
the labels `w.holonomy (segVal p v)` of the regions. There are points `V y k` of the projective line, for the ideal
vertices `k` of the tetrahedra `y`, so that

* the four points of a tetrahedron are in general position;
* their cross ratio is the shape parameter of the tetrahedron;
* the element of `c` at a face carries the three points of the face to the points on the other side, for every face
  pairing of the collapsed triangulation. -/
theorem exists_developingMap [DecidablePred w.Removed]
    [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)] (h : w.Mixed one p) (hk : w.diagram.IsKnot)
    (hs : ∀ y, ¬ w.Removed y → IsShape (s y)) (hx : w.Param one p (fun y => s y 0) v)
    (hU : ∀ a : Arc p, w.edgeProd one p s (EdgeName.U a.1) = 1) :
    ∃ (c : w.FlatCocycle (SL2 A)) (V : Fin (n + 1) × Fin 4 → Fin 4 → A × A),
      (∀ y z f g σ, w.Table one p y f z g σ → c.el y f = dehnEl w (w.holonomy (segVal p v)) one y f) ∧
      (∀ y, ¬ w.Removed y → ∀ k l, k ≠ l → IsUnit (dt (V y k) (V y l))) ∧
      (∀ y, ¬ w.Removed y → dt (V y 0) (V y 2) * dt (V y 1) (V y 3) =
        s y 0 * (dt (V y 0) (V y 3) * dt (V y 1) (V y 2))) ∧
      ∀ y z f g σ, ¬ w.Removed y → ¬ w.Removed z → w.diagram.Through cut (y, f) (z, g) σ →
        ∀ k, k ≠ f → SamePoint (SL2.act (c.el y f)⁻¹ (V y k)) (V z (σ k)) := by
  have h1 := h.one_val
  have h2 := h.p_val
  have h3 := Fin.lt_def.1 h.one_lt
  have hr := isRec_of_shape h hk hs hx hU
  have h0 : segVal p v p.val = 0 := segVal_p v
  obtain ⟨c, hc⟩ := exists_flatCocycle h (w.dehn_holonomy h2 (by omega) hr h0)
  refine ⟨c, w.dev (segVal p v), hc,
    fun y hy => dev_unit hr h (fun i a b => isUnit_segVal_sub_one h hs hx a b) hy,
    fun y hy => dev_shape hr h hx (fun i _ b => segVal_of_lt v b) hy, ?_⟩
  intro y z f g σ hy hz ht k hk'
  have huniq : ∀ {z z' : Fin (n + 1) × Fin 4} {g g' : Fin 4} {σ σ' : Fin 4 → Fin 4}, ¬ w.Removed z →
      ¬ w.Removed z' → w.diagram.Through cut (y, f) (z, g) σ → w.diagram.Through cut (y, f) (z', g') σ' →
      z = z' ∧ g = g' ∧ σ = σ' := by
    intro z z' g g' σ σ' a1 a2 a3 a4
    obtain ⟨a5, a6⟩ := Through.unique (p := (y, f)) (q := (z, g)) (q' := (z', g'))
      (w.collapsible (by omega)) hy a1 a2 a3 a4
    exact ⟨congrArg Prod.fst a5, congrArg Prod.snd a5, a6⟩
  rcases exists_table h ((isTet_iff h y).2 hy) f with ⟨z', g', σ', t⟩ | ⟨z', g', σ', t⟩
  · obtain ⟨rfl, rfl, rfl⟩ := huniq ((isTet_iff h _).1 (t.row h).2.1) hz (t.row h).2.2.1 ht
    rw [hc _ _ _ _ _ t]
    exact dev_glue hr h h0 t k hk'
  · -- The table has this gluing in the other direction.
    obtain ⟨τ, hτ1, hτ2⟩ := (t.row h).2.2.1.symm
    have hz' := (isTet_iff h _).1 (t.row h).1
    obtain ⟨rfl, rfl, rfl⟩ := huniq hz' hz hτ1 ht
    have hinj : Function.Injective σ' := Function.LeftInverse.injective hτ2
    obtain ⟨k', rfl⟩ := Finite.injective_iff_surjective.1 hinj k
    have hk2 : k' ≠ g' := fun e => hk' (by rw [e, t.map_face])
    -- Crossing back gives the inverse element.
    have hback : c.el y f = (c.el z' g')⁻¹ := by
      obtain ⟨l, hl1, hl2⟩ : ∃ l : Fin 4, l ≠ k' ∧ l ≠ g' :=
        (by decide : ∀ a b : Fin 4, ∃ l, l ≠ a ∧ l ≠ b) k' g'
      have he : ¬ (s(k', l) : Sym2 (Fin 4)).IsDiag := fun e => hl1 (Sym2.mk_isDiag_iff.1 e).symm
      have he2 : g' ∉ (s(k', l) : Sym2 (Fin 4)) := fun e => by
        rcases Sym2.mem_iff.1 e with e | e
        · exact hk2 e.symm
        · exact hl2 e.symm
      have b1 := c.flat z' y g' f σ' hz' hy (t.row h).2.2.1 _ he he2
      have b2 := c.flat y z' f g' τ hy hz' hτ1 (Sym2.map σ' s(k', l))
        (fun e => he ((Sym2.isDiag_map hinj).1 e)) (fun e => by
          rw [Sym2.map_pair_eq, Sym2.mem_iff, ← t.map_face] at e
          rcases e with e | e
          · exact hk2 (hinj e).symm
          · exact hl2 (hinj e).symm)
      rw [Sym2.map_map, show τ ∘ σ' = id from funext hτ2, Sym2.map_id, ← b1, id, mul_assoc] at b2
      exact (inv_eq_of_mul_eq_one_right (mul_eq_left.1 b2)).symm
    rw [hback, inv_inv, hτ2]
    have := dev_glue hr h h0 t k' hk2
    rw [← hc _ _ _ _ _ t] at this
    have e := this.symm.act (c.el z' g')
    rw [← act_mul, mul_inv_cancel, map_one] at e
    exact e

end Solution

end Word

end QOU.Core.OctahedralGluing
