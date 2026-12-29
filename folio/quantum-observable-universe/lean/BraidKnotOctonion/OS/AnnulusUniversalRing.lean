/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.HadjiMortonRing
import Mathlib.RingTheory.AdjoinRoot

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The universal coefficient ring of the Homfly skein

The Homfly skein needs units `s`, `v` and an element `δ` with `(s - s⁻¹) δ = v⁻¹ - v`. As
`v ^ 2 + (s - s⁻¹) δ v - 1 = 0`, the universal ring with these elements is `B[v] / (v ^ 2 + (s - s⁻¹) δ v - 1)` over
`B = ℤ[s, s⁻¹, δ]`; it is free of rank two over `B`. Here a monoid `D` of polynomials in `s` is inverted too, `s ∈ D`.

* `UR.lift`: `UR D` maps to every commutative ring with `s`, `v`, `δ` in which the elements of `D` are invertible;
* `UR.separate`: an element that is not zero stays non-zero for `s ↦ s`, `v ↦ s ^ (2 m)` with arbitrarily large `m`.

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, §1
-/

namespace QOU.OrientedSkein.OS

open Polynomial QOU.OrientedSkein.AnnulusRow _root_.MathlibExt.MurphySeries

noncomputable section

universe r

variable (D : Submonoid ℤ[X])

/-- the ring `ℤ[s, δ]` with `D` inverted -/
abbrev UB : Type := Localization (D.map (C : ℤ[X] →+* ℤ[X][X]))

/-- `D` contains `s`, and its elements divide products of `s` and `s ^ (2 r) - 1` -/
structure Dens : Prop where
  X_mem : X ∈ D
  dvd : ∀ d ∈ D, ∃ e, C (d * e) ∈ den ℤ

variable {D} (hD : Dens D)

namespace UB

theorem unit_of_mem {d : ℤ[X]} (hd : d ∈ D) : IsUnit (algebraMap ℤ[X][X] (UB D) (C d)) :=
  IsLocalization.map_units (UB D) (⟨C d, Submonoid.mem_map_of_mem _ hd⟩ : D.map (C : ℤ[X] →+* ℤ[X][X]))

/-- the unit `s` -/
def s : (UB D)ˣ := (unit_of_mem hD.X_mem).unit

theorem val_s : ((s hD : (UB D)ˣ) : UB D) = algebraMap ℤ[X][X] (UB D) (C X) := rfl

variable (D) in
/-- the element `δ` -/
def d : UB D := algebraMap ℤ[X][X] (UB D) X

theorem zero_notMem (hD : Dens D) : (0 : ℤ[X]) ∉ D := fun h => by
  obtain ⟨e, he⟩ := hD.dvd 0 h
  have := ev2_unit (k := ℤ) 0 ⟨_, he⟩
  simp at this

theorem le_nzd (hD : Dens D) : D.map (C : ℤ[X] →+* ℤ[X][X]) ≤ nonZeroDivisors ℤ[X][X] := by
  rintro _ ⟨d, hd, rfl⟩
  refine mem_nonZeroDivisors_of_ne_zero fun h => zero_notMem hD ?_
  have : d = 0 := C_eq_zero.1 h
  exact this ▸ hd

theorem isDomain (hD : Dens D) : IsDomain (UB D) := IsLocalization.isDomain_localization (le_nzd hD)

theorem inj (hD : Dens D) : Function.Injective (algebraMap ℤ[X][X] (UB D)) := IsLocalization.injective _ (le_nzd hD)

end UB

/-- the equation of `v` -/
def vpoly : (UB D)[X] := X ^ 2 + C (((UB.s hD : (UB D)ˣ) - ((UB.s hD)⁻¹ : (UB D)ˣ) : UB D) * UB.d D) * X - 1

/-- **The universal ring** -/
abbrev UR : Type := AdjoinRoot (vpoly hD)

theorem vpoly_monic : (vpoly hD).Monic := by unfold vpoly; monicity!

namespace UR

theorem root_eq : AdjoinRoot.root (vpoly hD) ^ 2 +
    AdjoinRoot.of (vpoly hD) (((UB.s hD : (UB D)ˣ) - ((UB.s hD)⁻¹ : (UB D)ˣ) : UB D) * UB.d D) *
      AdjoinRoot.root (vpoly hD) - 1 = 0 := by
  have h {S : Type} [CommRing S] (φ : UB D →+* S) (x : S) : (vpoly hD).eval₂ φ x =
      x ^ 2 + φ (((UB.s hD : (UB D)ˣ) - ((UB.s hD)⁻¹ : (UB D)ˣ) : UB D) * UB.d D) * x - 1 := by
    simp [vpoly]
  exact (h _ _).symm.trans (AdjoinRoot.eval₂_root (vpoly hD))

/-- the unit `s` -/
def s : (UR hD)ˣ := Units.map (AdjoinRoot.of (vpoly hD)).toMonoidHom (UB.s hD)

/-- the element `δ` -/
def d : UR hD := AdjoinRoot.of (vpoly hD) (UB.d D)

/-- the unit `v` -/
def v : (UR hD)ˣ where
  val := AdjoinRoot.root (vpoly hD)
  inv := AdjoinRoot.root (vpoly hD) + AdjoinRoot.of (vpoly hD) (((UB.s hD : (UB D)ˣ) - ((UB.s hD)⁻¹ : (UB D)ˣ) : UB D) * UB.d D)
  val_inv := by linear_combination root_eq hD
  inv_val := by linear_combination root_eq hD

theorem rel : ((s hD : UR hD) - (((s hD)⁻¹ : (UR hD)ˣ) : UR hD)) * d hD = (((v hD)⁻¹ : (UR hD)ˣ) : UR hD) - v hD := by
  change (AdjoinRoot.of (vpoly hD) (UB.s hD : (UB D)ˣ) - AdjoinRoot.of (vpoly hD) ((UB.s hD)⁻¹ : (UB D)ˣ)) *
    AdjoinRoot.of (vpoly hD) (UB.d D) = (AdjoinRoot.root (vpoly hD) + AdjoinRoot.of (vpoly hD) _) - AdjoinRoot.root (vpoly hD)
  rw [map_mul, map_sub]; ring

section lift

variable {R : Type r} [CommRing R] {s' v' : Rˣ} {δ' : R}

/-- **The universal property** -/
theorem lift (hδ : ((s' : R) - ((s'⁻¹ : Rˣ) : R)) * δ' = ((v'⁻¹ : Rˣ) : R) - v')
    (hu : ∀ d ∈ D, IsUnit (eval₂ (Int.castRingHom R) (s' : R) d)) :
    ∃ ψ : UR hD →+* R, ψ (s hD) = s' ∧ ψ (v hD) = v' ∧ ψ (d hD) = δ' := by
  let φ : ℤ[X][X] →+* R := eval₂RingHom (eval₂RingHom (Int.castRingHom R) (s' : R)) δ'
  have hφ : ∀ y : D.map (C : ℤ[X] →+* ℤ[X][X]), IsUnit (φ y) := by
    rintro ⟨_, d, hd, rfl⟩
    simpa [φ] using hu d hd
  let β : UB D →+* R := IsLocalization.lift hφ
  have h1 : β (UB.s hD : (UB D)ˣ) = s' := by
    rw [UB.val_s]; exact (IsLocalization.lift_eq hφ _).trans (by simp [φ])
  have h1' : β ((UB.s hD)⁻¹ : (UB D)ˣ) = ((s'⁻¹ : Rˣ) : R) := by
    have : Units.map β.toMonoidHom (UB.s hD) = s' := Units.ext h1
    rw [← this, ← map_inv]; rfl
  have h2 : β (UB.d D) = δ' := (IsLocalization.lift_eq hφ _).trans (by simp [φ])
  refine ⟨AdjoinRoot.lift β (v' : R) ?_, (AdjoinRoot.lift_of _).trans h1, AdjoinRoot.lift_root _, (AdjoinRoot.lift_of _).trans h2⟩
  rw [vpoly, eval₂_sub, eval₂_add, eval₂_mul, eval₂_pow, eval₂_X, eval₂_C, eval₂_one, map_mul, map_sub, h1, h1', h2, hδ]
  linear_combination v'.inv_mul

end lift

/-- polynomials in `s` and `v` -/
def io : ℤ[X][X] →+* UR hD :=
  eval₂RingHom (((AdjoinRoot.of (vpoly hD)).comp (algebraMap ℤ[X][X] (UB D))).comp C) (v hD : UR hD)

theorem io_C (p : ℤ[X]) : io hD (C p) = AdjoinRoot.of (vpoly hD) (algebraMap ℤ[X][X] (UB D) (C p)) := by simp [io]
theorem io_X : io hD X = v hD := by simp [io]
theorem io_s : io hD (C X) = s hD := io_C hD X

theorem io_cancel {y : ℤ[X][X]} (hy : y ∈ den ℤ) : ∀ x : UR hD, io hD y * x = 0 → x = 0 := by
  induction hy using Submonoid.closure_induction with
  | mem y hy =>
    intro x hx
    rcases hy with (rfl | rfl) | ⟨r, rfl⟩
    · rw [io_s] at hx; exact (s hD).isUnit.mul_right_eq_zero.1 hx
    · rw [io_X] at hx; exact (v hD).isUnit.mul_right_eq_zero.1 hx
    · beta_reduce at hx
      rw [io_C] at hx
      haveI := UB.isDomain hD
      haveI := (vpoly_monic hD).free_adjoinRoot
      have h0 : algebraMap ℤ[X][X] (UB D) (C (X ^ (2 * (r + 1)) - 1)) ≠ 0 := fun h => by
        have h1 := C_eq_zero.1 (UB.inj hD (h.trans (map_zero _).symm))
        exact (X_pow_sub_C_ne_zero (R := ℤ) (n := 2 * (r + 1)) (by omega) 1) (by rw [C_1]; exact h1)
      rw [← AdjoinRoot.algebraMap_eq, ← Algebra.smul_def] at hx
      exact (smul_eq_zero.1 hx).resolve_left h0
  | one => intro x hx; rwa [map_one, one_mul] at hx
  | mul a b _ _ ha hb =>
    intro x hx
    rw [map_mul, mul_assoc] at hx
    exact hb x (ha _ hx)

/-- `x` is a fraction of polynomials in `s` and `v` -/
def Frac (x : UR hD) : Prop := ∃ y ∈ den ℤ, ∃ p, io hD y * x = io hD p

theorem Frac.io (p : ℤ[X][X]) : Frac hD (io hD p) := ⟨1, one_mem _, p, by rw [map_one, one_mul]⟩

variable {hD}

theorem Frac.add {x y : UR hD} (hx : Frac hD x) (hy : Frac hD y) : Frac hD (x + y) := by
  obtain ⟨a, ha, p, h⟩ := hx
  obtain ⟨b, hb, q, h'⟩ := hy
  refine ⟨a * b, mul_mem ha hb, b * p + a * q, ?_⟩
  rw [map_mul, map_add, map_mul, map_mul, ← h, ← h']; ring

theorem Frac.mul {x y : UR hD} (hx : Frac hD x) (hy : Frac hD y) : Frac hD (x * y) := by
  obtain ⟨a, ha, p, h⟩ := hx
  obtain ⟨b, hb, q, h'⟩ := hy
  refine ⟨a * b, mul_mem ha hb, p * q, ?_⟩
  rw [map_mul, map_mul, ← h, ← h']; ring

theorem Frac.of_mul {x : UR hD} {y : ℤ[X][X]} (hy : y ∈ den ℤ) (h : Frac hD (UR.io hD y * x)) : Frac hD x := by
  obtain ⟨a, ha, p, h⟩ := h
  exact ⟨a * y, mul_mem ha hy, p, by rw [map_mul, mul_assoc, h]⟩

variable (hD)

theorem frac_d : Frac hD (d hD) := by
  refine ⟨X * C (X ^ (2 * (0 + 1)) - 1), mul_mem (Submonoid.subset_closure (.inl (.inr rfl)))
    (Submonoid.subset_closure (.inr ⟨0, rfl⟩)), C X * (1 - X ^ 2), ?_⟩
  have h1 := rel hD
  have e : io hD (C (X ^ (2 * (0 + 1)) - 1)) = (s hD : UR hD) ^ 2 - 1 := by
    rw [← io_s, ← map_pow, ← map_one (io hD), ← map_sub]; simp
  rw [map_mul, e, map_mul, io_s, io_X, map_sub, map_pow, map_one, io_X]
  linear_combination (s hD : UR hD) * (v hD) * h1 + (v hD : UR hD) * (d hD) * (s hD).mul_inv + (s hD : UR hD) * (v hD).mul_inv

/-- every element is a fraction -/
theorem frac (x : UR hD) : Frac hD x := by
  have h1 : ∀ p : ℤ[X][X], Frac hD (AdjoinRoot.of (vpoly hD) (algebraMap _ (UB D) p)) := fun p => by
    induction p using Polynomial.induction_on' with
    | add p q hp hq => rw [map_add, map_add]; exact hp.add hq
    | monomial n a =>
      rw [← C_mul_X_pow_eq_monomial, map_mul, map_mul, map_pow, map_pow, ← io_C]
      refine (Frac.io hD _).mul ?_
      induction n with
      | zero => rw [pow_zero, ← map_one (UR.io hD)]; exact Frac.io hD 1
      | succ n ih => rw [pow_succ]; exact ih.mul (frac_d hD)
  have h2 : ∀ b : UB D, Frac hD (AdjoinRoot.of (vpoly hD) b) := fun b => by
    obtain ⟨⟨p, ⟨_, a, ha, rfl⟩⟩, rfl⟩ := IsLocalization.mk'_surjective (D.map (C : ℤ[X] →+* ℤ[X][X])) b
    obtain ⟨e, he⟩ := hD.dvd a ha
    refine Frac.of_mul he ?_
    have h3 := (Frac.io hD (C e)).mul (h1 p)
    refine (congrArg (Frac hD) ?_).mp h3
    have h4 : algebraMap ℤ[X][X] (UB D) (C a) * IsLocalization.mk' (UB D) p
        (⟨C a, Submonoid.mem_map_of_mem _ ha⟩ : D.map (C : ℤ[X] →+* ℤ[X][X])) = algebraMap _ _ p :=
      IsLocalization.mk'_spec' (UB D) p (⟨C a, Submonoid.mem_map_of_mem _ ha⟩ : D.map (C : ℤ[X] →+* ℤ[X][X]))
    rw [io_C, io_C, C_mul, ← h4]
    simp only [map_mul]
    ring
  induction x using AdjoinRoot.induction_on with
  | ih p =>
    induction p using Polynomial.induction_on' with
    | add p q hp hq => rw [map_add]; exact hp.add hq
    | monomial n a =>
      rw [← C_mul_X_pow_eq_monomial, map_mul, map_pow, AdjoinRoot.mk_C, AdjoinRoot.mk_X]
      refine (h2 a).mul ?_
      have : AdjoinRoot.root (vpoly hD) ^ n = io hD (X ^ n) := by rw [map_pow, io_X]; rfl
      rw [this]; exact Frac.io hD _

/-- the model `s ↦ s`, `v ↦ s ^ (2 m)` -/
theorem exists_model (m : ℕ) : ∃ ψ : UR hD →+* Laurent ℤ, Model (s hD) (v hD) m ψ ∧ ∀ p, ψ (io hD p) = ev2 ℤ m p := by
  obtain ⟨w, hw⟩ := T_sub_unit (k := ℤ)
  obtain ⟨ψ, h1, h2, -⟩ := lift hD (s' := svar ℤ) (v' := svar ℤ ^ (2 * m))
    (δ' := ((w⁻¹ : (Laurent ℤ)ˣ) : Laurent ℤ) * (((svar ℤ ^ (2 * m))⁻¹ : (Laurent ℤ)ˣ) - (svar ℤ ^ (2 * m) : (Laurent ℤ)ˣ)))
    (by rw [← hw, ← mul_assoc, w.mul_inv, one_mul])
    (fun d hd => by
      obtain ⟨e, he⟩ := hD.dvd d hd
      have h := ev2_unit (k := ℤ) m ⟨_, he⟩
      change IsUnit (ev2 ℤ m (C (d * e))) at h
      rw [C_mul, map_mul] at h
      have h' := isUnit_of_mul_isUnit_left h
      have e : (ev2 ℤ m).comp C = eval₂RingHom (Int.castRingHom _) (svar ℤ : Laurent ℤ) := by
        refine Polynomial.ringHom_ext' (RingHom.ext_int _ _) ?_
        rw [coe_eval₂RingHom, eval₂_X]; exact ev2_s m
      exact (congrArg IsUnit (congrArg (fun f => f d) e)).mp h')
  have h2' : ψ (v hD) = (svar ℤ : Laurent ℤ) ^ (2 * m) := h2.trans (Units.val_pow_eq_pow_val _ _)
  refine ⟨ψ, ⟨h1, h2'⟩, fun p => ?_⟩
  have e : ψ.comp (io hD) = ev2 ℤ m := by
    refine Polynomial.ringHom_ext' (Polynomial.ringHom_ext' (RingHom.ext_int _ _) ?_) ?_
    · change ψ (io hD (C X)) = ev2 ℤ m (C X); rw [io_s, h1, ev2_s]
    · change ψ (io hD X) = _; rw [io_X, h2', ev2_v]
  exact congrArg (fun f => f p) e

/-- **Separation by the models** -/
theorem separate (x : UR hD) (hx : x ≠ 0) (M₀ : ℕ) :
    ∃ m ≥ M₀, ∃ ψ : UR hD →+* Laurent ℤ, Model (s hD) (v hD) m ψ ∧ ψ x ≠ 0 := by
  obtain ⟨y, hy, p, h⟩ := frac hD x
  have hp : p ≠ 0 := by rintro rfl; rw [map_zero] at h; exact hx (io_cancel hD hy x h)
  obtain ⟨m, hm, h1⟩ := ev2_ne_zero p hp M₀
  obtain ⟨ψ, M, h2⟩ := exists_model hD m
  refine ⟨m, hm, ψ, M, fun h3 => h1 ?_⟩
  rw [← h2, ← h, map_mul, h3, mul_zero]

end UR

end

end QOU.OrientedSkein.OS
