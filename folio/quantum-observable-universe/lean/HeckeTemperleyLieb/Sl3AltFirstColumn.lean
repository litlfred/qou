import HeckeTemperleyLieb.ColSuperstandardSYT
import HeckeTemperleyLieb.SytMathlibBridge
import HeckeTemperleyLieb.SeminormalRep
import QOU.MassTheory.BridgeASl3Tower
import HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

/-!
# The sign character, the column-superstandard tableau, and `Alt₄` at every level

Let `μ` have at least four rows and let `T` be its column-superstandard standard tableau, so
`1, 2, 3, 4` fill the first column. In the seminormal representation each of `σ₀, σ₁, σ₂` acts
on the basis vector `v_T` by `−q⁻¹` (same-column eigenvalue), so the four-strand
`q`-antisymmetriser `Alt₄` acts on `v_T` by its value under the sign character,
`χ(Alt₄) = Σ_{w ∈ S₄} q^{−2ℓ(w)}`. This file holds the ring-level, basis-free half; the
coordinate statement on the seminormal matrix unit is in `BraidKnotOctonion.Sl3AltBlockUnits`.

* `signChar`: the sign character `H₄(q) → R`, `σᵢ ↦ −qi`; `signChar_alt4` computes
  `χ(Alt₄) = (1 + qi²)(1 + qi² + qi⁴)(1 + qi² + qi⁴ + qi⁶)`.
* `mul_eigen_of_gen`: if every generator acts on `E` by `−qi`, every `x` acts by `χ(x)`.
* `label_firstCol`: in the column-superstandard filling the cell `(i, 0)` carries label `i`.
* `colSYT`: the column-superstandard tableau, with `1, …, k` down the first column.
* `iota`: the inclusion `H₄(q) → H_{m+4}(q)`, sending `Alt₄` to `altAt`.
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false

namespace HeckeTemperleyLieb.Sl3AltFirstColumn

open QOU.SchurWeyl QOU.MassTheory.BridgeASl3Tower
open QOU.BraidKnot.ColSuperstandardTableau QOU.BraidKnot

section Sign

variable (R : Type*) [CommRing R] (q qi : R) (n : ℕ)

/-- The sign character of `H_n(q)`: every generator goes to `−qi`. -/
noncomputable def signChar : Hecke R q qi n →ₐ[R] R :=
  Hecke.lift R q qi n (fun _ => -qi)
    (fun _ => by simp only [smul_eq_mul, mul_one]; ring)
    (fun _ _ => by ring)
    (fun _ _ _ => by ring)

@[simp] theorem signChar_σ (i : Fin n) : signChar R q qi n (Hecke.σ R q qi n i) = -qi := by
  simp [signChar]

/-- **The sign character of `Alt₄`.** -/
theorem signChar_alt4 :
    signChar R q qi 3 (alt4 q qi) =
      (1 + qi ^ 2) * (1 + qi ^ 2 + qi ^ 4) * (1 + qi ^ 2 + qi ^ 4 + qi ^ 6) := by
  simp only [alt4, A123, map_mul, map_add, map_sub, map_smul, map_one, signChar_σ,
    smul_eq_mul, F]
  ring

/-- If every generator acts on `E` by `−qi` (from the left, through `ρ`), every element acts
by its sign character. -/
theorem mul_eigen_of_gen {A : Type*} [Ring A] [Algebra R A] (ρ : Hecke R q qi n →ₐ[R] A)
    (E : A) (hE : ∀ i, ρ (Hecke.σ R q qi n i) * E = (-qi) • E) (x : Hecke R q qi n) :
    ρ x * E = signChar R q qi n x • E := by
  have hx : x ∈ Algebra.adjoin R (Set.range (Hecke.σ R q qi n)) := by
    rw [HeckeInclusion.adjoin_range_σ_eq_top]; trivial
  induction hx using Algebra.adjoin_induction with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    rw [hE, signChar_σ]
  | algebraMap r =>
    rw [AlgHom.commutes, AlgHom.commutes, Algebra.algebraMap_eq_smul_one, smul_mul_assoc,
      one_mul, Algebra.algebraMap_self_apply]
  | add y z _ _ hy hz => rw [map_add, add_mul, hy, hz, map_add, add_smul]
  | mul y z _ _ hy hz => rw [map_mul, mul_assoc, hz, mul_smul_comm, hy, smul_smul, map_mul,
      mul_comm]

end Sign


section FirstColumn

variable {μ : YoungDiagram}

/-- In the column-superstandard filling, the cell `(i, 0)` carries label `i`. -/
theorem label_firstCol {i : ℕ} (h : (i, 0) ∈ μ) :
    SpechtStandardBasis.labelAt (colSuperstandard μ) h = i := by
  set l := (colSuperstandard μ).symm ⟨(i, 0), (YoungDiagram.mem_cells (i, 0)).2 h⟩ with hl
  have hcell : (colSuperstandard μ l : ℕ × ℕ) = (i, 0) := by rw [hl, Equiv.apply_symm_apply]
  show l.val = i
  have hcard : (Finset.Iio l).card = l.val := Fin.card_Iio l
  rw [← hcard]
  refine (Finset.card_bij (fun m _ => (colSuperstandard μ m : ℕ × ℕ).1) ?_ ?_ ?_).trans
    (Finset.card_range i)
  · intro m hm
    rw [Finset.mem_Iio, lt_iff_colRow, hcell] at hm
    rw [Finset.mem_range]
    rcases hm with h0 | ⟨_, h1⟩
    · exact absurd h0 (Nat.not_lt_zero _)
    · exact h1
  · intro a ha b hb hab
    rw [Finset.mem_Iio, lt_iff_colRow, hcell] at ha hb
    have ca : (colSuperstandard μ a : ℕ × ℕ).2 = 0 := by
      rcases ha with h0 | ⟨h0, _⟩
      · exact absurd h0 (Nat.not_lt_zero _)
      · exact h0
    have cb : (colSuperstandard μ b : ℕ × ℕ).2 = 0 := by
      rcases hb with h0 | ⟨h0, _⟩
      · exact absurd h0 (Nat.not_lt_zero _)
      · exact h0
    apply (colSuperstandard μ).injective
    apply Subtype.ext
    exact Prod.ext hab (ca.trans cb.symm)
  · intro r hr
    rw [Finset.mem_range] at hr
    have hr0 : (r, 0) ∈ μ := μ.up_left_mem (le_of_lt hr) (le_refl 0) h
    refine ⟨(colSuperstandard μ).symm ⟨(r, 0), (YoungDiagram.mem_cells (r, 0)).2 hr0⟩, ?_, ?_⟩
    · rw [Finset.mem_Iio, lt_iff_colRow, hcell, Equiv.apply_symm_apply]
      exact Or.inr ⟨rfl, hr⟩
    · simp only [Equiv.apply_symm_apply]

/-- The column-superstandard tableau as a (one-based) standard Young tableau. -/
noncomputable def colSYT (μ : YoungDiagram) : QOU.Mathlib.StandardYoungTableau μ :=
  (colSuperstandardSYT μ).toMathlib

theorem colSYT_entry_firstCol {i : ℕ} (h : (i, 0) ∈ μ) : (colSYT μ).entry i 0 = i + 1 := by
  have := label_firstCol h
  simp only [colSYT, QOU.Mathlib.StandardYoungTableau.entry, QOU.BraidKnot.StandardYoungTableau.toMathlib,
    colSuperstandardSYT, SpechtStandardBasis.sytOfStrict]
  show (if (i, 0) ∈ μ then (if h : (i, 0) ∈ μ then SpechtStandardBasis.labelAt (colSuperstandard μ) h
    else 0) + 1 else 0) = i + 1
  rw [if_pos h, dif_pos h, this]

theorem cellOf_colSYT {i : ℕ} (h : (i, 0) ∈ μ) : TableauCells.cellOf (colSYT μ) (i + 1) = (i, 0) :=
  TableauCells.cellOf_unique _ ((YoungDiagram.mem_cells _).2 h) (colSYT_entry_firstCol h)

end FirstColumn


section Iota

open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

variable (R : Type*) [CommRing R] (q qi : R)

/-- The inclusion `H₄(q) → H_{m+4}(q)` on the first three generators. -/
noncomputable def iota : (m : ℕ) → Hecke R q qi 3 →ₐ[R] Hecke R q qi (m + 3)
  | 0 => AlgHom.id R _
  | m + 1 => (heckeEmbed R q qi (m + 3)).comp (iota m)

theorem iota_alt4 (m : ℕ) : iota R q qi m (alt4 q qi) = altAt R q qi m := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [iota, AlgHom.comp_apply, ih]; rfl

theorem iota_σ (m : ℕ) (i : Fin 3) :
    iota R q qi m (Hecke.σ R q qi 3 i) = Hecke.σ R q qi (m + 3) ⟨i, by omega⟩ := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [iota, AlgHom.comp_apply, ih, heckeEmbed_σ]; rfl

end Iota


end HeckeTemperleyLieb.Sl3AltFirstColumn
