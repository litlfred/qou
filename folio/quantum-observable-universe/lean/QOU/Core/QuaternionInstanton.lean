import QOU.Core.DerivationInstanton
import QOU.Core.GroupAlgebraQuantumUniverse
import Mathlib.Algebra.Category.ModuleCat.Biproducts
import Mathlib.GroupTheory.SpecificGroups.Quaternion

/-!
# An instanton with non-zero curvature

`QOU.CategoricalInstanton.exists` gives instantons with zero curvature. This file builds one
whose curvature is not zero, over every commutative ring in which `8 ≠ 0`.

The object is the group algebra of `Q₈ × S₄` and the connection is `∇ a = ∑ₘ [Xₘ, a] ⊗ dxₘ`
(`QOU.DerivationInstanton`) with

`Xₘ = qₘ E + qₘ⁻¹ F`, `(q₀, q₁, q₂, q₃) = (1, i, j, k)` in `Q₈`,

where `E` and `F` lie in the group algebra of `S₄` and satisfy `E² = F² = F E = 0`, `E F ≠ 0`.

**Why it is self-dual.** The relations on `E` and `F` leave one product, so
`[Xₘ, Xₙ] = (qₘ qₙ⁻¹ - qₙ qₘ⁻¹) E F` (`commutator_eq`). These are the coefficients of
`dq ∧ dq̄` for a quaternion `q = x₀ + x₁ i + x₂ j + x₃ k`, the self-dual two-form in the curvature
of the instanton of Belavin, Polyakov, Schwartz and Tyupkin: `1 · i⁻¹ - i · 1 = j k⁻¹ - k j⁻¹`, and
so on cyclically.

**The nilpotents.** Let `u, v` generate the Klein four-group in `S₄` and let the three-cycle `s`
permute `u, v, uv`. The products `(1 ± u)(1 ± v)` are pairwise orthogonal and each squares to four
times itself. Put `E = (1 - u)(1 + v) s` and `F = (1 + u)(1 - v) s`. Moving `s` to the right
permutes the three products other than `(1 + u)(1 + v)` cyclically, so `E²`, `F²` and `F E` vanish and
`E F = 4 (1 - u)(1 + v) s²`.

The gauge field is constant, so this is not the instanton of Belavin, Polyakov, Schwartz and
Tyupkin itself, whose descent to `R`-modules is a separate question.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory Equiv

namespace QOU.QuaternionInstanton

open QOU.GroupAlgebraQuantumUniverse QOU.DerivationInstanton

universe w

/-! ### The algebra -/

section Ring

variable {S : Type*} [Ring S]

/-- With `E² = F² = F E = 0`, the commutator of `q E + q' F` and `r E + r' F` is
`(q r' - r q') E F`, when `q, q', r, r'` commute with `E` and `F`. -/
theorem commutator_eq {E F q q' r r' : S} (hEE : E * E = 0) (hFF : F * F = 0) (hFE : F * E = 0)
    (hqE : Commute E q) (hqF : Commute F q) (hqE' : Commute E q') (hqF' : Commute F q')
    (hrE : Commute E r) (hrF : Commute F r) (hrE' : Commute E r') (hrF' : Commute F r') :
    (q * E + q' * F) * (r * E + r' * F) - (r * E + r' * F) * (q * E + q' * F) =
      (q * r' - r * q') * (E * F) := by
  have key : ∀ {a b c d : S}, Commute E c → Commute F c → Commute E d → Commute F d →
      (a * E + b * F) * (c * E + d * F) = a * d * (E * F) := by
    intro a b c d h1 h2 h3 h4
    calc _ = a * (E * c) * E + a * (E * d) * F + b * (F * c) * E + b * (F * d) * F := by
          noncomm_ring
      _ = a * c * (E * E) + a * d * (E * F) + b * c * (F * E) + b * d * (F * F) := by
          rw [h1.eq, h2.eq, h3.eq, h4.eq]; noncomm_ring
      _ = _ := by rw [hEE, hFF, hFE]; simp
  rw [key hrE hrF hrE' hrF', key hqE hqF hqE' hqF', sub_mul]

variable {u v s : S} (hu : u * u = 1) (hv : v * v = 1) (huv : u * v = v * u)
  (hsu : s * u = v * s) (hsv : s * v = u * v * s)
include hu hv huv hsu hsv

omit hu in
theorem s_mul_P' : s * ((1 + u) * (1 - v)) = (1 - u) * (1 + v) * s := by
  have h : s * (u * v) = u * s := by
    rw [← mul_assoc, hsu, mul_assoc, hsv, ← mul_assoc, ← mul_assoc, ← huv, mul_assoc u, hv, mul_one]
  calc _ = s + s * u - s * v - s * (u * v) := by noncomm_ring
    _ = _ := by rw [hsu, hsv, h]; noncomm_ring

omit hu in
theorem s_mul_P : s * ((1 - u) * (1 + v)) = (1 - u) * (1 - v) * s := by
  have h : s * (u * v) = u * s := by
    rw [← mul_assoc, hsu, mul_assoc, hsv, ← mul_assoc, ← mul_assoc, ← huv, mul_assoc u, hv, mul_one]
  calc _ = s - s * u + s * v - s * (u * v) := by noncomm_ring
    _ = _ := by rw [hsu, hsv, h]; noncomm_ring

omit hsu hsv in
theorem products : (1 - u) * (1 + v) * ((1 - u) * (1 - v)) = 0 ∧
    (1 + u) * (1 - v) * ((1 - u) * (1 + v)) = 0 ∧
    (1 + u) * (1 - v) * ((1 - u) * (1 - v)) = 0 ∧
    (1 - u) * (1 + v) * ((1 - u) * (1 + v)) = 4 * ((1 - u) * (1 + v)) := by
  have c1 : (1 + v) * (1 - u) = (1 - u) * (1 + v) := by
    calc _ = 1 - u + v - v * u := by noncomm_ring
      _ = _ := by rw [← huv]; noncomm_ring
  have c2 : (1 - v) * (1 - u) = (1 - u) * (1 - v) := by
    calc _ = 1 - u - v + v * u := by noncomm_ring
      _ = _ := by rw [← huv]; noncomm_ring
  have d1 : (1 + v) * (1 - v) = 0 := by
    calc _ = 1 - v * v := by noncomm_ring
      _ = _ := by rw [hv, sub_self]
  have d2 : (1 + u) * (1 - u) = 0 := by
    calc _ = 1 - u * u := by noncomm_ring
      _ = _ := by rw [hu, sub_self]
  have d3 : (1 - u) * (1 - u) = 2 * (1 - u) := by
    calc _ = 1 - 2 * u + u * u := by noncomm_ring
      _ = _ := by rw [hu]; noncomm_ring
  have d4 : (1 + v) * (1 + v) = 2 * (1 + v) := by
    calc _ = 1 + 2 * v + v * v := by noncomm_ring
      _ = _ := by rw [hv]; noncomm_ring
  refine ⟨?_, ?_, ?_, ?_⟩
  · calc _ = (1 - u) * ((1 + v) * (1 - u)) * (1 - v) := by simp only [mul_assoc]
      _ = (1 - u) * (1 - u) * ((1 + v) * (1 - v)) := by rw [c1]; simp only [mul_assoc]
      _ = 0 := by rw [d1, mul_zero]
  · calc _ = (1 + u) * ((1 - v) * (1 - u)) * (1 + v) := by simp only [mul_assoc]
      _ = (1 + u) * (1 - u) * ((1 - v) * (1 + v)) := by rw [c2]; simp only [mul_assoc]
      _ = 0 := by rw [d2, zero_mul]
  · calc _ = (1 + u) * ((1 - v) * (1 - u)) * (1 - v) := by simp only [mul_assoc]
      _ = (1 + u) * (1 - u) * ((1 - v) * (1 - v)) := by rw [c2]; simp only [mul_assoc]
      _ = 0 := by rw [d2, zero_mul]
  · calc _ = (1 - u) * ((1 + v) * (1 - u)) * (1 + v) := by simp only [mul_assoc]
      _ = (1 - u) * (1 - u) * ((1 + v) * (1 + v)) := by rw [c1]; simp only [mul_assoc]
      _ = _ := by rw [d3, d4]; noncomm_ring

/-- `E = (1 - u)(1 + v) s` and `F = (1 + u)(1 - v) s` satisfy `E² = F² = F E = 0` and
`E F = 4 (1 - u)(1 + v) s²`. -/
theorem nilpotents :
    (1 - u) * (1 + v) * s * ((1 - u) * (1 + v) * s) = 0 ∧
    (1 + u) * (1 - v) * s * ((1 + u) * (1 - v) * s) = 0 ∧
    (1 + u) * (1 - v) * s * ((1 - u) * (1 + v) * s) = 0 ∧
    (1 - u) * (1 + v) * s * ((1 + u) * (1 - v) * s) = 4 * ((1 - u) * (1 + v) * (s * s)) := by
  obtain ⟨h1, h2, h3, h4⟩ := products hu hv huv
  have a1 := s_mul_P hv huv hsu hsv
  have a2 := s_mul_P' hv huv hsu hsv
  have key : ∀ {x y z : S}, s * y = z * s → x * s * (y * s) = x * z * (s * s) := by
    intro x y z h
    rw [mul_assoc x, ← mul_assoc s, h]; simp only [mul_assoc]
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [key a1, h1, zero_mul]
  · rw [key a2, h2, zero_mul]
  · rw [key a1, h3, zero_mul]
  · rw [key a2, h4, mul_assoc]

end Ring

/-! ### The group -/

/-- The quaternion group of order eight times the symmetric group on four letters. -/
abbrev Grp : Type := QuaternionGroup 2 × Perm (Fin 4)

/-- `(1, i, j, k)`. -/
def quat : Fin 4 → QuaternionGroup 2 :=
  ![1, .a 1, .xa 0, .a 1 * .xa 0]

/-- The double transposition `(01)(23)`. -/
def uP : Perm (Fin 4) := swap 0 1 * swap 2 3
/-- The double transposition `(02)(13)`. -/
def vP : Perm (Fin 4) := swap 0 2 * swap 1 3
/-- The three-cycle `1 ↦ 2 ↦ 3 ↦ 1`. -/
def sP : Perm (Fin 4) := swap 1 2 * swap 2 3

variable (R : Type w) [CommRing R]

/-- A quaternion unit in the group algebra. -/
noncomputable def qe (g : QuaternionGroup 2) : A R Grp := e (g, 1)
/-- A permutation in the group algebra. -/
noncomputable def pe (g : Perm (Fin 4)) : A R Grp := e (1, g)

theorem e_one : (e (1 : Grp) : A R Grp) = 1 := rfl

theorem qe_mul (g h : QuaternionGroup 2) : qe R g * qe R h = qe R (g * h) := by
  rw [qe, qe, e_mul, qe, Prod.mk_mul_mk, one_mul]

theorem pe_mul (g h : Perm (Fin 4)) : pe R g * pe R h = pe R (g * h) := by
  rw [pe, pe, e_mul, pe, Prod.mk_mul_mk, one_mul]

theorem pe_qe (g : Perm (Fin 4)) (h : QuaternionGroup 2) : Commute (pe R g) (qe R h) := by
  rw [commute_iff_eq, pe, qe, e_mul, e_mul, Prod.mk_mul_mk, Prod.mk_mul_mk, one_mul, mul_one,
    one_mul, mul_one]

/-- `E = (1 - u)(1 + v) s`. -/
noncomputable def nE : A R Grp := (1 - pe R uP) * (1 + pe R vP) * pe R sP
/-- `F = (1 + u)(1 - v) s`. -/
noncomputable def nF : A R Grp := (1 + pe R uP) * (1 - pe R vP) * pe R sP

theorem nE_qe (h : QuaternionGroup 2) : Commute (nE R) (qe R h) :=
  (((Commute.one_left _).sub_left (pe_qe R _ h)).mul_left
    ((Commute.one_left _).add_left (pe_qe R _ h))).mul_left (pe_qe R _ h)

theorem nF_qe (h : QuaternionGroup 2) : Commute (nF R) (qe R h) :=
  (((Commute.one_left _).add_left (pe_qe R _ h)).mul_left
    ((Commute.one_left _).sub_left (pe_qe R _ h))).mul_left (pe_qe R _ h)

theorem nilpotents_group : nE R * nE R = 0 ∧ nF R * nF R = 0 ∧ nF R * nE R = 0 ∧
    nE R * nF R = 4 * ((1 - pe R uP) * (1 + pe R vP) * (pe R sP * pe R sP)) := by
  refine nilpotents ?_ ?_ ?_ ?_ ?_
  · rw [pe_mul, show uP * uP = 1 by decide]; rfl
  · rw [pe_mul, show vP * vP = 1 by decide]; rfl
  · rw [pe_mul, pe_mul, show uP * vP = vP * uP by decide]
  · rw [pe_mul, pe_mul, show sP * uP = vP * sP by decide]
  · rw [pe_mul, pe_mul, pe_mul, show sP * vP = uP * vP * sP by decide]

/-- The gauge field `Xₘ = qₘ E + qₘ⁻¹ F`. -/
noncomputable def field (m : Fin 4) : A R Grp :=
  qe R (quat m) * nE R + qe R (quat m)⁻¹ * nF R

/-- `[Xₘ, Xₙ] = (qₘ qₙ⁻¹ - qₙ qₘ⁻¹) E F`. -/
theorem field_commutator (m n : Fin 4) :
    field R m * field R n - field R n * field R m =
      (qe R (quat m * (quat n)⁻¹) - qe R (quat n * (quat m)⁻¹)) * (nE R * nF R) := by
  obtain ⟨h1, h2, h3, _⟩ := nilpotents_group R
  rw [← qe_mul, ← qe_mul]
  exact commutator_eq h1 h2 h3 (nE_qe R _) (nF_qe R _) (nE_qe R _) (nF_qe R _) (nE_qe R _)
    (nF_qe R _) (nE_qe R _) (nF_qe R _)

/-- The derivations `Dₘ a = [Xₘ, a]`. -/
noncomputable def der (m : Fin 4) : (frob R Grp).obj ⟶ (frob R Grp).obj := adM (field R m)

theorem der_isDer (m : Fin 4) : IsDer (frob R Grp) (der R m) := mulM_adM (field R m)

/-- The commutator `[Dₘ, Dₙ]` is the commutator with `(qₘ qₙ⁻¹ - qₙ qₘ⁻¹) E F`. -/
theorem comm_der (m n : Fin 4) : comm (der R m) (der R n) =
    adM ((qe R (quat m * (quat n)⁻¹) - qe R (quat n * (quat m)⁻¹)) * (nE R * nF R)) := by
  rw [← field_commutator]
  exact adM_comp_sub (field R m) (field R n)

/-- The self-duality equations: `1 · i⁻¹ - i · 1 = j k⁻¹ - k j⁻¹`, and cyclically. -/
theorem der_selfDual : comm (der R 0) (der R 1) = comm (der R 2) (der R 3) ∧
    comm (der R 0) (der R 2) = comm (der R 3) (der R 1) ∧
      comm (der R 0) (der R 3) = comm (der R 1) (der R 2) := by
  simp only [comm_der]
  rw [show quat 0 * (quat 1)⁻¹ = quat 2 * (quat 3)⁻¹ by decide,
    show quat 1 * (quat 0)⁻¹ = quat 3 * (quat 2)⁻¹ by decide,
    show quat 0 * (quat 2)⁻¹ = quat 3 * (quat 1)⁻¹ by decide,
    show quat 2 * (quat 0)⁻¹ = quat 1 * (quat 3)⁻¹ by decide,
    show quat 0 * (quat 3)⁻¹ = quat 1 * (quat 2)⁻¹ by decide,
    show quat 3 * (quat 0)⁻¹ = quat 2 * (quat 1)⁻¹ by decide]
  exact ⟨rfl, rfl, rfl⟩

/-- **The quaternion instanton** on the group algebra of `Q₈ × S₄`. -/
noncomputable def instanton : CategoricalInstanton (frob R Grp) :=
  DerivationInstanton.instanton (der R) (der_isDer R) (der_selfDual R)

/-- The coefficient of `[[X₀, X₁], j]` at `(k⁻¹, s²)` is `8`. -/
theorem coeff_eq : lift R Grp (fun g => if g = ((quat 3)⁻¹, sP * sP) then (1 : R) else 0)
    ((comm (der R 0) (der R 1)).hom (qe R (quat 2))) = 8 := by
  have h : comm (der R 0) (der R 1) = adM ((qe R (quat 1)⁻¹ - qe R (quat 1)) *
      (4 * ((1 - pe R uP) * (1 + pe R vP) * (pe R sP * pe R sP)))) := by
    rw [comm_der, (nilpotents_group R).2.2.2, show quat 0 * (quat 1)⁻¹ = (quat 1)⁻¹ by decide,
      show quat 1 * (quat 0)⁻¹ = quat 1 by decide]
  have h2 : (comm (der R 0) (der R 1)).hom (qe R (quat 2)) = (4 : R) •
      ((qe R (quat 1)⁻¹ - qe R (quat 1)) * ((pe R 1 - pe R uP) * (pe R 1 + pe R vP) *
        (pe R sP * pe R sP)) * qe R (quat 2) - qe R (quat 2) * ((qe R (quat 1)⁻¹ - qe R (quat 1)) *
          ((pe R 1 - pe R uP) * (pe R 1 + pe R vP) * (pe R sP * pe R sP)))) := by
    rw [h]
    refine (adM_apply _ _).trans ?_
    rw [show (pe R 1 : A R Grp) = 1 from rfl, Algebra.smul_def, map_ofNat]
    have key : ∀ a b c : A R Grp, a * (4 * b) * c - c * (a * (4 * b)) =
        4 * (a * b * c - c * (a * b)) := fun a b c => by noncomm_ring
    exact key _ _ _
  rw [h2, map_smul, smul_eq_mul]
  simp only [sub_mul, add_mul, mul_sub, mul_add, qe, pe, e_mul, Prod.mk_mul_mk, one_mul, mul_one,
    map_sub, map_add, lift_e]
  simp (decide := true) only [if_true, if_false]
  norm_num

/-- **The quaternion instanton is not flat**: its curvature is non-zero when `8 ≠ 0` in `R`. -/
-- Ref: [belavin-polyakov-schwartz-tyupkin1975]
theorem curvature_ne_zero (h8 : (8 : R) ≠ 0) : (instanton R).curvature ≠ 0 := fun h0 => by
  have h := comm_eq_zero (der R) (der_isDer R) (der_selfDual R) h0
  have h1 : (comm (der R 0) (der R 1)).hom (qe R (quat 2)) = 0 := by rw [h]; rfl
  exact h8 ((coeff_eq R).symm.trans ((congrArg _ h1).trans (map_zero _)))

/-- **Categorical instantons exist** (`prop:categorical-instanton-exists`).

1. On every Frobenius–Hopf object, every flat connection is an instanton for every Hodge star.
2. So for all one-forms, two-forms and Hodge stars there is an instanton with these data, namely
   the zero connection.
3. Not every instanton is flat: if `8 ≠ 0` in `R`, the group algebra of `Q₈ × S₄` over `R` carries
   an instanton with non-zero curvature. -/
-- Ref: [atiyah1978]
theorem categorical_instantons_exist {C : Type*} [Category C] [Preadditive C]
    [MonoidalCategory C] [MonoidalPreadditive C] [BraidedCategory C] (fh : FrobeniusHopfData C) :
    (∀ (D : LeibnizConnection fh) (Ω₂ : C) (w : D.Omega1 ⊗ D.Omega1 ⟶ Ω₂) (δ : D.Omega1 ⟶ Ω₂)
      (hodge : CatHodgeInvolution Ω₂), (β_ D.Omega1 D.Omega1).hom ≫ w = -w → D.IsFlat w δ →
        ∃ I : CategoricalInstanton fh, I.connection = D ∧ I.Omega2 = Ω₂ ∧ HEq I.wedge w ∧
          HEq I.dOmega δ ∧ HEq I.hodge hodge ∧ I.curvature = 0) ∧
    (∀ (Ω Ω₂ : C) (w : Ω ⊗ Ω ⟶ Ω₂) (δ : Ω ⟶ Ω₂) (hodge : CatHodgeInvolution Ω₂),
      (β_ Ω Ω).hom ≫ w = -w →
        ∃ I : CategoricalInstanton fh, I.connection.Omega1 = Ω ∧ I.Omega2 = Ω₂ ∧
          HEq I.wedge w ∧ HEq I.dOmega δ ∧ HEq I.hodge hodge ∧ I.curvature = 0) ∧
    ((8 : R) ≠ 0 → ∃ I : CategoricalInstanton (frob R Grp), I.curvature ≠ 0) :=
  ⟨fun D _ w δ hodge hw hflat => ⟨.ofFlat D w hw δ hodge hflat, rfl, rfl, HEq.rfl, HEq.rfl,
      HEq.rfl, hflat⟩,
    fun _ _ w δ hodge hw => by
      obtain ⟨I, ⟨h1, h2, h3, h4, h5⟩, h6⟩ := CategoricalInstanton.exists fh w hw δ hodge
      exact ⟨I, h1, h2, h3, h4, h5, h6⟩,
    fun h8 => ⟨instanton R, curvature_ne_zero R h8⟩⟩

end QOU.QuaternionInstanton
