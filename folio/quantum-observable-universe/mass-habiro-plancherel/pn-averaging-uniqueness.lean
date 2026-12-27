/-
  # p-n interface averaging: which bar-invariant forms exist

  The QOU mass identity at $A \geq 2$ contracts a per-interface
  averaging functional σ_{pn} across the p-n boundary slice.  Two
  candidate forms are on record:
    (i)  the uniform form `σ_avg = z − h/2 = (z + z̄)/2`, the
         bar-symmetriser of the p-p factor under convention D;
    (ii) the Bring colour-tube weighted form `z − h·(1/2 − δ/4)`,
         where the flavour split δ is bar-mixed (δ̄ = −q²δ).

  Only (i) is bar-invariant; (ii) is not
  (`computations/probes/pn_interface_bar_structure_probe.py`).

  This file proves the following, over a commutative ring.
  * `pn_averaging_bar_iff`: within the family σ_c = z − c·h with
    `z = q³/(q²+1)` (convention D), σ_c is bar-invariant at `q` iff
    `(c(q) + c(q⁻¹) − 1)·h = 0`.
  * `pn_averaging_split_bar_iff`: the form (ii) is bar-invariant iff `δ·h² = 0`.
  * `resolvent_not_average_weight`: the Bring resolvent, as one weight for all
    nine colour pairs, is not normalised and not bar-invariant for `q > 1`.
  * `pn_averaging_unique`: for a constant `c`, bar-invariance means
    `(2c − 1)·h = 0`; if `h` is not a zero divisor this forces `2c = 1`,
    so the uniform form is the unique bar-invariant member with constant `c`.  For a
    `q`-dependent `c` there is no uniqueness: every `c` with
    `c + c̄ = 1` qualifies.

  An earlier version proved "uniqueness" from a class field pinning
  σ_{pn} pointwise to `z`.  That was a tautology, and under convention
  D it was vacuous, since `z` itself is not bar-invariant
  (`z̄ = z − h`).  It is replaced by the statements above.

  The 9-pair colour decomposition below is kept: it shows that two
  averagings with the same colour-pair weight agree.  Choosing that
  weight is open.

  Ref: [leitner2026] prop:pn-averaging-uniqueness
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Order.Ring.Defs

namespace QOU.BraidKnot

universe u

/-! ### Base ring (AGENTS.md §7c)

Nothing in this file needs a field.  The ground ring is a bare
`CommRing R`; the substrate parameter is carried as a **unit** `q : Rˣ`
wherever the bar-involution `q ↔ q⁻¹` is invoked, so the inverse is the
units inverse and never a field inverse.  The one genuine division —
the `1/9` of the 9-pair colour average — is carried by the R[h]
pattern: the class supplies the element `ninth` together with its
defining *multiplicative* relation `9 · ninth = 1`, and uniqueness of a
two-sided inverse makes it agree across instances.  The pre-Archimedean
home is `ℤ[1/9][q, q⁻¹]`; Archimedean realisation is post-τ. -/

/-- A p-n interface averaging functional acts as a `q`-rational
    expression: it takes the substrate parameter `q` and returns the
    averaging weight in the ground ring `R`.  Pre-Arch: `R`
    abstract; Archimedean realisation is post-τ. -/
def PnAveragingForm (R : Type u) [CommRing R] : Type u := R → R

/-- **Bar-invariance.**  σ_{pn} is fixed under the substrate
    bar-involution q ↔ q⁻¹.  This is the structural floor that any
    Hecke-algebra averaging functional respecting the Skein
    self-duality must satisfy.

    The substrate parameter ranges over the **units** `Rˣ`, which over
    a field is exactly the old `q ≠ 0` side condition. -/
class BarInvariant (R : Type u) [CommRing R] (σ_pn : PnAveragingForm R) where
  bar : ∀ q : Rˣ, σ_pn (q : R) = σ_pn (↑q⁻¹ : R)

/-! ### Bring color-tube quark composition

The proton carries quark content `uud`; the neutron carries `udd`.
At the p-n boundary slice each nucleon contributes three color
sheets labelled by its constituent quarks, so there are 9
color-pair assignments per p-n interface, falling into four
quark-type-pair classes with multiplicities 2 + 4 + 1 + 2 (= 9):

| pair | count | rationale |
|------|------:|---|
| (u, u) | 2 | p_u (×2) × n_u (×1) |
| (u, d) | 4 | p_u (×2) × n_d (×2) |
| (d, u) | 1 | p_d (×1) × n_u (×1) |
| (d, d) | 2 | p_d (×1) × n_d (×2) |
-/

/-- Quark type at a color sheet — up or down.  Sufficient for the
    p-n boundary decomposition; flavour generations / strange etc.
    are post-isospin extensions. -/
inductive QuarkType where
  | u : QuarkType
  | d : QuarkType
  deriving DecidableEq, Repr

/-- A **color-pair weight** function: takes the quark types at the
    paired sheets across the p-n boundary and returns the
    substrate-q weighting factor.  Choosing this function is open.  The Bring
    resolvent `1/(1 − h_q·qⁿ)`, the same for every pair, is not a normalised
    choice for `q > 1`, for any `n`: see `resolvent_not_average_weight`. -/
abbrev ColorPairWeight (R : Type u) [CommRing R] : Type u :=
  QuarkType → QuarkType → R → R

/-- **Color-flavor compatibility (refined predicate).**  σ_{pn}
    factors through the 9-pair Bring color-tube decomposition
    across the p-n boundary, with per-pair weights given by a
    `ColorPairWeight` function carried by the substrate.

    The class field `weight` is the open choice.  The structural decomposition
    `factors` is the content this class adds — the 2·(u,u) + 4·(u,d) +
    1·(d,u) + 2·(d,d) quark-pair multiplicities arise from
    p = uud × n = udd. -/
class ColorFlavorCompatible (R : Type u) [CommRing R] (σ_pn : PnAveragingForm R) where
  /-- The per-pair color-tube weighting function.  Choosing it is open. -/
  weight : ColorPairWeight R
  /-- The reciprocal of the 9-pair count, carried as ring data (§7c
      R[h] pattern) rather than as a field division `1/9`. -/
  ninth : R
  /-- …pinned by its defining multiplicative relation.  A two-sided
      inverse is unique, so `ninth` is determined by `R`, not chosen. -/
  ninth_spec : (9 : R) * ninth = 1
  /-- σ_{pn}(q) decomposes as the 9-pair weighted average across the
      p-n boundary with the quark-type-pair multiplicities forced by
      p = uud × n = udd. -/
  factors : ∀ q : R, σ_pn q = ninth * (
      2 * weight QuarkType.u QuarkType.u q +
      4 * weight QuarkType.u QuarkType.d q +
      1 * weight QuarkType.d QuarkType.u q +
      2 * weight QuarkType.d QuarkType.d q)

/-- The carried reciprocal of `9` is unique: any two `ColorFlavorCompatible`
    instances over the same ring supply the same `ninth`.  (A two-sided
    inverse in a monoid is unique — this is the reason the R[h] carrying
    loses nothing relative to a field's `1/9`.) -/
theorem ninth_eq_ninth {R : Type u} [CommRing R]
    {σ_pn σ_pn' : PnAveragingForm R}
    (hcf : ColorFlavorCompatible R σ_pn) (hcf' : ColorFlavorCompatible R σ_pn') :
    hcf.ninth = hcf'.ninth :=
  calc hcf.ninth
      = hcf.ninth * ((9 : R) * hcf'.ninth) := by rw [hcf'.ninth_spec, mul_one]
    _ = (9 : R) * hcf.ninth * hcf'.ninth := by ring
    _ = hcf'.ninth := by rw [hcf.ninth_spec, one_mul]

/-- **Uniqueness theorem (via the color-pair weight).**  Two p-n
    averagings sharing the same color-pair weight function `w` are
    equal — uniqueness follows from the 9-pair factorisation
    alone, independently of `StandardNorm`.

    This is the **substantive content** of the refined
    `ColorFlavorCompatible` class: instead of pinning σ_{pn}
    pointwise via a normalisation `z`, the class fixes the
    structural form (the 9-pair decomposition with quark-type
    multiplicities) and shifts the open math to selecting `w`. -/
theorem pn_averaging_unique_via_weight
    {R : Type u} [CommRing R]
    {σ_pn σ_pn' : PnAveragingForm R}
    [hcf : ColorFlavorCompatible R σ_pn]
    [hcf' : ColorFlavorCompatible R σ_pn']
    (hw : hcf.weight = hcf'.weight) :
    σ_pn = σ_pn' := by
  funext q
  rw [hcf.factors q, hcf'.factors q, hw, ninth_eq_ninth hcf hcf']

/-! ### Bar-invariant averagings under convention D

Over a commutative ring, with `qi` the inverse of `q`, `u` the inverse of `q² + 1` and `ub` the
inverse of `q⁻² + 1`, put `z = q³ u` and `h = q − q⁻¹`.  The bar involution `q ↦ q⁻¹` sends `z`
to `z − h` and `h` to `−h`.  So `z − c·h` is bar-invariant exactly when `(c + c̄ − 1) h = 0`. -/

section ConventionD

variable {R : Type u} [CommRing R]

/-- The convention-D Markov parameter `z = q³/(q²+1)`, with `u` the inverse of `q² + 1`. -/
def pnZD (q u : R) : R := q ^ 3 * u

/-- The Hecke parameter `h = q − q⁻¹`, with `qi` the inverse of `q`. -/
def pnH (q qi : R) : R := q - qi

theorem pnH_inv (q qi : R) : pnH qi q = - pnH q qi := by
  unfold pnH; ring

/-- The inverse of `q⁻² + 1` is `q²` times the inverse of `q² + 1`. -/
theorem pn_inv_bar {q qi u ub : R} (hq : q * qi = 1) (hu : u * (q ^ 2 + 1) = 1)
    (hub : ub * (qi ^ 2 + 1) = 1) : ub = q ^ 2 * u := by
  linear_combination (-ub) * hu + q ^ 2 * u * hub - ub * u * (q * qi + 1) * hq

/-- `z̄ = z − h` under convention D. -/
theorem pnZD_inv {q qi u ub : R} (hq : q * qi = 1) (hu : u * (q ^ 2 + 1) = 1)
    (hub : ub * (qi ^ 2 + 1) = 1) : pnZD qi ub = pnZD q u - pnH q qi := by
  unfold pnZD pnH
  rw [pn_inv_bar hq hu hub]
  linear_combination (-(q - qi)) * hu + u * (qi * (q * qi + 1) - q) * hq

/-- **Bar-invariance criterion.**  The averaging `z − c·h` takes the same value at `q` and `q⁻¹`
    iff `(c + c̄ − 1)·h = 0`, where `c` and `cb` are the values of the coefficient at `q` and
    at `q⁻¹`. -/
theorem pn_averaging_bar_iff {q qi u ub : R} (c cb : R) (hq : q * qi = 1)
    (hu : u * (q ^ 2 + 1) = 1) (hub : ub * (qi ^ 2 + 1) = 1) :
    pnZD q u - c * pnH q qi = pnZD qi ub - cb * pnH qi q ↔
      (c + cb - 1) * pnH q qi = 0 := by
  rw [pnZD_inv hq hu hub, pnH_inv q qi]
  constructor
  · intro h; linear_combination -h
  · intro h; linear_combination -h

/-- **Constant coefficients.**  For a constant `c` the criterion reads `(2c − 1)·h = 0`; if `h`
    is not a zero divisor it forces `2c = 1`.  This says nothing about a `q`-dependent `c`, such
    as the colour-weighted form. -/
theorem pn_averaging_unique {q qi u ub : R} (c : R) (hq : q * qi = 1)
    (hu : u * (q ^ 2 + 1) = 1) (hub : ub * (qi ^ 2 + 1) = 1) :
    (pnZD q u - c * pnH q qi = pnZD qi ub - c * pnH qi q ↔ (2 * c - 1) * pnH q qi = 0) ∧
      ((∀ x : R, x * pnH q qi = 0 → x = 0) →
        pnZD q u - c * pnH q qi = pnZD qi ub - c * pnH qi q → 2 * c = 1) := by
  have key : pnZD q u - c * pnH q qi = pnZD qi ub - c * pnH qi q ↔
      (2 * c - 1) * pnH q qi = 0 := by
    rw [pn_averaging_bar_iff c c hq hu hub, ← two_mul]
  exact ⟨key, fun hreg hbar => sub_eq_zero.mp (hreg _ (key.mp hbar))⟩

/-- **The bar-invariant averagings, collected.**  The criterion for any coefficient, its form for a
    constant one, and `2c = 1` for a constant one when `h` is not a zero divisor. -/
theorem pn_averaging_bar_statement {q qi u ub : R} (hq : q * qi = 1)
    (hu : u * (q ^ 2 + 1) = 1) (hub : ub * (qi ^ 2 + 1) = 1) :
    (∀ c cb : R, pnZD q u - c * pnH q qi = pnZD qi ub - cb * pnH qi q ↔
      (c + cb - 1) * pnH q qi = 0) ∧
    (∀ c : R, pnZD q u - c * pnH q qi = pnZD qi ub - c * pnH qi q ↔
      (2 * c - 1) * pnH q qi = 0) ∧
    ((∀ x : R, x * pnH q qi = 0 → x = 0) → ∀ c : R,
      pnZD q u - c * pnH q qi = pnZD qi ub - c * pnH qi q → 2 * c = 1) :=
  ⟨fun c cb => pn_averaging_bar_iff c cb hq hu hub,
    fun c => (pn_averaging_unique c hq hu hub).1,
    fun hreg c => (pn_averaging_unique c hq hu hub).2 hreg⟩

/-- The uniform form is bar-invariant (existence half); `half` is the inverse of `2`. -/
theorem pn_averaging_uniform_bar {q qi u ub half : R} (h2 : 2 * half = 1) (hq : q * qi = 1)
    (hu : u * (q ^ 2 + 1) = 1) (hub : ub * (qi ^ 2 + 1) = 1) :
    pnZD q u - half * pnH q qi = pnZD qi ub - half * pnH qi q := by
  rw [(pn_averaging_unique half hq hu hub).1, h2, sub_self, zero_mul]

/-- **The flavour-split coefficient.**  For `c = 1/2 − d/4`, with `d` sent to `−q² d` by the bar
    involution, the averaging is bar-invariant iff `d·h² = 0`. -/
theorem pn_averaging_split_bar_iff {q qi u ub half quarter d : R} (h2 : 2 * half = 1)
    (h4 : 4 * quarter = 1) (hq : q * qi = 1) (hu : u * (q ^ 2 + 1) = 1)
    (hub : ub * (qi ^ 2 + 1) = 1) :
    pnZD q u - (half - quarter * d) * pnH q qi =
        pnZD qi ub - (half - quarter * (-(q ^ 2 * d))) * pnH qi q ↔
      d * pnH q qi ^ 2 = 0 := by
  rw [pn_averaging_bar_iff _ _ hq hu hub]
  unfold pnH
  constructor
  · intro h
    linear_combination 4 * qi * h - 4 * qi * (q - qi) * h2
      - (d * (q - qi) * (q ^ 2 - 1) * qi) * h4 - d * (q - qi) * q * hq
  · intro h
    linear_combination quarter * q * h + (q - qi) * h2 + quarter * d * (q - qi) * hq

end ConventionD

/-! ### The Bring resolvent is not a colour weight of the average

Give all nine colour pairs the same weight, the resolvent `F` with `F · (1 − h qⁿ) = 1`. -/

section Resolvent

variable {R : Type u} [CommRing R]

/-- The average over the nine quark pairs `uud × udd`, with one weight for each pair of types. -/
def nineAverage (ninth uu ud du dd : R) : R := ninth * (2 * uu + 4 * ud + 1 * du + 2 * dd)

/-- A weight that does not see the quark types is itself the average. -/
theorem nineAverage_blind {ninth : R} (h9 : 9 * ninth = 1) (w : R) :
    nineAverage ninth w w w w = w := by
  unfold nineAverage; linear_combination w * h9

/-- The resolvent equals one exactly when `h = 0`. -/
theorem resolvent_eq_one_iff {q qi F : R} (n : ℕ) (hq : q * qi = 1)
    (hF : F * (1 - pnH q qi * q ^ n) = 1) : F = 1 ↔ pnH q qi = 0 := by
  have hn : q ^ n * qi ^ n = 1 := by rw [← mul_pow, hq, one_pow]
  constructor
  · intro h
    rw [h] at hF
    linear_combination (-(qi ^ n)) * hF - pnH q qi * hn
  · intro h
    rw [h] at hF
    linear_combination hF

/-- The resolvent is bar-invariant exactly when `h (qⁿ + q⁻ⁿ) = 0`. -/
theorem resolvent_bar_iff {q qi F Fb : R} (n : ℕ) (hF : F * (1 - pnH q qi * q ^ n) = 1)
    (hFb : Fb * (1 - pnH qi q * qi ^ n) = 1) :
    F = Fb ↔ pnH q qi * (q ^ n + qi ^ n) = 0 := by
  rw [pnH_inv q qi] at hFb
  constructor
  · intro h
    rw [← h] at hFb
    linear_combination (1 - pnH q qi * q ^ n) * hFb - (1 + pnH q qi * qi ^ n) * hF
  · intro h
    linear_combination (-F) * hFb + Fb * hF + F * Fb * h

/-- In an ordered commutative ring, for `q > 1`, the resolvent is neither one nor bar-invariant,
    whatever `n` is. -/
theorem resolvent_excluded [LinearOrder R] [IsStrictOrderedRing R] {q qi F Fb : R} (n : ℕ)
    (hq : q * qi = 1) (h1 : 1 < q) (hF : F * (1 - pnH q qi * q ^ n) = 1)
    (hFb : Fb * (1 - pnH qi q * qi ^ n) = 1) : F ≠ 1 ∧ F ≠ Fb := by
  have hq0 : 0 < q := lt_trans zero_lt_one h1
  have hi : 0 < qi := by
    rcases lt_or_ge 0 qi with h | h
    · exact h
    · have := mul_nonpos_of_nonneg_of_nonpos hq0.le h
      rw [hq] at this
      exact absurd zero_lt_one (not_lt.mpr this)
  have hi1 : qi < 1 := by
    calc qi = 1 * qi := (one_mul qi).symm
      _ < q * qi := mul_lt_mul_of_pos_right h1 hi
      _ = 1 := hq
  have hh : 0 < pnH q qi := sub_pos.mpr (lt_trans hi1 h1)
  have hs : 0 < q ^ n + qi ^ n := add_pos (pow_pos hq0 n) (pow_pos hi n)
  exact ⟨fun h => hh.ne' ((resolvent_eq_one_iff n hq hF).mp h),
    fun h => (mul_pos hh hs).ne' ((resolvent_bar_iff n hF hFb).mp h)⟩

/-- **The Bring resolvent is not a normalised colour weight.**  With the same weight `F` on all
    nine pairs: the average is `F`; it is one iff `h = 0`; it is bar-invariant iff
    `h (qⁿ + q⁻ⁿ) = 0`; and in an ordered ring neither happens for `q > 1`, for any `n`. -/
theorem resolvent_not_average_weight {ninth q qi F Fb : R} (n : ℕ) (h9 : 9 * ninth = 1)
    (hq : q * qi = 1) (hF : F * (1 - pnH q qi * q ^ n) = 1)
    (hFb : Fb * (1 - pnH qi q * qi ^ n) = 1) :
    nineAverage ninth F F F F = F ∧
      (F = 1 ↔ pnH q qi = 0) ∧
      (F = Fb ↔ pnH q qi * (q ^ n + qi ^ n) = 0) ∧
      (∀ [LinearOrder R] [IsStrictOrderedRing R], 1 < q → F ≠ 1 ∧ F ≠ Fb) :=
  ⟨nineAverage_blind h9 F, resolvent_eq_one_iff n hq hF, resolvent_bar_iff n hF hFb,
    fun h1 => resolvent_excluded n hq h1 hF hFb⟩

end Resolvent

end QOU.BraidKnot
