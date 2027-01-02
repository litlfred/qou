import MathlibExt.TileIntegral.DegreeLocal

/-!
# The equations inside a crossing of degree `k` have only the known solutions

`DegreeSolution` shows that a cell at a crossing solves the equations inside the crossing. Here is the converse.

* `Inside`: the values of the states at one crossing, for four regions whose units are `1` at both ends, such that all tiles are good.
* `Inside.Y`: the triangle inside the crossing, which is known from the states.
* `Inside.total`: the sum over the passes, without any assumption on the equations.
* `Inside.toCell`: **if the equations inside the crossing hold, the values come from a cell.** The equations say that a triangle of units `L i j`, `i ≤ j`,
  has proportional rows, so `L i j` is a product `U i * V j`.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.TileIntegral.Degree

/-- A triangle with proportional rows is a sum of a function of the row and a function of the column. -/
theorem split_triangle {A : Type*} [AddCommGroup A] {k : ℕ} {L : ℕ → ℕ → A}
    (h : ∀ i j, i < j → j + 1 < k → L i j + L (i + 1) (j + 1) = L (i + 1) j + L i (j + 1)) {i j : ℕ} (hij : i ≤ j) (hj : j < k) :
    L i j = L i (k - 1) + (L 0 j - L 0 (k - 1)) := by
  induction i with
  | zero => abel
  | succ i ih =>
    rw [← sub_eq_iff_eq_add, ← sub_eq_zero]
    have key : ∀ m, j + m < k → L (i + 1) j - L i j = L (i + 1) (j + m) - L i (j + m) := fun m => by
      induction m with
      | zero => simp
      | succ m ihm =>
        intro hm
        have := h i (j + m) (by omega) (by omega)
        rw [ihm (by omega), ← add_assoc, sub_eq_sub_iff_add_eq_add, ← this]; abel
    have e := key (k - 1 - j) (by omega)
    rw [show j + (k - 1 - j) = k - 1 by omega, ih (by omega)] at e
    rw [sub_eq_iff_eq_add] at e
    rw [e]; abel

variable {R : Type*} [CommRing R]

/-- **The values of the states at one crossing.** -/
structure Inside (R : Type*) [CommRing R] (k : ℕ) where
  /-- The units of the region on the left. -/
  l : ℕ → Rˣ
  /-- The units of the region below. -/
  b : ℕ → Rˣ
  /-- The units of the region on the right. -/
  r : ℕ → Rˣ
  /-- The units of the region above. -/
  t : ℕ → Rˣ
  /-- The values of the quanta. -/
  N : ℕ → ℕ → Additive Rˣ
  ends : ∀ u ∈ [l, b, r, t], u 0 = 1 ∧ u k = 1
  out : ∀ a < k, outX k (fun a => Cell.chg l a - Cell.chg b a) N a = Cell.chg t a - Cell.chg r a
  uJ : ∀ i j, i ≤ j → j < k → IsUnit (1 - ((jj k (fun a => Cell.chg l a - Cell.chg b a) N i j).toMul : R))
  uQ : ∀ i j, i < j → j ≤ k → IsUnit (1 - ((rr k (fun a => Cell.chg b a - Cell.chg r a) N i j).toMul : R))
  uN : ∀ i j, i < j → j < k → IsUnit (1 - ((N i j).toMul : R))

namespace Inside

variable {k : ℕ} (e : Inside R k)

/-- The values of the incoming states of the first strand. -/
def x (a : ℕ) : Additive Rˣ := Cell.chg e.l a - Cell.chg e.b a

/-- The values of the incoming states of the second strand. -/
def y (a : ℕ) : Additive Rˣ := Cell.chg e.b a - Cell.chg e.r a

/-- The value of the first strand at a pass. -/
def J : ℕ → ℕ → Additive Rˣ := jj k e.x e.N

/-- The value of the second strand at a pass. -/
def Q : ℕ → ℕ → Additive Rˣ := rr k e.y e.N

/-- The triangle inside the crossing, in the additive group. -/
def Ya (i j : ℕ) : Additive Rˣ := .ofMul (e.l i) + .ofMul (e.r j) + ∑ m ∈ Ico i j, e.J i m

/-- **The triangle inside the crossing.** -/
def Y (i j : ℕ) : Rˣ := (e.Ya i j).toMul

theorem one {u : ℕ → Rˣ} (h : u ∈ [e.l, e.b, e.r, e.t]) : Additive.ofMul (u 0) = 0 ∧ Additive.ofMul (u k) = 0 := by
  rw [(e.ends u h).1, (e.ends u h).2]; exact ⟨rfl, rfl⟩

theorem Ya_diag (a : ℕ) : e.Ya a a = .ofMul (e.l a) + .ofMul (e.r a) := by simp [Ya]

theorem Ya_succ {i j : ℕ} (h : i ≤ j) : e.Ya i (j + 1) + .ofMul (e.r j) = e.Ya i j + e.J i j + .ofMul (e.r (j + 1)) := by
  rw [Ya, Ya, sum_Ico_succ_top h]; abel

theorem J_step {i j : ℕ} (h : i < j) : e.J (i + 1) j = e.J i j + e.N i j := jj_step k e.x e.N h

theorem Q_step {i j : ℕ} (h : j < k) : e.Q i (j + 1) = e.Q i j + e.N i j := rr_step k e.y e.N h

theorem Ya_top {a : ℕ} (h : a ≤ k) : e.Ya 0 a = .ofMul (e.t a) := by
  have s0 : ∑ m ∈ range a, e.J 0 m = ∑ m ∈ range a, (Cell.chg e.t m - Cell.chg e.r m) := sum_congr rfl fun m hm =>
    (jj_zero k e.x e.N m).trans (e.out m ((mem_range.1 hm).trans_le h))
  rw [Ya, (e.one (u := e.l) (by simp)).1, ← range_eq_Ico, s0, sum_sub_distrib]
  have s : ∀ u : ℕ → Rˣ, ∑ m ∈ range a, Cell.chg u m = Additive.ofMul (u a) - Additive.ofMul (u 0) := fun u =>
    (sum_congr rfl fun _ _ => rfl).trans (sum_range_sub (fun m => (Additive.ofMul (u m) : Additive Rˣ)) a)
  rw [s, s, (e.one (u := e.t) (by simp)).1, (e.one (u := e.r) (by simp)).1]; abel

theorem Ya_bot {a : ℕ} (h : a ≤ k) : e.Ya a k = .ofMul (e.b a) := by
  induction h using Nat.decreasingInduction with
  | self => rw [Ya_diag, (e.one (u := e.l) (by simp)).2, (e.one (u := e.r) (by simp)).2, (e.one (u := e.b) (by simp)).2, add_zero]
  | of_succ a ha ih =>
    have s : ∑ m ∈ Ico a k, e.J a m = e.x a + ∑ m ∈ Ico (a + 1) k, e.J (a + 1) m := by
      rw [sum_eq_sum_Ico_succ_bot ha, sum_congr (s₁ := Ico (a + 1) k) rfl fun m hm => e.J_step (i := a) (j := m) (by have := mem_Ico.1 hm; omega),
        sum_add_distrib]
      simp only [J, jj, Ico_self, sum_empty, sub_zero]; abel
    rw [Ya] at ih
    rw [Ya, s, x, Cell.chg, Cell.chg, ofMul_div, ofMul_div, ← ih]; abel

theorem N_eq {i j : ℕ} (h : i < j) : e.N i j = e.Ya i j + e.Ya (i + 1) (j + 1) - e.Ya (i + 1) j - e.Ya i (j + 1) := by
  have h1 := e.Ya_succ h.le
  have h2 := e.Ya_succ (Nat.succ_le_of_lt h)
  rw [Nat.succ_eq_add_one, J_step _ h, ← eq_sub_iff_add_eq] at h2
  rw [← eq_sub_iff_add_eq] at h1
  rw [h1, h2]; abel

/-- The value of the second strand at a pass, from the triangle. -/
theorem Q_eq {i j : ℕ} (hij : i < j) (h : j ≤ k) : e.Q i j = .ofMul (e.r i) + e.Ya (i + 1) j - .ofMul (e.r (i + 1)) - e.Ya i j := by
  induction h using Nat.decreasingInduction with
  | self => rw [Q, rr_end, e.Ya_bot (by omega), e.Ya_bot (by omega), y, Cell.chg, Cell.chg, ofMul_div, ofMul_div]; abel
  | of_succ j hj ih =>
    have h1 := e.Q_step (i := i) (Nat.lt_of_succ_le hj)
    rw [ih (by omega), e.N_eq hij, ← sub_eq_iff_eq_add] at h1
    rw [← h1]; abel

/-- `1` minus the value of the first strand. -/
noncomputable def uj (i j : ℕ) : Rˣ := toU (1 - ((e.J i j).toMul : R))
/-- `1` minus the value of the second strand. -/
noncomputable def uq (i j : ℕ) : Rˣ := toU (1 - ((e.Q i j).toMul : R))
/-- `1` minus the value of the quanta. -/
noncomputable def un (i j : ℕ) : Rˣ := toU (1 - ((e.N i j).toMul : R))

/-- The differences along the second index. -/
noncomputable def W (i j : ℕ) : Rˣ := e.r (j + 1) * e.Y i j * e.uj i j
/-- The differences along the first index. -/
noncomputable def Z (i j : ℕ) : Rˣ := e.r (i + 1) * e.Y i j * e.uq i j

theorem val_add (a b : Additive Rˣ) : ((a + b).toMul : R) = a.toMul * b.toMul := Units.val_mul _ _

theorem W_val {i j : ℕ} (h : i ≤ j) (hj : j < k) : (e.W i j : R) = e.r (j + 1) * e.Y i j - e.r j * e.Y i (j + 1) := by
  have h1 := congrArg (fun a : Additive Rˣ => (a.toMul : R)) (e.Ya_succ h)
  simp only [val_add, toMul_ofMul] at h1
  rw [W, Units.val_mul, Units.val_mul, uj, show (toU (1 - ((e.J i j).toMul : R)) : R) = _ from toU_val (e.uJ i j h hj)]
  simp only [Y]; linear_combination h1

theorem Z_val {i j : ℕ} (h : i < j) (hj : j ≤ k) : (e.Z i j : R) = e.r (i + 1) * e.Y i j - e.r i * e.Y (i + 1) j := by
  have h1 : e.Q i j + .ofMul (e.r (i + 1)) + e.Ya i j = .ofMul (e.r i) + e.Ya (i + 1) j := by rw [e.Q_eq h hj]; abel
  have h1 := congrArg (fun a : Additive Rˣ => (a.toMul : R)) h1
  simp only [val_add, toMul_ofMul] at h1
  rw [Z, Units.val_mul, Units.val_mul, uq, show (toU (1 - ((e.Q i j).toMul : R)) : R) = _ from toU_val (e.uQ i j h hj)]
  simp only [Y]; linear_combination -h1

/-- **The triangle of the equations inside the crossing**: the differences of the quanta for `i < j`, and the product of two differences for
`i = j`. -/
noncomputable def L (i j : ℕ) : Additive Rˣ :=
  if i = j then .ofMul (e.W j j) + .ofMul (e.Z j (j + 1)) - .ofMul (e.r j) - .ofMul (e.r (j + 1))
  else .ofMul (e.un i j) + e.Ya (i + 1) j + e.Ya i (j + 1)

theorem L_val {i j : ℕ} (h : i < j) (hj : j < k) :
    ((e.L i j).toMul : R) = e.Y (i + 1) j * e.Y i (j + 1) - e.Y i j * e.Y (i + 1) (j + 1) := by
  have h1 : e.N i j + e.Ya (i + 1) j + e.Ya i (j + 1) = e.Ya i j + e.Ya (i + 1) (j + 1) := by rw [e.N_eq h]; abel
  have h1 := congrArg (fun a : Additive Rˣ => (a.toMul : R)) h1
  simp only [val_add] at h1
  rw [L, ite_eq_right h.ne, val_add, val_add, toMul_ofMul, un, toU_val (e.uN i j h hj)]
  simp only [Y]; linear_combination -h1

/-- The equations inside the crossing. -/
def Solved : Prop := ∀ i j, i < j → j + 1 < k → e.L i j + e.L (i + 1) (j + 1) = e.L (i + 1) j + e.L i (j + 1)

/-- **If the equations inside the crossing hold, the values come from a cell.** -/
noncomputable def toCell (h : e.Solved) : Cell R k :=
  have uv : ∀ i j, i ≤ j → j < k → e.L i j = e.L i (k - 1) + (e.L 0 j - e.L 0 (k - 1)) := fun _ _ => split_triangle h
  have Yd : ∀ a, e.Y a a = e.l a * e.r a := fun a => congrArg Additive.toMul (e.Ya_diag a)
  have Yt : ∀ a ≤ k, e.Y 0 a = e.t a := fun a ha => congrArg Additive.toMul (e.Ya_top ha)
  have Yb : ∀ a ≤ k, e.Y a k = e.b a := fun a ha => congrArg Additive.toMul (e.Ya_bot ha)
  { l := e.l, b := e.b, r := e.r, t := e.t, Y := e.Y, W := e.W, Z := e.Z
    p := fun i => (e.L i (k - 1)).toMul
    q := fun j => e.W j j / e.r j
    lb := fun _ => 1
    lt := fun j => (e.L 0 j - e.L 0 (k - 1)).toMul / (e.W j j / e.r j)
    br := fun i => e.Z i k / (e.L i (k - 1)).toMul
    tr := fun j => e.W 0 j / (e.W j j / e.r j)
    r0 := (e.ends e.r (by simp)).1
    rk := (e.ends e.r (by simp)).2
    Yd := fun a _ => Yd a
    Yt := Yt
    Yb := Yb
    hW := fun _ _ => e.W_val
    hZ := fun _ _ => e.Z_val
    hN := fun i j hij hj => by
      rw [← e.L_val hij hj, uv i j hij.le hj, mul_one, mul_div_cancel]; rfl
    W0 := fun j _ => (mul_div_cancel _ _).symm
    Wd := fun j _ => by rw [mul_one, mul_div_cancel]
    Zk := fun i _ => (mul_div_cancel _ _).symm
    Zd := fun i hi => Additive.ofMul.injective (by
      have h1 := uv i i le_rfl hi
      rw [L, ite_eq_left rfl, sub_eq_iff_eq_add, sub_eq_iff_eq_add, ← eq_sub_iff_add_eq'] at h1
      rw [h1]; simp only [ofMul_mul, ofMul_div, ofMul_toMul]; abel) }

theorem toCell_N (h : e.Solved) {i j : ℕ} (hij : i < j) : (e.toCell h).N i j = e.N i j := by
  rw [e.N_eq hij]
  change Additive.ofMul (e.Y i j * e.Y (i + 1) (j + 1) / (e.Y (i + 1) j * e.Y i (j + 1))) = _
  simp only [ofMul_mul, ofMul_div, Y, ofMul_toMul]; abel

/-- The quotient of the two sides of the equation at one pass, for the shifts `a`, `b`, `c`. -/
noncomputable def term (i j : ℕ) (a b c : ℤ) : Additive Rˣ :=
  a • .ofMul (e.uj i j) + b • .ofMul (e.uq i j) + c • .ofMul (e.un i j) -
    ((a + c) • .ofMul (e.uj (i + 1) j) + (b + c) • .ofMul (e.uq i (j + 1)) + (a • e.Q i j + b • e.J i j))

/-- A cell with the same regions and quanta has the same terms. -/
theorem term_eq (f : Cell R k) (hl : f.l = e.l) (hb : f.b = e.b) (hr : f.r = e.r) (hN : ∀ i j, i < j → j < k → f.N i j = e.N i j) {i j : ℕ}
    (hij : i < j) (hj : j < k) (a b c : ℤ) : f.term i j a b c = e.term i j a b c := by
  have sN : ∀ i j, i ≤ j → j < k → jj k f.x f.N i j = e.J i j := fun i j hij hj => by
    have h1 : f.x = e.x := by ext a; rw [Cell.x, x, hl, hb]
    rw [J, jj, jj, h1, sum_congr rfl fun l hl => hN j l (by have := mem_Ico.1 hl; omega) (mem_Ico.1 hl).2,
      sum_congr (s₁ := Ico i j) rfl fun a ha => hN a j (mem_Ico.1 ha).2 hj]
  have sQ : ∀ i j, i < j → j ≤ k → rr k f.y f.N i j = e.Q i j := fun i j hij hj => by
    have h1 : f.y = e.y := by ext a; rw [Cell.y, y, hb, hr]
    rw [Q, rr, rr, h1, sum_congr rfl fun l hl => hN i l (by have := mem_Ico.1 hl; omega) (mem_Ico.1 hl).2]
  obtain ⟨s1, s2, s3, s4, s5⟩ := f.shapes hij hj
  have j1 := (sN i j hij.le hj).symm.trans (f.jj_eq hij.le hj)
  have q1 := (sQ i j hij hj.le).symm.trans (f.rr_eq hij hj.le)
  have n1 : e.N i j = .ofMul (f.n i j) := (hN i j hij hj).symm
  have u1 : e.uj i j = f.W i j / (f.r (j + 1) * f.Y i j) := toU_eq (by rw [j1]; exact s1)
  have u2 : e.uq i j = f.Z i j / (f.r (i + 1) * f.Y i j) := toU_eq (by rw [q1]; exact s2)
  have u3 : e.un i j = f.p i * f.lb i * (f.q j * f.lt j) / (f.Y (i + 1) j * f.Y i (j + 1)) := toU_eq (by rw [n1]; exact s3)
  have u4 : e.uj (i + 1) j = f.W (i + 1) j / (f.r (j + 1) * f.Y (i + 1) j) := toU_eq (by rw [e.J_step hij, val_add, j1, n1]; exact s4)
  have u5 : e.uq i (j + 1) = f.Z i (j + 1) / (f.r (i + 1) * f.Y i (j + 1)) := toU_eq (by rw [e.Q_step hj, val_add, q1, n1]; exact s5)
  rw [term, u1, u2, u3, u4, u5, j1, q1]; rfl

/-- **The sum over the passes**: a term for the ends of the two strands and the triangle `L`. -/
theorem total (X X' : ℕ → ℤ) (M : ℕ → ℕ → ℤ) :
    ∑ j ∈ range k, ∑ i ∈ range j, e.term i j (jj k X M i j) (rr k X' M i j) (M i j) =
      ∑ j ∈ range k, (outX k X M j • Additive.ofMul (e.W 0 j) - jj k X M j j • (Additive.ofMul (e.W j j) - Additive.ofMul (e.r j)) +
        rr k X' M j (j + 1) • (Additive.ofMul (e.Z j (j + 1)) - Additive.ofMul (e.r (j + 1))) - X' j • Additive.ofMul (e.Z j k)) +
        ∑ j ∈ range k, ∑ i ∈ range j, M i j • e.L i j := by
  have h := telescope (A := Additive Rˣ) k (jj k X M) (rr k X' M) M (fun i j => .ofMul (e.W i j) - .ofMul (e.r i))
    (fun i j => .ofMul (e.Z i j) - .ofMul (e.r j)) 0 0 (fun i j h => jj_step k X M h) (fun i j _ h => rr_step k X' M h)
  have h' : ∀ j ∈ range k, (jj k X M 0 j • ((Additive.ofMul (e.W 0 j) - .ofMul (e.r 0) : Additive Rˣ) - (0 : ℕ → Additive Rˣ) j) -
      jj k X M j j • ((Additive.ofMul (e.W j j) - .ofMul (e.r j) : Additive Rˣ) - (0 : ℕ → Additive Rˣ) j) +
      rr k X' M j (j + 1) • ((Additive.ofMul (e.Z j (j + 1)) - .ofMul (e.r (j + 1)) : Additive Rˣ) - (0 : ℕ → Additive Rˣ) j) -
      rr k X' M j k • ((Additive.ofMul (e.Z j k) - .ofMul (e.r k) : Additive Rˣ) - (0 : ℕ → Additive Rˣ) j)) =
      outX k X M j • Additive.ofMul (e.W 0 j) - jj k X M j j • (Additive.ofMul (e.W j j) - Additive.ofMul (e.r j)) +
        rr k X' M j (j + 1) • (Additive.ofMul (e.Z j (j + 1)) - Additive.ofMul (e.r (j + 1))) - X' j • Additive.ofMul (e.Z j k) := fun j _ => by
    rw [jj_zero, rr_end, (e.one (u := e.r) (by simp)).1, (e.one (u := e.r) (by simp)).2]; simp
  rw [sum_congr rfl h'] at h
  rw [← h, ← sum_add_distrib]
  refine sum_congr rfl fun j hj => ?_
  rw [← sum_add_distrib]
  refine sum_congr rfl fun i hi => ?_
  have hi' := mem_range.1 hi
  have hj' := mem_range.1 hj
  have a1 := e.Ya_succ hi'.le
  have a2 := e.Q_eq hi' hj'.le
  rw [← eq_sub_iff_add_eq] at a1
  have a3 : e.J i j = e.Ya i (j + 1) + .ofMul (e.r j) - .ofMul (e.r (j + 1)) - e.Ya i j := by rw [a1]; abel
  simp only [term, a2, a3, L, hi'.ne, ite_false, W, Z, Y, ofMul_mul, ofMul_toMul, Pi.zero_apply]
  module

end Inside

end MathlibExt.TileIntegral.Degree
