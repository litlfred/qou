import QOU.Transcendental.MassTheory.KZMonodromyTowerLevel
import BraidKnotOctonion.JimboImageTower

/-!
# An instance of `KZMonodromyTowerLevel` at every generic coupling `κ`

Physics-gap front C (red-team `docs/audits/2026-12-04-gg-derivation-chain-red-team.md`, §3
gap 3: "geometry → Hecke has no instance"). This file builds one.

## The tower

Fix `κ ∈ ℂ` with `q = e^{2πiκ}` not a root of unity, and write `ρ_n = jimbo q n` for Jimbo's
action of `H_{n+1}(q)` on `(ℂ²)^{⊗(n+1)}`.

* Level `n` is the image `G n = ρ_n(H_{n+1}(q))`, a subalgebra of `End((ℂ²)^{⊗(n+1)})`.
* The step `G n → G (n+1)` is `X ↦ X ⊗ 1` (`extLast`), which maps `G n` into `G (n+1)` because
  `ρ_{n+1}(ι x) = ρ_n(x) ⊗ 1` (`jimbo_heckeIncl`).
* `A = lim G n` (`AlgebraTowerColimit.Lim`), filtered by the images `H n` of the levels.
* The Markov trace is the normalised quantum trace `X ↦ Tr(K^{⊗(n+1)} X)/(1 + q²)^{n+1}`,
  `K = diag(1, q²)`. By `jimboMarkov` it is the **convention-D** trace, `z = q³/(q² + 1)`.

## The representations

`kz_conj_jimbo_complex` gives, at each level `m`, one invertible `W_m` with
`W_m · kzHeckeC(h) = ρ_m(h) · W_m` for every `h`. The level map `φ m` reads an element of
`H m` back in `G m` and conjugates by `W_m`, so it sends the generator `g j` to the rescaled
KZ local monodromy along the half-turn `γ_j`.

Reading back needs the level map `G m → A` to be injective. It is, because the trace form is
non-degenerate on `G m`: an element of `G m` that the trace cannot see is `ρ_m(y)` with
`y` in the radical of the convention-D trace, and that radical is the kernel of `ρ_m`
(`jimbo_eq_zero_iff_wtrace_generic`, over any field of characteristic zero, no positivity).

## What is proved (sorry-free, no new axiom)

* `tower` — the `MarkovTrace ℂ A` described above, `z = q³/(q² + 1)`.
* `kzInstance` — **`KZMonodromyTowerLevel` holds** for `tower` at `q = e^{2πiκ}`, with `U m j` the
  KZ transport along `γ_j`.
* `heckeMonodromy_kz` — so `HeckeMonodromy` holds for this tower *because* its generators are
  KZ monodromies, not by stipulation.
* `ofₐ_injective` — the trace form separates each level.

## What this does NOT do

* **The shadow is trivial here.** At one fixed `κ` the scalars are `ℂ`, and a ring map that
  sends `q · 1` to `1` with `q ≠ 1` must land in the zero ring. So `ε` is the map to `PUnit`.
  A genuine `q ↦ 1` shadow needs the coupling as a variable (a `κ`-family over a ring of
  functions), which is the next step of front C.
* It does not identify the aether connection with the KZ connection: that stays a named
  choice (`qou-d0qq`). It shows that the KZ connection **does** realise the Step-2 class with the
  production (convention-D) trace, so the class is consistent and not empty.
* `κ` is a free input; nothing here fixes `κ` or `q₀`.

Archimedean step: T2 `kzInstance` (KZ transport and the Kohno comparison
`kz_conj_jimbo_complex`, both analytic). The tower, its trace and `ofₐ_injective` are algebraic
and live in `BraidKnotOctonion/JimboImageTower.lean`, over any field of characteristic zero.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987); held copy `library/kohno1987-aif`.
-- Ref: [jimbo1986] Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-- Ref: [jones1987] Jones, Ann. of Math. 126 (1987) 335–388, https://doi.org/10.2307/1971403
-/

namespace QOU.Mass.KZGeom.Instance

open QOU.Mass.KZGeom QOU.Mass.KohnoAssembly QOU.Mass.KZHolonomy QOU.MathlibExt.Braid
open QOU.MathlibExt.OcneanuTrace QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.JimboActionKernel AlgebraTowerColimit QOU.SchurWeyl.JimboImageTower
open Complex

/-! ## The KZ level maps and the instance -/

/-- Conjugation by a unit, as a ring map. -/
noncomputable def conjHom {ι : Type*} [Fintype ι] [DecidableEq ι] (W : (Matrix ι ι ℂ)ˣ) :
    Matrix ι ι ℂ →+* Matrix ι ι ℂ where
  toFun X := (W⁻¹).val * X * W.val
  map_one' := by simp
  map_mul' X Y := by simp only [mul_assoc, Units.mul_inv_cancel_left]
  map_zero' := by simp
  map_add' X Y := by simp only [mul_add, add_mul]

theorem conjHom_apply {ι : Type*} [Fintype ι] [DecidableEq ι] (W : (Matrix ι ι ℂ)ˣ)
    (X : Matrix ι ι ℂ) : conjHom W X = (W⁻¹).val * X * W.val := rfl

theorem conjHom_inv_conjHom {ι : Type*} [Fintype ι] [DecidableEq ι] (W : (Matrix ι ι ℂ)ˣ)
    (X : Matrix ι ι ℂ) : conjHom W⁻¹ (conjHom W X) = X := by
  simp only [conjHom_apply, inv_inv, mul_assoc, Units.mul_inv_cancel_left, Units.mul_inv,
    mul_one]

theorem conjHom_injective {ι : Type*} [Fintype ι] [DecidableEq ι] (W : (Matrix ι ι ℂ)ˣ) :
    Function.Injective (conjHom W) :=
  Function.LeftInverse.injective (conjHom_inv_conjHom W)

theorem conjHom_algebraMap {ι : Type*} [Fintype ι] [DecidableEq ι] (W : (Matrix ι ι ℂ)ˣ)
    (r : ℂ) : conjHom W (algebraMap ℂ (Matrix ι ι ℂ) r) = algebraMap ℂ (Matrix ι ι ℂ) r := by
  rw [conjHom_apply, Algebra.algebraMap_eq_smul_one, mul_smul_comm, smul_mul_assoc, mul_one,
    Units.inv_mul]

section KZ

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

open QOU.SchurWeyl.TraceQuotGeneric (hq21_of_notRootOfUnity)

variable (κ c : ℂ) (hκ : GenericParameter.NotRootOfUnity (qC κ))

/-- `q = e^{2πiκ}` as a unit. -/
noncomputable def qU : ℂˣ := Units.mk0 (qC κ) (qC_ne_zero κ)

/-- The Kohno intertwiner at level `m`: `W · kzHeckeC(h) = ρ_m(h) · W`. -/
noncomputable def W (m : ℕ) : (Mat m)ˣ :=
  Classical.choose (kz_conj_jimbo_complex (m := m) c κ hκ)

theorem kzHeckeC_eq (m : ℕ) (h : Hecke ℂ (qC κ) (qC κ)⁻¹ m) :
    kzHeckeC m c κ h = conjHom (W κ c hκ m) (jimbo (qC κ) (qC_ne_zero κ) m h) := by
  have hW := Classical.choose_spec (kz_conj_jimbo_complex (m := m) c κ hκ) h
  have hj : jimboRep (qC κ) (qC_ne_zero κ) m h = jimbo (qC κ) (qC_ne_zero κ) m h := by
    rw [jimboRep_eq_jimbo]
  rw [hj] at hW
  have hW' : (W κ c hκ m).val * kzHeckeC m c κ h =
      jimbo (qC κ) (qC_ne_zero κ) m h * (W κ c hκ m).val := hW
  rw [conjHom_apply, mul_assoc, ← hW', ← mul_assoc, Units.inv_mul, one_mul]

/-- The tower at `q = e^{2πiκ}`. -/
noncomputable abbrev towerκ : MarkovTrace ℂ (A (qC κ) (qC_ne_zero κ)) :=
  tower (qC κ) (qC_ne_zero κ) (hq21_of_notRootOfUnity hκ)

/-- **The level map**: read an element of `H m` back in level `m`, then conjugate into the KZ
picture. -/
noncomputable def φ (m : ℕ) : (towerκ κ hκ).H m →+* Mat m :=
  (conjHom (W κ c hκ m)).comp ((ι (qC κ) (qC_ne_zero κ) m).toRingHom.comp
    (levelEquiv (qC κ) (qC_ne_zero κ) hκ m).symm.toAlgHom.toRingHom)

theorem φ_ψ (m : ℕ) (y : Hecke ℂ (qC κ) (qC κ)⁻¹ m) (h) :
    φ κ c hκ m ⟨ψ (qC κ) (qC_ne_zero κ) m y, h⟩ = kzHeckeC m c κ y := by
  rw [kzHeckeC_eq κ c hκ]
  change conjHom _ (ι _ _ m ((levelEquiv _ _ hκ m).symm ⟨_, h⟩)) = _
  rw [levelEquiv_symm_ψ]
  rfl

theorem φ_injective (m : ℕ) : Function.Injective (φ κ c hκ m) :=
  (conjHom_injective _).comp (Subtype.val_injective.comp (levelEquiv _ _ hκ m).symm.injective)

/-- The trivial shadow: at one fixed `κ` the only ring map sending `q · 1 ↦ 1` lands in `0`. -/
def εA {X : Type*} [Ring X] : X →+* PUnit where
  toFun _ := PUnit.unit
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl

/-- **The instance.** The Jimbo image tower at `q = e^{2πiκ}`, with its convention-D quantum
trace, is a KZ monodromy tower: level `m` acts through the KZ connection on `m + 1` points,
and `g j` acts as the rescaled local monodromy along the half-turn `γ_j`. -/
theorem kzInstance :
    KZMonodromyTowerLevel (towerκ κ hκ) (qU κ) εA (RingHom.id ℂ) κ c (φ κ c hκ)
      (fun m j => genFund (permRep (R := ℂ) (k := m + 1)) κ c j) where
  transport m j := genFund_spec (permRep (R := ℂ) (k := m + 1)) κ c j
  gen m j := by
    have hg : (genAt (towerκ κ hκ) j : (towerκ κ hκ).H m) =
        ⟨ψ (qC κ) (qC_ne_zero κ) m (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j),
          (mem_H_iff _ _ m _).2 ⟨_, rfl⟩⟩ :=
      Subtype.ext (ψ_σ (qC κ) (qC_ne_zero κ) j m j.2).symm
    rw [hg, φ_ψ, kzHeckeC_σ, localMonodromy_eq κ c j
      (genFund_spec (permRep (R := ℂ) (k := m + 1)) κ c j)]
  scalar m r := by
    change conjHom _ (ι _ _ m ((levelEquiv _ _ hκ m).symm (algebraMap ℂ _ r))) = _
    rw [AlgEquiv.commutes, AlgHom.commutes, conjHom_algebraMap]
    rfl
  χ_q := rfl
  separating n a b ha hb hab := by
    obtain ⟨N, hN⟩ := hab
    have h := hN (max N n) (le_max_right _ _) (le_max_left _ _)
    exact congrArg Subtype.val (φ_injective κ c hκ _ h)
  shadow_at_one := rfl

/-- **So `HeckeMonodromy` holds on this tower because its generators are KZ monodromies.** -/
theorem heckeMonodromy_kz :
    HeckeMonodromy (towerκ κ hκ) (qU κ) (εA (X := A (qC κ) (qC_ne_zero κ))) :=
  KZMonodromyTowerLevel.heckeMonodromy (h := kzInstance κ 0 hκ)

/-- The tower's Markov parameter is the production convention D. -/
theorem towerκ_z : (towerκ κ hκ).z = qC κ ^ 3 / (qC κ ^ 2 + 1) := rfl

end KZ

end QOU.Mass.KZGeom.Instance
