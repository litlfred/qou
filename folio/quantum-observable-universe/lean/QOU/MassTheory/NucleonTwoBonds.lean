import QOU.MassTheory.NucleonTransportedBond

/-!
# Two bonds into the same nucleon: one more trace, and only one

Bean `qou-rf43`. `NucleonTransportedBond` treats one bond into each nucleon. Here two bonds enter the last
nucleon, a transported one and a neighbour one: `a · c V ^ j c' · V ^ k · B`, with `c c' = 1`.

On any Markov trace on a tower with the quadratic and braid relations, over a commutative ring, write
`x = g_n` for the bridge generator and `δ = tr(a c x c' x) − tr(a x²)` (`defect`). Then (`tr_two_bonds`)

`tr(a · c V ^ j c' · V ^ k · B) = tr(a) · bond (j + k) + γ j k · δ`,

where `γ` is a polynomial in `h`, `z` and the two numbers of the block `B` (`two`). So

* the first term is the value when both bonds come from the same place (`c = 1`, where `δ = 0`: `defect_one`);
* everything that depends on where the first bond starts, over or under, is in the single number `δ`;
* `γ 0 k = 0` (`two_zero_left`), and `two_three_three` gives `γ 3 3`, which has the factor `h⁴`.

The sign of `δ` for the production words is not computed here, so no sign of the two-bond trace is claimed. No
measured value enters.
-/

set_option autoImplicit false

namespace QOU.MassTheory.NucleonTwoBonds

open QOU.MathlibExt.OcneanuTrace QOU.MassTheory.NucleonVertexBond QOU.MassTheory.NucleonTransportedBond
open QOU.Machinery.H3 QOU.Mass.NucleonWordTraceClosedForm

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] (h : R)

/-- Coordinates of `y · emb v`. -/
def lmul₁ (v : Fin 6 → R) : Fin 6 → R := ![v 2, v 3, v 0 + h * v 2, v 1 + h * v 3, v 5, v 4 + h * v 5]

theorem mul_emb {x y : A} (hx : x * x = h • x + 1) (hy : y * y = h • y + 1) (hb : y * x * y = x * y * x)
    (v : Fin 6 → R) : y * emb x y v = emb x y (lmul₁ h v) := by
  have e1 : y * (y * x) = h • (y * x) + x := by rw [← mul_assoc, hy, add_mul, smul_mul_assoc, one_mul]
  have e2 : y * (x * y * x) = h • (x * y * x) + x * y := by
    rw [← mul_assoc, ← mul_assoc, hb, mul_assoc (x * y), hx, mul_add, mul_smul_comm, mul_one]
  have e3 : y * (x * y) = x * y * x := by rw [← mul_assoc, hb]
  simp only [emb, lmul₁, at0, at1, at2, at3, at4, at5, mul_add, mul_smul_comm, mul_one, hy, e1, e2, e3,
    smul_add, add_smul, smul_smul]
  module

/-- The weight of a right factor against `x`. -/
def rho (z : R) (v : Fin 6 → R) : R := v 1 + z * (v 3 + v 4) + h * z * v 5

/-- The weight of a left and a right factor. -/
def beta (z : R) (m v : Fin 6 → R) : R :=
  m 1 * rho h z v + m 3 * rho h z (mulσ₁ h v) + m 4 * rho h z (lmul₁ h v)
    + m 5 * rho h z (mulσ₁ h (lmul₁ h v))

variable (T : MarkovTrace R A) {n : ℕ}

/-- What the place where the bond starts contributes: `tr(P x u x) − tr(P u x²)`. -/
def defect (n : ℕ) (P u : A) : R := T.tr (P * T.g n * u * T.g n) - T.tr (P * u * (T.g n * T.g n))

theorem defect_one (P : A) : defect T n P 1 = 0 := by simp [defect, mul_assoc]

variable (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
  (hbr : ∀ m, T.g (m + 1) * T.g m * T.g (m + 1) = T.g m * T.g (m + 1) * T.g m)
  {P u : A} (hP : P ∈ T.H n) (hu : u ∈ T.H n)
  (cP : Commute P (T.g (n + 1))) (cu : Commute u (T.g (n + 1)))

include hP hu in
theorem tr_x_one : T.tr (P * T.g n * u) = T.tr (P * u * T.g n) := by
  rw [T.tr_mul_comm, ← mul_assoc, T.markov n _ (Subalgebra.mul_mem _ hu hP),
    T.markov n _ (Subalgebra.mul_mem _ hP hu), T.tr_mul_comm]

omit [Algebra R A] in
/-- `T.tr` with the top generator in the middle. -/
theorem tr_mid [Algebra R A] (T : MarkovTrace R A) {X Z : A} (hX : X ∈ T.H (n + 1))
    (hZ : Z ∈ T.H (n + 1)) : T.tr (X * T.g (n + 1) * Z) = T.z * T.tr (X * Z) := by
  rw [T.tr_mul_comm, ← mul_assoc, T.markov (n + 1) _ (Subalgebra.mul_mem _ hZ hX), T.tr_mul_comm]

include hq hbr hP hu cP cu in
/-- The left factor `x`. -/
theorem tr_x (v : Fin 6 → R) :
    T.tr (P * T.g n * u * emb (T.g n) (T.g (n + 1)) v)
      = T.tr (P * u * (T.g n * emb (T.g n) (T.g (n + 1)) v)) + rho h T.z v * defect T n P u := by
  have hx : T.g n ∈ T.H (n + 1) := T.g_mem n
  have hP' := T.H_mono (Nat.le_succ n) hP
  have hu' := T.H_mono (Nat.le_succ n) hu
  have M : ∀ {a b : A}, a ∈ T.H (n + 1) → b ∈ T.H (n + 1) → a * b ∈ T.H (n + 1) :=
    fun ha hb => Subalgebra.mul_mem _ ha hb
  have mk := T.markov (n + 1)
  have e0 := tr_x_one T hP hu
  have e2 : T.tr (P * T.g n * u * T.g (n + 1)) = T.tr (P * u * (T.g n * T.g (n + 1))) := by
    rw [mk _ (M (M hP' hx) hu'), ← mul_assoc, mk _ (M (M hP' hu') hx), e0]
  have a4 : T.tr (P * T.g n * u * (T.g n * T.g (n + 1))) = T.z * T.tr (P * T.g n * u * T.g n) := by
    rw [← mul_assoc, mk _ (M (M (M hP' hx) hu') hx)]
  have b4 : T.tr (P * u * (T.g n * (T.g n * T.g (n + 1)))) = T.z * T.tr (P * u * (T.g n * T.g n)) := by
    rw [← mul_assoc (T.g n), ← mul_assoc, mk _ (M (M hP' hu') (M hx hx))]
  have a3 : T.tr (P * T.g n * u * (T.g (n + 1) * T.g n)) = T.z * T.tr (P * T.g n * u * T.g n) := by
    rw [← mul_assoc, tr_mid T (M (M hP' hx) hu') hx]
  have b3 : T.tr (P * u * (T.g n * (T.g (n + 1) * T.g n))) = T.z * T.tr (P * u * (T.g n * T.g n)) := by
    rw [← mul_assoc, ← mul_assoc, tr_mid T (M (M hP' hu') hx) hx, mul_assoc (P * u)]
  have sq : ∀ X : A, T.tr (X * (T.g n * T.g n)) = h * T.tr (X * T.g n) + T.tr X := fun X => by
    rw [hq, mul_add, mul_smul_comm, mul_one, map_add, map_smul, smul_eq_mul]
  have a5 : T.tr (P * T.g n * u * (T.g n * T.g (n + 1) * T.g n))
      = T.z * (h * T.tr (P * T.g n * u * T.g n) + T.tr (P * u * T.g n)) := by
    have s1 : T.g (n + 1) * (P * T.g n * u * T.g (n + 1) * T.g n)
        = P * T.g n * T.g (n + 1) * (T.g n * u * T.g n) := by
      calc _ = T.g (n + 1) * P * T.g n * (u * T.g (n + 1)) * T.g n := by simp only [mul_assoc]
        _ = P * (T.g (n + 1) * T.g n * T.g (n + 1)) * (u * T.g n) := by
          rw [cu.eq, ← cP.eq]; simp only [mul_assoc]
        _ = _ := by rw [hbr n]; simp only [mul_assoc]
    have s2 : T.tr (P * T.g n * (T.g n * u * T.g n)) = T.tr (u * T.g n * P * (T.g n * T.g n)) := by
      rw [show P * T.g n * (T.g n * u * T.g n) = P * (T.g n * T.g n) * (u * T.g n) by
        simp only [mul_assoc], T.tr_mul_comm]
      simp only [mul_assoc]
    have s3 : T.tr (u * T.g n * P * T.g n) = T.tr (P * T.g n * u * T.g n) := by
      rw [mul_assoc (u * T.g n), T.tr_mul_comm]; simp only [mul_assoc]
    have s4 : T.tr (u * T.g n * P) = T.tr (P * u * T.g n) := by
      rw [T.tr_mul_comm]; simp only [mul_assoc]
    rw [← hbr n, ← mul_assoc, ← mul_assoc, T.tr_mul_comm, s1, tr_mid T (M hP' hx) (M (M hx hu') hx), s2, sq,
      s3, s4]
  have b5 : T.tr (P * u * (T.g n * (T.g n * T.g (n + 1) * T.g n)))
      = T.z * (h * T.tr (P * u * (T.g n * T.g n)) + T.tr (P * u * T.g n)) := by
    rw [show P * u * (T.g n * (T.g n * T.g (n + 1) * T.g n))
        = P * u * (T.g n * T.g n) * T.g (n + 1) * T.g n by simp only [mul_assoc],
      tr_mid T (M (M hP' hu') (M hx hx)) hx,
      show P * u * (T.g n * T.g n) * T.g n = P * u * T.g n * (T.g n * T.g n) by simp only [mul_assoc], sq,
      mul_assoc (P * u)]
  simp only [emb, mul_add, mul_smul_comm, mul_one, map_add, map_smul, smul_eq_mul, e0, e2, a3, a4, a5,
    b3, b4, b5, rho, defect]
  ring

include hq hbr hP hu cP cu in
/-- **Any two factors of the bridge algebra around `u`.** -/
theorem tr_around (m v : Fin 6 → R) :
    T.tr (P * emb (T.g n) (T.g (n + 1)) m * u * emb (T.g n) (T.g (n + 1)) v)
      = T.tr (P * u * (emb (T.g n) (T.g (n + 1)) m * emb (T.g n) (T.g (n + 1)) v))
        + beta h T.z m v * defect T n P u := by
  have X := tr_x h T hq hbr hP hu cP cu
  have hl := mul_emb h (hq n) (hq (n + 1)) (hbr n)
  have hr := emb_mul_y h (x := T.g n) (hq (n + 1)) (hbr n)
  set x := T.g n
  set y := T.g (n + 1)
  -- `y` moves through `u` to the right and through `P` around the trace
  have R1 : ∀ B C : A, T.tr (P * (B * y) * u * C) = T.tr (P * B * u * (y * C)) := fun B C => by
    rw [show P * (B * y) * u * C = P * B * (y * u) * C by simp only [mul_assoc], ← cu.eq]
    simp only [mul_assoc]
  have R2 : ∀ B C : A, T.tr (P * (y * B) * u * C) = T.tr (P * B * u * (C * y)) := fun B C => by
    rw [show P * (y * B) * u * C = (P * y) * (B * u * C) by simp only [mul_assoc], cP.eq, mul_assoc,
      T.tr_mul_comm]
    simp only [mul_assoc]
  have R3 : ∀ C : A, T.tr (P * u * (y * C)) = T.tr (P * u * (C * y)) := fun C => by
    have := R2 1 C
    rw [mul_one, mul_one, mul_assoc P y u, ← cu.eq] at this
    simpa only [mul_assoc] using this
  have t2 : T.tr (P * y * u * emb x y v) = T.tr (P * u * (y * emb x y v)) := by
    rw [mul_assoc P, ← cu.eq]; simp only [mul_assoc]
  have t3 : T.tr (P * (y * x) * u * emb x y v)
      = T.tr (P * u * (y * x * emb x y v)) + rho h T.z (mulσ₁ h v) * defect T n P u := by
    rw [R2, hr, X, ← hr, mul_assoc y x, R3, mul_assoc x]
  have t4 : T.tr (P * (x * y) * u * emb x y v)
      = T.tr (P * u * (x * y * emb x y v)) + rho h T.z (lmul₁ h v) * defect T n P u := by
    rw [R1, hl, X, ← hl, mul_assoc x]
  have t5 : T.tr (P * (x * y * x) * u * emb x y v)
      = T.tr (P * u * (x * y * x * emb x y v)) + rho h T.z (mulσ₁ h (lmul₁ h v)) * defect T n P u := by
    rw [show x * y * x = y * (x * y) by rw [← hbr n]; simp only [mul_assoc]; rfl, R2, R1, ← mul_assoc y, hl, hr, X,
      ← hr, ← hl]
    have r := R3 (x * y * emb x y v)
    simp only [mul_assoc] at r ⊢
    rw [r]
  have em : ∀ C : A, emb x y m * C = m 0 • C + m 1 • (x * C) + m 2 • (y * C) + m 3 • (y * x * C)
      + m 4 • (x * y * C) + m 5 • (x * y * x * C) := fun C => by
    simp only [emb, add_mul, smul_mul_assoc, one_mul]
  have el : P * emb x y m * u = m 0 • (P * u) + m 1 • (P * x * u) + m 2 • (P * y * u)
      + m 3 • (P * (y * x) * u) + m 4 • (P * (x * y) * u) + m 5 • (P * (x * y * x) * u) := by
    simp only [emb, mul_add, mul_smul_comm, add_mul, smul_mul_assoc, mul_one]
  rw [em, el]
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, map_add, map_smul, smul_eq_mul, X, t2, t3,
    t4, t5, beta]
  ring

/-- The coefficient of the defect for `V ^ j` and `V ^ k`. -/
def two (z : R) (c : Fin 6 → R) (j k : ℕ) : R :=
  red₀ z c * beta h z (vert h j) (vert h k) + red₁ h z c * beta h z (vert h j) (mulσ₁ h (vert h k))

theorem two_zero_left (z : R) (c : Fin 6 → R) (k : ℕ) : two h z c 0 k = 0 := by
  simp only [two, beta, vert_zero, at1, at3, at4, at5]; ring

theorem two_three_three (z : R) (c : Fin 6 → R) :
    two h z c 3 3 = -(h ^ 4 * (red₀ z c * (2 + h ^ 2 + 2 * h ^ 3 * (z - h) + h ^ 5 * (z - h))
      + red₁ h z c * (h * (1 + h ^ 2) + (h - z) * (h ^ 2 + h ^ 4)))) := by
  simp only [two, beta, rho, vert_three, mulσ₁, lmul₁, at0, at1, at2, at3, at4, at5]
  ring

include hq hbr in
/-- **Two bonds into one nucleon.** -/
theorem tr_two_bonds {a c c' : A} (ha : a ∈ T.H n) (hc : c ∈ T.H n) (hc' : c' ∈ T.H n) (hcc : c * c' = 1)
    (h0 : Commute a (T.g (n + 1))) (h1 : Commute c (T.g (n + 1))) (h2 : Commute c' (T.g (n + 1)))
    (v : Fin 6 → R) (j k : ℕ) :
    T.tr (a * (c * (T.g n * T.ginv (n + 1)) ^ j * c') * (T.g n * T.ginv (n + 1)) ^ k
        * emb (T.g (n + 1)) (T.g (n + 2)) v)
      = T.tr a * bond h T.z v (j + k) + two h T.z v j k * defect T n (a * c) c' := by
  have up : ∀ {x : A}, x ∈ T.H n → x ∈ T.H (n + 2) := fun hx => T.H_mono (by omega) hx
  have hV : ∀ i, (T.g n * T.ginv (n + 1)) ^ i ∈ T.H (n + 2) := fun i => Subalgebra.pow_mem _
    (Subalgebra.mul_mem _ (T.H_mono (by omega) (T.g_mem n)) (T.ginv_mem (n + 1))) i
  have hP : a * c ∈ T.H n := Subalgebra.mul_mem _ ha hc
  have W := tr_around h T hq hbr hP hc' (h0.mul_left h1) h2
  have ac : a * c * c' = a := by rw [mul_assoc, hcc, mul_one]
  rw [ac] at W
  have B := tr_right_reduce h T hq (Subalgebra.mul_mem _ (up ha) (hV (j + k))) v
  rw [tr_bond h T hq hbr ha v (j + k)] at B
  rw [tr_right_reduce h T hq (Subalgebra.mul_mem _ (Subalgebra.mul_mem _ (up ha) (Subalgebra.mul_mem _
    (Subalgebra.mul_mem _ (up hc) (hV j)) (up hc'))) (hV k)) v]
  have E0 : a * (c * (T.g n * T.ginv (n + 1)) ^ j * c') * (T.g n * T.ginv (n + 1)) ^ k
      = a * c * emb (T.g n) (T.g (n + 1)) (vert h j) * c' * emb (T.g n) (T.g (n + 1)) (vert h k) := by
    rw [← vert_eq h T hq (hbr n), ← vert_eq h T hq (hbr n)]; simp only [mul_assoc]
  rw [B, E0, W, mul_assoc _ _ (T.g (n + 1)), emb_mul_y h (hq (n + 1)) (hbr n), W, two,
    ← emb_mul_y h (hq (n + 1)) (hbr n), ← mul_assoc (emb _ _ _), ← vert_eq h T hq (hbr n),
    ← vert_eq h T hq (hbr n), ← pow_add, ← mul_assoc a]
  ring

end QOU.MassTheory.NucleonTwoBonds
