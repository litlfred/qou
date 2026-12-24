import HeckeTemperleyLieb.HeckeMonodromy
import QOU.MassTheory.BridgeAHeckeFromLocalResidue
import QOU.MassTheory.BridgeAClusterFactorization

/-!
# Bridge A as one postulate: a factorizable action gives the Hecke presentation

Audit: `docs/audits/2026-12-07-bridge-a-one-postulate.md` (bean `qou-xp08`).
Earlier steps: `BridgeAHeckeFromLocalResidue.lean` (the quadratic is local),
`BridgeAClusterFactorization.lean` (pair-locality is spectator commutation).

The masses use the Hecke presentation of the tower (`QOU.Mass.HeckeMonodromy`: quadratic, braid,
far commutation, shadow at `q = 1`). This file assembles it from **one postulate class** and two
named, cited inputs that are theorems of the literature, not postulates:

* **Postulate** `BridgeAFactorizableAction` (an instance on the aether colimit (`BridgeAAetherInstance.aetherFactorizable`)). It says, as data:
  - (P1) the action's `n`-body sector is a local system on `Conf_n / S_n`, i.e. a monodromy
    representation `ρ : Γ →* Aˣ` of its fundamental group `Γ`, with `s i` the half-twist loop
    exchanging strands `i` and `i + 1`;
  - (cluster factorization) the local monodromy around the diagonal `z_i = z_{i+1}` is, up to the
    base-point transport `u_i`, the image of **one** two-body half-monodromy `m ∈ A₂` under a
    pair embedding `ι_i : A₂ →ₐ A` (in the kernel model `X ↦ X ⊗ 1`, `kronOne_mul`);
  - (tower) the masses' generators are the half-monodromies divided by one scalar character
    `c` (the writhe normalisation): `T.g i = c⁻¹ • ρ(s i)`.
* **Cited input 1** `ArtinBraidRelations s`: the half-twist loops satisfy Artin's relations in
  `Γ`. This is `π₁(Conf_n / S_n) = B_n` (Artin 1925; Fox–Neuwirth 1962), stated for the loops.
* **Cited input 2** `LeveltDeligneNormalForm m c q`: the two-body half-monodromy is
  `c q • Π₊ − c q⁻¹ • Π₋` for complementary orthogonal idempotents `Π₊ + Π₋ = 1`. This is the
  local normal form at a logarithmic pole with non-resonant residue (Levelt 1961;
  Deligne 1970, LNM 163, II.1, II.5) applied to the pair residue `α + βP` (P3, which
  `LagrangianKZ.schurWeyl_two` derives from pair-locality), with `c = e^{πiα}`, `q = e^{πiβ}`
  and `Π± = (1 ± P)/2`. It needs `exp` and the analytic normal form, so it is not formalised
  here; written with idempotents it needs no `1/2`.

`heckeMonodromy_of_factorizable` then gives `HeckeMonodromy T q ε` for any shadow `ε` with
`ε(q) = 1` (the shadow is a statement about the family in `q`, not about Bridge A).

Non-vacuity: `TwoEigenModel` is an instance of the postulate class over `ℤ[q, q⁻¹]` with a
genuinely two-eigenvalue generator `(q, −q⁻¹)` on `A = A₂ = ℤ[q, q⁻¹]²`, and it satisfies both
cited inputs; the assembled `HeckeMonodromy` is `TwoEigenModel.heckeMonodromy`. It is a model of
the axioms, not the substrate, and is registered as a `def`, not an `instance`.

Ring-first: every statement is over a commutative ring `K` with `c, q` units; no field, no `exp`,
no fraction. No measured value enters.
-/

namespace QOU.MassTheory.BridgeAAssembly

open QOU.MathlibExt.OcneanuTrace
open QOU.MassTheory.BridgeAHeckeFromLocalResidue

/-! ## The two cited inputs -/

/-- **Cited input: `π₁(Conf_n / S_n) = B_n`.** The half-twist loops `s i` of the unordered
configuration space satisfy Artin's braid relations (Artin 1925; Fox–Neuwirth 1962). Only this
direction of the presentation is used. -/
structure ArtinBraidRelations {Γ : Type*} [Group Γ] (s : ℕ → Γ) : Prop where
  /-- `s_i s_{i+1} s_i = s_{i+1} s_i s_{i+1}`. -/
  braid : ∀ i, s i * s (i + 1) * s i = s (i + 1) * s i * s (i + 1)
  /-- `s_i s_j = s_j s_i` for `|i − j| ≥ 2`. -/
  far_comm : ∀ i j, i + 2 ≤ j → s i * s j = s j * s i

/-- **Cited input: the Levelt–Deligne local normal form of the two-body half-monodromy.** There
are complementary orthogonal idempotents `Π₊ + Π₋ = 1`, `Π₋ Π₊ = 0` (the eigenprojections of the
swap `P`) with `m = c q • Π₊ − c q⁻¹ • Π₋`: the half-monodromy `P · exp(πi(α + βP))` at a
logarithmic pole with non-resonant residue `α + βP` (Levelt 1961; Deligne 1970, II.1, II.5),
with `c = e^{πiα}`, `q = e^{πiβ}`. -/
def LeveltDeligneNormalForm {K : Type*} [CommRing K] {A₂ : Type*} [Ring A₂] [Algebra K A₂]
    (m : A₂) (c q : Kˣ) : Prop :=
  ∃ pp pm : A₂, pp + pm = 1 ∧ pm * pp = 0 ∧
    m = ((c : K) * q) • pp - ((c : K) * ↑q⁻¹) • pm

section NormalForm

variable {K : Type*} [CommRing K] {A₂ : Type*} [Ring A₂] [Algebra K A₂]

/-- **The normal form has two eigenvalues.** `(m − c q)(m + c q⁻¹) = 0`. -/
theorem eigen_quad_of_normalForm {m : A₂} {c q : Kˣ} (h : LeveltDeligneNormalForm m c q) :
    (m - algebraMap K A₂ ((c : K) * q)) * (m + algebraMap K A₂ ((c : K) * ↑q⁻¹)) = 0 := by
  obtain ⟨pp, pm, hsum, horth, hm⟩ := h
  set a : K := (c : K) * q
  set b : K := (c : K) * ↑q⁻¹
  have e1 : m - algebraMap K A₂ a = -((a + b) • pm) := by
    rw [hm, Algebra.algebraMap_eq_smul_one, ← hsum, smul_add, add_smul]
    abel
  have e2 : m + algebraMap K A₂ b = (a + b) • pp := by
    rw [hm, Algebra.algebraMap_eq_smul_one, ← hsum, smul_add, add_smul]
    abel
  rw [e1, e2, neg_mul, smul_mul_smul_comm, horth, smul_zero, neg_zero]

end NormalForm

/-! ## The postulate -/

/-- **Postulate (Bridge A, one class; an instance on the aether colimit (`BridgeAAetherInstance.aetherFactorizable`)).** The action's `n`-body
sector is a factorizable local system on `Conf_n / S_n`:

* `monodromy` — (P1) its monodromy representation of `Γ = π₁(Conf_n / S_n)` on the fibre
  algebra `A` (Riemann–Hilbert: a flat `S_n`-equivariant connection on `V^{⊗n}` over `Conf_n`
  is the same as such a representation);
* `pairEmbed`, `twoBody`, `transport`, `local_factor` — (cluster factorization) near the
  stratum where strands `i, i+1` collide far from the others, the system is the two-body system
  tensored with the spectators, so the half-twist monodromy is a transport-conjugate of
  `ι_i(m)` for **one** two-body half-monodromy `m`;
* `scalar`, `tower_gen` — the tower the masses use is generated by the half-monodromies divided
  by one scalar character `c`.

The fields are inputs. None of the Hecke relations is a field: the quadratic needs
`LeveltDeligneNormalForm`, the braid relations need `ArtinBraidRelations`. (Informally, the class
alone is met by structures with neither, e.g. `A₂` a polynomial ring and `m` its variable; this is
not formalised here.) -/
class BridgeAFactorizableAction {K : Type*} [CommRing K] {A : Type*} [Ring A] [Algebra K A]
    (T : MarkovTrace K A) (q : Kˣ) (Γ : Type*) [Group Γ] (s : ℕ → Γ)
    (A₂ : Type*) [Ring A₂] [Algebra K A₂] where
  /-- (P1) Monodromy representation of `π₁(Conf_n / S_n)`. -/
  monodromy : Γ →* Aˣ
  /-- Pair embedding of the two-body sector on strands `i, i + 1` (`X ↦ X ⊗ 1`). -/
  pairEmbed : ℕ → (A₂ →ₐ[K] A)
  /-- The two-body half-monodromy at the diagonal. -/
  twoBody : A₂
  /-- Base-point transport to the stratum `z_i = z_{i+1}`. -/
  transport : ℕ → Aˣ
  /-- **Cluster factorization** of the local monodromy. -/
  local_factor : ∀ i,
    (monodromy (s i) : A) = (transport i : A) * pairEmbed i twoBody * ↑(transport i)⁻¹
  /-- The scalar character `c` (writhe normalisation). -/
  scalar : Kˣ
  /-- The masses' generators are the normalised half-monodromies. -/
  tower_gen : ∀ i, T.g i = (↑scalar⁻¹ : K) • (monodromy (s i) : A)

/-! ## The assembly -/

section Assembly

variable {K : Type*} [CommRing K] {A : Type*} [Ring A] [Algebra K A]

private theorem smul_mul3 (k : K) (a b c : A) :
    (k • a) * (k • b) * (k • c) = (k * k * k) • (a * b * c) := by
  rw [smul_mul_smul_comm, smul_mul_smul_comm]

/-- **The quadratic from cluster factorization and the normal form.** Every half-monodromy
`ρ(s i)` has the two eigenvalues `c q`, `−c q⁻¹`: the two-body normal form is pushed through the
algebra map `ι_i` and conjugated by the transport. -/
theorem halfMonodromy_eigen_quad {T : MarkovTrace K A} {q : Kˣ} {Γ : Type*} [Group Γ]
    {s : ℕ → Γ} {A₂ : Type*} [Ring A₂] [Algebra K A₂]
    [F : BridgeAFactorizableAction T q Γ s A₂]
    (levelt : LeveltDeligneNormalForm F.twoBody F.scalar q) (i : ℕ) :
    ((F.monodromy (s i) : A) - algebraMap K A ((F.scalar : K) * q)) *
      ((F.monodromy (s i) : A) + algebraMap K A ((F.scalar : K) * ↑q⁻¹)) = 0 := by
  have h2 := congrArg (F.pairEmbed i) (eigen_quad_of_normalForm levelt)
  rw [map_mul, map_sub, map_add, AlgHom.commutes, AlgHom.commutes, map_zero] at h2
  rw [F.local_factor i]
  exact conj_quad (F.transport i) _ _ _ h2

/-- **Bridge A assembled.** A factorizable action (the one postulate), Artin's relations for
`π₁(Conf_n / S_n)` and the Levelt–Deligne normal form (cited), and a shadow over `q ↦ 1` give the
Hecke presentation the masses use. -/
theorem heckeMonodromy_of_factorizable {T : MarkovTrace K A} {q : Kˣ} {Γ : Type*} [Group Γ]
    {s : ℕ → Γ} {A₂ : Type*} [Ring A₂] [Algebra K A₂]
    [F : BridgeAFactorizableAction T q Γ s A₂]
    (artin : ArtinBraidRelations s)
    (levelt : LeveltDeligneNormalForm F.twoBody F.scalar q)
    {B : Type*} [Ring B] (ε : A →+* B) (shadow_at_one : ε (algebraMap K A q) = 1) :
    QOU.Mass.HeckeMonodromy T q ε := by
  set c : K := ↑F.scalar⁻¹
  have hρ : ∀ x y : Γ, (F.monodromy (x * y) : A) = (F.monodromy x : A) * F.monodromy y := by
    intro x y; rw [map_mul, Units.val_mul]
  refine ⟨fun i => ?_, fun i => ?_, fun i j hij => ?_, shadow_at_one⟩
  · rw [F.tower_gen i]
    exact hecke_quad_of_eigen _ F.scalar q (halfMonodromy_eigen_quad levelt i)
  · rw [F.tower_gen, F.tower_gen, smul_mul3, smul_mul3, ← hρ, ← hρ, ← hρ, ← hρ, artin.braid i]
  · rw [F.tower_gen, F.tower_gen, smul_mul_smul_comm, smul_mul_smul_comm, ← hρ, ← hρ,
      artin.far_comm i j hij, mul_comm c c]

end Assembly

/-! ## The pair embedding in the kernel model is `X ↦ X ⊗ 1`

On the fibre pair ⊗ spectators, with operators written as kernels (`BridgeAClusterFactorization`:
composition `kmul`, identity `kone`, entrywise tensor `kron`), `pairEmbed` is `X ↦ kron X kone`.
It is multiplicative, unital, additive and commutes with scalars: the four facts that make it an
algebra map in the matrix model. With `BridgeAClusterFactorization.eq_kron_one_of_commute`, a
residue that commutes with every spectator operator lies in its image. -/

section KernelEmbedding

open BridgeAClusterFactorization

variable {K : Type*} [CommRing K]
variable {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]

omit [DecidableEq α] in
theorem kronOne_mul (X Y : α → α → K) :
    kmul (kron X (kone : β → β → K)) (kron Y kone) = kron (kmul X Y) (kone : β → β → K) := by
  rw [kmul_kron, kmul_kone_kone]

omit [Fintype α] [Fintype β] in
theorem kronOne_one :
    kron (kone : α → α → K) (kone : β → β → K) = kone := by
  simpa using kron_smul_kone (K := K) (α := α) (β := β) 1

omit [Fintype α] [Fintype β] [DecidableEq α] in
theorem kronOne_add (X Y : α → α → K) :
    kron (X + Y) (kone : β → β → K) = kron X kone + kron Y kone :=
  kron_add X Y kone

omit [Fintype α] [Fintype β] [DecidableEq α] in
theorem kronOne_smul (c : K) (X : α → α → K) :
    kron (c • X) (kone : β → β → K) = c • kron X kone := by
  funext p q; simp only [kron, Pi.smul_apply, smul_eq_mul, mul_assoc]

end KernelEmbedding

end QOU.MassTheory.BridgeAAssembly
