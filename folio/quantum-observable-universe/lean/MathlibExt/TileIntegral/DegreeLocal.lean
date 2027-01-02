import MathlibExt.TileIntegral.DegreeSolution

/-!
# A crossing of two transvections

`Local` lists what elimination gives at a crossing where the two strands act by transvections: two sequences `μ`, `κ` with
`l r = b t + μ κ`, and the steps of `b`, `t`, `μ`, `κ`. From it we get a cell for both signs (`Local.cellPos`, `Local.cellNeg`).
-/

set_option autoImplicit false

namespace MathlibExt.TileIntegral.Degree

variable {R : Type*} [CommRing R]

/-- A chain of length `k`: units `l`, `b`, `r`, `t` for the four regions, two sequences `μ` and `κ`, and the coordinates `X₁`, `X₂` of the two
covectors and `P₁`, `P₂` of the two vectors after elimination. The units `lb`, `br`, `lt`, `tr`, `p`, `q` belong to the arcs. -/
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
  p : ℕ → Rˣ
  /-- The vector of the arc between above and right. -/
  q : ℕ → Rˣ
  ends : ∀ u ∈ [l, b, r, t], u 0 = 1 ∧ u k = 1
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
  Z : ∀ i j, i < j → j ≤ k → IsUnit (r (i + 1) * tri b t μ κ i j - r i * tri b t μ κ (i + 1) j)

/-- A chain with the factorisations of its differences gives a cell. -/
noncomputable def Cell.ofChain (k : ℕ) (l b r t : ℕ → Rˣ) (μ κ : ℕ → R) (p q lb br lt tr : ℕ → Rˣ) (g : Generic k b r t μ κ)
    (ends : ∀ u ∈ [l, b, r, t], u 0 = 1 ∧ u k = 1) (hμ : μ 0 = 0) (hκ : κ k = 0)
    (lr : ∀ a ≤ k, (l a * r a : R) = tri b t μ κ a a)
    (hN : ∀ i j, i < k → j < k → (b i * μ (i + 1) - b (i + 1) * μ i : R) * (t j * κ (j + 1) - t (j + 1) * κ j : R) = -(p i * lb i * (q j * lt j)))
    (hG : ∀ a < k, (r (a + 1) * l a - tri b t μ κ a (a + 1) : R) = q a * lb a)
    (hK : ∀ a < k, (tri b t μ κ a (a + 1) - r a * l (a + 1) : R) = p a * lt a)
    (hZk : ∀ a < k, (r (a + 1) * b a - r a * b (a + 1) : R) = p a * br a)
    (hW0 : ∀ a < k, (r (a + 1) * t a - r a * t (a + 1) : R) = q a * tr a) : Cell R k :=
  have b0 := (ends b (by simp)).1
  have tk := (ends t (by simp)).2
  have Yt : ∀ a, tri b t μ κ 0 a = t a := fun a => by simp [tri, b0, hμ]
  have Yb : ∀ a, tri b t μ κ a k = b a := fun a => by simp [tri, tk, hκ]
  have uY : ∀ i j, i ≤ j → j ≤ k → (toU (tri b t μ κ i j) : R) = tri b t μ κ i j := fun i j hij hj => by
    rcases hij.eq_or_lt with rfl | h
    · exact toU_val (by rw [← lr i hj, ← Units.val_mul]; exact Units.isUnit _)
    · exact toU_val (g.Y i j h hj)
  have dW : ∀ j < k, (r (j + 1) * tri b t μ κ j j - r j * tri b t μ κ j (j + 1) : R) = (r j * (q j * lb j) : Rˣ) := fun j hj => by
    push_cast; rw [← hG j hj, ← lr j hj.le]; ring
  { l, b, r, t, p, q, lb, br, lt, tr
    Y := fun i j => toU (tri b t μ κ i j)
    W := fun i j => toU (r (j + 1) * tri b t μ κ i j - r j * tri b t μ κ i (j + 1))
    Z := fun i j => toU (r (i + 1) * tri b t μ κ i j - r i * tri b t μ κ (i + 1) j)
    r0 := (ends r (by simp)).1
    rk := (ends r (by simp)).2
    Yd := fun a ha => toU_eq (by rw [← lr a ha, Units.val_mul])
    Yt := fun a _ => toU_eq (Yt a)
    Yb := fun a _ => toU_eq (Yb a)
    hW := fun i j hij hj => by
      rw [uY i j hij hj.le, uY i (j + 1) (by omega) hj]
      rcases hij.eq_or_lt with rfl | h
      · exact toU_val (by rw [dW i hj]; exact Units.isUnit _)
      · exact toU_val (g.W i j h hj)
    hZ := fun i j hij hj => by
      rw [uY i j hij.le hj, uY (i + 1) j hij hj]; exact toU_val (g.Z i j hij hj)
    hN := fun i j hij hj => by
      rw [uY i j hij.le hj.le, uY (i + 1) j hij hj.le, uY i (j + 1) (by omega) hj, uY (i + 1) (j + 1) (by omega) hj]
      push_cast
      have := hN i j (by omega) hj
      simp only [tri]; linear_combination this
    W0 := fun j hj => toU_eq (by rw [Yt, Yt, hW0 j hj, Units.val_mul])
    Wd := fun j hj => toU_eq (dW j hj)
    Zk := fun i hi => toU_eq (by rw [Yb, Yb, hZk i hi, Units.val_mul])
    Zd := fun i hi => toU_eq (by rw [← lr (i + 1) hi]; push_cast; rw [← hK i hi]; ring) }

/-- The sequence counted from the other end. -/
def rev {A : Type*} (k : ℕ) (f : ℕ → A) (a : ℕ) : A := f (k - a)

/-- The steps of a sequence counted from the other end. -/
def rev' {A : Type*} (k : ℕ) (f : ℕ → A) (a : ℕ) : A := f (k - 1 - a)

namespace Local

variable {k : ℕ} (L : Local R k)

/-- The cell of a chain, for the sign `1`. -/
noncomputable def cellPos (hμ : L.μ 0 = 0) (hκ : L.κ k = 0) (g : Generic k L.b L.r L.t L.μ L.κ) : Cell R k :=
  Cell.ofChain k L.l L.b L.r L.t L.μ L.κ L.p L.q L.lb L.br L.lt L.tr g L.ends hμ hκ L.lr
    (fun i j hi hj => by rw [L.facU hi, L.facV hj]; ring) (fun _ h => L.facG h) (fun _ h => L.facK h) (fun _ h => L.facZ h) (fun _ h => L.facW h)

/-- The cell of a chain, for the sign `-1`: everything is counted from the other end. -/
noncomputable def cellNeg (hμ : L.μ k = 0) (hκ : L.κ 0 = 0)
    (g : Generic k (rev k L.b) (rev k L.r) (rev k L.t) (rev k (-L.μ)) (rev k (-L.κ))) : Cell R k :=
  have e : ∀ a < k, k - a = k - 1 - a + 1 ∧ k - (a + 1) = k - 1 - a ∧ k - 1 - a < k := fun a h => ⟨by omega, by omega, by omega⟩
  Cell.ofChain k (rev k L.l) (rev k L.b) (rev k L.r) (rev k L.t) (rev k (-L.μ)) (rev k (-L.κ)) (rev' k (-L.p)) (rev' k (-L.q))
    (rev' k L.lb) (rev' k L.br) (rev' k L.lt) (rev' k L.tr) g
    (fun u hu => by
      obtain ⟨h1, h2, h3, h4⟩ : (L.l 0 = 1 ∧ L.l k = 1) ∧ (L.b 0 = 1 ∧ L.b k = 1) ∧ (L.r 0 = 1 ∧ L.r k = 1) ∧ (L.t 0 = 1 ∧ L.t k = 1) :=
        ⟨L.ends _ (by simp), L.ends _ (by simp), L.ends _ (by simp), L.ends _ (by simp)⟩
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hu
      rcases hu with rfl | rfl | rfl | rfl <;> simp [rev, h1, h2, h3, h4])
    (by simp [rev, hμ]) (by simp [rev, hκ])
    (fun a _ => by simp only [rev, tri, Pi.neg_apply]; rw [L.lr _ (by omega)]; ring)
    (fun i j hi hj => by
      obtain ⟨i1, i2, i3⟩ := e i hi
      obtain ⟨j1, j2, j3⟩ := e j hj
      have h1 := L.facU i3
      have h2 := L.facV j3
      simp only [rev, rev', i1, i2, j1, j2, Pi.neg_apply, Units.val_neg]
      linear_combination (L.t (k - 1 - j) * L.κ (k - 1 - j + 1) - L.t (k - 1 - j + 1) * L.κ (k - 1 - j)) * h1 +
        (L.p (k - 1 - i) * L.lb (k - 1 - i) : R) * h2)
    (fun a h => by
      obtain ⟨i1, i2, i3⟩ := e a h
      simp only [rev, rev', tri, i1, i2, Pi.neg_apply, Units.val_neg]
      linear_combination L.polar i3 - L.facG i3)
    (fun a h => by
      obtain ⟨i1, i2, i3⟩ := e a h
      simp only [rev, rev', tri, i1, i2, Pi.neg_apply, Units.val_neg]
      linear_combination -L.polar i3 - L.facK i3)
    (fun a h => by
      obtain ⟨i1, i2, i3⟩ := e a h
      simp only [rev, rev', i1, i2, Pi.neg_apply, Units.val_neg]
      linear_combination -L.facZ i3)
    (fun a h => by
      obtain ⟨i1, i2, i3⟩ := e a h
      simp only [rev, rev', i1, i2, Pi.neg_apply, Units.val_neg]
      linear_combination -L.facW i3)

end Local

end MathlibExt.TileIntegral.Degree
