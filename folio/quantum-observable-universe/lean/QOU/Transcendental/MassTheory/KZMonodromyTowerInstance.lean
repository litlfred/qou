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

`kz_conj_jimbo_complex` gives, at each level `m`, an invertible `W_m` with
`W_m · kzHeckeC(h) = ρ_m(h) · W_m` for every `h` (`IsKohno`, `exists_isKohno`; the level maps take
the family `W` as an input, so no choice enters a definition). The level map `φ m` reads an element of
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
open QOU.MathlibExt.SeparatedLevel
open Complex

/-! ## The KZ level maps and the instance -/

section KZ

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

open QOU.SchurWeyl.TraceQuotGeneric (hq21_of_notRootOfUnity)

variable (κ c : ℂ) (hκ : GenericParameter.NotRootOfUnity (qC κ))

/-- `q = e^{2πiκ}` as a unit. -/
noncomputable def qU : ℂˣ := Units.mk0 (qC κ) (qC_ne_zero κ)

/-- A family of Kohno intertwiners: `W_m · kzHeckeC(h) = ρ_m(h) · W_m` at every level. -/
def IsKohno (W : ∀ m : ℕ, (Mat m)ˣ) : Prop :=
  ∀ m (h : Hecke ℂ (qC κ) (qC κ)⁻¹ m),
    (W m : Mat m) * kzHeckeC m c κ h = jimboRep (qC κ) (qC_ne_zero κ) m h * (W m : Mat m)

include hκ in
/-- Kohno intertwiners exist at generic `κ` (`kz_conj_jimbo_complex`). -/
theorem exists_isKohno : ∃ W : ∀ m : ℕ, (Mat m)ˣ, IsKohno κ c W := by
  choose W hW using fun m => kz_conj_jimbo_complex (m := m) c κ hκ
  exact ⟨W, hW⟩

variable {κ c} in
theorem kzHeckeC_eq {W : ∀ m : ℕ, (Mat m)ˣ} (hW : IsKohno κ c W) (m : ℕ)
    (h : Hecke ℂ (qC κ) (qC κ)⁻¹ m) :
    kzHeckeC m c κ h = conjHom (W m) (jimbo (qC κ) (qC_ne_zero κ) m h) := by
  have hW' : (W m).val * kzHeckeC m c κ h = jimbo (qC κ) (qC_ne_zero κ) m h * (W m).val := by
    rw [hW m h, jimboRep_eq_jimbo]
  rw [conjHom_apply, mul_assoc, ← hW', ← mul_assoc, Units.inv_mul, one_mul]

/-- The tower at `q = e^{2πiκ}`. -/
noncomputable abbrev towerκ : MarkovTrace ℂ (A (qC κ) (qC_ne_zero κ)) :=
  tower (qC κ) (qC_ne_zero κ) (hq21_of_notRootOfUnity hκ)

/-- **The level map**: read an element of `H m` back in level `m`, then conjugate into the KZ
picture. -/
noncomputable def φ (W : ∀ m : ℕ, (Mat m)ˣ) (m : ℕ) : (towerκ κ hκ).H m →+* Mat m :=
  (conjHom (W m)).comp ((ι (qC κ) (qC_ne_zero κ) m).toRingHom.comp
    (levelEquiv (qC κ) (qC_ne_zero κ) hκ m).symm.toAlgHom.toRingHom)

variable {κ c} in
theorem φ_ψ {W : ∀ m : ℕ, (Mat m)ˣ} (hW : IsKohno κ c W) (m : ℕ)
    (y : Hecke ℂ (qC κ) (qC κ)⁻¹ m) (h) :
    φ κ hκ W m ⟨ψ (qC κ) (qC_ne_zero κ) m y, h⟩ = kzHeckeC m c κ y := by
  rw [kzHeckeC_eq hW]
  change conjHom _ (ι _ _ m ((levelEquiv _ _ hκ m).symm ⟨_, h⟩)) = _
  rw [levelEquiv_symm_ψ]
  rfl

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
theorem kzInstance {W : ∀ m : ℕ, (Mat m)ˣ} (hW : IsKohno κ c W) :
    KZMonodromyTowerLevel (towerκ κ hκ) (qU κ) εA (RingHom.id ℂ) κ c (φ κ hκ W)
      (fun m j => genFund (permRep (R := ℂ) (k := m + 1)) κ c j) where
  transport m j := genFund_spec (permRep (R := ℂ) (k := m + 1)) κ c j
  gen m j := by
    have hg : (genAt (towerκ κ hκ) j : (towerκ κ hκ).H m) =
        ⟨ψ (qC κ) (qC_ne_zero κ) m (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j),
          (mem_H_iff _ _ m _).2 ⟨_, rfl⟩⟩ :=
      Subtype.ext (ψ_σ (qC κ) (qC_ne_zero κ) j m j.2).symm
    rw [hg, φ_ψ hκ hW, kzHeckeC_σ, localMonodromy_eq κ c j
      (genFund_spec (permRep (R := ℂ) (k := m + 1)) κ c j)]
  scalar m r := by
    change conjHom _ (ι _ _ m ((levelEquiv _ _ hκ m).symm (algebraMap ℂ _ r))) = _
    rw [AlgEquiv.commutes, AlgHom.commutes, conjHom_algebraMap]
    rfl
  χ_q := rfl
  separating n a b ha hb hab := by
    obtain ⟨N, hN⟩ := hab
    have h := hN (max N n) (le_max_right _ _) (le_max_left _ _)
    have hinj : Function.Injective (φ κ hκ W (max N n)) := (conjHom_injective _).comp
      (Subtype.val_injective.comp (levelEquiv _ _ hκ (max N n)).symm.injective)
    exact congrArg Subtype.val (hinj h)
  shadow_at_one := rfl

/-- **So `HeckeMonodromy` holds on this tower because its generators are KZ monodromies.** -/
theorem heckeMonodromy_kz :
    HeckeMonodromy (towerκ κ hκ) (qU κ) (εA (X := A (qC κ) (qC_ne_zero κ))) := by
  obtain ⟨W, hW⟩ := exists_isKohno κ 0 hκ
  exact KZMonodromyTowerLevel.heckeMonodromy (h := kzInstance κ 0 hκ hW)

/-- The tower's Markov parameter is the production convention D. -/
theorem towerκ_z : (towerκ κ hκ).z = qC κ ^ 3 / (qC κ ^ 2 + 1) := rfl

end KZ

end QOU.Mass.KZGeom.Instance
