import MathlibExt.TileIntegral.DegreeTransvection

/-!
# From a cell to two transvections

`DegreeLocal` and `DegreeTransvection` go from two transvections at a crossing to a cell. Here is the way back.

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

/-- The first mixed sequence of a cell. -/
def mu (a : ℕ) : R := e.b a * ∑ i ∈ range a, ((e.p i * e.lb i * (e.b i * e.b (i + 1))⁻¹ : Rˣ) : R)

/-- The second mixed sequence of a cell. -/
def ka (a : ℕ) : R := e.t a * ∑ i ∈ Ico a k, ((e.q i * e.lt i * (e.t i * e.t (i + 1))⁻¹ : Rˣ) : R)

theorem mu_step (a : ℕ) : (e.b a * e.mu (a + 1) - e.b (a + 1) * e.mu a : R) = e.p a * e.lb a := by
  have : (e.b a * e.b (a + 1) * (e.p a * e.lb a * (e.b a * e.b (a + 1))⁻¹ : Rˣ) : R) = e.p a * e.lb a := by
    rw [← Units.val_mul, ← Units.val_mul, ← Units.val_mul, mul_comm, inv_mul_cancel_right]
  rw [mu, mu, sum_range_succ, ← this]; ring

theorem ka_step {a : ℕ} (h : a < k) : (e.t a * e.ka (a + 1) - e.t (a + 1) * e.ka a : R) = -(e.q a * e.lt a) := by
  have : (e.t a * e.t (a + 1) * (e.q a * e.lt a * (e.t a * e.t (a + 1))⁻¹ : Rˣ) : R) = e.q a * e.lt a := by
    rw [← Units.val_mul, ← Units.val_mul, ← Units.val_mul, mul_comm, inv_mul_cancel_right]
  rw [ka, ka, sum_eq_sum_Ico_succ_bot h, ← this]; ring

theorem mu_zero : e.mu 0 = 0 := by simp [mu]

theorem ka_end : e.ka k = 0 := by simp [ka]

variable (ends : ∀ u ∈ [e.l, e.b, e.r, e.t], u 0 = 1 ∧ u k = 1)
include ends

/-- **The triangle of a cell is a sum of two products.** -/
theorem rank_two {i j : ℕ} (hij : i ≤ j) (hj : j ≤ k) : (e.Y i j : R) = e.b i * e.t j + e.mu i * e.ka j := by
  induction i generalizing j with
  | zero => rw [e.Yt j hj, (ends e.b (by simp)).1, mu_zero]; simp
  | succ i ih =>
    induction hj using Nat.decreasingInduction with
    | self => rw [e.Yb _ hij, (ends e.t (by simp)).2, ka_end]; simp
    | of_succ j hj ih' =>
      refine ucancel (e.Y i (j + 1)) ?_
      have h1 := e.hN i j (by omega) hj
      have h2 := ih (j := j) (by omega) hj.le
      have h3 := ih (j := j + 1) (by omega) hj
      have h4 := ih' (by omega)
      have h5 := e.mu_step i
      have h6 := e.ka_step hj
      simp only [Units.val_mul] at h1
      linear_combination -h1 + (e.Y (i + 1) (j + 1) : R) * h2 + (e.b i * e.t j + e.mu i * e.ka j) * h4 -
        (e.b (i + 1) * e.t j + e.mu (i + 1) * e.ka j) * h3 + (e.t j * e.ka (j + 1) - e.t (j + 1) * e.ka j : R) * h5 + (e.p i * e.lb i : R) * h6

theorem facG {a : ℕ} (h : a < k) : (e.r (a + 1) * e.l a - (e.b a * e.t (a + 1) + e.mu a * e.ka (a + 1)) : R) = e.q a * e.lb a := by
  refine ucancel (e.r a) ?_
  have h1 := e.hW a a le_rfl h
  rw [e.Wd a h, e.Yd a h.le, e.rank_two ends (Nat.le_succ a) h] at h1
  push_cast at h1
  linear_combination -h1

theorem facK {a : ℕ} (h : a < k) : (e.b a * e.t (a + 1) + e.mu a * e.ka (a + 1) - e.r a * e.l (a + 1) : R) = e.p a * e.lt a := by
  refine ucancel (e.r (a + 1)) ?_
  have h1 := e.hZ a (a + 1) a.lt_succ_self h
  rw [e.Zd a h, e.Yd (a + 1) h, e.rank_two ends (Nat.le_succ a) h] at h1
  push_cast at h1
  linear_combination -h1

theorem lr {a : ℕ} (h : a ≤ k) : (e.l a * e.r a : R) = e.b a * e.t a + e.mu a * e.ka a := by
  rw [← e.rank_two ends le_rfl h, e.Yd a h, Units.val_mul]

theorem polar {a : ℕ} (h : a < k) : (e.l a * e.r (a + 1) + e.l (a + 1) * e.r a : R) =
    e.b a * e.t (a + 1) + e.b (a + 1) * e.t a + e.mu a * e.ka (a + 1) + e.mu (a + 1) * e.ka a := by
  refine ucancel (e.Y a (a + 1)) ?_
  rw [e.rank_two ends (Nat.le_succ a) h]
  have h1 := e.facG ends h
  have h2 := e.facK ends h
  have h3 := e.mu_step a
  have h4 := e.ka_step h
  have h5 := e.lr ends h.le
  have h6 := e.lr ends h
  linear_combination (e.b a * e.t (a + 1) + e.mu a * e.ka (a + 1) - e.r a * e.l (a + 1) : R) * h1 + (e.q a * e.lb a : R) * h2 +
    (e.t a * e.ka (a + 1) - e.t (a + 1) * e.ka a : R) * h3 + (e.p a * e.lb a : R) * h4 + (e.l (a + 1) * e.r (a + 1) : R) * h5 +
    (e.b a * e.t a + e.mu a * e.ka a) * h6

/-- **The chain of a cell.** -/
def toLocal : Local R k where
  l := e.l
  b := e.b
  r := e.r
  t := e.t
  μ := e.mu
  κ := e.ka
  P₁ a := (e.r a)⁻¹ * (e.b a * e.q a - e.ka a * e.p a)
  P₂ a := (e.r a)⁻¹ * (e.t a * e.p a + e.mu a * e.q a)
  lb := e.lb
  lt := e.lt
  br := e.br
  tr := e.tr
  p := e.p
  q := e.q
  ends := ends
  lr a h := e.lr ends h
  eb a h := by
    refine ucancel (e.r a) ?_
    have i := (e.r a).mul_inv
    linear_combination (e.b (a + 1) : R) * e.lr ends h.le - (e.b a : R) * e.polar ends h + (e.b a : R) * e.facG ends h - e.ka a * e.mu_step a - (e.lb a * (e.b a * e.q a - e.ka a * e.p a) : R) * i
  et a h := by
    refine ucancel (e.r a) ?_
    have i := (e.r a).mul_inv
    linear_combination (e.t (a + 1) : R) * e.lr ends h.le + (e.t a : R) * e.facK ends h - e.mu a * e.ka_step h - (e.lt a * (e.t a * e.p a + e.mu a * e.q a) : R) * i
  eμ a h := by
    refine ucancel (e.r a) ?_
    have i := (e.r a).mul_inv
    linear_combination e.mu (a + 1) * e.lr ends h.le + (e.t a : R) * e.mu_step a + e.mu a * e.facG ends h - e.mu a * e.polar ends h - (e.lb a * (e.t a * e.p a + e.mu a * e.q a) : R) * i
  eκ a h := by
    refine ucancel (e.r a) ?_
    have i := (e.r a).mul_inv
    linear_combination e.ka (a + 1) * e.lr ends h.le + (e.b a : R) * e.ka_step h + e.ka a * e.facK ends h + (e.lt a * (e.b a * e.q a - e.ka a * e.p a) : R) * i
  hbr a h := by
    refine ucancel (e.p a) ?_
    have h1 := e.hZ a k h le_rfl
    rw [e.Zk a h, e.Yb a h.le, e.Yb (a + 1) h] at h1
    push_cast at h1
    linear_combination (e.l a : R) * h1 - (e.b (a + 1) : R) * e.lr ends h.le + (e.b a : R) * e.facK ends h + e.ka a * e.mu_step a + (e.b a : R) * e.polar ends h
  htr a h := by
    refine ucancel (e.q a) ?_
    have h1 := e.hW 0 a (Nat.zero_le _) h
    rw [e.W0 a h, e.Yt a h.le, e.Yt (a + 1) h] at h1
    push_cast at h1
    linear_combination (e.l a : R) * h1 - (e.t (a + 1) : R) * e.lr ends h.le + (e.t a : R) * e.facG ends h + e.mu a * e.ka_step h
  hp a h := by
    refine ucancel (e.r a) ?_
    have i := (e.r a).mul_inv
    linear_combination (e.p a : R) * e.lr ends h.le - (e.b a * (e.t a * e.p a + e.mu a * e.q a) - e.mu a * (e.b a * e.q a - e.ka a * e.p a) : R) * i
  hq a h := by
    refine ucancel (e.r a) ?_
    have i := (e.r a).mul_inv
    linear_combination (e.q a : R) * e.lr ends h.le - (e.t a * (e.b a * e.q a - e.ka a * e.p a) + e.ka a * (e.t a * e.p a + e.mu a * e.q a) : R) * i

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
    ends := fun u hu => by
      obtain ⟨h1, h2, h3, h4⟩ : (L.l 0 = 1 ∧ L.l k = 1) ∧ (L.b 0 = 1 ∧ L.b k = 1) ∧ (L.r 0 = 1 ∧ L.r k = 1) ∧ (L.t 0 = 1 ∧ L.t k = 1) :=
        ⟨L.ends _ (by simp), L.ends _ (by simp), L.ends _ (by simp), L.ends _ (by simp)⟩
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hu
      rcases hu with rfl | rfl | rfl | rfl <;> simp [rev, h1, h2, h3, h4]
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
      simp only [rev, rev', i1, Pi.neg_apply, Units.val_neg]
      refine ucancel (L.l (k - 1 - a)) ?_
      linear_combination -(L.l (k - 1 - a + 1) : R) * L.hp _ i3 + L.P₂ (k - 1 - a) * L.eb _ i3 - L.P₁ (k - 1 - a) * L.eμ _ i3
    hq := fun a h => by
      obtain ⟨i1, i2, i3⟩ := e a h
      simp only [rev, rev', i1, Pi.neg_apply, Units.val_neg]
      refine ucancel (L.l (k - 1 - a)) ?_
      linear_combination -(L.l (k - 1 - a + 1) : R) * L.hq _ i3 + L.P₁ (k - 1 - a) * L.et _ i3 + L.P₂ (k - 1 - a) * L.eκ _ i3 }

/-! ## The maps of the four regions -/

variable (L : Local R k)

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

variable (h0 : L.μ 0 * L.κ 0 = 0)

theorem lead_g {a : ℕ} : lead (L.toMatrices h0).g a = L.l a := by
  rw [toMatrices, lead_diag, prod_range_div, (L.ends L.l (by simp)).1, div_one]

/-- The pairings of a diagonal map follow a sequence with the right steps. -/
theorem pair_seq {x P : ℕ → R} {u s : ℕ → R} {v : ℕ → Rˣ} (hx : ∀ a, x a = (v a / L.l a : Rˣ)) (hu : ∀ a, u a = (L.l a)⁻¹ * P a)
    (hs : ∀ a < k, L.l a * s (a + 1) = L.l (a + 1) * s a + v a * P a) {a : ℕ} (ha : a ≤ k) :
    L.l a * (pair (L.toMatrices h0).g x u a + s 0) = s a := by
  induction a with
  | zero => rw [pair_zero, (L.ends L.l (by simp)).1]; simp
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
  simpa [(L.ends L.b (by simp)).1] using L.pair_seq h0 (x := (L.toMatrices h0).ξ) (u := (L.toMatrices h0).p) (s := fun a => (L.b a : R)) (fun _ => rfl) (fun _ => rfl) L.eb ha

theorem pair_ηm {a : ℕ} (ha : a ≤ k) : L.l a * (pair (L.toMatrices h0).g (L.toMatrices h0).η (L.toMatrices h0).m a + 1) = L.t a := by
  simpa [(L.ends L.t (by simp)).1] using L.pair_seq h0 (x := (L.toMatrices h0).η) (u := (L.toMatrices h0).m) (s := fun a => (L.t a : R)) (fun _ => rfl) (fun _ => rfl) L.et ha

theorem μ_eq {a : ℕ} (ha : a ≤ k) : (L.toMatrices h0).μ a = L.μ a := by
  rw [Matrices.μ, lead_g, ← L.pair_seq h0 (s := L.μ) (fun _ => rfl) (fun _ => rfl) L.eμ ha]
  simp only [toMatrices, sub_neg_eq_add]

theorem κ_eq {a : ℕ} (ha : a ≤ k) : (L.toMatrices h0).κ a = L.κ a := by
  have h := L.pair_seq h0 (s := fun a => -L.κ a) (x := (L.toMatrices h0).η) (u := (L.toMatrices h0).p) (fun _ => rfl) (fun _ => rfl)
    (fun a ha => by linear_combination -L.eκ a ha) ha
  rw [Matrices.κ, lead_g, show (L.toMatrices h0).d = L.κ 0 from rfl]
  linear_combination -h

theorem isUnit_g (a : ℕ) : IsUnit (lead (L.toMatrices h0).g a) := by rw [lead_g]; exact Units.isUnit _

theorem lead_gb {a : ℕ} (ha : a ≤ k) : lead (L.toMatrices h0).gb a = L.b a := by
  rw [Matrices.gb, lead_add _ _ (L.isUnit_g h0 a), lead_g, add_comm, L.pair_ξp h0 ha]

theorem lead_gt {a : ℕ} (ha : a ≤ k) : lead (L.toMatrices h0).gt a = L.t a := by
  rw [Matrices.gt, lead_add _ _ (L.isUnit_g h0 a), lead_g, add_comm, L.pair_ηm h0 ha]

theorem lead_gr {a : ℕ} (ha : a ≤ k) : lead (L.toMatrices h0).gr a = L.r a := by
  have hb : IsUnit (lead (L.toMatrices h0).gb a) := by rw [L.lead_gb h0 ha]; exact Units.isUnit _
  refine ucancel (L.l a) ?_
  rw [L.lr a ha, Matrices.gr, lead_add _ _ hb, L.lead_gb h0 ha]
  have e' := pair_add (L.toMatrices h0).ξ ((L.toMatrices h0).η + (L.toMatrices h0).d • (L.toMatrices h0).ξ) (L.toMatrices h0).p
    ((L.toMatrices h0).m + (L.toMatrices h0).c • (L.toMatrices h0).p) (L.isUnit_g h0 a) hb
  rw [← Matrices.gb] at e'
  simp only [pair_add_right (g := (L.toMatrices h0).g), pair_smul_right (g := (L.toMatrices h0).g), pair_add_left (g := (L.toMatrices h0).g),
    pair_smul_left (g := (L.toMatrices h0).g)] at e'
  have h1 := L.pair_ξp h0 ha
  have h2 := L.pair_ηm h0 ha
  have h3 := L.μ_eq h0 ha
  have h4 := L.κ_eq h0 ha
  rw [Matrices.μ, lead_g] at h3
  rw [Matrices.κ, lead_g] at h4
  rw [← h1, ← h2, ← h3, ← h4]
  linear_combination (L.l a : R) ^ 2 * e' + (L.l a : R) ^ 2 * (1 + pair (L.toMatrices h0).g (L.toMatrices h0).ξ (L.toMatrices h0).p a) * (L.toMatrices h0).cd

/-- The coordinate of the covector of the second strand on the right. -/
theorem cov_br {a : ℕ} (ha : a < k) : lead (L.toMatrices h0).gb a *
    cov (L.toMatrices h0).gb ((L.toMatrices h0).η + (L.toMatrices h0).d • (L.toMatrices h0).ξ) a = L.br a := by
  have hb : IsUnit (lead (L.toMatrices h0).gb a) := by rw [L.lead_gb h0 ha.le]; exact Units.isUnit _
  have e := cov_add (L.toMatrices h0).ξ ((L.toMatrices h0).η + (L.toMatrices h0).d • (L.toMatrices h0).ξ) (L.toMatrices h0).p (L.isUnit_g h0 a) hb
  rw [← Matrices.gb, cov_add_left _ _ (g := (L.toMatrices h0).g), cov_smul_left, pair_add_left, pair_smul_left] at e
  have c1 : (L.l a * cov (L.toMatrices h0).g (L.toMatrices h0).ξ a : R) = L.lb a := by
    rw [toMatrices, cov_diag, ← Units.val_mul, mul_div_cancel]
  have c2 : (L.l a * cov (L.toMatrices h0).g (L.toMatrices h0).η a : R) = L.lt a := by
    rw [toMatrices, cov_diag, ← Units.val_mul, mul_div_cancel]
  refine ucancel (L.l a) ?_
  have h1 := L.pair_ξp h0 ha.le
  have h4 := L.κ_eq h0 ha.le
  rw [Matrices.κ, lead_g] at h4
  rw [L.hbr a ha, L.lead_gb h0 ha.le, ← c1, ← c2, ← h4, ← h1]
  linear_combination (L.l a : R) ^ 2 * e

/-- The coordinate of the covector of the first strand above. -/
theorem cov_tr {a : ℕ} (ha : a < k) : lead (L.toMatrices h0).gt a *
    cov (L.toMatrices h0).gt ((L.toMatrices h0).ξ + (L.toMatrices h0).c • (L.toMatrices h0).η) a = L.tr a := by
  have hb : IsUnit (lead (L.toMatrices h0).gt a) := by rw [L.lead_gt h0 ha.le]; exact Units.isUnit _
  have e := cov_add (L.toMatrices h0).η ((L.toMatrices h0).ξ + (L.toMatrices h0).c • (L.toMatrices h0).η) (L.toMatrices h0).m (L.isUnit_g h0 a) hb
  rw [← Matrices.gt, cov_add_left _ _ (g := (L.toMatrices h0).g), cov_smul_left, pair_add_left, pair_smul_left] at e
  have c1 : (L.l a * cov (L.toMatrices h0).g (L.toMatrices h0).ξ a : R) = L.lb a := by
    rw [toMatrices, cov_diag, ← Units.val_mul, mul_div_cancel]
  have c2 : (L.l a * cov (L.toMatrices h0).g (L.toMatrices h0).η a : R) = L.lt a := by
    rw [toMatrices, cov_diag, ← Units.val_mul, mul_div_cancel]
  refine ucancel (L.l a) ?_
  have h1 := L.pair_ηm h0 ha.le
  have h4 := L.μ_eq h0 ha.le
  rw [Matrices.μ, lead_g] at h4
  rw [L.htr a ha, L.lead_gt h0 ha.le, ← c1, ← c2, ← h4, ← h1]
  linear_combination (L.l a : R) ^ 2 * e

/-- The coordinates of the two strands on the left. -/
theorem cov_left (a : ℕ) : lead (L.toMatrices h0).g a * cov (L.toMatrices h0).g (L.toMatrices h0).ξ a = L.lb a ∧
    lead (L.toMatrices h0).g a * cov (L.toMatrices h0).g (L.toMatrices h0).η a = L.lt a := by
  rw [lead_g]; constructor <;> rw [toMatrices, cov_diag, ← Units.val_mul, mul_div_cancel]

end Values

end Local

end MathlibExt.TileIntegral.Degree
