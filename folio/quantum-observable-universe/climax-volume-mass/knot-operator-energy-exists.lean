import QOU.Core.Basic

/-!
# QOU.BraidKnot.KnotOperatorEnergy.exists

Existence of the knot operator energy record at a given partition and `q`.

**Previously this constructed the junk record
`{ partition := [1], q := 0, shadowPrice := 0 }`.** That proved the *type* was
inhabited, not that any partition has a shadow price — the same vacuity that
`prop:confinement-level-exists` carried. Over the refactored structure the
construction is real: given the LP-dual value map, the record is built from it
and `shadowPrice_eq` holds by `rfl`.

Note what this does and does not say. The mathematical content — that the LP
dual exists and is unique (Schrijver §7.4) — now sits explicitly in the
`dualValue` parameter the caller supplies, rather than being smuggled in by a
witness that ignored its own indices. Bean `qou-9yt9`.

LaTeX: `\label{prop:knot-operator-energy-exists}`
-/

namespace QOU.BraidKnot

universe u

/-! The structure is inlined from `def:knot-operator-energy` so this standalone
content-block file elaborates on its own; there is no library module for it. -/

/-- **Knot operator energy** at substrate parameter `q : R`.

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

/-- The record built from the LP-dual value map. -/
-- Ref: [leitner2026] braids-and-knots/knot-operator-energy
def KnotOperatorEnergy.ofDualValue {R : Type u} [CommRing R]
    (dualValue : List ℕ → R → R) (partition : List ℕ) (q : R) :
    KnotOperatorEnergy dualValue partition q :=
  { shadowPrice := dualValue partition q, shadowPrice_eq := rfl }

/-- **Existence of the knot operator energy.** -/
-- Ref: [leitner2026] braids-and-knots/knot-operator-energy
theorem KnotOperatorEnergy.exists {R : Type u} [CommRing R]
    (dualValue : List ℕ → R → R) (partition : List ℕ) (q : R) :
    Nonempty (KnotOperatorEnergy dualValue partition q) :=
  ⟨KnotOperatorEnergy.ofDualValue dualValue partition q⟩

/-! ## The shadow price and its energy, from the generic locus

The theorems below carry the content of `prop:knot-operator-energy-exists`
ring-first, with no fraction.  `F` stands for `[k]_q!`, `P` for the product
`∏_{b ∈ λ} [h(b)]_q` of quantum hook lengths and `t` for the unit `q^{c_λ}`;
`d` is the quantum dimension `d_λ(q)` and `w` the Wedderburn weight `w_λ(q)`.
The quantum hook-length formula is the relation `d · P = t · F`, and the
definition of the weight is `F · w = d²`.  The generic locus is `F` a unit
(over a field: `[k]_q! ≠ 0`).

* `d` is then a unit: `d · P` equals the unit `t · F`.
* The shadow price `u = w/d − 1/F` is, with denominators cleared, the unique
  `u` with `F · u = d − 1`; any such `u` satisfies `F · d · u = F · w − d`,
  which is `u = w/d − 1/F` multiplied through by the unit `F · d`.
* The energy `|u|` for an absolute value `abv` is then one element of the
  image of `abv`. -/

/-- **Existence of the shadow price** (`prop:knot-operator-energy-exists`, ring
    part).  In the generic locus (`F = [k]_q!` a unit), with the quantum
    hook-length relation `d · P = t · F` (`t = q^{c_λ}` a unit) and the weight
    relation `F · w = d²`: the quantum dimension `d` is a unit, there is exactly
    one `u` with `F · u = d − 1`, and that `u` is the shadow price
    `w/d − 1/F` in cleared form `F · d · u = F · w − d`. -/
-- Ref: [leitner2026] climax-volume-mass/knot-operator-energy-exists
theorem knotShadowPrice_exists {R : Type u} [CommRing R]
    (F P t d w : R) (hF : IsUnit F) (ht : IsUnit t)
    (hhook : d * P = t * F) (hw : F * w = d ^ 2) :
    IsUnit d ∧ (∃! u : R, F * u = d - 1) ∧
      ∀ u : R, F * u = d - 1 → F * d * u = F * w - d := by
  refine ⟨?_, ?_, ?_⟩
  · have h : IsUnit (d * P) := hhook ▸ ht.mul hF
    exact isUnit_of_mul_isUnit_left h
  · obtain ⟨G, rfl⟩ := hF
    refine ⟨↑G⁻¹ * (d - 1), ?_, ?_⟩
    · show (G : R) * (↑G⁻¹ * (d - 1)) = d - 1
      rw [← mul_assoc, Units.mul_inv, one_mul]
    · intro v hv
      calc v = ↑G⁻¹ * ((G : R) * v) := by rw [← mul_assoc, Units.inv_mul, one_mul]
        _ = ↑G⁻¹ * (d - 1) := by rw [hv]
  · intro u hu
    calc F * d * u = d * (F * u) := by ring
      _ = d * (d - 1) := by rw [hu]
      _ = d ^ 2 - d := by ring
      _ = F * w - d := by rw [hw]

/-- **Existence of the knot operator energy** (`prop:knot-operator-energy-exists`).
    For an absolute value `abv : R → S`, in the generic locus and under the
    hook-length relation, there is exactly one energy value `E ∈ abv(R)` of the
    form `E = abv u` with `F · u = d − 1`: the energy `|u_λ(q)|` exists in the
    absolute-value image and is determined by `F` and `d`. -/
-- Ref: [leitner2026] climax-volume-mass/knot-operator-energy-exists
theorem knotOperatorEnergy_exists {R S : Type*} [CommRing R] [Semiring S] [PartialOrder S]
    (abv : AbsoluteValue R S)
    (F P t d w : R) (hF : IsUnit F) (ht : IsUnit t)
    (hhook : d * P = t * F) (hw : F * w = d ^ 2) :
    ∃! E : S, E ∈ Set.range abv ∧ ∃ u : R, F * u = d - 1 ∧ E = abv u := by
  obtain ⟨-, ⟨u, hu, huniq⟩, -⟩ := knotShadowPrice_exists F P t d w hF ht hhook hw
  refine ⟨abv u, ⟨⟨u, rfl⟩, u, hu, rfl⟩, ?_⟩
  rintro E ⟨-, v, hv, rfl⟩
  rw [huniq v hv]

end QOU.BraidKnot
