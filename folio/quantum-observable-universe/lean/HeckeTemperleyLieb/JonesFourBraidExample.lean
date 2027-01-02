import HeckeTemperleyLieb.BurauUnitary
import HeckeTemperleyLieb.JonesFourBraid

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# A 4-braid knot with a large Alexander polynomial at a fifth root of unity

Jones 1985, Corollary 24, says that a knot with `Δ(e^{2πi/5}) > 6.5` is not the closure of a 4-braid. The bound `6.5` is too
small. The closure of the braid

  `σ₃⁻¹ σ₁⁻¹ σ₂ σ₁⁻² σ₃⁻¹ σ₂⁻² σ₃² σ₂⁻¹ σ₁⁻² σ₂⁻²`

on four strands is a knot (`components_fourBraid`), with `Δ(e^{2πi/5}) = 2 + 3 φ = φ⁴ = 6.854…`, `φ` the golden ratio
(`conway_fourBraid`, `corollary_24_counterexample`). Its Alexander polynomial is
`t⁵ − 4t⁴ + 10t³ − 12t² + 5t + 1 + 5t⁻¹ − 12t⁻² + 10t⁻³ − 4t⁻⁴ + t⁻⁵`.

The value is computed from the Burau determinant (`burau_det`) in the ring `ℤ[s]`, `s⁴ − s³ + s² − s + 1 = 0`, of integer
quadruples (`Z10`), and holds in every commutative ring with such an `s`.

A corrected form follows from the bound of `HeckeTemperleyLieb.BurauUnitary`: if `|Δ(e^{2πi/5})| > 8`, the link is not the closure
of a 4-braid (`ne_four_braid_of_norm`).

The printed corollary (s0273-0979-1985-15304-2, Corollary 24) is false; the corrected form is the theorem
`ne_four_braid_of_norm`.
-/

namespace QOU.LinkCarrier

open QOU.SchurWeyl.MarkovTraceAtOne

/-- The numbers `a + b s + c s² + d s³` with integers `a, b, c, d` and `s⁴ = s³ − s² + s − 1`. -/
@[ext] structure Z10 where
  (a b c d : ℤ)
  deriving DecidableEq

namespace Z10

instance : Zero Z10 := ⟨⟨0, 0, 0, 0⟩⟩
instance : One Z10 := ⟨⟨1, 0, 0, 0⟩⟩
instance : Add Z10 := ⟨fun x y => ⟨x.a + y.a, x.b + y.b, x.c + y.c, x.d + y.d⟩⟩
instance : Neg Z10 := ⟨fun x => ⟨-x.a, -x.b, -x.c, -x.d⟩⟩
instance : Mul Z10 := ⟨fun x y =>
  let p := x.b * y.d + x.c * y.c + x.d * y.b
  let q := x.c * y.d + x.d * y.c
  let r := x.d * y.d
  ⟨x.a * y.a - p - q, x.a * y.b + x.b * y.a + p - r, x.a * y.c + x.b * y.b + x.c * y.a - p, x.a * y.d + x.b * y.c + x.c * y.b + x.d * y.a + p⟩⟩

theorem zero_def : (0 : Z10) = ⟨0, 0, 0, 0⟩ := rfl
theorem one_def : (1 : Z10) = ⟨1, 0, 0, 0⟩ := rfl
theorem add_def (x y : Z10) : x + y = ⟨x.a + y.a, x.b + y.b, x.c + y.c, x.d + y.d⟩ := rfl
theorem neg_def (x : Z10) : -x = ⟨-x.a, -x.b, -x.c, -x.d⟩ := rfl
theorem mul_def (x y : Z10) : x * y = ⟨x.a * y.a - (x.b * y.d + x.c * y.c + x.d * y.b) - (x.c * y.d + x.d * y.c),
  x.a * y.b + x.b * y.a + (x.b * y.d + x.c * y.c + x.d * y.b) - x.d * y.d,
  x.a * y.c + x.b * y.b + x.c * y.a - (x.b * y.d + x.c * y.c + x.d * y.b),
  x.a * y.d + x.b * y.c + x.c * y.b + x.d * y.a + (x.b * y.d + x.c * y.c + x.d * y.b)⟩ := rfl

instance : CommRing Z10 where
  add_assoc x y z := by ext <;> simp only [add_def] <;> ring
  zero_add x := by ext <;> simp only [add_def, zero_def] <;> ring
  add_zero x := by ext <;> simp only [add_def, zero_def] <;> ring
  add_comm x y := by ext <;> simp only [add_def] <;> ring
  neg_add_cancel x := by ext <;> simp only [add_def, neg_def, zero_def] <;> ring
  mul_assoc x y z := by ext <;> simp only [mul_def] <;> ring
  one_mul x := by ext <;> simp only [mul_def, one_def] <;> ring
  mul_one x := by ext <;> simp only [mul_def, one_def] <;> ring
  mul_comm x y := by ext <;> simp only [mul_def] <;> ring
  left_distrib x y z := by ext <;> simp only [mul_def, add_def] <;> ring
  right_distrib x y z := by ext <;> simp only [mul_def, add_def] <;> ring
  zero_mul x := by ext <;> simp only [mul_def, zero_def] <;> ring
  mul_zero x := by ext <;> simp only [mul_def, zero_def] <;> ring
  nsmul := nsmulRec
  zsmul := zsmulRec

/-- The unit `s`; its inverse is `−s⁴ = 1 − s + s² − s³`. -/
def s : Z10ˣ := ⟨⟨0, 1, 0, 0⟩, ⟨1, -1, 1, -1⟩, by decide, by decide⟩

/-- The value at a root of `s⁴ − s³ + s² − s + 1` in a commutative ring. -/
def eval {R : Type*} [CommRing R] (x : R) (hx : x ^ 4 - x ^ 3 + x ^ 2 - x + 1 = 0) : Z10 →+* R where
  toFun z := z.a + z.b * x + z.c * x ^ 2 + z.d * x ^ 3
  map_one' := by simp [one_def]
  map_zero' := by simp [zero_def]
  map_add' y z := by simp only [add_def]; push_cast; ring
  map_mul' y z := by
    simp only [mul_def]; push_cast
    linear_combination -((y.b : R) * z.d + y.c * z.c + y.d * z.b + (y.c * z.d + y.d * z.c) * (x + 1)
      + y.d * z.d * (x ^ 2 + x)) * hx

theorem eval_s {R : Type*} [CommRing R] (x : Rˣ) (hx : (x : R) ^ 4 - (x : R) ^ 3 + (x : R) ^ 2 - x + 1 = 0) :
    Units.map (eval (x : R) hx : Z10 →* R) s = x := Units.ext (by
  change ((0 : ℤ) : R) + ((1 : ℤ) : R) * x + ((0 : ℤ) : R) * (x : R) ^ 2 + ((0 : ℤ) : R) * (x : R) ^ 3 = x
  push_cast; ring)

end Z10

/-- The braid `σ₃⁻¹ σ₁⁻¹ σ₂ σ₁⁻² σ₃⁻¹ σ₂⁻² σ₃² σ₂⁻¹ σ₁⁻² σ₂⁻²` on four strands (the generators are `σ 0, σ 1, σ 2`). -/
def fourBraid : Braid 3 :=
  (σ 2)⁻¹ * (σ 0)⁻¹ * σ 1 * (σ 0)⁻¹ * (σ 0)⁻¹ * (σ 2)⁻¹ * (σ 1)⁻¹ * (σ 1)⁻¹ * σ 2 * σ 2 * (σ 1)⁻¹ * (σ 0)⁻¹ * (σ 0)⁻¹
    * (σ 1)⁻¹ * (σ 1)⁻¹

theorem writhe_fourBraid : Multiplicative.toAdd (writhe 3 fourBraid) = -9 := by
  simp only [fourBraid, _root_.map_mul, _root_.map_inv, writhe_σ]; rfl

theorem components_fourBraid : components (close ⟨3, fourBraid⟩) = 1 := by
  have h : permHom 3 fourBraid = Equiv.swap 0 1 * Equiv.swap 1 2 * Equiv.swap 2 3 := by
    simp only [fourBraid, _root_.map_mul, _root_.map_inv, permHom_σ]
    decide +kernel
  change Nat.card (Quotient (Equiv.Perm.SameCycle.setoid (permHom 3 fourBraid))) = 1
  rw [h, Nat.card_eq_one_iff_unique]
  refine ⟨⟨fun x y => ?_⟩, ⟨⟦0⟧⟩⟩
  induction x using Quotient.inductionOn with | _ x
  induction y using Quotient.inductionOn with | _ y
  refine Quotient.sound ?_
  change Equiv.Perm.SameCycle _ x y
  revert x y; decide +kernel

/-- The images of the basis functions under the Burau operator of the braid. -/
def fourBraidImage : Fin 4 → Sp Z10 (Fin 4) :=
  ![![⟨18, -38, 30, -9⟩, ⟨22, -55, 53, -21⟩, ⟨1, 2, -6, 3⟩, ⟨4, 13, -28, 18⟩],
    ![⟨-15, 7, 16, -21⟩, ⟨-29, 23, 11, -26⟩, ⟨5, -6, 4, -1⟩, ⟨20, -30, 19, -1⟩],
    ![⟨2, 34, -56, 37⟩, ⟨16, 32, -76, 58⟩, ⟨-6, 5, 2, -4⟩, ⟨-29, 25, 8, -22⟩],
    ![⟨-4, -3, 10, -7⟩, ⟨-8, 0, 12, -11⟩, ⟨1, -1, 0, 2⟩, ⟨6, -8, 1, 5⟩]]

theorem burauOp_fourBraid (y : Fin 4) : (burauOp (Z10.s ^ 2) 3 fourBraid : Op Z10 (Fin 4)) (Sp.single y) = fourBraidImage y := by
  simp only [fourBraid, _root_.map_mul, burauOp_σ, burauOp_σ_inv, Units.val_mul]
  refine Sp.ext fun x => ?_
  revert x y
  decide +kernel

theorem det_fourBraid_Z10 : (burauN (R := Z10) (Z10.s ^ 2) 3 fourBraid).det
    = ↑(Z10.s⁻¹ ^ 12) * geomT ((Z10.s : Z10) ^ 2) 3 ^ 2 * (2 + 3 * (↑Z10.s + ↑Z10.s⁻¹)) := by
  have h : ∀ x y, ent (burauN (R := Z10) (Z10.s ^ 2) 3 fourBraid) x y
      = (if x = y then 1 else 0) - fourBraidImage y x + ((Z10.s : Z10) ^ 2) ^ (y : ℕ) := fun x y => by
    have h1 : powFun (↑(Z10.s ^ 2) : Z10) 3 (Sp.single y) = ((Z10.s : Z10) ^ 2) ^ (y : ℕ) := by
      rw [powFun_apply]; simp [Sp.single_apply]
    rw [burauN, ent_add, ent_sub, ent_one, ent, burauOp_fourBraid, ent, LinearMap.smulRight_apply, h1, Sp.smul_apply]
    simp [oneFn]
  rw [Op.det_eq_sum]
  simp only [h]
  decide +kernel

/-- **The Alexander polynomial of the closed braid at `t = s²`, for every `s` with `s⁴ − s³ + s² − s + 1 = 0`**, is
`2 + 3 (s + s⁻¹)`. -/
theorem conway_fourBraid {R : Type*} [CommRing R] {s : Rˣ} (hs : (s : R) ^ 4 - (s : R) ^ 3 + (s : R) ^ 2 - s + 1 = 0)
    {D : BraidClosure → R} (hD : IsConway s D) : D (close ⟨3, fourBraid⟩) = 2 + 3 * ((s : R) + ↑s⁻¹) := by
  have hi : (s : R) * ↑s⁻¹ = 1 := Units.mul_inv s
  have h1 := burau_det hD fourBraid
  have h2 := congrArg (Z10.eval (s : R) hs) det_fourBraid_Z10
  have e1 : ∀ u : Z10ˣ, Z10.eval (s : R) hs u = ↑(Units.map (Z10.eval (s : R) hs : Z10 →* R) u) := fun _ => rfl
  simp only [det_burauN_map, map_mul, map_add, _root_.map_pow (Z10.eval (s : R) hs), geomT_map, map_ofNat, e1, _root_.map_pow,
    _root_.map_inv, Z10.eval_s] at h2
  have h3 : ((-s⁻¹ : Rˣ)) ^ (-9 : ℤ) = -s ^ 9 := by
    rw [zpow_neg, ← inv_zpow, inv_neg, inv_inv]
    change (-s) ^ 9 = -s ^ 9
    exact Odd.neg_pow (by decide) s
  rw [h2, writhe_fourBraid, h3] at h1
  simp only [Units.val_neg, Units.val_pow_eq_pow_val] at h1
  have g : geomT ((s : R) ^ 2) 3 = -(s : R) ^ 8 := by
    rw [geomT, Fin.sum_univ_castSucc, Fin.sum_univ_castSucc, Fin.sum_univ_castSucc, Fin.sum_univ_one]
    change ((s : R) ^ 2) ^ 0 + ((s : R) ^ 2) ^ 1 + ((s : R) ^ 2) ^ 2 + ((s : R) ^ 2) ^ 3 = _
    linear_combination ((s : R) ^ 4 + (s : R) ^ 3 + (s : R) ^ 2 + s + 1) * hs
  have hs5 : (s : R) ^ 5 = -1 := by linear_combination ((s : R) + 1) * hs
  have hi4 : (↑s⁻¹ : R) = -(s : R) ^ 4 := by linear_combination (↑s⁻¹ : R) * hs5 - (s : R) ^ 4 * hi
  rw [g, hi4] at h1
  rw [hi4]
  have h30 : ((s : R) ^ 5) ^ 6 = 1 := by rw [hs5]; norm_num
  have h75 : ((s : R) ^ 5) ^ 15 = -1 := by rw [hs5]; norm_num
  linear_combination -(s : R) ^ 2 * h1 - D (close ⟨3, fourBraid⟩) * h30 - (2 + 3 * ((s : R) + -(s : R) ^ 4)) * h75

theorem fifth_root {s : ℂˣ} (hs : (s : ℂ) ^ 4 - (s : ℂ) ^ 3 + (s : ℂ) ^ 2 - s + 1 = 0) :
    ‖(s : ℂ)‖ = 1 ∧ (s : ℂ) + ↑s⁻¹ = ((2 * (s : ℂ).re : ℝ) : ℂ) ∧ (2 * (s : ℂ).re) ^ 2 = 2 * (s : ℂ).re + 1 := by
  have hs5 : (s : ℂ) ^ 5 = -1 := by linear_combination ((s : ℂ) + 1) * hs
  have hn : ‖(s : ℂ)‖ = 1 := by
    have : ‖(s : ℂ)‖ ^ 5 = 1 := by rw [← norm_pow, hs5, norm_neg, norm_one]
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) (by norm_num)).1 this
  have hsum : (s : ℂ) + ↑s⁻¹ = ((2 * (s : ℂ).re : ℝ) : ℂ) := by rw [← conj_s hn, Complex.add_conj]
  refine ⟨hn, hsum, ?_⟩
  have hi : (s : ℂ) * ↑s⁻¹ = 1 := Units.mul_inv s
  have hq : ((s : ℂ) + ↑s⁻¹) ^ 2 = ((s : ℂ) + ↑s⁻¹) + 1 := by
    linear_combination (↑s⁻¹ : ℂ) ^ 2 * hs + (2 - ((s : ℂ) * ↑s⁻¹ + 1) * ((s : ℂ) ^ 2 + 1 - s) + ↑s⁻¹) * hi
  rw [hsum] at hq
  exact_mod_cast hq

/-- **Corollary 24 of Jones 1985 is false as printed.** At `√t = e^{πi/5}`, the root of `s⁴ − s³ + s² − s + 1` with positive real
part and `t = e^{±2πi/5}`, the closed 4-braid is a knot whose Alexander polynomial has a real value above `13/2`. -/
theorem corollary_24_counterexample {s : ℂˣ} (hs : (s : ℂ) ^ 4 - (s : ℂ) ^ 3 + (s : ℂ) ^ 2 - s + 1 = 0) (hre : 0 < (s : ℂ).re)
    {D : BraidClosure → ℂ} (hD : IsConway s D) :
    components (close ⟨3, fourBraid⟩) = 1 ∧ ∃ x : ℝ, 13 / 2 < x ∧ D (close ⟨3, fourBraid⟩) = x := by
  obtain ⟨-, hsum, hq⟩ := fifth_root hs
  refine ⟨components_fourBraid, 2 + 3 * (2 * (s : ℂ).re), by nlinarith, ?_⟩
  rw [conway_fourBraid hs hD, hsum]; push_cast; ring

/-- **A corrected form of Corollary 24.** If the Alexander polynomial of a link at `t = e^{2πi/5}` has absolute value more than `8`,
the link is not the closure of a 4-braid. The printed bound is `6.5`, and `corollary_24_counterexample` shows that it is too small.

Cited result: s0273-0979-1985-15304-2#corollary:24 -/
theorem ne_four_braid_of_norm {s : ℂˣ} (hs : (s : ℂ) ^ 4 - (s : ℂ) ^ 3 + (s : ℂ) ^ 2 - s + 1 = 0) (hre : 0 < (s : ℂ).re)
    {D : BraidClosure → ℂ} (hD : IsConway s D) {c : BraidClosure} (h : 8 < ‖D c‖) (b : Braid 3) : c ≠ close ⟨3, b⟩ := by
  rintro rfl
  obtain ⟨hn, -, hq⟩ := fifth_root hs
  set d := 2 * (s : ℂ).re with hd
  have hd0 : 0 < d := by rw [hd]; linarith
  have q2 : qNat d 2 = d := by simp [qNat]
  have q3 : qNat d 3 = d := by simp only [qNat]; linarith
  have q4 : qNat d 4 = 1 := by change d * qNat d 3 - qNat d 2 = 1; rw [q2, q3]; linarith
  have := qNat_mul_norm_conway_le hn (m := 3) (fun k hk hk' => by
    rw [← hd]
    interval_cases k
    · exact one_pos
    · rwa [q2]
    · rwa [q3]
    · rw [q4]; exact one_pos) hD b
  rw [← hd, q4] at this
  norm_num at this
  linarith

end QOU.LinkCarrier
