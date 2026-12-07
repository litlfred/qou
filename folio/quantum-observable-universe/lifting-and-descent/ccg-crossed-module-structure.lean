import QOU.LiftingDescent.CosimplicialCrossedGroupoid


/-!
# QOU.LiftingDescent.ccg_crossed_module_structure

The brane-tower cosimplicial crossed groupoid carries a crossed
module at each level, packaging the pair `(SU_qₙ(2), 𝒪_M^×)` together
with the boundary `∂(a) = a · 𝟏` and the conjugation action
`g · a = g a g⁻¹`.

This sibling file extracts the per-level `CrossedModule` from the
`crossedMod` field of `CosimplicialCrossedGroupoid`.  Equivariance
(Def 1.2(i)) and the Peiffer identity (Def 1.2(ii)) are read off the
structure's `equivariant` and `peiffer` fields.

LaTeX label: `lem:ccg-crossed-module-structure`

## References

- [yekutieli2014-descent] Combinatorial Descent Data for Gerbes, §1
  (Def 1.2, crossed groupoid; Rem 1.3, crossed module)
- [leitner2026] §3 Lifting and Descent
-/

namespace QOU.LiftingDescent

/-- **Crossed-module structure at each level of the brane-tower CCG.**

    At every level `n`, the cosimplicial crossed groupoid yields a
    `CrossedModule` whose carriers package the level-`n` analogues
    of `SU_qₙ(2)` and `𝒪_M^×`.  Equivariance and the Peiffer identity are
    fields of the `CrossedModule` structure, so every instance carries them.

    Not derived here: this returns the structure field
    `CosimplicialCrossedGroupoid.crossedMod` as it is, so the content is
    carried by that structure argument. A derivation is pending (§3b
    placeholder). -/
-- Ref: [yekutieli2014-descent] Def 1.2 (crossed groupoid; one object = crossed module, Rem 1.3)
-- Ref: [leitner2026] §3, Lemma: CCG crossed-module structure
theorem ccg_crossed_module_structure
    {M : Type*} (ccg : CosimplicialCrossedGroupoid M) (n : ℕ) :
    Nonempty CrossedModule :=
  ⟨ccg.crossedMod n⟩

/-- Equivariance of the per-level boundary map.

    Cited result: yekutieli2014-descent:def-1.2-i -/
-- Ref: [yekutieli2014-descent] Def 1.2(i) (D is G₁-equivariant)
theorem ccg_crossed_module_equivariant
    {M : Type*} (ccg : CosimplicialCrossedGroupoid M) (n : ℕ) :
    ∀ (g : (ccg.crossedMod n).G) (x : (ccg.crossedMod n).N),
      (ccg.crossedMod n).boundary ((ccg.crossedMod n).action g x)
        = g * (ccg.crossedMod n).boundary x * g⁻¹ :=
  (ccg.crossedMod n).equivariant

/-- The Peiffer identity at each level: acting by a boundary is
    conjugation in the band.

    Cited result: yekutieli2014-descent:def-1.2-ii -/
-- Ref: [yekutieli2014-descent] Def 1.2(ii) (Peiffer condition)
theorem ccg_crossed_module_peiffer
    {M : Type*} (ccg : CosimplicialCrossedGroupoid M) (n : ℕ) :
    ∀ (x y : (ccg.crossedMod n).N),
      (ccg.crossedMod n).action ((ccg.crossedMod n).boundary x) y
        = x * y * x⁻¹ :=
  (ccg.crossedMod n).peiffer

end QOU.LiftingDescent
