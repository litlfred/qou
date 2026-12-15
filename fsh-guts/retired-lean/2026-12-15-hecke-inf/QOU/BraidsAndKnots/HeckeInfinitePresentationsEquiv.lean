import HeckeTemperleyLieb.HeckeCarrierInstancesAndFormalDischarge
import HeckeTemperleyLieb.HeckeTowerWitness
import QOU.MassTheory.HeckeSectorRep

/-!
# The three infinite-strand σ-form Hecke presentations are one algebra

The corpus presents the infinite-strand Hecke algebra `H_∞` three times, each as a `RingQuot`
of `FreeAlgebra R ℕ` with the braid and far-commutation relations:

| model | file | quadratic relation |
|---|---|---|
| `HeckeInf R q qi` (I) | `HeckeTemperleyLieb/HeckeCarrierInstancesAndFormalDischarge.lean` | `σ² = (q − qi)·σ + q·qi` |
| `HeckeTower R h` (W) | `HeckeTemperleyLieb/HeckeTowerWitness.lean` | `σ² = h·σ + 1` |
| `HeckeSectorRep.Hecke q qi` (S) | `QOU/MassTheory/HeckeSectorRep.lean` | `σ² = (q − qi)·σ + 1` |

This file proves that they are the same `R`-algebra, generator for generator (`σ_i ↦ σ_i`):

* `sectorEquivTower : HeckeSectorRep.Hecke q qi ≃ₐ[R] HeckeTower R (q − qi)`, with no hypothesis.
* `heckeInfEquivTower : HeckeInf R q qi ≃ₐ[R] HeckeTower R (q − qi)` when `q·qi = 1`.
* `heckeInfEquivSector : HeckeInf R q qi ≃ₐ[R] HeckeSectorRep.Hecke q qi` when `q·qi = 1`.

With `HeckeCarrierInstancesAndFormalDischarge.heckeToInf` (finite `SchurWeyl.Hecke R q qi n` into
`HeckeInf`) and `HeckeModelsBridge.toInfinite` (finite into `S`), every ℕ-indexed σ-form
presentation now has an explicit map from the finite two-parameter algebra `SchurWeyl.Hecke`:
`toTower` below is the one into `W`.

Everything is over an arbitrary `CommRing R`; the only hypothesis is the named `q·qi = 1`.
No axiom, no `sorry`.
-/

namespace QOU.Hecke.InfinitePresentationsEquiv

open HeckeTemperleyLieb.HeckeCarrierInstancesAndFormalDischarge
open QOU.MathlibExt.HeckeTowerWitness

variable {R : Type*} [CommRing R]

/-! ## Universal properties of `HeckeTower` and of the sector algebra -/

/-- Universal property of `HeckeTower R h`. -/
noncomputable def towerLift {A : Type*} [Ring A] [Algebra R A] (h : R) (g : ℕ → A)
    (hq : ∀ m, g m * g m = h • g m + 1)
    (hb : ∀ m, g (m + 1) * g m * g (m + 1) = g m * g (m + 1) * g m)
    (hf : ∀ m k, k + 1 < m → g m * g k = g k * g m) :
    HeckeTower R h →ₐ[R] A :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R g, by
    intro x y hrel
    induction hrel with
    | quad m =>
        simp only [fgen, map_mul, map_add, map_smul, map_one, FreeAlgebra.lift_ι_apply]
        exact hq m
    | braid m =>
        simp only [fgen, map_mul, FreeAlgebra.lift_ι_apply]
        exact hb m
    | far m k hk =>
        simp only [fgen, map_mul, FreeAlgebra.lift_ι_apply]
        exact hf m k hk⟩

@[simp]
theorem towerLift_twGen {A : Type*} [Ring A] [Algebra R A] (h : R) (g : ℕ → A)
    (hq : ∀ m, g m * g m = h • g m + 1)
    (hb : ∀ m, g (m + 1) * g m * g (m + 1) = g m * g (m + 1) * g m)
    (hf : ∀ m k, k + 1 < m → g m * g k = g k * g m) (m : ℕ) :
    towerLift h g hq hb hf (twGen h m) = g m :=
  (RingQuot.liftAlgHom_mkAlgHom_apply R (FreeAlgebra.lift R g) _ (FreeAlgebra.ι R m)).trans
    (FreeAlgebra.lift_ι_apply g m)

theorem tower_hom_ext {A : Type*} [Ring A] [Algebra R A] {h : R}
    {f g : HeckeTower R h →ₐ[R] A} (w : ∀ m, f (twGen h m) = g (twGen h m)) : f = g :=
  RingQuot.ringQuot_ext' R f g (FreeAlgebra.hom_ext (funext fun m => w m))

open QOU.MassTheory.HeckeSectorRep in
/-- Universal property of the sector algebra `HeckeSectorRep.Hecke q qi`. -/
noncomputable def sectorLift {A : Type*} [Ring A] [Algebra R A] (q qi : R) (g : ℕ → A)
    (hq : ∀ i, g i * g i = (q - qi) • g i + 1)
    (hb : ∀ i, g i * g (i + 1) * g i = g (i + 1) * g i * g (i + 1))
    (hc : ∀ i k, i + 2 ≤ k → g i * g k = g k * g i) :
    Hecke q qi →ₐ[R] A :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R g, by
    intro x y hrel
    induction hrel with
    | quad i =>
        simp only [map_mul, map_add, map_smul, map_one, FreeAlgebra.lift_ι_apply]
        exact hq i
    | braid i =>
        simp only [map_mul, FreeAlgebra.lift_ι_apply]
        exact hb i
    | comm i k hk =>
        simp only [map_mul, FreeAlgebra.lift_ι_apply]
        exact hc i k hk⟩

open QOU.MassTheory.HeckeSectorRep in
@[simp]
theorem sectorLift_gen {A : Type*} [Ring A] [Algebra R A] (q qi : R) (g : ℕ → A)
    (hq : ∀ i, g i * g i = (q - qi) • g i + 1)
    (hb : ∀ i, g i * g (i + 1) * g i = g (i + 1) * g i * g (i + 1))
    (hc : ∀ i k, i + 2 ≤ k → g i * g k = g k * g i) (i : ℕ) :
    sectorLift q qi g hq hb hc (gen q qi i) = g i :=
  (RingQuot.liftAlgHom_mkAlgHom_apply R (FreeAlgebra.lift R g) _ (FreeAlgebra.ι R i)).trans
    (FreeAlgebra.lift_ι_apply g i)

open QOU.MassTheory.HeckeSectorRep in
theorem sector_hom_ext {A : Type*} [Ring A] [Algebra R A] {q qi : R}
    {f g : Hecke q qi →ₐ[R] A} (w : ∀ i, f (gen q qi i) = g (gen q qi i)) : f = g :=
  RingQuot.ringQuot_ext' R f g (FreeAlgebra.hom_ext (funext fun m => w m))

theorem heckeInf_hom_ext {A : Type*} [Ring A] [Algebra R A] {q qi : R}
    {f g : HeckeInf R q qi →ₐ[R] A} (w : ∀ i, f (HeckeInf.σ R q qi i) = g (HeckeInf.σ R q qi i)) :
    f = g :=
  RingQuot.ringQuot_ext' (s := HeckeInfRel R q qi) R f g
    (FreeAlgebra.hom_ext (funext fun m => w m))

/-! ## Relations of the sector generators, in the shape the other two lifts ask for -/

open QOU.MassTheory.HeckeSectorRep in
theorem gen_braid (q qi : R) (i : ℕ) :
    gen q qi i * gen q qi (i + 1) * gen q qi i =
      gen q qi (i + 1) * gen q qi i * gen q qi (i + 1) := by
  have e := RingQuot.mkAlgHom_rel R (HeckeRel.braid (q := q) (qi := qi) i)
  simpa only [gen, map_mul] using e

open QOU.MassTheory.HeckeSectorRep in
theorem gen_comm (q qi : R) (i k : ℕ) (hk : i + 2 ≤ k) :
    gen q qi i * gen q qi k = gen q qi k * gen q qi i := by
  have e := RingQuot.mkAlgHom_rel R (HeckeRel.comm (q := q) (qi := qi) i k hk)
  simpa only [gen, map_mul] using e

/-! ## S ≃ W, unconditionally -/

open QOU.MassTheory.HeckeSectorRep in
/-- **The sector algebra is the tower at `h = q − qi`**, with `σ_i ↦ σ_i`. -/
noncomputable def sectorEquivTower (q qi : R) : Hecke q qi ≃ₐ[R] HeckeTower R (q - qi) :=
  AlgEquiv.ofAlgHom
    (sectorLift q qi (twGen (q - qi)) (fun i => twGen_quad _ i)
      (fun i => (twGen_braid _ i).symm)
      (fun i k hk => (twGen_far _ k i (by omega)).symm))
    (towerLift (q - qi) (gen q qi) (fun m => gen_sq q qi m)
      (fun m => (gen_braid q qi m).symm)
      (fun m k hk => (gen_comm q qi k m (by omega)).symm))
    (tower_hom_ext fun m => by simp)
    (sector_hom_ext fun i => by simp)

open QOU.MassTheory.HeckeSectorRep in
@[simp]
theorem sectorEquivTower_gen (q qi : R) (i : ℕ) :
    sectorEquivTower q qi (gen q qi i) = twGen (q - qi) i := by
  simp [sectorEquivTower]

/-! ## I ≃ W and I ≃ S, at `q·qi = 1` -/

theorem twGen_quad_of (q qi : R) (hqq : q * qi = 1) (i : ℕ) :
    twGen (q - qi) i * twGen (q - qi) i = (q - qi) • twGen (q - qi) i + (q * qi) • 1 := by
  rw [hqq, one_smul]; exact twGen_quad _ i

theorem sigma_quad_of (q qi : R) (hqq : q * qi = 1) (i : ℕ) :
    HeckeInf.σ R q qi i * HeckeInf.σ R q qi i = (q - qi) • HeckeInf.σ R q qi i + 1 := by
  rw [HeckeInf.sigma_quadratic, hqq, one_smul]

/-- **The infinite two-parameter algebra is the tower at `h = q − qi`** when `q·qi = 1`,
with `σ_i ↦ σ_i`. -/
noncomputable def heckeInfEquivTower (q qi : R) (hqq : q * qi = 1) :
    HeckeInf R q qi ≃ₐ[R] HeckeTower R (q - qi) :=
  AlgEquiv.ofAlgHom
    (HeckeInf.lift R q qi (twGen (q - qi)) (twGen_quad_of q qi hqq)
      (fun i => (twGen_braid _ i).symm)
      (fun i j hij => (twGen_far _ j i hij).symm))
    (towerLift (q - qi) (HeckeInf.σ R q qi) (sigma_quad_of q qi hqq)
      (fun m => (HeckeInf.sigma_braid R q qi m).symm)
      (fun m k hk => (HeckeInf.sigma_far R q qi k m hk).symm))
    (tower_hom_ext fun m => by simp)
    (heckeInf_hom_ext fun i => by simp)

@[simp]
theorem heckeInfEquivTower_sigma (q qi : R) (hqq : q * qi = 1) (i : ℕ) :
    heckeInfEquivTower q qi hqq (HeckeInf.σ R q qi i) = twGen (q - qi) i := by
  simp [heckeInfEquivTower]

/-- **The infinite two-parameter algebra is the sector algebra** when `q·qi = 1`. -/
noncomputable def heckeInfEquivSector (q qi : R) (hqq : q * qi = 1) :
    HeckeInf R q qi ≃ₐ[R] QOU.MassTheory.HeckeSectorRep.Hecke q qi :=
  (heckeInfEquivTower q qi hqq).trans (sectorEquivTower q qi).symm

@[simp]
theorem heckeInfEquivSector_sigma (q qi : R) (hqq : q * qi = 1) (i : ℕ) :
    heckeInfEquivSector q qi hqq (HeckeInf.σ R q qi i) =
      QOU.MassTheory.HeckeSectorRep.gen q qi i := by
  rw [heckeInfEquivSector, AlgEquiv.trans_apply, heckeInfEquivTower_sigma,
    AlgEquiv.symm_apply_eq, sectorEquivTower_gen]

/-! ## The finite two-parameter algebra maps into the tower -/

/-- `SchurWeyl.Hecke R q qi n → HeckeTower R (q − qi)` at `q·qi = 1`, `σ_i ↦ σ_i`: the composite
of `heckeToInf` with `heckeInfEquivTower`. -/
noncomputable def toTower (q qi : R) (hqq : q * qi = 1) (n : ℕ) :
    QOU.SchurWeyl.Hecke R q qi n →ₐ[R] HeckeTower R (q - qi) :=
  (heckeInfEquivTower q qi hqq).toAlgHom.comp (heckeToInf R q qi n)

end QOU.Hecke.InfinitePresentationsEquiv
