import BraidKnotOctonion.Vassiliev.FiniteTypeInvariant
import QOU.MassTheory.MilnorParitySignLaw
import Mathlib.Tactic

/-!
# The Milnor = leading-Vassiliev bridge (honest conjecture classes)

This file states — as **content-bearing conjecture classes** (§3b-tax: real
`Prop` fields carrying the claim's shape, **no instance**) — the two deep
theorems that connect the finite-type scaffold (`FiniteTypeInvariant.lean`,
`WeightSystem.lean`) to Milnor's link invariants, and hooks them to #4471's
`leadingOrder A = 2(A−1)` (`QOU.MassTheory.MilnorParitySignLaw`).

**None of these deep theorems is proved here, and none is axiomatized.** They
are open in Mathlib; the classes carry the falsifiable content and are left
*instance-less*.  Downstream we prove one *conditional* result (§3b-cond): given
the bridge class, the first Vassiliev invariant that separates the A-component
Brunnian link from the unlink sits at degree `leadingOrder A`, by `±μ̄(12…A) = ±1` — the
exact-order refinement #4471's general `MilnorExactOrder` conjecture requires.

## The two conjecture classes

* `SymbolIsWeightSystem` — **Kontsevich universality** (Bar-Natan 1995,
  Kontsevich): the degree-`m` symbol of an order-`≤ m` finite-type invariant
  descends to a weight system on `ChordDiagram m` (mod 1T + 4T), and every
  weight system is so realized.
* `BrunnianVassilievBridge` — the **Milnor = leading-Vassiliev bridge**
  (Habiro 2005, Theorems 2 and 3, restated as Habiro–Meilhan 2007, Theorem 1.1;
  Habiro–Meilhan 2007, Theorem 1.2): no Vassiliev invariant of order `< 2(A−1)`
  separates an `A`-component Brunnian link from the unlink, and one of order
  `2(A−1)` separates them by `±μ̄(12…A) = ±1`. The separation by `±1` is not part
  of the cited theorems, which give the difference in degree `2(A−1)` as a
  quadratic form in the Milnor invariants; see
  `docs/audits/2026-12-31-habiro-clasper-plan.md`.

## References

* Bar-Natan, *On the Vassiliev knot invariants*, Topology 34 (1995) 423–472,
  <https://doi.org/10.1016/0040-9383(95)93237-2>.
* Habegger–Masbaum, *The Kontsevich integral and Milnor's invariants*, Topology
  39 (2000) 1253–1289, <https://doi.org/10.1016/S0040-9383(99)00041-5>.
* Habiro, *Brunnian links, claspers and Goussarov–Vassiliev finite type
  invariants*, Math. Proc. Cambridge Philos. Soc. 142 (2007) 459–468,
  <https://arxiv.org/abs/math/0510460>.
* Habiro–Meilhan, *Finite type invariants and Milnor invariants for Brunnian
  links*, <https://arxiv.org/abs/math/0510534>.
* Meilhan–Yasuhara, *Milnor invariants and the HOMFLYPT polynomial*, Geom.
  Topol. 16 (2012) 889–917, <https://doi.org/10.2140/gt.2012.16.889>.
-/

namespace QOU.KnotTheory.Vassiliev

universe u v

/-! ## Conjecture class 1 — Kontsevich universality (symbol = weight system) -/

/-- **Conjecture class (primary): the symbol of a finite-type invariant is a
weight system.** For a type `K` of knots with a `VassilievSetup S` and a chord-
diagram assignment `chord` (the double-point pattern of a singular object), the
degree-`m` symbol of every order-`≤ m` invariant descends to a weight system on
`ChordDiagram m` modulo the 1T and 4T relations, and conversely every weight
system arises as such a symbol (Kontsevich integral universality).

Honest scope: this is Kontsevich's theorem, **open in Mathlib**; the class is
content-bearing and **instance-less**.  It is NOT axiomatized. -/
class SymbolIsWeightSystem (K : Type u) (S : VassilievSetup.{u, v} K)
    (chord : ∀ {m : ℕ}, S.Sing m → ChordDiagram m) : Prop where
  /-- Every order-`≤ m` invariant's symbol equals a weight system evaluated on
  the chord diagram of the double-point pattern. -/
  symbol_is_weight : ∀ (m : ℕ) (val : K → ℤ), S.IsFiniteType m val →
    ∃ w : WeightSystem ℤ m, ∀ s : S.Sing m,
      S.symbol val m s = w (AReduced.mk (chord s))
  /-- Every weight system is realized as the symbol of some order-`≤ m`
  invariant (universality / surjectivity of the symbol map). -/
  weight_is_realized : ∀ (m : ℕ) (w : WeightSystem ℤ m),
    ∃ val : K → ℤ, S.IsFiniteType m val ∧
      ∀ s : S.Sing m, S.symbol val m s = w (AReduced.mk (chord s))

/-! ## Conjecture class 2 — the Milnor = leading-Vassiliev bridge -/

/-- **Cited class: Milnor = leading Vassiliev for Brunnian links** (Habiro 2005,
Theorems 2 and 3; Habiro–Meilhan 2007, Theorems 1.1 and 1.2). For families `brunnian unlink : ℕ → K`, where `brunnian A` is
an `A`-component Brunnian link with `μ̄(12…A) = ±1` and `unlink A` the `A`-component
unlink:

* an `A`-component Brunnian link is `C_{A−1}`-equivalent to the unlink, so **every
  invariant of order `< 2(A−1)` takes the same value on `brunnian A` as on
  `unlink A`** (it need not be `0`: a constant invariant has order `0`); and
* in degree `2(A−1)` an invariant minus its unlink value is a quadratic form in the
  length-`A` Milnor invariants, and some invariant of that order **separates**
  `brunnian A` from `unlink A` by `±1`.

Honest scope: Habiro's theorem is not in Mathlib; the class is content-bearing and
**instance-less**, not axiomatized. A constant invariant satisfies neither field
vacuously: it fails `muBar_realized`, and `vassiliev_trivial_below` compares values
rather than asserting them zero. The algebraic shadow of the exact order — the Jones
quantum-trace deficit of the `(A−1)`-fold nested commutator of pure-braid generators
has order exactly `2(A−1)` in `q − q⁻¹` over `ℤ[q, q⁻¹]` — is proved, with no class,
as `MathlibExt.FlipCommutator.exact_order_jones`. -/
class BrunnianVassilievBridge (K : Type u) (S : VassilievSetup.{u, v} K)
    (brunnian unlink : ℕ → K) : Prop where
  /-- In degree `2(A−1)` some Vassiliev invariant separates the `A`-component
  Brunnian link from the unlink by `±1`. -/
  muBar_realized : ∀ A : ℕ, 2 ≤ A → ∃ val : K → ℤ,
    S.IsFiniteType (2 * (A - 1)) val ∧
      (val (brunnian A) - val (unlink A) = 1 ∨ val (brunnian A) - val (unlink A) = -1)
  /-- Below degree `2(A−1)` no Vassiliev invariant separates the `A`-component
  Brunnian link from the unlink. -/
  vassiliev_trivial_below : ∀ A : ℕ, 2 ≤ A → ∀ val : K → ℤ,
    S.IsFiniteType (2 * (A - 1) - 1) val → val (brunnian A) = val (unlink A)

/-! ## Alignment with #4471 and the conditional exact-order result -/

open QOU.MassTheory.MilnorParitySignLaw in
/-- The Vassiliev degree `2(A−1)` used by the bridge class is #4471's leading
Milnor order `leadingOrder A`. (Alignment check between the two independently
defined quantities.) -/
theorem vassilievDegree_eq_leadingOrder (A : ℕ) :
    2 * (A - 1) = leadingOrder A := rfl

open QOU.MassTheory.MilnorParitySignLaw in
/-- **(CONDITIONAL on `BrunnianVassilievBridge`.)** Given the Milnor =
leading-Vassiliev bridge, some Vassiliev invariant of order `leadingOrder A = 2(A−1)`
separates the `A`-component Brunnian link (`A ≥ 2`) from the unlink by `±1` (the
μ̄-invariant), and no strictly-lower-order invariant separates them.

This is the exact-order statement #4471's general `MilnorExactOrder` conjecture
needs: the leading Milnor order is *exactly* `2(A−1)` (not merely `≥`), the
missing refinement of `MilnorParitySignLaw`.  The only unproved input is the
class instance (§3b-cond). -/
theorem brunnian_exact_leadingOrder
    {K : Type u} (S : VassilievSetup.{u, v} K) (brunnian unlink : ℕ → K)
    [h : BrunnianVassilievBridge K S brunnian unlink] (A : ℕ) (hA : 2 ≤ A) :
    (∃ val : K → ℤ, S.IsFiniteType (leadingOrder A) val ∧
        (val (brunnian A) - val (unlink A) = 1 ∨ val (brunnian A) - val (unlink A) = -1))
      ∧ (∀ val : K → ℤ, S.IsFiniteType (leadingOrder A - 1) val →
        val (brunnian A) = val (unlink A)) := by
  refine ⟨?_, ?_⟩
  · -- `leadingOrder A` is definitionally `2 * (A - 1)`, so the field applies directly.
    obtain ⟨val, hft, hval⟩ := h.muBar_realized A hA
    exact ⟨val, hft, hval⟩
  · intro val hlow
    exact h.vassiliev_trivial_below A hA val hlow

end QOU.KnotTheory.Vassiliev
