import QOU.PreTranscription.T0FiniteOrbitPower
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# QOU.MassTheory.BranchStabiliserFiniteOrder — a Möbius map preserving three points has finite order

Bean `qou-ei4q` (wall W1, `qou-d8de`) needs the following step, which until now was
written out in prose only (`docs/audits/2026-09-08-w1-palindromic-involution-lifts-and-is-elliptic.md`,
"Not formalised, prose only"). A base automorphism of `ℙ¹` that preserves the six
branch points `B` of the colour spectral curve `Σ` has **finite order**, so no such
automorphism supplies the infinite-order q-shift `z ↦ q·z`.

Everything is stated over a commutative ring `R` without zero divisors (`[IsDomain R]`),
ring first (`qou-lean-rules` §7c); over a field it is the classical statement.

* **The projective line** `ProjLine R` is the set of nonzero pairs `(x, y) ∈ R × R` up to
  proportionality, `(x, y) ∼ (x', y')` iff `x y' = x' y`. Over a domain this relation is
  transitive, and its classes are the points of `ℙ¹` of the fraction field of `R`, each
  written with coordinates in `R`. Over a field it is `ℙ¹(K)`. The finite point `c ∈ R`
  is the class of `(c, 1)`.
* **Möbius maps** are four-tuples `(a, b, c, d)` acting by `(x, y) ↦ (a x + b y, c x + d y)`,
  i.e. `z ↦ (a z + b)/(c z + d)`. They form a monoid `Mobius R` under composition, and its
  units are exactly the four-tuples with unit determinant `a d - b c` (`isUnit_det`,
  `ofDet`). The units act on `ProjLine R`.

The argument has two steps.

1. **Three fixed points force a scalar** (`isScalar_of_three_fixed`). A Möbius map fixes the
   finite point `c` exactly when `c` is a root of `γ c² + (δ - α) c - β`. Subtracting the
   equations at two distinct roots and cancelling the nonzero difference (no zero divisors)
   leaves a linear relation; doing it twice and comparing kills `γ`, then `δ - α`, then `β`.
   So the map is `(α, 0, 0, α)`, which acts as the identity (`smul_eq_self_of_isScalar`).
2. **Preserving a finite set gives finite order**: the pure group-action step
   `QOU.PreTranscription.T0FiniteOrbitPower.exists_pow_fix_of_mapsTo` (stage `T0`): a power
   `g ^ N`, `N > 0`, fixes every point of the set; with three distinct finite points
   step 1 makes `g ^ N` act as the identity.

The corollary (`no_finite_invariant_set_of_dilation`) is the q-shift statement: for a unit
`q`, the dilation `z ↦ q·z` preserves no finite set containing three distinct finite points
unless `q` is a root of unity. In particular this holds for any unit `q > 1` of an ordered
commutative ring (`no_finite_invariant_set_of_one_lt`). #6769 (`DilationBranchLocusRigidity`)
proved the dilation case for the specific sextic `B`; this file proves the general
structural fact behind the W1 prune, for every base automorphism and every finite `B` with
at least three finite points.

**Field case.** Every field `K` is a domain, so all statements apply to `R = K`. There the
proportionality classes of nonzero pairs are the points of `ℙ¹(K)`, the units of
`Mobius K` are the invertible two-by-two coefficient tuples acting by fractional linear
maps, and the conclusions read: a Möbius map fixing three distinct finite points is scalar;
a Möbius map preserving a finite set with three distinct finite points has a power that is
the identity on `ℙ¹(K)`; `z ↦ q z` preserves no such set unless `q` is a root of unity.

Scope: this does not construct `D_q` and says nothing about q-difference structures
that do not come from a base automorphism. The bound "order ≤ 6" in the audit is not
formalised; finiteness is.
-/

set_option autoImplicit false

namespace QOU.MassTheory.BranchStabiliserFiniteOrder

/-- A Möbius map `z ↦ (a z + b)/(c z + d)`, recorded by its four coefficients. -/
@[ext] structure Mobius (R : Type*) where
  /-- coefficient of `x` in the first coordinate -/
  a : R
  /-- coefficient of `y` in the first coordinate -/
  b : R
  /-- coefficient of `x` in the second coordinate -/
  c : R
  /-- coefficient of `y` in the second coordinate -/
  d : R

namespace Mobius

variable {R : Type*} [CommRing R]

/-- Composition of Möbius maps: `(g * h) v = g (h v)`. -/
instance : Mul (Mobius R) :=
  ⟨fun g h => ⟨g.a * h.a + g.b * h.c, g.a * h.b + g.b * h.d,
    g.c * h.a + g.d * h.c, g.c * h.b + g.d * h.d⟩⟩

/-- The identity map `z ↦ z`. -/
instance : One (Mobius R) := ⟨⟨1, 0, 0, 1⟩⟩

@[simp] theorem mul_a (g h : Mobius R) : (g * h).a = g.a * h.a + g.b * h.c := rfl
@[simp] theorem mul_b (g h : Mobius R) : (g * h).b = g.a * h.b + g.b * h.d := rfl
@[simp] theorem mul_c (g h : Mobius R) : (g * h).c = g.c * h.a + g.d * h.c := rfl
@[simp] theorem mul_d (g h : Mobius R) : (g * h).d = g.c * h.b + g.d * h.d := rfl
@[simp] theorem one_a : (1 : Mobius R).a = 1 := rfl
@[simp] theorem one_b : (1 : Mobius R).b = 0 := rfl
@[simp] theorem one_c : (1 : Mobius R).c = 0 := rfl
@[simp] theorem one_d : (1 : Mobius R).d = 1 := rfl

instance : Monoid (Mobius R) where
  mul_assoc g h k := by ext <;> simp <;> ring
  one_mul g := by ext <;> simp
  mul_one g := by ext <;> simp

/-- The determinant `a d - b c`. -/
def det (g : Mobius R) : R := g.a * g.d - g.b * g.c

theorem det_mul (g h : Mobius R) : (g * h).det = g.det * h.det := by
  simp only [det, mul_a, mul_b, mul_c, mul_d]; ring

theorem det_one : (1 : Mobius R).det = 1 := by simp [det]

/-- An invertible Möbius map has unit determinant. -/
theorem isUnit_det (g : (Mobius R)ˣ) : IsUnit (g : Mobius R).det :=
  ⟨⟨(g : Mobius R).det, (↑g⁻¹ : Mobius R).det,
    by rw [← det_mul, g.mul_inv, det_one], by rw [← det_mul, g.inv_mul, det_one]⟩, rfl⟩

/-- A four-tuple with unit determinant is an invertible Möbius map; its inverse is
`det⁻¹ · (d, -b, -c, a)`. -/
noncomputable def ofDet (g : Mobius R) (h : IsUnit g.det) : (Mobius R)ˣ where
  val := g
  inv := ⟨↑h.unit⁻¹ * g.d, -(↑h.unit⁻¹ * g.b), -(↑h.unit⁻¹ * g.c), ↑h.unit⁻¹ * g.a⟩
  val_inv := by
    have hu : g.det * ↑h.unit⁻¹ = 1 := h.mul_val_inv
    unfold det at hu
    generalize (↑h.unit⁻¹ : R) = ui at hu ⊢
    ext <;> simp <;> first | ring1 | linear_combination hu
  inv_val := by
    have hu : g.det * ↑h.unit⁻¹ = 1 := h.mul_val_inv
    unfold det at hu
    generalize (↑h.unit⁻¹ : R) = ui at hu ⊢
    ext <;> simp <;> first | ring1 | linear_combination hu

@[simp] theorem ofDet_val (g : Mobius R) (h : IsUnit g.det) : (ofDet g h : Mobius R) = g := rfl

/-- The action on coordinate pairs, `(x, y) ↦ (a x + b y, c x + d y)`. -/
def act (g : Mobius R) (v : R × R) : R × R := (g.a * v.1 + g.b * v.2, g.c * v.1 + g.d * v.2)

theorem act_mul (g h : Mobius R) (v : R × R) : act (g * h) v = act g (act h v) := by
  simp only [act, mul_a, mul_b, mul_c, mul_d, Prod.mk.injEq]; constructor <;> ring

theorem act_one (v : R × R) : act (1 : Mobius R) v = v := by
  simp [act]

theorem act_zero (g : Mobius R) : act g 0 = 0 := by
  simp [act]

/-- An invertible Möbius map sends nonzero pairs to nonzero pairs. -/
theorem act_ne_zero (g : (Mobius R)ˣ) {v : R × R} (hv : v ≠ 0) : act (g : Mobius R) v ≠ 0 := by
  intro h0
  apply hv
  have := act_mul (↑g⁻¹ : Mobius R) (g : Mobius R) v
  rwa [g.inv_mul, act_one, h0, act_zero] at this

/-- Möbius maps respect proportionality: `act g` multiplies `x y' - x' y` by `det g`. -/
theorem act_rel (g : Mobius R) {v w : R × R} (h : v.1 * w.2 = w.1 * v.2) :
    (act g v).1 * (act g w).2 = (act g w).1 * (act g v).2 := by
  simp only [act]; linear_combination (g.a * g.d - g.b * g.c) * h

/-- The scalar maps `(α, 0, 0, α)`. -/
def IsScalar (g : Mobius R) : Prop := g.b = 0 ∧ g.c = 0 ∧ g.a = g.d

end Mobius

open Mobius

section ProjLine

variable (R : Type*) [CommRing R] [IsDomain R]

/-- Nonzero coordinate pairs. -/
abbrev NonzeroPair := {v : R × R // v ≠ 0}

variable {R} in
/-- Proportionality is transitive through a nonzero middle pair, since `R` has no zero
divisors: `y' (x y'' - x'' y) = 0` and `x' (x y'' - x'' y) = 0`. -/
theorem prop_trans {x y x' y' x'' y'' : R} (hw : (x', y') ≠ 0) (h1 : x * y' = x' * y)
    (h2 : x' * y'' = x'' * y') : x * y'' = x'' * y := by
  have ey : y' * (x * y'' - x'' * y) = 0 := by linear_combination y'' * h1 + y * h2
  have ex : x' * (x * y'' - x'' * y) = 0 := by linear_combination x * h2 + x'' * h1
  by_contra hne
  have hne' : x * y'' - x'' * y ≠ 0 := sub_ne_zero.mpr hne
  apply hw
  ext
  · exact (mul_eq_zero.mp ex).resolve_right hne'
  · exact (mul_eq_zero.mp ey).resolve_right hne'

/-- Proportionality of nonzero pairs, `(x, y) ∼ (x', y')` iff `x y' = x' y`; an equivalence
relation because `R` has no zero divisors. -/
def projSetoid : Setoid (NonzeroPair R) where
  r v w := v.1.1 * w.1.2 = w.1.1 * v.1.2
  iseqv := by
    exact ⟨fun _ => rfl, fun h => h.symm, fun {_ w _} h1 h2 => prop_trans w.2 h1 h2⟩

/-- The projective line over `R`: nonzero pairs up to proportionality. Over a field `K`
it is `ℙ¹(K)`. -/
def ProjLine := Quotient (projSetoid R)

variable {R}

/-- The class of a nonzero pair. -/
def mk (v : NonzeroPair R) : ProjLine R := Quotient.mk (projSetoid R) v

theorem mk_eq_mk_iff {v w : NonzeroPair R} : mk v = mk w ↔ v.1.1 * w.1.2 = w.1.1 * v.1.2 :=
  ⟨fun h => Quotient.exact h, fun h => Quotient.sound h⟩

theorem ProjLine.ind {p : ProjLine R → Prop} (h : ∀ v, p (mk v)) (x : ProjLine R) : p x :=
  Quotient.ind h x

/-- The finite point `c`, the class of `(c, 1)`. -/
def finite (c : R) : ProjLine R :=
  mk ⟨(c, 1), fun h => one_ne_zero (congrArg Prod.snd h)⟩

theorem finite_inj {c c' : R} : finite c = finite c' ↔ c = c' := by
  unfold finite
  rw [mk_eq_mk_iff]
  simp

/-- An invertible Möbius map acting on a nonzero pair. -/
def smulPair (g : (Mobius R)ˣ) (v : NonzeroPair R) : NonzeroPair R :=
  ⟨act (g : Mobius R) v.1, act_ne_zero g v.2⟩

instance : MulAction (Mobius R)ˣ (ProjLine R) where
  smul g := Quotient.map (smulPair g) (fun _ _ h => act_rel (g : Mobius R) h)
  one_smul x := by
    induction x using Quotient.ind with
    | _ v =>
      change Quotient.mk _ (smulPair 1 v) = Quotient.mk _ v
      congr 1; exact Subtype.ext (by simp [smulPair, act_one])
  mul_smul g h x := by
    induction x using Quotient.ind with
    | _ v =>
      change Quotient.mk _ (smulPair (g * h) v) = Quotient.mk _ (smulPair g (smulPair h v))
      congr 1; exact Subtype.ext (by simp [smulPair, act_mul])

theorem smul_mk (g : (Mobius R)ˣ) (v : NonzeroPair R) : g • mk v = mk (smulPair g v) := rfl

/-- `g` fixes the finite point `c` iff `a c + b = c (γ c + δ)`. -/
theorem smul_finite_eq_iff (g : (Mobius R)ˣ) (c : R) :
    g • finite c = finite c ↔
      (g : Mobius R).a * c + (g : Mobius R).b = c * ((g : Mobius R).c * c + (g : Mobius R).d) := by
  unfold finite
  rw [smul_mk, mk_eq_mk_iff]
  simp [smulPair, act]

end ProjLine

variable {R : Type*} [CommRing R] [IsDomain R]

/-- **Three fixed points force a scalar.** An invertible Möbius map fixing three distinct
finite points of `ProjLine R` is scalar. -/
theorem isScalar_of_three_fixed (g : (Mobius R)ˣ) {c₁ c₂ c₃ : R}
    (h12 : c₁ ≠ c₂) (h13 : c₁ ≠ c₃) (h23 : c₂ ≠ c₃)
    (f1 : g • finite c₁ = finite c₁) (f2 : g • finite c₂ = finite c₂)
    (f3 : g • finite c₃ = finite c₃) :
    (g : Mobius R).IsScalar := by
  rw [smul_finite_eq_iff] at f1 f2 f3
  set α := (g : Mobius R).a
  set β := (g : Mobius R).b
  set γ := (g : Mobius R).c
  set δ := (g : Mobius R).d
  have e12 : (c₁ - c₂) * (γ * (c₁ + c₂) + δ - α) = 0 := by linear_combination f2 - f1
  have e13 : (c₁ - c₃) * (γ * (c₁ + c₃) + δ - α) = 0 := by linear_combination f3 - f1
  have k12 := (mul_eq_zero.mp e12).resolve_left (sub_ne_zero.mpr h12)
  have k13 := (mul_eq_zero.mp e13).resolve_left (sub_ne_zero.mpr h13)
  have hγ' : γ * (c₂ - c₃) = 0 := by linear_combination k12 - k13
  have hγ : γ = 0 := (mul_eq_zero.mp hγ').resolve_right (sub_ne_zero.mpr h23)
  have hδ : α = δ := by linear_combination -k12 + (c₁ + c₂) * hγ
  refine ⟨?_, hγ, hδ⟩
  linear_combination f1 - c₁ * hδ + c₁ ^ 2 * hγ

/-- A scalar Möbius map acts as the identity on `ProjLine R`. -/
theorem smul_eq_self_of_isScalar (g : (Mobius R)ˣ) (hg : (g : Mobius R).IsScalar)
    (x : ProjLine R) : g • x = x := by
  obtain ⟨hb, hc, had⟩ := hg
  induction x using ProjLine.ind with
  | _ v =>
    rw [smul_mk, mk_eq_mk_iff]
    simp only [smulPair, act, hb, hc, had]; ring

/-- **Preserving a finite set gives finite order** (the stage-`T0` group-action step,
specialised to Möbius maps on `ProjLine R`). -/
theorem exists_pow_fix_of_mapsTo (g : (Mobius R)ˣ) (S : Finset (ProjLine R))
    (hS : ∀ x ∈ S, g • x ∈ S) :
    ∃ N : ℕ, 0 < N ∧ ∀ x ∈ S, (g ^ N) • x = x :=
  QOU.PreTranscription.T0FiniteOrbitPower.exists_pow_fix_of_mapsTo g S hS

/-- **Main theorem.** An invertible Möbius map preserving a finite set that contains three
distinct finite points has finite order on `ProjLine R`: some positive power of it is the
identity. -/
theorem exists_pow_eq_id_of_mapsTo (g : (Mobius R)ˣ) (S : Finset (ProjLine R))
    (hS : ∀ x ∈ S, g • x ∈ S) {c₁ c₂ c₃ : R}
    (h12 : c₁ ≠ c₂) (h13 : c₁ ≠ c₃) (h23 : c₂ ≠ c₃)
    (m1 : finite c₁ ∈ S) (m2 : finite c₂ ∈ S) (m3 : finite c₃ ∈ S) :
    ∃ N : ℕ, 0 < N ∧ ∀ x : ProjLine R, (g ^ N) • x = x := by
  obtain ⟨N, hN, hfix⟩ := exists_pow_fix_of_mapsTo g S hS
  exact ⟨N, hN, smul_eq_self_of_isScalar _
    (isScalar_of_three_fixed _ h12 h13 h23 (hfix _ m1) (hfix _ m2) (hfix _ m3))⟩

/-- The dilation `z ↦ q·z` for a unit `q`, the coefficient tuple `(q, 0, 0, 1)`. -/
def dilation (q : Rˣ) : (Mobius R)ˣ where
  val := ⟨q, 0, 0, 1⟩
  inv := ⟨↑q⁻¹, 0, 0, 1⟩
  val_inv := by ext <;> simp
  inv_val := by ext <;> simp

theorem dilation_pow_smul_coe (q : Rˣ) (n : ℕ) (c : R) :
    (dilation q ^ n) • finite c = finite ((q : R) ^ n * c) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', mul_smul, ih]
    unfold finite
    rw [smul_mk, mk_eq_mk_iff]
    simp [smulPair, act, dilation, pow_succ', mul_assoc]

/-- **The q-shift corollary.** If no positive power of the unit `q` is 1, the dilation
`z ↦ q·z` preserves no finite subset of `ProjLine R` that contains three distinct finite
points. -/
theorem no_finite_invariant_set_of_dilation (q : Rˣ)
    (hroot : ∀ n : ℕ, 0 < n → (q : R) ^ n ≠ 1) (S : Finset (ProjLine R)) {c₁ c₂ c₃ : R}
    (h12 : c₁ ≠ c₂) (h13 : c₁ ≠ c₃) (h23 : c₂ ≠ c₃)
    (m1 : finite c₁ ∈ S) (m2 : finite c₂ ∈ S) (m3 : finite c₃ ∈ S) :
    ¬ ∀ x ∈ S, dilation q • x ∈ S := by
  intro hS
  obtain ⟨N, hN, hid⟩ := exists_pow_eq_id_of_mapsTo _ S hS h12 h13 h23 m1 m2 m3
  apply hroot N hN
  have h1 := hid (finite 1)
  rw [dilation_pow_smul_coe, finite_inj] at h1
  simpa using h1

/-- For a unit `q > 1` of an ordered commutative ring, the dilation `z ↦ q·z` preserves no
finite subset of `ProjLine L` containing three distinct finite points. -/
theorem no_finite_invariant_set_of_one_lt {L : Type*} [CommRing L] [LinearOrder L]
    [IsStrictOrderedRing L] (q : Lˣ) (hq : 1 < (q : L)) (S : Finset (ProjLine L))
    {c₁ c₂ c₃ : L} (h12 : c₁ ≠ c₂) (h13 : c₁ ≠ c₃) (h23 : c₂ ≠ c₃)
    (m1 : finite c₁ ∈ S) (m2 : finite c₂ ∈ S) (m3 : finite c₃ ∈ S) :
    ¬ ∀ x ∈ S, dilation q • x ∈ S :=
  no_finite_invariant_set_of_dilation q
    (fun _ hn => (one_lt_pow₀ hq hn.ne').ne') S h12 h13 h23 m1 m2 m3

end QOU.MassTheory.BranchStabiliserFiniteOrder
