import QOU.Transcendental.MathlibExt.SurrealNumbers.RealNumbers
import MathlibExt.SurrealNumbers.Omega
import QOU.Observations.GonshorSurreal
import QOU.Observations.ConwayBirthday
import Mathlib.NumberTheory.Real.Irrational

/-!
# Conway's surreal numbers are a `SurrealField`

`surrealFieldConway` is the model for which the class `SurrealField` is made: the surreal numbers of
Mathlib, with the field structure, the embedding of `ℝ`, the number `ω` and the birthday of
`MathlibExt.SurrealNumbers`. So a theorem about every `[SurrealField K]` is a theorem about them.

* `birthday_gonshorIn`: in this model the value of a finite sign word is born on the day of its
  length;
* `birthday_ofReal_eq_omega0`: a real number which is not a dyadic rational is born on day `ω`,
  and `birthday_ofReal_lt_omega0_iff`: the reals of finite birthday are the dyadic rationals;
* `not_forall_avg_le` and `not_simplicity_one_sided`: why the axioms `birthday_avg_le` and
  `simplicity` have the form they have. The midpoint bound fails for `0` and `ω`, and simplicity
  fails if older numbers are compared on one side only.

Archimedean step: the embedding of `ℝ` (T3, `MathlibExt.SurrealNumbers.ofReal`).

-- Ref: [conway1976] Ch. 1 to 3; [gonshor1986] Ch. 2 to 4.
-/

set_option autoImplicit false

open Ordinal MathlibExt

universe u

namespace QOU.AppendixSurreals

/-- **Conway's surreal numbers, with their birthday, are a `SurrealField`.** -/
noncomputable instance surrealFieldConway : SurrealField Surreal.{u} where
  toField := inferInstance
  toLinearOrder := inferInstance
  __ := (inferInstance : IsStrictOrderedRing Surreal.{u})
  ofReal := SurrealNumbers.ofReal
  ofReal_strictMono := SurrealNumbers.ofReal_strictMono
  omegaSurreal := SurrealNumbers.omega
  omegaSurreal_gt_natCast := SurrealNumbers.natCast_lt_omega
  birthday := SurrealNumbers.birthday
  birthday_zero := SurrealNumbers.birthday_zero
  birthday_one := SurrealNumbers.birthday_one
  birthday_neg := SurrealNumbers.birthday_neg
  birthday_add_le := SurrealNumbers.birthday_add_le
  birthday_avg_le := fun _ _ => birthday_half_add_le
  birthday_ofReal_le_omega := SurrealNumbers.birthday_ofReal_le_omega0
  birthday_natCast := SurrealNumbers.birthday_natCast
  simplicity := fun _ _ => SurrealNumbers.birthday_lt_of_same_side

/-- **The value of a finite sign word is born on the day of its length.** -/
theorem birthday_gonshorIn (w : List Sign) :
    SurrealField.birthday (gonshorIn Surreal.{u} w) = (w.length : Ordinal.{u}) := by
  have h : gonshorIn Surreal.{u} w = (gonshor w : Surreal.{u}) := by
    rw [gonshorIn]; exact map_ratCast SurrealNumbers.ofReal _
  rw [h]
  exact birthday_gonshor w

/-- **The real numbers with a finite birthday are the dyadic rationals.** -/
theorem birthday_ofReal_lt_omega0_iff (r : ℝ) :
    SurrealNumbers.birthday (SurrealNumbers.ofReal.{u} r) < ω ↔
      ∃ (m : ℤ) (k : ℕ), r = m / 2 ^ k := by
  constructor
  · intro h
    obtain ⟨w, hw⟩ := exists_gonshor_eq h
    obtain ⟨m, k, e⟩ := gonshor_dyadic w
    refine ⟨m, k, SurrealNumbers.ofReal_strictMono.{u}.injective ?_⟩
    rw [← hw, e]
    simp [map_ofNat]
  · rintro ⟨m, k, rfl⟩
    have := SurrealNumbers.birthday_dyadic_lt_omega0.{u} m k
    simpa [map_ofNat] using this

/-- **A real number which is not a dyadic rational is born on day `ω`.** -/
theorem birthday_ofReal_eq_omega0 {r : ℝ} (h : ¬ ∃ (m : ℤ) (k : ℕ), r = m / 2 ^ k) :
    SurrealNumbers.birthday (SurrealNumbers.ofReal.{u} r) = ω :=
  (SurrealNumbers.birthday_ofReal_le_omega0 r).antisymm
    (not_lt.1 fun h' => h ((birthday_ofReal_lt_omega0_iff r).1 h'))

/-- **Irrational numbers are born on day `ω`**, so a birthday does not distinguish `√2` from `π`. -/
theorem birthday_ofReal_irrational {r : ℝ} (h : Irrational r) :
    SurrealNumbers.birthday (SurrealNumbers.ofReal.{u} r) = ω :=
  birthday_ofReal_eq_omega0 fun ⟨m, k, e⟩ => h ⟨m / 2 ^ k, by rw [e]; push_cast; rfl⟩

/-- **`thm:conway-gonshor-sign-expansion`.** Conway's surreal numbers and Gonshor's signs.

1. For every ordinal `o` and every sequence of signs of length `o` there is one surreal number, the
   simplest one on the right side of the values of all shorter initial parts; every surreal number
   arises from exactly one ordinal and one sequence, and the ordinal is its birthday.
2. For a finite word the value is the rational number computed by Gonshor's walk, and the walk is a
   bijection from the finite words to the dyadic rationals.
3. The cut of the dyadic rationals below and above `r` embeds the ordered field `ℝ`, and a real
   number which is not a dyadic rational is born on day `ω`.
4. The surreal numbers of finite birthday are the dyadic rationals.
5. The birthday of a sum is at most the natural sum of the birthdays, and the birthday of the
   midpoint of two numbers with finite birthdays is at most one more.
6. `ω / 2` is the cut of the natural numbers and the numbers `ω - n`, and is born on day `ω · 2`. -/
theorem conway_gonshor_sign_expansion :
    ((∀ p : Σ o : Ordinal.{u}, (Set.Iio o → Bool), SurrealNumbers.signExpansionEquiv p =
        SurrealNumbers.value (SurrealNumbers.extend p.1 p.2) p.1) ∧
      Function.Bijective (SurrealNumbers.signExpansionEquiv.{u}) ∧
      ∀ p, SurrealNumbers.birthday (SurrealNumbers.signExpansionEquiv.{u} p) = p.1) ∧
    (∀ w : List Sign, (gonshor w : Surreal.{u}) =
        SurrealNumbers.value (wordSign w) (w.length : Ordinal.{u}) ∧
      SurrealNumbers.birthday (gonshor w : Surreal.{u}) = (w.length : Ordinal.{u})) ∧
    (Function.Injective gonshor ∧
      ∀ q : ℚ, (∃ w, gonshor w = q) ↔ ∃ (m : ℤ) (k : ℕ), q = m / 2 ^ k) ∧
    (StrictMono SurrealNumbers.ofReal.{u} ∧
      (∀ r : ℝ, SurrealNumbers.IsCut (SurrealNumbers.ofReal.{u} r)
        (fun p : SurrealNumbers.Below.{u} r =>
          ((p.down.1.1 / 2 ^ p.down.1.2 : ℚ) : Surreal.{u}))
        (fun p : SurrealNumbers.Above.{u} r =>
          ((p.down.1.1 / 2 ^ p.down.1.2 : ℚ) : Surreal.{u}))) ∧
      ∀ r : ℝ, (¬ ∃ (m : ℤ) (k : ℕ), r = m / 2 ^ k) →
        SurrealNumbers.birthday (SurrealNumbers.ofReal.{u} r) = ω) ∧
    (∀ x : Surreal.{u}, SurrealNumbers.birthday x < ω ↔
      ∃ (m : ℤ) (k : ℕ), x = (m : Surreal.{u}) / 2 ^ k) ∧
    (∀ x y : Surreal.{u}, SurrealNumbers.birthday (x + y) ≤
        Ordinal.nadd (SurrealNumbers.birthday x) (SurrealNumbers.birthday y) ∧
      (SurrealNumbers.birthday x < ω → SurrealNumbers.birthday y < ω →
        SurrealNumbers.birthday ((x + y) / 2) ≤
          Ordinal.nadd (SurrealNumbers.birthday x) (SurrealNumbers.birthday y) + 1)) ∧
    (SurrealNumbers.IsCut (SurrealNumbers.omega.{u} / 2) SurrealNumbers.natOpt
        (fun j : ULift.{u} ℕ => SurrealNumbers.omega - (j.down : Surreal.{u})) ∧
      SurrealNumbers.birthday (SurrealNumbers.omega.{u} / 2) = ω * 2) := by
  refine ⟨⟨fun _ => rfl, Equiv.bijective _, SurrealNumbers.birthday_signExpansionEquiv⟩,
    fun w => ⟨gonshor_eq_value w, birthday_gonshor w⟩,
    ⟨fun _ _ => gonshor_inj, fun q => ⟨fun ⟨w, h⟩ => h ▸ gonshor_dyadic w, fun h => ?_⟩⟩,
    ⟨SurrealNumbers.ofReal_strictMono, SurrealNumbers.isCut_realCut,
      fun r => birthday_ofReal_eq_omega0⟩, fun x => ⟨fun h => ?_, ?_⟩,
    fun x y => ⟨SurrealNumbers.birthday_add_le x y, birthday_half_add_le⟩,
    SurrealNumbers.isCut_omega_half, SurrealNumbers.birthday_omega_half⟩
  · obtain ⟨w, hw⟩ := gonshor_bijective_dyadic.2 ⟨q, h⟩
    exact ⟨w, Subtype.ext_iff.1 hw⟩
  · obtain ⟨w, rfl⟩ := exists_gonshor_eq h
    obtain ⟨m, k, e⟩ := gonshor_dyadic w
    exact ⟨m, k, by rw [e]; push_cast; rfl⟩
  · rintro ⟨m, k, rfl⟩
    exact SurrealNumbers.birthday_dyadic_lt_omega0 m k

/-- The midpoint bound of `BirthdayField` fails for numbers with infinite birthdays: `ω / 2` is born
on day `ω · 2`, and the bound would be `ω + 1`. -/
theorem not_forall_avg_le : ¬ ∀ x y : Surreal.{u}, SurrealNumbers.birthday ((x + y) / 2) ≤
    Ordinal.nadd (SurrealNumbers.birthday x) (SurrealNumbers.birthday y) + 1 := by
  intro h
  have := h SurrealNumbers.omega 0
  rw [add_zero, SurrealNumbers.birthday_omega_half, SurrealNumbers.birthday_omega,
    SurrealNumbers.birthday_zero, nadd_zero, ← one_add_one_eq_two, mul_add, mul_one] at this
  exact absurd ((add_le_add_iff_left _).1 this) (not_le.2 one_lt_omega0)

/-- Simplicity fails if older numbers are compared on one side only: at `x = 1/2`, `z = 1` the
older numbers are `0`, `1`, `-1`, and `y < 1/2 ↔ y < 1` for each of them. -/
theorem not_simplicity_one_sided : ¬ ∀ x z : Surreal.{u}, x ≠ z →
    (∀ y, SurrealNumbers.birthday y < SurrealNumbers.birthday x → (y < x ↔ y < z)) →
      SurrealNumbers.birthday x < SurrealNumbers.birthday z := by
  intro h
  have hb : SurrealNumbers.birthday (1 / 2 : Surreal.{u}) = 2 := by
    have := birthday_gonshor.{u} [Sign.plus, Sign.minus]
    rw [gonshor_plus_minus] at this
    simpa using this
  have key := h (1 / 2) 1 (by norm_num) fun y hy => by
    rw [hb] at hy
    have h1 : SurrealField.birthday y ≤ 1 := by
      rw [← one_add_one_eq_two, ← Order.succ_eq_add_one, Order.lt_succ_iff] at hy
      exact hy
    rcases h1.lt_or_eq with h0 | h1
    · have : y = 0 := SurrealField.birthday_eq_zero_iff.1 (Order.lt_one_iff.1 h0)
      subst this; norm_num
    · rcases SurrealField.birthday_eq_one_iff.1 h1 with rfl | rfl <;> norm_num
  rw [hb, SurrealNumbers.birthday_one] at key
  exact absurd key (by norm_num)

end QOU.AppendixSurreals
