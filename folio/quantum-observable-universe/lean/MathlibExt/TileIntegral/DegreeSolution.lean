import MathlibExt.TileIntegral.DegreeDiagram
import Mathlib.Algebra.BigOperators.Intervals

/-!
# Solutions of the equations of a link diagram with strands of degree `k`

Every region `u` has units `D u 0, …, D u k`, and its charges are the quotients `D u (a + 1) / D u a`. Every arc has units `Ξ 0, …, Ξ (k - 1)`.
A `Cell` is a list of bilinear relations between the units at one crossing. The charges inside the crossing come from a triangle `Y a b`,
`a ≤ b`, whose edges are the units of the four regions.

* `telescope`: the sum over the passes of a crossing is a boundary term.
* `Cell.total`: for a cell, the boundary term is the sum over the two outgoing arcs minus the sum over the two incoming arcs.
* `Solution.peak`: **a closed diagram with a cell at every crossing solves all equations of degree `k` at `q = 1`.**
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.TileIntegral.Degree

section Telescope

variable {A : Type*} [AddCommGroup A]

/-- A sum over the triangle `i < j < k`, in the two orders. -/
theorem sum_triangle' (k : ℕ) (f : ℕ → ℕ → A) :
    ∑ j ∈ range k, ∑ i ∈ range j, f i j = ∑ i ∈ range k, ∑ j ∈ Ico (i + 1) k, f i j := by
  refine sum_comm' fun j i => ?_
  simp only [mem_range, mem_Ico]; omega

/-- The sum over the passes of a crossing is a boundary term. -/
theorem telescope (k : ℕ) (J Q N : ℕ → ℕ → ℤ) (w z : ℕ → ℕ → A) (U V : ℕ → A)
    (hJ : ∀ i j, i < j → J (i + 1) j = J i j + N i j) (hQ : ∀ i j, i < j → j < k → Q i (j + 1) = Q i j + N i j) :
    ∑ j ∈ range k, ∑ i ∈ range j, (J i j • (w i j - w (i + 1) j) + Q i j • (z i j - z i (j + 1)) +
        N i j • (U i + V j - w (i + 1) j - z i (j + 1))) =
      ∑ j ∈ range k, (J 0 j • (w 0 j - V j) - J j j • (w j j - V j) + Q j (j + 1) • (z j (j + 1) - U j) - Q j k • (z j k - U j)) := by
  have h1 : ∀ j ∈ range k, ∀ i ∈ range j, J i j • (w i j - w (i + 1) j) + Q i j • (z i j - z i (j + 1)) +
      N i j • (U i + V j - w (i + 1) j - z i (j + 1)) =
      (J i j • (w i j - V j) - J (i + 1) j • (w (i + 1) j - V j)) + (Q i j • (z i j - U i) - Q i (j + 1) • (z i (j + 1) - U i)) := by
    intro j hj i hi
    rw [hJ i j (mem_range.1 hi), hQ i j (mem_range.1 hi) (mem_range.1 hj)]; module
  rw [sum_congr rfl fun j hj => sum_congr rfl (h1 j hj)]
  simp only [sum_add_distrib]
  rw [sum_triangle' k fun i j => Q i j • (z i j - U i) - Q i (j + 1) • (z i (j + 1) - U i), ← sum_add_distrib]
  refine sum_congr rfl fun j hj => ?_
  rw [sum_range_sub' (fun i => J i j • (w i j - V j)),
    sum_Ico_sub' (fun l => Q j l • (z j l - U j)) (mem_range.1 hj)]
  abel
where
  sum_Ico_sub' {m n : ℕ} (f : ℕ → A) (h : m < n) : ∑ i ∈ Ico (m + 1) n, (f i - f (i + 1)) = f (m + 1) - f n := by
    have := sum_Ico_sub f (Nat.succ_le_of_lt h)
    rw [← neg_inj, ← sum_neg_distrib]; simpa using this

/-- A sum over the passes as a sum over the triangle. -/
theorem sum_passes (k : ℕ) (f : ℕ → ℕ → A) :
    ∑ ij : {ij : Fin k × Fin k // ij.1 < ij.2}, f ij.1.1 ij.1.2 = ∑ j ∈ range k, ∑ i ∈ range j, f i j := by
  rw [sum_sigma']
  refine sum_bij (fun ij _ => ⟨(ij.1.2 : ℕ), (ij.1.1 : ℕ)⟩) ?_ ?_ ?_ ?_
  · rintro ⟨⟨i, j⟩, h⟩ _
    simp only [mem_sigma, mem_range]; exact ⟨j.2, h⟩
  · rintro ⟨⟨i, j⟩, h⟩ _ ⟨⟨i', j'⟩, h'⟩ _ e
    simp only [Sigma.mk.injEq, heq_eq_eq] at e
    exact Subtype.ext (Prod.ext (Fin.ext e.2) (Fin.ext e.1))
  · rintro ⟨j, i⟩ h
    simp only [mem_sigma, mem_range] at h
    exact ⟨⟨(⟨i, h.2.trans h.1⟩, ⟨j, h.1⟩), h.2⟩, mem_univ _, rfl⟩
  · intros; rfl

end Telescope

section Charges

variable {A : Type*} [AddCommGroup A] (k : ℕ) (x y : ℕ → A) (N : ℕ → ℕ → A)

theorem jj_step {i j : ℕ} (h : i < j) : jj k x N (i + 1) j = jj k x N i j + N i j := by
  rw [jj, jj, sum_eq_sum_Ico_succ_bot h]; abel

theorem rr_step {i j : ℕ} (h : j < k) : rr k y N i (j + 1) = rr k y N i j + N i j := by
  rw [rr, rr, sum_eq_sum_Ico_succ_bot h]; abel

theorem jj_zero (j : ℕ) : jj k x N 0 j = outX k x N j := by rw [jj, outX, range_eq_Ico]

theorem rr_end (i : ℕ) : rr k y N i k = y i := by simp [rr]

theorem jj_add_rr (j : ℕ) : jj k x N j j + rr k y N j (j + 1) = x j + y j := by simp [jj, rr]

end Charges

/-! ## The relations at one crossing -/

variable {R : Type*} [CommRing R]

/-- **The relations at one crossing.** `l`, `b`, `r`, `t` are the units of the four regions, `lb`, `br`, `lt`, `tr` those of the four arcs, each
named by the two regions beside it. The unit `W 0 0` and the unit `Z (k - 1) k` have no value: these two differences are in no equation, and they may
fail to be units. So `q 0` and `p (k - 1)` are free units. -/
structure Cell (R : Type*) [CommRing R] (k : ℕ) where
  /-- The units of the region on the left. -/
  l : ℕ → Rˣ
  /-- The units of the region below. -/
  b : ℕ → Rˣ
  /-- The units of the region on the right. -/
  r : ℕ → Rˣ
  /-- The units of the region above. -/
  t : ℕ → Rˣ
  /-- The triangle inside the crossing. -/
  Y : ℕ → ℕ → Rˣ
  /-- The differences along the second index. -/
  W : ℕ → ℕ → Rˣ
  /-- The differences along the first index. -/
  Z : ℕ → ℕ → Rˣ
  /-- An auxiliary unit of the second strand. -/
  p : ℕ → Rˣ
  /-- An auxiliary unit of the first strand. -/
  q : ℕ → Rˣ
  /-- The incoming arc of the first strand. -/
  lb : ℕ → Rˣ
  /-- The incoming arc of the second strand. -/
  br : ℕ → Rˣ
  /-- The outgoing arc of the second strand. -/
  lt : ℕ → Rˣ
  /-- The outgoing arc of the first strand. -/
  tr : ℕ → Rˣ
  Yd : ∀ a ≤ k, Y a a = l a * r a
  Yt : ∀ a ≤ k, Y 0 a = b 0 * t a
  Yb : ∀ a ≤ k, Y a k = b a * t k
  hW : ∀ i j, i ≤ j → 0 < j → j < k → (W i j : R) = r (j + 1) * Y i j - r j * Y i (j + 1)
  hZ : ∀ i j, i < j → i + 1 < k → j ≤ k → (Z i j : R) = r (i + 1) * Y i j - r i * Y (i + 1) j
  hN : ∀ i j, i < j → j < k → ((p i * lb i * (q j * lt j) : Rˣ) : R) = Y (i + 1) j * Y i (j + 1) - Y i j * Y (i + 1) (j + 1)
  W0 : ∀ j < k, W 0 j = r 0 * (q j * tr j)
  Wd : ∀ j < k, W j j = r j * (q j * lb j)
  Zk : ∀ i < k, Z i k = r k * (p i * br i)
  Zd : ∀ i < k, Z i (i + 1) = r (i + 1) * (p i * lt i)

namespace Cell

variable {k : ℕ} (e : Cell R k)

/-- The value of the quanta of a pass. -/
def n (i j : ℕ) : Rˣ := e.Y i j * e.Y (i + 1) (j + 1) / (e.Y (i + 1) j * e.Y i (j + 1))

/-- The charges of a region. -/
def chg (d : ℕ → Rˣ) (a : ℕ) : Additive Rˣ := .ofMul (d (a + 1) / d a)

/-- The quanta as an element of the additive group. -/
def N (i j : ℕ) : Additive Rˣ := .ofMul (e.n i j)

/-- The incoming states of the first strand. -/
def x (a : ℕ) : Additive Rˣ := chg e.l a - chg e.b a

/-- The incoming states of the second strand. -/
def y (a : ℕ) : Additive Rˣ := chg e.b a - chg e.r a

theorem jj_diag {j : ℕ} (h : j < k) : jj k e.x e.N j j = .ofMul (e.r j * e.Y j (j + 1) / (e.r (j + 1) * e.Y j j)) := by
  have s : ∑ l ∈ Ico (j + 1) k, e.N j l = .ofMul (e.Y (j + 1) k / e.Y j k) - .ofMul (e.Y (j + 1) (j + 1) / e.Y j (j + 1)) := by
    rw [← sum_Ico_sub (fun l => (Additive.ofMul (e.Y (j + 1) l / e.Y j l) : Additive Rˣ)) h]
    refine sum_congr rfl fun l _ => ?_
    simp only [N, n, ofMul_div, ofMul_mul]; abel
  rw [jj, s, e.Yb _ h, e.Yb _ h.le, e.Yd _ h, e.Yd _ h.le]
  simp only [x, chg, Ico_self, sum_empty, ofMul_div, ofMul_mul]; abel

/-- The value of the first strand at a pass. -/
theorem jj_eq {i j : ℕ} (hij : i ≤ j) (h : j < k) : jj k e.x e.N i j = .ofMul (e.r j * e.Y i (j + 1) / (e.r (j + 1) * e.Y i j)) := by
  induction hij using Nat.decreasingInduction with
  | self => exact e.jj_diag h
  | of_succ i hi ih =>
    have := jj_step k e.x e.N (Nat.lt_of_succ_le hi)
    rw [ih, ← sub_eq_iff_eq_add] at this
    rw [← this]; simp only [N, n, ofMul_div, ofMul_mul]; abel

/-- The value of the second strand at a pass. -/
theorem rr_eq {i j : ℕ} (hij : i < j) (h : j ≤ k) : rr k e.y e.N i j = .ofMul (e.r i * e.Y (i + 1) j / (e.r (i + 1) * e.Y i j)) := by
  induction h using Nat.decreasingInduction with
  | self =>
    rw [rr_end, e.Yb _ (by omega), e.Yb _ (by omega)]
    simp only [y, chg, ofMul_div, ofMul_mul]; abel
  | of_succ j hj ih =>
    have := rr_step k e.y e.N (i := i) (Nat.lt_of_succ_le hj)
    rw [ih (by omega), ← sub_eq_iff_eq_add] at this
    rw [← this]; simp only [N, n, ofMul_div, ofMul_mul]; abel

theorem outX_eq {a : ℕ} (h : a < k) : outX k e.x e.N a = chg e.t a - chg e.r a := by
  rw [← jj_zero, e.jj_eq (Nat.zero_le _) h, e.Yt _ h, e.Yt _ h.le]
  simp only [chg, ofMul_div, ofMul_mul]; abel

theorem outY_eq {a : ℕ} (h : a < k) : outY k e.y e.N a = chg e.l a - chg e.t a := by
  have h1 : outX k e.x e.N a + outY k e.y e.N a = e.x a + e.y a := by simp only [outX, outY]; abel
  rw [e.outX_eq h, ← eq_sub_iff_add_eq'] at h1
  rw [h1]; simp only [x, y]; abel

variable {i j : ℕ}

/-- `1 - j`, `1 - r`, `1 - n`, `1 - j n` and `1 - r n` are units at every pass. -/
theorem shapes (hij : i < j) (h : j < k) :
    (1 - ((e.r j * e.Y i (j + 1) / (e.r (j + 1) * e.Y i j) : Rˣ) : R) = (e.W i j / (e.r (j + 1) * e.Y i j) : Rˣ)) ∧
    (1 - ((e.r i * e.Y (i + 1) j / (e.r (i + 1) * e.Y i j) : Rˣ) : R) = (e.Z i j / (e.r (i + 1) * e.Y i j) : Rˣ)) ∧
    (1 - (e.n i j : R) = (e.p i * e.lb i * (e.q j * e.lt j) / (e.Y (i + 1) j * e.Y i (j + 1)) : Rˣ)) ∧
    (1 - ((e.r j * e.Y i (j + 1) / (e.r (j + 1) * e.Y i j) : Rˣ) : R) * e.n i j = (e.W (i + 1) j / (e.r (j + 1) * e.Y (i + 1) j) : Rˣ)) ∧
    (1 - ((e.r i * e.Y (i + 1) j / (e.r (i + 1) * e.Y i j) : Rˣ) : R) * e.n i j = (e.Z i (j + 1) / (e.r (i + 1) * e.Y i (j + 1)) : Rˣ)) := by
  have key : ∀ a b c : Rˣ, (c : R) = b - a → 1 - ((a / b : Rˣ) : R) = (c / b : Rˣ) := fun a b c hc => by
    rw [div_eq_mul_inv, div_eq_mul_inv, Units.val_mul, Units.val_mul, hc, sub_mul, Units.mul_inv]
  refine ⟨key _ _ _ (by rw [e.hW _ _ hij.le (by omega) h]; push_cast; ring), key _ _ _ (by rw [e.hZ _ _ hij (by omega) h.le]; push_cast; ring),
    key _ _ _ (by rw [e.hN _ _ hij h]; push_cast; ring), ?_, ?_⟩
  · rw [← Units.val_mul, show e.r j * e.Y i (j + 1) / (e.r (j + 1) * e.Y i j) * e.n i j =
      e.r j * e.Y (i + 1) (j + 1) / (e.r (j + 1) * e.Y (i + 1) j) from Additive.ofMul.injective (by
        simp only [n, ofMul_div, ofMul_mul]; abel)]
    exact key _ _ _ (by rw [e.hW _ _ hij (by omega) h]; push_cast; ring)
  · rw [← Units.val_mul, show e.r i * e.Y (i + 1) j / (e.r (i + 1) * e.Y i j) * e.n i j =
      e.r i * e.Y (i + 1) (j + 1) / (e.r (i + 1) * e.Y i (j + 1)) from Additive.ofMul.injective (by
        simp only [n, ofMul_div, ofMul_mul]; abel)]
    exact key _ _ _ (by rw [e.hZ _ _ (hij.trans j.lt_succ_self) (by omega) h]; push_cast; ring)

/-- The quotient of the two sides of the equation at one pass, for the shifts `a`, `b`, `c`. -/
def term (i j : ℕ) (a b c : ℤ) : Additive Rˣ := .ofMul
  ((e.W i j / (e.r (j + 1) * e.Y i j)) ^ a * (e.Z i j / (e.r (i + 1) * e.Y i j)) ^ b *
      (e.p i * e.lb i * (e.q j * e.lt j) / (e.Y (i + 1) j * e.Y i (j + 1))) ^ c /
    ((e.W (i + 1) j / (e.r (j + 1) * e.Y (i + 1) j)) ^ (a + c) * (e.Z i (j + 1) / (e.r (i + 1) * e.Y i (j + 1))) ^ (b + c) *
      ((e.r i * e.Y (i + 1) j / (e.r (i + 1) * e.Y i j)) ^ a * (e.r j * e.Y i (j + 1) / (e.r (j + 1) * e.Y i j)) ^ b)))

/-- **The sum over the passes of a cell**: outgoing arcs minus incoming arcs. -/
theorem total (X X' : ℕ → ℤ) (M : ℕ → ℕ → ℤ) :
    ∑ j ∈ range k, ∑ i ∈ range j, e.term i j (jj k X M i j) (rr k X' M i j) (M i j) =
      ∑ j ∈ range k, (outX k X M j • Additive.ofMul (e.tr j) + outY k X' M j • Additive.ofMul (e.lt j) -
        X j • Additive.ofMul (e.lb j) - X' j • Additive.ofMul (e.br j)) := by
  have h := telescope (A := Additive Rˣ) k (jj k X M) (rr k X' M) M (fun i j => .ofMul (e.W i j / e.r i)) (fun i j => .ofMul (e.Z i j / e.r j))
    (fun i => .ofMul (e.p i * e.lb i)) (fun j => .ofMul (e.q j * e.lt j)) (fun i j h => jj_step k X M h) (fun i j _ h => rr_step k X' M h)
  refine Eq.trans (sum_congr rfl fun j _ => sum_congr rfl fun i _ => ?_) (h.trans (sum_congr rfl fun j hj => ?_))
  · simp only [term, ofMul_div, ofMul_mul, ofMul_zpow]; module
  · have hj' := mem_range.1 hj
    have h1 := jj_add_rr k X X' M j
    have h2 : outX k X M j + outY k X' M j = X j + X' j := by simp only [outX, outY]; ring
    rw [e.W0 _ hj', e.Wd _ hj', e.Zk _ hj', e.Zd _ hj', jj_zero, rr_end, eq_sub_iff_add_eq'.2 h1, eq_sub_iff_add_eq'.2 h2]
    simp only [ofMul_div, ofMul_mul]; module

end Cell

/-! ## Diagrams -/

section Diagrams

variable {κ χ : Type*} {k : ℕ} {c : χ → Crossing κ}

/-- For the sign `-1` the units of a region are counted from the other end. -/
def flip (k : ℕ) (c : Crossing κ) (a : ℕ) : ℕ := if c.s = 1 then a else k - a

/-- **A solution of a diagram of degree `k`**: units `D u a` for the regions and `Ξ (u, v) a` for the arcs, and a cell at every crossing with
these units at its four regions and, up to one factor for each arc, at its four arcs. -/
structure Solution (k : ℕ) (c : χ → Crossing κ) (R : Type*) [CommRing R] where
  /-- The units of the regions. -/
  D : κ → ℕ → Rˣ
  /-- The units of the arcs. -/
  Ξ : κ × κ → ℕ → Rˣ
  /-- The relations at the crossings. -/
  cell : χ → Cell R k
  l : ∀ x a, (cell x).l a = D (c x).lft (flip k (c x) a)
  b : ∀ x a, (cell x).b a = D (c x).bot (flip k (c x) a)
  r : ∀ x a, (cell x).r a = D (c x).rgt (flip k (c x) a)
  t : ∀ x a, (cell x).t a = D (c x).top (flip k (c x) a)
  lb : ∀ x, ∃ z : Rˣ, ∀ a < k, (cell x).lb a = z * Ξ ((c x).lft, (c x).bot) (lab k (c x) a)
  br : ∀ x, ∃ z : Rˣ, ∀ a < k, (cell x).br a = z * Ξ ((c x).bot, (c x).rgt) (lab k (c x) a)
  lt : ∀ x, ∃ z : Rˣ, ∀ a < k, (cell x).lt a = z * Ξ ((c x).lft, (c x).top) (lab k (c x) a)
  tr : ∀ x, ∃ z : Rˣ, ∀ a < k, (cell x).tr a = z * Ξ ((c x).top, (c x).rgt) (lab k (c x) a)

namespace Solution

variable (S : Solution k c R)

/-- The charges of the regions. -/
def w (u : κ) : ℕ → Additive Rˣ := Cell.chg (S.D u)

theorem chg_eq (x : χ) {a : ℕ} (h : a < k) (u : κ) :
    Cell.chg (fun a => S.D u (flip k (c x) a)) a = ((c x).s : ℤ) • S.w u (lab k (c x) a) := by
  rcases Int.units_eq_one_or (c x).s with hs | hs
  · simp [Cell.chg, flip, lab, hs, w]
  · have h1 : k - a = k - 1 - a + 1 := by omega
    have h2 : k - (a + 1) = k - 1 - a := by omega
    have h3 : ¬ ((-1 : ℤˣ) = 1) := by decide
    simp only [Cell.chg, flip, lab, hs, h3, ite_false, w, h1, h2, ofMul_div, Units.val_neg, Units.val_one, neg_zsmul, one_zsmul]; abel

theorem chg_sub (x : χ) {a : ℕ} (h : a < k) (d d' : ℕ → Rˣ) (u v : κ) (hd : ∀ a, d a = S.D u (flip k (c x) a))
    (hd' : ∀ a, d' a = S.D v (flip k (c x) a)) : Cell.chg d a - Cell.chg d' a = ((c x).s : ℤ) • arc k (c x) S.w u v a := by
  rw [funext hd, funext hd', S.chg_eq x h, S.chg_eq x h, arc, zsmul_sub]

/-- The quanta at the crossings. -/
def quanta (x : χ) (i j : ℕ) : Additive Rˣ := ((c x).s : ℤ) • (S.cell x).N i j

theorem s_sq (s : ℤˣ) : (s : ℤ) * s = 1 := by rcases Int.units_eq_one_or s with h | h <;> simp [h]

theorem smul_smul' (s : ℤˣ) (a : Additive Rˣ) : (s : ℤ) • (s : ℤ) • a = a := by rw [← mul_zsmul, s_sq, one_zsmul]

theorem jj_cell (x : χ) {i j : ℕ} (h : j < k) :
    jj k (arc k (c x) S.w (c x).lft (c x).bot) (S.quanta x) i j = ((c x).s : ℤ) • jj k (S.cell x).x (S.cell x).N i j := by
  have := S.chg_sub x h _ _ _ _ (S.l x) (S.b x)
  simp only [jj, quanta, sum_zsmul, Cell.x, this, zsmul_add, zsmul_sub, smul_smul']

theorem rr_cell (x : χ) {i j : ℕ} (h : i < k) :
    rr k (arc k (c x) S.w (c x).bot (c x).rgt) (S.quanta x) i j = ((c x).s : ℤ) • rr k (S.cell x).y (S.cell x).N i j := by
  have := S.chg_sub x h _ _ _ _ (S.b x) (S.r x)
  simp only [rr, quanta, sum_zsmul, Cell.y, this, zsmul_sub, smul_smul']

/-- **The charges of a solution are states of the diagram.** -/
def states : States k c (Additive Rˣ) := ⟨(S.w, S.quanta), fun x a ha => by
  have h1 := S.chg_sub x ha _ _ _ _ (S.l x) (S.b x)
  have h2 := S.chg_sub x ha _ _ _ _ (S.b x) (S.r x)
  have h3 := S.chg_sub x ha _ _ _ _ (S.t x) (S.r x)
  have h4 := S.chg_sub x ha _ _ _ _ (S.l x) (S.t x)
  have h5 := (S.cell x).outX_eq ha
  have h6 := (S.cell x).outY_eq ha
  rw [h3] at h5
  rw [h4] at h6
  constructor
  · rw [← smul_smul' (c x).s (arc _ _ _ (c x).top _ a), ← h5]
    simp only [outX, quanta, sum_zsmul, Cell.x, h1, zsmul_add, zsmul_sub, smul_smul']
  · rw [← smul_smul' (c x).s (arc _ _ _ (c x).lft (c x).top a), ← h6]
    simp only [outY, quanta, sum_zsmul, Cell.y, h2, zsmul_add, zsmul_sub, smul_smul']⟩

variable [Fintype χ]

omit [Fintype χ] in
theorem val_smul (x : PassIndex χ k) (a : Additive Rˣ) : val c x (((c x.1).s : ℤ) • a) = a.toMul := by
  rw [val, toMul_zsmul, ← zpow_mul, s_sq, zpow_one]

omit [Fintype χ] in
theorem val_j (x : PassIndex χ k) : val c x (passJ S.states x) = (S.cell x.1).r x.2.1.2 * (S.cell x.1).Y x.2.1.1 (x.2.1.2 + 1) /
    ((S.cell x.1).r (x.2.1.2 + 1) * (S.cell x.1).Y x.2.1.1 x.2.1.2) := by
  rw [show passJ S.states x = _ from S.jj_cell x.1 x.2.1.2.2, val_smul, (S.cell x.1).jj_eq (le_of_lt x.2.2) x.2.1.2.2]; rfl

omit [Fintype χ] in
theorem val_r (x : PassIndex χ k) : val c x (passR S.states x) = (S.cell x.1).r x.2.1.1 * (S.cell x.1).Y (x.2.1.1 + 1) x.2.1.2 /
    ((S.cell x.1).r (x.2.1.1 + 1) * (S.cell x.1).Y x.2.1.1 x.2.1.2) := by
  rw [show passR S.states x = _ from S.rr_cell x.1 x.2.1.1.2, val_smul, (S.cell x.1).rr_eq x.2.2 (le_of_lt x.2.1.2.2)]; rfl

omit [Fintype χ] in
theorem val_n (x : PassIndex χ k) : val c x (passN S.states x) = (S.cell x.1).n x.2.1.1 x.2.1.2 := by
  rw [show passN S.states x = ((c x.1).s : ℤ) • (S.cell x.1).N x.2.1.1 x.2.1.2 from rfl, val_smul]; rfl

omit [Fintype χ] in
/-- At a solution the five tiles of every pass are good. -/
theorem good : GoodPoint S.states where
  j x := by rw [val_j, ((S.cell x.1).shapes x.2.2 x.2.1.2.2).1]; exact Units.isUnit _
  r x := by rw [val_r, ((S.cell x.1).shapes x.2.2 x.2.1.2.2).2.1]; exact Units.isUnit _
  n x := by rw [val_n, ((S.cell x.1).shapes x.2.2 x.2.1.2.2).2.2.1]; exact Units.isUnit _
  jn x := by rw [val_j, val_n, ((S.cell x.1).shapes x.2.2 x.2.1.2.2).2.2.2.1]; exact Units.isUnit _
  rn x := by rw [val_r, val_n, ((S.cell x.1).shapes x.2.2 x.2.1.2.2).2.2.2.2]; exact Units.isUnit _

omit [Fintype χ] in
theorem sum_lab {A : Type*} [AddCommGroup A] (x : χ) (f : ℕ → A) : ∑ a ∈ range k, f (lab k (c x) a) = ∑ a ∈ range k, f a := by
  rcases Int.units_eq_one_or (c x).s with hs | hs
  · simp [lab, hs]
  · have h3 : ¬ ((-1 : ℤˣ) = 1) := by decide
    simp only [lab, hs, h3, ite_false]; exact sum_range_reflect f k

/-- **A closed diagram with a solution**: the charges `D u (a + 1) / D u a` solve all equations of degree `k` at `q = 1`. -/
theorem peak (hc : Closed c) {m : States k c ℤ} (hm : KeepsColours m) : DegreePeak S.good m := by
  rw [degree_peak_iff, ← div_eq_one, ← prod_div_distrib, Fintype.prod_prod_type]
  let g : κ × κ → Additive Rˣ := fun e => ∑ a ∈ range k, (m.1.1 e.1 a - m.1.1 e.2 a) • Additive.ofMul (S.Ξ e a)
  have key : ∀ x, Additive.ofMul (∏ ij, ((S.good.pass (x, ij)).j' ^ passJ m (x, ij) * (S.good.pass (x, ij)).r' ^ passR m (x, ij) *
      (S.good.pass (x, ij)).n' ^ passN m (x, ij) / ((S.good.pass (x, ij)).jn' ^ (passJ m (x, ij) + passN m (x, ij)) *
        (S.good.pass (x, ij)).rn' ^ (passR m (x, ij) + passN m (x, ij)) *
        ((S.good.pass (x, ij)).r ^ passJ m (x, ij) * (S.good.pass (x, ij)).j ^ passR m (x, ij))))) =
      g ((c x).top, (c x).rgt) + g ((c x).lft, (c x).top) - g ((c x).lft, (c x).bot) - g ((c x).bot, (c x).rgt) := by
    intro x
    have h := (S.cell x).total (arc k (c x) m.1.1 (c x).lft (c x).bot) (arc k (c x) m.1.1 (c x).bot (c x).rgt) (m.1.2 x)
    rw [← sum_passes k fun i j => (S.cell x).term i j (jj k (arc k (c x) m.1.1 (c x).lft (c x).bot) (m.1.2 x) i j)
      (rr k (arc k (c x) m.1.1 (c x).bot (c x).rgt) (m.1.2 x) i j) (m.1.2 x i j)] at h
    rw [ofMul_prod]
    refine Eq.trans (sum_congr rfl fun ij _ => ?_) (h.trans ?_)
    · obtain ⟨s1, s2, s3, s4, s5⟩ := (S.cell x).shapes ij.2 ij.1.2.2
      have e1 : (S.good.pass (x, ij)).j = _ := S.val_j (x, ij)
      have e2 : (S.good.pass (x, ij)).r = _ := S.val_r (x, ij)
      have e3 : (S.good.pass (x, ij)).n = _ := S.val_n (x, ij)
      have f1 := Units.ext ((S.good.pass (x, ij)).hj.trans (by rw [e1]; exact s1))
      have f2 := Units.ext ((S.good.pass (x, ij)).hr.trans (by rw [e2]; exact s2))
      have f3 := Units.ext ((S.good.pass (x, ij)).hn.trans (by rw [e3]; exact s3))
      have f4 := Units.ext ((S.good.pass (x, ij)).hjn.trans (by rw [e1, e3]; exact s4))
      have f5 := Units.ext ((S.good.pass (x, ij)).hrn.trans (by rw [e2, e3]; exact s5))
      rw [f1, f2, f3, f4, f5, e1, e2]; rfl
    · have d : ∀ (u v : κ) (f : ℕ → Rˣ), (∃ z : Rˣ, ∀ a < k, f a = z * S.Ξ (u, v) (lab k (c x) a)) →
          ∑ a ∈ range k, arc k (c x) m.1.1 u v a • Additive.ofMul (f a) = g (u, v) := by
        rintro u v f ⟨z, hz⟩
        have h0 : ∑ a ∈ range k, arc k (c x) m.1.1 u v a = 0 :=
          (sum_lab (c := c) x fun a => m.1.1 u a - m.1.1 v a).trans (by rw [sum_sub_distrib, hm, hm, sub_self])
        rw [sum_congr rfl fun a ha => by rw [hz a (mem_range.1 ha), ofMul_mul, zsmul_add], sum_add_distrib,
          show ∑ a ∈ range k, arc k (c x) m.1.1 u v a • Additive.ofMul z = 0 from
            (map_sum (zmultiplesHom (Additive Rˣ) (Additive.ofMul z)) _ _).symm.trans (by rw [h0, map_zero]), zero_add]
        exact sum_lab (c := c) x fun a => (m.1.1 u a - m.1.1 v a) • Additive.ofMul (S.Ξ (u, v) a)
      rw [← d _ _ _ (S.lb x), ← d _ _ _ (S.br x), ← d _ _ _ (S.lt x), ← d _ _ _ (S.tr x), ← sum_add_distrib, ← sum_sub_distrib,
        ← sum_sub_distrib]
      refine sum_congr rfl fun a ha => ?_
      obtain ⟨o1, o2⟩ := m.2 x a (mem_range.1 ha)
      rw [o1, o2]
  refine Additive.ofMul.injective ?_
  rw [ofMul_prod, sum_congr rfl fun x _ => key x, ofMul_one]
  have h' := congrArg ((Multiset.sumAddMonoidHom (M := Additive Rˣ)).comp (Multiset.mapAddMonoidHom g)) hc
  rw [map_sum, map_sum] at h'
  simp only [AddMonoidHom.comp_apply, Multiset.coe_mapAddMonoidHom, Multiset.coe_sumAddMonoidHom, Multiset.insert_eq_cons, Multiset.map_cons,
    Multiset.map_singleton, Multiset.sum_cons, Multiset.sum_singleton] at h'
  simp only [sub_sub]
  rw [sum_sub_distrib, h', sub_self]

end Solution

end Diagrams

end MathlibExt.TileIntegral.Degree
