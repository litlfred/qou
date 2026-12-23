import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Algebra.Subalgebra.Basic
import Mathlib.Algebra.Algebra.Opposite
import Mathlib.RingTheory.Noetherian.Defs
import Mathlib.LinearAlgebra.FiniteDimensional.Defs

/-!
# QOU.Core.YekutieliZhangReesDualizing — Yekutieli–Zhang, Theorem 6.2 (rigid dualizing complexes from the Rees algebra)

-- Ref: [arxiv-math-9804005v3] A. Yekutieli, J. J. Zhang, *Rings with Auslander dualizing
-- complexes*, §6, Theorem 6.2 (`\label{a8.3}`), pp. 30–31; Definition 6.1.

**Scope.** Standing assumptions of §6: `k` a field, `A` a noetherian `k`-algebra (left and right
noetherian), `F = {Fₙ A}` a *noetherian connected filtration* (Def. 6.1): `Fₙ A · Fₘ A ⊂ F_{n+m} A`,
`F₋₁ A = 0`, `F₀ A = k`, `dim_k Fₙ A < ∞`, exhaustive, and the Rees algebra
`Ã = Rees^F A = ⊕ Fₙ A · tⁿ` noetherian. Theorem 6.2:
1. if `Ã` has a balanced dualizing complex `R̃`, then `R := (A ⊗^L_Ã R̃ ⊗^L_Ã A)[−1]` is a rigid
   dualizing complex over `A`;
2. if `R̃` is graded Auslander, then `R` is Auslander;
3. if `R̃` is graded Auslander and graded GKdim-Macaulay, then `R` is GKdim-Macaulay.
(Part 1 corrects Van den Bergh's Thm 8.6, which omits the shift `[−1]`.)

**Built here from Mathlib.** The filtration (`k`-submodules of `A`, Mathlib's product of
submodules), the connectedness and finiteness conditions, and the Rees algebra
`Rees^F A ⊂ A[t]` as an honest `Subalgebra k (Polynomial A)` (Mathlib's `ReesAlgebra` is the
ideal-adic one over a commutative ring and does not fit), with `t ∈ Rees^F A` proved.
Noetherian means `IsNoetherianRing` of the ring and of its opposite (left and right).

**Foundation (Mathlib lacks it).** `DualizingTheory k`: for each `k`-algebra, the objects of
`D^b(Mod A^e)` (and of the graded derived category for the Rees algebra), the shift, the derived
dehomogenisation `R̃ ↦ A ⊗^L_Ã R̃ ⊗^L_Ã A`, and the predicates balanced dualizing, rigid
dualizing, (graded) Auslander, (graded) GKdim-Macaulay. Mathlib has no dualizing complexes, no
`RHom` over `A^e` for bimodules, no local cohomology / χ-condition, no Auslander condition and no
GK-dimension (and the derived category is not in this checkout's olean set). The pinned
properties are the shift laws; the statement is relative to any instance.

**Hypotheses: Thm 6.2, not Cor. 6.8 (triage, item 34).** The corpus block
`quantum-observable-universes/rigid-dualizing-complex.lean:89` cites Thm 6.2 with the
hypotheses "A filtered with gr A noetherian and carrying a graded Auslander balanced dualizing
complex". Those are the hypotheses of **Thm 0.7 = Cor. 6.8** (the `gr A` version, which follows
from Thm 6.2 together with Thm 7.1). Theorem 6.2 itself assumes everything about the Rees algebra
`Ã`, and that is what is stated here.

**Degenerate instances.** An instance whose predicates are all `True` makes the statement trivial;
one whose `IsRigidDualizing` is `False` makes it false. Nothing in Lean can rule these out without
the derived category; the named hypothesis is meaningful only for the intended instance.

§7c: the base ring is a field `k`, as in the source (`k`-algebras, `dim_k Fₙ A < ∞`); `A` is an
arbitrary (noncommutative) ring, and the filtration is indexed by `ℤ` as in the source.

**Proved case.** For an algebra that is finitely generated as a module over a field, or over a commutative ring of finite
global dimension, part 1 is a theorem, with the dual of the Rees algebra over `R[t]` in degree `-1` in place of the
balanced complex. The specialisation to `t = 1`, the shift and the rigidifying isomorphisms are proved over every
commutative ring, for filtrations with projective quotients: `QOU.QuantumObservableUniverses.rees_rigid_dual`
(`MathlibExt/RigidDual/ReesDual.lean`, `MathlibExt/RigidDual/LineRigid.lean`).

The cited result is the named hypothesis `YekutieliZhangThm62`; no axiom, no `sorry`.
-/

namespace QOU.Core.YekutieliZhangReesDualizing

open Polynomial

variable (k : Type) [Field k]

/-- **Definition 6.1 (data).** A connected filtration of the `k`-algebra `A`: `ℤ`-indexed,
increasing, multiplicative, exhaustive, `F₋₁ = 0`, `F₀ = k`, each `Fₙ` finite-dimensional. -/
structure ConnectedFiltration (A : Type) [Ring A] [Algebra k A] where
  F : ℤ → Submodule k A
  mono : Monotone F
  mul_le : ∀ n m, F n * F m ≤ F (n + m)
  exhaustive : ∀ a : A, ∃ n, a ∈ F n
  neg_one : F (-1) = ⊥
  zero : F 0 = 1
  finiteDim : ∀ n, FiniteDimensional k (F n)

variable {k}

/-- The Rees algebra `Rees^F A = ⊕_{n ≥ 0} Fₙ A · tⁿ ⊂ A[t]`. -/
def rees {A : Type} [Ring A] [Algebra k A] (F : ConnectedFiltration k A) :
    Subalgebra k (Polynomial A) where
  carrier := {p | ∀ n : ℕ, p.coeff n ∈ F.F n}
  mul_mem' := by
    intro p q hp hq n
    rw [Polynomial.coeff_mul]
    refine Submodule.sum_mem _ fun x hx => ?_
    have hx' : (x.1 : ℤ) + x.2 = n := by
      have := Finset.mem_antidiagonal.mp hx; exact_mod_cast this
    have := F.mul_le x.1 x.2 (Submodule.mul_mem_mul (hp x.1) (hq x.2))
    rwa [hx'] at this
  add_mem' := by
    intro p q hp hq n
    rw [Polynomial.coeff_add]; exact Submodule.add_mem _ (hp n) (hq n)
  algebraMap_mem' := by
    intro r n
    rw [Polynomial.algebraMap_apply, Polynomial.coeff_C]
    split_ifs with h
    · subst h
      have : (algebraMap k A r) ∈ (1 : Submodule k A) := Submodule.algebraMap_mem r
      simp [F.zero, this]
    · exact Submodule.zero_mem _

/-- `t ∈ Rees^F A` (because `1 ∈ F₀ ⊂ F₁`), so `Ã / (t − 1)` makes sense. -/
theorem X_mem_rees {A : Type} [Ring A] [Algebra k A] (F : ConnectedFiltration k A) :
    (Polynomial.X : Polynomial A) ∈ rees F := by
  intro n
  rw [Polynomial.coeff_X]
  split_ifs with h
  · subst h
    have h0 : (1 : A) ∈ F.F 0 := by rw [F.zero]; exact Submodule.one_le.mp le_rfl
    exact F.mono (by norm_num : (0 : ℤ) ≤ 1) (by simpa using h0)
  · exact Submodule.zero_mem _

/-- Left and right noetherian. -/
def IsTwoSidedNoetherian (B : Type) [Ring B] : Prop :=
  IsNoetherianRing B ∧ IsNoetherianRing Bᵐᵒᵖ

variable (k)

/-- **Definition 6.1.** A noetherian connected filtration: connected, with noetherian Rees
algebra. -/
structure NoetherianConnectedFiltration (A : Type) [Ring A] [Algebra k A]
    extends ConnectedFiltration k A where
  rees_noetherian : IsTwoSidedNoetherian (rees toConnectedFiltration)

/-- **Foundation: derived categories of bimodules and dualizing complexes over noncommutative
`k`-algebras.** -/
structure DualizingTheory where
  /-- Objects of `D^b(Mod A^e)`. -/
  Cpx : (A : Type) → [Ring A] → [Algebra k A] → Type
  /-- Objects of the graded derived category `D^b(GrMod Ã^e)` of the Rees algebra. -/
  GrCpx : {A : Type} → [Ring A] → [Algebra k A] → ConnectedFiltration k A → Type
  /-- The shift `[n]`. -/
  shift : {A : Type} → [Ring A] → [Algebra k A] → Cpx A → ℤ → Cpx A
  shift_zero : ∀ {A : Type} [Ring A] [Algebra k A] (R : Cpx A), shift R 0 = R
  shift_add : ∀ {A : Type} [Ring A] [Algebra k A] (R : Cpx A) (m n : ℤ),
    shift (shift R m) n = shift R (m + n)
  /-- The derived dehomogenisation `R̃ ↦ A ⊗^L_Ã R̃ ⊗^L_Ã A`. -/
  dehom : {A : Type} → [Ring A] → [Algebra k A] → (F : ConnectedFiltration k A) →
    GrCpx F → Cpx A
  IsBalancedDualizing : {A : Type} → [Ring A] → [Algebra k A] → {F : ConnectedFiltration k A} →
    GrCpx F → Prop
  IsGradedAuslander : {A : Type} → [Ring A] → [Algebra k A] → {F : ConnectedFiltration k A} →
    GrCpx F → Prop
  IsGradedGKdimMacaulay : {A : Type} → [Ring A] → [Algebra k A] →
    {F : ConnectedFiltration k A} → GrCpx F → Prop
  IsRigidDualizing : {A : Type} → [Ring A] → [Algebra k A] → Cpx A → Prop
  IsAuslander : {A : Type} → [Ring A] → [Algebra k A] → Cpx A → Prop
  IsGKdimMacaulay : {A : Type} → [Ring A] → [Algebra k A] → Cpx A → Prop

/-- **Yekutieli–Zhang, Theorem 6.2** (named hypothesis), with its own hypotheses (on the Rees
algebra `Ã`), not those of Cor. 6.8.

Cited result: arxiv-math-9804005v3#theorem:6.2 -/
def YekutieliZhangThm62 (D : DualizingTheory k) : Prop :=
  ∀ (A : Type) [Ring A] [Algebra k A], IsTwoSidedNoetherian A →
    ∀ (F : NoetherianConnectedFiltration k A) (Rt : D.GrCpx F.toConnectedFiltration),
      D.IsBalancedDualizing Rt →
        D.IsRigidDualizing (D.shift (D.dehom F.toConnectedFiltration Rt) (-1)) ∧
        (D.IsGradedAuslander Rt →
          D.IsAuslander (D.shift (D.dehom F.toConnectedFiltration Rt) (-1))) ∧
        (D.IsGradedAuslander Rt → D.IsGradedGKdimMacaulay Rt →
          D.IsGKdimMacaulay (D.shift (D.dehom F.toConnectedFiltration Rt) (-1)))

end QOU.Core.YekutieliZhangReesDualizing
