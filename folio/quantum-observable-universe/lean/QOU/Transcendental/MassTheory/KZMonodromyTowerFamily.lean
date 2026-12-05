import QOU.Transcendental.MassTheory.KZMonodromyTowerInstance
import BraidKnotOctonion.JimboImageTowerLaurent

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

Transcendence of `q = e^{2πiκ}` is what makes evaluation injective on `R`, hence the level maps
separating. It holds for all but countably many `κ` (Lindemann–Weierstrass makes it hold, for
example, at every algebraic `κ ∉ ℚ`); nothing here picks a `κ`.

The shadow is the trivial character at `q = 1` (every generator ↦ 1), as in
`LaurentHeckeMonodromy`; it is not the Picard–Lefschetz transposition. The aether connection is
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

/-- Read an element of level `m` of the `R`-tower in level `m` of the tower over `K`. -/
noncomputable def inclLevel (m : ℕ) : towerR.H m →+* H (GT qK qK_ne_zero) (step qK qK_ne_zero) m where
  toFun a := ⟨a.1.1, HR_le_H m a.1 a.2⟩
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl

theorem inclLevel_injective (m : ℕ) : Function.Injective (inclLevel m) := fun _ _ h =>
  Subtype.ext (Subtype.ext (congrArg (fun x => x.1) h))

/-- **The level map**: back to level `m` over `K`, evaluate at `q = e^{2πiκ}`, conjugate. -/
noncomputable def φ (W : ∀ m : ℕ, (Mat m)ˣ) (m : ℕ) : towerR.H m →+* Mat m :=
  (conjHom (W m)).comp ((χK (qC κ) hκ).mapMatrix.comp ((ι qK qK_ne_zero m).toRingHom.comp
    ((levelEquiv qK qK_ne_zero qK_notRootOfUnity m).symm.toAlgHom.toRingHom.comp (inclLevel m))))

theorem φ_injective (W : ∀ m : ℕ, (Mat m)ˣ) (m : ℕ) : Function.Injective (φ κ hκ W m) := by
  intro a b h
  have h1 := conjHom_injective _ h
  have h2 : ι qK qK_ne_zero m ((levelEquiv qK qK_ne_zero qK_notRootOfUnity m).symm (inclLevel m a)) =
      ι qK qK_ne_zero m ((levelEquiv qK qK_ne_zero qK_notRootOfUnity m).symm (inclLevel m b)) :=
    Matrix.ext fun i j => (χK (qC κ) hκ).injective (congrFun (congrFun h1 i) j)
  exact inclLevel_injective m ((levelEquiv _ _ _ m).symm.injective (Subtype.val_injective h2))

theorem mapMatrix_jimbo_σ (m : ℕ) (j : Fin m) :
    (χK (qC κ) hκ).mapMatrix (jimbo qK qK_ne_zero m (Hecke.σ K qK qK⁻¹ m j)) =
      jimbo (qC κ) (qC_ne_zero κ) m (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j) := by
  rw [jimbo_σ, jimbo_σ, RingHom.mapMatrix_apply, KohnoAssembly.strandBraid_map, map_inv₀, χK_qK]

theorem φ_gen {W : ∀ m : ℕ, (Mat m)ˣ} (hW : IsKohno κ c W) (m : ℕ) (j : Fin m) :
    φ κ hκ W m (genAt towerR j) = kzHeckeC m c κ (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j) := by
  have hg : inclLevel m (genAt towerR j) =
      ⟨ψ qK qK_ne_zero m (Hecke.σ K qK qK⁻¹ m j), (mem_H_iff _ _ m _).2 ⟨_, rfl⟩⟩ :=
    Subtype.ext (ψ_σ qK qK_ne_zero j m j.2).symm
  rw [kzHeckeC_eq hW]
  change conjHom _ ((χK (qC κ) hκ).mapMatrix (ι _ _ m
    ((levelEquiv _ _ qK_notRootOfUnity m).symm (inclLevel m (genAt towerR j))))) = _
  rw [hg, levelEquiv_symm_ψ]
  change conjHom _ ((χK (qC κ) hκ).mapMatrix (jimbo qK qK_ne_zero m _)) = _
  rw [mapMatrix_jimbo_σ]

theorem mapMatrix_algebraMap (m : ℕ) (r : K) :
    (χK (qC κ) hκ).mapMatrix (algebraMap K (MatT (K := K) m) r) =
      algebraMap ℂ (Mat m) (χK (qC κ) hκ r) := by
  ext a b
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, Algebra.algebraMap_eq_smul_one,
    Matrix.smul_apply, Matrix.one_apply, smul_eq_mul]
  split_ifs <;> simp

/-- **The family instance**: the convention-D Temperley–Lieb tower over `ℤ[q, q⁻¹, (q²+1)⁻¹]`,
acted on by the KZ connection at `κ`, with the shadow `εAR` to `ℤ[1/2]`. -/
theorem kzFamilyInstance {W : ∀ m : ℕ, (Mat m)ˣ} (hW : IsKohno κ c W) :
    KZMonodromyTowerLevel towerR qU εAR (χ κ hκ) κ c (φ κ hκ W)
      (fun m j => genFund (permRep (R := ℂ) (k := m + 1)) κ c j) where
  transport m j := genFund_spec (permRep (R := ℂ) (k := m + 1)) κ c j
  gen m j := by
    rw [φ_gen κ c hκ hW, kzHeckeC_σ, localMonodromy_eq κ c j
      (genFund_spec (permRep (R := ℂ) (k := m + 1)) κ c j)]
  scalar m r := by
    have h1 : inclLevel m (algebraMap R (towerR.H m) r) =
        algebraMap K (H (GT qK qK_ne_zero) (step qK qK_ne_zero) m) (algebraMap R K r) := rfl
    change conjHom _ ((χK (qC κ) hκ).mapMatrix (ι _ _ m
      ((levelEquiv _ _ qK_notRootOfUnity m).symm (inclLevel m (algebraMap R _ r))))) = _
    rw [h1]
    erw [AlgEquiv.commutes, AlgHom.commutes]
    rw [mapMatrix_algebraMap, conjHom_algebraMap, χK_algebraMap]
  χ_q := χR_q _ _
  separating n a b ha hb hab := by
    obtain ⟨N, hN⟩ := hab
    have h := hN (max N n) (le_max_right _ _) (le_max_left _ _)
    exact congrArg Subtype.val (φ_injective κ hκ W _ h)
  shadow_at_one := εAR_q

include hκ in
/-- **`HeckeMonodromy` with a nontrivial shadow, because the generators are KZ monodromies.** -/
theorem heckeMonodromy_family : HeckeMonodromy towerR qU εAR := by
  obtain ⟨W, hW⟩ := exists_isKohno κ 0 (notRootOfUnity_of_transcendental _ hκ)
  exact KZMonodromyTowerLevel.heckeMonodromy (h := kzFamilyInstance κ 0 hκ hW)

end QOU.Mass.KZGeom.Family
