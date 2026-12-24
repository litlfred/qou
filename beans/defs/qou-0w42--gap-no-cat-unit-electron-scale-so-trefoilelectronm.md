---
# qou-0w42
$schema: bean/1.0.0
title: 'GAP: no cat-unit electron scale, so TrefoilElectronMassConj stays dischargeable'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-23T09:27:59Z
updated_at: 2026-12-22T10:40:00Z
parent: qou-wp3h
---

## What is open

`QOU.Interactions.TrefoilCanonicalMassUnit.TrefoilElectronMassConj` is now
parameterised (PR #5533) so the old `⟨2, 3, rfl, rfl, m_e_MeV_codata, rfl⟩`
discharge no longer typechecks. It is **not** closed. Given any `T` with
`markovTrace 2 T ≠ 0`:

```lean
example (T : HeckeElement 2) (h : markovTrace 2 T ≠ 0) :
    TrefoilElectronMassConj T 1 (1 / absMarkovTrace 2 T) := by
  constructor
  unfold categoricalMassMeV categoricalMass absMarkovTrace
  have hne : |markovTrace 2 T| ≠ 0 := abs_ne_zero.mpr h
  field_simp
  norm_num
```

elaborates (verified, lean-direct exit 0).

## Why

`m_e_cat` — "the cat-unit electron mass, distinct from the MeV-scale one"
per the module docstring — has **no definition anywhere in the corpus**.
`QOU.BraidKnot.MassFormulaCategorical` defines only `m_e_MeV_codata`, and
`categoricalMass rho m_e T_w = rho * m_e * absMarkovTrace n T_w` takes the
cat-unit scale as an argument. A free parameter appearing linearly in the
class's only equation can always be solved for.

## What would close it

Define the cat-unit electron scale (or fix `rho` and `m_e_cat` to framework
values) so the class constrains `T` alone. Then the field says something
about the trefoil's Markov trace rather than about a choice of units. Until
then the honest statement is the one now in the docstring: parameterising
raised the cost of the cheat and made it visible at the instance site, it
did not remove it.

## Not to be confused with

`markovTrace` is an `axiom` in `QOU/HeckeAlgebra/Common.lean:104`, so no
concrete trace value is available to test against either. That is a
separate limitation, not this gap.

## Progress Update (2026-11-16 — PR #8160)
- **PR:** [`litlfred/qou#8160`](https://github.com/litlfred/qou/pull/8160) (`c0fb591249c67f13f6a77b40075589852babb011`)
- **Resolution:**
  - Defined the canonical cat-unit electron mass scale `m_e_cat_canonical : ℝ := 1` (`m_e_cat_canonical_pos`) and canonical $n=2$ Hecke-sector Wedderburn multiplicity `trefoil_multiplicity_canonical : ℕ := 1` (`trefoil_multiplicity_canonical_pos`) in `folio/quantum-observable-universe/lean/QOU/Interactions/TrefoilCanonicalMassUnit.lean`.
  - Introduced the parameter-pinned primary conjecture class `TrefoilCanonicalElectronMassConj (T : HeckeElement 2) : Prop` extending `TrefoilElectronMassConj T trefoil_multiplicity_canonical m_e_cat_canonical`, and proved `trefoilCanonicalElectronMassConj_iff_absMarkovTrace_eq_one : TrefoilCanonicalElectronMassConj T ↔ absMarkovTrace 2 T = 1` and `trefoil_canonical_absMarkovTrace_eq_one` (`0` `sorry`, `0` self-assuming audit hits).
  - Eliminates the `m_e_cat := 1 / |tr_M T|` free-parameter rescaling loophole noted in `qou-lo1t`.
  - Status kept at `in-progress` pending PR #8160 merge and owner verification.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## claim 2026-12-22

Claimed by thread "Prove the 3D binding network conjectures" (drain lane D3, qou-10v9 part 2).

## Re-measured 2026-12-22 on main (34df18fb90d): closed

The gap is gone. `QOU/Confinement/TrefoilCanonicalMassUnit.lean` (the module moved from `Interactions/`) now fixes the cat-unit scale and drops it as a parameter:

> `def m_e_cat_unit : ℝ := 1` — "Fixed by the unit convention of `categoricalMassMeV` ... one cat unit is `m_e`. Not a fitted value — it is the definition of the unit (work item `qou-dx7g`)."
>
> `class TrefoilElectronMassConj (T : HeckeElement 2) (rho : ℕ) : Prop where trefoil_mass_eq_m_e : categoricalMassMeV rho m_e_cat_unit T = m_e_MeV_codata`

So the `m_e_cat := 1/|tr_M T|` discharge is no longer expressible (`m_e_cat` is not a parameter; `rho` is a natural number). The remaining freedom the module names, that `HeckeElement 2` has no generators so `T` is not yet tied to `σ₀³`, is a separate gap (work item `qou-k7rb` item 5; braid side in `QOU/Confinement/TrefoilWordMarkovTrace.lean`). PR #8160 closed unmerged; the fix landed through `qou-dx7g`.
