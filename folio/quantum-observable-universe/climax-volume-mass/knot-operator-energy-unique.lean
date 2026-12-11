import QOU.Core.Basic
import HeckeTemperleyLieb.SchurElementQFactorialProduct

/-!
# QOU.BraidKnot.KnotOperatorEnergy.shadowPrice_unique

The shadow price `y_λ(q) ∈ R` is uniquely determined by the partition and the
aether parameter.

**This file previously carried `axiom KnotOperatorEnergy.shadowPrice_canonical`
and derived uniqueness from it.** That axiom was FALSE: the old plain structure
had `shadowPrice` as a free field, so `⟨[], 0, 0, none⟩` and `⟨[], 0, 1, none⟩`
agreed on `partition` and `q` while differing in `shadowPrice`. Its own
docstring named the repair as pending — *"a structure refactor carrying the
LP-canonicity as a proof field"* — which is now done in
`def:knot-operator-energy`. Uniqueness below is a **theorem** over the
refactored structure and depends on no axioms. Bean `qou-9yt9`.

LaTeX: `\label{prop:knot-operator-energy-unique}`
-/

namespace QOU.BraidKnot

universe u

/-! The structure is inlined from `def:knot-operator-energy` so this standalone
content-block file elaborates on its own; there is no library module for it. -/

/-- **Knot operator energy** at aether parameter `q : R`.

    `dualValue` is the LP-dual value map `(λ, q) ↦ y_λ(q)`, carried as a
    **parameter** — a function of the indexing data — rather than as a free
    field. That is the repair: `shadowPrice` is now pinned to it by
    `shadowPrice_eq` instead of chosen independently of `partition` and `q`.

    Until 2026-09-06 this was a plain structure with `shadowPrice : R` free,
    plus `axiom KnotOperatorEnergy.shadowPrice_canonical` asserting that two
    records agreeing on `partition` and `q` share a `shadowPrice`. **That axiom
    was false** — `⟨[], 0, 0, none⟩` and `⟨[], 0, 1, none⟩` refute it — and its
    own docstring said why: closing it *"requires ... a structure refactor
    carrying the LP-canonicity as a proof field."* Bean `qou-9yt9`.

    The determining map is a FUNCTION, not a relation with a uniqueness field:
    a structure carrying its own conclusion would be the self-assuming
    projection AGENTS.md §3b-cond item 5 forbids. Here uniqueness is a
    consequence of functionality, not an assumption. -/
-- Ref: [schrijver1986theory] Schrijver, "Theory of Linear and Integer Programming," Wiley 1986
-- Ref: [leitner2026] prop:mass-coefficient-shadow-price
structure KnotOperatorEnergy {R : Type u} [CommRing R]
    (dualValue : List ℕ → R → R) (partition : List ℕ) (q : R) where
  /-- Shadow price `y_λ(q) ∈ R` (algebraic, base-ring-independent). -/
  shadowPrice : R
  /-- and it IS the LP-dual value for this partition at this `q`. -/
  shadowPrice_eq : shadowPrice = dualValue partition q
  /-- Energy `|y_λ(q)|` in the absolute-value image, when defined. -/
  energy : Option R := none

/-- **Uniqueness of the shadow price** — a theorem, not an axiom.

    Both records pin `shadowPrice` to the same `dualValue partition q`, so they
    agree. Uniqueness is a consequence of `dualValue` being a function; nothing
    assumes it. -/
-- Ref: [schrijver1986theory] Schrijver, "Theory of Linear and Integer Programming," Wiley 1986
-- Ref: [leitner2026] braids-and-knots/knot-operator-energy
theorem KnotOperatorEnergy.shadowPrice_unique {R : Type u} [CommRing R]
    {dualValue : List ℕ → R → R} {partition : List ℕ} {q : R}
    (E₁ E₂ : KnotOperatorEnergy dualValue partition q) :
    E₁.shadowPrice = E₂.shadowPrice := by
  rw [E₁.shadowPrice_eq, E₂.shadowPrice_eq]

/-! ## The closed-form shadow price on the generic locus (2026-12-11)

Inlined from `knot-operator-energy-exists.lean` so this standalone file
elaborates on its own.

The record above carries the shadow price as a parameter. The block's
statement is about the closed form
`u_λ(q) = w_λ(q)/d_λ(q) − 1/[k]_q!`, with `w_λ = d_λ²/[k]_q!` and `d_λ` the
quantum dimension given by the hook-length formula. This section formalises
that closed form and the existence argument of the narrative proof, ring-first
(`[CommRing R]`, `q` a unit, no `[Field]`):

* the generic locus is `IsUnit [k]_Q!` (in a field: `[k]_Q! ≠ 0`);
* every hook `q`-integer divides `[k]_Q!` (each hook length `h` has
  `1 ≤ h ≤ k`), so it is a unit too (`hookQInt_isUnit`);
* hence the Schur element `c_λ = Q^{−n(λ)} ∏_{b∈λ} [h(b)]_Q` and the quantum
  dimension `d_λ = [k]_Q!/c_λ` are units (`qDim_isUnit`);
* hence `u_λ = (d_λ − 1)/[k]_Q!` is an honest element of `R`
  (`shadowPriceU_eq`), and `E = |u_λ|` lies in the image of the absolute value.

Inverses are `Ring.inverse`, which is the true inverse on units; on the generic
locus every inverse used is of a unit, so no junk value enters. Convention: the
`q`-integers are the geometric ones `[n]_Q = 1 + Q + ⋯ + Q^{n−1}` (the Poincaré
normalisation); the balanced `[n]_q` differs from `[n]^{geo}_{q²}` by the unit
`q^{−(n−1)}`, which changes neither the generic locus nor any unit statement. -/

namespace KnotOperatorEnergy

open QOU.Hecke.SchurElementQFactorialProduct
open QOU.QBeta.WenzlWeight (hook)
open QOU.QInteger (qIntGeo)

variable {R : Type u} [CommRing R]

/-- `[h]_Q` divides `[k]_Q!` whenever `1 ≤ h ≤ k`: it is one of the factors. -/
theorem qIntGeo_dvd_qFactGeo (Q : R) {h k : ℕ} (h1 : 1 ≤ h) (hk : h ≤ k) :
    qIntGeo Q h ∣ qFactGeo Q k := by
  unfold qFactGeo
  have hmem : h - 1 ∈ Finset.range k := Finset.mem_range.mpr (by omega)
  have hd := Finset.dvd_prod_of_mem (fun j => qIntGeo Q (j + 1)) hmem
  simpa [Nat.sub_add_cancel h1] using hd

/-- On the generic locus every hook `q`-integer of `λ ⊢ k` is a unit. -/
theorem hookQInt_isUnit (Q : R) (μ : YoungDiagram)
    (hgen : IsUnit (qFactGeo Q μ.cells.card)) {x : ℕ × ℕ} (hx : x ∈ μ.cells) :
    IsUnit (qIntGeo Q (hook μ x)) := by
  obtain ⟨h1, h2⟩ := hook_bounds_of_mem_cells hx
  exact isUnit_of_dvd_unit (qIntGeo_dvd_qFactGeo Q h1 h2) hgen

/-- On the generic locus the Schur element `c_λ(Q)` is a unit. -/
theorem schurLaurent_isUnit (Q : Rˣ) (μ : YoungDiagram)
    (hgen : IsUnit (qFactGeo (Q : R) μ.cells.card)) :
    IsUnit (schurLaurent Q μ) := by
  unfold schurLaurent schurHookProd
  refine IsUnit.mul ((Units.isUnit _).pow _) ?_
  exact Finset.prod_induction _ IsUnit (fun _ _ ha hb => ha.mul hb) isUnit_one
    (fun x hx => hookQInt_isUnit (Q : R) μ hgen hx)

/-- Quantum dimension `d_λ(Q) = [k]_Q! / c_λ(Q)` (generic degree; hook-length
    formula). -/
noncomputable def qDim (Q : Rˣ) (μ : YoungDiagram) : R :=
  qFactGeo (Q : R) μ.cells.card * Ring.inverse (schurLaurent Q μ)

/-- Wedderburn weight `w_λ = d_λ² / [k]_Q!`. -/
noncomputable def wedderburnWeight (Q : Rˣ) (μ : YoungDiagram) : R :=
  qDim Q μ ^ 2 * Ring.inverse (qFactGeo (Q : R) μ.cells.card)

/-- Shadow price `u_λ = w_λ / d_λ − 1 / [k]_Q!`. -/
noncomputable def shadowPriceU (Q : Rˣ) (μ : YoungDiagram) : R :=
  wedderburnWeight Q μ * Ring.inverse (qDim Q μ) -
    Ring.inverse (qFactGeo (Q : R) μ.cells.card)

/-- Knot operator energy `E(λ, q) = |u_λ(q)|` for an absolute value `abv`. -/
noncomputable def energyAbs {S : Type*} [Semiring S] [PartialOrder S]
    (abv : AbsoluteValue R S) (Q : Rˣ) (μ : YoungDiagram) : S :=
  abv (shadowPriceU Q μ)

/-- On the generic locus the quantum dimension is a unit. -/
theorem qDim_isUnit (Q : Rˣ) (μ : YoungDiagram)
    (hgen : IsUnit (qFactGeo (Q : R) μ.cells.card)) : IsUnit (qDim Q μ) := by
  obtain ⟨c, hc⟩ := schurLaurent_isUnit Q μ hgen
  unfold qDim
  rw [← hc, Ring.inverse_unit]
  exact hgen.mul (Units.isUnit _)

/-- On the generic locus `u_λ = (d_λ − 1) / [k]_Q!`: the two inverses in the
    definition are inverses of units, and `w_λ/d_λ = d_λ/[k]_Q!`. -/
theorem shadowPriceU_eq (Q : Rˣ) (μ : YoungDiagram)
    (hgen : IsUnit (qFactGeo (Q : R) μ.cells.card)) :
    shadowPriceU Q μ = (qDim Q μ - 1) * Ring.inverse (qFactGeo (Q : R) μ.cells.card) := by
  obtain ⟨d, hd⟩ := qDim_isUnit Q μ hgen
  obtain ⟨f, hf⟩ := hgen
  unfold shadowPriceU wedderburnWeight
  rw [← hd, ← hf, Ring.inverse_unit, Ring.inverse_unit]
  have h1 : (d : R) * ((d⁻¹ : Rˣ) : R) = 1 := Units.mul_inv d
  linear_combination ((d : R) * ((f⁻¹ : Rˣ) : R)) * h1

/-- **Uniqueness of the shadow price.** On the generic locus `u_λ` is the
    *only* element `u` of `R` with `u · [k]_q! = d_λ − 1`: it is fixed by `λ`
    and `q` alone, with no choice among LP dual optima. -/
theorem shadowPriceU_unique (Q : Rˣ) (μ : YoungDiagram)
    (hgen : IsUnit (qFactGeo (Q : R) μ.cells.card)) (u : R) :
    u * qFactGeo (Q : R) μ.cells.card = qDim Q μ - 1 ↔ u = shadowPriceU Q μ := by
  rw [shadowPriceU_eq Q μ hgen]
  obtain ⟨f, hf⟩ := hgen
  rw [← hf, Ring.inverse_unit]
  constructor
  · intro h
    rw [← h, mul_assoc, Units.mul_inv, mul_one]
  · intro h
    rw [h, mul_assoc, Units.inv_mul, mul_one]

/-- **Uniqueness of the knot operator energy** (`prop:knot-operator-energy-unique`).
    On the generic locus, (1) the shadow price is the unique solution `u` of
    `u · [k]_q! = d_λ − 1`, so `E = |u_λ|_v` is determined by `λ`, `q` and the
    absolute value; and (2) for equivalent absolute values
    `|·|_{v'} = |·|_v^s` the energies satisfy `E_{v'} = E_v^s`. -/
theorem energy_unique (Q : Rˣ) (μ : YoungDiagram)
    (hgen : IsUnit (qFactGeo (Q : R) μ.cells.card))
    (abv abv' : AbsoluteValue R ℝ) (s : ℝ) (hs : ∀ x, abv' x = abv x ^ s) :
    (∀ u : R, u * qFactGeo (Q : R) μ.cells.card = qDim Q μ - 1 →
        abv u = energyAbs abv Q μ) ∧
      energyAbs abv' Q μ = energyAbs abv Q μ ^ s := by
  refine ⟨fun u hu => ?_, hs _⟩
  rw [(shadowPriceU_unique Q μ hgen u).mp hu]
  rfl

end KnotOperatorEnergy

end QOU.BraidKnot
