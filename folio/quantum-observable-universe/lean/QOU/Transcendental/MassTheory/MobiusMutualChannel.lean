/-
QOU.MobiusMutualChannel — the MUTUAL O'Hara channel is genuinely integrable,
and getting it does NOT require O'Hara's theorem.

Bean `qou-pc85`, under `qou-o6ml` route (2) (Möbius / knot-energy class).

WHY THIS FILE EXISTS
--------------------
`QOU.MobiusEnergy` builds the O'Hara integrand and proves its pointwise facts
— non-negativity derived from `chord_le_arc`, unconditional positivity of the
mutual term on distinct components — and then stops, saying three times in its
own docstrings that the integral "needs measure theory this file does not set
up".

The reason that looked expensive is the DIAGONAL. On one component, as `s → t`
the ambient distance goes to zero and `1/|γ(s) − γ(t)|²` blows up; that the
intrinsic subtraction still leaves something finite is **O'Hara's theorem**, a
genuine analysis result and not infrastructure.

FORMALIZE-FIRST PRUNE: THE CHANNEL WE NEED HAS NO DIAGONAL
-----------------------------------------------------------
Bean `qou-o6ml` owns only the **pairwise/linking** channel — the self term
belongs to `qou-bn8e` ("the self-energy question stays in `bn8e`; this bean
owns only the pairwise/linking channel"). And the mutual integrand carries no
diagonal at all: `LinkEmbedding.disjoint` says distinct components never meet.

So the singular behaviour that makes O'Hara hard **never arises in the channel
the bean needs**, and the mutual term is integrable by the ordinary route:
bounded + measurable on a finite-measure domain. That is the whole content of
this file, and it is why route (2) is cheaper than its reputation.

WHAT IS PROVED, AND WHAT IS ASSUMED
------------------------------------
1. `mutualIntegrand_le_of_uniformSeparation` — the bound `1/δ²`. Pure algebra.
2. `disjoint_not_imp_uniformSeparation` — **`disjoint` does NOT give the
   bound.** A concrete two-component link whose separation is positive
   everywhere and has infimum zero. This is why `HasUniformSeparation` is
   carried as a hypothesis rather than derived, and it is the guard against a
   later "simplification" that drops it.
3. `mutualIntegrand_intervalIntegrable` — the real Mathlib conclusion:
   `IntervalIntegrable` for the mutual integrand, from the bound plus
   measurability.
4. `innerPairEnergy` and `innerPairEnergy_le` — an actual `intervalIntegral`,
   with the bound carried through it.
5. §9 `four_pi_abs_lk_le_energy` — the **link** analogue of BFHW's Theorem D,
   `4π|lk| ≤ E_mutual`, from the determinant bound `|det(a,b,c)| ≤ ‖a‖‖b‖‖c‖`
   (proved in §9a–§9b) and Gauss's integral formula (assumed, see below). It is
   **empty on a pairwise-unlinked pair**, which is the case this framework
   faces, and §9d proves no positive constant bounds the channel below at all.
   §9e guards it against vacuity: the hypotheses are jointly satisfiable with
   `lk ≠ 0`, and `4π` is the largest constant the bound admits. §9f settles
   that §9d's family performs a *separation at fixed length*, not a similarity,
   so the result is not an artefact of the model's pinned parameter interval.
   §9g turns the negative into a **localisation**: composing with the corpus's
   `b3_eq_zero_of_pairLocal`, any nonzero 3-body cumulant from this channel is
   entirely the assembly's effect on the pair's separations — so every number
   route (2) can supply is a derived geometry.

ASSUMED, and deliberately visible: `HasUniformSeparation` (a uniform gap),
measurability of `sep` in the integration variable, and — §9 only — **Gauss's
integral formula for the linking number**, carried as the explicit hypothesis
`hgauss` of `four_pi_abs_lk_le_energy` rather than as a class field.

For a genuine link — finitely many disjoint compact components — the uniform
gap is the distance between disjoint compacts and is automatic; it does **not**
follow from the pointwise positivity `LinkEmbedding.disjoint` supplies, which is
exactly what theorem 2 proves. None of the three is the conclusion in disguise,
and the one that most looks like it — the pointwise domination the link bound
runs on — is **proved** in §9b rather than assumed.

NOT DONE HERE, and not claimed: the **self/diagonal** channel. That still needs
O'Hara's theorem, it is `qou-bn8e`'s object rather than this bean's, and nothing
below weakens or sidesteps it.

Archimedean step: T3 `disjoint_not_imp_uniformSeparation`. The remaining 24 statement(s) of this file are one per module in the `MobiusMutualChannel/` chain; import `QOU.Transcendental.MassTheory.MobiusMutualChannel.MobiusB3DiffersForcesSepDiffer` for all of them.

-/
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

namespace QOU

open MeasureTheory


namespace LinkEmbedding


variable {M : Type*} {n : ℕ}


/-! ## §1  Uniform separation — the hypothesis the mutual channel actually needs -/


end LinkEmbedding


/-! ## §2  `disjoint` does NOT give the bound

The hypothesis above is strictly stronger than what `LinkEmbedding` carries.
This section proves it, by exhibiting a link that is disjoint everywhere and
uniformly separated nowhere.

Without this, a later reader could "simplify" `HasUniformSeparation` away by
appealing to `disjoint`, and every bound below would silently become vacuous —
the precise failure mode that produced four vacuous declarations in
`QOU.MobiusEnergy` before 2026-08-30. -/

namespace MobiusMutualChannel


variable {M : Type*}


/-- The counterexample link: two components, disjoint everywhere, separation
    decaying to zero. -/
noncomputable def shrinkingLink (m : M) : LinkEmbedding M 2 where
  component := fun _ => pointKnot m
  sep := fun i s j t => if i = j then 0 else decayingSep s t
  sep_symm := by
    intro i s j t
    by_cases h : i = j
    · subst h; simp
    · rw [if_neg h, if_neg (Ne.symm h), decayingSep_symm]
  sep_nonneg := by
    intro i s j t
    by_cases h : i = j
    · simp [h]
    · rw [if_neg h]; exact le_of_lt (decayingSep_pos s t)
  disjoint := by
    intro i j hij s t
    rw [if_neg hij]
    exact decayingSep_pos s t
  sep_self := by intro i s t; simp [pointKnot]

/-- **`disjoint` does not imply `HasUniformSeparation`.**

    The `shrinkingLink` satisfies every `LinkEmbedding` field — in particular
    `disjoint`, so its mutual integrand is positive everywhere — and admits no
    uniform gap whatsoever.

    Consequence: the bound in `mutualIntegrand_le_of_uniformSeparation` is a
    genuine additional hypothesis about the link, not repackaged `disjoint`.
    Concretely, this is where compactness of the components enters the mutual
    channel; drop it and the integrals below cease to exist. -/
theorem disjoint_not_imp_uniformSeparation (m : M) :
    ¬ ∃ δ : ℝ, LinkEmbedding.HasUniformSeparation (shrinkingLink m) δ := by
  rintro ⟨δ, hδpos, hsep⟩
  -- Evaluate the separation far out along the first parameter.
  have h01 : (0 : Fin 2) ≠ 1 := by decide
  have hbound := hsep 0 1 h01 (1 / δ) 0
  -- At `s = 1/δ`, `t = 0` the separation is `1 / (1 + 1/δ)`.
  have hval : (shrinkingLink m).sep 0 (1 / δ) 1 0 = 1 / (1 + 1 / δ) := by
    have hred : (shrinkingLink m).sep 0 (1 / δ) 1 0
        = (if (0 : Fin 2) = 1 then 0 else decayingSep (1 / δ) 0) := rfl
    rw [hred, if_neg h01]
    unfold decayingSep
    rw [abs_of_pos (by positivity : (0:ℝ) < 1 / δ), abs_zero, add_zero]
  rw [hval] at hbound
  have hden : (0:ℝ) < 1 + 1 / δ := by positivity
  rw [le_div_iff₀ hden] at hbound
  -- `δ * (1 + 1/δ) = δ + 1`, so the hypothesis forces `δ + 1 ≤ 1`, i.e. `δ ≤ 0`.
  have hexp : δ * (1 + 1 / δ) = δ + 1 := by field_simp
  rw [hexp] at hbound
  linarith

/-! ## 8. The realisable-triples restriction

`realisable_forces_inverse_square` and its division-free form `realisableScaling_forces`,
over any ordered commutative ring, are in `QOU.Core.MobiusMutualChannelAlgebra`. -/

end MobiusMutualChannel


/-! ## §3  The integral — the Mathlib payoff

With the bound in hand the mutual channel is integrable by the ordinary route.
Measurability of `sep` in the integration variable is carried as a hypothesis:
`LinkEmbedding.sep` is a bare function with no regularity, so there is nothing
to derive it from. -/

namespace LinkEmbedding


variable {M : Type*} {n : ℕ}


end LinkEmbedding
namespace MobiusMutualChannel

end MobiusMutualChannel
namespace LinkEmbedding
variable {M : Type*} {n : ℕ}

end LinkEmbedding
namespace MobiusMutualChannel

end MobiusMutualChannel
namespace LinkEmbedding
variable {M : Type*} {n : ℕ}

end LinkEmbedding

end QOU
