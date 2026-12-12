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

/-! ## 8. The realisable-triples restriction — §7's open sub-item, CLOSED

§7 proved that Möbius invariance forces `f d = f 1 / d ^ 2`, and its docstring
flags one honest gap: `MobiusInvariantKernel` quantifies over **unconstrained**
positive triples `(d, da, db)`, while a geometrically realisable triple is three
distances among three points of `ℝ³` and must satisfy the triangle
inequalities. The witness §7 uses, `(1, 1/d, 1)`, needs `d ≥ 1/2`; the natural
alternative `da = db = 1/√d` covers only `d ≤ 4`. Neither family reaches all of
`(0, ∞)`, so §7 left open whether the characterisation survives the restriction.

**It does.** The mistake in §7's framing was looking for a *single* witness
family. The realisable hypothesis is a **two-parameter** family, and that is
enough room to bootstrap.

Take the isosceles configuration `da = db = t` with chord `c`. Of the three
triangle inequalities only `c ≤ 2t` binds — `t ≤ c + t` holds for free — and
invariance reads

    f (c / t²) = t⁴ · f c        whenever  0 < c,  0 < t,  c ≤ 2t.

That is `isoscelesStep`, and the rest is two applications of it:

* **`x ≤ 4`:** take `c = 1`, `t = 1/√x`. Realisable exactly when `√x ≤ 2`, i.e.
  `x ≤ 4`, which is the hypothesis; the argument lands on `c/t² = x`.
* **`x > 4`:** take `c = 1/x`, `t = 1/x`. Realisable because `1/x ≤ 2/x`, and
  again `c/t² = x`. Now `c = 1/x < 1/4`, so the first case applies to `f c`, and
  substituting gives the result.

So the restricted hypothesis is **not** weaker in its consequence, and §7's
result may now be cited without the caveat. Bean `qou-zfs6`.

**What this does not do.** It does not make the triples *geometric*: `Realisable`
is the triangle-inequality predicate on three reals, which is exactly the
condition for three points of `ℝ³` to realise them, but no points are
constructed here. And it says nothing about the FHW crossing bound or the mutual
channel's magnitude — it is purely about the kernel's functional form.
-/

namespace MobiusMutualChannel
variable {M : Type*}

/-- **The isosceles step.** With the inversion centre equidistant from both
    curve points (`da = db = t`), only `c ≤ 2t` binds, and invariance becomes a
    clean scaling law. This is the two-parameter freedom §7's single-witness
    search missed. -/
theorem isoscelesStep {f : ℝ → ℝ} (h : MobiusInvariantOnRealisable f)
    {c t : ℝ} (hc : 0 < c) (ht : 0 < t) (hle : c ≤ 2 * t) :
    f (c / t ^ 2) = t ^ 4 * f c := by
  have hr : Realisable c t t :=
    ⟨hc, ht, ht, by linarith, by linarith, by linarith⟩
  have key := h c t t hr
  rw [show t * t = t ^ 2 by ring] at key
  have ht2 : (t : ℝ) ^ 2 ≠ 0 := by positivity
  field_simp at key
  linarith [key]


end MobiusMutualChannel

namespace MobiusMutualChannel
variable {M : Type*}

/-- Step one: the characterisation on `(0, 4]`, from `c = 1` and `t = 1/√x`. -/
theorem realisable_inverse_square_of_le_four
    {f : ℝ → ℝ} (h : MobiusInvariantOnRealisable f)
    {x : ℝ} (hx : 0 < x) (hx4 : x ≤ 4) :
    f x = f 1 / x ^ 2 := by
  set s := Real.sqrt x with hs
  have hs0 : 0 < s := Real.sqrt_pos.mpr hx
  have hsx : s ^ 2 = x := Real.sq_sqrt hx.le
  have hs2 : s ≤ 2 := by
    have : Real.sqrt x ≤ Real.sqrt 4 := Real.sqrt_le_sqrt hx4
    rwa [show Real.sqrt 4 = 2 by
      rw [show (4:ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num : (0:ℝ) ≤ 2)]] at this
  have ht : (0:ℝ) < 1 / s := by positivity
  have hle : (1:ℝ) ≤ 2 * (1 / s) := by
    have hinv : s * (1 / s) = 1 := by field_simp
    nlinarith [hinv, hs2, ht, hs0]
  have hstep := isoscelesStep h (by norm_num : (0:ℝ) < 1) ht hle
  have harg : (1:ℝ) / (1 / s) ^ 2 = x := by
    field_simp; linarith [hsx]
  rw [harg] at hstep
  rw [hstep]
  have : (1 / s) ^ 4 = 1 / x ^ 2 := by
    have : s ^ 4 = x ^ 2 := by nlinarith [hsx]
    field_simp; linarith [this]
  rw [this]; ring


end MobiusMutualChannel

namespace MobiusMutualChannel
variable {M : Type*}

/-- **§7's open sub-item, closed: the restricted hypothesis still forces the
    inverse square, on all of `(0, ∞)`.**

    So `mobiusInvariant_forces_inverse_square` may be cited without its
    realisability caveat: no conclusion of §7 depended on triples the geometry
    cannot present. -/
theorem realisable_forces_inverse_square
    {f : ℝ → ℝ} (h : MobiusInvariantOnRealisable f)
    {x : ℝ} (hx : 0 < x) :
    f x = f 1 / x ^ 2 := by
  rcases le_or_gt x 4 with hx4 | hx4
  · exact realisable_inverse_square_of_le_four h hx hx4
  · -- `c = t = 1/x`: realisable since `1/x ≤ 2/x`, and `c / t ^ 2 = x`.
    have hxpos : (0:ℝ) < 1 / x := by positivity
    have hle : (1:ℝ) / x ≤ 2 * (1 / x) := by linarith [hxpos]
    have hstep := isoscelesStep h hxpos hxpos hle
    have harg : (1:ℝ) / x / (1 / x) ^ 2 = x := by field_simp
    rw [harg] at hstep
    -- `1/x < 1/4 ≤ 4`, so step one applies to `f (1/x)`
    have hsmall : (1:ℝ) / x ≤ 4 := by
      have hx0 : (0:ℝ) < x := by linarith
      have : (1:ℝ) / x ≤ 1 := by rw [div_le_one hx0]; linarith
      linarith
    have hinner := realisable_inverse_square_of_le_four h hxpos hsmall
    rw [hstep, hinner]
    field_simp


end MobiusMutualChannel

end MobiusMutualChannel


/-! ## §3  The integral — the Mathlib payoff

With the bound in hand the mutual channel is integrable by the ordinary route.
Measurability of `sep` in the integration variable is carried as a hypothesis:
`LinkEmbedding.sep` is a bare function with no regularity, so there is nothing
to derive it from. -/

namespace LinkEmbedding


variable {M : Type*} {n : ℕ}


namespace MobiusMutualChannel

/-- **THE DISCRIMINATOR.** Möbius invariance forces the inverse square.

    No ansatz, no fitted exponent, no appeal to the measured numbers: the
    hypothesis is the symmetry alone, and the conclusion is the kernel. Any
    orientation-blind functional of separation that is Möbius invariant against
    the arclength density *is* `f(1)/d²` — so the mutual channel's `1 / sep ^ 2`
    is the unique such kernel up to the overall constant.

    This is what §§1-6 could not supply. Those sections admit a whole class of
    candidates; this one cuts the class to a single ray.

    **🛑 SCOPE — the hypothesis is stronger than the geometry supplies, and the
    gap is at small chord.** `MobiusInvariantKernel` quantifies over
    *unconstrained* positive triples `(d, da, db)`. A geometrically realisable
    triple is three distances among three points of `ℝ³`, so it must satisfy the
    triangle inequalities; the witness this proof uses, `(1, 1/d, 1)`, needs
    `1/d ≤ 2`, i.e. **`d ≥ 1/2`**. For `d < 1/2` that triple is not realisable by
    any configuration, so the conclusion at small `d` rests on invariance over
    triples the geometry never presents.

    Taking `da = db = 1/√d` instead is realisable for `d ≤ 4` and fails past it,
    so neither single *witness family* covers `(0, ∞)`.

    **🟩 RESOLVED in §8 below — this caveat is retained as the record of the gap,
    not as a live one.** The restricted hypothesis gives the same conclusion:
    `realisable_forces_inverse_square` proves `f x = f 1 / x ^ 2` on all of
    `(0, ∞)` from `MobiusInvariantOnRealisable` alone. The gap was in the search,
    not in the mathematics — looking for ONE witness family missed that the
    realisable hypothesis is a two-parameter family, and the isosceles
    configuration `da = db = t` bootstraps from `(0, 4]` to everything.

    So this theorem MAY now be cited as forced by invariance over geometrically
    realisable triples; cite `realisable_forces_inverse_square` when that is the
    hypothesis you have. Bean `qou-zfs6`. -/
theorem mobiusInvariant_forces_inverse_square
    {f : ℝ → ℝ} (hf : MobiusInvariantKernel f) {d : ℝ} (hd : 0 < d) :
    f d = f 1 / d ^ 2 := by
  have hd' : d ≠ 0 := ne_of_gt hd
  -- Evaluate the invariance law at chord `1`, with the inversion centre placed
  -- so that `da * db = 1 / d`; the transformed chord is then exactly `d`.
  have h := hf 1 (1 / d) 1 one_pos (by positivity) one_pos
  have hrw : (1 : ℝ) / (1 / d * 1) = d := by field_simp
  rw [hrw] at h
  -- `h : f d * (1 / (1 / d) ^ 2) * (1 / 1 ^ 2) = f 1`, i.e. `f d * d ^ 2 = f 1`.
  field_simp at h
  field_simp
  linarith [h]


end MobiusMutualChannel

namespace MobiusMutualChannel

/-- The converse: the inverse-square kernel really is Möbius invariant, so the
    characterisation above is not vacuous. Together with it, `1/d²` is the
    unique Möbius-invariant separation kernel up to scale. -/
theorem inverse_square_mobiusInvariant :
    MobiusInvariantKernel (fun d => 1 / d ^ 2) := by
  intro d da db hd hda hdb
  have hd' : d ≠ 0 := ne_of_gt hd
  have hda' : da ≠ 0 := ne_of_gt hda
  have hdb' : db ≠ 0 := ne_of_gt hdb
  field_simp


end MobiusMutualChannel

end LinkEmbedding

end QOU
