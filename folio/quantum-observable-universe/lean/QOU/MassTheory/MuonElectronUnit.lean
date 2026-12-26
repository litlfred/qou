/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Group.Int.Defs
import Mathlib.Algebra.Group.Prod
import Mathlib.Algebra.Ring.Int.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The unit of the muon law

The muon law reads `m_μ = m_e · V / ħ²`, where `V` is the volume of the connector of the muon and the electron. The volume is additive and
is zero on a trivial connector. This file asks what can make the electron's mass the unit.

* `no_rule_for_all_pairs`: a function that vanishes on the trivial connector cannot give the mass ratio of a particle to itself, which is 1.
* `ratio_sq_eq_one_of_exchange`: a function that agrees on a connector and its inverse can give both `m_x / m_y` and `m_y / m_x` only if the
  ratio squares to 1.
* `scale_is_free`: the pole relation and additivity hold for every multiple of a mass that satisfies them.
* `mass_eq_volume_add_count`, `exists_mass`: suppose a state carries a volume class and a whole number, and the mass is a multiple `s` of the
  volume on the first part. Then the mass is `s · vol + n · u`, with `u` the mass of one counted unit, and `s` and `u` are arbitrary.
* `unit_law_forces`: let the volume satisfy no integer relation with 1, and let `s` be a rational multiple `a / b` of `u`. Then the muon law with
  unit `u` holds only for `a = b` and when the muon carries no counted unit.

No measured value enters.
-/

namespace QOU.MassTheory.MuonElectronUnit

variable {R : Type*} [CommRing R]

/-- No function that is zero on the trivial connector gives the ratio 1 of a particle to itself. -/
theorem no_rule_for_all_pairs [Nontrivial R] {C P : Type*} [Zero C] (F : C → R) (hF : F 0 = 0) (conn : P → P → C)
    (hconn : ∀ x, conn x x = 0) (ratio : P → P → R) (hratio : ∀ x, ratio x x = 1) (x : P) :
    ratio x x ≠ F (conn x x) := by
  rw [hratio, hconn, hF]
  exact one_ne_zero

/-- A function that takes the same value on a connector and on its inverse gives reciprocal ratios only if they square to 1. -/
theorem ratio_sq_eq_one_of_exchange {C : Type*} [Neg C] (F : C → R) (hF : ∀ c, F (-c) = F c) {c : C} {r r' : R}
    (hr : r = F c) (hr' : r' = F (-c)) (hinv : r * r' = 1) : r ^ 2 = 1 := by
  rw [hF, ← hr] at hr'
  rw [hr'] at hinv
  rw [pow_two, hinv]

/-- Additivity and the pole relation `h² · dressed = undressed` survive multiplication by any constant. -/
theorem scale_is_free {B : Type*} [AddCommGroup B] (h s : R) (bare dressed : B →+ R)
    (hpole : ∀ b, h ^ 2 * dressed b = bare b) :
    ∀ b, h ^ 2 * ((AddMonoidHom.mulLeft s).comp dressed) b = ((AddMonoidHom.mulLeft s).comp bare) b := by
  intro b
  simp only [AddMonoidHom.comp_apply, AddMonoidHom.coe_mulLeft]
  rw [← hpole b]
  ring

variable {B : Type*} [AddCommGroup B]

/-- An additive mass that is `s · vol` on the volume part is `s · vol + n · u`, with `u` the mass of one counted unit. -/
theorem mass_eq_volume_add_count (vol : B →+ R) (m : B × ℤ →+ R) (s : R) (hs : ∀ b, m (b, 0) = s * vol b) (b : B) (n : ℤ) :
    m (b, n) = s * vol b + n * m (0, 1) := by
  have h1 : ((b, n) : B × ℤ) = (b, 0) + n • ((0, 1) : B × ℤ) := by
    ext <;> simp
  rw [h1, map_add, map_zsmul, hs, zsmul_eq_mul]

/-- The two scales are independent: every pair `s, u` occurs. -/
theorem exists_mass (vol : B →+ R) (s u : R) :
    ∃ m : B × ℤ →+ R, (∀ b, m (b, 0) = s * vol b) ∧ m (0, 1) = u := by
  refine ⟨((AddMonoidHom.mulLeft s).comp vol).coprod ((AddMonoidHom.mulRight u).comp (Int.castAddHom R)), ?_, ?_⟩
  · intro b; simp
  · simp

/-- Suppose the undressed muon has volume `V` and carries `n` counted units, and the muon law holds with the counted unit `u` as unit.
If `V` satisfies no integer relation with 1 and `b · s = a · u` with `b ≠ 0`, then `a = b` and `n = 0`. -/
theorem unit_law_forces {V s u : R} {a b n : ℤ} (hV : ∀ i j : ℤ, (i : R) * V = j → i = 0 ∧ j = 0)
    (hu : ∀ x : R, u * x = 0 → x = 0) (hb : b ≠ 0) (hs : (b : R) * s = a * u) (hlaw : s * V + n * u = u * V) :
    a = b ∧ n = 0 := by
  have h0 : u * (((b - a : ℤ) : R) * V - ((b * n : ℤ) : R)) = 0 := by
    push_cast
    linear_combination V * hs - (b : R) * hlaw
  obtain ⟨h1, h2⟩ := hV _ _ (sub_eq_zero.mp (hu _ h0))
  exact ⟨by omega, (mul_eq_zero.mp h2).resolve_left hb⟩

end QOU.MassTheory.MuonElectronUnit
