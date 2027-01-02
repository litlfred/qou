import MathlibExt.TileIntegral.DegreeTransvection

/-!
# From a cell to two pseudo-reflections

`DegreeLocal` and `DegreeTransvection` go from two maps `1 + v x` at a crossing to a cell. Here is the way back.

* `Cell.rank_two`: the triangle of a cell is `Y i j = b i * t j + μ i * κ j`.
* `Cell.toLocal`, `Local.reverse`: the chain of a cell, and the chain counted from the other end, for the sign `-1`.
* `Local.toMatrices`: the maps of the four regions of a chain, with a diagonal map for the region on the left. Their leading minors and the coordinates
  of the strands are the units of the chain.
-/

set_option autoImplicit false

open Finset MathlibExt.Elimination

namespace MathlibExt.TileIntegral.Degree

variable {R : Type*} [CommRing R] {k : ℕ}

theorem ucancel (u : Rˣ) {x y : R} (h : (u : R) * x = u * y) : x = y := u.isUnit.mul_left_cancel h

namespace Cell

variable (e : Cell R k)

/-- The vector of the second strand on the right. The last value is not a unit of the cell. -/
def pr (a : ℕ) : R := if a + 1 < k then e.p a else (e.b a * e.t k - e.r a * e.l (a + 1)) * (e.lt a)⁻¹

/-- The vector of the first strand on the right. The value at zero is not a unit of the cell. -/
def qr (a : ℕ) : R := if 0 < a then e.q a else (e.r (a + 1) * e.l a - e.b a * e.t (a + 1)) * (e.lb a)⁻¹

theorem pr_eq {a : ℕ} (h : a + 1 < k) : e.pr a = e.p a := ite_eq_left h

theorem qr_eq {a : ℕ} (h : 0 < a) : e.qr a = e.q a := ite_eq_left h

/-- The first mixed sequence of a cell. -/
def mu (a : ℕ) : R := e.b a * ∑ i ∈ range a, e.pr i * ((e.lb i * (e.b i * e.b (i + 1))⁻¹ : Rˣ) : R)

/-- The second mixed sequence of a cell. -/
def ka (a : ℕ) : R := e.t a * ∑ i ∈ Ico a k, e.qr i * ((e.lt i * (e.t i * e.t (i + 1))⁻¹ : Rˣ) : R)

theorem mu_step (a : ℕ) : (e.b a * e.mu (a + 1) - e.b (a + 1) * e.mu a : R) = e.pr a * e.lb a := by
  have : (e.b a * e.b (a + 1) * (e.lb a * (e.b a * e.b (a + 1))⁻¹ : Rˣ) : R) = e.lb a := by
    rw [← Units.val_mul, ← Units.val_mul, mul_comm, inv_mul_cancel_right]
  rw [mu, mu, sum_range_succ]; linear_combination e.pr a * this

theorem ka_step {a : ℕ} (h : a < k) : (e.t a * e.ka (a + 1) - e.t (a + 1) * e.ka a : R) = -(e.qr a * e.lt a) := by
  have : (e.t a * e.t (a + 1) * (e.lt a * (e.t a * e.t (a + 1))⁻¹ : Rˣ) : R) = e.lt a := by
    rw [← Units.val_mul, ← Units.val_mul, mul_comm, inv_mul_cancel_right]
  rw [ka, ka, sum_eq_sum_Ico_succ_bot h]; linear_combination -e.qr a * this

theorem mu_zero : e.mu 0 = 0 := by simp [mu]

theorem ka_end : e.ka k = 0 := by simp [ka]

/-- **The triangle of a cell is a sum of two products.** -/
theorem rank_two {i j : ℕ} (hij : i ≤ j) (hj : j ≤ k) : (e.Y i j : R) = e.b i * e.t j + e.mu i * e.ka j := by
  induction i generalizing j with
  | zero => rw [e.Yt j hj, mu_zero]; simp
  | succ i ih =>
    induction hj using Nat.decreasingInduction with
    | self => rw [e.Yb _ hij, ka_end]; simp
    | of_succ j hj ih' =>
      refine ucancel (e.Y i (j + 1)) ?_
      have h1 := e.hN i j (by omega) hj
      have h2 := ih (j := j) (by omega) hj.le
      have h3 := ih (j := j + 1) (by omega) hj
      have h4 := ih' (by omega)
      have h5 := e.mu_step i
      have h6 := e.ka_step hj
      rw [e.pr_eq (by omega)] at h5
      rw [e.qr_eq (by omega)] at h6
      simp only [Units.val_mul] at h1
      linear_combination -h1 + (e.Y (i + 1) (j + 1) : R) * h2 + (e.b i * e.t j + e.mu i * e.ka j) * h4 -
        (e.b (i + 1) * e.t j + e.mu (i + 1) * e.ka j) * h3 + (e.t j * e.ka (j + 1) - e.t (j + 1) * e.ka j : R) * h5 + (e.p i * e.lb i : R) * h6

theorem facG {a : ℕ} (h : a < k) : (e.r (a + 1) * e.l a - (e.b a * e.t (a + 1) + e.mu a * e.ka (a + 1)) : R) = e.qr a * e.lb a := by
  rcases Nat.eq_zero_or_pos a with rfl | h0
  · rw [qr, ite_eq_right (lt_irrefl 0), mul_assoc, Units.inv_mul, mu_zero]; ring
  rw [e.qr_eq h0]
  refine ucancel (e.r a) ?_
  have h1 := e.hW a a le_rfl h0 h
  rw [e.Wd a h, e.Yd a h.le, e.rank_two (Nat.le_succ a) h] at h1
  push_cast at h1
  linear_combination -h1

theorem facK {a : ℕ} (h : a < k) : (e.b a * e.t (a + 1) + e.mu a * e.ka (a + 1) - e.r a * e.l (a + 1) : R) = e.pr a * e.lt a := by
  by_cases hk : a + 1 < k
  swap
  · obtain rfl : k = a + 1 := by omega
    rw [pr, ite_eq_right hk, mul_assoc, Units.inv_mul, e.ka_end]; ring
  rw [e.pr_eq hk]
  refine ucancel (e.r (a + 1)) ?_
  have h1 := e.hZ a (a + 1) a.lt_succ_self hk h
  rw [e.Zd a h, e.Yd (a + 1) h, e.rank_two (Nat.le_succ a) h] at h1
  push_cast at h1
  linear_combination -h1

theorem lr {a : ℕ} (h : a ≤ k) : (e.l a * e.r a : R) = e.b a * e.t a + e.mu a * e.ka a := by
  rw [← e.rank_two le_rfl h, e.Yd a h, Units.val_mul]

theorem polar {a : ℕ} (h : a < k) : (e.l a * e.r (a + 1) + e.l (a + 1) * e.r a : R) =
    e.b a * e.t (a + 1) + e.b (a + 1) * e.t a + e.mu a * e.ka (a + 1) + e.mu (a + 1) * e.ka a := by
  refine ucancel (e.Y a (a + 1)) ?_
  rw [e.rank_two (Nat.le_succ a) h]
  have h1 := e.facG h
  have h2 := e.facK h
  have h3 := e.mu_step a
  have h4 := e.ka_step h
  have h5 := e.lr h.le
  have h6 := e.lr h
  linear_combination (e.b a * e.t (a + 1) + e.mu a * e.ka (a + 1) - e.r a * e.l (a + 1) : R) * h1 + (e.qr a * e.lb a : R) * h2 +
    (e.t a * e.ka (a + 1) - e.t (a + 1) * e.ka a : R) * h3 + (e.pr a * e.lb a : R) * h4 + (e.l (a + 1) * e.r (a + 1) : R) * h5 +
    (e.b a * e.t a + e.mu a * e.ka a) * h6

/-- **The chain of a cell.** -/
def toLocal : Local R k where
  l := e.l
  b := e.b
  r := e.r
  t := e.t
  μ := e.mu
  κ := e.ka
  P₁ a := (e.r a)⁻¹ * (e.b a * e.qr a - e.ka a * e.pr a)
  P₂ a := (e.r a)⁻¹ * (e.t a * e.pr a + e.mu a * e.qr a)
  lb := e.lb
  lt := e.lt
  br a := e.r k / e.t k * e.br a
  tr a := e.r 0 / e.b 0 * e.tr a
  p := e.pr
  q := e.qr
  lr a h := e.lr h
  eb a h := by
    refine ucancel (e.r a) ?_
    have i := (e.r a).mul_inv
    linear_combination (e.b (a + 1) : R) * e.lr h.le - (e.b a : R) * e.polar h + (e.b a : R) * e.facG h - e.ka a * e.mu_step a - (e.lb a * (e.b a * e.qr a - e.ka a * e.pr a) : R) * i
  et a h := by
    refine ucancel (e.r a) ?_
    have i := (e.r a).mul_inv
    linear_combination (e.t (a + 1) : R) * e.lr h.le + (e.t a : R) * e.facK h - e.mu a * e.ka_step h - (e.lt a * (e.t a * e.pr a + e.mu a * e.qr a) : R) * i
  eμ a h := by
    refine ucancel (e.r a) ?_
    have i := (e.r a).mul_inv
    linear_combination e.mu (a + 1) * e.lr h.le + (e.t a : R) * e.mu_step a + e.mu a * e.facG h - e.mu a * e.polar h - (e.lb a * (e.t a * e.pr a + e.mu a * e.qr a) : R) * i
  eκ a h := by
    refine ucancel (e.r a) ?_
    have i := (e.r a).mul_inv
    linear_combination e.ka (a + 1) * e.lr h.le + (e.b a : R) * e.ka_step h + e.ka a * e.facK h + (e.lt a * (e.b a * e.qr a - e.ka a * e.pr a) : R) * i
  hbr a h := by
    have u : ((e.t k : R) * (e.r k / e.t k * e.br a : Rˣ)) = e.r k * e.br a := by rw [← Units.val_mul, ← mul_assoc, mul_div_cancel, Units.val_mul]
    refine ucancel (e.t k) ?_
    by_cases hk : a + 1 < k
    · refine ucancel (e.p a) ?_
      have h1 := e.hZ a k h hk le_rfl
      rw [e.Zk a h, e.Yb a h.le, e.Yb (a + 1) h] at h1
      push_cast at h1
      have k1 := e.facK h
      have k2 := e.mu_step a
      rw [e.pr_eq hk] at k1 k2
      linear_combination (e.p a * e.l a : R) * u + (e.l a : R) * h1 + (e.t k : R) * (-(e.b (a + 1) : R) * e.lr h.le + (e.b a : R) * k1 + e.ka a * k2 + (e.b a : R) * e.polar h)
    · obtain rfl : k = a + 1 := by omega
      have h1 : e.r (a + 1) * (e.p a * e.br a) = e.r (a + 1) * (e.p a * e.lt a) := (e.Zk a h).symm.trans (e.Zd a h)
      rw [mul_left_cancel (mul_left_cancel h1)] at u ⊢
      have k1 := e.facG h
      have k2 := e.ka_step h
      rw [e.ka_end] at k1 k2
      linear_combination (e.l a : R) * u + (e.lt a : R) * k1 + (e.lb a : R) * k2
  htr a h := by
    have u : ((e.b 0 : R) * (e.r 0 / e.b 0 * e.tr a : Rˣ)) = e.r 0 * e.tr a := by rw [← Units.val_mul, ← mul_assoc, mul_div_cancel, Units.val_mul]
    refine ucancel (e.b 0) ?_
    rcases Nat.eq_zero_or_pos a with rfl | h0
    · have h1 : e.r 0 * (e.q 0 * e.tr 0) = e.r 0 * (e.q 0 * e.lb 0) := (e.W0 0 h).symm.trans (e.Wd 0 h)
      rw [mul_left_cancel (mul_left_cancel h1)] at u ⊢
      have k1 := e.lr h.le
      rw [e.mu_zero] at k1 ⊢
      linear_combination (e.l 0 : R) * u + (e.lb 0 : R) * k1
    · refine ucancel (e.q a) ?_
      have h1 := e.hW 0 a (Nat.zero_le _) h0 h
      rw [e.W0 a h, e.Yt a h.le, e.Yt (a + 1) h] at h1
      push_cast at h1
      have k1 := e.facG h
      have k2 := e.ka_step h
      rw [e.qr_eq h0] at k1 k2
      linear_combination (e.q a * e.l a : R) * u + (e.l a : R) * h1 + (e.b 0 : R) * (-(e.t (a + 1) : R) * e.lr h.le + (e.t a : R) * k1 + e.mu a * k2)
  hp a h := by
    refine ucancel (e.r a) ?_
    have i := (e.r a).mul_inv
    linear_combination (e.pr a : R) * e.lr h.le - (e.b a * (e.t a * e.pr a + e.mu a * e.qr a) - e.mu a * (e.b a * e.qr a - e.ka a * e.pr a) : R) * i
  hq a h := by
    refine ucancel (e.r a) ?_
    have i := (e.r a).mul_inv
    linear_combination (e.qr a : R) * e.lr h.le - (e.t a * (e.b a * e.qr a - e.ka a * e.pr a) + e.ka a * (e.t a * e.pr a + e.mu a * e.qr a) : R) * i

end Cell

namespace Local

/-- **The chain counted from the other end.** -/
def reverse (L : Local R k) : Local R k :=
  have e : ∀ a < k, k - a = k - 1 - a + 1 ∧ k - (a + 1) = k - 1 - a ∧ k - 1 - a < k := fun a h => ⟨by omega, by omega, by omega⟩
  { l := rev k L.l
    b := rev k L.b
    r := rev k L.r
    t := rev k L.t
    μ := rev k L.μ
    κ := rev k L.κ
    P₁ := rev' k (-L.P₁)
    P₂ := rev' k (-L.P₂)
    lb := rev' k L.lb
    lt := rev' k L.lt
    br := rev' k L.br
    tr := rev' k L.tr
    p := rev' k (-L.p)
    q := rev' k (-L.q)
    lr := fun a _ => L.lr (k - a) (by omega)
    eb := fun a h => by
      obtain ⟨i1, i2, i3⟩ := e a h
      simp only [rev, rev', i1, i2, Pi.neg_apply]; linear_combination -L.eb _ i3
    et := fun a h => by
      obtain ⟨i1, i2, i3⟩ := e a h
      simp only [rev, rev', i1, i2, Pi.neg_apply]; linear_combination -L.et _ i3
    eμ := fun a h => by
      obtain ⟨i1, i2, i3⟩ := e a h
      simp only [rev, rev', i1, i2, Pi.neg_apply]; linear_combination -L.eμ _ i3
    eκ := fun a h => by
      obtain ⟨i1, i2, i3⟩ := e a h
      simp only [rev, rev', i1, i2, Pi.neg_apply]; linear_combination -L.eκ _ i3
    hbr := fun a h => by
      obtain ⟨i1, i2, i3⟩ := e a h
      simp only [rev, rev', i1]
      refine ucancel (L.l (k - 1 - a)) ?_
      linear_combination (L.l (k - 1 - a + 1) : R) * L.hbr _ i3 - (L.lt (k - 1 - a) : R) * L.eb _ i3 - (L.lb (k - 1 - a) : R) * L.eκ _ i3
    htr := fun a h => by
      obtain ⟨i1, i2, i3⟩ := e a h
      simp only [rev, rev', i1]
      refine ucancel (L.l (k - 1 - a)) ?_
      linear_combination (L.l (k - 1 - a + 1) : R) * L.htr _ i3 - (L.lb (k - 1 - a) : R) * L.et _ i3 + (L.lt (k - 1 - a) : R) * L.eμ _ i3
    hp := fun a h => by
      obtain ⟨i1, i2, i3⟩ := e a h
      simp only [rev, rev', i1, Pi.neg_apply]
      refine ucancel (L.l (k - 1 - a)) ?_
      linear_combination -(L.l (k - 1 - a + 1) : R) * L.hp _ i3 + L.P₂ (k - 1 - a) * L.eb _ i3 - L.P₁ (k - 1 - a) * L.eμ _ i3
    hq := fun a h => by
      obtain ⟨i1, i2, i3⟩ := e a h
      simp only [rev, rev', i1, Pi.neg_apply]
      refine ucancel (L.l (k - 1 - a)) ?_
      linear_combination -(L.l (k - 1 - a + 1) : R) * L.hq _ i3 + L.P₁ (k - 1 - a) * L.et _ i3 + L.P₂ (k - 1 - a) * L.eκ _ i3 }

/-! ## The maps of the four regions -/

variable (L : Local R k)

/-- The units of the regions begin with one. -/
def Normal : Prop := L.l 0 = 1 ∧ L.b 0 = 1 ∧ L.t 0 = 1

/-- A diagonal map. -/
def diag (d : ℕ → R) (i j : ℕ) : R := if i = j then d i else 0

/-- **The maps of the four regions of a chain**, with a diagonal map for the region on the left. -/
def toMatrices (h0 : L.μ 0 * L.κ 0 = 0) : Matrices R k where
  g := diag fun a => (L.l (a + 1) / L.l a : Rˣ)
  ξ a := (L.lb a / L.l a : Rˣ)
  η a := (L.lt a / L.l a : Rˣ)
  p a := (L.l a)⁻¹ * L.P₁ a
  m a := (L.l a)⁻¹ * L.P₂ a
  c := -L.μ 0
  d := L.κ 0
  cd := by rw [neg_mul, h0, neg_zero]

theorem pair_zero_right {g : ℕ → ℕ → R} (x : ℕ → R) {a : ℕ} (y : ℕ → R) (hy : ∀ i < a, y i = 0) : pair g x y a = 0 := by
  rw [pair, show cut a y = 0 from funext fun i => hy i i.2, map_zero, map_zero]

theorem pair_zero_left {g : ℕ → ℕ → R} {x : ℕ → R} {a : ℕ} (y : ℕ → R) (hx : ∀ i < a, x i = 0) : pair g x y a = 0 := by
  rw [pair, dot_apply]; exact sum_eq_zero fun i _ => by rw [hx i i.2, zero_mul]

variable (d : ℕ → Rˣ)

theorem cov_diag (x : ℕ → R) (a : ℕ) : cov (diag fun a => (d a : R)) x a = x a := by
  rw [cov, pair_zero_right x (fun i => diag (fun a => (d a : R)) i a) fun i hi => ite_eq_right hi.ne, sub_zero]

theorem vec_diag (y : ℕ → R) (a : ℕ) : vec (diag fun a => (d a : R)) y a = y a := by
  rw [vec, pair_zero_left (x := diag (fun a => (d a : R)) a) y fun i hi => ite_eq_right hi.ne', sub_zero]

theorem lead_diag (a : ℕ) : lead (diag fun a => (d a : R)) a = (∏ i ∈ range a, d i : Rˣ) := by
  induction a with
  | zero => simp
  | succ a ih => rw [lead_succ (by rw [ih]; exact Units.isUnit _), ih, cov_diag, prod_range_succ, Units.val_mul]; simp [diag]

theorem pair_diag_succ (x y : ℕ → R) (a : ℕ) : (d a : R) * pair (diag fun a => (d a : R)) x y (a + 1) =
    d a * pair (diag fun a => (d a : R)) x y a + x a * y a := by
  have h := pair_succ x y (g := diag fun a => (d a : R)) (a := a) (by rw [lead_diag]; exact Units.isUnit _) (by rw [lead_diag]; exact Units.isUnit _)
  rw [cov_diag, cov_diag, vec_diag] at h
  simpa [diag] using h

section Values

variable (h0 : L.μ 0 * L.κ 0 = 0) (n : L.Normal)
include n

theorem lead_g {a : ℕ} : lead (L.toMatrices h0).g a = L.l a := by
  rw [toMatrices, lead_diag, prod_range_div, n.1, div_one]

/-- The pairings of a diagonal map follow a sequence with the right steps. -/
theorem pair_seq {x P : ℕ → R} {u s : ℕ → R} {v : ℕ → Rˣ} (hx : ∀ a, x a = (v a / L.l a : Rˣ)) (hu : ∀ a, u a = (L.l a)⁻¹ * P a)
    (hs : ∀ a < k, L.l a * s (a + 1) = L.l (a + 1) * s a + v a * P a) {a : ℕ} (ha : a ≤ k) :
    L.l a * (pair (L.toMatrices h0).g x u a + s 0) = s a := by
  induction a with
  | zero => rw [pair_zero, n.1]; simp
  | succ a ih =>
    have h1 := pair_diag_succ (fun a => L.l (a + 1) / L.l a) x u a
    have h2 := ih (by omega)
    have h3 := hs a (by omega)
    have h4 : (L.l a * (L.l (a + 1) / L.l a : Rˣ) : R) = L.l (a + 1) := by rw [← Units.val_mul, mul_div_cancel]
    have h5 : (L.l a * (v a / L.l a : Rˣ) : R) = v a := by rw [← Units.val_mul, mul_div_cancel]
    have h6 := (L.l a).mul_inv
    rw [hx a, hu a] at h1
    change ((L.l (a + 1) / L.l a : Rˣ) : R) * pair (L.toMatrices h0).g x u (a + 1) = _ * pair (L.toMatrices h0).g x u a + _ at h1
    refine ucancel (L.l a) ?_
    generalize ((L.l (a + 1) / L.l a : Rˣ) : R) = D at *
    generalize ((v a / L.l a : Rˣ) : R) = X at *
    linear_combination (L.l a : R) ^ 2 * h1 - (L.l a * pair (L.toMatrices h0).g x u (a + 1) - L.l a * pair (L.toMatrices h0).g x u a : R) * h4 +
      (L.l (a + 1) : R) * h2 - h3 + (L.l a * X * P a) * h6 + P a * h5

theorem pair_ξp {a : ℕ} (ha : a ≤ k) : L.l a * (pair (L.toMatrices h0).g (L.toMatrices h0).ξ (L.toMatrices h0).p a + 1) = L.b a := by
  simpa [n.2.1] using L.pair_seq h0 n (x := (L.toMatrices h0).ξ) (u := (L.toMatrices h0).p) (s := fun a => (L.b a : R)) (fun _ => rfl) (fun _ => rfl) L.eb ha

theorem pair_ηm {a : ℕ} (ha : a ≤ k) : L.l a * (pair (L.toMatrices h0).g (L.toMatrices h0).η (L.toMatrices h0).m a + 1) = L.t a := by
  simpa [n.2.2] using L.pair_seq h0 n (x := (L.toMatrices h0).η) (u := (L.toMatrices h0).m) (s := fun a => (L.t a : R)) (fun _ => rfl) (fun _ => rfl) L.et ha

theorem μ_eq {a : ℕ} (ha : a ≤ k) : (L.toMatrices h0).μ a = L.μ a := by
  rw [Matrices.μ, lead_g _ _ n, ← L.pair_seq h0 n (s := L.μ) (fun _ => rfl) (fun _ => rfl) L.eμ ha]
  simp only [toMatrices, sub_neg_eq_add]

theorem κ_eq {a : ℕ} (ha : a ≤ k) : (L.toMatrices h0).κ a = L.κ a := by
  have h := L.pair_seq h0 n (s := fun a => -L.κ a) (x := (L.toMatrices h0).η) (u := (L.toMatrices h0).p) (fun _ => rfl) (fun _ => rfl)
    (fun a ha => by linear_combination -L.eκ a ha) ha
  rw [Matrices.κ, lead_g _ _ n, show (L.toMatrices h0).d = L.κ 0 from rfl]
  linear_combination -h

theorem isUnit_g (a : ℕ) : IsUnit (lead (L.toMatrices h0).g a) := by rw [lead_g _ _ n]; exact Units.isUnit _

theorem lead_gb {a : ℕ} (ha : a ≤ k) : lead (L.toMatrices h0).gb a = L.b a := by
  rw [Matrices.gb, lead_add _ _ (L.isUnit_g h0 n a), lead_g _ _ n, add_comm, L.pair_ξp h0 n ha]

theorem lead_gt {a : ℕ} (ha : a ≤ k) : lead (L.toMatrices h0).gt a = L.t a := by
  rw [Matrices.gt, lead_add _ _ (L.isUnit_g h0 n a), lead_g _ _ n, add_comm, L.pair_ηm h0 n ha]

theorem lead_gr {a : ℕ} (ha : a ≤ k) : lead (L.toMatrices h0).gr a = L.r a := by
  have hb : IsUnit (lead (L.toMatrices h0).gb a) := by rw [L.lead_gb h0 n ha]; exact Units.isUnit _
  refine ucancel (L.l a) ?_
  rw [L.lr a ha, Matrices.gr, lead_add _ _ hb, L.lead_gb h0 n ha]
  have e' := pair_add (L.toMatrices h0).ξ ((L.toMatrices h0).η + (L.toMatrices h0).d • (L.toMatrices h0).ξ) (L.toMatrices h0).p
    ((L.toMatrices h0).m + (L.toMatrices h0).c • (L.toMatrices h0).p) (L.isUnit_g h0 n a) hb
  rw [← Matrices.gb] at e'
  simp only [pair_add_right (g := (L.toMatrices h0).g), pair_smul_right (g := (L.toMatrices h0).g), pair_add_left (g := (L.toMatrices h0).g),
    pair_smul_left (g := (L.toMatrices h0).g)] at e'
  have h1 := L.pair_ξp h0 n ha
  have h2 := L.pair_ηm h0 n ha
  have h3 := L.μ_eq h0 n ha
  have h4 := L.κ_eq h0 n ha
  rw [Matrices.μ, lead_g _ _ n] at h3
  rw [Matrices.κ, lead_g _ _ n] at h4
  rw [← h1, ← h2, ← h3, ← h4]
  linear_combination (L.l a : R) ^ 2 * e' + (L.l a : R) ^ 2 * (1 + pair (L.toMatrices h0).g (L.toMatrices h0).ξ (L.toMatrices h0).p a) * (L.toMatrices h0).cd

/-- The coordinate of the covector of the second strand on the right. -/
theorem cov_br {a : ℕ} (ha : a < k) : lead (L.toMatrices h0).gb a *
    cov (L.toMatrices h0).gb ((L.toMatrices h0).η + (L.toMatrices h0).d • (L.toMatrices h0).ξ) a = L.br a := by
  have hb : IsUnit (lead (L.toMatrices h0).gb a) := by rw [L.lead_gb h0 n ha.le]; exact Units.isUnit _
  have e := cov_add (L.toMatrices h0).ξ ((L.toMatrices h0).η + (L.toMatrices h0).d • (L.toMatrices h0).ξ) (L.toMatrices h0).p (L.isUnit_g h0 n a) hb
  rw [← Matrices.gb, cov_add_left _ _ (g := (L.toMatrices h0).g), cov_smul_left, pair_add_left, pair_smul_left] at e
  have c1 : (L.l a * cov (L.toMatrices h0).g (L.toMatrices h0).ξ a : R) = L.lb a := by
    rw [toMatrices, cov_diag, ← Units.val_mul, mul_div_cancel]
  have c2 : (L.l a * cov (L.toMatrices h0).g (L.toMatrices h0).η a : R) = L.lt a := by
    rw [toMatrices, cov_diag, ← Units.val_mul, mul_div_cancel]
  refine ucancel (L.l a) ?_
  have h1 := L.pair_ξp h0 n ha.le
  have h4 := L.κ_eq h0 n ha.le
  rw [Matrices.κ, lead_g _ _ n] at h4
  rw [L.hbr a ha, L.lead_gb h0 n ha.le, ← c1, ← c2, ← h4, ← h1]
  linear_combination (L.l a : R) ^ 2 * e

/-- The coordinate of the covector of the first strand above. -/
theorem cov_tr {a : ℕ} (ha : a < k) : lead (L.toMatrices h0).gt a *
    cov (L.toMatrices h0).gt ((L.toMatrices h0).ξ + (L.toMatrices h0).c • (L.toMatrices h0).η) a = L.tr a := by
  have hb : IsUnit (lead (L.toMatrices h0).gt a) := by rw [L.lead_gt h0 n ha.le]; exact Units.isUnit _
  have e := cov_add (L.toMatrices h0).η ((L.toMatrices h0).ξ + (L.toMatrices h0).c • (L.toMatrices h0).η) (L.toMatrices h0).m (L.isUnit_g h0 n a) hb
  rw [← Matrices.gt, cov_add_left _ _ (g := (L.toMatrices h0).g), cov_smul_left, pair_add_left, pair_smul_left] at e
  have c1 : (L.l a * cov (L.toMatrices h0).g (L.toMatrices h0).ξ a : R) = L.lb a := by
    rw [toMatrices, cov_diag, ← Units.val_mul, mul_div_cancel]
  have c2 : (L.l a * cov (L.toMatrices h0).g (L.toMatrices h0).η a : R) = L.lt a := by
    rw [toMatrices, cov_diag, ← Units.val_mul, mul_div_cancel]
  refine ucancel (L.l a) ?_
  have h1 := L.pair_ηm h0 n ha.le
  have h4 := L.μ_eq h0 n ha.le
  rw [Matrices.μ, lead_g _ _ n] at h4
  rw [L.htr a ha, L.lead_gt h0 n ha.le, ← c1, ← c2, ← h4, ← h1]
  linear_combination (L.l a : R) ^ 2 * e

/-- The coordinates of the two strands on the left. -/
theorem cov_left (a : ℕ) : lead (L.toMatrices h0).g a * cov (L.toMatrices h0).g (L.toMatrices h0).ξ a = L.lb a ∧
    lead (L.toMatrices h0).g a * cov (L.toMatrices h0).g (L.toMatrices h0).η a = L.lt a := by
  rw [lead_g _ _ n]; constructor <;> rw [toMatrices, cov_diag, ← Units.val_mul, mul_div_cancel]

end Values

end Local

end MathlibExt.TileIntegral.Degree
