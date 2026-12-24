import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.Algebra.BigOperators.Finprod
import QOU.Nuclear.TetIndexTriality

/-!
# QOU.QBeta.FourOneLatticeSum: the lattice sum of the figure-eight index and its recursion

Bean `qou-s5qs`. With `I_Δ(m, e) = q^{-em/2} F(m, e)` the figure-eight index at flux `0` is
`Σ_{a, b ∈ ℤ} q^{-ab} F(a, b) F(b, a)`. This file treats the shifted sums

`SS s u = Σ_{a, b} q^{-ab} F(a + s, b) F(b + u, a)`,

as Laurent series given by their coefficients.

* `deg_growth`, `tt_fin`: the lowest degree of the `(a, b)` term grows like `(a² + b²)/4`, so each
  power of `q` receives finitely many terms and every rearrangement below is a finite one.
* `SS_rec_s`, `SS_rec_u`: the recursion `F(m, e) = F(m + 1, e) + q^{-m} F(m, e + 1)`, applied to one
  factor and followed by a shift of the lattice.
* `SS_rec`: hence `L_{i+1} + L_{i-1} = (2 - q^i) L_i` for `L_i = SS (-i) 0`.

-- Ref: [garoufalidis2012] Garoufalidis 1208.1663 (eq rec1, Lemma lem.degID)
-/

namespace QOU.QBeta.FourOneLatticeSum
open QOU.QBeta.TetIndexDegree QOU.QBeta.TetIndexTriality

set_option maxHeartbeats 4000000 in
/-- **Quadratic growth.** The degree of the `(a, b)` term grows like `a² + b²`. -/
theorem deg_growth (a b s u : ℤ) :
    a ^ 2 + b ^ 2 ≤ 4 * (deg2 (a + s) b + deg2 (b + u) a + s * b + u * a) +
      20 * (s ^ 2 + u ^ 2 + 1) := by
  rcases deg2_cases (a + s) b with ⟨p1, p2, d1⟩ | ⟨p1, p2, d1⟩ | ⟨p1, p2, d1⟩ <;>
  rcases deg2_cases (b + u) a with ⟨r1, r2, d2⟩ | ⟨r1, r2, d2⟩ | ⟨r1, r2, d2⟩ <;>
  rw [d1, d2] <;>
  nlinarith [mul_nonneg (sub_nonneg.2 p1) (sub_nonneg.2 p2),
    mul_nonneg (sub_nonneg.2 r1) (sub_nonneg.2 r2), sq_nonneg (a + 2 * s), sq_nonneg (b + 2 * u),
    sq_nonneg (b + 2 * s), sq_nonneg (a + 2 * u)]

theorem Fc_bound {m e j : ℤ} (h : Fc m e j ≠ 0) : e * m + deg2 m e ≤ 2 * j := by
  by_contra hlt
  have a := tet_degree_bound_proved m e (2 * j - e * m) (by linarith)
  rw [tetCoeff_eq, show 2 * j - e * m + e * m = 2 * j by ring, if_pos (even_two_mul j),
    Int.mul_ediv_cancel_left _ two_ne_zero] at a
  exact h a

theorem Fc_bdd (m e : ℤ) : BddBelow (Function.support (Fc m e)) :=
  ⟨-|e * m|, fun j hj => by
    have := Fc_bound hj
    have := deg2_nonneg m e
    have := neg_abs_le (e * m)
    have := abs_nonneg (e * m)
    linarith⟩

/-- `F(m, e)` as a Laurent series in `q`. -/
noncomputable def Fs (m e : ℤ) : HahnSeries ℤ ℤ := HahnSeries.ofSuppBddBelow (Fc m e) (Fc_bdd m e)

@[simp] theorem Fs_coeff (m e j : ℤ) : (Fs m e).coeff j = Fc m e j := rfl

/-- `q^n`. -/
noncomputable def Q (n : ℤ) : HahnSeries ℤ ℤ := HahnSeries.single n 1

theorem Q_coeff (n j : ℤ) (y : HahnSeries ℤ ℤ) : (Q n * y).coeff j = y.coeff (j - n) := by
  have := HahnSeries.coeff_single_mul_add (r := (1 : ℤ)) (x := y) (a := j - n) (b := n)
  rwa [sub_add_cancel, one_mul] at this

theorem Q_add (m n : ℤ) : Q (m + n) = Q m * Q n := by
  simp [Q, HahnSeries.single_mul_single]

theorem Fs_rec1 (m e : ℤ) : Fs m e = Fs (m + 1) e + Q (-m) * Fs m (e + 1) := by
  ext j
  rw [HahnSeries.coeff_add, Q_coeff, Fs_coeff, Fs_coeff, Fs_coeff, Fc_rec1]
  simp

/-- The product of two coefficient-bounded series is coefficient-bounded. -/
theorem mul_coeff_ne {x y : HahnSeries ℤ ℤ} {d d' j : ℤ} (hx : ∀ i, x.coeff i ≠ 0 → d ≤ 2 * i)
    (hy : ∀ i, y.coeff i ≠ 0 → d' ≤ 2 * i) (h : (x * y).coeff j ≠ 0) : d + d' ≤ 2 * j := by
  rw [HahnSeries.coeff_mul] at h
  obtain ⟨p, hp, h0⟩ := Finset.exists_ne_zero_of_sum_ne_zero h
  have hp := (Finset.mem_addAntidiagonal.1 hp).2.2
  have a := hx _ (left_ne_zero_of_mul h0)
  have b := hy _ (right_ne_zero_of_mul h0)
  linarith

/-- The `(a, b)` term `q^{-ab} F(a + s, b) F(b + u, a)`. -/
noncomputable def tt (s u : ℤ) (p : ℤ × ℤ) : HahnSeries ℤ ℤ :=
  Q (-(p.1 * p.2)) * (Fs (p.1 + s) p.2 * Fs (p.2 + u) p.1)

theorem tt_fin (s u j : ℤ) : (Function.support fun p => (tt s u p).coeff j).Finite := by
  set B := 8 * |j| + 20 * (s ^ 2 + u ^ 2 + 1)
  refine (Set.finite_Icc ((-B, -B) : ℤ × ℤ) (B, B)).subset ?_
  rintro ⟨a, b⟩ h
  rw [Function.mem_support, tt, Q_coeff] at h
  have h1 := mul_coeff_ne (fun _ h => Fc_bound h) (fun _ h => Fc_bound h) h
  have h2 := deg_growth a b s u
  have h3 : a ^ 2 + b ^ 2 ≤ B := by
    have := le_abs_self j
    simp only at h1
    simp only [B]; nlinarith
  have key : ∀ c : ℤ, |c| ≤ c ^ 2 := fun c => by
    rw [← sq_abs]; rcases (abs_nonneg c).eq_or_lt with h | h <;> nlinarith
  have a1 := abs_le.1 (show |a| ≤ B by nlinarith [sq_nonneg b, key a])
  have b1 := abs_le.1 (show |b| ≤ B by nlinarith [sq_nonneg a, key b])
  exact ⟨⟨a1.1, b1.1⟩, ⟨a1.2, b1.2⟩⟩

/-- `Σ_{a, b} q^{-ab} F(a + s, b) F(b + u, a)`, coefficient of `q^j`. -/
noncomputable def SS (s u j : ℤ) : ℤ := ∑ᶠ p, (tt s u p).coeff j

theorem SS_rec_s (s j : ℤ) : SS s 0 j - SS (s + 1) 0 j = SS s (-1) (j + s) := by
  unfold SS
  rw [← finsum_sub_distrib (tt_fin _ _ _) (tt_fin _ _ _)]
  refine Eq.trans ?_ (finsum_comp_equiv ((Equiv.refl ℤ).prodCongr (Equiv.addRight (1 : ℤ))))
  refine finsum_congr fun ⟨a, b⟩ => ?_
  rw [← HahnSeries.coeff_sub, show j + s = j - (-s) by ring, ← Q_coeff]
  congr 1
  simp only [tt, Equiv.prodCongr_apply, Prod.map_apply, Equiv.refl_apply, Equiv.coe_addRight,
    add_zero]
  rw [Fs_rec1 (a + s) b, show -(a * (b + 1)) = -(a * b) + -a by ring, Q_add, neg_add, Q_add,
    show b + 1 + -1 = b by ring, ← add_assoc]
  ring

theorem SS_rec_u (s j : ℤ) : SS s (-1) j - SS s 0 j = SS (s - 1) (-1) (j - 1) := by
  unfold SS
  rw [← finsum_sub_distrib (tt_fin _ _ _) (tt_fin _ _ _)]
  refine Eq.trans ?_ (finsum_comp_equiv ((Equiv.addRight (1 : ℤ)).prodCongr (Equiv.refl ℤ)))
  refine finsum_congr fun ⟨a, b⟩ => ?_
  rw [← HahnSeries.coeff_sub, ← Q_coeff]
  congr 1
  simp only [tt, Equiv.prodCongr_apply, Prod.map_apply, Equiv.refl_apply, Equiv.coe_addRight,
    add_zero]
  rw [Fs_rec1 (b + -1) a, show -((a + 1) * b) = -(a * b) + -b by ring, Q_add,
    show b + -1 + 1 = b by ring, show -(b + -1) = -b + 1 by ring, Q_add,
    show a + 1 + (s - 1) = a + s by ring]
  ring

/-- **The recursion.** `L_{i+1} + L_{i-1} = (2 - q^i) L_i` for `L_i = SS (-i) 0`. -/
theorem SS_rec (i j : ℤ) :
    SS (-(i + 1)) 0 j + SS (-(i - 1)) 0 j = 2 * SS (-i) 0 j - SS (-i) 0 (j - i) := by
  have a := SS_rec_s (-i) j
  have b := SS_rec_s (-(i + 1)) j
  have c := SS_rec_u (-i) (j - i)
  rw [show -i + 1 = -(i - 1) by ring, ← sub_eq_add_neg] at a
  rw [show -(i + 1) + 1 = -i by ring, show j + -(i + 1) = j - i - 1 by ring] at b
  rw [show -i - 1 = -(i + 1) by ring] at c
  linarith

end QOU.QBeta.FourOneLatticeSum
