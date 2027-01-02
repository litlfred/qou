import MathlibExt.TileIntegral.DegreeSolution

/-!
# A crossing of two pseudo-reflections

`Local` lists what elimination gives at a crossing where the two strands act by maps `1 + v x`: two sequences `μ`, `κ` with
`l r = b t + μ κ`, and the steps of `b`, `t`, `μ`, `κ`. From it we get a cell for both signs (`Local.cellPos`, `Local.cellNeg`).
-/

set_option autoImplicit false

namespace MathlibExt.TileIntegral.Degree

variable {R : Type*} [CommRing R]

/-- A chain of length `k`: units `l`, `b`, `r`, `t` for the four regions, two sequences `μ` and `κ`, and the coordinates `X₁`, `X₂` of the two
covectors and `P₁`, `P₂` of the two vectors after elimination. The units `lb`, `br`, `lt`, `tr` and the values `p`, `q` belong to the arcs. -/
structure Local (R : Type*) [CommRing R] (k : ℕ) where
  /-- The units of the region on the left. -/
  l : ℕ → Rˣ
  /-- The units of the region below. -/
  b : ℕ → Rˣ
  /-- The units of the region on the right. -/
  r : ℕ → Rˣ
  /-- The units of the region above. -/
  t : ℕ → Rˣ
  /-- The first mixed sequence. -/
  μ : ℕ → R
  /-- The second mixed sequence. -/
  κ : ℕ → R
  /-- The first vector. -/
  P₁ : ℕ → R
  /-- The second vector. -/
  P₂ : ℕ → R
  /-- The first covector, for the arc between left and below. -/
  lb : ℕ → Rˣ
  /-- The second covector, for the arc between left and above. -/
  lt : ℕ → Rˣ
  /-- The covector of the arc between below and right. -/
  br : ℕ → Rˣ
  /-- The covector of the arc between above and right. -/
  tr : ℕ → Rˣ
  /-- The vector of the arc between below and right. -/
  p : ℕ → R
  /-- The vector of the arc between above and right. -/
  q : ℕ → R
  lr : ∀ a ≤ k, (l a * r a : R) = b a * t a + μ a * κ a
  eb : ∀ a < k, (l a * b (a + 1) : R) = l (a + 1) * b a + lb a * P₁ a
  et : ∀ a < k, (l a * t (a + 1) : R) = l (a + 1) * t a + lt a * P₂ a
  eμ : ∀ a < k, l a * μ (a + 1) = l (a + 1) * μ a + lb a * P₂ a
  eκ : ∀ a < k, l a * κ (a + 1) = l (a + 1) * κ a - lt a * P₁ a
  hbr : ∀ a < k, (l a * br a : R) = b a * lt a + κ a * lb a
  htr : ∀ a < k, (l a * tr a : R) = t a * lb a - μ a * lt a
  hp : ∀ a < k, (l a * p a : R) = b a * P₂ a - μ a * P₁ a
  hq : ∀ a < k, (l a * q a : R) = t a * P₁ a + κ a * P₂ a

namespace Local

variable {k : ℕ} (L : Local R k)

theorem cancel {a : ℕ} {x y : R} (h : L.l a * x = L.l a * y) : x = y := (L.l a).isUnit.mul_left_cancel h

theorem cancel₂ {a a' : ℕ} {x y : R} (h : L.l a * L.l a' * x = L.l a * L.l a' * y) : x = y :=
  ((L.l a).isUnit.mul (L.l a').isUnit).mul_left_cancel h

variable {a : ℕ} (h : a < k)
include h

/-- The step of `l r`, which is not one of the steps of `Local`. -/
theorem polar : (L.l a * L.r (a + 1) + L.l (a + 1) * L.r a : R) =
    L.b a * L.t (a + 1) + L.b (a + 1) * L.t a + L.μ a * L.κ (a + 1) + L.μ (a + 1) * L.κ a := by
  refine L.cancel₂ (a := a) (a' := a + 1) ?_
  have h1 := L.lr a h.le
  have h2 := L.lr (a + 1) h
  have h3 := L.eb a h
  have h4 := L.et a h
  have h5 := L.eμ a h
  have h6 := L.eκ a h
  linear_combination (L.l (a+1) : R) ^ 2 * h1 + (L.l a : R) ^ 2 * h2 + (L.l a * L.t (a+1) : R) * h3 + (L.l (a+1) * L.b a + L.lb a * L.P₁ a : R) * h4 +
    (L.l a * L.κ (a+1)) * h5 + (L.l (a+1) * L.μ a + L.lb a * L.P₂ a) * h6 - (L.l (a+1) * L.b a : R) * h4 - (L.l (a+1) * L.t a : R) * h3 -
    (L.l (a+1) * L.μ a) * h6 - (L.l (a+1) * L.κ a) * h5

theorem facU : (L.b a * L.μ (a + 1) - L.b (a + 1) * L.μ a : R) = L.p a * L.lb a := by
  refine L.cancel (a := a) ?_
  linear_combination (L.b a : R) * L.eμ a h - L.μ a * L.eb a h - (L.lb a : R) * L.hp a h

theorem facV : (L.t a * L.κ (a + 1) - L.t (a + 1) * L.κ a : R) = -(L.q a * L.lt a) := by
  refine L.cancel (a := a) ?_
  linear_combination (L.t a : R) * L.eκ a h - L.κ a * L.et a h + (L.lt a : R) * L.hq a h

theorem facG : (L.r (a + 1) * L.l a - (L.b a * L.t (a + 1) + L.μ a * L.κ (a + 1)) : R) = L.q a * L.lb a := by
  refine L.cancel (a := a) ?_
  linear_combination (L.l a : R) * L.polar h + (L.t a : R) * L.eb a h + L.κ a * L.eμ a h - (L.l (a + 1) : R) * L.lr a h.le - (L.lb a : R) * L.hq a h

theorem facK : (L.b a * L.t (a + 1) + L.μ a * L.κ (a + 1) - L.r a * L.l (a + 1) : R) = L.p a * L.lt a := by
  refine L.cancel (a := a) ?_
  linear_combination (L.b a : R) * L.et a h + L.μ a * L.eκ a h - (L.l (a + 1) : R) * L.lr a h.le - (L.lt a : R) * L.hp a h

theorem facZ : (L.r (a + 1) * L.b a - L.r a * L.b (a + 1) : R) = L.p a * L.br a := by
  have e : (L.b a * L.q a : R) = L.r a * L.P₁ a + L.κ a * L.p a := L.cancel (a := a) (by
    linear_combination (L.b a : R) * L.hq a h - L.P₁ a * L.lr a h.le - L.κ a * L.hp a h)
  refine L.cancel (a := a) ?_
  linear_combination (L.b a : R) * (L.facG h + L.facK h) - (L.r a : R) * L.eb a h - (L.p a : R) * L.hbr a h + (L.lb a : R) * e

theorem facW : (L.r (a + 1) * L.t a - L.r a * L.t (a + 1) : R) = L.q a * L.tr a := by
  have e : (L.t a * L.p a : R) = L.r a * L.P₂ a - L.μ a * L.q a := L.cancel (a := a) (by
    linear_combination (L.t a : R) * L.hp a h - L.P₂ a * L.lr a h.le + L.μ a * L.hq a h)
  refine L.cancel (a := a) ?_
  linear_combination (L.t a : R) * (L.facG h + L.facK h) - (L.r a : R) * L.et a h - (L.q a : R) * L.htr a h + (L.lt a : R) * e

end Local

/-! ## From a chain to a cell -/

/-- A unit with the value `x`, if `x` is a unit. -/
noncomputable def toU : R → Rˣ := Function.invFun Units.val

theorem toU_val {x : R} (h : IsUnit x) : (toU x : R) = x := Function.invFun_eq h

theorem toU_eq {x : R} {u : Rˣ} (h : x = u) : toU x = u := Units.ext (by rw [toU_val (h ▸ u.isUnit), h])

/-- The triangle of a chain. -/
def tri (b t : ℕ → Rˣ) (μ κ : ℕ → R) (i j : ℕ) : R := b i * t j + μ i * κ j

/-- **The general position of a chain**: the values inside the triangle and their differences are units. -/
structure Generic (k : ℕ) (b r t : ℕ → Rˣ) (μ κ : ℕ → R) : Prop where
  Y : ∀ i j, i < j → j ≤ k → IsUnit (tri b t μ κ i j)
  W : ∀ i j, i < j → j < k → IsUnit (r (j + 1) * tri b t μ κ i j - r j * tri b t μ κ i (j + 1))
  Z : ∀ i j, i < j → i + 1 < k → j ≤ k → IsUnit (r (i + 1) * tri b t μ κ i j - r i * tri b t μ κ (i + 1) j)

/-- A chain with the factorisations of its differences gives a cell. The values `q 0` and `p (k - 1)` need not be units. -/
noncomputable def Cell.ofChain (k : ℕ) (l b r t : ℕ → Rˣ) (μ κ : ℕ → R) (p q : ℕ → R) (lb br lt tr : ℕ → Rˣ) (g : Generic k b r t μ κ)
    (hp : ∀ i, i + 1 < k → IsUnit (p i)) (hq : ∀ j, 0 < j → j < k → IsUnit (q j)) (hμ : μ 0 = 0) (hκ : κ k = 0)
    (lr : ∀ a ≤ k, (l a * r a : R) = tri b t μ κ a a)
    (hN : ∀ i j, i < k → j < k → (b i * μ (i + 1) - b (i + 1) * μ i : R) * (t j * κ (j + 1) - t (j + 1) * κ j : R) = -(p i * lb i * (q j * lt j)))
    (hG : ∀ a < k, (r (a + 1) * l a - tri b t μ κ a (a + 1) : R) = q a * lb a)
    (hK : ∀ a < k, (tri b t μ κ a (a + 1) - r a * l (a + 1) : R) = p a * lt a)
    (hZk : ∀ a < k, (r (a + 1) * b a - r a * b (a + 1) : R) = p a * br a)
    (hW0 : ∀ a < k, (r (a + 1) * t a - r a * t (a + 1) : R) = q a * tr a)
    (h0 : 0 < k → r 0 * lb 0 = b 0 * tr 0) (hk : ∀ i, i + 1 = k → r k * lt i = t k * br i) : Cell R k :=
  have Yt : ∀ a, tri b t μ κ 0 a = (b 0 * t a : Rˣ) := fun a => by simp [tri, hμ]
  have Yb : ∀ a, tri b t μ κ a k = (b a * t k : Rˣ) := fun a => by simp [tri, hκ]
  have uY : ∀ i j, i ≤ j → j ≤ k → (toU (tri b t μ κ i j) : R) = tri b t μ κ i j := fun i j hij hj => by
    rcases hij.eq_or_lt with rfl | h
    · exact toU_val (by rw [← lr i hj, ← Units.val_mul]; exact Units.isUnit _)
    · exact toU_val (g.Y i j h hj)
  have vp : ∀ i, i + 1 < k → (toU (p i) : R) = p i := fun i h => toU_val (hp i h)
  have vq : ∀ j, 0 < j → j < k → (toU (q j) : R) = q j := fun j h h' => toU_val (hq j h h')
  have dW : ∀ j, 0 < j → j < k → (r (j + 1) * tri b t μ κ j j - r j * tri b t μ κ j (j + 1) : R) = (r j * (toU (q j) * lb j) : Rˣ) := fun j h0 hj => by
    push_cast; rw [vq j h0 hj, ← hG j hj, ← lr j hj.le]; ring
  { l, b, r, t, lb, lt
    p := fun i => toU (p i)
    q := fun j => toU (q j)
    br := fun i => t k / r k * br i
    tr := fun j => b 0 / r 0 * tr j
    Y := fun i j => toU (tri b t μ κ i j)
    W := fun i j => if j = 0 then r 0 * (toU (q 0) * lb 0) else toU (r (j + 1) * tri b t μ κ i j - r j * tri b t μ κ i (j + 1))
    Z := fun i j => if i + 1 < k then toU (r (i + 1) * tri b t μ κ i j - r i * tri b t μ κ (i + 1) j) else r k * (toU (p i) * lt i)
    Yd := fun a ha => toU_eq (by rw [← lr a ha, Units.val_mul])
    Yt := fun a _ => toU_eq (Yt a)
    Yb := fun a _ => toU_eq (Yb a)
    hW := fun i j hij h0 hj => by
      rw [uY i j hij hj.le, uY i (j + 1) (by omega) hj, ite_eq_right h0.ne']
      rcases hij.eq_or_lt with rfl | h
      · exact toU_val (by rw [dW i h0 hj]; exact Units.isUnit _)
      · exact toU_val (g.W i j h hj)
    hZ := fun i j hij hi hj => by
      rw [uY i j hij.le hj, uY (i + 1) j hij hj, ite_eq_left hi]; exact toU_val (g.Z i j hij hi hj)
    hN := fun i j hij hj => by
      rw [uY i j hij.le hj.le, uY (i + 1) j hij hj.le, uY i (j + 1) (by omega) hj, uY (i + 1) (j + 1) (by omega) hj]
      push_cast
      rw [vp i (by omega), vq j (by omega) hj]
      have := hN i j (by omega) hj
      simp only [tri]; linear_combination this
    W0 := fun j hj => by
      have e : r 0 * (toU (q j) * (b 0 / r 0 * tr j)) = b 0 * (toU (q j) * tr j) := by
        rw [mul_left_comm, mul_div_cancel_left_assoc' , mul_left_comm]
      rw [e]
      rcases Nat.eq_zero_or_pos j with rfl | h
      · rw [ite_eq_left rfl, mul_left_comm, h0 hj, mul_left_comm]
      · rw [ite_eq_right h.ne']
        exact toU_eq (by rw [Yt, Yt]; push_cast; rw [vq j h hj, ← hW0 j hj]; ring)
    Wd := fun j hj => by
      rcases Nat.eq_zero_or_pos j with rfl | h
      · exact ite_eq_left rfl
      · rw [ite_eq_right h.ne']; exact toU_eq (dW j h hj)
    Zk := fun i hi => by
      have e : r k * (toU (p i) * (t k / r k * br i)) = t k * (toU (p i) * br i) := by
        rw [mul_left_comm, mul_div_cancel_left_assoc', mul_left_comm]
      rw [e]
      by_cases h : i + 1 < k
      · rw [ite_eq_left h]
        exact toU_eq (by rw [Yb, Yb]; push_cast; rw [vp i h, ← hZk i hi]; ring)
      · rw [ite_eq_right h, mul_left_comm, hk i (by omega), mul_left_comm]
    Zd := fun i hi => by
      by_cases h : i + 1 < k
      · rw [ite_eq_left h]
        exact toU_eq (by rw [← lr (i + 1) hi]; push_cast; rw [vp i h, ← hK i hi]; ring)
      · rw [ite_eq_right h, show i + 1 = k by omega] }
where
  mul_div_cancel_left_assoc' {x y z : Rˣ} : x * (y / x * z) = y * z := by rw [← mul_assoc, mul_div_cancel]

/-- The sequence counted from the other end. -/
def rev {A : Type*} (k : ℕ) (f : ℕ → A) (a : ℕ) : A := f (k - a)

/-- The steps of a sequence counted from the other end. -/
def rev' {A : Type*} (k : ℕ) (f : ℕ → A) (a : ℕ) : A := f (k - 1 - a)

namespace Local

variable {k : ℕ} (L : Local R k)

/-- The two strands on the right at the first step, if the first mixed sequence begins with zero. -/
theorem corner₀ (hμ : L.μ 0 = 0) (h : 0 < k) : L.r 0 * L.lb 0 = L.b 0 * L.tr 0 := Units.ext (L.cancel (a := 0) (by
  have h1 := L.lr 0 h.le
  have h2 := L.htr 0 h
  rw [hμ] at h1 h2
  push_cast; linear_combination (L.lb 0 : R) * h1 - (L.b 0 : R) * h2))

/-- The two strands on the right at the last step, if the second mixed sequence ends with zero. -/
theorem corner (hκ : L.κ k = 0) (a : ℕ) (h : a + 1 = k) : L.r k * L.lt a = L.t k * L.br a := Units.ext (L.cancel (a := a) (by
  subst h
  have h1 := L.facG a.lt_succ_self
  have h2 := L.facV a.lt_succ_self
  have h3 := L.hbr a a.lt_succ_self
  rw [hκ] at h1 h2
  push_cast; linear_combination (L.lt a : R) * h1 - (L.t (a + 1) : R) * h3 + (L.lb a : R) * h2))

/-- The two strands on the right at the last step, if the first mixed sequence ends with zero. -/
theorem corner_end (hμ : L.μ k = 0) {a : ℕ} (h : a + 1 = k) : L.r k * L.lb a = L.b k * L.tr a := Units.ext (L.cancel (a := a) (by
  subst h
  have h1 := L.facK a.lt_succ_self
  have h2 := L.facU a.lt_succ_self
  have h3 := L.htr a a.lt_succ_self
  have h4 := L.polar a.lt_succ_self
  rw [hμ] at h2 h4
  push_cast; linear_combination (L.lb a : R) * h4 + (L.lb a : R) * h1 - (L.b (a + 1) : R) * h3 - (L.lt a : R) * h2))

/-- The two strands on the right at the first step, if the second mixed sequence begins with zero. -/
theorem corner_start (hκ : L.κ 0 = 0) (h : 0 < k) : L.r 0 * L.lt 0 = L.t 0 * L.br 0 := Units.ext (L.cancel (a := 0) (by
  have h1 := L.lr 0 h.le
  have h2 := L.hbr 0 h
  rw [hκ] at h1 h2
  push_cast; linear_combination (L.lt 0 : R) * h1 - (L.t 0 : R) * h2))

/-- The cell of a chain, for the sign `1`. -/
noncomputable def cellPos (hp : ∀ i, i + 1 < k → IsUnit (L.p i)) (hq : ∀ j, 0 < j → j < k → IsUnit (L.q j)) (hμ : L.μ 0 = 0) (hκ : L.κ k = 0) (g : Generic k L.b L.r L.t L.μ L.κ) : Cell R k :=
  Cell.ofChain k L.l L.b L.r L.t L.μ L.κ L.p L.q L.lb L.br L.lt L.tr g hp hq hμ hκ L.lr
    (fun i j hi hj => by rw [L.facU hi, L.facV hj]; ring) (fun _ h => L.facG h) (fun _ h => L.facK h) (fun _ h => L.facZ h) (fun _ h => L.facW h)
    (L.corner₀ hμ) (L.corner hκ)

/-- The cell of a chain, for the sign `-1`: everything is counted from the other end. -/
noncomputable def cellNeg (hp : ∀ i, 0 < i → i < k → IsUnit (L.p i)) (hq : ∀ j, j + 1 < k → IsUnit (L.q j)) (hμ : L.μ k = 0) (hκ : L.κ 0 = 0)
    (g : Generic k (rev k L.b) (rev k L.r) (rev k L.t) (rev k (-L.μ)) (rev k (-L.κ))) : Cell R k :=
  have e : ∀ a < k, k - a = k - 1 - a + 1 ∧ k - (a + 1) = k - 1 - a ∧ k - 1 - a < k := fun a h => ⟨by omega, by omega, by omega⟩
  Cell.ofChain k (rev k L.l) (rev k L.b) (rev k L.r) (rev k L.t) (rev k (-L.μ)) (rev k (-L.κ)) (rev' k (-L.p)) (rev' k (-L.q))
    (rev' k L.lb) (rev' k L.br) (rev' k L.lt) (rev' k L.tr) g
    (fun i h => (hp _ (by omega) (by omega)).neg) (fun j h0 h => (hq _ (by omega)).neg)
    (by simp [rev, hμ]) (by simp [rev, hκ])
    (fun a _ => by simp only [rev, tri, Pi.neg_apply]; rw [L.lr _ (by omega)]; ring)
    (fun i j hi hj => by
      obtain ⟨i1, i2, i3⟩ := e i hi
      obtain ⟨j1, j2, j3⟩ := e j hj
      have h1 := L.facU i3
      have h2 := L.facV j3
      simp only [rev, rev', i1, i2, j1, j2, Pi.neg_apply]
      linear_combination (L.t (k - 1 - j) * L.κ (k - 1 - j + 1) - L.t (k - 1 - j + 1) * L.κ (k - 1 - j)) * h1 +
        (L.p (k - 1 - i) * L.lb (k - 1 - i) : R) * h2)
    (fun a h => by
      obtain ⟨i1, i2, i3⟩ := e a h
      simp only [rev, rev', tri, i1, i2, Pi.neg_apply]
      linear_combination L.polar i3 - L.facG i3)
    (fun a h => by
      obtain ⟨i1, i2, i3⟩ := e a h
      simp only [rev, rev', tri, i1, i2, Pi.neg_apply]
      linear_combination -L.polar i3 - L.facK i3)
    (fun a h => by
      obtain ⟨i1, i2, i3⟩ := e a h
      simp only [rev, rev', i1, i2, Pi.neg_apply]
      linear_combination -L.facZ i3)
    (fun a h => by
      obtain ⟨i1, i2, i3⟩ := e a h
      simp only [rev, rev', i1, i2, Pi.neg_apply]
      linear_combination -L.facW i3)
    (fun h => by
      have := L.corner_end hμ (a := k - 1) (by omega)
      simpa [rev, rev'] using this)
    (fun i h => by
      obtain rfl : i = k - 1 := by omega
      simpa [rev, rev'] using L.corner_start hκ (by omega))

end Local

end MathlibExt.TileIntegral.Degree
