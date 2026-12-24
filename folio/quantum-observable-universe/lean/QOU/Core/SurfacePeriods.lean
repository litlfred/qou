import QOU.Core.LinkFrame
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Regular.Basic
import Mathlib.Tactic.LinearCombination

/-!
# The bilinear relation for the periods of a triangulated surface

A closed surface made of triangles is a `Sides D`; a side `e` also names the corner opposite it. A
**cochain** gives a value `c e` to the arc that cuts off the corner `e`, from the side `rot e` to the
side `rot (rot e)`. It is **closed** when the values add up to `0` in every triangle and around every
vertex.

* `period c d b N`: the value of `c` on the normal curve that enters through `d` and turns by `b`.
* `flux d b N e`: how often the curve leaves its triangle through the side `e`, minus how often it
  enters through `e`. As a cochain, the flux is twice the Poincaré dual of the curve, so the
  **intersection number** of two curves is half the period of a flux (`crossing`).
* `area c g`: three times the sum over the triangles of `c ∧ g`.
* `vertexArea u g`: the same for the polygons around the vertices, from a potential `u` of `c`.
* `area_flux`, `vertexArea_flux`: Poincaré duality. `crossing_antisymm`: the intersection number is
  antisymmetric.
* `exists_primitive`: twice a closed cochain without periods is a difference of a function on the
  sides.
* `bilinear_relation`: **Riemann's bilinear relation**. If curves `l j`, `m j` carry all periods and
  have the intersection numbers of a symplectic basis, then `c ∧ g`, summed over the surface, is
  `Σ c(m j) g(l j) − c(l j) g(m j)`, up to a numerical factor.

Everything is over a commutative ring, with the numerical factors cleared.

-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for
--   hyperbolic 3-manifolds*, Theorem 4.1 (the form on the cusps is twice the intersection form).
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

namespace Sides

open Finset

variable {D : Type*} (S : Sides D) {M : Type*} [AddCommGroup M] {R : Type*} [CommRing R]

/-- **A closed cochain**: the values add up to `0` in every triangle and around every vertex. -/
structure IsClosed (c : D → M) : Prop where
  tri : ∀ e, c e + c (S.rot e) + c (S.rot (S.rot e)) = 0
  vertex : ∀ e, ∑ j ∈ range (Function.minimalPeriod S.around e), c (S.around^[j] e) = 0

/-- The value of a cochain on one segment: it turns by `b` after it entered through `d`. -/
def arc (c : D → M) (b : Bool) (d : D) : M := sgn b • c (S.exit (!b) d)

/-- **The period** of a cochain along `N` segments of a normal curve. -/
def period (c : D → M) (d : D) (b : ℕ → Bool) (N : ℕ) : M :=
  ∑ j ∈ range N, S.arc c (b j) (walk S.move d b j)

theorem rot_eq_iff {a e : D} : S.rot a = S.rot e ↔ a = e := S.rot_bijective.1.eq_iff

theorem around_bijective : Function.Bijective S.around :=
  S.rot_bijective.comp (S.cross_bijective.comp S.rot_bijective)

/-! ## The flux of a curve -/

section flux

variable [DecidableEq D]

/-- Exits minus entries through a side. -/
def flux (d : D) (b : ℕ → Bool) (N : ℕ) (e : D) : ℤ :=
  ∑ j ∈ range N, ((if S.exit (b j) (walk S.move d b j) = e then 1 else 0) -
    if walk S.move d b j = e then 1 else 0)

private theorem ind_tri (a e : D) :
    (if S.rot a = e then (1 : ℤ) else 0) + (if S.rot a = S.rot e then 1 else 0) +
      (if S.rot a = S.rot (S.rot e) then 1 else 0) =
    (if a = e then 1 else 0) + (if a = S.rot e then 1 else 0) +
      if a = S.rot (S.rot e) then 1 else 0 := by
  have h : (S.rot a = e) ↔ a = S.rot (S.rot e) := by
    constructor
    · rintro rfl; rw [S.rot_rot_rot]
    · rintro rfl; rw [S.rot_rot_rot]
  simp only [S.rot_eq_iff, h]
  ring

theorem flux_tri (d : D) (b : ℕ → Bool) (N : ℕ) (e : D) :
    S.flux d b N e + S.flux d b N (S.rot e) + S.flux d b N (S.rot (S.rot e)) = 0 := by
  simp only [flux, ← sum_add_distrib]
  refine sum_eq_zero fun j _ => ?_
  generalize walk S.move d b j = a
  have h1 := S.ind_tri a e
  have h2 := S.ind_tri (S.rot a) e
  cases b j <;> simp only [exit, if_true, Bool.false_eq_true, if_false]
  · linear_combination h2 + h1
  · linear_combination h1

theorem flux_cross {d : D} {b : ℕ → Bool} {N : ℕ} (hN : walk S.move d b N = d) (e : D) :
    S.flux d b N (S.cross e) = -S.flux d b N e := by
  have h : ∀ a e, (a = S.cross e) ↔ S.cross a = e := fun a e => by
    constructor
    · rintro rfl; rw [S.cross_cross]
    · rintro rfl; rw [S.cross_cross]
  have k : ∀ e, ∑ j ∈ range N, (if S.cross (S.exit (b j) (walk S.move d b j)) = e then (1 : ℤ)
      else 0) = ∑ j ∈ range N, if walk S.move d b j = e then 1 else 0 := fun e => by
    have h1 := sum_range_succ (fun j => if walk S.move d b j = e then (1 : ℤ) else 0) N
    rw [sum_range_succ', hN] at h1
    exact add_right_cancel h1
  have h2 := k (S.cross e)
  have h3 := k e
  simp only [← h, S.cross_cross] at h2 h3
  simp only [flux, sum_sub_distrib]
  linear_combination h2 + h3

/-- **Twice the intersection number** of two curves: the first crosses the second from left to
right when it counts `+`. -/
def crossing (d : D) (b : ℕ → Bool) (N : ℕ) (d' : D) (b' : ℕ → Bool) (N' : ℕ) : ℤ :=
  S.period (S.flux d b N) d' b' N'

end flux

/-! ## The area form -/

section area

variable [Fintype D]

/-- Three times the sum over the triangles of `c ∧ g`. -/
def area (c g : D → R) : R := ∑ e, (c e * g (S.rot e) - c (S.rot e) * g e)

/-- The sum over the polygons around the vertices, for a potential `u` of a cochain. -/
def vertexArea (u g : D → R) : R := ∑ e, (u e + u (S.around e)) * g e

/-- `u` is a potential of `c` around every vertex. -/
def IsPotential (u c : D → M) : Prop := ∀ e, u (S.around e) = u e + c e

theorem sum_rot (F : D → M) : ∑ e, F (S.rot e) = ∑ e, F e :=
  Function.Bijective.sum_comp S.rot_bijective F

theorem sum_around (F : D → M) : ∑ e, F (S.around e) = ∑ e, F e :=
  Function.Bijective.sum_comp S.around_bijective F

theorem area_antisymm (c g : D → R) : S.area c g = -S.area g c := by
  rw [area, area, ← sum_neg_distrib]
  exact sum_congr rfl fun e _ => by ring

/-- A function whose sums around the vertices vanish has a potential. -/
theorem exists_isPotential {c : D → M}
    (hc : ∀ e, ∑ j ∈ range (Function.minimalPeriod S.around e), c (S.around^[j] e) = 0) :
    ∃ u, S.IsPotential u c := by
  have hw : ∀ (d : D) (b : ℕ → Bool) (j : ℕ), walk (fun _ : Bool => S.around) d b j =
      S.around^[j] d := by
    intro d b j
    induction j with
    | zero => rfl
    | succ j ih => rw [walk, ih, Function.iterate_succ_apply']
  obtain ⟨u, hu⟩ := exists_potential (a := fun _ : Bool => S.around) (f := fun _ => c)
    (fun _ => S.around_injective) (by
      intro d b N hN
      simp only [hw] at hN ⊢
      obtain ⟨k, rfl⟩ := (Function.isPeriodicPt_iff_minimalPeriod_dvd (f := S.around)).1 hN
      induction k with
      | zero => simp
      | succ k ih =>
        rw [mul_add, mul_one, sum_range_add, ih ?_, zero_add, ← hc d]
        · refine sum_congr rfl fun j _ => ?_
          rw [add_comm, Function.iterate_add_apply]
          congr 2
          exact Function.isPeriodicPt_iff_minimalPeriod_dvd.2 (dvd_mul_right _ _)
        · exact Function.isPeriodicPt_iff_minimalPeriod_dvd.2 (dvd_mul_right _ _))
  exact ⟨u, fun e => hu true e⟩

/-- The polygons do not depend on the potential. -/
theorem vertexArea_congr {u u' c g : D → R} (h : S.IsPotential u c) (h' : S.IsPotential u' c)
    (hg : S.IsClosed g) : S.vertexArea u g = S.vertexArea u' g := by
  obtain ⟨w, hw⟩ := S.exists_isPotential hg.vertex
  have key : ∑ e, (u e - u' e) * (w (S.around e) - w e) = 0 := by
    have := S.sum_around fun e => (u e - u' e) * w e
    simp only [h _, h' _, add_sub_add_right_eq_sub] at this
    simp only [mul_sub, sum_sub_distrib, this, sub_self]
  rw [← sub_eq_zero, vertexArea, vertexArea, ← sum_sub_distrib]
  rw [← mul_zero (2 : R), ← key, mul_sum]
  refine sum_congr rfl fun e _ => ?_
  rw [h, h', hw]
  ring

/-! ### Poincaré duality -/

variable [DecidableEq D]

private theorem sum_ind (a : D) (F : D → R) :
    ∑ e, ((if a = e then (1 : ℤ) else 0 : ℤ) : R) * F e = F a := by
  simp

private theorem sum_ind_rot (a : D) (F : D → R) :
    ∑ e, ((if a = S.rot e then (1 : ℤ) else 0 : ℤ) : R) * F e = F (S.rot (S.rot a)) := by
  rw [← S.sum_rot fun e => _, ← S.sum_rot fun e => _]
  simp only [S.rot_rot_rot]
  exact sum_ind a fun e => F (S.rot (S.rot e))

omit [Fintype D] [DecidableEq D] in
private theorem dual_aux {g : D → R} (hg : ∀ e, g e + g (S.rot e) + g (S.rot (S.rot e)) = 0)
    (b : Bool) (d : D) :
    (g (S.rot (S.exit b d)) - g (S.rot (S.rot (S.exit b d)))) -
      (g (S.rot d) - g (S.rot (S.rot d))) = 3 * S.arc g b d := by
  have := hg d
  cases b <;> simp only [exit, arc, sgn, Bool.not_true, Bool.not_false, if_true,
    Bool.false_eq_true, if_false, S.rot_rot_rot, one_smul, neg_smul]
  · linear_combination this
  · linear_combination -this

/-- **Poincaré duality, triangles.** -/
theorem area_flux {g : D → R} (hg : S.IsClosed g) (d : D) (b : ℕ → Bool) (N : ℕ) :
    S.area (fun e => (S.flux d b N e : R)) g = 3 * S.period g d b N := by
  rw [area, sum_sub_distrib, period, mul_sum]
  simp only [flux, Int.cast_sum, Int.cast_sub, sum_mul, sub_mul]
  rw [sum_comm, sum_comm (s := univ) (t := range N), ← sum_sub_distrib]
  refine sum_congr rfl fun j _ => ?_
  rw [sum_sub_distrib, sum_sub_distrib, sum_ind _ fun e => g (S.rot e),
    sum_ind _ fun e => g (S.rot e), S.sum_ind_rot, S.sum_ind_rot, ← S.dual_aux hg.tri]
  ring

omit [Fintype D] in
theorem isPotential_flux {d : D} {b : ℕ → Bool} {N : ℕ} (hN : walk S.move d b N = d) :
    S.IsPotential (fun e => S.flux d b N (S.rot (S.rot e))) (S.flux d b N) := fun e => by
  show S.flux d b N (S.rot (S.rot (S.rot (S.cross (S.rot e))))) = _
  rw [S.rot_rot_rot, S.flux_cross hN]
  linear_combination -S.flux_tri d b N e

/-- **Poincaré duality, vertices.** -/
theorem vertexArea_flux {g : D → R} (hg : S.IsClosed g) {d : D} {b : ℕ → Bool} {N : ℕ}
    (hN : walk S.move d b N = d) :
    S.vertexArea (fun e => (S.flux d b N (S.rot (S.rot e)) : R)) g = 3 * S.period g d b N := by
  have h := S.sum_rot fun e => (S.flux d b N (S.rot (S.rot e)) : R) * g e
  simp only [S.rot_rot_rot] at h
  rw [← S.area_flux hg d b N, area, vertexArea, sum_sub_distrib, h, ← sum_sub_distrib]
  refine sum_congr rfl fun e _ => ?_
  rw [around, S.rot_rot_rot, S.flux_cross hN]
  push_cast
  ring

end area

/-! ## The bilinear relation -/

section bilinear

variable [Fintype D]

/-- Twelve times the integral of `c ∧ g`, for a potential `u` of `c`. -/
def pairing (u c g : D → R) : R := S.area c g + 3 * S.vertexArea u g

/-- The difference of a function on the sides pairs to `0`. -/
theorem pairing_primitive {p c g : D → R} (hp : ∀ e, p (S.cross e) = p e)
    (hc : ∀ e, c e = p (S.rot (S.rot e)) - p (S.rot e)) (hg : S.IsClosed g) :
    S.IsPotential (fun e => -p (S.rot (S.rot e))) c ∧
      S.pairing (fun e => -p (S.rot (S.rot e))) c g = 0 := by
  have ha : ∀ e, p (S.rot (S.rot (S.around e))) = p (S.rot e) := fun e => by
    rw [around, S.rot_rot_rot, hp]
  refine ⟨fun e => by simp only [ha, hc]; ring, ?_⟩
  have h2 := S.sum_rot fun e => p e * g e
  have h4 := S.sum_rot fun e => p e * g (S.rot (S.rot e))
  have h6 := S.sum_rot fun e => p (S.rot e) * g e
  have h7 := S.sum_rot fun e => p (S.rot (S.rot e)) * g e
  have h8 : ∑ e, p e * (g e + g (S.rot e) + g (S.rot (S.rot e))) = 0 :=
    sum_eq_zero fun e _ => by rw [hg.tri, mul_zero]
  simp only [pairing, area, vertexArea, hc, ha, S.rot_rot_rot, mul_add, add_mul, sub_mul, neg_mul,
    sum_add_distrib, sum_sub_distrib, sum_neg_distrib] at h2 h4 h6 h7 h8 ⊢
  linear_combination h6 - h2 + 2 * h7 - 2 * h4 - 2 * h8

theorem pairing_antisymm {u w c g : D → R} (hu : S.IsPotential u c) (hw : S.IsPotential w g) :
    S.pairing u c g = -S.pairing w g c := by
  have h := S.sum_around fun e => u e * w e
  have h1 : S.vertexArea u g + S.vertexArea w c = 0 := by
    have : 2 * (∑ e, u (S.around e) * w (S.around e) - ∑ e, u e * w e) = 0 := by rw [h]; ring
    rw [← this, vertexArea, vertexArea, ← sum_add_distrib, ← sum_sub_distrib, mul_sum]
    refine sum_congr rfl fun e _ => ?_
    linear_combination (-(u e + u (S.around e))) * hw e - (w e + w (S.around e)) * hu e
  rw [pairing, pairing, S.area_antisymm c g]
  linear_combination 3 * h1

theorem pairing_add (u u' c c' g : D → R) :
    S.pairing (fun e => u e + u' e) (fun e => c e + c' e) g =
      S.pairing u c g + S.pairing u' c' g := by
  simp only [pairing, area, vertexArea, mul_sum, ← sum_add_distrib]
  exact sum_congr rfl fun _ _ => by ring

theorem pairing_mul (r : R) (u c g : D → R) :
    S.pairing (fun e => r * u e) (fun e => r * c e) g = r * S.pairing u c g := by
  simp only [pairing, area, vertexArea, mul_sum, ← sum_add_distrib]
  exact sum_congr rfl fun _ _ => by ring

theorem pairing_sum {ι : Type*} (s : Finset ι) (u c : ι → D → R) (g : D → R) :
    S.pairing (fun e => ∑ i ∈ s, u i e) (fun e => ∑ i ∈ s, c i e) g =
      ∑ i ∈ s, S.pairing (u i) (c i) g := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [pairing, area, vertexArea]
  | insert a s ha ih => simp only [sum_insert ha, pairing_add, ih]

theorem pairing_congr {u u' c g : D → R} (h : S.IsPotential u c) (h' : S.IsPotential u' c)
    (hg : S.IsClosed g) : S.pairing u c g = S.pairing u' c g := by
  rw [pairing, pairing, S.vertexArea_congr h h' hg]

/-- **Twice a closed cochain without periods is the difference of a function on the sides.** -/
theorem exists_primitive {c : D → M}
    (hc : ∀ d b N, walk S.move d b N = d → S.period c d b N = 0) :
    ∃ p : D → M, (∀ e, p (S.cross e) = p e) ∧
      ∀ e, 2 • c e = p (S.rot (S.rot e)) - p (S.rot e) := by
  obtain ⟨p, hp⟩ := exists_potential (a := S.move) (f := S.arc c) S.move_injective hc
  refine ⟨fun e => p e + p (S.cross e), fun e => by simp only [S.cross_cross, add_comm],
    fun e => ?_⟩
  have h1 := hp true (S.rot e)
  have h2 := hp false (S.rot (S.rot e))
  simp only [move, exit, arc, sgn, if_true, Bool.not_true, Bool.not_false, Bool.false_eq_true,
    if_false, S.rot_rot_rot, one_smul, neg_smul] at h1 h2
  dsimp only
  rw [h1, h2, two_nsmul]
  abel

/-- A closed normal curve on the surface. -/
structure Curve where
  /-- The first side of entry. -/
  start : D
  /-- The turns. -/
  turns : ℕ → Bool
  /-- The number of segments. -/
  length : ℕ
  closed : walk S.move start turns length = start

variable {S}

/-- The period of a cochain over a closed curve. -/
def Curve.eval (C : S.Curve) (c : D → M) : M := S.period c C.start C.turns C.length

omit [Fintype D] in
theorem Curve.eval_add (C : S.Curve) (c g : D → M) :
    C.eval (fun e => c e + g e) = C.eval c + C.eval g := by
  simp only [eval, period, arc, smul_add, sum_add_distrib]

omit [Fintype D] in
theorem Curve.eval_sum {ι : Type*} (s : Finset ι) (C : S.Curve) (c : ι → D → M) :
    C.eval (fun e => ∑ i ∈ s, c i e) = ∑ i ∈ s, C.eval (c i) := by
  simp only [eval, period, arc, smul_sum]
  exact sum_comm

omit [Fintype D] in
theorem Curve.eval_mul (C : S.Curve) (r : R) (c : D → R) :
    C.eval (fun e => r * c e) = r * C.eval c := by
  simp only [eval, period, arc, zsmul_eq_mul, mul_sum]
  exact sum_congr rfl fun _ _ => by ring

omit [Fintype D] in
theorem Curve.eval_cast (C : S.Curve) (c : D → ℤ) :
    C.eval (fun e => (c e : R)) = (C.eval c : ℤ) := by
  simp only [eval, period, arc, zsmul_eq_mul, smul_eq_mul, Int.cast_sum, Int.cast_mul]

variable [DecidableEq D]

/-- The flux of a closed curve. -/
def Curve.flux (C : S.Curve) : D → ℤ := S.flux C.start C.turns C.length

/-- **Twice the intersection number** `C · C'`. -/
def Curve.crossing (C C' : S.Curve) : ℤ := C'.eval C.flux

omit [Fintype D] in
theorem Curve.isPotential (C : S.Curve) :
    S.IsPotential (fun e => (C.flux (S.rot (S.rot e)) : R)) fun e => (C.flux e : R) := fun e => by
  have := congrArg (Int.cast (R := R)) (S.isPotential_flux C.closed e)
  rwa [Int.cast_add] at this

/-- **Poincaré duality.** -/
theorem Curve.pairing_flux (C : S.Curve) {g : D → R} (hg : S.IsClosed g) :
    S.pairing (fun e => (C.flux (S.rot (S.rot e)) : R)) (fun e => (C.flux e : R)) g =
      12 * C.eval g := by
  rw [pairing, Curve.eval]
  simp only [Curve.flux]
  rw [S.area_flux hg, S.vertexArea_flux hg C.closed]
  ring

omit [Fintype D] [DecidableEq D] in
theorem IsPotential.sum_iterate {u c : D → M} (h : S.IsPotential u c) (e : D) (k : ℕ) :
    u e + ∑ j ∈ range k, c (S.around^[j] e) = u (S.around^[k] e) := by
  induction k with
  | zero => simp
  | succ k ih => rw [sum_range_succ, ← add_assoc, ih, Function.iterate_succ_apply', h]

omit [Fintype D] in
theorem Curve.isClosed_flux (C : S.Curve) : S.IsClosed fun e => (C.flux e : R) where
  tri e := by
    have := congrArg (Int.cast (R := R)) (S.flux_tri C.start C.turns C.length e)
    rwa [Int.cast_add, Int.cast_add, Int.cast_zero] at this
  vertex e := by
    have := (C.isPotential (R := R)).sum_iterate e (Function.minimalPeriod S.around e)
    rw [Function.iterate_minimalPeriod] at this
    exact add_eq_left.1 this

/-- **The intersection number is antisymmetric.** -/
theorem Curve.crossing_antisymm (C C' : S.Curve) : C.crossing C' = -C'.crossing C := by
  have h1 := C.pairing_flux (R := ℤ) C'.isClosed_flux
  have h2 := C'.pairing_flux (R := ℤ) C.isClosed_flux
  have h3 := S.pairing_antisymm (C.isPotential (R := ℤ)) (C'.isPotential (R := ℤ))
  rw [h1, h2, ← mul_neg] at h3
  have h4 := mul_left_cancel₀ (a := (12 : ℤ)) (by decide) h3
  simp only [Int.cast_id] at h4
  rw [Curve.crossing, Curve.crossing, h4, neg_neg]

/-- **Curves that form a symplectic basis** of the homology with coefficients in `R`: a closed
cochain without periods over them has no periods, and `l j · m j = 1`, with the other intersection
numbers `0` (`crossing` is twice the intersection number). -/
structure IsSymplecticBasis (R : Type*) [CommRing R] {ι : Type*} (l m : ι → S.Curve) : Prop where
  span : ∀ c : D → R, S.IsClosed c → (∀ j, (l j).eval c = 0) → (∀ j, (m j).eval c = 0) →
    ∀ C : S.Curve, C.eval c = 0
  self : ∀ j, (l j).crossing (m j) = 2
  other : ∀ i j, i ≠ j → (l i).crossing (m j) = 0
  ll : ∀ i j, (l i).crossing (l j) = 0
  mm : ∀ i j, (m i).crossing (m j) = 0

omit [Fintype D] [DecidableEq D] in
theorem IsClosed.add {c g : D → M} (hc : S.IsClosed c) (hg : S.IsClosed g) :
    S.IsClosed fun e => c e + g e where
  tri e := by
    refine Eq.trans ?_ ((congrArg₂ (· + ·) (hc.tri e) (hg.tri e)).trans (add_zero 0))
    dsimp only
    abel
  vertex e := by simp only [sum_add_distrib, hc.vertex, hg.vertex, add_zero]

omit [Fintype D] [DecidableEq D] in
theorem IsClosed.mul {c : D → R} (hc : S.IsClosed c) (r : R) : S.IsClosed fun e => r * c e where
  tri e := by rw [← mul_add, ← mul_add, hc.tri, mul_zero]
  vertex e := by rw [← mul_sum, hc.vertex, mul_zero]

omit [Fintype D] [DecidableEq D] in
theorem IsClosed.sum {ι : Type*} (s : Finset ι) {c : ι → D → M} (hc : ∀ i, S.IsClosed (c i)) :
    S.IsClosed fun e => ∑ i ∈ s, c i e where
  tri e := by
    simp only [← sum_add_distrib, (hc _).tri, sum_const_zero]
  vertex e := by
    rw [sum_comm]
    simp only [(hc _).vertex, sum_const_zero]

/-- **Riemann's bilinear relation**, with the numerical factors cleared. -/
theorem IsSymplecticBasis.bilinear {ι : Type*} [Fintype ι] {l m : ι → S.Curve}
    (hB : IsSymplecticBasis R l m) {u c g : D → R} (hu : S.IsPotential u c) (hc : S.IsClosed c)
    (hg : S.IsClosed g) :
    4 * S.pairing u c g =
      24 * ∑ j, ((m j).eval c * (l j).eval g - (l j).eval c * (m j).eval g) := by
  classical
  -- the closed cochain without periods
  let k : ι → D → R := fun j e => -(m j).eval c * ((l j).flux e : R) + (l j).eval c * ((m j).flux e : R)
  let h : D → R := fun e => 2 * c e + ∑ j, k j e
  let v : D → R := fun e => 2 * u e + ∑ j, (-(m j).eval c * ((l j).flux (S.rot (S.rot e)) : R) +
    (l j).eval c * ((m j).flux (S.rot (S.rot e)) : R))
  have hcl : S.IsClosed h :=
    (hc.mul 2).add (IsClosed.sum _ fun j => ((l j).isClosed_flux.mul _).add
      ((m j).isClosed_flux.mul _))
  have hv : S.IsPotential v h := fun e => by
    simp only [v, h, k, hu e, (l _).isPotential (R := R) e, (m _).isPotential (R := R) e]
    rw [mul_add, add_add_add_comm, ← sum_add_distrib]
    congr 1
    exact sum_congr rfl fun j _ => by ring
  have hev : ∀ C : S.Curve, C.eval h = 2 * C.eval c + ∑ j, (-(m j).eval c *
      (((l j).crossing C : ℤ) : R) + (l j).eval c * (((m j).crossing C : ℤ) : R)) := fun C => by
    simp only [h, k, C.eval_add, C.eval_sum, C.eval_mul, C.eval_cast, Curve.crossing]
  have hz : ∀ C : S.Curve, C.eval h = 0 := by
    refine hB.span h hcl (fun j => ?_) fun j => ?_
    · rw [hev, sum_eq_single j]
      · rw [hB.ll, (m j).crossing_antisymm, hB.self]
        push_cast
        ring
      · intro i _ hi
        rw [hB.ll, (m i).crossing_antisymm, hB.other j i hi.symm]
        push_cast
        ring
      · simp
    · rw [hev, sum_eq_single j]
      · rw [hB.mm, hB.self]
        push_cast
        ring
      · intro i _ hi
        rw [hB.mm, hB.other i j hi]
        push_cast
        ring
      · simp
  obtain ⟨p, hp, hd⟩ := S.exists_primitive (c := h) fun d b N hN => hz ⟨d, b, N, hN⟩
  have h2 : S.IsPotential (fun e => 2 * v e) fun e => 2 • h e := fun e => by
    simp only [hv e, two_nsmul]
    ring
  obtain ⟨h3, h4⟩ := S.pairing_primitive (g := g) hp hd hg
  rw [S.pairing_congr h3 h2 hg] at h4
  have h5 : S.pairing (fun e => 2 * v e) (fun e => 2 • h e) g = 4 * S.pairing u c g +
      2 * ∑ j, (-(m j).eval c * (12 * (l j).eval g) + (l j).eval c * (12 * (m j).eval g)) := by
    simp only [← Curve.pairing_flux _ hg, ← pairing_mul, ← pairing_add, ← pairing_sum, v, h, k,
      nsmul_eq_mul, Nat.cast_ofNat]
    simp only [pairing_mul, pairing_add, pairing_sum]
    ring
  rw [h5] at h4
  rw [mul_sum] at h4 ⊢
  rw [← sub_eq_zero, ← h4, sub_eq_add_neg, ← sum_neg_distrib]
  congr 1
  exact sum_congr rfl fun j _ => by ring

end bilinear

end Sides

end QOU.Core.AngledGluing
