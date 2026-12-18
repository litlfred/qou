/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import HeckeTemperleyLieb.HeckeColimit
import HeckeTemperleyLieb.HeckeTowerWitness

/-!
# One tower: the colimit of presentation C is the presented ℕ-indexed tower

Bean `qou-img9`, plan step 5 (`docs/plans/2026-12-15-hecke-canonical-presentation-migration.md`
§5). The canonical tower is the directed system `n ↦ QOU.SchurWeyl.Hecke R q qi n`
(presentation C) along `heckeIncl`, with colimit `HeckeLim R q qi`. The presented tower
`HeckeTowerWitness.HeckeTower R h` (generators `σ_0, σ_1, …`, `σ_m² = h σ_m + 1`, braid, far
commutation) is the same algebra at `h = q − qi`:

* `heckeLimEquivTower hqi : HeckeLim R q qi ≃ₐ[R] HeckeTower R (q - qi)` for `q · qi = 1`,
  with `ofLimₐ n (σ_i) ↦ σ_i` (`heckeLimEquivTower_ofLim_σ`) and `gLim m ↦ σ_m`
  (`heckeLimEquivTower_gLim`).

So the tower is pointed at C: everything stated on the presented tower at `h = q − qi` holds on
the colimit of C, and conversely. The presented tower keeps its generic `h` (owner card,
2026-12-15 14:25Z: "Keep the text, tower stays generic").

Ring-first: any commutative ring, `q` a unit with named inverse `qi`, no division. Nothing is
assumed about injectivity of the levels `ofLim n` (bean `qou-ejde`).

## The two maps

* Out of the colimit: each level `C_n → HeckeTower`, `σ_i ↦ σ_i` (`levelToTower`), by the
  universal property of C; the family is compatible with the inclusions, so it descends.
* Into the colimit: `σ_m ↦ gLim m`, by the presented tower's universal property; the three
  relations hold there (`gLim_quadratic`, `gLim_braid`, `gLim_far`).

Each composite fixes the generators, so it is the identity.
-/

namespace QOU.SchurWeyl.HeckeLimEquivTower

open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeDirectedSystem
open QOU.SchurWeyl.HeckeColimit QOU.MathlibExt.HeckeTowerWitness

variable {R : Type*} [CommRing R] {q qi : R}

/-- **Level `n` into the tower**, `σ_i ↦ σ_i`, at `h = q − qi`. -/
noncomputable def levelToTower (hqi : q * qi = 1) (n : ℕ) :
    Hecke R q qi n →ₐ[R] HeckeTower R (q - qi) :=
  Hecke.lift R q qi n (fun i => twGen (q - qi) (i : ℕ))
    (fun i => by rw [twGen_quad, hqi, one_smul])
    (fun i _ => (twGen_braid (q - qi) (i : ℕ)).symm)
    (fun i j hij => twGen_far (q - qi) (i : ℕ) (j : ℕ) (by omega))

@[simp] theorem levelToTower_σ (hqi : q * qi = 1) (n : ℕ) (i : Fin n) :
    levelToTower hqi n (Hecke.σ R q qi n i) = twGen (q - qi) (i : ℕ) :=
  Hecke.lift_σ R q qi n _ _ _ _ i

theorem levelToTower_heckeIncl (hqi : q * qi = 1) (n : ℕ) :
    (levelToTower hqi (n + 1)).comp (heckeIncl R q qi n) = levelToTower hqi n :=
  Hecke.hom_ext R q qi n fun i => by
    simp only [AlgHom.comp_apply, heckeIncl_σ, levelToTower_σ, Fin.coe_castSucc]

theorem levelToTower_inclLE (hqi : q * qi = 1) (i j : ℕ) (hij : i ≤ j)
    (x : Hecke R q qi i) :
    levelToTower hqi j (heckeInclLE R q qi i j hij x) = levelToTower hqi i x := by
  induction j, hij using Nat.le_induction with
  | base => rw [heckeInclLE_self]; rfl
  | succ n hn ih =>
      rw [heckeInclLE_succ R q qi i n hn, AlgHom.comp_apply,
        ← AlgHom.comp_apply (levelToTower hqi (n + 1)), levelToTower_heckeIncl, ih]

/-- The colimit into the tower, as a ring map. -/
noncomputable def limToTowerRing (hqi : q * qi = 1) : HeckeLim R q qi →+* HeckeTower R (q - qi) :=
  DirectLimit.Ring.lift (Hecke R q qi) (heckeF R q qi) (HeckeTower R (q - qi))
    (fun i => (levelToTower hqi i).toRingHom)
    (fun i j hij x => levelToTower_inclLE hqi i j hij x)

theorem limToTowerRing_ofLim (hqi : q * qi = 1) (n : ℕ) (x : Hecke R q qi n) :
    limToTowerRing hqi (ofLimₐ R q qi n x) = levelToTower hqi n x :=
  rfl

/-- **The colimit into the tower**, as an algebra map. -/
noncomputable def limToTower (hqi : q * qi = 1) : HeckeLim R q qi →ₐ[R] HeckeTower R (q - qi) :=
  AlgHom.mk' (limToTowerRing hqi) (fun c x => by
    induction x using DirectLimit.induction (f := heckeF R q qi) with
    | ih i x =>
      show limToTowerRing hqi (c • ofLimₐ R q qi i x) = c • limToTowerRing hqi (ofLimₐ R q qi i x)
      rw [← map_smul, limToTowerRing_ofLim, limToTowerRing_ofLim, map_smul])

theorem limToTower_ofLim (hqi : q * qi = 1) (n : ℕ) (x : Hecke R q qi n) :
    limToTower hqi (ofLimₐ R q qi n x) = levelToTower hqi n x :=
  rfl

/-- **The tower into the colimit**, `σ_m ↦ gLim m`. -/
noncomputable def towerToLim (hqi : q * qi = 1) : HeckeTower R (q - qi) →ₐ[R] HeckeLim R q qi :=
  RingQuot.liftAlgHom R
    ⟨FreeAlgebra.lift R (fun m => gLim R q qi m), by
      intro x y hxy
      induction hxy with
      | quad m =>
          simp only [fgen, map_mul, FreeAlgebra.lift_ι_apply, map_add, map_smul, map_one]
          have h := gLim_quadratic R q qi m
          rwa [hqi, one_smul] at h
      | braid m =>
          simp only [fgen, map_mul, FreeAlgebra.lift_ι_apply]
          exact gLim_braid R q qi m
      | far m k hk =>
          simp only [fgen, map_mul, FreeAlgebra.lift_ι_apply]
          exact gLim_far R q qi m k hk⟩

@[simp] theorem towerToLim_twGen (hqi : q * qi = 1) (m : ℕ) :
    towerToLim hqi (twGen (q - qi) m) = gLim R q qi m := by
  simp [towerToLim, twGen, fgen]

theorem limToTower_gLim (hqi : q * qi = 1) (m : ℕ) :
    limToTower hqi (gLim R q qi m) = twGen (q - qi) m := by
  rw [gLim, limToTower_ofLim, levelToTower_σ]

theorem towerToLim_comp_levelToTower (hqi : q * qi = 1) (n : ℕ) :
    (towerToLim hqi).comp (levelToTower hqi n) = ofLimₐ R q qi n :=
  Hecke.hom_ext R q qi n fun i => by
    rw [AlgHom.comp_apply, levelToTower_σ, towerToLim_twGen, gLim_eq R q qi i n i.isLt]

/-- **One tower.** The colimit of the canonical presentation C is the presented ℕ-indexed
    tower at `h = q − qi`, for `q · qi = 1`. -/
noncomputable def heckeLimEquivTower (hqi : q * qi = 1) :
    HeckeLim R q qi ≃ₐ[R] HeckeTower R (q - qi) :=
  AlgEquiv.ofAlgHom (limToTower hqi) (towerToLim hqi)
    (by
      apply RingQuot.ringQuot_ext'
      apply FreeAlgebra.hom_ext
      funext m
      show limToTower hqi (towerToLim hqi (twGen (q - qi) m)) = twGen (q - qi) m
      rw [towerToLim_twGen, limToTower_gLim])
    (by
      apply AlgHom.ext
      intro x
      induction x using DirectLimit.induction (f := heckeF R q qi) with
      | ih i x =>
        show towerToLim hqi (limToTower hqi (ofLimₐ R q qi i x)) = ofLimₐ R q qi i x
        rw [limToTower_ofLim, ← AlgHom.comp_apply, towerToLim_comp_levelToTower])

theorem heckeLimEquivTower_ofLim_σ (hqi : q * qi = 1) (n : ℕ) (i : Fin n) :
    heckeLimEquivTower hqi (ofLimₐ R q qi n (Hecke.σ R q qi n i)) = twGen (q - qi) (i : ℕ) := by
  rw [heckeLimEquivTower, AlgEquiv.ofAlgHom_apply, limToTower_ofLim, levelToTower_σ]

theorem heckeLimEquivTower_gLim (hqi : q * qi = 1) (m : ℕ) :
    heckeLimEquivTower hqi (gLim R q qi m) = twGen (q - qi) m := by
  rw [heckeLimEquivTower, AlgEquiv.ofAlgHom_apply, limToTower_gLim]

theorem heckeLimEquivTower_symm_twGen (hqi : q * qi = 1) (m : ℕ) :
    (heckeLimEquivTower hqi).symm (twGen (q - qi) m) = gLim R q qi m := by
  rw [heckeLimEquivTower, AlgEquiv.ofAlgHom_symm_apply, towerToLim_twGen]

end QOU.SchurWeyl.HeckeLimEquivTower
