import Mathlib.LinearAlgebra.Transvection.Basic
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Tactic.LinearCombination

/-!
# Leading minors and a sum of two products

A linear map is given by its coefficients `g i j`, a function of two natural numbers. `blk g a` is the linear map of `Rᵃ` with the first `a` of them, and
`lead g a` is its determinant (`lead_eq_det`). For a covector `x` and a vector `y`, `pair g x y a` is the value of `x g⁻¹ y` on the first `a`
coordinates, and `cov g x a`, `vec g y a` are the coordinates `a` of `x` and `y` after elimination of the first `a` coordinates. The theorems give these
numbers for the size `a + 1` and for the map `g + y x`.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.Elimination

variable {R : Type*} [CommRing R] (g : ℕ → ℕ → R) (x z : ℕ → R) (y w : ℕ → R) (a : ℕ)

/-- The linear map with the coefficients `g i j`, `i, j < a`. -/
def blk : Module.End R (Fin a → R) where
  toFun s i := ∑ j : Fin a, g i j * s j
  map_add' s t := by ext i; simp [mul_add, sum_add_distrib]
  map_smul' c s := by ext i; simp [mul_sum, mul_left_comm]

theorem blk_apply (s : Fin a → R) (i : Fin a) : blk g a s i = ∑ j : Fin a, g i j * s j := rfl

/-- The leading minor of size `a`, by the formula of Leibniz. -/
def lead : R := ∑ σ : Equiv.Perm (Fin a), Equiv.Perm.sign σ • ∏ i, g (σ i) i

/-- The leading minor is the determinant of the leading block. -/
theorem lead_eq_det : lead g a = LinearMap.det (blk g a) := by
  rw [← LinearMap.det_toMatrix']
  refine (Eq.trans ?_ (MultilinearMap.alternatization_apply _ _).symm)
  refine sum_congr rfl fun σ _ => congrArg _ (prod_congr rfl fun i _ => ?_)
  change _ = blk g a (Pi.single i 1) (σ i)
  simp [blk_apply, Pi.single_apply]

/-- The first `a` coordinates. -/
def cut (a : ℕ) (y : ℕ → R) (i : Fin a) : R := y i

/-- The value of a covector on a vector with `a` coordinates. -/
def dot (a : ℕ) (x : ℕ → R) : Module.Dual R (Fin a → R) where
  toFun s := ∑ i : Fin a, x i * s i
  map_add' s t := by simp [mul_add, sum_add_distrib]
  map_smul' c s := by simp [mul_sum, mul_left_comm]

theorem dot_apply (s : Fin a → R) : dot a x s = ∑ i : Fin a, x i * s i := rfl

/-- `x g⁻¹ y` on the first `a` coordinates. -/
noncomputable def pair : R := dot a x (Ring.inverse (blk g a) (cut a y))

/-- The coordinate `a` of the covector `x` after elimination. -/
noncomputable def cov : R := x a - pair g x (fun i => g i a) a

/-- The coordinate `a` of the vector `y` after elimination. -/
noncomputable def vec : R := y a - pair g (g a) y a

/-- The map `g + y x`. -/
def plus : ℕ → ℕ → R := fun i j => g i j + y i * x j

@[simp] theorem lead_zero : lead g 0 = 1 := by simp [lead]

@[simp] theorem pair_zero : pair g x y 0 = 0 := by simp [pair, dot]

variable {g a} (hg : IsUnit (lead g a))

include hg in
theorem isUnit_blk : IsUnit (blk g a) := (LinearMap.isUnit_iff_isUnit_det _).2 (lead_eq_det g a ▸ hg)

include hg in
theorem solve (s : Fin a → R) : blk g a (Ring.inverse (blk g a) s) = s :=
  LinearMap.congr_fun (Ring.mul_inverse_cancel _ (isUnit_blk hg)) s

include hg in
/-- The value of `pair` from any solution of the linear equations. -/
theorem pair_eq {y : ℕ → R} {s : Fin a → R} (h : blk g a s = cut a y) : pair g x y a = dot a x s := by
  rw [pair, ← h]
  exact congrArg _ (LinearMap.congr_fun (Ring.inverse_mul_cancel _ (isUnit_blk hg)) s)

theorem pair_add_left : pair g (x + z) y a = pair g x y a + pair g z y a := by
  simp only [pair, dot_apply, Pi.add_apply, add_mul, sum_add_distrib]
theorem pair_smul_left (c : R) : pair g (c • x) y a = c * pair g x y a := by
  simp only [pair, dot_apply, Pi.smul_apply, smul_eq_mul, mul_assoc, mul_sum]
theorem pair_add_right : pair g x (y + w) a = pair g x y a + pair g x w a := by
  rw [pair, show cut a (y + w) = cut a y + cut a w from rfl, map_add, map_add]; rfl
theorem pair_smul_right (c : R) : pair g x (c • y) a = c * pair g x y a := by
  rw [pair, show cut a (c • y) = c • cut a y from rfl, map_smul, map_smul]; rfl

theorem blk_plus (s : Fin a → R) : blk (plus g x y) a s = blk g a s + dot a x s • cut a y := by
  ext i
  simp only [blk_apply, plus, add_mul, sum_add_distrib, Pi.add_apply, Pi.smul_apply, smul_eq_mul, dot_apply, cut, sum_mul]
  exact congrArg _ (sum_congr rfl fun j _ => by ring)

include hg

/-- The minor of `g + y x`. -/
theorem lead_add : lead (plus g x y) a = lead g a * (1 + pair g x y a) := by
  have e : blk (plus g x y) a = blk g a * LinearMap.transvection (dot a x) (Ring.inverse (blk g a) (cut a y)) := by
    refine LinearMap.ext fun s => ?_
    rw [blk_plus, Module.End.mul_apply, LinearMap.transvection.apply, map_add, map_smul, solve hg]
  rw [lead_eq_det, e, map_mul, LinearMap.transvection.det, ← lead_eq_det, pair]

/-- The pairing of `g + y x`. -/
theorem pair_add (h : IsUnit (lead (plus g x y) a)) :
    (1 + pair g x y a) * pair (plus g x y) z w a = (1 + pair g x y a) * pair g z w a - pair g z y a * pair g x w a := by
  have e : blk (plus g x y) a ((1 + pair g x y a) • Ring.inverse (blk g a) (cut a w) - pair g x w a • Ring.inverse (blk g a) (cut a y)) =
      cut a ((1 + pair g x y a) • w) := by
    rw [blk_plus, map_sub, map_smul, map_smul, solve hg, solve hg, map_sub, map_smul, map_smul, ← pair, ← pair]
    ext i; simp [cut]; ring
  rw [← pair_smul_right, pair_eq z h e, map_sub, map_smul, map_smul, ← pair, ← pair, smul_eq_mul, smul_eq_mul]
  ring

theorem cov_add (h : IsUnit (lead (plus g x y) a)) :
    (1 + pair g x y a) * cov (plus g x y) z a = (1 + pair g x y a) * cov g z a - pair g z y a * cov g x a := by
  have e : (fun i => plus g x y i a) = (fun i => g i a) + x a • y := by ext i; simp [plus, mul_comm]
  rw [cov, mul_sub, e, pair_add x z y _ hg h, pair_add_right, pair_smul_right, pair_add_right, pair_smul_right, cov, cov]; ring

theorem vec_add (h : IsUnit (lead (plus g x y) a)) :
    (1 + pair g x y a) * vec (plus g x y) w a = (1 + pair g x y a) * vec g w a - pair g x w a * vec g y a := by
  have e : plus g x y a = g a + y a • x := by ext i; simp [plus]
  rw [vec, mul_sub, e, pair_add x _ y w hg h, pair_add_left, pair_smul_left, pair_add_left, pair_smul_left, vec, vec]; ring

omit hg in
/-- One more coordinate at the end. -/
def snocE (a : ℕ) : ((Fin a → R) × R) ≃ₗ[R] (Fin (a + 1) → R) where
  toFun p := Fin.snoc (α := fun _ => R) p.1 p.2
  invFun s := (fun i => s i.castSucc, s (Fin.last a))
  left_inv p := by ext <;> simp
  right_inv s := by ext i; refine Fin.lastCases ?_ (fun i => ?_) i <;> simp
  map_add' p q := by ext i; refine Fin.lastCases ?_ (fun i => ?_) i <;> simp
  map_smul' c p := by ext i; refine Fin.lastCases ?_ (fun i => ?_) i <;> simp

omit hg in
theorem blk_snoc (s : Fin a → R) (r : R) :
    blk g (a + 1) (snocE a (s, r)) = snocE a (blk g a s + r • cut a (fun i => g i a), dot a (g a) s + g a a * r) := by
  ext i
  refine Fin.lastCases ?_ (fun i => ?_) i <;> simp [snocE, blk_apply, dot_apply, Fin.sum_univ_castSucc, cut, mul_comm]

/-- The next leading minor. -/
theorem lead_succ : lead g (a + 1) = lead g a * cov g (g a) a := by
  let B := Ring.inverse (blk g a)
  let T₁ := LinearMap.transvection (V := (Fin a → R) × R) (dot a (g a) ∘ₗ B ∘ₗ LinearMap.fst R _ R) (0, 1)
  let T₂ := LinearMap.transvection (V := (Fin a → R) × R) (LinearMap.snd R (Fin a → R) R) (B (cut a fun i => g i a), 0)
  let D : Module.End R ((Fin a → R) × R) := LinearMap.prodMap (blk g a) (cov g (g a) a • LinearMap.id)
  have e : blk g (a + 1) = (snocE a).toLinearMap ∘ₗ (T₁ * D * T₂) ∘ₗ (snocE a).symm.toLinearMap := by
    refine LinearMap.ext fun s => ?_
    obtain ⟨⟨s, r⟩, rfl⟩ := (snocE a).surjective s
    have h1 : B (blk g a s) = s := LinearMap.congr_fun (Ring.inverse_mul_cancel _ (isUnit_blk hg)) s
    rw [blk_snoc]
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply, Module.End.mul_apply, T₂, LinearMap.transvection.apply, D, T₁,
      LinearMap.snd_apply, Prod.smul_mk, Prod.mk_add_mk, LinearMap.prodMap_apply, map_add, map_smul, LinearMap.fst_apply, h1]
    congr 1
    refine Prod.ext ?_ ?_
    · simp [B, solve hg]
    · have h2 : B (blk g a (B (cut a fun i => g i a))) = B (cut a fun i => g i a) := by simp only [B, solve hg]
      simp [h2, cov, pair, B]; ring
  rw [lead_eq_det, e, LinearMap.det_conj, map_mul, map_mul, LinearMap.transvection.det, LinearMap.transvection.det, LinearMap.det_prodMap, lead_eq_det]
  simp

/-- **The next pairing** is a sum with one more product. -/
theorem pair_succ (h : IsUnit (lead g (a + 1))) :
    cov g (g a) a * pair g x y (a + 1) = cov g (g a) a * pair g x y a + cov g x a * vec g y a := by
  have e : blk g (a + 1) (snocE a (cov g (g a) a • Ring.inverse (blk g a) (cut a y) - vec g y a • Ring.inverse (blk g a) (cut a fun i => g i a),
      vec g y a)) = cut (a + 1) (cov g (g a) a • y) := by
    rw [blk_snoc, map_sub, map_smul, map_smul, solve hg, solve hg, map_sub, map_smul, map_smul, ← pair, ← pair]
    ext i
    refine Fin.lastCases ?_ (fun i => ?_) i
    · simp only [snocE, LinearEquiv.coe_mk, LinearMap.coe_mk, AddHom.coe_mk, Fin.snoc_last, cut, Pi.smul_apply, smul_eq_mul, Fin.val_last, cov, vec]
      ring
    · simp [snocE, cut]
  rw [← pair_smul_right, pair_eq x h e]
  have d : ∀ s r, dot (a + 1) x (snocE a (s, r)) = dot a x s + x a * r := fun s r => by simp [snocE, dot_apply, Fin.sum_univ_castSucc]
  rw [d, map_sub, map_smul, map_smul, ← pair, ← pair, cov, cov, smul_eq_mul, smul_eq_mul]; ring

omit hg in
theorem cov_add_left : cov g (x + z) a = cov g x a + cov g z a := by simp only [cov, pair_add_left, Pi.add_apply]; ring
omit hg in
theorem cov_smul_left (c : R) : cov g (c • x) a = c * cov g x a := by simp only [cov, pair_smul_left, Pi.smul_apply, smul_eq_mul]; ring
omit hg in
theorem vec_add_right : vec g (y + w) a = vec g y a + vec g w a := by simp only [vec, pair_add_right, Pi.add_apply]; ring
omit hg in
theorem vec_smul_right (c : R) : vec g (c • y) a = c * vec g y a := by simp only [vec, pair_smul_right, Pi.smul_apply, smul_eq_mul]; ring

/-- For a vector `g v`, with `v` of length `a`, the pairing is the value of the covector on `v`. -/
theorem pair_full (v : ℕ → R) : pair g x (fun i => ∑ m ∈ range a, g i m * v m) a = ∑ m ∈ range a, x m * v m := by
  rw [pair_eq x hg (s := cut a v) (by ext i; simp [blk_apply, cut, sum_range]), dot_apply, sum_range]; rfl

omit hg in
theorem blk_congr {g' : ℕ → ℕ → R} (h : ∀ i < a, ∀ j < a, g' i j = g i j) : blk g' a = blk g a := by
  refine LinearMap.ext fun s => ?_
  ext i; rw [blk_apply, blk_apply]; exact sum_congr rfl fun j _ => by rw [h i i.2 j j.2]

omit hg in
theorem pair_congr {g' : ℕ → ℕ → R} {x' y' : ℕ → R} (h : ∀ i < a, ∀ j < a, g' i j = g i j) (hx : ∀ i < a, x' i = x i) (hy : ∀ i < a, y' i = y i) :
    pair g' x' y' a = pair g x y a := by
  have h1 : cut a y' = cut a y := by ext i; exact hy i i.2
  rw [pair, pair, blk_congr h, h1, dot_apply, dot_apply]; exact sum_congr rfl fun i _ => by rw [hx i i.2]

/-- The coordinate of a covector, times the leading minor, is the leading minor with the last row replaced by the covector. -/
theorem lead_mul_cov : lead g a * cov g x a = lead (fun i j => if i = a then x j else g i j) (a + 1) := by
  have h : ∀ i < a, ∀ j < a, (if i = a then x j else g i j) = g i j := fun i hi j _ => ite_eq_right hi.ne
  have e' : lead (fun i j => if i = a then x j else g i j) a = lead g a := by rw [lead_eq_det, blk_congr h, lead_eq_det]
  rw [lead_succ (e' ▸ hg), e', cov, cov, pair_congr (g := g) (x := x) (y := fun i => g i a) h (fun _ _ => ite_eq_left rfl) (fun i hi => ite_eq_right hi.ne)]
  simp

/-- The coordinate of a vector, times the leading minor, is the leading minor with the last column replaced by the vector. -/
theorem lead_mul_vec : lead g a * vec g y a = lead (fun i j => if j = a then y i else g i j) (a + 1) := by
  have h : ∀ i < a, ∀ j < a, (if j = a then y i else g i j) = g i j := fun i _ j hj => ite_eq_right hj.ne
  have e' : lead (fun i j => if j = a then y i else g i j) a = lead g a := by rw [lead_eq_det, blk_congr h, lead_eq_det]
  rw [lead_succ (e' ▸ hg), e', vec, cov, pair_congr (g := g) (x := g a) (y := y) h (fun i hi => ite_eq_right hi.ne) (fun _ _ => ite_eq_left rfl)]
  simp

/-- The pairing, times the leading minor, is a leading minor with the last row and the last column replaced. -/
theorem lead_mul_pair : lead g a * pair g x y a =
    -lead (fun i j => if i = a then (if j = a then 0 else x j) else if j = a then y i else g i j) (a + 1) := by
  have h : ∀ i < a, ∀ j < a, (if j = a then y i else g i j) = g i j := fun i _ j hj => ite_eq_right hj.ne
  have e' : lead (fun i j => if j = a then y i else g i j) a = lead g a := by rw [lead_eq_det, blk_congr h, lead_eq_det]
  have := lead_mul_cov (fun j => if j = a then 0 else x j) (g := fun i j => if j = a then y i else g i j) (a := a) (e' ▸ hg)
  rw [← this, e', cov, pair_congr (g := g) (x := x) (y := y) h (fun i hi => ite_eq_right hi.ne) (fun _ _ => ite_eq_left rfl)]
  simp

end MathlibExt.Elimination
