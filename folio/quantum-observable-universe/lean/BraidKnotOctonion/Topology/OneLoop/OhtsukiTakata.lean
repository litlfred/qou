import BraidKnotOctonion.Topology.OneLoop.FlatteningIndependence

/-!
# The Ohtsuki–Takata invariant of a 2-bridge knot is the 1-loop invariant

For an open diagram with segment variables, Ohtsuki and Takata define two normalizing functions
(as in Garoufalidis–Yoon, arXiv 2411.03801, §2.3, Figures 5 and 6). Read on the diagram of a 2-bridge word:

* `Word.omegaOne`: the product of `1 - (under end) / (over end)` over the corners left and right of the crossings;
  only the inner corners are essential;
* `Word.omegaTwo`: for an orientation of the strand, the product over the crossings of
  `((outgoing over end) / (incoming under end))²`, where the corner between these two ends is essential.

The variables of that paper are `y_i = x_i⁻¹` for the over/under convention of our diagrams. An end on the
outer side of a crossing has the value `1`; a corner with an end on the segments `0` or `n - 1` is not essential.

We prove `Word.exists_det_oneLoop_eq_omega`: twice the 1-loop invariant is `± Ω₁ Ω₂ det (Hessian)`, their
Theorem 4.1, for the orientation of the strand that enters the open diagram at the bottom. For such an
orientation `Ω₂ = 1` (`Word.omegaTwo_of_up`). For the other orientation the same reading gives
`Ω₂ = (y_{n-2} / y_1)²` with the factors only for the segments that run down (`Word.omegaTwo_of_down`).
A numerical check for the knot 5_2 gives a value other than `± 1`, so the orientation seems to matter,
unlike what the proof of their Lemma 4.9 uses. Which one Ohtsuki and Takata fix is not settled here.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram Finset OneLoopTorsion

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

section Omega

variable {M : Type*} [CommGroup M]

/-- The factor of `Ω₂` at the crossing `i`. The end on the middle segment above `i` is an under end, and
the one below `i` is an over end; `down j` says that the strand runs down along the segment `j`. So the
incoming under end is the middle one if `down (i - 1)`, and the outgoing over end is the middle one if
`down i`. The four corners are the inner, north, south and outer one. -/
def omegaTwoAt (one p : Fin (n + 1)) (y : Fin (n + 1) → M) (down : Fin (n + 1) → Bool)
    (i : Fin (n + 1)) : M :=
  match down (pr i), down i with
  | true, true => if one < i ∧ i < p then (y i / y (pr i)) ^ 2 else 1
  | true, false => if one < i ∧ i ≤ p then (1 / y (pr i)) ^ 2 else 1
  | false, true => if one ≤ i ∧ i < p then (y i / 1) ^ 2 else 1
  | false, false => 1

/-- **The second normalizing function** `Ω₂`. -/
def omegaTwo (one p : Fin (n + 1)) (y : Fin (n + 1) → M) (down : Fin (n + 1) → Bool) : M :=
  ∏ i ∈ Icc one p, omegaTwoAt one p y down i

/-- `y` at the middle segments that run down, `1` elsewhere. -/
def downVal (one p : Fin (n + 1)) (y : Fin (n + 1) → M) (down : Fin (n + 1) → Bool)
    (i : Fin (n + 1)) : M := if down i = true ∧ one ≤ i ∧ i < p then y i else 1

theorem prod_downVal (h : w.Mixed one p) (F : Fin (n + 1) → M) :
    ∏ i ∈ Icc one p, F i / F (pr i) = F p / F 0 := by
  have h1 := h.one_val
  have h2 := h.p_val
  have hlt := Fin.lt_def.1 h.one_lt
  have hset : Icc one p = Ioo 0 (Fin.last n) := by
    ext i
    simp only [mem_Icc, mem_Ioo, Fin.le_def, Fin.lt_def, Fin.val_zero, Fin.val_last]; omega
  rw [hset, prod_Ioo_div F 0 n (Fin.last n) rfl (Fin.lt_def.2 (by
    rw [Fin.val_zero, Fin.val_last]; omega)),
    show pr (Fin.last n) = p from Fin.ext (by simp only [pr, Fin.val_last]; omega)]

/-- **If the strand enters at the bottom, then `Ω₂ = 1`.** -/
theorem omegaTwo_of_up (h : w.Mixed one p) (y : Fin (n + 1) → M) {down : Fin (n + 1) → Bool}
    (h0 : down 0 = false) (hp : down p = false) : omegaTwo one p y down = 1 := by
  have h1 := h.one_val
  have h2 := h.p_val
  have key : ∀ i ∈ Icc one p, omegaTwoAt one p y down i =
      (downVal one p y down i / downVal one p y down (pr i)) ^ 2 := by
    intro i hi
    obtain ⟨a, b⟩ := mem_Icc.1 hi
    have a' := Fin.le_def.1 a
    have b' := Fin.le_def.1 b
    have e1 : down i = true → i < p := fun hd =>
      lt_of_le_of_ne b fun e => by rw [e, hp] at hd; exact absurd hd (by decide)
    have e2 : down (pr i) = true → one < i := fun hd =>
      lt_of_le_of_ne a fun e => by rw [← e, pr_one h, h0] at hd; exact absurd hd (by decide)
    have e3 : one < i → one ≤ pr i ∧ pr i < p := fun hc => by
      have := Fin.lt_def.1 hc
      exact ⟨Fin.le_def.2 (by simp only [pr]; omega), Fin.lt_def.2 (by simp only [pr]; omega)⟩
    unfold omegaTwoAt downVal
    cases hd : down (pr i) <;> cases hd' : down i
    · simp
    · simp [a, e1 hd']
    · simp [b, e2 hd, e3 (e2 hd)]
    · simp [a, e1 hd', e2 hd, e3 (e2 hd)]
  rw [omegaTwo, prod_congr rfl key, prod_pow, prod_downVal h]
  simp [downVal, h0, hp]

/-- If the strand enters at the top, then `Ω₂` is a quotient of the values at the two extreme middle
segments, as far as the strand runs down there. -/
theorem omegaTwo_of_down (h : w.Mixed one p) (y : Fin (n + 1) → M) {down : Fin (n + 1) → Bool}
    (h0 : down 0 = true) (hp : down p = true) :
    omegaTwo one p y down = (downVal one p y down (pr p) / downVal one p y down one) ^ 2 := by
  have h1 := h.one_val
  have h2 := h.p_val
  have hlt := Fin.lt_def.1 h.one_lt
  have key : ∀ i ∈ Ioo one p, omegaTwoAt one p y down i =
      (downVal one p y down i / downVal one p y down (pr i)) ^ 2 := by
    intro i hi
    obtain ⟨a, b⟩ := mem_Ioo.1 hi
    have a' := Fin.lt_def.1 a
    have b' := Fin.lt_def.1 b
    have e3 : one ≤ pr i ∧ pr i < p :=
      ⟨Fin.le_def.2 (by simp only [pr]; omega), Fin.lt_def.2 (by simp only [pr]; omega)⟩
    unfold omegaTwoAt downVal
    cases hd : down (pr i) <;> cases hd' : down i <;> simp [a, b, a.le, b.le, e3]
  have hset : Icc one p = insert one (insert p (Ioo one p)) := by
    ext i
    simp only [mem_Icc, mem_insert, mem_Ioo, Fin.le_def, Fin.lt_def, Fin.ext_iff]; omega
  have k1 : omegaTwoAt one p y down one = 1 := by
    unfold omegaTwoAt
    rw [pr_one h, h0]
    cases down one <;> simp
  have k2 : omegaTwoAt one p y down p = 1 := by
    unfold omegaTwoAt
    rw [hp]
    cases down (pr p) <;> simp
  rw [omegaTwo, hset, prod_insert, prod_insert (by simp), k1, k2, one_mul, one_mul,
    prod_congr rfl key, prod_pow, prod_Ioo_div _ one p.val p rfl h.one_lt]
  simp [h.one_lt.ne]

end Omega

variable {A : Type*} [CommRing A]

/-- **The first normalizing function** `Ω₁`, in the variables `y`. -/
def omegaOne (one p : Fin (n + 1)) (y : Fin (n + 1) → Aˣ) : A :=
  ∏ i ∈ Ioo one p, (1 - ↑(y (pr i) / y i))

theorem omegaOne_inv (x : Fin (n + 1) → Aˣ) :
    omegaOne one p (fun i => (x i)⁻¹) =
      (-1) ^ (Ioo one p).card * ∏ i ∈ Ioo one p, ((↑(x i / x (pr i)) : A) - 1) := by
  rw [omegaOne, ← prod_const, ← prod_mul_distrib]
  refine prod_congr rfl fun i _ => ?_
  rw [inv_div_inv]; ring

variable [DecidablePred w.Removed]
  {s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ} {x : Fin (n + 1) → Aˣ}

/-- **Garoufalidis–Yoon, Theorem 4.1, for every 2-bridge knot.** At a solution of the gluing equations and
the meridian equation, and for every flattening `f`, the determinant of the 1-loop invariant is
`± Ω₁ Ω₂ det (Hessian of the potential) · ∏ ζ^f`, when the strand enters the open diagram at the bottom. -/
theorem exists_det_oneLoop_eq_omega {k B : Type*} [CommRing k] [Algebra k A] [CommRing B]
    (h : w.Mixed one p) (hk : w.diagram.IsKnot)
    (hs : ∀ y, ¬ w.Removed y → IsShape (s y)) (hx : w.Param one p (fun y => s y 0) x)
    (d : Seg one p → Derivation k A A)
    (hd : ∀ j l : Seg one p, d j (x l.1) = if j = l then 1 else 0)
    {r : Arc p} (e : Seg one p ≃ {a : Arc p // a ≠ r}) (ev : A →+* B)
    (hU : ∀ a : Arc p, Units.map (ev : A →* B) (w.edgeProd one p s (EdgeName.U a.1)) = 1)
    {f : Fin (n + 1) × Fin 4 → Fin 3 → ℤ} (hf : w.IsFlattening one p f)
    {down : Fin (n + 1) → Bool} (h0 : down 0 = false) (hp : down p = false) :
    ∃ ε : ℤˣ, ev (LinearMap.det (oneLoopLin h s e)) = ((ε : ℤ) : B) *
      ev (omegaOne one p (fun i => (x i)⁻¹) *
        ↑(omegaTwo one p (fun i => (x i)⁻¹) down) *
        LinearMap.det (hessian (one := one) (p := p) w s x)) * ev (zetaProd w s f) := by
  obtain ⟨ε, he⟩ := exists_det_oneLoop_flattening h hk hs hx d hd e ev hU hf
  refine ⟨ε * (-1) ^ (Ioo one p).card, ?_⟩
  rw [he, omegaTwo_of_up h _ h0 hp, omegaOne_inv, Units.val_one, mul_one, map_mul, map_mul, map_prod]
  simp only [map_sub, map_one, map_pow, map_neg]
  have hsq : ((-1 : B) ^ (Ioo one p).card) * (-1) ^ (Ioo one p).card = 1 := by
    rw [← mul_pow]; simp
  push_cast
  linear_combination (-(((ε : ℤ) : B) * (∏ i ∈ Ioo one p, (ev ↑(x i / x (pr i)) - 1)) *
    ev (LinearMap.det (hessian (one := one) (p := p) w s x)) * ev (zetaProd w s f))) * hsq

end Word

end QOU.Core.OctahedralGluing
