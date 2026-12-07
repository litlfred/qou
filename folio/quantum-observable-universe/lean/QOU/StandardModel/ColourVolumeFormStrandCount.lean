import QOU.StandardModel.ColourRankZ16Chirality

set_option autoImplicit false

/-!
# The volume-form degrees fix the strand count: N34's rank and N35's `5` are one datum

Held reduction (c) of the 2026-12-07 n-table card: N34 ("`W` has rank three, `Λ³W ≅ 1`") and
N35 ("the starting module is `5 = W ⊕ V`") as one count premise. Audit:
`docs/audits/2026-12-07-n-table-held-reductions.md` §(c).

The exterior power `Λʲ` of a free module of rank `k` is free of rank `C(k, j)` (Bourbaki,
*Algèbre* III §7.8, Prop. 12). So a volume form `Λʲ X ≅ 1` (an invertible, rank-one top power)
on a free `X` says `C(rank X, j) = 1`. This file proves the arithmetic:

* `choose_three_eq_one_iff`: `C(k, 3) = 1 ↔ k = 3`; `choose_two_eq_one_iff`: `C(k, 2) = 1 ↔ k = 2`.
  So the volume form `Λ³W ≅ 1` *is* "rank three", and `Λ²V ≅ 1` *is* "rank two"
  (the block `def:flavoured-quantum-observable-universe` says this in words).
* `count_of_volume_forms`: the two volume forms give `rank W + rank V = 5`.
* `three_premises_coincide`: for a strand count `n ≥ 2` with weak rank `2`, the three statements
  "`C(n − 2, 3) = 1`" (N34's volume form), "`n = 5`" (N35's count) and "`n` is the least chiral
  count free of the `ℤ/16` anomaly" (`ColourRankZ16Chirality.isLeast_five`) are equivalent.
* `box_reading_no_five`: in the other reading of a quark strand, `W ⊠ V` (the labelled mass), the
  dimension is the product `rank W · rank V`, which is even when `rank V = 2`, so never `5`.
  The coincidence is a statement about the `⊕` reading only.

Natural-number arithmetic; no measured value.
-/

namespace QOU.StandardModel.ColourVolumeFormStrandCount

open QOU.StandardModel.ColourRankZ16Chirality

/-- **`Λ³` has rank one exactly in rank three.** -/
theorem choose_three_eq_one_iff (k : ℕ) : k.choose 3 = 1 ↔ k = 3 := by
  constructor
  · intro h
    by_contra hk
    rcases Nat.lt_or_gt_of_ne hk with hlt | hgt
    · rw [Nat.choose_eq_zero_of_lt hlt] at h; exact absurd h (by norm_num)
    · have := Nat.choose_le_choose 3 (show 4 ≤ k by omega)
      rw [show Nat.choose 4 3 = 4 by decide] at this
      omega
  · rintro rfl; decide

/-- **`Λ²` has rank one exactly in rank two.** -/
theorem choose_two_eq_one_iff (k : ℕ) : k.choose 2 = 1 ↔ k = 2 := by
  constructor
  · intro h
    by_contra hk
    rcases Nat.lt_or_gt_of_ne hk with hlt | hgt
    · rw [Nat.choose_eq_zero_of_lt hlt] at h; exact absurd h (by norm_num)
    · have := Nat.choose_le_choose 2 (show 3 ≤ k by omega)
      rw [show Nat.choose 3 2 = 3 by decide] at this
      omega
  · rintro rfl; decide

/-- **The two volume forms give five strands.** -/
theorem count_of_volume_forms (kW kV : ℕ) (hW : kW.choose 3 = 1) (hV : kV.choose 2 = 1) :
    kW + kV = 5 := by
  rw [(choose_three_eq_one_iff kW).1 hW, (choose_two_eq_one_iff kV).1 hV]

/-- **Three premises, one datum.** With weak rank two, for `n ≥ 2` strands: N34's volume form on
the colour block, N35's count `5`, and the `ℤ/16` minimality are the same condition. -/
theorem three_premises_coincide (n : ℕ) (hn : 2 ≤ n) :
    ((n - 2).choose 3 = 1 ↔ n = 5) ∧ (n = 5 ↔ IsLeast {m : ℕ | Admissible m} n) := by
  refine ⟨by rw [choose_three_eq_one_iff]; omega, ⟨?_, ?_⟩⟩
  · rintro rfl; exact isLeast_five
  · intro h; exact h.unique isLeast_five

/-- The anomaly test does not by itself pick `5`: without minimality `7` also passes, and its
colour block (`n − 2 = 5`) has no volume form in degree three. -/
theorem seven_no_degree_three_volume : Admissible 7 ∧ (7 - 2).choose 3 ≠ 1 :=
  ⟨seven_admissible, by decide⟩

/-- **The `⊠` reading has no `5`.** A strand labelled `W ⊠ V` has dimension `rank W · rank V`;
with `rank V = 2` it is even. With `rank W = 3` it is `6`. -/
theorem box_reading_no_five (kW : ℕ) : kW * 2 ≠ 5 := by omega

theorem box_reading_six : 3 * 2 = 6 := rfl

end QOU.StandardModel.ColourVolumeFormStrandCount
