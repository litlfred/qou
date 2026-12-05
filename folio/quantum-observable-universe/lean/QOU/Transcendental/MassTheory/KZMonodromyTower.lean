import QOU.Transcendental.MassTheory.KohnoAssembly
import HeckeTemperleyLieb.HeckeMonodromy

/-!
# `KZMonodromyTower` — a Step-2 class that carries the connection

Bean `qou-z5xp` (with `qou-d0qq`, `qou-9634`). The red-team of 2026-12-04 (report A, row 2e) found
that `QOU.Mass.HeckeMonodromy` is the Hecke presentation plus `ε(q) = 1`: no field mentions a
connection, a path or a monodromy, and the Hecke tower itself inhabits it. This file states a class
whose fields *are* geometric, and proves that it implies `HeckeMonodromy`.

## The class

Fix a Markov-trace tower `T` over a commutative ring `R`, a unit `q : Rˣ`, a shadow map
`ε : A →+* B`, a specialisation `χ : R →+* ℂ`, and complex KZ data `κ, c`. For every level `m`
take a ring map `φ m : A →+* End(V^{⊗(m+1)})`, `V = ℂ²`, and functions `U m j : ℝ → End(V^{⊗(m+1)})`.
`KZMonodromyTower` asks:

* `transport` — `U m j` **is the parallel transport** of the 𝔰𝔩₂ KZ connection form
  `ω = κ Σ (dz_a − dz_b)/(z_a − z_b)·(P_ab − c)` (`KZHolonomy.kzForm permRep κ c`, flat on
  configuration space by `kzForm_isFlatOn`) along the half-turn `γ_j` exchanging points `j, j+1`;
* `gen` — the tower generator `T.g j` acts on level `m` as the **local monodromy**
  `P_{j,j+1} · U m j 1`, rescaled by `e^{2πiκc}`;
* `scalar` — `φ m` is `R`-linear through `χ`, and `χ q = e^{2πiκ}`;
* `separating` — two elements of `A` with equal images at every large level are equal;
* `shadow_at_one` — `ε` lies over `q ↦ 1` (carried over unchanged from `HeckeMonodromy`; it is not
  geometric).

A gauge transformation of the connection conjugates every `U m j` by one invertible matrix; that is
absorbed into `φ m`, so no separate gauge field is needed.

## What is derived (sorry-free, no new axiom)

* `localMonodromy_eq` — any such transport gives `kzBraidRep(σ_j)` (uniqueness of transport).
* `gen_eq_kzHeckeC` — so `φ m (T.g j)` is the image of the Hecke generator under the algebra map
  `kzHeckeC m c κ : H_{m+1}(e^{2πiκ}) → End(V^{⊗(m+1)})` of `KohnoAssembly`.
* `heckeMonodromy` — **the class implies `HeckeMonodromy T q ε`.** The quadratic, braid and
  far-commutation relations of every generator are pulled back from `kzHeckeC` through the
  separating family.

## What this does NOT do

* **It cannot have an instance at level `m ≥ 2`**: `φ m` is defined on all of `A`, so it is a
  finite-dimensional representation of `H_∞(q)`, which at generic `q` is a sum of characters and
  makes the KZ monodromies commute. `KZMonodromyTowerLevel` is the level-wise repair
  (`KZMonodromyTowerLevel.ofGlobal` maps this class into it).
* It gives **no instance**. An instance needs a tower `A` that embeds in the KZ monodromy algebras
  of all levels, and it needs the substrate ("aether") connection to *be* this KZ connection. The
  second is the open content of beans `qou-d0qq` (P1–P3 for the aether connection, triple-collision
  residues for `n ≥ 4`) and of `KZPullbackGeneratorsKZ` at `n = 3`.
* It says nothing about the colour cubic. The KZ connection here lives on `Conf_{m+1}(ℂ)`; the
  pull-back along the colour-cubic root map is not formalised.
* `κ` is a free complex input; nothing here derives `κ` or `q₀`.

Base ring: generic `CommRing R`, `Ring A`, `Ring B`; the analysis is confined to `End(V^{⊗(m+1)})`
over `ℂ`, where the connection lives.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987), Thm 1.2.8 — KZ monodromy factors through
--      `H_n(q)`; held copy `library/kohno1987-aif`.
-- Ref: [drinfeld1991] Drinfeld, Quasi-Hopf algebras; held copy `library/drinfeld1991-quasitriangular`.
-/

namespace QOU.Mass.KZGeom

open QOU.Mass.KohnoAssembly QOU.Mass.KZHolonomy QOU.MathlibExt.Braid
open QOU.MathlibExt.OcneanuTrace QOU.SchurWeyl
open Complex

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-- `End(V^{⊗(m+1)})`, `V = ℂ²`. -/
abbrev Mat (m : ℕ) : Type := Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ

/-- The local monodromy read off a transport `U` along the half-turn `γ_j`: `P_{j,j+1} · U(1)`. -/
noncomputable def localMonodromy {m : ℕ} (U : ℝ → Mat m) (j : Fin m) : Mat m :=
  permRep (R := ℂ) (k := m + 1) (adjSwap j) * U 1

/-- **Uniqueness of transport.** Any transport of the KZ form along `γ_j` has local monodromy
`kzBraidRep(σ_j)`. -/
theorem localMonodromy_eq {m : ℕ} (κ c : ℂ) (j : Fin m) {U : ℝ → Mat m}
    (hU : IsTransport (kzForm (permRep (R := ℂ) (k := m + 1)) κ c) (genPath j) (genPath' j) U) :
    localMonodromy U j = ((kzBraidRep (permRep (R := ℂ) (k := m + 1)) κ c (σ j) : (Mat m)ˣ) :
      Mat m) := by
  rw [localMonodromy, kzBraidRep_σ]
  congr 1
  exact IsFundSol.eqOn (continuousOn_genCoeff (permRep (R := ℂ) (k := m + 1)) κ c j) hU
    (genFund_spec (permRep (R := ℂ) (k := m + 1)) κ c j) ⟨zero_le_one, le_rfl⟩

/-- **Step 2 with the connection in the fields.** See the module docstring. -/
class KZMonodromyTower {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    (T : MarkovTrace R A) (q : Rˣ) {B : Type*} [Ring B] (ε : A →+* B) (χ : R →+* ℂ)
    (κ c : ℂ) (φ : ∀ m : ℕ, A →+* Mat m) (U : ∀ m : ℕ, Fin m → ℝ → Mat m) : Prop where
  /-- `U m j` is the parallel transport of the flat KZ connection along the half-turn `γ_j`. -/
  transport : ∀ m (j : Fin m),
    IsTransport (kzForm (permRep (R := ℂ) (k := m + 1)) κ c) (genPath j) (genPath' j) (U m j)
  /-- The tower generator acts at level `m` as the rescaled local monodromy. -/
  gen : ∀ m (j : Fin m),
    φ m (T.g (j : ℕ)) = Complex.exp (2 * κ * (Real.pi * I) * c) • localMonodromy (U m j) j
  /-- `φ m` is `R`-linear through `χ`. -/
  scalar : ∀ m (r : R), φ m (algebraMap R A r) = algebraMap ℂ (Mat m) (χ r)
  /-- The deformation parameter is `e^{2πiκ}`. -/
  χ_q : χ (q : R) = qC κ
  /-- The levels separate the points of `A`. -/
  separating : ∀ a b : A, (∃ N, ∀ m, N ≤ m → φ m a = φ m b) → a = b
  /-- The shadow lies over `q ↦ 1` (not geometric; as in `HeckeMonodromy`). -/
  shadow_at_one : ε (algebraMap R A q) = 1

namespace KZMonodromyTower

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {T : MarkovTrace R A} {q : Rˣ} {B : Type*} [Ring B] {ε : A →+* B} {χ : R →+* ℂ}
variable {κ c : ℂ} {φ : ∀ m : ℕ, A →+* Mat m} {U : ∀ m : ℕ, Fin m → ℝ → Mat m}

/-- The Hecke generator `σ_j ∈ H_{m+1}(e^{2πiκ})`. -/
noncomputable abbrev hσ (κ : ℂ) (m : ℕ) (j : Fin m) : Hecke ℂ (qC κ) (qC κ)⁻¹ m :=
  Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j

/-- **The generator is the KZ Hecke image.** -/
theorem gen_eq_kzHeckeC [h : KZMonodromyTower T q ε χ κ c φ U] (m : ℕ) (j : Fin m) :
    φ m (T.g (j : ℕ)) = kzHeckeC m c κ (hσ κ m j) := by
  rw [h.gen m j, localMonodromy_eq κ c j (h.transport m j), kzHeckeC_σ]

theorem map_smul' [h : KZMonodromyTower T q ε χ κ c φ U] (m : ℕ) (r : R) (a : A) :
    φ m (r • a) = χ r • φ m a := by
  rw [Algebra.smul_def, map_mul, h.scalar, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]

theorem χ_q_inv [h : KZMonodromyTower T q ε χ κ c φ U] : χ ((q⁻¹ : Rˣ) : R) = (qC κ)⁻¹ := by
  have h1 : χ (q : R) * χ ((q⁻¹ : Rˣ) : R) = 1 := by
    rw [← map_mul, Units.mul_inv, map_one]
  rw [h.χ_q] at h1
  exact eq_inv_of_mul_eq_one_right h1

/-- **The class implies `HeckeMonodromy`.** Every relation is pulled back from the KZ Hecke
representation `kzHeckeC` through the separating family `φ`. -/
theorem heckeMonodromy [h : KZMonodromyTower T q ε χ κ c φ U] : HeckeMonodromy T q ε where
  quad := fun i => by
    refine h.separating _ _ ⟨i + 1, fun m hm => ?_⟩
    have hi : i < m := by omega
    have hg := gen_eq_kzHeckeC (h := h) m ⟨i, hi⟩
    simp only at hg
    have hq := congrArg (kzHeckeC m c κ)
      (Hecke.σ_quadratic_qou (K := ℂ) (q := qC κ) (qi := (qC κ)⁻¹) (n := m)
        (mul_inv_cancel₀ (qC_ne_zero κ)) ⟨i, hi⟩)
    rw [map_mul, map_add, map_smul, map_one] at hq
    rw [map_mul, map_add, map_one, map_smul' (h := h), map_sub, h.χ_q, χ_q_inv (h := h), hg]
    exact hq
  braid := fun i => by
    refine h.separating _ _ ⟨i + 2, fun m hm => ?_⟩
    have hi : i + 1 < m := by omega
    have hg0 := gen_eq_kzHeckeC (h := h) m ⟨i, by omega⟩
    have hg1 := gen_eq_kzHeckeC (h := h) m ⟨i + 1, hi⟩
    simp only at hg0 hg1
    have hb := congrArg (kzHeckeC m c κ)
      (Hecke.σ_braid ℂ (qC κ) (qC κ)⁻¹ m ⟨i, by omega⟩ hi)
    simp only [map_mul] at hb ⊢
    rw [hg0, hg1]
    exact hb
  far_comm := fun i j hij => by
    refine h.separating _ _ ⟨j + 1, fun m hm => ?_⟩
    have hgi := gen_eq_kzHeckeC (h := h) m ⟨i, by omega⟩
    have hgj := gen_eq_kzHeckeC (h := h) m ⟨j, by omega⟩
    simp only at hgi hgj
    have hc := congrArg (kzHeckeC m c κ)
      (Hecke.σ_commute ℂ (qC κ) (qC κ)⁻¹ m ⟨j, by omega⟩ ⟨i, by omega⟩ hij)
    simp only [map_mul] at hc ⊢
    rw [hgi, hgj]
    exact hc.symm
  shadow_at_one := h.shadow_at_one

end KZMonodromyTower

end QOU.Mass.KZGeom
