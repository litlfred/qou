import QOU.MassTheory.NucleonTwoBonds

/-!
# Three nucleons with all three pairs bonded: the exact trace

Bean `qou-rf43`. `NucleonTwoBonds` reduces two bonds into one nucleon to one number, the defect
`δ = tr(a c x c⁻¹ x) − tr(a x²)`. Here `δ` is computed when the first bond comes from the first of three nucleons and is
carried over the second one by `c = g_n g_{n+1} g_{n+2}`, and the first two nucleons are joined by `V ^ i`.

On any Markov trace on a tower with the quadratic, braid and far commutation relations, over a commutative ring:

* `tr_conj`: the bridge generator around the last letter of `c` leaves `(z − h)` times the long crossing
  `x y w y⁻¹ x⁻¹` and `zh` times nothing;
* `tr_long`: the long crossing behind `emb v` and a block `s` is a polynomial `long` in `h`, `z` and the coordinates;
* `defect_over`: `δ = tr(b₀) · defectOver`;
* `tr_all_pairs`: the trace with bonds `V ^ i`, `V ^ j`, `V ^ k` on the pairs (1,2), (1,3), (2,3);
* `defectOver_zero`: without a bond on (1,2), `δ = −D` times the free value, `D = 1 + hz − z²`.

No sign is claimed here (see `NucleonAllPairsSign`), and no measured value enters.
-/

set_option autoImplicit false

namespace QOU.MassTheory.NucleonAllPairs

open QOU.MathlibExt.OcneanuTrace QOU.MassTheory.NucleonVertexBond QOU.MassTheory.NucleonTwoBonds
open QOU.Machinery.H3 QOU.Mass.NucleonWordTraceClosedForm

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] (h : R)

/-- Coordinates of `x · emb v`. -/
def lmul₀ (v : Fin 6 → R) : Fin 6 → R := ![v 1, v 0 + h * v 1, v 4, v 5, v 2 + h * v 4, v 3 + h * v 5]

theorem x_mul_emb {x y : A} (hx : x * x = h • x + 1) (v : Fin 6 → R) :
    x * emb x y v = emb x y (lmul₀ h v) := by
  have e1 : x * (x * y) = h • (x * y) + y := by rw [← mul_assoc, hx, add_mul, smul_mul_assoc, one_mul]
  have e2 : x * (x * (y * x)) = h • (x * (y * x)) + y * x := by
    rw [← mul_assoc, hx, add_mul, smul_mul_assoc, one_mul]
  simp only [emb, lmul₀, at0, at1, at2, at3, at4, at5, mul_add, mul_smul_comm, mul_one, hx, e1, e2,
    smul_add, add_smul, smul_smul, mul_assoc]
  module

/-- What `w · emb v · w` becomes under a trace that is Markov for `w`. -/
def theta (z : R) (v : Fin 6 → R) : Fin 6 → R :=
  ![v 0 * (h * z + 1) + z * (v 2 + v 5), v 1 * (h * z + 1) + z * (v 3 + v 4 + h * v 5), z * (h * v 2),
    z * (h * v 3), z * (h * v 4), z * (h * v 5)]

variable (T : MarkovTrace R A) {n : ℕ}
  (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
  (hbr : ∀ m, T.g (m + 1) * T.g m * T.g (m + 1) = T.g m * T.g (m + 1) * T.g m)
  (hx : Commute (T.g n) (T.g (n + 2)))

include hq hbr hx in
/-- **Two letters `w` around the bridge algebra.** -/
theorem tr_theta {X Z : A} (hX : X ∈ T.H (n + 2)) (hZ : Z ∈ T.H (n + 2)) (v : Fin 6 → R) :
    T.tr (X * (T.g (n + 2) * emb (T.g n) (T.g (n + 1)) v * T.g (n + 2)) * Z)
      = T.tr (X * emb (T.g n) (T.g (n + 1)) (theta h T.z v) * Z) := by
  have mx : T.g n ∈ T.H (n + 2) := T.H_mono (by omega) (T.g_mem n)
  have my : T.g (n + 1) ∈ T.H (n + 2) := T.g_mem (n + 1)
  have M : ∀ {a b : A}, a ∈ T.H (n + 2) → b ∈ T.H (n + 2) → a * b ∈ T.H (n + 2) :=
    fun ha hb => Subalgebra.mul_mem _ ha hb
  have mid := @tr_mid R _ A _ (n + 1) _ T
  have qx := hq n
  have qy := hq (n + 1)
  have qw := hq (n + 2)
  have b := hbr (n + 1)
  have bx := hbr n
  simp only [show n + 1 + 1 = n + 2 from rfl] at b mid
  set x := T.g n
  set y := T.g (n + 1)
  set w := T.g (n + 2)
  have one : ∀ B C : A, B ∈ T.H (n + 2) → C ∈ T.H (n + 2) →
      T.tr (X * (B * (w * w) * C) * Z) = (h * T.z + 1) * T.tr (X * (B * C) * Z) := fun B C hB hC => by
    have := mid (M hX hB) (M hC hZ)
    simp only [mul_assoc] at this
    rw [qw]
    simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, map_add, map_smul, smul_eq_mul,
      mul_assoc, this]
    ring
  have two : ∀ B C : A, B ∈ T.H (n + 2) → C ∈ T.H (n + 2) →
      T.tr (X * (B * (w * y * w) * C) * Z) = T.z * T.tr (X * (B * (y * y) * C) * Z) := fun B C hB hC => by
    have := mid (M (M hX hB) my) (M my (M hC hZ))
    simp only [mul_assoc] at this
    rw [b]
    simp only [mul_assoc, this]
  have u1 := one 1 1 (Subalgebra.one_mem _) (Subalgebra.one_mem _)
  have ux := one x 1 mx (Subalgebra.one_mem _)
  have uy := two 1 1 (Subalgebra.one_mem _) (Subalgebra.one_mem _)
  have uyx := two 1 x (Subalgebra.one_mem _) mx
  have uxy := two x 1 mx (Subalgebra.one_mem _)
  have uxyx := two x x mx mx
  simp only [mul_one, one_mul] at u1 ux uy uyx uxy
  have E : w * emb x y v * w = v 0 • (w * w) + v 1 • (x * (w * w)) + v 2 • (w * y * w)
      + v 3 • (w * y * w * x) + v 4 • (x * (w * y * w)) + v 5 • (x * (w * y * w) * x) := by
    have c1 : w * x = x * w := hx.eq.symm
    have c2 : ∀ C : A, w * (x * C) = x * (w * C) := fun C => by rw [← mul_assoc, c1, mul_assoc]
    simp only [emb, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, mul_assoc, c1, c2]
  have sxyyx : x * (y * y) * x = h • (x * y * x) + (h • x + 1) := by
    rw [qy, mul_add, mul_smul_comm, add_mul, smul_mul_assoc, mul_one, qx]
  rw [E]
  simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, map_add, map_smul, smul_eq_mul, u1, ux, uy,
    uyx, uxy, uxyx, sxyyx]
  simp only [qy, emb, theta, at0, at1, at2, at3, at4, at5, mul_add, add_mul, mul_smul_comm, smul_mul_assoc,
    map_add, map_smul, smul_eq_mul, mul_one, one_mul]
  ring

/-- The bridge algebra reads a block `s` behind `w · emb v` as this element. -/
def phi (z : R) (v s : Fin 6 → R) : Fin 6 → R :=
  z • (s 0 • v + s 1 • mulσ₁ h v)
    + (s 2 • theta h z v + s 3 • mulσ₁ h (theta h z v))
    + (s 4 • theta h z (mulσ₁ h v) + s 5 • mulσ₁ h (theta h z (mulσ₁ h v)))

include hq hbr hx in
theorem tr_phi {X Z : A} (hX : X ∈ T.H (n + 2)) (hZ : Z ∈ T.H (n + 2)) (v s : Fin 6 → R) :
    T.tr (X * (T.g (n + 2) * emb (T.g n) (T.g (n + 1)) v * emb (T.g (n + 1)) (T.g (n + 2)) s) * Z)
      = T.tr (X * emb (T.g n) (T.g (n + 1)) (phi h T.z v s) * Z) := by
  have mx : T.g n ∈ T.H (n + 2) := T.H_mono (by omega) (T.g_mem n)
  have my : T.g (n + 1) ∈ T.H (n + 2) := T.g_mem (n + 1)
  have M : ∀ {a b : A}, a ∈ T.H (n + 2) → b ∈ T.H (n + 2) → a * b ∈ T.H (n + 2) :=
    fun ha hb => Subalgebra.mul_mem _ ha hb
  have mid := @tr_mid R _ A _ (n + 1) _ T
  have th := fun {Z : A} (hZ : Z ∈ T.H (n + 2)) (v : Fin 6 → R) => tr_theta h T hq hbr hx hX hZ v
  have hr := emb_mul_y h (x := T.g n) (hq (n + 1)) (hbr n)
  have em : ∀ v, emb (T.g n) (T.g (n + 1)) v ∈ T.H (n + 2) :=
    fun v => NucleonTransportedBond.emb_mem T mx my v
  simp only [show n + 1 + 1 = n + 2 from rfl] at mid
  set x := T.g n
  set y := T.g (n + 1)
  set w := T.g (n + 2)
  have a0 : T.tr (X * (w * emb x y v) * Z) = T.z * T.tr (X * emb x y v * Z) := by
    have := mid hX (M (em v) hZ); simpa only [mul_assoc] using this
  have a1 : T.tr (X * (w * emb x y v * y) * Z) = T.z * T.tr (X * emb x y (mulσ₁ h v) * Z) := by
    have := mid hX (M (em (mulσ₁ h v)) hZ); rw [← hr] at this ⊢; simpa only [mul_assoc] using this
  have a2 := th hZ v
  have a3 : T.tr (X * (w * emb x y v * (w * y)) * Z)
      = T.tr (X * emb x y (mulσ₁ h (theta h T.z v)) * Z) := by
    have := th (M my hZ) v; rw [← hr]; simpa only [mul_assoc] using this
  have a4 : T.tr (X * (w * emb x y v * (y * w)) * Z)
      = T.tr (X * emb x y (theta h T.z (mulσ₁ h v)) * Z) := by
    have := th hZ (mulσ₁ h v); rw [← hr v] at this; simpa only [mul_assoc] using this
  have a5 : T.tr (X * (w * emb x y v * (y * w * y)) * Z)
      = T.tr (X * emb x y (mulσ₁ h (theta h T.z (mulσ₁ h v))) * Z) := by
    have := th (M my hZ) (mulσ₁ h v); rw [← hr v] at this; rw [← hr (theta _ _ _)]
    simpa only [mul_assoc] using this
  have L : w * emb x y v * emb y w s = s 0 • (w * emb x y v) + s 1 • (w * emb x y v * y)
      + s 2 • (w * emb x y v * w) + s 3 • (w * emb x y v * (w * y)) + s 4 • (w * emb x y v * (y * w))
      + s 5 • (w * emb x y v * (y * w * y)) := by
    generalize w * emb x y v = E
    simp only [emb, mul_add, mul_smul_comm, mul_one]
  rw [L, phi]
  simp only [emb_add, emb_smul, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, map_add, map_smul,
    smul_eq_mul, a0, a1, a2, a3, a4, a5]
  ring

/-- Coordinates of `emb s · x⁻¹` and `emb s · y⁻¹`. -/
def inv₀ (s : Fin 6 → R) : Fin 6 → R := mulσ₀ h s - h • s

/-- See `inv₀`. -/
def inv₁ (s : Fin 6 → R) : Fin 6 → R := mulσ₁ h s - h • s

/-- The trace, over the first block, of the long crossing `x y w y⁻¹ x⁻¹` behind `emb v` and the block `s`. -/
def long (z : R) (v s : Fin 6 → R) : R :=
  trM z h (lmul₁ h (mulσ₀ h (phi h z v (inv₀ h (inv₁ h s)))))

include hbr hx in
/-- The long crossing, read from the other side. -/
theorem long_eq : T.g n * T.g (n + 1) * T.g (n + 2) * T.ginv (n + 1) * T.ginv n
    = T.ginv (n + 2) * T.ginv (n + 1) * T.g n * T.g (n + 1) * T.g (n + 2) := by
  have key : T.g (n + 1) * T.g (n + 2) * (T.g n * T.g (n + 1) * T.g (n + 2))
      = T.g n * T.g (n + 1) * T.g (n + 2) * (T.g n * T.g (n + 1)) := by
    calc _ = T.g (n + 1) * (T.g (n + 2) * T.g n) * T.g (n + 1) * T.g (n + 2) := by
          simp only [mul_assoc]
      _ = (T.g (n + 1) * T.g n) * (T.g (n + 2) * T.g (n + 1) * T.g (n + 2)) := by
          rw [← hx.eq]; simp only [mul_assoc]
      _ = (T.g (n + 1) * T.g n * T.g (n + 1)) * T.g (n + 2) * T.g (n + 1) := by
          rw [hbr (n + 1)]; simp only [mul_assoc]
      _ = T.g n * T.g (n + 1) * (T.g n * T.g (n + 2)) * T.g (n + 1) := by
          rw [hbr n]; simp only [mul_assoc]
      _ = _ := by rw [hx.eq]; simp only [mul_assoc]
  have l : T.ginv (n + 2) * T.ginv (n + 1) * (T.g (n + 1) * T.g (n + 2)) = 1 := by
    rw [mul_assoc, ← mul_assoc (T.ginv (n + 1)), T.ginv_mul, one_mul, T.ginv_mul]
  have r : T.g n * T.g (n + 1) * (T.ginv (n + 1) * T.ginv n) = 1 := by
    rw [mul_assoc, ← mul_assoc (T.g (n + 1)), T.mul_ginv, one_mul, T.mul_ginv]
  calc T.g n * T.g (n + 1) * T.g (n + 2) * T.ginv (n + 1) * T.ginv n
      = T.ginv (n + 2) * T.ginv (n + 1) * (T.g (n + 1) * T.g (n + 2)) * (T.g n * T.g (n + 1) * T.g (n + 2))
          * (T.ginv (n + 1) * T.ginv n) := by rw [l, one_mul]; simp only [mul_assoc]
    _ = T.ginv (n + 2) * T.ginv (n + 1) * (T.g (n + 1) * T.g (n + 2) * (T.g n * T.g (n + 1) * T.g (n + 2)))
          * (T.ginv (n + 1) * T.ginv n) := by simp only [mul_assoc]
    _ = T.ginv (n + 2) * T.ginv (n + 1) * (T.g n * T.g (n + 1) * T.g (n + 2))
          * (T.g n * T.g (n + 1) * (T.ginv (n + 1) * T.ginv n)) := by rw [key]; simp only [mul_assoc]
    _ = _ := by rw [r, mul_one]; simp only [mul_assoc]

include hq hbr hx in
theorem tr_long {b₀ : A} (h0 : b₀ ∈ T.H n) (cy : Commute b₀ (T.g (n + 1))) (cw : Commute b₀ (T.g (n + 2)))
    (v s : Fin 6 → R) :
    T.tr (b₀ * emb (T.g n) (T.g (n + 1)) v * emb (T.g (n + 1)) (T.g (n + 2)) s
        * (T.g n * T.g (n + 1) * T.g (n + 2) * T.ginv (n + 1) * T.ginv n))
      = T.tr b₀ * long h T.z v s := by
  have up := T.H_mono (show n ≤ n + 2 by omega) h0
  have mx : T.g n ∈ T.H (n + 2) := T.H_mono (by omega) (T.g_mem n)
  have my : T.g (n + 1) ∈ T.H (n + 2) := T.g_mem (n + 1)
  have ph := tr_phi h T hq hbr hx (Subalgebra.mul_mem _ up my) mx v (inv₀ h (inv₁ h s))
  have hi : emb (T.g (n + 1)) (T.g (n + 2)) (inv₀ h (inv₁ h s))
      = emb (T.g (n + 1)) (T.g (n + 2)) s * T.ginv (n + 2) * T.ginv (n + 1) := by
    rw [T.gen_inv_eq_of_quadratic (n + 1) h (hq _), T.gen_inv_eq_of_quadratic (n + 2) h (hq _), inv₀, inv₁]
    simp only [sub_eq_add_neg, ← neg_smul, emb_add, emb_smul, mul_add, mul_smul_comm, mul_one,
      add_mul, smul_mul_assoc,
      ← emb_mul_y h (hq (n + 2)) (hbr (n + 1)), ← emb_mul_x h (hq (n + 1))]
  rw [long_eq T hbr hx, long, ← tr_left h T hq h0, ← mul_emb h (hq n) (hq (n + 1)) (hbr n),
    ← emb_mul_x h (hq n), ← mul_assoc b₀, ← mul_assoc (b₀ * _), ← ph, hi]
  rw [show b₀ * emb (T.g n) (T.g (n + 1)) v * emb (T.g (n + 1)) (T.g (n + 2)) s
      * (T.ginv (n + 2) * T.ginv (n + 1) * T.g n * T.g (n + 1) * T.g (n + 2))
      = b₀ * emb (T.g n) (T.g (n + 1)) v * emb (T.g (n + 1)) (T.g (n + 2)) s
      * T.ginv (n + 2) * T.ginv (n + 1) * T.g n * (T.g (n + 1) * T.g (n + 2)) by simp only [mul_assoc],
    T.tr_mul_comm]
  congr 1
  have : T.g (n + 1) * T.g (n + 2) * b₀ = b₀ * (T.g (n + 1) * T.g (n + 2)) := by
    rw [mul_assoc, ← cw.eq, ← mul_assoc, ← cy.eq, mul_assoc]
  simp only [← mul_assoc] at this ⊢
  rw [this]

include hq hbr in
/-- The bridge generator around the last letter of the carrying word. -/
theorem tr_conj {X Z : A} (hX : X ∈ T.H (n + 1)) (hZ : Z ∈ T.H (n + 1)) :
    T.tr (X * (T.g n * T.g (n + 1) * T.ginv n * T.g (n + 1)) * Z)
      = (T.z - h) * T.tr (X * T.g n * Z) + T.z * h * T.tr (X * Z) := by
  have mw : T.g n ∈ T.H (n + 1) := T.g_mem n
  have M : ∀ {a b : A}, a ∈ T.H (n + 1) → b ∈ T.H (n + 1) → a * b ∈ T.H (n + 1) :=
    fun ha hb => Subalgebra.mul_mem _ ha hb
  have m1 := tr_mid T (M hX (M mw mw)) (M mw hZ)
  have m2 := tr_mid T (M hX mw) hZ
  have e : T.g n * T.g (n + 1) * T.ginv n * T.g (n + 1)
      = T.g n * T.g n * T.g (n + 1) * T.g n - h • (h • (T.g n * T.g (n + 1)) + T.g n) := by
    rw [T.gen_inv_eq_of_quadratic n h (hq n)]
    calc _ = T.g n * (T.g (n + 1) * T.g n * T.g (n + 1)) - h • (T.g n * (T.g (n + 1) * T.g (n + 1))) := by
          simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, mul_assoc]
      _ = _ := by
          rw [hbr n, hq (n + 1)]; simp only [mul_add, mul_smul_comm, mul_one, mul_assoc]
  have c : T.g n * T.g n * T.g n = (h ^ 2 + 1) • T.g n + h • (1 : A) := by
    rw [hq, add_mul, smul_mul_assoc, hq, one_mul]; module
  have m3 : T.tr (X * (T.g n * T.g n) * (T.g n * Z)) = (h ^ 2 + 1) * T.tr (X * T.g n * Z) + h * T.tr (X * Z) := by
    rw [show X * (T.g n * T.g n) * (T.g n * Z) = X * (T.g n * T.g n * T.g n) * Z by simp only [mul_assoc], c]
    simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, map_add, map_smul, smul_eq_mul]
  rw [m3] at m1
  rw [e]
  simp only [mul_sub, sub_mul, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, map_sub, map_add, map_smul,
    smul_eq_mul]
  rw [show X * (T.g n * T.g n * T.g (n + 1) * T.g n) * Z
      = X * (T.g n * T.g n) * T.g (n + 1) * (T.g n * Z) by simp only [mul_assoc], m1,
    ← mul_assoc X (T.g n) (T.g (n + 1)), m2]
  ring

/-- The defect of the bond from the first to the third nucleon, over the second, divided by the trace of the
first block. The first two nucleons are joined by `V ^ i`; `s` holds the coordinates of the second. -/
def defectOver (z : R) (i : ℕ) (s : Fin 6 → R) : R := (z - h) * long h z (vert h i) s - bond h z s i

variable (hfar : ∀ i j, i + 2 ≤ j → T.g i * T.g j = T.g j * T.g i)

include hq hbr hfar in
theorem defect_over {b₀ : A} (h0 : b₀ ∈ T.H n) (cy : Commute b₀ (T.g (n + 1)))
    (cw : Commute b₀ (T.g (n + 2))) (i : ℕ) (s : Fin 6 → R) :
    defect T (n + 3) (b₀ * (T.g n * T.ginv (n + 1)) ^ i * emb (T.g (n + 1)) (T.g (n + 2)) s
        * (T.g n * T.g (n + 1) * T.g (n + 2))) (T.ginv (n + 2) * T.ginv (n + 1) * T.ginv n)
      = T.tr b₀ * defectOver h T.z i s := by
  have hx : Commute (T.g n) (T.g (n + 2)) := hfar _ _ le_rfl
  have L := tr_long h T hq hbr hx h0 cy cw (vert h i) s
  have B := tr_bond h T hq hbr h0 s i
  rw [← vert_eq h T hq (hbr n)] at L
  have mg : ∀ m ≤ n + 2, T.g m ∈ T.H (n + 3) := fun m hm => T.H_mono (by omega) (T.g_mem m)
  have mi : ∀ m ≤ n + 2, T.ginv m ∈ T.H (n + 3) := fun m hm => T.H_mono (by omega) (T.ginv_mem m)
  have M : ∀ {a b : A}, a ∈ T.H (n + 3) → b ∈ T.H (n + 3) → a * b ∈ T.H (n + 3) :=
    fun ha hb => Subalgebra.mul_mem _ ha hb
  have ha : b₀ * (T.g n * T.ginv (n + 1)) ^ i * emb (T.g (n + 1)) (T.g (n + 2)) s ∈ T.H (n + 3) :=
    M (M (T.H_mono (by omega) h0) (Subalgebra.pow_mem _ (M (mg n (by omega)) (mi _ (by omega))) i))
      (NucleonTransportedBond.emb_mem T (mg _ (by omega)) (mg _ le_rfl) s)
  set a := b₀ * (T.g n * T.ginv (n + 1)) ^ i * emb (T.g (n + 1)) (T.g (n + 2)) s
  have ci : ∀ m < n + 2, Commute (T.ginv m) (T.g (n + 3)) := fun m hm =>
    NucleonTransportedBond.far_commute T hfar (n := n + 2) le_rfl
      (Algebra.subset_adjoin ⟨m, hm, .inr rfl⟩)
  have cj : T.ginv (n + 1) * T.ginv n * T.g (n + 3) = T.g (n + 3) * (T.ginv (n + 1) * T.ginv n) :=
    ((ci (n + 1) (by omega)).mul_left (ci n (by omega))).eq
  have C := tr_conj h T (n := n + 2) hq hbr (M ha (M (mg n (by omega)) (mg (n + 1) (by omega))))
    (M (mi (n + 1) (by omega)) (mi n (by omega)))
  have K : T.g n * T.g (n + 1) * T.g (n + 2) * (T.ginv (n + 2) * T.ginv (n + 1) * T.ginv n) = 1 := by
    calc _ = T.g n * (T.g (n + 1) * (T.g (n + 2) * T.ginv (n + 2)) * T.ginv (n + 1)) * T.ginv n := by
          simp only [mul_assoc]
      _ = 1 := by rw [T.mul_ginv, mul_one, T.mul_ginv, mul_one, T.mul_ginv]
  have K' : T.g n * T.g (n + 1) * (T.ginv (n + 1) * T.ginv n) = 1 := by
    rw [mul_assoc, ← mul_assoc (T.g (n + 1)), T.mul_ginv, one_mul, T.mul_ginv]
  have S : T.tr (a * (T.g (n + 3) * T.g (n + 3))) = (h * T.z + 1) * T.tr a := by
    rw [hq, mul_add, mul_smul_comm, mul_one, map_add, map_smul, smul_eq_mul, T.markov (n + 3) a ha]; ring
  rw [defect, mul_assoc a _ (T.ginv (n + 2) * T.ginv (n + 1) * T.ginv n), K, mul_one, S]
  rw [show a * (T.g n * T.g (n + 1) * T.g (n + 2)) * T.g (n + 3)
        * (T.ginv (n + 2) * T.ginv (n + 1) * T.ginv n) * T.g (n + 3)
      = a * (T.g n * T.g (n + 1)) * (T.g (n + 2) * T.g (n + 3) * T.ginv (n + 2)
        * (T.ginv (n + 1) * T.ginv n * T.g (n + 3))) by simp only [mul_assoc], cj]
  rw [show a * (T.g n * T.g (n + 1)) * (T.g (n + 2) * T.g (n + 3) * T.ginv (n + 2)
        * (T.g (n + 3) * (T.ginv (n + 1) * T.ginv n)))
      = a * (T.g n * T.g (n + 1)) * (T.g (n + 2) * T.g (n + 3) * T.ginv (n + 2) * T.g (n + 3))
        * (T.ginv (n + 1) * T.ginv n) by simp only [mul_assoc]]
  rw [show n + 3 = n + 2 + 1 from rfl, C, mul_assoc a (T.g n * T.g (n + 1)) (T.ginv (n + 1) * _), K', mul_one,
    show a * (T.g n * T.g (n + 1)) * T.g (n + 2) * (T.ginv (n + 1) * T.ginv n)
      = a * (T.g n * T.g (n + 1) * T.g (n + 2) * T.ginv (n + 1) * T.ginv n) by simp only [mul_assoc], L, B,
    defectOver]
  ring

include hq hbr hfar in
/-- **Three nucleons with all three pairs bonded**, the bond from the first to the third carried over the second. -/
theorem tr_all_pairs {b₀ : A} (h0 : b₀ ∈ T.H n) (c1 : ∀ m, n + 1 ≤ m → Commute b₀ (T.g m))
    (s s' : Fin 6 → R) (i j k : ℕ) :
    T.tr (b₀ * (T.g n * T.ginv (n + 1)) ^ i * emb (T.g (n + 1)) (T.g (n + 2)) s
        * (T.g n * T.g (n + 1) * T.g (n + 2) * (T.g (n + 3) * T.ginv (n + 4)) ^ j
          * (T.ginv (n + 2) * T.ginv (n + 1) * T.ginv n))
        * (T.g (n + 3) * T.ginv (n + 4)) ^ k * emb (T.g (n + 4)) (T.g (n + 5)) s')
      = T.tr b₀ * (bond h T.z s i * bond h T.z s' (j + k) + two h T.z s' j k * defectOver h T.z i s) := by
  have F : ∀ m ≤ n + 2, Commute (T.g m) (T.g (n + 4)) ∧ Commute (T.ginv m) (T.g (n + 4)) := fun m hm =>
    ⟨NucleonTransportedBond.far_commute T hfar (n := n + 3) le_rfl
        (Algebra.subset_adjoin ⟨m, by omega, .inl rfl⟩),
      NucleonTransportedBond.far_commute T hfar (n := n + 3) le_rfl
        (Algebra.subset_adjoin ⟨m, by omega, .inr rfl⟩)⟩
  have mg : ∀ m ≤ n + 2, T.g m ∈ T.H (n + 3) := fun m hm => T.H_mono (by omega) (T.g_mem m)
  have mi : ∀ m ≤ n + 2, T.ginv m ∈ T.H (n + 3) := fun m hm => T.H_mono (by omega) (T.ginv_mem m)
  have M : ∀ {a b : A}, a ∈ T.H (n + 3) → b ∈ T.H (n + 3) → a * b ∈ T.H (n + 3) :=
    fun ha hb => Subalgebra.mul_mem _ ha hb
  have ha : b₀ * (T.g n * T.ginv (n + 1)) ^ i * emb (T.g (n + 1)) (T.g (n + 2)) s ∈ T.H (n + 3) :=
    M (M (T.H_mono (by omega) h0) (Subalgebra.pow_mem _ (M (mg n (by omega)) (mi _ (by omega))) i))
      (NucleonTransportedBond.emb_mem T (mg _ (by omega)) (mg _ le_rfl) s)
  have ca : Commute (b₀ * (T.g n * T.ginv (n + 1)) ^ i * emb (T.g (n + 1)) (T.g (n + 2)) s)
      (T.g (n + 4)) :=
    ((c1 _ (by omega)).mul_left (((F n (by omega)).1.mul_left (F (n + 1) (by omega)).2).pow_left i)).mul_left
      (NucleonTransportedBond.commute_emb (F (n + 1) (by omega)).1.symm (F (n + 2) le_rfl).1.symm s).symm
  have K : T.g n * T.g (n + 1) * T.g (n + 2) * (T.ginv (n + 2) * T.ginv (n + 1) * T.ginv n) = 1 := by
    calc _ = T.g n * (T.g (n + 1) * (T.g (n + 2) * T.ginv (n + 2)) * T.ginv (n + 1)) * T.ginv n := by
          simp only [mul_assoc]
      _ = 1 := by rw [T.mul_ginv, mul_one, T.mul_ginv, mul_one, T.mul_ginv]
  have W := tr_two_bonds h T hq hbr (n := n + 3) ha
    (M (M (mg n (by omega)) (mg (n + 1) (by omega))) (mg _ le_rfl))
    (M (M (mi (n + 2) le_rfl) (mi (n + 1) (by omega))) (mi n (by omega))) K ca
    (((F n (by omega)).1.mul_left (F (n + 1) (by omega)).1).mul_left (F (n + 2) le_rfl).1)
    (((F (n + 2) le_rfl).2.mul_left (F (n + 1) (by omega)).2).mul_left (F n (by omega)).2) s' j k
  rw [defect_over h T hq hbr hfar h0 (c1 _ le_rfl) (c1 _ (by omega)), tr_bond h T hq hbr h0 s i] at W
  rw [show n + 4 = n + 3 + 1 from rfl, show n + 5 = n + 3 + 2 from rfl, W]
  ring

omit [Ring A] [Algebra R A] in
/-- With no bond between the first two nucleons the defect is `−D` times the free value. -/
theorem defectOver_zero (z : R) (s : Fin 6 → R) : defectOver h z 0 s = -(D h z * bond h z s 0) := by
  rw [defectOver, long, vert_zero, bond_zero]
  simp only [phi, theta, inv₀, inv₁, lmul₁, mulσ₀, mulσ₁, trM, TRM, Fin.sum_univ_six, Pi.add_apply,
    Pi.smul_apply, Pi.sub_apply, smul_eq_mul, at0, at1, at2, at3, at4, at5, red₀, red₁, D]
  ring

end QOU.MassTheory.NucleonAllPairs
