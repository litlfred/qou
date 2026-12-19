import QOU.Transcendental.BringsSurface.WeilZeta.EigenvalueNormSqMul

/-!
# QOU.AlgebraicSubstrate.WeilZeta

The two classical Weil inputs as a hypothesis class, and the Hasse–Weil
magnitude derived from them.

## Why this is a library module and not a content-block sibling

It was both, in `hasse-weil-bound.lean`, until the material below had a second
consumer. `cor:spectral-half-line` concludes `Re(ρᵢ) = 1/2` from the magnitude
`‖αᵢ‖ = q^{1/2}`, and took that magnitude as its own hypothesis — because
content-block siblings are outside the package globs (§0a) and cannot import one
another, so it had no way to reach `hasse_weil_bound` where the magnitude is
*derived*. The same hypothesis being assumed in one file and proved in the file
next to it is not a division of labour; it is a gap that happens to close by
coincidence of wording.

So the class and the four-step chain that ends at `hasse_weil_bound` live here,
importable by both. `hasse-weil-bound.lean` keeps everything downstream of the
magnitude — conjugation-closure, the characteristic-polynomial facts, Vieta —
which is the block's actual content.

## What is assumed and what is derived

Assumed, as the two fields of `IsWeilZeta`: the functional equation (as a
permutation) and Castelnuovo–Severi. Both are cited classical results, and
`weilZetaExample` witnesses that they are jointly satisfiable, so the class is
not an empty carrier.

Derived: that the two together force `‖αᵢ‖² = q` exactly rather than `≤` — the
step Weil's argument turns on, and the one piece of the Hasse–Weil argument the
corpus proves itself.

**Ground ring**: `ℝ` (geometric/analytic realisation) — real powers and norms.

The earlier steps of this file are a chain of modules under `WeilZeta/`, one
archimedean step each (issue #12834).

Archimedean step: T1 hasse_weil_bound
-/

set_option autoImplicit false
namespace QOU.AlgebraicSubstrate

/-- **Hasse–Weil bound**: every fundamental local-zeta eigenvalue αᵢ
    of Bring's curve satisfies |αᵢ| = q^{1/2}.

    Stated **conditionally on `[IsWeilZeta Z]`** (§3b-cond): the two Weil
    inputs are hypotheses, and everything else is derived. The proof combines:
    - `eigenvalue_functional_equation` (symmetry of the zeta function)
    - `castelnuovo_severi_bound` (Hodge index theorem on B × B)
    - `eigenvalue_norm_sq` (combining the two forces equality) -/
theorem hasse_weil_bound
    (Z : LocalQZetaFunction) [IsWeilZeta Z]
    (i : Fin 8) :
    ‖Z.eigenvalues i‖ = Z.q ^ (1 / 2 : ℝ) := by
  have h_cs := castelnuovo_severi_bound Z i
  have h_fe := eigenvalue_functional_equation Z i
  have h_sq := eigenvalue_norm_sq Z i h_cs h_fe
  -- |αᵢ|² = q  implies  |αᵢ| = q^{1/2}  (since |αᵢ| ≥ 0, q > 0)
  have h_nn : (0 : ℝ) ≤ ‖Z.eigenvalues i‖ := norm_nonneg _
  -- q^{1/2} = √q = √(|α|²) = |α|, the middle step being h_sq.
  rw [← Real.sqrt_eq_rpow, ← h_sq, Real.sqrt_sq h_nn]

/-! ## Non-vacuity

`IsWeilZeta` is a hypothesis class, so it is worth nothing unless it is
*inhabited*: an empty carrier would make `hasse_weil_bound` conditional on a
proposition no datum satisfies, which is the failure mode
`proof-no-empty-prop-carrier` exists to catch. The witness below is the
supersingular shape `q = 4`, `αᵢ = 2` for all `i` — a genuine Weil datum, with
`|αᵢ|² = 4 = q` and `q/αᵢ = 2 = αⱼ`. -/

/-- A concrete `LocalQZetaFunction` with `q = 4` and all eigenvalues `2`. -/
noncomputable def weilZetaExample : LocalQZetaFunction where
  q := 4
  q_pos := by norm_num
  eigenvalues := fun _ => 2
  eigenvalues_ne_zero := by intro i; norm_num
  charPoly := ∏ _i : Fin 8, (Polynomial.X - Polynomial.C (2 : ℂ))
  charPoly_degree := by
    rw [Polynomial.natDegree_prod _ _ (fun i _ => Polynomial.X_sub_C_ne_zero (2 : ℂ))]
    simp [bringsGenus]
  charPoly_roots := rfl

/-- The example is a Weil datum, so `IsWeilZeta` is inhabited and its two
    fields are jointly consistent — unlike the global axioms it replaces. -/
instance : IsWeilZeta weilZetaExample where
  functional_equation := ⟨Equiv.refl _, by intro i; simp [weilZetaExample]; norm_num⟩
  castelnuovo_severi := by
    intro i; simp [weilZetaExample]; norm_num

end QOU.AlgebraicSubstrate
