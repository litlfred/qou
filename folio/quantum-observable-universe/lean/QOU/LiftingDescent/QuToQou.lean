import MathlibExt.PresheafCentralExtensionObstruction
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Set.Finite.Basic
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.IntervalCases

/-!
# QU → QOU: the proved items of `thm:qu-to-qou`

The main theorem of the lifting-and-descent chapter has five items. Their status:

* **Item 1 (descent terminates)** is a statement about natural numbers: a
  sequence of Krull dimensions that starts at `d₀` and drops strictly while it
  is positive reaches `0` after at most `d₀` steps. Proved here
  (`descent_terminates`).
* **Item 2 (first obstruction = Euler class)** is cited: the Euler number of the
  tangent bundle of a closed oriented surface is its Euler characteristic
  (Milnor–Stasheff, *Characteristic Classes*, Cor. 11.12). Block
  `lem:unit-tangent-euler-number`.
* **Item 3 (Kummer persistence)**: the cohomological identification of the
  obstruction group `H²(S, μₙ)` with `ℤ/n` is narrative; the arithmetic that
  follows is proved here (`kummer_arithmetic`): the class of `χ` in `ℤ/n`
  vanishes iff `χ` is `n` times an integer iff `n ∣ χ`, and a non-zero `χ` has
  only finitely many such `n`.
* **Item 4 (Riemann–Hurwitz)** is cited (Forster, *Lectures on Riemann
  Surfaces*, Thm. 17.14). Block `lem:riemann-hurwitz`.
* **Item 5 (lifting criterion)** is
  `CentralExtension.PresheafCentralExtension.exists_lift_iff`.

The former item 5 (terminal fibre data) is the remark
`rem:qu-to-qou-terminal-fibre`. `qu_to_qou_items` bundles items 1, 3
(arithmetic) and 5. Everything is over `ℕ`,
`ℤ` and `ZMod n` (ring-first: no fractions, no field, no order beyond `ℕ`).
-/

-- Ref: [manuscript] lifting-and-descent, thm:qu-to-qou

namespace QOU.LiftingDescent.QuToQou

open CategoryTheory Opposite

/-! ### Item 1: descent terminates -/

/-- Along a sequence of natural numbers that drops strictly while positive,
`d n + n ≤ d 0` as long as every earlier term was positive. -/
theorem dim_add_step_le (d : ℕ → ℕ) (hstrict : ∀ n, 0 < d n → d (n + 1) < d n) :
    ∀ n, (∀ k < n, 0 < d k) → d n + n ≤ d 0 := by
  intro n
  induction n with
  | zero => intro _; simp
  | succ m ih =>
    intro hpos
    have hm : 0 < d m := hpos m (Nat.lt_succ_self m)
    have h1 := ih (fun k hk => hpos k (Nat.lt_succ_of_lt hk))
    have h2 := hstrict m hm
    omega

/-- **Item 1.** If the Krull dimension `d n` of the centre at step `n` of the
descent tower starts at `d 0 = d₀` and drops strictly at every step at which it
is still positive, then there is a first step `m` at which it is `0`, and
`m ≤ d₀`. -/
theorem descent_terminates (d : ℕ → ℕ) (hstrict : ∀ n, 0 < d n → d (n + 1) < d n) :
    ∃ m, m ≤ d 0 ∧ d m = 0 ∧ ∀ k < m, 0 < d k := by
  classical
  have hex : ∃ m, d m = 0 := by
    by_contra hne
    push_neg at hne
    have hpos : ∀ k < d 0, 0 < d k := fun k _ => Nat.pos_of_ne_zero (hne k)
    have := dim_add_step_le d hstrict (d 0) hpos
    exact hne (d 0) (by omega)
  refine ⟨Nat.find hex, ?_, Nat.find_spec hex, fun k hk => ?_⟩
  · by_contra hlt
    push_neg at hlt
    have hpos : ∀ k < d 0, 0 < d k := fun k hk =>
      Nat.pos_of_ne_zero (Nat.find_min hex (lt_trans hk hlt))
    have := dim_add_step_le d hstrict (d 0) hpos
    exact Nat.find_min hex hlt (by omega)
  · exact Nat.pos_of_ne_zero (Nat.find_min hex hk)

/-! ### Item 3: the arithmetic of Kummer persistence -/

/-- **Item 3, arithmetic.** For `n ≥ 1` and an integer `χ` (the Euler number of
the circle bundle, by item 2), the following are equivalent: `χ` lies in the
image of multiplication by `n` on `ℤ` (the bundle has an `n`-th root); the class
of `χ` in the cokernel `ℤ/n` vanishes (the obstruction is zero); `n ∣ χ`.
If `χ ≠ 0`, only finitely many `n` have a vanishing obstruction. -/
theorem kummer_arithmetic (χ : ℤ) :
    (∀ n : ℕ, 0 < n →
      ((∃ y : ℤ, (n : ℤ) * y = χ) ↔ ((χ : ZMod n) = 0)) ∧
      (((χ : ZMod n) = 0) ↔ (n : ℤ) ∣ χ)) ∧
    (χ ≠ 0 → Set.Finite {n : ℕ | (n : ℤ) ∣ χ}) := by
  refine ⟨fun n _ => ?_, fun hχ => ?_⟩
  · have hz : ((χ : ZMod n) = 0) ↔ (n : ℤ) ∣ χ := ZMod.intCast_zmod_eq_zero_iff_dvd χ n
    refine ⟨?_, hz⟩
    rw [hz]
    constructor
    · rintro ⟨y, hy⟩; exact ⟨y, hy.symm⟩
    · rintro ⟨y, hy⟩; exact ⟨y, hy.symm⟩
  · apply (Set.finite_Iic χ.natAbs).subset
    intro n hn
    simp only [Set.mem_setOf_eq] at hn
    simp only [Set.mem_Iic]
    have h1 : n ∣ χ.natAbs := Int.natCast_dvd.mp hn
    exact Nat.le_of_dvd (Int.natAbs_pos.mpr hχ) h1

/-- On a surface with `χ = -6` (Bring's surface, genus 4) the obstruction
vanishes exactly at `n ∈ {1, 2, 3, 6}`. -/
theorem kummer_chi_neg_six (n : ℕ) (hn : 0 < n) :
    ((-6 : ℤ) : ZMod n) = 0 ↔ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 6 := by
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd, Int.dvd_neg]
  have : (n : ℤ) ∣ 6 ↔ n ∣ 6 := by exact_mod_cast Iff.rfl
  rw [this]
  constructor
  · intro h
    have hle : n ≤ 6 := Nat.le_of_dvd (by norm_num) h
    revert h
    interval_cases n <;> decide
  · rintro (rfl | rfl | rfl | rfl) <;> decide

/-! ### Items 1, 3 (arithmetic) and 5, bundled -/

universe w' w v u

/-- **`thm:qu-to-qou`, the proved items.**

* (1) a strictly dropping sequence of Krull dimensions starting at `d 0` reaches
  `0` at a first step `m ≤ d 0`;
* (3, arithmetic) for `n ≥ 1`, `χ` is `n` times an integer iff its class in
  `ℤ/n` vanishes iff `n ∣ χ`, and if `χ ≠ 0` only finitely many `n` qualify;
* (5) for a central extension `X` of presheaves of groups and a `𝒢`-cocycle `γ`
  with a local lift `ξ` on overlaps, `γ` lifts to an `𝓔`-cocycle iff the
  obstruction 2-cocycle of `ξ` is a Čech coboundary.

Items 2 and 4 are cited (Milnor–Stasheff Cor. 11.12; Forster Thm. 17.14) and
are not encoded here. -/
theorem qu_to_qou_items
    -- item 1
    (d : ℕ → ℕ) (hstrict : ∀ n, 0 < d n → d (n + 1) < d n)
    -- item 3
    (χ : ℤ)
    -- item 5
    {C : Type u} [Category.{v} C] {I : Type w'} {U : I → C}
    {𝒜 𝓔 𝒢 : Cᵒᵖ ⥤ GrpCat.{w}} (X : CentralExtension.PresheafCentralExtension 𝒜 𝓔 𝒢)
    (γ : PresheafOfGroups.OneCocycle 𝒢 U) (ξ : PresheafOfGroups.OneCochain 𝓔 U)
    (hξ : ∀ (i j : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j),
      X.π.app (op T) (ξ.ev i j a b) = γ.ev i j a b) :
    (∃ m, m ≤ d 0 ∧ d m = 0 ∧ ∀ k < m, 0 < d k) ∧
    ((∀ n : ℕ, 0 < n →
      ((∃ y : ℤ, (n : ℤ) * y = χ) ↔ ((χ : ZMod n) = 0)) ∧
      (((χ : ZMod n) = 0) ↔ (n : ℤ) ∣ χ)) ∧
      (χ ≠ 0 → Set.Finite {n : ℕ | (n : ℤ) ∣ χ})) ∧
    ((∃ η : PresheafOfGroups.OneCocycle 𝓔 U, ∀ (i j : I) ⦃T : C⦄ (a : T ⟶ U i)
        (b : T ⟶ U j), X.π.app (op T) (η.ev i j a b) = γ.ev i j a b) ↔
      ∃ α : PresheafOfGroups.OneCochain 𝒜 U, ∀ (i j k : I) ⦃T : C⦄ (a : T ⟶ U i)
        (b : T ⟶ U j) (c : T ⟶ U k),
        (X.obstruction γ ξ hξ).ev i j k a b c =
          α.ev i j a b * α.ev j k b c * (α.ev i k a c)⁻¹) :=
  ⟨descent_terminates d hstrict, kummer_arithmetic χ, X.exists_lift_iff γ ξ hξ⟩

end QOU.LiftingDescent.QuToQou
