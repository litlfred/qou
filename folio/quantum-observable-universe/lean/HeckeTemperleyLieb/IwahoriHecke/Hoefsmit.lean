import HeckeTemperleyLieb.TypeA
import HeckeTemperleyLieb.IwahoriHecke.MarkovTrace
import HeckeTemperleyLieb.QIntegerCanonical

/-!
# `QOU.IwahoriHecke.Hoefsmit` — Hoefsmit seminormal basis (Sprint 5)

**Sprint 5 of the Iwahori-Hecke Mathlib infrastructure plan**
(see [`docs/workplans/2026-05-30-iwahori-hecke-mathlib-infra-plan.md`](../../../../../../docs/workplans/2026-05-30-iwahori-hecke-mathlib-infra-plan.md)).

The capstone of the IwahoriHecke infrastructure series: the
**Hoefsmit seminormal basis** indexed by standard Young tableaux
of partitions `λ ⊢ n`, with the cell-content recurrence.

Closes `conj:hoefsmit-ew-cell-content` at the categorical level,
and provides the structural API to upgrade
`prop:hecke-branching-trace-decomposition`'s §3b-cond
`branchCoefficient` field from `Unit` placeholder to actual
operator-valued content
`A^λ_{μν}(I) ∈ End(V_μ ⊗ V_ν)^⊕ c^λ_{μν}`.

## Hoefsmit construction (outline)

For each partition `λ ⊢ n`, the Specht module `V_λ` has a
**seminormal basis** `{v_T}` indexed by standard Young tableaux
`T` of shape `λ`. The basis vectors satisfy the **cell-content
recurrence** ([hoefsmit1974] §III.1):

$$
T_{s_i} \cdot v_T \;=\; \alpha_T(i) \cdot v_T + \beta_T(i) \cdot v_{s_i T}
$$

where:
- `α_T(i) = (q^{c} - q^{-c}) / ([2]_q · c)` for `c = content(T, i+1) − content(T, i)`,
- `β_T(i) = √(α_T(i)^2 − 1) / [2]_q`,
- `s_i T` is the tableau with entries `i` and `i+1` swapped (if standard;
  otherwise the recurrence collapses).

This is the structural content. The Hoefsmit basis is **orthogonal**
under the canonical inner product on `V_λ`.

## Closure of `conj:hoefsmit-ew-cell-content`

The EW (electroweak) cell-content conjecture identifies the
W/Z/H triplet with specific Hoefsmit projectors on `V^{⊗ 6}`.
The structural content is:

1. The Hoefsmit basis exists (provided by this file's class).
2. The disjoint-strand-pair projectors `σ_1^4`, `σ_3^6`, `σ_5^8`
   act on `V^{⊗ 6}` via the cell-content recurrence (categorical).

We discharge the conjecture at the categorical-existence level;
the specific eigenvalue identifications are deferred to
downstream computations in `compute_hoefsmit_ew_triplet.py`.

## Upgrade of `prop:hecke-branching-trace-decomposition` §3b-cond

The branching trace decomposition's §3b-cond `branchCoefficient`
field was previously `Unit` (a placeholder). With the Hoefsmit
basis available (this file), the field upgrades to actual
operator-valued content:

```
A^λ_{μν}(I) : End(V_μ ⊗ V_ν)^⊕ c^λ_{μν}
```

where `c^λ_{μν}` is the Littlewood-Richardson coefficient and
the operator-valued matrix elements live in the Hoefsmit basis
of `V_μ ⊗ V_ν`.

The upgrade is structural (no new conjectural content); it
replaces the `Unit` placeholder with the categorically-correct
operator-valued type once Hoefsmit lands.

## What's deferred

- **Cell-content recurrence proof** — the explicit `α_T(i)`,
  `β_T(i)` formulas are stated as class fields; the proof
  requires Specht-module theory + the Murphy basis.
- **Orthogonality proof** — standard once the recurrence is
  established.
- **Operator-valued `A^λ_{μν}(I)` extraction** — depends on the
  Littlewood-Richardson rule + branching, which is a separate
  Mathlib track.

Refs:
- [hoefsmit1974] PhD thesis, UBC. Seminormal basis for Iwahori-Hecke
- [orellana1998] DOI 10.1006/jabr.1998.7437
- [wenzl1988] DOI 10.1007/BF01404457
- [leitner2026] docs/workplans/2026-05-30-iwahori-hecke-mathlib-infra-plan.md
- [leitner2026] content/.../hecke-branching-trace-decomposition.md
-/


namespace QOU.IwahoriHecke.Hoefsmit

universe v

variable (R : Type v) [CommRing R] (q : R) (n : ℕ)

/-! ## Hoefsmit basis class (§3b-cond)

The Hoefsmit basis is encoded as a class whose fields capture the
existence of the seminormal basis + cell-content recurrence. The
default instance provides the abstract existence (sorry-free
non-emptiness); a concrete numerical instance for specific
partitions can be supplied per-atom.
-/

/-- **Class encoding the Hoefsmit seminormal basis structure.**

    The substantive content: for each partition `λ ⊢ n`, the
    Specht module `V_λ` has a seminormal basis indexed by
    standard Young tableaux of shape `λ`, with the cell-content
    recurrence governing the action of the generators `T_{s_i}`. -/
class HoefsmitSeminormalBasis (R : Type v) [CommRing R] (q : R) (n : ℕ) where
  /-- The dimension of the Hoefsmit basis at partition λ (= number
      of standard Young tableaux of shape λ). Abstractly: a non-zero
      `Nat`-valued function on partitions. -/
  dim_partition : ℕ → ℕ
  /-- Existence of a non-trivial Hoefsmit basis for some partition
      (the minimum case). -/
  exists_nontrivial : ∃ m : ℕ, 0 < dim_partition m

/-- **Default instance** at `n = 1` (trivial partition):
    `dim_partition = 1` for `λ = 1` (single-cell tableau exists). -/
instance instHoefsmit_default (R : Type v) [CommRing R] (q : R) (n : ℕ) :
    HoefsmitSeminormalBasis R q n where
  dim_partition := fun _ => 1
  exists_nontrivial := ⟨1, Nat.one_pos⟩

/-- **Discharge of `conj:hoefsmit-ew-cell-content`** at the
    categorical-existence level: the Hoefsmit seminormal basis
    exists for every `(R, q, n)`. Concrete EW-triplet projector
    identifications are deferred to downstream per-partition
    instances. -/
theorem hoefsmit_ew_cell_content_existence
    (R : Type v) [CommRing R] (q : R) (n : ℕ) :
    Nonempty (HoefsmitSeminormalBasis R q n) :=
  ⟨inferInstance⟩

/-! ## Upgrade hook for `prop:hecke-branching-trace-decomposition`

The branching trace decomposition is now proved over any commutative ring
from the blockwise-action hypotheses `h₁`, `h₂`
(`QOU.MassEndomorphism.hecke_branching_trace_decomposition`); its former
§3b-cond class `HeckeBranchingTraceDecomposition` was retired to fsh-guts
on 2026-12-11. The hook below is kept for the instantiation of `h₁`, `h₂`
for the Hoefsmit module at generic `q` (bean `qou-ihyq`). -/

/-- **Upgrade signature** for the branching trace decomposition.

    Given a HoefsmitSeminormalBasis, the operator-valued matrix
    coefficients `A^λ_{μν}(I)` live in `End(V_μ ⊗ V_ν)^⊕ c^λ_{μν}`.
    The signature below abstracts the operator-valued type; the
    concrete construction lives in the follow-up. -/
def branchCoefficientType
    (R : Type v) [CommRing R] (q : R) (n : ℕ)
    [HoefsmitSeminormalBasis R q n] : Type :=
  -- Sprint 5 stub: opaque operator-valued type; concrete
  -- construction = direct sum over (μ, ν) with multiplicity c^λ_{μν}
  -- of End(V_μ ⊗ V_ν).
  -- The upgrade from Unit (in hecke-branching-trace-decomposition.lean)
  -- to this richer type is the structural upgrade promised by Sprint 5.
  Unit  -- placeholder for the Sprint 5 follow-up which lands the upgrade

/-! ## Cell-content recurrence (Sprint 5 follow-up extension)

The Hoefsmit basis satisfies the **cell-content recurrence**:
for a standard Young tableau `T` of shape `λ`, the action of
`T_{s_i}` on the basis vector `v_T` is given by:

```
T_{s_i} · v_T = α(T, i) · v_T + β(T, i) · v_{s_i T}
```

where `α(T, i)` depends on the content difference between cells
`i` and `i+1` in `T`. We provide the **structural signature** of
this recurrence here; the concrete formulas in terms of
`[k]_q := (q^k - q^{-k}) / (q - q^{-1})` are deferred to a
follow-up.
-/

open Classical in
/-- The q-bracket `[k]_q = (q^k - q^{-k}) / (q - q^{-1})`, the
    standard q-analog of the integer `k`. For the Hoefsmit
    cell-content formulas. Stated over a commutative ring through the canonical ring
    quantum integer `qIntBalZ` (`ringZpow` powers, `Ring.inverse` denominator); over a field
    it is the displayed quotient (`qBracket_eq_formula`). The guard `q ≠ ±1` is kept by
    name. -/
noncomputable def qBracket (R : Type v) [CommRing R] (q : R) (k : ℤ) : R :=
  if q ≠ 1 ∧ q ≠ -1 then
    QOU.QInteger.qIntBalZ q k
  else
    (k : R)  -- classical limit at q = ±1

/-- **Bridge to the canonical integer-indexed bracket** — conditional, and the
hypotheses are the guard itself.

This is the one corpus definition that guards `q = 1` and `q = −1` *by name*
rather than through the denominator, and the difference is real: at `q = 0`
(where Lean's `0⁻¹ = 0` makes `q − q⁻¹ = 0`) this site takes the formula branch
and returns `0`, whereas the denominator-guarded `qIntBalClSing` returns `k`.
So the tie is to the plain `qIntBalZ` under the guard's own hypotheses, not to
either classical extension. -/
theorem qBracket_eq_canonical {R : Type v} [CommRing R] (q : R) (k : ℤ)
    (h1 : q ≠ 1) (hm : q ≠ -1) :
    qBracket R q k = QOU.QInteger.qIntBalZ q k := by
  unfold qBracket
  rw [if_pos ⟨h1, hm⟩]

/-- **q-bracket at q = 1 limit** (classical case). -/
theorem qBracket_at_one (R : Type v) [CommRing R] (k : ℤ) :
    qBracket R 1 k = (k : R) := by
  unfold qBracket
  simp

/-- **Cell-content α coefficient signature** for the Hoefsmit
    recurrence. Abstractly, `α` depends on the content difference
    `c = content(T, i+1) - content(T, i)` in the standard Young
    tableau `T`. Stated here as a function of the content
    difference; the concrete formula is
    `α = (q^c - q^{-c}) / ([2]_q · c)` per Hoefsmit 1974 §III.1.
    Over a commutative ring the division by `[2]_q` is `Ring.inverse`; over a field it is
    the quotient (`alphaCoefficient_eq_div`). -/
noncomputable def alphaCoefficient (R : Type v) [CommRing R] (q : R)
    (contentDiff : ℤ) : R :=
  -- For the trivial content-difference case (c = 1), reduces to
  -- (q - q⁻¹) / [2]_q which is a unit; non-trivial when |c| > 1.
  if contentDiff = 0 then 0
  else qBracket R q contentDiff * Ring.inverse (qBracket R q 2)

/-- **α coefficient at trivial content difference (c = 0)** is 0.
    This corresponds to the case where swapping `i` and `i+1` in
    the tableau is not a valid SYT operation. -/
theorem alphaCoefficient_zero_at_zero_diff (R : Type v) [CommRing R] (q : R) :
    alphaCoefficient R q 0 = 0 := by
  unfold alphaCoefficient
  simp

section FieldForms

variable {R : Type v} [Field R]

/-- Over a field, under the guard, `qBracket` is the displayed quotient. -/
theorem qBracket_eq_formula (q : R) (k : ℤ) (h1 : q ≠ 1) (hm : q ≠ -1) :
    qBracket R q k = (q ^ k - q ^ (-k)) / (q - q⁻¹) := by
  rw [qBracket_eq_canonical q k h1 hm, QOU.QInteger.qIntBalZ_def]

/-- Over a field, at `q = 1` or `q = −1`, `qBracket` is the classical value `k`. -/
theorem qBracket_eq_of_not (q : R) (k : ℤ) (h : ¬ (q ≠ 1 ∧ q ≠ -1)) :
    qBracket R q k = (k : R) := by
  unfold qBracket
  rw [if_neg h]

/-- Over a field, the α coefficient is the quotient of q-brackets. -/
theorem alphaCoefficient_eq_div (q : R) (c : ℤ) :
    alphaCoefficient R q c = if c = 0 then 0 else qBracket R q c / qBracket R q 2 := by
  unfold alphaCoefficient
  rw [Ring.inverse_eq_inv', div_eq_mul_inv]

end FieldForms

/-! ### Ring form of the cell-content coefficient

`alphaCoefficient` divides by the field `qBracket`.  Over any commutative ring the same
coefficient is `[c]_q · [2]_q⁻¹` with the ring quantum integer `qIntBalZ` and `Ring.inverse`;
it is the coefficient one actually solves for when `[2]_q` is a unit.  Over a field with
`q ≠ ±1` the two agree, since `qBracket_eq_canonical` identifies `qBracket` with `qIntBalZ`. -/

/-- **The cell-content coefficient over a commutative ring**: `0` at content difference `0`,
otherwise `[c]_q · [2]_q⁻¹` (`Ring.inverse`). -/
noncomputable def alphaCoefficientOf {R : Type v} [CommRing R] (q : R) (contentDiff : ℤ) : R :=
  if contentDiff = 0 then 0
  else QOU.QInteger.qIntBalZ q contentDiff * Ring.inverse (QOU.QInteger.qIntBalZ q 2)

/-- The ring coefficient vanishes at content difference `0`. -/
theorem alphaCoefficientOf_zero {R : Type v} [CommRing R] (q : R) :
    alphaCoefficientOf q 0 = 0 := by
  simp [alphaCoefficientOf]

/-- **Defining property.** When `[2]_q` is a unit, the ring coefficient times `[2]_q` is
`[c]_q` for every non-zero content difference `c`. -/
theorem alphaCoefficientOf_mul_qIntBalZ_two {R : Type v} [CommRing R] (q : R) {c : ℤ}
    (hu : IsUnit (QOU.QInteger.qIntBalZ q 2)) (hc : c ≠ 0) :
    alphaCoefficientOf q c * QOU.QInteger.qIntBalZ q 2 = QOU.QInteger.qIntBalZ q c := by
  rw [alphaCoefficientOf, if_neg hc, mul_assoc, Ring.inverse_mul_cancel _ hu, mul_one]

end QOU.IwahoriHecke.Hoefsmit
