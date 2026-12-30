import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic

/-!
# QOU.LocalQ.ObservationParallelogram

Germ-commutator = q-curvature (Route 2a of the local-q programme,
[`docs/scope/2026-06-16-local-q-evolution-routes.md`]).

At a point `p`, two independent observations perturb the substrate
parameter by germ-level increments `δq₁, δq₂` living in the germ
algebra `A/𝔪_p²` (generally **non-commutative** via the Hopf
structure — see `rem:two-observer-parallelogram`). Their commutator is
the local seed of `δq` and is identified with the `q`-curvature 2-form
on the loop spanned by the two observation directions
(`def:q-flat-connection`):

  `[δq₁, δq₂] = F_q`.

This file formalises that identity over an abstract non-commutative
ring `R` of germ-level perturbations, together with two structural
consequences: the observers agree iff the `q`-curvature vanishes (the
boson / `q`-flat case), and the curvature is antisymmetric in the two
observers (it is a 2-form on the loop).

## Encoding (restructured 2026-07-04 — from a projection stub)

The previous encoding carried `Fq` as a structure *field* together with
a field `parallelogram : obsCommutator δq₁ δq₂ = Fq` whose type IS the
theorem's conclusion; `commutator_eq_curvature` returned that field
verbatim (the self-assuming projection forbidden by AGENTS.md §3b-cond
item 5).  Now the structure carries only the two observation increments
as *data*, the `q`-curvature on the loop is **defined** as the
transport defect around the parallelogram — the difference of the two
path-ordered first-order transports `(1 + δq₁)(1 + δq₂)` and
`(1 + δq₂)(1 + δq₁)` — and the identity `[δq₁, δq₂] = F_q` is
**derived** by genuine (non-commutative) ring algebra, along with both
consequences.

Ref: [leitner2026] rem:two-observer-parallelogram, def:q-flat-connection
-/

namespace QOU.LocalQ

variable {R : Type*} [Ring R]

/-- The observation commutator (ring/Lie bracket) of two germ-level
    substrate perturbations at a point `p`. Non-trivial precisely
    because the germ algebra `A/𝔪_p²` is non-commutative. -/
def obsCommutator (a b : R) : R := a * b - b * a

/-- **Two-observer parallelogram** at a point `p`: the pair of
    observation perturbations `δq₁, δq₂ ∈ R` spanning the infinitesimal
    loop.  Only the two increments are data; the `q`-curvature on the
    loop is *defined* below as the transport defect around the
    parallelogram, and the parallelogram identity `[δq₁, δq₂] = F_q`
    is *derived* (`commutator_eq_curvature`). -/
structure ObservationParallelogram (R : Type*) [Ring R] where
  /-- First observer's germ-level perturbation of the substrate. -/
  δq₁ : R
  /-- Second observer's germ-level perturbation of the substrate. -/
  δq₂ : R

namespace ObservationParallelogram

/-- First-order transport of the first observation: the germ-level
    increment acts on the fibre as `1 + δq₁` (identity plus the
    perturbation). -/
def transport₁ (P : ObservationParallelogram R) : R := 1 + P.δq₁

/-- First-order transport of the second observation. -/
def transport₂ (P : ObservationParallelogram R) : R := 1 + P.δq₂

/-- The `q`-curvature 2-form evaluated on the loop, **defined** as the
    transport defect around the parallelogram: the difference between
    transporting first along observer 1 then observer 2 and the
    opposite ordering,
    `F_q = (1 + δq₁)(1 + δq₂) − (1 + δq₂)(1 + δq₁)`. -/
def Fq (P : ObservationParallelogram R) : R :=
  P.transport₁ * P.transport₂ - P.transport₂ * P.transport₁

/-- **Germ-commutator = q-curvature.** The commutator of the two
    observations equals the `q`-curvature 2-form on the loop: the
    linear (`1·δq`) terms of the two path-ordered transports cancel and
    only the second-order ordering defect `δq₁δq₂ − δq₂δq₁` survives.
    Derived by non-commutative ring algebra, not assumed. -/
theorem commutator_eq_curvature (P : ObservationParallelogram R) :
    obsCommutator P.δq₁ P.δq₂ = P.Fq := by
  simp only [obsCommutator, Fq, transport₁, transport₂]
  noncomm_ring

/-- The two observers **agree** (vanishing parallelogram) iff the
    `q`-curvature vanishes — the boson / `q`-flat case. -/
theorem agree_iff_flat (P : ObservationParallelogram R) :
    obsCommutator P.δq₁ P.δq₂ = 0 ↔ P.Fq = 0 := by
  rw [P.commutator_eq_curvature]

/-- **Antisymmetry of the q-curvature.** Swapping the two observers
    negates the curvature: `F_q` is a genuine 2-form on the loop. -/
theorem curvature_antisymm
    (P Q : ObservationParallelogram R)
    (h₁ : Q.δq₁ = P.δq₂) (h₂ : Q.δq₂ = P.δq₁) :
    Q.Fq = - P.Fq := by
  simp only [Fq, transport₁, transport₂, h₁, h₂]
  noncomm_ring

end ObservationParallelogram

/-! ## The curvature of a pair of `q`-flat connections

A `q`-flat connection (`def:q-flat-connection`) in one direction is the
`q`-difference operator `∇_A = σ − A`: a shift `σ` of sections minus
left multiplication by a connection matrix `A`.  Two observation directions
give two such operators, `∇₁ = σ₁ − A₁` and `∇₂ = σ₂ − A₂`, with commuting
shifts.  The sections form a module `M` over a possibly non-commutative ring
`S` of matrix-valued functions; each shift `τᵢ : M → M` is additive and
semilinear over a ring endomorphism `σᵢ` of `S`
(`τᵢ (a • m) = σᵢ a • τᵢ m`).

Shifting first in one direction and then in the other agrees on sections
(`τ₁ τ₂ = τ₂ τ₁`), but the connection matrices pick up different shifted
factors in the two orders.  The defect is the **curvature**

  `K = σ₂(A₁) A₂ − σ₁(A₂) A₁ ∈ S`,

characterised by the structure equation `structure_equation`: for every
section `s`,

  `τ₁(∇₂ s) − τ₂(∇₁ s) = σ₂(A₁) ∇₂ s − σ₁(A₂) ∇₁ s + K s`.

So `K s` is what remains of the mixed covariant shift once both covariant
derivatives of `s` are accounted for; in particular `K` annihilates every
section flat in both directions, and the pair is integrable only if `K` acts
as zero on the flat sections. -/

/-- Two commuting `q`-difference connections `∇ᵢ = τᵢ − Aᵢ` on a module of
    sections `M` over a ring `S`. -/
structure QFlatPair (S M : Type*) [Ring S] [AddCommGroup M] [Module S M] where
  /-- Shift of coefficients in direction `i`. -/
  σ₁ : S →+* S
  σ₂ : S →+* S
  /-- Shift of sections in direction `i`. -/
  τ₁ : M →+ M
  τ₂ : M →+ M
  /-- Connection matrices. -/
  A₁ : S
  A₂ : S
  /-- The shifts are semilinear over the coefficient shifts. -/
  τ₁_smul : ∀ (a : S) (m : M), τ₁ (a • m) = σ₁ a • τ₁ m
  τ₂_smul : ∀ (a : S) (m : M), τ₂ (a • m) = σ₂ a • τ₂ m
  /-- The two shifts of sections commute. -/
  τ_comm : ∀ m : M, τ₁ (τ₂ m) = τ₂ (τ₁ m)

namespace QFlatPair

variable {S M : Type*} [Ring S] [AddCommGroup M] [Module S M]

/-- The `q`-flat connection in direction 1, `∇₁ s = τ₁ s − A₁ s`. -/
def nabla₁ (C : QFlatPair S M) (s : M) : M := C.τ₁ s - C.A₁ • s

/-- The `q`-flat connection in direction 2, `∇₂ s = τ₂ s − A₂ s`. -/
def nabla₂ (C : QFlatPair S M) (s : M) : M := C.τ₂ s - C.A₂ • s

/-- The curvature of the pair, `K = σ₂(A₁) A₂ − σ₁(A₂) A₁`. -/
def curvature (C : QFlatPair S M) : S := C.σ₂ C.A₁ * C.A₂ - C.σ₁ C.A₂ * C.A₁

/-- **Structure equation.** The mixed covariant shift of a section equals the
    covariant terms plus the curvature acting on the section:
    `τ₁(∇₂ s) − τ₂(∇₁ s) = σ₂(A₁)·∇₂ s − σ₁(A₂)·∇₁ s + K·s`. -/
theorem structure_equation (C : QFlatPair S M) (s : M) :
    C.τ₁ (C.nabla₂ s) - C.τ₂ (C.nabla₁ s)
      = C.σ₂ C.A₁ • C.nabla₂ s - C.σ₁ C.A₂ • C.nabla₁ s + C.curvature • s := by
  simp only [nabla₁, nabla₂, curvature, map_sub, C.τ₁_smul, C.τ₂_smul, C.τ_comm, smul_sub,
    sub_smul, mul_smul]
  abel

/-- The curvature annihilates every section flat in both directions. -/
theorem curvature_smul_flat (C : QFlatPair S M) (s : M)
    (h₁ : C.nabla₁ s = 0) (h₂ : C.nabla₂ s = 0) : C.curvature • s = 0 := by
  have h := C.structure_equation s
  rw [h₁, h₂, map_zero, map_zero, sub_zero, smul_zero, smul_zero, sub_zero, zero_add] at h
  exact h.symm

end QFlatPair

namespace ObservationParallelogram

/-- The germ connection pair of a two-observer parallelogram: connection
    matrices `Aᵢ = 1 + δqᵢ`, with the two increments fixed by both
    coefficient shifts (germ-level data at the point `p` are constant to
    first order). -/
def germConnection {S M : Type*} [Ring S] [AddCommGroup M] [Module S M]
    (P : ObservationParallelogram S) (σ₁ σ₂ : S →+* S) (τ₁ τ₂ : M →+ M)
    (h₁ : ∀ (a : S) (m : M), τ₁ (a • m) = σ₁ a • τ₁ m)
    (h₂ : ∀ (a : S) (m : M), τ₂ (a • m) = σ₂ a • τ₂ m)
    (hc : ∀ m : M, τ₁ (τ₂ m) = τ₂ (τ₁ m)) : QFlatPair S M :=
  ⟨σ₁, σ₂, τ₁, τ₂, 1 + P.δq₁, 1 + P.δq₂, h₁, h₂, hc⟩

/-- **Germ commutator = curvature of the `q`-flat connection.** For the
    germ connection pair `∇ᵢ = τᵢ − (1 + δqᵢ)` of two observations whose
    increments are fixed by both coefficient shifts, the curvature of the
    pair is the commutator of the two increments, and both equal the
    transport defect around the parallelogram:

      `K = [δq₁, δq₂] = F_q`. -/
theorem commutator_eq_qflat_curvature {S M : Type*} [Ring S] [AddCommGroup M] [Module S M]
    (P : ObservationParallelogram S) (σ₁ σ₂ : S →+* S) (τ₁ τ₂ : M →+ M)
    (h₁ : ∀ (a : S) (m : M), τ₁ (a • m) = σ₁ a • τ₁ m)
    (h₂ : ∀ (a : S) (m : M), τ₂ (a • m) = σ₂ a • τ₂ m)
    (hc : ∀ m : M, τ₁ (τ₂ m) = τ₂ (τ₁ m))
    (hσ₁ : σ₁ P.δq₂ = P.δq₂) (hσ₂ : σ₂ P.δq₁ = P.δq₁) :
    (P.germConnection σ₁ σ₂ τ₁ τ₂ h₁ h₂ hc).curvature = obsCommutator P.δq₁ P.δq₂
      ∧ obsCommutator P.δq₁ P.δq₂ = P.Fq := by
  refine ⟨?_, P.commutator_eq_curvature⟩
  simp only [germConnection, QFlatPair.curvature, map_add, map_one, hσ₁, hσ₂, obsCommutator]
  noncomm_ring

end ObservationParallelogram

/-- **Germ commutator and curvature of a pair of `q`-flat connections.** For two connections
`∇ᵢ = τᵢ - Aᵢ` with commuting semilinear shifts and curvature `K = σ₂(A₁) A₂ - σ₁(A₂) A₁`:
(a) the structure equation holds for every section, so `K` annihilates every section flat in both
directions;
(b) if `Aᵢ = 1 + δqᵢ` with the increments fixed by both coefficient shifts, then
`K = [δq₁, δq₂] = F_q`, the transport defect around the parallelogram; the observers agree exactly
when `K = 0`, and exchanging the observers negates the curvature. -/
theorem germ_commutator_q_curvature {S M : Type*} [Ring S] [AddCommGroup M] [Module S M]
    (C : QFlatPair S M) :
    (∀ s : M, C.τ₁ (C.nabla₂ s) - C.τ₂ (C.nabla₁ s)
        = C.σ₂ C.A₁ • C.nabla₂ s - C.σ₁ C.A₂ • C.nabla₁ s + C.curvature • s) ∧
    (∀ s : M, C.nabla₁ s = 0 → C.nabla₂ s = 0 → C.curvature • s = 0) ∧
    ∀ a b : S, C.A₁ = 1 + a → C.A₂ = 1 + b →
      C.σ₁ a = a → C.σ₂ a = a → C.σ₁ b = b → C.σ₂ b = b →
      C.curvature = a * b - b * a ∧
      a * b - b * a = (1 + a) * (1 + b) - (1 + b) * (1 + a) ∧
      (a * b - b * a = 0 ↔ C.curvature = 0) ∧
      (⟨C.σ₂, C.σ₁, C.τ₂, C.τ₁, C.A₂, C.A₁, C.τ₂_smul, C.τ₁_smul,
        fun m => (C.τ_comm m).symm⟩ : QFlatPair S M).curvature = -C.curvature := by
  refine ⟨C.structure_equation, C.curvature_smul_flat, fun a b h1 h2 _ ha hb _ => ?_⟩
  have h : C.curvature = a * b - b * a := by
    simp only [QFlatPair.curvature, h1, h2, map_add, map_one, ha, hb]
    noncomm_ring
  refine ⟨h, by noncomm_ring, by rw [h], ?_⟩
  simp only [QFlatPair.curvature]
  exact (neg_sub _ _).symm

end QOU.LocalQ
