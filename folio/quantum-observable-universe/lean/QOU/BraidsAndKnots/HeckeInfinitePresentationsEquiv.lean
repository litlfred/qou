import HeckeTemperleyLieb.HeckeLimEquivTower
import HeckeTemperleyLieb.HeckeTowerWitness
import QOU.MassTheory.HeckeSectorRep

/-!
# The infinite-strand σ-form Hecke presentations are one algebra

The infinite-strand Hecke algebra `H_∞` is the colimit `HeckeLim R q qi` of the canonical
presentation C (`QOU.SchurWeyl.Hecke R q qi n` along the inclusions), and the corpus also
presents it by generators and relations, as a `RingQuot` of `FreeAlgebra R ℕ`:

| model | file | quadratic relation |
|---|---|---|
| `HeckeTower R h` (W) | `HeckeTemperleyLieb/HeckeTowerWitness.lean` | `σ² = h·σ + 1` |
| `HeckeSectorRep.Hecke q qi` (S) | `QOU/MassTheory/HeckeSectorRep.lean` | `σ² = (q − qi)·σ + 1` |

* `HeckeLimEquivTower.heckeLimEquivTower : HeckeLim R q qi ≃ₐ[R] HeckeTower R (q − qi)` when
  `q·qi = 1` (C's colimit is W).
* `sectorEquivTower : HeckeSectorRep.Hecke q qi ≃ₐ[R] HeckeTower R (q − qi)`, with no hypothesis.
* `toTower`: the finite two-parameter algebra into W, `σ_i ↦ σ_i`, at `q·qi = 1`.

A third copy, the two-parameter `HeckeInf R q qi` (I) with its equivalences to W and S, is in the
Recycle Bin (owner card 2026-12-15 14:48Z, bean `qou-img9` plan step 5).

Everything is over an arbitrary `CommRing R`; the only hypothesis is the named `q·qi = 1`.
No axiom, no `sorry`.
-/

namespace QOU.Hecke.InfinitePresentationsEquiv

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

/-! ## The finite two-parameter algebra maps into the tower -/

/-- `SchurWeyl.Hecke R q qi n → HeckeTower R (q − qi)` at `q·qi = 1`, `σ_i ↦ σ_i`: level `n` of the
colimit equivalence `HeckeLimEquivTower.heckeLimEquivTower`. -/
noncomputable def toTower (q qi : R) (hqq : q * qi = 1) (n : ℕ) :
    QOU.SchurWeyl.Hecke R q qi n →ₐ[R] HeckeTower R (q - qi) :=
  QOU.SchurWeyl.HeckeLimEquivTower.levelToTower hqq n

theorem toTower_σ (q qi : R) (hqq : q * qi = 1) (n : ℕ) (i : Fin n) :
    toTower q qi hqq n (QOU.SchurWeyl.Hecke.σ R q qi n i) = twGen (q - qi) (i : ℕ) :=
  QOU.SchurWeyl.HeckeLimEquivTower.levelToTower_σ hqq n i

end QOU.Hecke.InfinitePresentationsEquiv
