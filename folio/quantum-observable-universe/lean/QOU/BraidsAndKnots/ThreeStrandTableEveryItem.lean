import BraidKnotOctonion.ThreeStrandCharacters
import QOU.BraidsAndKnots.LinkCarrierComponents
import HeckeTemperleyLieb.Fig8SeminormalTrace
import Mathlib.Tactic.Abel

/-!
# The universal braid character formula: every item

`heckeRep` sends a braid on `m + 1` strands into the Hecke algebra `H_{m+1}(q)`, `σᵢ ↦ σᵢ`. For a
braid on three strands the character in the seminormal representation of any larger diagram `λ` is
the sum of the three characters of `H_3(q)` with the numbers of skew tableaux of `λ`.

The three braids of the table are `(σ₁σ₂⁻¹)²`, whose closure is the figure-eight knot, `(σ₁σ₂⁻¹)³`,
whose closure is the Borromean rings, and the identity, whose closure is the unlink of three
components. The theorem records the numbers of components `1`, `3` and `3`.

Base ring: any commutative ring in which `q` and every `1 - q^m`, `m ≠ 0`, are units.
-/

namespace QOU.LinkCarrier.ThreeStrandTable

open Equiv Equiv.Perm QOU.SchurWeyl QOU.SchurWeyl.ThreeStrandCharacters QOU.SchurWeyl.SeminormalRep
open QOU.SchurWeyl.Seminormal QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeDirectedSystem
open QOU.SchurWeyl.Fig8SeminormalTrace QOU.SchurWeyl.Fig8ClassCount QOU.SchurWeyl.MarkovTraceAtOne
open QOU.BraidKnot.YoungTableauStandard QOU.Mathlib

/-- The braid `σ₁σ₂⁻¹` on three strands. -/
def alt : Braid 2 := σ 0 * (σ 1)⁻¹

theorem perm_alt : permHom 2 alt = genPerm 0 * genPerm 1 := by
  rw [alt, _root_.map_mul, _root_.map_inv, permHom_σ, permHom_σ, inv_eq_of_mul_eq_one_left (genPerm_mul_self _)]

theorem cycleCount_of_transitive {f : Perm (Fin 3)} (h : ∀ x, SameCycle f 0 x) : cycleCount f = 1 := by
  rw [cycleCount, Nat.card_eq_one_iff_unique]
  refine ⟨⟨fun a b => ?_⟩, ⟨Quotient.mk _ 0⟩⟩
  induction a using Quotient.ind with
  | _ a => induction b using Quotient.ind with
    | _ b => exact Quotient.sound ((h a).symm.trans (h b))

/-- The closure of `(σ₁σ₂⁻¹)²` is a knot; those of `(σ₁σ₂⁻¹)³` and of the identity have three components. -/
theorem table_components : components (close ⟨2, alt ^ 2⟩) = 1 ∧ components (close ⟨2, alt ^ 3⟩) = 3 ∧
    components (close ⟨2, 1⟩) = 3 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [components_close, braidComponents]
    change cycleCount (permHom 2 (alt ^ 2)) = 1
    rw [map_pow, perm_alt]
    refine cycleCount_of_transitive fun x => ?_
    fin_cases x
    · exact SameCycle.refl _ _
    · exact ⟨2, by decide⟩
    · exact ⟨1, by decide⟩
  · rw [components_close, braidComponents]
    change cycleCount (permHom 2 (alt ^ 3)) = 3
    rw [map_pow, perm_alt, show (genPerm 0 * genPerm 1 : Perm (Fin 3)) ^ 3 = 1 by decide, cycleCount_one,
      Fintype.card_fin]
  · rw [components_close, braidComponents]
    change cycleCount (permHom 2 1) = 3
    rw [map_one, cycleCount_one, Fintype.card_fin]

variable {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1)

/-- The braid `σ₁σ₂⁻¹` in the Hecke algebra. -/
theorem heckeRep_alt : ((heckeRep q qi hqi 2 alt : (Hecke R q qi 2)ˣ) : Hecke R q qi 2) = altWord q qi := by
  have h : ((heckeRep q qi hqi 2 (σ 1))⁻¹ : (Hecke R q qi 2)ˣ).val = Hecke.σ R q qi 2 1 - (q - qi) • 1 := by
    refine Units.inv_eq_of_mul_eq_one_right ?_
    rw [heckeRep_σ, mul_sub, mul_smul_comm, mul_one, Hecke.σ_quadratic_qou R q qi 2 hqi 1]
    abel
  rw [alt, _root_.map_mul, _root_.map_inv, Units.val_mul, heckeRep_σ, h, altWord]

/-- **The universal braid character formula, every item.** Let `q` and every `1 - q^m`, `m ≠ 0`, be units of
the commutative ring `R`, `λ` a diagram with `n + 1 ≥ 3` cells and `ρ_λ` its seminormal representation.

* For every braid `K` on three strands, `χ(K, λ)` is the sum of the three base characters of `K` with the
  numbers of saturated chains from `(3)`, `(2,1)`, `(1,1,1)` to `λ`.
* The base characters of `(σ₁σ₂⁻¹)²` are `1`, `(2 - [3])² - 2`, `1`, those of `(σ₁σ₂⁻¹)³` are
  `1`, `(2 - [3])([3]² - 4[3] + 1)`, `1`, and those of the identity are `1`, `2`, `1`.
* The closures of the three braids have `1`, `3` and `3` components. -/
theorem universal_braid_every_item (hq2 : GenericParameter.GenericUnits q) :
    (∀ (n : ℕ) (hn : 2 ≤ n) {lam : YoungDiagram} (hN : lam.cells.card = n + 1) (K : Braid 2),
      (seminormalRepOf q qi hqi hq2 n hN (heckeInclLE R q qi 2 n hn (heckeRep q qi hqi 2 K))).trace =
        (fDimSkew lam nuRow : R) * chi q qi hqi hq2 card_nuRow (heckeRep q qi hqi 2 K)
          + (fDimSkew lam nuHook : R) * chi q qi hqi hq2 card_nuHook (heckeRep q qi hqi 2 K)
          + (fDimSkew lam nuCol : R) * chi q qi hqi hq2 card_nuCol (heckeRep q qi hqi 2 K)) ∧
    (chi q qi hqi hq2 card_nuRow (heckeRep q qi hqi 2 (alt ^ 2)) = 1 ∧
      chi q qi hqi hq2 card_nuHook (heckeRep q qi hqi 2 (alt ^ 2)) = (2 - three q qi) ^ 2 - 2 ∧
      chi q qi hqi hq2 card_nuCol (heckeRep q qi hqi 2 (alt ^ 2)) = 1) ∧
    (chi q qi hqi hq2 card_nuRow (heckeRep q qi hqi 2 (alt ^ 3)) = 1 ∧
      chi q qi hqi hq2 card_nuHook (heckeRep q qi hqi 2 (alt ^ 3)) =
        (2 - three q qi) * (three q qi ^ 2 - 4 * three q qi + 1) ∧
      chi q qi hqi hq2 card_nuCol (heckeRep q qi hqi 2 (alt ^ 3)) = 1) ∧
    (chi q qi hqi hq2 card_nuRow (heckeRep q qi hqi 2 1) = 1 ∧
      chi q qi hqi hq2 card_nuHook (heckeRep q qi hqi 2 1) = 2 ∧
      chi q qi hqi hq2 card_nuCol (heckeRep q qi hqi 2 1) = 1) ∧
    components (close ⟨2, alt ^ 2⟩) = 1 ∧ components (close ⟨2, alt ^ 3⟩) = 3 ∧
      components (close ⟨2, 1⟩) = 3 := by
  refine ⟨fun n hn lam hN K => three_strand_character q qi hqi hq2 n hn hN _, ?_, ?_, ?_, table_components⟩
  · rw [map_pow, Units.val_pow_eq_pow_val, heckeRep_alt]; exact figureEight_row q qi hqi hq2
  · rw [map_pow, Units.val_pow_eq_pow_val, heckeRep_alt]; exact borromean_row q qi hqi hq2
  · rw [map_one, Units.val_one]
    exact ⟨(row_values q qi hqi hq2).1, (hook_values q qi hqi hq2).1, (col_values q qi hqi hq2).1⟩

end QOU.LinkCarrier.ThreeStrandTable
