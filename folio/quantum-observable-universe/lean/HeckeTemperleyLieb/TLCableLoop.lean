import HeckeTemperleyLieb.TLMeridianClosure

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The cup slide and naturality for cabled loops on the Temperley–Lieb tower

Bean `hkmt`. The row `S_{b,j}` is the closure of the Jones–Wenzl projector `p_j` linked once with
a `b`-strand cable carrying `p_{b−1}`. The cable is the product of the single-strand loops of
`TLMeridianClosure`: `cable n b = ι(cable n (b−1)) · loop n (b−1)`. This file proves the two
local moves, the recursion, and its solution.

* `cup_hopf`, `cup_loop`: **cup slide.** Two adjacent cable strands joined by a cap can be
  pulled off the encircled block: `e · ι(loop n c) · σ · ι(loop n c) = e · σ`, equivalently
  `e · ι(loop n c) · loop n (c+1) = e`.

* `sh_commute_cable`: the cable algebra (the shifted Temperley–Lieb algebra on the cable strands)
  commutes with the cable.
* `rec_H`, `rec_R`: the Chebyshev recursion for `H_m = τ((p_n ⊗ p_m)·C_{m+1})`,
  `H_{m+1} = ελH_m − c_{m+1}εR_m`, `R_{m+1} = (1 − c_{m+1}ε)H_m`, with `λ = A^{2n+4} + A^{−(2n+4)}`
  and `c_{m+1} = [m+1]/[m+2]`.
* `cable_trace`: **`δ^{n+m+2}·H_m = [(n+2)(m+2)]`** for any Markov trace with `δε = 1`.
* `cable_row_eq_sMatrix`: at a primitive `2(k+2)`-th root of unity this is the `S`-matrix entry
  `S_{n+1,m+1}`, so every row of `S` is derived from braiding.

The local relations are proved once in an abstract section (`TLAbstract`) over any ring
holding a Temperley–Lieb pair `a, b` (`a² = δa`, `b² = δb`, `aba = a`, `bab = b`), with the
positive-loop crossings `σ = A − A⁻¹·e`, `δ = A² + A⁻²`.

No empirical input; everything is over an arbitrary field.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127
-/

namespace QOU.HeckeTemperleyLieb.TLCable

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLPositiveLoop QOU.HeckeTemperleyLieb.TLHopfRow
open QOU.HeckeTemperleyLieb.TLMeridian

/-! ## Local relations in any ring -/

section TLAbstract

variable {K : Type*} [CommRing K] {R : Type*} [Ring R] [Algebra K R] {δ A : K}

variable (A) in
/-- `σ(x) = A − A⁻¹x`. -/
noncomputable def cr (x : R) : R := A • 1 - Ring.inverse A • x

variable (A) in
/-- `σ(x)⁻¹ = A⁻¹ − A x`. -/
noncomputable def crI (x : R) : R := Ring.inverse A • 1 - A • x

variable (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2)
include hA hδ

theorem cr_mul_crI {x : R} (hx : x * x = δ • x) : cr A x * crI A x = 1 := by
  unfold cr crI
  simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hx, smul_smul]
  have e := Ring.mul_inverse_cancel _ hA
  match_scalars <;> (try simp only [hδ])
  · linear_combination (1) * e
  · linear_combination (A^2 + Ring.inverse A^2) * e

theorem crI_mul_cr {x : R} (hx : x * x = δ • x) : crI A x * cr A x = 1 := by
  unfold cr crI
  simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hx, smul_smul]
  have e := Ring.mul_inverse_cancel _ hA
  match_scalars <;> (try simp only [hδ])
  · linear_combination (1) * e
  · linear_combination (A^2 + Ring.inverse A^2) * e

/-- `x σ(y) σ(x) = −x y`. -/
theorem capL {x y : R} (hx : x * x = δ • x) (hxyx : x * y * x = x) :
    x * cr A y * cr A x = -(x * y) := by
  unfold cr
  simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul, hx,
    ← mul_assoc, hxyx]
  have e := Ring.mul_inverse_cancel _ hA
  match_scalars <;> (try simp only [hδ])
  · linear_combination (-A^2 - Ring.inverse A^2) * e
  · linear_combination (-1) * e

/-- `x σ(y)⁻¹ σ(x)⁻¹ = −x y`. -/
theorem capLI {x y : R} (hx : x * x = δ • x) (hxyx : x * y * x = x) :
    x * crI A y * crI A x = -(x * y) := by
  unfold crI
  simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul, hx,
    ← mul_assoc, hxyx]
  have e := Ring.mul_inverse_cancel _ hA
  match_scalars <;> (try simp only [hδ])
  · linear_combination (-A^2 - Ring.inverse A^2) * e
  · linear_combination (-1) * e

/-- `σ(x) σ(y) x = −y x`. -/
theorem capR {x y : R} (hx : x * x = δ • x) (hxyx : x * y * x = x) :
    cr A x * cr A y * x = -(y * x) := by
  unfold cr
  simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul, hx,
    ← mul_assoc, hxyx]
  have e := Ring.mul_inverse_cancel _ hA
  match_scalars <;> (try simp only [hδ])
  · linear_combination (-(A ^ 2 + Ring.inverse A ^ 2)) * e
  · linear_combination (-1) * e

/-- `σ(x)⁻¹ σ(y)⁻¹ x = −y x`. -/
theorem capRI {x y : R} (hx : x * x = δ • x) (hxyx : x * y * x = x) :
    crI A x * crI A y * x = -(y * x) := by
  unfold crI
  simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul, hx,
    ← mul_assoc, hxyx]
  have e := Ring.mul_inverse_cancel _ hA
  match_scalars <;> (try simp only [hδ])
  · linear_combination (-A^2 - Ring.inverse A^2) * e
  · linear_combination (-1) * e

/-- `σ(x)·x = −A⁻³ x`. -/
theorem cr_mul_self {x : R} (hx : x * x = δ • x) : cr A x * x = -(Ring.inverse A ^ 3) • x := by
  unfold cr
  simp only [sub_mul, smul_mul_assoc, one_mul, hx, smul_smul]
  have e := Ring.mul_inverse_cancel _ hA
  match_scalars <;> (try simp only [hδ])
  · linear_combination (-A) * e

/-- `σ(x)⁻¹·x = −A³ x`. -/
theorem crI_mul_self {x : R} (hx : x * x = δ • x) : crI A x * x = -(A ^ 3) • x := by
  unfold crI
  simp only [sub_mul, smul_mul_assoc, one_mul, hx, smul_smul]
  have e := Ring.mul_inverse_cancel _ hA
  match_scalars <;> (try simp only [hδ])
  · linear_combination (-Ring.inverse A) * e

/-- The braid relation for the positive-loop crossings of a Temperley–Lieb pair. -/
theorem cr_braid {a b : R} (ha : a * a = δ • a) (hb : b * b = δ • b) (haba : a * b * a = a)
    (hbab : b * a * b = b) : cr A a * cr A b * cr A a = cr A b * cr A a * cr A b := by
  unfold cr
  simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul,
    ← mul_assoc, ha, hb, haba, hbab]
  have e := Ring.mul_inverse_cancel _ hA
  match_scalars <;> (try simp only [hδ])
  · linear_combination (Ring.inverse A*(A^2 + Ring.inverse A^2)) * e
  · linear_combination (-Ring.inverse A*(A^2 + Ring.inverse A^2)) * e
  · ring
  · ring

end TLAbstract

/-! ## The slide identities -/

section Slides

variable {K : Type*} [CommRing K] {R : Type*} [Ring R] [Algebra K R] {δ A : K}
  (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) {a b X : R}
  (ha : a * a = δ • a) (hb : b * b = δ • b) (haba : a * b * a = a) (hbab : b * a * b = b)

variable (A) in
/-- The crossing `σ(x)` as a unit. -/
noncomputable def crU (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) {x : R} (hx : x * x = δ • x) : Rˣ :=
  ⟨cr A x, crI A x, cr_mul_crI hA hδ hx, crI_mul_cr hA hδ hx⟩

include hA hδ ha hb haba hbab

theorem braidU : crU A hA hδ ha * crU A hA hδ hb * crU A hA hδ ha
    = crU A hA hδ hb * crU A hA hδ ha * crU A hA hδ hb :=
  Units.ext (by simp only [Units.val_mul]; exact cr_braid hA hδ ha hb haba hbab)

theorem braidZ (z : R) : cr A a * (cr A b * (cr A a * z)) = cr A b * (cr A a * (cr A b * z)) := by
  have h := congrArg (· * z) (congrArg Units.val (braidU hA hδ ha hb haba hbab))
  simp only [Units.val_mul, mul_assoc] at h; exact h

/-- `σ(a)⁻¹ σ(b) σ(a) = σ(b) σ(a) σ(b)⁻¹`. -/
theorem k1Z (z : R) : crI A a * (cr A b * (cr A a * z)) = cr A b * (cr A a * (crI A b * z)) := by
  have hU : (crU A hA hδ ha)⁻¹ * crU A hA hδ hb * crU A hA hδ ha
      = crU A hA hδ hb * crU A hA hδ ha * (crU A hA hδ hb)⁻¹ := by
    calc _ = (crU A hA hδ ha)⁻¹ * (crU A hA hδ hb * crU A hA hδ ha * crU A hA hδ hb)
          * (crU A hA hδ hb)⁻¹ := by group
      _ = (crU A hA hδ ha)⁻¹ * (crU A hA hδ ha * crU A hA hδ hb * crU A hA hδ ha)
          * (crU A hA hδ hb)⁻¹ := by rw [braidU hA hδ ha hb haba hbab]
      _ = _ := by group
  have h := congrArg (· * z) (congrArg Units.val hU)
  simp only [Units.val_mul, mul_assoc] at h; exact h

/-- `σ(a) σ(b)⁻¹ σ(a)⁻¹ = σ(b)⁻¹ σ(a)⁻¹ σ(b)`. -/
theorem r2Z (z : R) : cr A a * (crI A b * (crI A a * z)) = crI A b * (crI A a * (cr A b * z)) := by
  have hU : crU A hA hδ ha * (crU A hA hδ hb)⁻¹ * (crU A hA hδ ha)⁻¹
      = (crU A hA hδ hb)⁻¹ * (crU A hA hδ ha)⁻¹ * crU A hA hδ hb := by
    calc _ = (crU A hA hδ hb)⁻¹ * (crU A hA hδ ha)⁻¹
          * (crU A hA hδ ha * crU A hA hδ hb * crU A hA hδ ha)
          * (crU A hA hδ hb)⁻¹ * (crU A hA hδ ha)⁻¹ := by group
      _ = (crU A hA hδ hb)⁻¹ * (crU A hA hδ ha)⁻¹
          * (crU A hA hδ hb * crU A hA hδ ha * crU A hA hδ hb)
          * (crU A hA hδ hb)⁻¹ * (crU A hA hδ ha)⁻¹ := by rw [braidU hA hδ ha hb haba hbab]
      _ = _ := by group
  have h := congrArg (· * z) (congrArg Units.val hU)
  simp only [Units.val_mul, mul_assoc] at h; exact h

omit ha hb haba hbab in
theorem capLZ {x y : R} (hx : x * x = δ • x) (hxyx : x * y * x = x) (z : R) :
    x * (cr A y * (cr A x * z)) = -(x * (y * z)) := by
  have h := congrArg (· * z) (capL hA hδ hx hxyx)
  simpa only [mul_assoc, neg_mul] using h

omit ha hb haba hbab in
theorem capLIZ {x y : R} (hx : x * x = δ • x) (hxyx : x * y * x = x) (z : R) :
    x * (crI A y * (crI A x * z)) = -(x * (y * z)) := by
  have h := congrArg (· * z) (capLI hA hδ hx hxyx)
  simpa only [mul_assoc, neg_mul] using h

omit hA hδ ha hb haba hbab in
theorem commZ (hX : Commute X b) (z : R) : X * (cr A b * z) = cr A b * (X * z) := by
  have : Commute X (cr A b) := by
    unfold cr; exact ((Commute.one_right X).smul_right _).sub_right (hX.smul_right _)
  rw [← mul_assoc, this.eq, mul_assoc]

omit hA hδ ha hb haba hbab in
theorem commIZ (hX : Commute X b) (z : R) : X * (crI A b * z) = crI A b * (X * z) := by
  have : Commute X (crI A b) := by
    unfold crI; exact ((Commute.one_right X).smul_right _).sub_right (hX.smul_right _)
  rw [← mul_assoc, this.eq, mul_assoc]

/-- **Cup slide, positive step.** If `a X σ(a) X = a σ(a)` and `X` commutes with `b`, then
`b (σ(a) X σ(a)) σ(b) (σ(a) X σ(a)) = b σ(b)`. -/
theorem slide_pos (hX : Commute X b) (hyp : ∀ z, a * (X * (cr A a * (X * z))) = a * (cr A a * z))
    (z : R) :
    b * (cr A a * (X * (cr A a * (cr A b * (cr A a * (X * (cr A a * z)))))))
      = b * (cr A b * z) := by
  rw [braidZ hA hδ ha hb haba hbab, commZ hX, ← commZ hX (cr A a * z),
    capLZ hA hδ hb hbab, hyp, braidZ hA hδ ha hb haba hbab, capLZ hA hδ ha haba, mul_neg,
    neg_neg, ← mul_assoc, ← mul_assoc, hbab]

/-- **Cup slide, conjugate step.** If `a X σ(a) X = a σ(a)` and `X` commutes with `b`, then
`b (σ(a) X σ(a)⁻¹) σ(b) (σ(a) X σ(a)⁻¹) = b σ(b)`. -/
theorem slide_conj (hX : Commute X b) (hyp : ∀ z, a * (X * (cr A a * (X * z))) = a * (cr A a * z))
    (z : R) :
    b * (cr A a * (X * (crI A a * (cr A b * (cr A a * (X * (crI A a * z)))))))
      = b * (cr A b * z) := by
  rw [k1Z hA hδ ha hb haba hbab, commZ hX, ← commIZ hX (crI A a * z),
    capLZ hA hδ hb hbab, hyp, r2Z hA hδ ha hb haba hbab, capLIZ hA hδ ha haba, mul_neg,
    neg_neg, ← mul_assoc, ← mul_assoc, hbab]

omit ha hb haba hbab in
theorem capRZ {x y : R} (hx : x * x = δ • x) (hxyx : x * y * x = x) (z : R) :
    cr A x * (cr A y * (x * z)) = -(y * (x * z)) := by
  have h := congrArg (· * z) (capR hA hδ hx hxyx)
  simpa only [mul_assoc, neg_mul] using h

omit ha hb haba hbab in
theorem capRIZ {x y : R} (hx : x * x = δ • x) (hxyx : x * y * x = x) (z : R) :
    crI A x * (crI A y * (x * z)) = -(y * (x * z)) := by
  have h := congrArg (· * z) (capRI hA hδ hx hxyx)
  simpa only [mul_assoc, neg_mul] using h

/-- **Cup slide, positive step, right.** -/
theorem slide_pos_right (hX : Commute X b)
    (hyp : ∀ z, X * (cr A a * (X * (a * z))) = cr A a * (a * z)) (z : R) :
    cr A a * (X * (cr A a * (cr A b * (cr A a * (X * (cr A a * (b * z)))))))
      = cr A b * (b * z) := by
  rw [braidZ hA hδ ha hb haba hbab, commZ hX, ← commZ hX (cr A a * (b * z)),
    capRZ hA hδ hb hbab,]
  simp only [mul_neg]
  rw [hyp,
    braidZ hA hδ ha hb haba hbab, capRZ hA hδ ha haba]
  simp only [mul_neg, neg_neg]
  rw [← mul_assoc b a, ← mul_assoc (b * a) b, hbab]

/-- **Cup slide, conjugate step, right.** -/
theorem slide_conj_right (hX : Commute X b)
    (hyp : ∀ z, X * (cr A a * (X * (a * z))) = cr A a * (a * z)) (z : R) :
    cr A a * (X * (crI A a * (cr A b * (cr A a * (X * (crI A a * (b * z)))))))
      = cr A b * (b * z) := by
  rw [k1Z hA hδ ha hb haba hbab, commZ hX, ← commIZ hX (crI A a * (b * z)),
    capRIZ hA hδ hb hbab,]
  simp only [mul_neg]
  rw [hyp,
    braidZ hA hδ ha hb haba hbab, capRZ hA hδ ha haba]
  simp only [mul_neg, neg_neg]
  rw [← mul_assoc b a, ← mul_assoc (b * a) b, hbab]

omit hδ ha hb haba hbab in
theorem eq_of_cr (x : R) : x = A ^ 2 • (1 : R) - A • cr A x := by
  unfold cr
  simp only [smul_sub, smul_smul, Ring.mul_inverse_cancel _ hA, one_smul, sq]
  abel

/-- **Naturality across a passed cup.** If `X` commutes with `b`, then `a` commutes with
`σ(b) σ(a) X σ(a)⁻¹ σ(b)⁻¹`. -/
theorem nat_comm (hX : Commute X b) :
    Commute a (cr A b * (cr A a * X * crI A a) * crI A b) := by
  have hs : Commute (cr A a) (cr A b * (cr A a * X * crI A a) * crI A b) := by
    have h : cr A a * (cr A b * (cr A a * (X * (crI A a * (crI A b * 1)))))
        = cr A b * (cr A a * (X * (crI A a * (crI A b * (cr A a * 1))))) := by
      rw [braidZ hA hδ ha hb haba hbab, ← commZ hX (crI A a * (crI A b * 1)),
        r2Z hA hδ hb ha hbab haba]
    show _ = _
    simpa only [mul_assoc, mul_one] using h
  have := ((Commute.one_left (cr A b * (cr A a * X * crI A a) * crI A b)).smul_left
    (A ^ 2)).sub_left (hs.smul_left A)
  rwa [← eq_of_cr hA a] at this

end Slides

/-! ## The cup slide on the tower -/

section Tower

variable {K : Type*} [CommRing K] {δ A : K}

theorem crossing_eq_cr {m : ℕ} (i : Fin m) : crossing δ A i = cr A (e K δ adjFin i) := rfl

theorem crossingInv_eq_crI {m : ℕ} (i : Fin m) :
    crossingInv δ A i = crI A (e K δ adjFin i) := rfl

theorem adj_low (m : ℕ) :
    e K δ adjFin (Fin.castSucc (Fin.last m)) * e K δ adjFin (Fin.last (m + 1))
      * e K δ adjFin (Fin.castSucc (Fin.last m)) = e K δ adjFin (Fin.castSucc (Fin.last m)) :=
  e_adjacent_fin (by simp)

/-- **Cup slide for the Hopf word** (`hW` form). `e ι(W) σ ι(W) = e σ` on the top strand pair,
`W = hopfW m`. -/
theorem cup_hopf (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) : ∀ m : ℕ,
    e K δ adjFin (Fin.last m) * incl δ m (hopfW δ A m) * crossing δ A (Fin.last m) *
        incl δ m (hopfW δ A m)
      = e K δ adjFin (Fin.last m) * crossing δ A (Fin.last m)
  | 0 => by simp [hopfW, hopfList]
  | m + 1 => by
    have IH := congrArg (incl δ (m + 1)) (cup_hopf hA hδ m)
    simp only [map_mul, incl_e, incl_crossing] at IH
    have hyp : ∀ z, e K δ adjFin (Fin.castSucc (Fin.last m)) *
        (incl δ (m + 1) (incl δ m (hopfW δ A m)) *
          (cr A (e K δ adjFin (Fin.castSucc (Fin.last m))) *
            (incl δ (m + 1) (incl δ m (hopfW δ A m)) * z)))
        = e K δ adjFin (Fin.castSucc (Fin.last m)) *
          (cr A (e K δ adjFin (Fin.castSucc (Fin.last m))) * z) := fun z => by
      have := congrArg (· * z) IH
      simpa only [mul_assoc, crossing_eq_cr] using this
    have key := slide_pos hA hδ (e_sq' δ _) (e_sq' δ _) (adj_low (δ := δ) m) (last_adj δ m)
      (incl_incl_commute δ m (hopfW δ A m)) hyp 1
    rw [hopfW_succ, map_mul, map_mul, incl_crossing]
    simpa only [mul_one, mul_assoc, crossing_eq_cr] using key

/-- **Cup slide for the passing loop.** `e ι(loop n c) σ ι(loop n c) = e σ`. -/
theorem cup_loop (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (n : ℕ) : ∀ c : ℕ,
    e K δ adjFin (Fin.last (n + c + 1)) * incl δ (n + c + 1) (loop δ A n c) *
        crossing δ A (Fin.last (n + c + 1)) * incl δ (n + c + 1) (loop δ A n c)
      = e K δ adjFin (Fin.last (n + c + 1)) * crossing δ A (Fin.last (n + c + 1))
  | 0 => cup_hopf hA hδ (n + 1)
  | c + 1 => by
    show e K δ adjFin (Fin.last (n + c + 2)) * incl δ (n + c + 2) (loop δ A n (c + 1)) *
        crossing δ A (Fin.last (n + c + 2)) * incl δ (n + c + 2) (loop δ A n (c + 1))
      = e K δ adjFin (Fin.last (n + c + 2)) * crossing δ A (Fin.last (n + c + 2))
    have hw : incl δ (n + c + 2) (loop δ A n (c + 1)) =
        crossing δ A (Fin.castSucc (Fin.last (n + c + 1))) *
          incl δ (n + c + 2) (incl δ (n + c + 1) (loop δ A n c)) *
          crossingInv δ A (Fin.castSucc (Fin.last (n + c + 1))) := by
      rw [loop, map_mul, map_mul, incl_crossing', incl_crossingInv]
    have IH := congrArg (incl δ (n + c + 2)) (cup_loop hA hδ n c)
    simp only [map_mul, incl_e, incl_crossing] at IH
    have hyp : ∀ z, e K δ adjFin (Fin.castSucc (Fin.last (n + c + 1))) *
        (incl δ (n + c + 2) (incl δ (n + c + 1) (loop δ A n c)) *
          (cr A (e K δ adjFin (Fin.castSucc (Fin.last (n + c + 1)))) *
            (incl δ (n + c + 2) (incl δ (n + c + 1) (loop δ A n c)) * z)))
        = e K δ adjFin (Fin.castSucc (Fin.last (n + c + 1))) *
          (cr A (e K δ adjFin (Fin.castSucc (Fin.last (n + c + 1)))) * z) := fun z => by
      have := congrArg (· * z) IH
      simpa only [mul_assoc, crossing_eq_cr] using this
    have key := slide_conj hA hδ (e_sq' δ _) (e_sq' δ _) (adj_low (δ := δ) (n + c + 1))
      (last_adj δ (n + c + 1)) (incl_incl_commute δ (n + c + 1) (loop δ A n c)) hyp 1
    rw [hw]
    simpa only [mul_one, mul_assoc, crossing_eq_cr, crossingInv_eq_crI] using key

/-- **Cup slide**, loop form: `e · ι(loop n c) · loop n (c+1) = e`. -/
theorem cup_loop_loop (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (n c : ℕ) :
    e K δ adjFin (Fin.last (n + c + 1)) * incl δ (n + c + 1) (loop δ A n c) *
        loop δ A n (c + 1) = e K δ adjFin (Fin.last (n + c + 1)) := by
  show _ * _ * (crossing δ A (Fin.last (n + c + 1)) * incl δ (n + c + 1) (loop δ A n c) *
      crossingInv δ A (Fin.last (n + c + 1))) = _
  rw [← mul_assoc, ← mul_assoc, cup_loop hA hδ n c, mul_assoc,
    crossing_mul_crossingInv hA hδ, mul_one]

/-- **Cup slide for the Hopf word, right.** `ι(W) σ ι(W) e = σ e`. -/
theorem hopf_cup (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) : ∀ m : ℕ,
    incl δ m (hopfW δ A m) * crossing δ A (Fin.last m) * incl δ m (hopfW δ A m) *
        e K δ adjFin (Fin.last m)
      = crossing δ A (Fin.last m) * e K δ adjFin (Fin.last m)
  | 0 => by simp [hopfW, hopfList]
  | m + 1 => by
    have IH := congrArg (incl δ (m + 1)) (hopf_cup hA hδ m)
    simp only [map_mul, incl_e, incl_crossing] at IH
    have hyp : ∀ z, incl δ (m + 1) (incl δ m (hopfW δ A m)) *
        (cr A (e K δ adjFin (Fin.castSucc (Fin.last m))) *
          (incl δ (m + 1) (incl δ m (hopfW δ A m)) * (e K δ adjFin (Fin.castSucc (Fin.last m)) * z)))
        = cr A (e K δ adjFin (Fin.castSucc (Fin.last m))) *
          (e K δ adjFin (Fin.castSucc (Fin.last m)) * z) := fun z => by
      have := congrArg (· * z) IH
      simpa only [mul_assoc, crossing_eq_cr] using this
    have key := slide_pos_right hA hδ (e_sq' δ _) (e_sq' δ _) (adj_low (δ := δ) m) (last_adj δ m)
      (incl_incl_commute δ m (hopfW δ A m)) hyp 1
    rw [hopfW_succ, map_mul, map_mul, incl_crossing]
    simpa only [mul_one, mul_assoc, crossing_eq_cr] using key

/-- **Cup slide for the passing loop, right.** `ι(loop n c) σ ι(loop n c) e = σ e`. -/
theorem loop_cup_cr (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (n : ℕ) : ∀ c : ℕ,
    incl δ (n + c + 1) (loop δ A n c) * crossing δ A (Fin.last (n + c + 1)) *
        incl δ (n + c + 1) (loop δ A n c) * e K δ adjFin (Fin.last (n + c + 1))
      = crossing δ A (Fin.last (n + c + 1)) * e K δ adjFin (Fin.last (n + c + 1))
  | 0 => hopf_cup hA hδ (n + 1)
  | c + 1 => by
    show incl δ (n + c + 2) (loop δ A n (c + 1)) * crossing δ A (Fin.last (n + c + 2)) *
        incl δ (n + c + 2) (loop δ A n (c + 1)) * e K δ adjFin (Fin.last (n + c + 2))
      = crossing δ A (Fin.last (n + c + 2)) * e K δ adjFin (Fin.last (n + c + 2))
    have hw : incl δ (n + c + 2) (loop δ A n (c + 1)) =
        crossing δ A (Fin.castSucc (Fin.last (n + c + 1))) *
          incl δ (n + c + 2) (incl δ (n + c + 1) (loop δ A n c)) *
          crossingInv δ A (Fin.castSucc (Fin.last (n + c + 1))) := by
      rw [loop, map_mul, map_mul, incl_crossing', incl_crossingInv]
    have IH := congrArg (incl δ (n + c + 2)) (loop_cup_cr hA hδ n c)
    simp only [map_mul, incl_e, incl_crossing] at IH
    have hyp : ∀ z, incl δ (n + c + 2) (incl δ (n + c + 1) (loop δ A n c)) *
        (cr A (e K δ adjFin (Fin.castSucc (Fin.last (n + c + 1)))) *
          (incl δ (n + c + 2) (incl δ (n + c + 1) (loop δ A n c)) *
            (e K δ adjFin (Fin.castSucc (Fin.last (n + c + 1))) * z)))
        = cr A (e K δ adjFin (Fin.castSucc (Fin.last (n + c + 1)))) *
          (e K δ adjFin (Fin.castSucc (Fin.last (n + c + 1))) * z) := fun z => by
      have := congrArg (· * z) IH
      simpa only [mul_assoc, crossing_eq_cr] using this
    have key := slide_conj_right hA hδ (e_sq' δ _) (e_sq' δ _) (adj_low (δ := δ) (n + c + 1))
      (last_adj δ (n + c + 1)) (incl_incl_commute δ (n + c + 1) (loop δ A n c)) hyp 1
    rw [hw]
    simpa only [mul_one, mul_assoc, crossing_eq_cr, crossingInv_eq_crI] using key

/-- **Cup slide**, right loop form: `ι(loop n c) · loop n (c+1) · e = e`. -/
theorem loop_loop_cup (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (n c : ℕ) :
    incl δ (n + c + 1) (loop δ A n c) * loop δ A n (c + 1) * e K δ adjFin (Fin.last (n + c + 1))
      = e K δ adjFin (Fin.last (n + c + 1)) := by
  show _ * (crossing δ A (Fin.last (n + c + 1)) * incl δ (n + c + 1) (loop δ A n c) *
      crossingInv δ A (Fin.last (n + c + 1))) * _ = _
  have h1 : crossingInv δ A (Fin.last (n + c + 1)) * e K δ adjFin (Fin.last (n + c + 1))
      = (-(A ^ 3)) • e K δ adjFin (Fin.last (n + c + 1)) := crI_mul_self hA hδ (e_sq' δ _)
  have h2 : crossing δ A (Fin.last (n + c + 1)) * e K δ adjFin (Fin.last (n + c + 1))
      = (-(Ring.inverse A ^ 3)) • e K δ adjFin (Fin.last (n + c + 1)) := cr_mul_self hA hδ (e_sq' δ _)
  calc _ = incl δ (n + c + 1) (loop δ A n c) * crossing δ A (Fin.last (n + c + 1)) *
        incl δ (n + c + 1) (loop δ A n c) *
        (crossingInv δ A (Fin.last (n + c + 1)) * e K δ adjFin (Fin.last (n + c + 1))) := by
          simp only [mul_assoc]
    _ = (-(A ^ 3)) • (crossing δ A (Fin.last (n + c + 1)) * e K δ adjFin (Fin.last (n + c + 1))) := by
          rw [h1, mul_smul_comm, loop_cup_cr hA hδ n c]
    _ = _ := by
          rw [h2, smul_smul, show -A ^ 3 * -Ring.inverse A ^ 3 = (1 : K) by
            rw [neg_mul_neg, ← mul_pow, Ring.mul_inverse_cancel _ hA, one_pow], one_smul]

/-- An element commuting with `e_i` commutes with `σ_i` and `σ_i⁻¹`. -/
theorem commute_crossing {m : ℕ} {y : TLFin K δ m} {i : Fin m}
    (h : Commute y (e K δ adjFin i)) : Commute y (crossing δ A i) :=
  ((Commute.one_right y).smul_right _).sub_right (h.smul_right _)

theorem commute_crossingInv {m : ℕ} {y : TLFin K δ m} {i : Fin m}
    (h : Commute y (e K δ adjFin i)) : Commute y (crossingInv δ A i) :=
  ((Commute.one_right y).smul_right _).sub_right (h.smul_right _)

/-- **Naturality on the cable.** A cap between two cable strands that the loop passes commutes
with the loop. -/
theorem loop_comm_cable (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (n : ℕ) : ∀ (c k : ℕ)
    (hk1 : 1 ≤ k) (hk : k + 1 ≤ c),
    Commute (e K δ adjFin (⟨n + k, by omega⟩ : Fin (n + c + 1))) (loop δ A n c)
  | 0, k, _, hk => absurd hk (by omega)
  | c + 1, k, hk1, hk => by
    show Commute (e K δ adjFin (⟨n + k, by omega⟩ : Fin (n + c + 2)))
      (crossing δ A (Fin.last (n + c + 1)) * incl δ (n + c + 1) (loop δ A n c) *
        crossingInv δ A (Fin.last (n + c + 1)))
    by_cases hkc : k + 1 ≤ c
    · have hE : (e K δ adjFin (⟨n + k, by omega⟩ : Fin (n + c + 2)))
          = incl δ (n + c + 1) (e K δ adjFin (⟨n + k, by omega⟩ : Fin (n + c + 1))) := by
        rw [incl_e]; rfl
      have hf : Commute (e K δ adjFin (⟨n + k, by omega⟩ : Fin (n + c + 2)))
          (e K δ adjFin (Fin.last (n + c + 1))) :=
        e_commute_fin (by simp only [Fin.val_last]; omega)
      refine ((commute_crossing hf).mul_right ?_).mul_right (commute_crossingInv hf)
      rw [hE]
      exact (loop_comm_cable hA hδ n c k hk1 hkc).map (incl δ (n + c + 1))
    · obtain rfl : k = c := by omega
      obtain ⟨c', rfl⟩ : ∃ c', k = c' + 1 := ⟨k - 1, by omega⟩
      have hE : (⟨n + (c' + 1), by omega⟩ : Fin (n + (c' + 1) + 2))
          = Fin.castSucc (Fin.last (n + (c' + 1))) := Fin.ext (by simp)
      have hw : incl δ (n + c' + 2) (loop δ A n (c' + 1)) =
          crossing δ A (Fin.castSucc (Fin.last (n + c' + 1))) *
            incl δ (n + c' + 2) (incl δ (n + c' + 1) (loop δ A n c')) *
            crossingInv δ A (Fin.castSucc (Fin.last (n + c' + 1))) := by
        rw [loop, map_mul, map_mul, incl_crossing', incl_crossingInv]
      rw [hE]
      show Commute (e K δ adjFin (Fin.castSucc (Fin.last (n + c' + 1))))
        (crossing δ A (Fin.last (n + c' + 2)) * incl δ (n + c' + 2) (loop δ A n (c' + 1)) *
          crossingInv δ A (Fin.last (n + c' + 2)))
      rw [hw]
      exact nat_comm hA hδ (e_sq' δ _) (e_sq' δ _) (adj_low (δ := δ) (n + c' + 1))
        (last_adj δ (n + c' + 1)) (incl_incl_commute δ (n + c' + 1) (loop δ A n c'))

end Tower

/-! ## The cable and the shifted projector -/

section Cable

variable {K : Type*} [CommRing K] {δ A : K}

variable (δ) in
/-- The right shift `TL_{m+1} → TL_{n+m+2}`, `e_i ↦ e_{n+1+i}`: the algebra of the cable
strands. -/
noncomputable def sh (n m : ℕ) : TLFin K δ m →ₐ[K] TLFin K δ (n + m + 1) :=
  lift K δ adjFin (fun i => e K δ adjFin (⟨n + 1 + i, by omega⟩ : Fin (n + m + 1)))
    (fun _ => e_sq _)
    (fun i j h => e_adjacent (by simp only [adjFin] at h ⊢; omega))
    (fun i j h => e_farCommute (by simp only [adjFin] at h ⊢; omega))

@[simp] theorem sh_e (n m : ℕ) (i : Fin m) :
    sh δ n m (e K δ adjFin i) = e K δ adjFin (⟨n + 1 + i, by omega⟩ : Fin (n + m + 1)) :=
  lift_e _ _ _ _ _ _ _ i

theorem sh_incl (n m : ℕ) (x : TLFin K δ m) :
    sh δ n (m + 1) (incl δ m x) = incl δ (n + m + 1) (sh δ n m x) := by
  have : (sh δ n (m + 1)).comp (incl δ m) = (incl δ (n + m + 1)).comp (sh δ n m) :=
    hom_ext _ _ _ _ _ (fun i => by
      simp only [AlgHom.comp_apply, incl_e, sh_e]
      congr 1)
  exact AlgHom.congr_fun this x

theorem sh_last (n m : ℕ) :
    sh δ n (m + 1) (e K δ adjFin (Fin.last m)) = e K δ adjFin (Fin.last (n + m + 1)) := by
  rw [sh_e]; congr 1; ext; simp; omega

variable (δ A) in
/-- **The cable** of `b` parallel strands around the first `n + 1`:
`C_0 = 1`, `C_{b+1} = ι(C_b) · loop n b`. -/
noncomputable def cable (n : ℕ) : ∀ b : ℕ, TLFin K δ (n + b)
  | 0 => 1
  | b + 1 => incl δ (n + b) (cable n b) * loop δ A n b

/-- The top cap commutes with `ι(ι Z) · ι(loop n c) · loop n (c+1)`. -/
theorem top_commute (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (n c : ℕ) (Z : TLFin K δ (n + c))
    : Commute (e K δ adjFin (Fin.last (n + c + 1)))
      (incl δ (n + c + 1) (incl δ (n + c) Z * loop δ A n c) * loop δ A n (c + 1)) := by
  have hZ := (incl_incl_commute δ (n + c) Z).symm
  rw [map_mul]
  show _ * _ = _ * _
  calc _ = incl δ (n + c + 1) (incl δ (n + c) Z) * (e K δ adjFin (Fin.last (n + c + 1)) *
        incl δ (n + c + 1) (loop δ A n c) * loop δ A n (c + 1)) := by
          simp only [mul_assoc]; rw [← mul_assoc _ (incl δ (n + c + 1) _), hZ.eq, mul_assoc]
    _ = incl δ (n + c + 1) (incl δ (n + c) Z) * (incl δ (n + c + 1) (loop δ A n c) *
        loop δ A n (c + 1) * e K δ adjFin (Fin.last (n + c + 1))) := by
          rw [cup_loop_loop hA hδ n c, loop_loop_cup hA hδ n c]
    _ = _ := by simp only [mul_assoc]

/-- **Naturality on the whole cable.** Every element of the cable algebra commutes with the
cable: `sh(x) · C_{m+1} = C_{m+1} · sh(x)`. -/
theorem sh_commute_cable (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (n : ℕ) :
    ∀ (m : ℕ) (x : TLFin K δ m), Commute (sh δ n m x) (cable δ A n (m + 1)) := by
  intro m
  induction m with
  | zero => intro x; exact commute_of_gens _ _ (fun i => i.elim0) x
  | succ m ih =>
    intro x
    refine commute_of_gens _ _ (fun i => ?_) x
    rw [sh_e]
    show Commute _ (incl δ (n + m + 1) (cable δ A n (m + 1)) * loop δ A n (m + 1))
    by_cases hi : i.val < m
    · have hE : (e K δ adjFin (⟨n + 1 + i, by omega⟩ : Fin (n + (m + 1) + 1)))
          = incl δ (n + m + 1) (sh δ n m (e K δ adjFin (⟨i, hi⟩ : Fin m))) := by
        rw [sh_e, incl_e]; rfl
      refine Commute.mul_right ?_ ?_
      · rw [hE]; exact (ih _).map (incl δ (n + m + 1))
      · have := loop_comm_cable hA hδ n (m + 1) (i.val + 1) (by omega) (by omega)
        convert this using 3
        omega
    · have hE : (⟨n + 1 + i, by omega⟩ : Fin (n + (m + 1) + 1)) = Fin.last (n + m + 1) :=
        Fin.ext (by simp; omega)
      rw [hE]
      cases m with
      | zero => exact top_commute hA hδ n 0 (cable δ A n 0)
      | succ m =>
        exact top_commute hA hδ n (m + 1) (cable δ A n (m + 1))

end Cable

/-! ## The recursion for the cabled Hopf trace -/

section Rec

variable {K : Type*} [CommRing K] {δ A ε : K}

/-- If `e_i p = 0` for every generator then `y p = aug(y) • p`. -/
theorem mul_eq_aug_smul_left {m : ℕ} {p : TLFin K δ m} (hp : ∀ i, e K δ adjFin i * p = 0)
    (y : TLFin K δ m) : y * p = augmentation K δ adjFin y • p := by
  induction mem_adjoin_e y using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨j, rfl⟩ := hy; rw [hp, augmentation_e, zero_smul]
  | algebraMap r =>
    rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]; rfl
  | add y z _ _ hy hz => rw [add_mul, hy, hz, map_add, add_smul]
  | mul y z _ _ hy hz => rw [mul_assoc, hz, mul_smul_comm, hy, smul_smul, map_mul, mul_comm]

theorem inclIter_e (r : ℕ) : ∀ (m : ℕ) (i : Fin r),
    inclIter (δ := δ) r m (e K δ adjFin i) = e K δ adjFin (Fin.castLE (by omega) i)
  | 0, i => by simp only [inclIter, AlgHom.id_apply]; rfl
  | m + 1, i => by
    show incl δ (r + m) (inclIter (δ := δ) r m (e K δ adjFin i)) = _
    rw [inclIter_e r m i, incl_e]; rfl

theorem omegaC_eq (n : ℕ) : ∀ c, omegaC δ A n c = inclIter (δ := δ) n c (omega δ A n)
  | 0 => rfl
  | c + 1 => by
    show incl δ (n + c) (omegaC δ A n c) = _
    rw [omegaC_eq n c]; rfl

variable (δ) in
/-- `p_n` on the first `n + 1` strands of `TL_{n+m+2}`. -/
noncomputable def blk (n m : ℕ) : TLFin K δ (n + m + 1) := inclIter (δ := δ) n (m + 1) (jw δ n)

variable (δ) in
/-- `p_m` on the last `m + 1` strands of `TL_{n+m+2}`. -/
noncomputable def pr (n m : ℕ) : TLFin K δ (n + m + 1) := sh δ n m (jw δ m)

variable (δ) in
/-- `p_n ⊗ p_m`. -/
noncomputable def wB (n m : ℕ) : TLFin K δ (n + m + 1) := blk δ n m * pr δ n m

theorem blk_succ (n m : ℕ) : blk δ n (m + 1) = incl δ (n + m + 1) (blk δ n m) := rfl

theorem blk_commute_pr (n m : ℕ) : Commute (blk δ n m) (pr δ n m) := by
  refine (commute_of_gens (sh δ n m) _ (fun j => ?_) _).symm
  rw [sh_e]
  refine (commute_of_gens (inclIter (δ := δ) n (m + 1)) _ (fun i => ?_) _).symm
  rw [inclIter_e]
  exact e_commute_fin (by simp; omega)

theorem pr_idem (n m : ℕ) (hS : JWSpec δ m) : pr δ n m * pr δ n m = pr δ n m := by
  rw [pr, ← map_mul, hS.2.2.1]

theorem pr_mul_wB (n m : ℕ) (hS : JWSpec δ m) : pr δ n m * wB δ n m = wB δ n m := by
  rw [wB, ← mul_assoc, ← (blk_commute_pr n m).eq, mul_assoc, pr_idem n m hS]

theorem pr_succ (n m : ℕ) : pr δ n (m + 1) = incl δ (n + m + 1) (pr δ n m) -
    (qint δ (m + 1) * Ring.inverse (qint δ (m + 2))) • (incl δ (n + m + 1) (pr δ n m) *
      e K δ adjFin (Fin.last (n + m + 1)) * incl δ (n + m + 1) (pr δ n m)) := by
  rw [pr, jw_succ_inverse, map_sub, map_smul, map_mul, map_mul, sh_incl, sh_last]; rfl

theorem wB_succ (n m : ℕ) : wB δ n (m + 1) = incl δ (n + m + 1) (wB δ n m) -
    (qint δ (m + 1) * Ring.inverse (qint δ (m + 2))) • (incl δ (n + m + 1) (wB δ n m) *
      e K δ adjFin (Fin.last (n + m + 1)) * incl δ (n + m + 1) (pr δ n m)) := by
  rw [wB, pr_succ, blk_succ, mul_sub, mul_smul_comm, wB, map_mul]
  simp only [mul_assoc]

/-- **Top absorption.** `e · C_{c+2} = ι(ι C_c) · e`. -/
theorem top_absorb (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (n c : ℕ) (Z : TLFin K δ (n + c)) :
    e K δ adjFin (Fin.last (n + c + 1)) *
        (incl δ (n + c + 1) (incl δ (n + c) Z * loop δ A n c) * loop δ A n (c + 1))
      = incl δ (n + c + 1) (incl δ (n + c) Z) * e K δ adjFin (Fin.last (n + c + 1)) := by
  have hZ := (incl_incl_commute δ (n + c) Z).symm
  rw [map_mul, ← mul_assoc, ← mul_assoc, hZ.eq, mul_assoc, mul_assoc, ← mul_assoc (e K δ adjFin _),
    cup_loop_loop hA hδ n c]

variable (T : MarkovTower δ ε)

variable (A) in
/-- The cabled Hopf trace `τ((p_n ⊗ p_m) · C_{m+1})`. -/
noncomputable def cH (n m : ℕ) : K := T.τ (n + m + 1) (wB δ n m * cable δ A n (m + 1))

variable (A) in
/-- The auxiliary trace `τ((p_n ⊗ p_m) · ι(C_m))`. -/
noncomputable def cR (n m : ℕ) : K :=
  T.τ (n + m + 1) (wB δ n m * incl δ (n + m) (cable δ A n m))

theorem cable_succ (n b : ℕ) :
    cable δ A n (b + 1) = incl δ (n + b) (cable δ A n b) * loop δ A n b := rfl

/-- First term: the meridian of the new loop closes off with the scalar `λ`. -/
theorem term_one (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hε : δ * ε = 1) (n m : ℕ)
    (hSn : JWSpec δ n) :
    T.τ (n + m + 1 + 1) (incl δ (n + m + 1) (wB δ n m) *
        (incl δ (n + m + 1) (cable δ A n (m + 1)) * loop δ A n (m + 1)))
      = ε * ((A ^ (2 * n + 4) + Ring.inverse A ^ (2 * n + 4)) * cH A T n m) := by
  rw [← mul_assoc, ← map_mul, trace_loop T hA hδ hε n m, T.tr_comm]
  congr 1
  have h1 : incl δ (n + m) (omegaC δ A n m) * blk δ n m
      = augmentation K δ adjFin (omega δ A n) • blk δ n m := by
    rw [show incl δ (n + m) (omegaC δ A n m) = inclIter (δ := δ) n (m + 1) (omega δ A n) by
      rw [omegaC_eq]; rfl, blk, ← map_mul, mul_eq_aug_smul_left hSn.2.1, map_smul]
  rw [cH, wB, ← mul_assoc, ← mul_assoc, h1, aug_omega hA hδ, smul_mul_assoc, smul_mul_assoc,
    map_smul, smul_eq_mul]

/-- Second term: the cap on the new strand closes the outer loop. -/
theorem term_two (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (n m : ℕ) (hSm : JWSpec δ m) :
    T.τ (n + m + 1 + 1) (incl δ (n + m + 1) (wB δ n m) * e K δ adjFin (Fin.last (n + m + 1)) *
        incl δ (n + m + 1) (pr δ n m) *
        (incl δ (n + m + 1) (cable δ A n (m + 1)) * loop δ A n (m + 1)))
      = ε * cR A T n m := by
  have hc : Commute (incl δ (n + m + 1) (pr δ n m))
      (incl δ (n + m + 1) (cable δ A n (m + 1)) * loop δ A n (m + 1)) := by
    have := sh_commute_cable hA hδ n (m + 1) (incl δ m (jw δ m))
    rwa [sh_incl] at this
  rw [mul_assoc _ (incl δ _ (pr δ n m)), hc.eq, ← mul_assoc, T.tr_comm]
  simp only [← mul_assoc]
  rw [← map_mul (incl δ (n + m + 1)) (pr δ n m), pr_mul_wB n m hSm, cable_succ]
  simp only [mul_assoc]
  rw [top_absorb hA hδ n m, ← mul_assoc, ← map_mul]
  exact T.tr_markov _ _

/-- **The recursion, first half.** `H_{m+1} = ε λ H_m − c_{m+1} ε R_m`. -/
theorem rec_H (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hε : δ * ε = 1) (n m : ℕ)
    (hSn : JWSpec δ n) (hSm : JWSpec δ m) :
    cH A T n (m + 1) = ε * ((A ^ (2 * n + 4) + Ring.inverse A ^ (2 * n + 4)) * cH A T n m)
      - qint δ (m + 1) * Ring.inverse (qint δ (m + 2)) * (ε * cR A T n m) := by
  show T.τ (n + m + 1 + 1) (wB δ n (m + 1) *
      (incl δ (n + m + 1) (cable δ A n (m + 1)) * loop δ A n (m + 1))) = _
  rw [wB_succ, sub_mul, map_sub, smul_mul_assoc, map_smul, smul_eq_mul, term_one T hA hδ hε n m hSn,
    term_two T hA hδ n m hSm]

theorem term_R (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (n m : ℕ) (hSm : JWSpec δ m) :
    T.τ (n + m + 1 + 1) (incl δ (n + m + 1) (wB δ n m) * e K δ adjFin (Fin.last (n + m + 1)) *
        incl δ (n + m + 1) (pr δ n m) * incl δ (n + m + 1) (cable δ A n (m + 1)))
      = ε * cH A T n m := by
  have hc : Commute (incl δ (n + m + 1) (pr δ n m)) (incl δ (n + m + 1) (cable δ A n (m + 1))) :=
    (sh_commute_cable hA hδ n m (jw δ m)).map (incl δ (n + m + 1))
  rw [mul_assoc _ (incl δ _ (pr δ n m)), hc.eq, ← mul_assoc, T.tr_comm]
  simp only [← mul_assoc]
  rw [← map_mul (incl δ (n + m + 1)) (pr δ n m), pr_mul_wB n m hSm, T.tr_comm, ← mul_assoc,
    ← map_mul, T.tr_markov, T.tr_comm]
  rfl

/-- **The recursion, second half.** `R_{m+1} = (1 − c_{m+1} ε) H_m`. -/
theorem rec_R (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (n m : ℕ) (hSm : JWSpec δ m) :
    cR A T n (m + 1) = (1 - qint δ (m + 1) * Ring.inverse (qint δ (m + 2)) * ε) * cH A T n m := by
  show T.τ (n + m + 1 + 1) (wB δ n (m + 1) * incl δ (n + m + 1) (cable δ A n (m + 1))) = _
  rw [wB_succ, sub_mul, map_sub, smul_mul_assoc, map_smul, smul_eq_mul, ← map_mul, T.tr_incl,
    term_R T hA hδ n m hSm]
  show cH A T n m - _ = _
  ring

/-- `(A^{2N} + A^{−2N})·[p+N] = [p+2N] + [p]`. -/
theorem lam_mul_qint (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) : ∀ N p : ℕ,
    (A ^ (2 * N) + Ring.inverse A ^ (2 * N)) * qint δ (p + N) = qint δ (p + 2 * N) + qint δ p
  | 0, p => by simp only [mul_zero, pow_zero, add_zero]; ring
  | 1, p => by rw [mul_one, ← hδ, qint_add_two]; ring
  | N + 2, p => by
    have hAB : A * Ring.inverse A = 1 := Ring.mul_inverse_cancel _ hA
    have hΛ : A ^ (2 * (N + 2)) + Ring.inverse A ^ (2 * (N + 2)) =
        δ * (A ^ (2 * (N + 1)) + Ring.inverse A ^ (2 * (N + 1))) - (A ^ (2 * N) + Ring.inverse A ^ (2 * N)) := by
      rw [hδ]
      linear_combination (-(A * Ring.inverse A + 1) * (Ring.inverse A ^ (2 * N) + A ^ (2 * N))) * hAB
    have ih1 := lam_mul_qint hA hδ (N + 1) (p + 1)
    have ih0 := lam_mul_qint hA hδ N (p + 2)
    rw [show p + 1 + (N + 1) = p + (N + 2) by ring,
      show p + 1 + 2 * (N + 1) = p + 2 * N + 2 + 1 by ring] at ih1
    rw [show p + 2 + N = p + (N + 2) by ring, show p + 2 + 2 * N = p + 2 * N + 2 by ring] at ih0
    have hc := qint_add_two δ (p + 2 * N + 2)
    have he := qint_add_two δ p
    rw [show p + 2 * (N + 2) = p + 2 * N + 2 + 2 by ring, hΛ]
    linear_combination δ * ih1 - ih0 - hc - he

theorem cR_zero (n : ℕ) : cR A T n 0 = T.τ n (jw δ n) := by
  show T.τ (n + 1) (incl δ n (jw δ n) * sh δ n 0 (jw δ 0) * incl δ n 1) = _
  rw [show jw δ 0 = 1 from rfl, map_one, map_one, mul_one, mul_one, T.tr_incl]

theorem cH_zero (n : ℕ) : cH A T n 0 = T.τ (n + 1) (wQ δ (n + 1) * hopfW δ A (n + 1)) := by
  show T.τ (n + 1) (incl δ n (jw δ n) * sh δ n 0 (jw δ 0) * (incl δ n 1 * hopfW δ A (n + 1))) = _
  rw [show jw δ 0 = 1 from rfl, map_one, map_one, mul_one, one_mul]; rfl

theorem cable_trace_aux (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hε : δ * ε = 1) (n : ℕ)
    (hn : ∀ k ≤ n, IsUnit (qint δ (k + 1))) : ∀ m : ℕ, (∀ k ≤ m, IsUnit (qint δ (k + 1))) →
      δ ^ (n + m + 2) * cH A T n m = qint δ ((n + 2) * (m + 2)) ∧
        qint δ (m + 1) * (δ ^ (n + m + 2) * cR A T n m) = qint δ (m + 2) * qint δ ((n + 2) * (m + 1))
  | 0, _ => by
    have h := hopf_trace T hA hδ hε (n + 1) (fun k hk => hn k (by omega))
    have hl := lam_mul_qint hA hδ (n + 2) 0
    have hτ := tau_jw_of_isUnit T hε n hn (fun j hj => jw_spec_of_isUnit δ j (fun k hk => hn k (by omega)))
    have hpow : δ ^ (n + 1) * ε ^ (n + 1) = 1 := by rw [← mul_pow, hε, one_pow]
    simp only [show n + 1 + 1 = n + 2 from rfl] at h
    simp only [zero_add, qint_zero, add_zero] at hl
    rw [cH_zero, cR_zero, hτ, show n + 0 + 2 = n + 2 from rfl, show (n + 2) * (0 + 2) = 2 * (n + 2)
      by ring, show (n + 2) * (0 + 1) = n + 2 by ring, qint_two]
    refine ⟨?_, ?_⟩
    · linear_combination h + hl
    · rw [show (0 : ℕ) + 1 = 1 from rfl, qint_one]
      linear_combination (δ * qint δ (n + 2)) * hpow
  | m + 1, hm => by
    obtain ⟨ih1, ih2⟩ := cable_trace_aux hA hδ hε n hn m (fun k hk => hm k (by omega))
    have hSn := jw_spec_of_isUnit δ n hn
    have hSm := jw_spec_of_isUnit δ m (fun k hk => hm k (by omega))
    have eH := rec_H T hA hδ hε n m hSn hSm
    have eR := rec_R T hA hδ n m hSm
    have hq2 : IsUnit (qint δ (m + 2)) := hm (m + 1) le_rfl
    have hcq : qint δ (m + 1) * Ring.inverse (qint δ (m + 2)) * qint δ (m + 2) = qint δ (m + 1) := by
      rw [mul_assoc, Ring.inverse_mul_cancel _ hq2, mul_one]
    have cheb := lam_mul_qint hA hδ (n + 2) ((n + 2) * (m + 1))
    rw [show (n + 2) * (m + 1) + (n + 2) = (n + 2) * (m + 2) by ring,
      show (n + 2) * (m + 1) + 2 * (n + 2) = (n + 2) * (m + 3) by ring,
      show 2 * (n + 2) = 2 * n + 4 by ring] at cheb
    have hq3 := qint_add_two δ (m + 1)
    simp only [show m + 1 + 2 = m + 3 from rfl, show m + 1 + 1 = m + 2 from rfl] at hq3
    set c := qint δ (m + 1) * Ring.inverse (qint δ (m + 2))
    set D := δ ^ (n + m + 2)
    have hcr : c * (D * cR A T n m) = qint δ ((n + 2) * (m + 1)) := by
      apply hq2.mul_left_cancel
      linear_combination (D * cR A T n m) * hcq + ih2
    rw [show n + (m + 1) + 2 = n + m + 2 + 1 by ring, pow_succ,
      show (n + 2) * (m + 1 + 2) = (n + 2) * (m + 3) by ring,
      show (n + 2) * (m + 1 + 1) = (n + 2) * (m + 2) by ring,
      show m + 1 + 1 = m + 2 from rfl, show m + 1 + 2 = m + 3 from rfl, eH, eR]
    refine ⟨?_, ?_⟩
    · linear_combination ((A ^ (2 * n + 4) + Ring.inverse A ^ (2 * n + 4)) * D * cH A T n m
        - c * D * cR A T n m) * hε + (A ^ (2 * n + 4) + Ring.inverse A ^ (2 * n + 4)) * ih1 - hcr + cheb
    · linear_combination (-(c * qint δ (m + 2) * D * cH A T n m)) * hε
        - (D * cH A T n m) * hcq + (qint δ (m + 2) * δ - qint δ (m + 1)) * ih1
        - qint δ ((n + 2) * (m + 2)) * hq3

/-- **The cabled Hopf trace.** For any Markov trace with `δε = 1`, the Hopf link of `p_n` on
`n + 1` strands with `p_m` on `m + 1` strands is `δ^{n+m+2}·τ = [(n+2)(m+2)]`. -/
theorem cable_trace (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hε : δ * ε = 1) (n m : ℕ)
    (hn : ∀ k ≤ n, IsUnit (qint δ (k + 1))) (hm : ∀ k ≤ m, IsUnit (qint δ (k + 1))) :
    δ ^ (n + m + 2) * cH A T n m = qint δ ((n + 2) * (m + 2)) :=
  (cable_trace_aux T hA hδ hε n hn m hm).1

end Rec

/-! ## At a root of unity: every row `S_{b,j}` -/

section RootOfUnity

open QOU.HeckeTemperleyLieb.TLRootOfUnity QOU.HeckeTemperleyLieb.TLVacuumRow

variable {K : Type*} [Field K]

/-- **Every row of `S` from braiding.** At `A = ω`, `ζ = ω²` a primitive `2(k+2)`-th root of
unity, for any Markov trace with `δε = 1`, the Hopf link of `p_n` on `n + 1 ≤ k` strands with the
cable `p_m` on `m + 1 ≤ k` strands is the `S`-matrix entry `S_{n+1,m+1} = [(n+2)(m+2)]`. -/
theorem cable_row_eq_sMatrix (ω : Kˣ) (k : ℕ) (hζ : IsPrimitiveRoot (ω ^ 2) (2 * (k + 2)))
    {ε : K} (T : MarkovTower (((ω ^ 2 : Kˣ) : K) + (((ω ^ 2)⁻¹ : Kˣ) : K)) ε)
    (hε : (((ω ^ 2 : Kˣ) : K) + (((ω ^ 2)⁻¹ : Kˣ) : K)) * ε = 1) (n m : ℕ) (hn : n + 1 ≤ k)
    (hm : m + 1 ≤ k) :
    (((ω ^ 2 : Kˣ) : K) + (((ω ^ 2)⁻¹ : Kˣ) : K)) ^ (n + m + 2) * cH (ω : K) T n m =
      sMatrix (ω ^ 2) k ⟨n + 1, by omega⟩ ⟨m + 1, by omega⟩ := by
  have hδ : ((ω ^ 2 : Kˣ) : K) + (((ω ^ 2)⁻¹ : Kˣ) : K) = (ω : K) ^ 2 + Ring.inverse (ω : K) ^ 2 := by
    rw [Ring.inverse_eq_inv', Units.val_inv_eq_inv_val, Units.val_pow_eq_pow_val, inv_pow]
  have hg : ∀ j ≤ k - 1, IsUnit (qint (((ω ^ 2 : Kˣ) : K) + (((ω ^ 2)⁻¹ : Kˣ) : K)) (j + 1)) :=
    fun j hj => by rw [qint_eq_qInt]; exact (qInt_ne_zero k hζ (by omega) (by omega)).isUnit
  rw [cable_trace T ω.isUnit hδ hε n m (fun j hj => hg j (by omega))
    (fun j hj => hg j (by omega)), qint_eq_qInt]
  rfl

end RootOfUnity

end QOU.HeckeTemperleyLieb.TLCable
