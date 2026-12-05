import QOU.Transcendental.MassTheory.KZMonodromyTowerInstance
import BraidKnotOctonion.JimboImageTowerPermShadow

/-!
# A KZ monodromy tower with a classical shadow: the coupling as a variable

Physics-gap front C, follow-up. `KZMonodromyTowerInstance.kzInstance` realises the level-wise
KZ Step-2 class at each generic `κ`, but over `ℂ` the only ring map with `q ↦ 1` lands in the zero
ring, so its shadow is `PUnit`. Here the tower is the convention-D Temperley–Lieb tower over the
coupling ring `R = ℤ[q, q⁻¹, (q²+1)⁻¹]` (`JimboImageTower.Laurent.towerR`), and the KZ connection
at `κ` acts on it through evaluation `χ : R → ℂ`, `q ↦ e^{2πiκ}`.

* `kzFamilyInstance` — **`KZMonodromyTowerLevel` holds for `towerR` with the shadow
  `εAR : AR → ℤ[1/2]`**, a nonzero ring, for every `κ` with `e^{2πiκ}` transcendental.
  Level `m` acts by: read the element in the tower over the fraction field, evaluate its matrix
  entries at `q = e^{2πiκ}`, conjugate by a Kohno intertwiner. The generators act as the KZ
  local monodromies.
* `heckeMonodromy_family` — so `HeckeMonodromy` holds for the `R`-tower with a nontrivial shadow,
  because its generators are KZ monodromies.
* Both take any shadow `ε` over `q ↦ 1`. Two are built algebraically: `εAR` (to `ℤ[1/2]`, the
  trivial character) and `εP` (`JimboImageTowerPermShadow`: to the permutation tower at `q = 1`,
  every generator ↦ the flip of two tensor factors, an involution `≠ 1`: the transposition).

Transcendence of `q = e^{2πiκ}` is what makes evaluation injective on `R`, hence the level maps
separating. It holds for all but countably many `κ` (Lindemann–Weierstrass makes it hold, for
example, at every algebraic `κ ∉ ℚ`); nothing here picks a `κ`.

With `εP` the shadow of each generator is a transposition, as Picard–Lefschetz predicts for a
simple branch point; that the colour-cubic monodromy is that transposition is still the separate,
measured fact (`colour_cubic_branch_monodromy_probe.py`). The aether connection is
not identified with KZ (`qou-d0qq`); nothing is wired; `q₀` is not touched.

Archimedean step: T2 `kzFamilyInstance` (KZ transport and the Kohno comparison). The `R`-tower,
its trace, its shadow and the evaluation maps are algebraic and live in
`BraidKnotOctonion/JimboImageTowerLaurent.lean`.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987); held copy `library/kohno1987-aif`.
-- Ref: [jimbo1986] Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-/

namespace QOU.Mass.KZGeom.Family

open QOU.Mass.KZGeom QOU.Mass.KZGeom.Instance QOU.Mass.KohnoAssembly QOU.Mass.KZHolonomy
open QOU.MathlibExt.Braid QOU.MathlibExt.OcneanuTrace QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.JimboActionKernel AlgebraTowerColimit QOU.SchurWeyl.JimboImageTower
open QOU.SchurWeyl.JimboImageTower.Laurent QOU.Mass.LaurentHecke QOU.MathlibExt.SeparatedLevel
open Complex

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable (κ c : ℂ) (hκ : Transcendental ℤ (qC κ))

/-- Evaluation of the coupling ring at `q = e^{2πiκ}`. -/
noncomputable abbrev χ : R →+* ℂ := χR (qC κ) hκ

/-- **The level map**: back to level `m` over `K`, evaluate at `q = e^{2πiκ}`, conjugate. -/
noncomputable def φ (W : ∀ m : ℕ, (Mat m)ˣ) (m : ℕ) : towerR.H m →+* Mat m :=
  (conjHom (W m)).comp ((χK (qC κ) hκ).mapMatrix.comp ((ι qK qK_ne_zero m).toRingHom.comp
    ((levelEquiv qK qK_ne_zero qK_notRootOfUnity m).symm.toAlgHom.toRingHom.comp (inclLevel m))))

/-- **The family instance**: the convention-D Temperley–Lieb tower over `ℤ[q, q⁻¹, (q²+1)⁻¹]`,
acted on by the KZ connection at `κ`, with the shadow `εAR` to `ℤ[1/2]`. -/
theorem kzFamilyInstance {W : ∀ m : ℕ, (Mat m)ˣ} (hW : IsKohno κ c W) {Bε : Type*} [Ring Bε]
    (ε : AR →+* Bε) (hε : ε (algebraMap R AR (qU : R)) = 1) :
    KZMonodromyTowerLevel towerR qU ε (χ κ hκ) κ c (φ κ hκ W)
      (fun m j => genFund (permRep (R := ℂ) (k := m + 1)) κ c j) where
  transport m j := genFund_spec (permRep (R := ℂ) (k := m + 1)) κ c j
  gen m j := by
    have hg : φ κ hκ W m (genAt towerR j) = kzHeckeC m c κ (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j) := by
      rw [kzHeckeC_eq hW]
      change conjHom _ ((χK (qC κ) hκ).mapMatrix (ι _ _ m
        ((levelEquiv _ _ qK_notRootOfUnity m).symm (inclLevel m (genAt towerR j))))) = _
      rw [inclLevel_genAt, levelEquiv_symm_ψ]
      change conjHom _ ((χK (qC κ) hκ).mapMatrix (jimbo qK qK_ne_zero m _)) = _
      rw [mapMatrix_jimbo_σ]
    rw [hg, kzHeckeC_σ, localMonodromy_eq κ c j
      (genFund_spec (permRep (R := ℂ) (k := m + 1)) κ c j)]
  scalar m r := by
    change conjHom _ ((χK (qC κ) hκ).mapMatrix (ι _ _ m
      ((levelEquiv _ _ qK_notRootOfUnity m).symm (inclLevel m (algebraMap R _ r))))) = _
    rw [inclLevel_algebraMap]
    erw [AlgEquiv.commutes, AlgHom.commutes]
    rw [mapMatrix_algebraMap, conjHom_algebraMap, χK_algebraMap]
  χ_q := χR_q _ _
  separating n a b ha hb hab := by
    obtain ⟨N, hN⟩ := hab
    have h := hN (max N n) (le_max_right _ _) (le_max_left _ _)
    have h1 := conjHom_injective _ h
    have h2 := mapMatrix_injective (qC κ) hκ _ h1
    exact congrArg Subtype.val (inclLevel_injective _
      ((levelEquiv _ _ qK_notRootOfUnity _).symm.injective (Subtype.val_injective h2)))
  shadow_at_one := hε

include hκ in
/-- **`HeckeMonodromy` with a nontrivial shadow, because the generators are KZ monodromies.** -/
theorem heckeMonodromy_family {Bε : Type*} [Ring Bε] (ε : AR →+* Bε)
    (hε : ε (algebraMap R AR (qU : R)) = 1) : HeckeMonodromy towerR qU ε := by
  obtain ⟨W, hW⟩ := exists_isKohno κ 0 (notRootOfUnity_of_transcendental _ hκ)
  exact KZMonodromyTowerLevel.heckeMonodromy (h := kzFamilyInstance κ 0 hκ hW ε hε)

end QOU.Mass.KZGeom.Family
