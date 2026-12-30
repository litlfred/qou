import HeckeTemperleyLieb.SeminormalFullTwistRing
import HeckeTemperleyLieb.BraidMonoidTwist
import BraidKnotOctonion.HeckeExtremalBlocks
import HeckeTemperleyLieb.TLGluedHopfLink

/-!
# The holonomy of a cycle on the blocks of the Hecke algebra

`K` is a commutative ring and `q` a unit for which every `1 − q^m`, `m ≠ 0`, is a unit. For a shape `μ` with `n + 1`
boxes let `c(μ)` be the sum of
the contents. The braid `σ_1 σ_2 ⋯ σ_n` closes the strands `1, …, n + 1` to a cycle.

* `rep_up_pow`: on the block of `μ` its power `n + 1` is the scalar `q^{2c(μ)}`. For the mirror braid `σ_1⁻¹ ⋯ σ_n⁻¹`
  the scalar is `q^{−2c(μ)}`
  (`rep_upInv_pow`).
* `eigen_pow`, `eigen_ne`: over a domain an eigenvalue of the cycle is a root of unity if and only if `c(μ) = 0`.
* `faces_pow`: on the shape `(2, 2)` the four triangles of the tetrahedron have third power `1`.
* `mirror_faces_pow`: so have the four mirror triangles.
* `row_up`: on the one-row shape the cycle is the scalar `q^n`, and its mirror is `q^{−n}`.
* `cycle_holonomy_every_item`: all of this in one statement, with the framing twist of the Jones–Wenzl object.

The power is the full twist, the product of the Jucys–Murphy elements.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.CycleHolonomy

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.TableauCells QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.GenericParameter
open QOU.SchurWeyl.FullTwist QOU.SchurWeyl.SeminormalFullTwistRing
open QOU.Mathlib (StandardYoungTableau)

/-! ### The powers of the cycle in the Hecke algebra -/

section Algebra

variable {K : Type*} [CommRing K] (q qi : K) (n : ℕ)

theorem up_eq : ∀ m, BraidMonoidTwist.asc (g K q qi n) m = up K q qi n m
  | 0 => rfl
  | m + 1 => by rw [BraidMonoidTwist.asc, up_eq m]; rfl

theorem down_eq : ∀ m, BraidMonoidTwist.desc (g K q qi n) m = down K q qi n m
  | 0 => rfl
  | m + 1 => by rw [BraidMonoidTwist.desc, down_eq m]; rfl

theorem half_eq : ∀ m, BraidMonoidTwist.halfTwist (g K q qi n) (m + 1) = half K q qi n m
  | 0 => by simp [BraidMonoidTwist.halfTwist, BraidMonoidTwist.desc, half]
  | m + 1 => by rw [BraidMonoidTwist.halfTwist, half_eq m, down_eq]; rfl

/-- **`(σ_1 ⋯ σ_m)^{m+1} = Δ²`.** -/
theorem up_pow {m : ℕ} (hm : m ≤ n) : up K q qi n m ^ (m + 1) = fullTwist K q qi n m := by
  rw [← up_eq, BraidMonoidTwist.ascPow_eq_halfTwist_sq (s := g K q qi n) (N := n) (fun i hi => g_braid K q qi n hi)
    (fun i j h _ => (g_comm_far K q qi n h).eq) m hm, half_eq]
  rfl

theorem op_up_eq : ∀ m, BraidMonoidTwist.asc (fun i => MulOpposite.op (g K q qi n i)) m = MulOpposite.op (down K q qi n m)
  | 0 => rfl
  | m + 1 => by rw [BraidMonoidTwist.asc, op_up_eq m, ← MulOpposite.op_mul]; rfl

theorem op_down_eq : ∀ m, BraidMonoidTwist.desc (fun i => MulOpposite.op (g K q qi n i)) m = MulOpposite.op (up K q qi n m)
  | 0 => rfl
  | m + 1 => by rw [BraidMonoidTwist.desc, op_down_eq m, ← MulOpposite.op_mul]; rfl

theorem op_half_eq : ∀ m, BraidMonoidTwist.halfTwist (fun i => MulOpposite.op (g K q qi n i)) (m + 1) = MulOpposite.op (half K q qi n m)
  | 0 => by simp [BraidMonoidTwist.halfTwist, BraidMonoidTwist.desc, half]
  | m + 1 => by rw [BraidMonoidTwist.halfTwist, op_half_eq m, op_down_eq, ← MulOpposite.op_mul, ← half_succ_left]

/-- **`(σ_m ⋯ σ_1)^{m+1} = Δ²`.** -/
theorem down_pow {m : ℕ} (hm : m ≤ n) : down K q qi n m ^ (m + 1) = fullTwist K q qi n m := by
  refine MulOpposite.op_injective ?_
  rw [MulOpposite.op_pow, ← op_up_eq, BraidMonoidTwist.ascPow_eq_halfTwist_sq (N := n)
    (fun i hi => by simp only [← MulOpposite.op_mul]; rw [← mul_assoc, ← mul_assoc, g_braid K q qi n hi])
    (fun i j h _ => by simp only [← MulOpposite.op_mul]; rw [(g_comm_far K q qi n h).eq]) m hm, op_half_eq, ← MulOpposite.op_mul]
  rfl

/-- `σ_{m+1}⁻¹`, and `1` past the last strand. -/
noncomputable def gInv (m : ℕ) : Hecke K q qi n := if h : m < n then σInv K q qi n ⟨m, h⟩ else 1

/-- The mirror cycle `σ_1⁻¹ ⋯ σ_m⁻¹`. -/
noncomputable def upInv : ℕ → Hecke K q qi n
  | 0 => 1
  | m + 1 => upInv m * gInv q qi n m

variable {q qi}

theorem gInv_mul_g (hqi : q * qi = 1) (m : ℕ) : gInv q qi n m * g K q qi n m = 1 := by
  by_cases h : m < n
  · rw [gInv, dif_pos h, g_of_lt K q qi n h]; exact σInv_mul_σ K q qi n hqi _
  · rw [gInv, dif_neg h, g, dif_neg h, one_mul]

theorem g_mul_gInv (hqi : q * qi = 1) (m : ℕ) : g K q qi n m * gInv q qi n m = 1 := by
  by_cases h : m < n
  · rw [gInv, dif_pos h, g_of_lt K q qi n h]; exact σ_mul_σInv K q qi n hqi _
  · rw [gInv, dif_neg h, g, dif_neg h, one_mul]

theorem upInv_mul_down (hqi : q * qi = 1) : ∀ m, upInv q qi n m * down K q qi n m = 1
  | 0 => one_mul 1
  | m + 1 => by
    rw [upInv, down, mul_assoc, ← mul_assoc (gInv q qi n m), gInv_mul_g n hqi, one_mul, upInv_mul_down hqi m]

theorem down_mul_upInv (hqi : q * qi = 1) : ∀ m, down K q qi n m * upInv q qi n m = 1
  | 0 => one_mul 1
  | m + 1 => by
    rw [upInv, down, mul_assoc, ← mul_assoc (down K q qi n m), down_mul_upInv hqi m, one_mul, g_mul_gInv n hqi]

theorem fullTwist_mul_upInv_pow (hqi : q * qi = 1) {m : ℕ} (hm : m ≤ n) : fullTwist K q qi n m * upInv q qi n m ^ (m + 1) = 1 := by
  have hc : Commute (down K q qi n m) (upInv q qi n m) := by
    rw [Commute, SemiconjBy, down_mul_upInv n hqi, upInv_mul_down n hqi]
  rw [← down_pow q qi n hm, ← hc.mul_pow, down_mul_upInv n hqi, one_pow]

end Algebra

/-! ### The blocks -/

variable {K : Type*} [CommRing K] {q : Kˣ} (hq : GenericUnits (q : K)) {μ : YoungDiagram} {n : ℕ} (hN : μ.cells.card = n + 1)

/-- **On the block of `μ` the cycle has power `q^{2c(μ)}`.** -/
theorem rep_up_pow : rep hq hN (up K q (q⁻¹ : Kˣ) n n) ^ (n + 1) = (scal q μ : K) • 1 := by
  rw [← map_pow, up_pow _ _ n le_rfl, rep_fullTwist]

/-- **The mirror cycle has power `q^{−2c(μ)}`.** -/
theorem rep_upInv_pow : rep hq hN (upInv (q : K) (q⁻¹ : Kˣ) n n) ^ (n + 1) = (((scal q μ)⁻¹ : Kˣ) : K) • 1 := by
  rw [← map_pow]
  exact rep_of_mul_eq_one hq hN (fullTwist_mul_upInv_pow n q.mul_inv le_rfl)

/-- An eigenvalue of an endomorphism with scalar power. -/
theorem eigen_pow [IsDomain K] {ι : Type*} {M : Module.End K (ι → K)} {m : ℕ} {c l : K} (hM : M ^ m = c • 1) {v : ι → K} (hv : v ≠ 0)
    (h : M v = l • v) : l ^ m = c := by
  have hp : ∀ k : ℕ, (M ^ k) v = l ^ k • v := fun k => by
    induction k with
    | zero => simp
    | succ k ih => rw [pow_succ, Module.End.mul_apply, h, map_smul, ih, smul_smul, pow_succ, mul_comm]
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hv
  have e := congrFun ((hp m).symm.trans (LinearMap.congr_fun hM v)) i
  exact mul_right_cancel₀ hi e

include hq in
/-- A power `q^{2c}` with `c ≠ 0` is not a root of unity. -/
theorem eigen_ne [IsDomain K] {m : ℕ} {c : ℤ} (hc : c ≠ 0) {l : K} (h : l ^ m = ((q ^ (2 * c) : Kˣ) : K)) (k : ℕ) (hk : 0 < k) :
    l ^ k ≠ 1 := fun e => by
  have h1 : ((q ^ (2 * c * k) : Kˣ) : K) = 1 := by
    rw [zpow_mul, zpow_natCast, Units.val_pow_eq_pow_val, ← h, ← pow_mul, mul_comm m k, pow_mul, e, one_pow]
  have h2 := hq (2 * c * k) (by positivity)
  rw [rzpow_unit, h1, sub_self] at h2
  exact not_isUnit_zero h2

/-! ### The tetrahedron -/

/-- On the shape `(2, 2)` the last box of every standard tableau is the corner. -/
theorem last_corner (hμ : μ.cells = {(0, 0), (0, 1), (1, 0), (1, 1)}) (T : StandardYoungTableau μ) : cellOf T 4 = (1, 1) := by
  have m : ∀ c, c ∈ μ.cells ↔ c = (0, 0) ∨ c = (0, 1) ∨ c = (1, 0) ∨ c = (1, 1) := fun c => by rw [hμ]; simp
  have hc : μ.cells.card = 4 := by rw [hμ]; rfl
  obtain ⟨m4, e4⟩ := cellOf_spec T (k := 4) ⟨by norm_num, hc.ge⟩
  have m11 : (1, 1) ∈ μ := (YoungDiagram.mem_cells _).1 ((m _).2 (by simp))
  have m01 : (0, 1) ∈ μ := (YoungDiagram.mem_cells _).1 ((m _).2 (by simp))
  have m10 : (1, 0) ∈ μ := (YoungDiagram.mem_cells _).1 ((m _).2 (by simp))
  have b11 := T.mapsTo_cells (StandardYoungTableau.mem_coe_cells m11)
  rw [hc] at b11
  have r1 : T.entry 1 0 < T.entry 1 1 := T.row_strict (by norm_num) m11
  have c1 : T.entry 0 1 < T.entry 1 1 := T.toSsyt.col_strict (by norm_num) m11
  have r0 : T.entry 0 0 < T.entry 0 1 := T.row_strict (by norm_num) m01
  have c0 : T.entry 0 0 < T.entry 1 0 := T.toSsyt.col_strict (by norm_num) m10
  rcases (m _).1 m4 with h | h | h | h
  · rw [h] at e4; have := b11.2; simp at e4 this; omega
  · rw [h] at e4; have := b11.2; simp at e4 this; omega
  · rw [h] at e4; have := b11.2; simp at e4 this; omega
  · exact h

theorem scal_square (hμ : μ.cells = {(0, 0), (0, 1), (1, 0), (1, 1)}) : scal q μ = 1 := by
  have h : ∑ c ∈ μ.cells, cellContent c = 0 := by rw [hμ]; decide
  rw [scal, h, mul_zero, zpow_zero]

section Faces

variable (hμ : μ.cells = {(0, 0), (0, 1), (1, 0), (1, 1)}) (h4 : μ.cells.card = 3 + 1)
include hμ

/-- The triangle on the first three strands. -/
theorem triangle_pow : rep hq h4 (g K (q : K) (q⁻¹ : Kˣ) 3 0 * g K (q : K) (q⁻¹ : Kˣ) 3 1) ^ 3 = 1 := by
  have e : g K (q : K) ((q⁻¹ : Kˣ) : K) 3 0 * g K (q : K) (q⁻¹ : Kˣ) 3 1 = up K (q : K) (q⁻¹ : Kˣ) 3 2 := by simp [up]
  rw [e, ← map_pow, up_pow _ _ 3 (m := 2) (by norm_num)]
  refine LinearMap.ext fun v => funext fun T => ?_
  have h : ∑ c ∈ μ.cells, cellContent c = 0 := by rw [hμ]; decide
  have t := sum_cellOf_range T h4 fun c => cellContent c
  rw [h, Finset.sum_range_succ, last_corner hμ T] at t
  have t' : ∑ j ∈ Finset.range 3, cellContent (cellOf T (j + 1)) = 0 := by simpa [cellContent] using t
  rw [rep_fullTwist_partial hq h4 v T 2 (by norm_num), t', mul_zero, zpow_zero, Units.val_one, one_mul]
  rfl

omit hμ in
theorem conj_cube {M : Type*} [Monoid M] {x y f : M} (h : y * x = 1) (h' : x * y = 1) (hf : f ^ 3 = 1) : (x * f * y) ^ 3 = 1 := by
  calc (x * f * y) ^ 3 = x * f * (y * x) * f * (y * x) * f * y := by simp only [pow_succ, pow_zero, one_mul, mul_assoc]
    _ = x * f ^ 3 * y := by rw [h]; simp only [pow_succ, pow_zero, one_mul, mul_one, mul_assoc]
    _ = 1 := by rw [hf, mul_one, h']

/-- **The four triangles of the tetrahedron**: the cycles on the strands `123, 234, 124, 134`. -/
theorem faces_pow : rep hq h4 (g K (q : K) (q⁻¹ : Kˣ) 3 0 * g K (q : K) (q⁻¹ : Kˣ) 3 1) ^ 3 = 1 ∧
    rep hq h4 (g K (q : K) (q⁻¹ : Kˣ) 3 1 * g K (q : K) (q⁻¹ : Kˣ) 3 2) ^ 3 = 1 ∧
    rep hq h4 (g K (q : K) (q⁻¹ : Kˣ) 3 0 * (g K (q : K) (q⁻¹ : Kˣ) 3 2 * g K (q : K) (q⁻¹ : Kˣ) 3 1 * gInv (q : K)
        (q⁻¹ : Kˣ) 3 2)) ^ 3 = 1 ∧
    rep hq h4 (g K (q : K) (q⁻¹ : Kˣ) 3 0 * g K (q : K) (q⁻¹ : Kˣ) 3 1 * gInv (q : K) (q⁻¹ : Kˣ) 3 0 * g K (q : K)
        (q⁻¹ : Kˣ) 3 2) ^ 3 = 1 := by
  set a := g K (q : K) ((q⁻¹ : Kˣ) : K) 3 0
  set b := g K (q : K) ((q⁻¹ : Kˣ) : K) 3 1
  set c := g K (q : K) ((q⁻¹ : Kˣ) : K) 3 2
  set a' := gInv (q : K) ((q⁻¹ : Kˣ) : K) 3 0
  set c' := gInv (q : K) ((q⁻¹ : Kˣ) : K) 3 2
  set u := up K (q : K) ((q⁻¹ : Kˣ) : K) 3 3
  have t := triangle_pow hq hμ h4
  have ac : c * a = a * c := (g_comm_far K _ _ 3 (i := 0) (j := 2) le_rfl).eq
  have aa : a * a' = 1 := g_mul_gInv 3 q.mul_inv 0
  have aa' : a' * a = 1 := gInv_mul_g 3 q.mul_inv 0
  have cc : c * c' = 1 := g_mul_gInv 3 q.mul_inv 2
  have cc' : c' * c = 1 := gInv_mul_g 3 q.mul_inv 2
  have a'c : a' * c = c * a' := by
    calc a' * c = a' * (c * a) * a' := by rw [mul_assoc, mul_assoc, aa, mul_one]
      _ = c * a' := by rw [ac, ← mul_assoc a', aa', one_mul]
  have im : ∀ {x y : Hecke K (q : K) ((q⁻¹ : Kˣ) : K) 3}, x * y = 1 → rep hq h4 x * rep hq h4 y = 1 := fun h => by rw [← map_mul, h,
      map_one]
  have u4 : rep hq h4 u ^ 4 = 1 := by
    have := rep_up_pow hq h4
    rwa [scal_square hμ, Units.val_one, one_smul] at this
  have hu : (b * c) * u = u * (a * b) := by
    have h1 : b * u = u * a := g_succ_mul_up K _ _ 3 3 le_rfl 0 (by norm_num)
    have h2 : c * u = u * b := g_succ_mul_up K _ _ 3 3 le_rfl 1 (by norm_num)
    rw [mul_assoc, h2, ← mul_assoc, h1, mul_assoc]
  have t2 : rep hq h4 (b * c) ^ 3 = 1 := by
    have w : rep hq h4 u * rep hq h4 u ^ 3 = 1 := by rw [← pow_succ', u4]
    have w' : rep hq h4 u ^ 3 * rep hq h4 u = 1 := by rw [← pow_succ, u4]
    have e : rep hq h4 (b * c) = rep hq h4 u * rep hq h4 (a * b) * rep hq h4 u ^ 3 := by
      rw [← map_mul, ← hu, map_mul _ (b * c) u, mul_assoc, w, mul_one]
    rw [e]; exact conj_cube w' w t
  refine ⟨t, t2, ?_, ?_⟩
  · rw [show a * (c * b * c') = c * (a * b) * c' by rw [← mul_assoc, ← mul_assoc, ← mul_assoc c a, ac], map_mul, map_mul]
    exact conj_cube (im cc') (im cc) t
  · rw [show a * b * a' * c = a * (b * c) * a' by rw [mul_assoc (a * b), a'c]; simp only [mul_assoc], map_mul, map_mul]
    exact conj_cube (im aa') (im aa) t2

omit hμ in
/-- In a group: if `a b` and `b c` have third power `1` and `a`, `c` commute, so have the products in
which every factor is replaced by its inverse. -/
theorem mirror_cubes {G : Type*} [Group G] {a b c : G} (ac : a * c = c * a) (h1 : (a * b) ^ 3 = 1) (h2 : (b * c) ^ 3 = 1) :
    (a⁻¹ * b⁻¹) ^ 3 = 1 ∧ (b⁻¹ * c⁻¹) ^ 3 = 1 ∧ (a⁻¹ * (c⁻¹ * b⁻¹ * c)) ^ 3 = 1 ∧ (a⁻¹ * b⁻¹ * a * c⁻¹) ^ 3 = 1 := by
  have k : ∀ x y : G, (x * y) ^ 3 = 1 → (x⁻¹ * y⁻¹) ^ 3 = 1 := fun x y h => by
    rw [show x⁻¹ * y⁻¹ = x⁻¹ * (x * y)⁻¹ * x⁻¹⁻¹ by group, conj_pow, inv_pow, h]; group
  have ac' : c⁻¹ * a⁻¹ = a⁻¹ * c⁻¹ := by rw [← mul_inv_rev, ← mul_inv_rev, ac]
  have ac'' : a * c⁻¹ = c⁻¹ * a := by rw [mul_inv_eq_iff_eq_mul, mul_assoc, ac, inv_mul_cancel_left]
  refine ⟨k a b h1, k b c h2, ?_, ?_⟩
  · rw [show a⁻¹ * (c⁻¹ * b⁻¹ * c) = c⁻¹ * (a⁻¹ * b⁻¹) * c⁻¹⁻¹ by
      rw [← mul_assoc c⁻¹, ac']; group, conj_pow, k a b h1]; group
  · rw [show a⁻¹ * b⁻¹ * a * c⁻¹ = a⁻¹ * (b⁻¹ * c⁻¹) * a⁻¹⁻¹ by
      rw [mul_assoc (a⁻¹ * b⁻¹), ac'']; group, conj_pow, k b c h2]; group

/-- **The four mirror triangles**: every generator of the triangles is replaced by its inverse. -/
theorem mirror_faces_pow : rep hq h4 (gInv (q : K) (q⁻¹ : Kˣ) 3 0 * gInv (q : K) (q⁻¹ : Kˣ) 3 1) ^ 3 = 1 ∧
    rep hq h4 (gInv (q : K) (q⁻¹ : Kˣ) 3 1 * gInv (q : K) (q⁻¹ : Kˣ) 3 2) ^ 3 = 1 ∧
    rep hq h4 (gInv (q : K) (q⁻¹ : Kˣ) 3 0 * (gInv (q : K) (q⁻¹ : Kˣ) 3 2 * gInv (q : K) (q⁻¹ : Kˣ) 3 1 *
      g K (q : K) (q⁻¹ : Kˣ) 3 2)) ^ 3 = 1 ∧
    rep hq h4 (gInv (q : K) (q⁻¹ : Kˣ) 3 0 * gInv (q : K) (q⁻¹ : Kˣ) 3 1 * g K (q : K) (q⁻¹ : Kˣ) 3 0 *
      gInv (q : K) (q⁻¹ : Kˣ) 3 2) ^ 3 = 1 := by
  have im : ∀ {x y : Hecke K (q : K) ((q⁻¹ : Kˣ) : K) 3}, x * y = 1 → rep hq h4 x * rep hq h4 y = 1 := fun h => by rw [← map_mul, h,
      map_one]
  let w : ℕ → (Module.End K (StandardYoungTableau μ → K))ˣ := fun i =>
    ⟨rep hq h4 (g K (q : K) (q⁻¹ : Kˣ) 3 i), rep hq h4 (gInv (q : K) (q⁻¹ : Kˣ) 3 i),
      im (g_mul_gInv 3 q.mul_inv i), im (gInv_mul_g 3 q.mul_inv i)⟩
  obtain ⟨f1, f2, -, -⟩ := faces_pow hq hμ h4
  obtain ⟨h1, h2, h3, h5⟩ := mirror_cubes (a := w 0) (b := w 1) (c := w 2)
    (Units.ext (by
      change rep hq h4 _ * rep hq h4 _ = rep hq h4 _ * rep hq h4 _
      rw [← map_mul, ← map_mul, (g_comm_far K _ _ 3 (i := 0) (j := 2) le_rfl).eq]))
    (Units.ext (by rw [map_mul] at f1; exact f1)) (Units.ext (by rw [map_mul] at f2; exact f2))
  simp only [map_mul]
  exact ⟨congrArg Units.val h1, congrArg Units.val h2, congrArg Units.val h3, congrArg Units.val h5⟩

end Faces

/-! ### The one-row shape -/

section Row

variable (hr : ∀ c ∈ μ, c.1 = 0)
include hr

theorem row_σ (i : Fin n) : rep hq hN (σ K (q : K) (q⁻¹ : Kˣ) n i) = (q : K) • 1 := by
  haveI := HeckeExtremalBlocks.subsingleton_row hr
  change LinearMap.toMatrixAlgEquiv'.symm (seminormalRepOf (q : K) _ _ hq n hN _) = _
  rw [HeckeExtremalBlocks.rep_scalar (q : K) _ q.mul_inv hq n hN 1 (fun T _ hk hkn => HeckeExtremalBlocks.axialDist_row hr T hk hkn),
    (HeckeExtremalBlocks.params (q : K) _ q.mul_inv hq).1, AlgEquiv.commutes, Algebra.algebraMap_eq_smul_one]

/-- **On the one-row shape the cycle is `q^n`, and its mirror is `q^{−n}`.** -/
theorem row_up : rep hq hN (up K (q : K) (q⁻¹ : Kˣ) n n) = ((q ^ n : Kˣ) : K) • 1 ∧
    rep hq hN (upInv (q : K) (q⁻¹ : Kˣ) n n) = ((q⁻¹ ^ n : Kˣ) : K) • 1 := by
  have h1 : ∀ m ≤ n, rep hq hN (up K (q : K) (q⁻¹ : Kˣ) n m) = ((q ^ m : Kˣ) : K) • 1 := fun m => by
    induction m with
    | zero => intro _; simp [up]
    | succ m ih =>
      intro hm
      rw [up, map_mul, ih (by omega), g_of_lt K _ _ n hm, row_σ hq hN hr, smul_mul_smul_comm, one_mul, pow_succ, Units.val_mul]
  have h2 : ∀ m ≤ n, rep hq hN (upInv (q : K) (q⁻¹ : Kˣ) n m) = ((q⁻¹ ^ m : Kˣ) : K) • 1 := fun m => by
    induction m with
    | zero => intro _; simp [upInv]
    | succ m ih =>
      intro hm
      have k : rep hq hN (gInv (q : K) (q⁻¹ : Kˣ) n m) = ((q⁻¹ : Kˣ) : K) • 1 := by
        have e := congrArg (rep hq hN) (gInv_mul_g (q := (q : K)) (qi := ((q⁻¹ : Kˣ) : K)) n q.mul_inv m)
        rw [map_mul, map_one, g_of_lt K _ _ n hm, row_σ hq hN hr, mul_smul_comm, mul_one] at e
        rw [← e, smul_smul, Units.inv_mul, one_smul]
      rw [upInv, map_mul, ih (by omega), k, smul_mul_smul_comm, one_mul, pow_succ, Units.val_mul]
  exact ⟨h1 n le_rfl, h2 n le_rfl⟩

end Row

/-! ### Everything together -/

open QOU.HeckeTemperleyLieb.TLGluedBraided QOU.MathlibExt.TemperleyLiebMarkov QOU.MathlibExt.TemperleyLieb CategoryTheory in
/-- **The holonomy of a cycle on the blocks, and the framing twist.** -/
theorem cycle_holonomy_every_item :
    (∀ (K : Type*) [CommRing K] (q : Kˣ) (hq : GenericUnits (q : K)) (μ : YoungDiagram) (n : ℕ) (hN : μ.cells.card = n + 1),
      rep hq hN (up K (q : K) (q⁻¹ : Kˣ) n n) ^ (n + 1) = ((q ^ (2 * ∑ c ∈ μ.cells, cellContent c) : Kˣ) : K) • 1 ∧
      rep hq hN (upInv (q : K) (q⁻¹ : Kˣ) n n) ^ (n + 1) = ((q ^ (-(2 * ∑ c ∈ μ.cells, cellContent c)) : Kˣ) : K) • 1 ∧
      ((∀ c ∈ μ, c.1 = 0) → rep hq hN (up K (q : K) (q⁻¹ : Kˣ) n n) = ((q ^ n : Kˣ) : K) • 1 ∧
        rep hq hN (upInv (q : K) (q⁻¹ : Kˣ) n n) = ((q⁻¹ ^ n : Kˣ) : K) • 1)) ∧
    (∀ (K : Type*) [CommRing K] [IsDomain K] (q : Kˣ) (hq : GenericUnits (q : K)) (μ : YoungDiagram) (n : ℕ) (hN : μ.cells.card = n + 1)
      (l : K) (v : StandardYoungTableau μ → K), v ≠ 0 →
      (rep hq hN (up K (q : K) (q⁻¹ : Kˣ) n n) v = l • v ∨ rep hq hN (upInv (q : K) (q⁻¹ : Kˣ) n n) v = l • v) →
      (∑ c ∈ μ.cells, cellContent c = 0 → l ^ (n + 1) = 1) ∧
      (∑ c ∈ μ.cells, cellContent c ≠ 0 → ∀ k, 0 < k → l ^ k ≠ 1)) ∧
    (∀ (K : Type*) [CommRing K] (q : Kˣ) (hq : GenericUnits (q : K)) (μ : YoungDiagram) (h4 : μ.cells.card = 3 + 1),
      μ.cells = {(0, 0), (0, 1), (1, 0), (1, 1)} →
      rep hq h4 (g K (q : K) (q⁻¹ : Kˣ) 3 0 * g K (q : K) (q⁻¹ : Kˣ) 3 1) ^ 3 = 1 ∧
      rep hq h4 (g K (q : K) (q⁻¹ : Kˣ) 3 1 * g K (q : K) (q⁻¹ : Kˣ) 3 2) ^ 3 = 1 ∧
      rep hq h4 (g K (q : K) (q⁻¹ : Kˣ) 3 0 * (g K (q : K) (q⁻¹ : Kˣ) 3 2 * g K (q : K) (q⁻¹ : Kˣ) 3 1 * gInv (q : K)
          (q⁻¹ : Kˣ) 3 2)) ^ 3 = 1 ∧
      rep hq h4 (g K (q : K) (q⁻¹ : Kˣ) 3 0 * g K (q : K) (q⁻¹ : Kˣ) 3 1 * gInv (q : K) (q⁻¹ : Kˣ) 3 0 * g K (q : K)
          (q⁻¹ : Kˣ) 3 2) ^ 3 = 1 ∧
      rep hq h4 (gInv (q : K) (q⁻¹ : Kˣ) 3 0 * gInv (q : K) (q⁻¹ : Kˣ) 3 1) ^ 3 = 1 ∧
      rep hq h4 (gInv (q : K) (q⁻¹ : Kˣ) 3 1 * gInv (q : K) (q⁻¹ : Kˣ) 3 2) ^ 3 = 1 ∧
      rep hq h4 (gInv (q : K) (q⁻¹ : Kˣ) 3 0 * (gInv (q : K) (q⁻¹ : Kˣ) 3 2 * gInv (q : K) (q⁻¹ : Kˣ) 3 1 *
        g K (q : K) (q⁻¹ : Kˣ) 3 2)) ^ 3 = 1 ∧
      rep hq h4 (gInv (q : K) (q⁻¹ : Kˣ) 3 0 * gInv (q : K) (q⁻¹ : Kˣ) 3 1 * g K (q : K) (q⁻¹ : Kˣ) 3 0 *
        gInv (q : K) (q⁻¹ : Kˣ) 3 2) ^ 3 = 1) ∧
    (∑ c ∈ ({(0, 0), (0, 1), (0, 2)} : Finset (ℕ × ℕ)), cellContent c = 3 ∧
      ∑ c ∈ ({(0, 0), (0, 1), (1, 0)} : Finset (ℕ × ℕ)), cellContent c = 0 ∧
      ∑ c ∈ ({(0, 0), (0, 1), (0, 2), (0, 3)} : Finset (ℕ × ℕ)), cellContent c = 6 ∧
      ∑ c ∈ ({(0, 0), (0, 1), (0, 2), (1, 0)} : Finset (ℕ × ℕ)), cellContent c = 2 ∧
      ∑ c ∈ ({(0, 0), (0, 1), (1, 0), (1, 1)} : Finset (ℕ × ℕ)), cellContent c = 0) ∧
    ∀ (K : Type*) [CommRing K] (δ ε A ι : K) (T : MarkovTower δ ε) (hε : δ * ε = 1) (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2)
      (hι : ι ^ 2 = -1) (n : ℕ) (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))),
      letI := braidedCategory (T := T) (hε := hε) hA hδ hι
      letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
      MathlibExt.BalancedCategory.twist (jwM T hε n hg) = (ι ^ ((n + 1) ^ 2) * A ^ ((n + 1) * (n + 3))) • 𝟙 _ := by
  refine ⟨fun K _ q hq μ n hN => ⟨rep_up_pow hq hN, ?_, row_up hq hN⟩, fun K _ _ q hq μ n hN l v hv h => ?_,
    fun K _ q hq μ h4 hμ => have h := faces_pow hq hμ h4
      ⟨h.1, h.2.1, h.2.2.1, h.2.2.2, mirror_faces_pow hq hμ h4⟩, by decide, fun K _ δ ε A ι T hε hA hδ hι n hg => ?_⟩
  · rw [rep_upInv_pow, zpow_neg]; rfl
  · rcases h with h | h
    · have e := eigen_pow (rep_up_pow hq hN) hv h
      exact ⟨fun h0 => by rw [e, scal, h0, mul_zero, zpow_zero, Units.val_one], fun h0 => eigen_ne hq h0 e⟩
    · have e := eigen_pow (rep_upInv_pow hq hN) hv h
      rw [scal, ← zpow_neg, ← mul_neg] at e
      exact ⟨fun h0 => by rw [e, h0, neg_zero, mul_zero, zpow_zero, Units.val_one], fun h0 => eigen_ne hq (neg_ne_zero.2 h0) e⟩
  · have h := twist_jwM (T := T) (hε := hε) hA hδ hι n hg
    rw [show (ι ^ ((n + 1) * (n + 1)) * θjw A n) = ι ^ ((n + 1) ^ 2) * A ^ ((n + 1) * (n + 3)) by
      rw [θjw, ← pow_mul, ← pow_add]; congr 2 <;> ring] at h
    exact h

end QOU.SchurWeyl.CycleHolonomy
