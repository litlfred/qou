import QOU.Transcendental.MassTheory.KZMonodromyTower
import HeckeTemperleyLieb.SeparatedLevelRelations

/-!
# `KZMonodromyTowerLevel` — the KZ Step-2 class with level-wise representations

Physics-gap front C (red-team `docs/audits/2026-12-04-gg-derivation-chain-red-team.md`, §3 gap 3):
give `KZMonodromyTower` an instance at generic `κ`. This file records why the class as stated in
`KZMonodromyTower` cannot have one, states the repaired class, and proves that the repair keeps
everything the old class gave.

## Why `KZMonodromyTower` has no instance at level `m ≥ 2`

`KZMonodromyTower` asks for ring maps `φ m : A →+* End(V^{⊗(m+1)})`, `V = ℂ²`, defined on the
**whole** tower `A`, with `φ m (g j)` the KZ local monodromy for `j < m`. The class then proves the
Hecke relations for **every** generator `g j` of `A` (`KZMonodromyTower.heckeMonodromy`). So each
`φ m` is a finite-dimensional representation of the infinite Hecke algebra `H_∞(e^{2πiκ})`, on which
the generators `g m, g (m+1), …` must act too.

At generic `q` a finite-dimensional representation of `H_∞(q)` is a sum of the two characters
`g ↦ q` and `g ↦ −q⁻¹`. Restrict it to `H_n`, `n` large: every irreducible summand is a Specht module
`S^λ` with `dim S^λ ≤ dim V^{⊗(m+1)}`, and for `n > 2^{m+1} + 1` only the one-row and one-column
shapes have dimension that small (the hook `(n−1,1)` already has dimension `n − 1`). So all `φ m (g j)`
commute. But for `m ≥ 2` the KZ monodromies `φ m (g 0)` and `φ m (g 1)` do not commute at generic `κ`:
by `kz_conj_jimbo` they are conjugate to Jimbo's `Ř ⊗ 1` and `1 ⊗ Ř`, which generate the
five-dimensional image of `TL₃`. So the class is empty for any data with `m ≥ 2`. (This is a
mathematical remark, not a Lean theorem here; the representation-theory input, Specht dimensions
over `H_n(q)`, is not in the corpus at general `n`.)

The fix is the one the tower already offers: level `m` sees only the generators it has. A
representation of `H m = ⟨g 0, …, g (m−1)⟩` is all the KZ connection on `m + 1` points can give.

## The class

`KZMonodromyTowerLevel` is `KZMonodromyTower` with `φ m : T.H m →+* End(V^{⊗(m+1)})` and the
separation axiom read inside each `T.H n`. Every other field is unchanged.

## What is derived (sorry-free, no new axiom)

* `gen_eq_kzHeckeC` — `φ m (g j)` is the image of the Hecke generator under `kzHeckeC`.
* `heckeMonodromy` — **the level-wise class still implies `HeckeMonodromy T q ε`.**
* `ofGlobal` — every instance of the old class gives one of the new class (restrict `φ m` to
  `T.H m`). So nothing the old class proved is lost.

## What this does NOT do

* **No instance yet.** The level-wise class still needs a tower whose levels embed in the KZ
  monodromy algebras. With `V = ℂ²` the Hecke colimit does **not** embed: the three-strand
  `q`-antisymmetriser acts on `Λ_q³(ℂ²) = 0`, so it is killed at every level while it is non-zero in
  `H_3(q)`. The two routes to an instance are:
  1. `V = ℂ²`, tower = Temperley–Lieb colimit = `H_∞ / rad(tr_Jones)` (Wenzl trace at `r = 2`),
     separation = faithfulness of `TL_n` on `(ℂ²)^{⊗n}` at generic `q` (Jimbo). Shares the quotient
     by the trace radical with front B.
  2. `V = ℂ^N` with `N ≥ n` at level `n` (𝔤𝔩_N KZ), tower = Hecke colimit with
     `ocneanuMarkovTraceColimit` at any `z`, separation = `q`-Schur–Weyl injectivity
     (`T_w (e₁ ⊗ ⋯ ⊗ e_n)` is unitriangular in Bruhat order). As a corollary it would prove
     `ofLim` injective (bean `qou-ejde`).
* It does not make the aether connection the KZ connection: that stays a named choice
  (`qou-d0qq`), and `κ` stays a free input.

Base ring: generic `CommRing R`, `Ring A`, `Ring B`; the analysis is confined to `End(V^{⊗(m+1)})`
over `ℂ`, as in `KZMonodromyTower`.

Archimedean step: T2 `KZMonodromyTowerLevel.gen_eq_kzHeckeC` (KZ transport along the half-turn,
via `localMonodromy_eq`); every other declaration is the Hecke presentation pulled back.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987), Thm 1.2.8; held copy `library/kohno1987-aif`.
-- Ref: [jimbo1986] Jimbo, A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter equation,
--      Lett. Math. Phys. 11 (1986) 247–252 (q-Schur–Weyl duality).
-/

namespace QOU.Mass.KZGeom

open QOU.Mass.KohnoAssembly QOU.Mass.KZHolonomy QOU.MathlibExt.Braid
open QOU.MathlibExt.OcneanuTrace QOU.SchurWeyl QOU.MathlibExt.SeparatedLevel
open Complex

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- **Step 2 with the connection in the fields, level by level.** As `KZMonodromyTower`, but the
representation at level `m` is defined on `T.H m` only. See the module docstring. -/
class KZMonodromyTowerLevel (T : MarkovTrace R A) (q : Rˣ) {B : Type*} [Ring B] (ε : A →+* B)
    (χ : R →+* ℂ) (κ c : ℂ) (φ : ∀ m : ℕ, T.H m →+* Mat m) (U : ∀ m : ℕ, Fin m → ℝ → Mat m) :
    Prop where
  /-- `U m j` is the parallel transport of the flat KZ connection along the half-turn `γ_j`. -/
  transport : ∀ m (j : Fin m),
    IsTransport (kzForm (permRep (R := ℂ) (k := m + 1)) κ c) (genPath j) (genPath' j) (U m j)
  /-- The tower generator acts at level `m` as the rescaled local monodromy. -/
  gen : ∀ m (j : Fin m),
    φ m (genAt T j) = Complex.exp (2 * κ * (Real.pi * I) * c) • localMonodromy (U m j) j
  /-- `φ m` is `R`-linear through `χ`. -/
  scalar : ∀ m (r : R), φ m (algebraMap R (T.H m) r) = algebraMap ℂ (Mat m) (χ r)
  /-- The deformation parameter is `e^{2πiκ}`. -/
  χ_q : χ (q : R) = qC κ
  /-- Inside each level, the higher levels separate points. -/
  separating : ∀ n (a b : A) (ha : a ∈ T.H n) (hb : b ∈ T.H n),
    (∃ N, ∀ m (hnm : n ≤ m), N ≤ m → φ m ⟨a, T.H_mono hnm ha⟩ = φ m ⟨b, T.H_mono hnm hb⟩) →
      a = b
  /-- The shadow lies over `q ↦ 1` (not geometric; as in `HeckeMonodromy`). -/
  shadow_at_one : ε (algebraMap R A q) = 1

namespace KZMonodromyTowerLevel

variable {T : MarkovTrace R A} {q : Rˣ} {B : Type*} [Ring B] {ε : A →+* B} {χ : R →+* ℂ}
variable {κ c : ℂ} {φ : ∀ m : ℕ, T.H m →+* Mat m} {U : ∀ m : ℕ, Fin m → ℝ → Mat m}

/-- **The generator is the KZ Hecke image.** -/
theorem gen_eq_kzHeckeC [h : KZMonodromyTowerLevel T q ε χ κ c φ U] (m : ℕ) (j : Fin m) :
    φ m (genAt T j) = kzHeckeC m c κ (KZMonodromyTower.hσ κ m j) := by
  rw [h.gen m j, localMonodromy_eq κ c j (h.transport m j), kzHeckeC_σ]

/-- **The level-wise class implies `HeckeMonodromy`.** Every relation is pulled back from the KZ
Hecke representation `kzHeckeC` through the separating family, inside the level where it lives
(`SeparatedLevel.heckeMonodromy_of_separates`, algebraic). -/
theorem heckeMonodromy [h : KZMonodromyTowerLevel T q ε χ κ c φ U] : HeckeMonodromy T q ε := by
  have hsmul : ∀ m (r : R) (a : T.H m), φ m (r • a) = χ r • φ m a := fun m r a => by
    rw [Algebra.smul_def, map_mul, h.scalar, Algebra.algebraMap_eq_smul_one, smul_mul_assoc,
      one_mul]
  have hqi : χ ((q⁻¹ : Rˣ) : R) = (qC κ)⁻¹ := by
    have h1 : χ (q : R) * χ ((q⁻¹ : Rˣ) : R) = 1 := by
      rw [← map_mul, Units.mul_inv, map_one]
    rw [h.χ_q] at h1
    exact eq_inv_of_mul_eq_one_right h1
  refine heckeMonodromy_of_separates h.separating q ε h.shadow_at_one (fun m j => ?_)
    (fun m i hi => ?_) (fun m i j hij hj => ?_)
  · have hq := congrArg (kzHeckeC m c κ)
      (Hecke.σ_quadratic_qou (K := ℂ) (q := qC κ) (qi := (qC κ)⁻¹) (n := m)
        (mul_inv_cancel₀ (qC_ne_zero κ)) j)
    rw [map_mul, map_add, map_smul, map_one] at hq
    rw [map_mul, map_add, map_one, hsmul, map_sub, h.χ_q, hqi, gen_eq_kzHeckeC (h := h)]
    exact hq
  · have hbr := congrArg (kzHeckeC m c κ)
      (Hecke.σ_braid ℂ (qC κ) (qC κ)⁻¹ m ⟨i, by omega⟩ hi)
    simp only [map_mul] at hbr
    rw [map_mul, map_mul, map_mul, map_mul, gen_eq_kzHeckeC (h := h), gen_eq_kzHeckeC (h := h)]
    exact hbr
  · have hc := congrArg (kzHeckeC m c κ)
      (Hecke.σ_commute ℂ (qC κ) (qC κ)⁻¹ m ⟨j, hj⟩ ⟨i, by omega⟩ hij)
    simp only [map_mul] at hc
    rw [map_mul, map_mul, gen_eq_kzHeckeC (h := h), gen_eq_kzHeckeC (h := h)]
    exact hc.symm

/-- **The old class gives the new one.** Restrict each `φ m : A →+* Mat m` to `T.H m`. -/
theorem ofGlobal {φ' : ∀ m : ℕ, A →+* Mat m}
    [h : KZMonodromyTower T q ε χ κ c φ' U] :
    KZMonodromyTowerLevel T q ε χ κ c (fun m => (φ' m).comp (T.H m).val.toRingHom) U where
  transport := h.transport
  gen m j := h.gen m j
  scalar m r := h.scalar m r
  χ_q := h.χ_q
  separating n a b ha hb hab := by
    obtain ⟨N, hN⟩ := hab
    exact h.separating a b ⟨max N n, fun m hm =>
      hN m (le_of_max_le_right hm) (le_of_max_le_left hm)⟩
  shadow_at_one := h.shadow_at_one

end KZMonodromyTowerLevel

end QOU.Mass.KZGeom
