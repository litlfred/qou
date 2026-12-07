import HeckeTemperleyLieb.HeckeMonodromy
import QOU.MassTheory.BridgeAHeckeFromLocalResidue
import Mathlib.LinearAlgebra.Matrix.Kronecker

/-!
# Bridge A as one postulate: a factorizable action gives the Hecke presentation

Audit: `docs/audits/2026-12-07-bridge-a-one-postulate.md` (bean `qou-xp08`).
Earlier steps: `BridgeAHeckeFromLocalResidue.lean` (the quadratic is local),
`BridgeAClusterFactorization.lean` (pair-locality is spectator commutation).

The masses use the Hecke presentation of the tower (`QOU.Mass.HeckeMonodromy`: quadratic, braid,
far commutation, shadow at `q = 1`). This file assembles it from **one postulate class** and two
named, cited inputs that are theorems of the literature, not postulates:

* **Postulate** `BridgeAFactorizableAction` (no instance for the substrate). It says, as data:
  - (P1) the action's `n`-body sector is a local system on `Conf_n / S_n`, i.e. a monodromy
    representation `ρ : Γ →* Aˣ` of its fundamental group `Γ`, with `s i` the half-twist loop
    exchanging strands `i` and `i + 1`;
  - (cluster factorization) the local monodromy around the diagonal `z_i = z_{i+1}` is, up to the
    base-point transport `u_i`, the image of **one** two-body half-monodromy `m ∈ A₂` under a
    pair embedding `ι_i : A₂ →ₐ A` (in the matrix model `X ↦ X ⊗ 1`, `kronOneAlgHom`);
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

/-- **Postulate (Bridge A, one class; no instance for the substrate).** The action's `n`-body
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

/-! ## The pair embedding in the matrix model is `X ↦ X ⊗ 1`

On the fibre `K^α ⊗ K^β` (pair ⊗ spectators), `pairEmbed` is the Kronecker map `X ↦ X ⊗ 1`, an
algebra map. With `BridgeAClusterFactorization.eq_kron_one_of_commute`, a residue that commutes
with every spectator operator lies in its image. -/

section Kronecker

open Matrix
open scoped Kronecker

variable {K : Type*} [CommRing K]
variable (α β : Type*) [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]

/-- `X ↦ X ⊗ 1` as a `K`-algebra map `Matrix α α K →ₐ[K] Matrix (α × β) (α × β) K`. -/
def kronOneAlgHom : Matrix α α K →ₐ[K] Matrix (α × β) (α × β) K where
  toFun X := X ⊗ₖ (1 : Matrix β β K)
  map_one' := one_kronecker_one
  map_mul' X Y := by
    rw [← mul_kronecker_mul, mul_one]
  map_zero' := zero_kronecker _
  map_add' X Y := add_kronecker _ _ _
  commutes' k := by
    simp only [Algebra.algebraMap_eq_smul_one]
    rw [smul_kronecker, one_kronecker_one]

theorem kronOneAlgHom_apply (X : Matrix α α K) :
    kronOneAlgHom α β X = X ⊗ₖ (1 : Matrix β β K) := rfl

end Kronecker

/-! ## Non-vacuity: a two-eigenvalue model over `ℤ[q, q⁻¹]`

`A = A₂ = ℤ[q, q⁻¹] × ℤ[q, q⁻¹]` (the swap's two eigenlines), generator `g = (q, −q⁻¹)`, trace
the first projection (Markov parameter `q`), `Γ = ℤ` (the abelianised braid group; every `s i`
is the generator), `ρ(1) = g`, `ι = id`, transport `1`, `c = 1`. Every field of the postulate,
both cited inputs and hence `HeckeMonodromy` hold; the generator is not scalar. A model of the
axioms, not the substrate. -/

namespace TwoEigenModel

open LaurentPolynomial

/-- The Laurent ring `ℤ[q, q⁻¹]`. -/
abbrev R : Type := LaurentPolynomial ℤ

/-- The fibre algebra: the two eigenlines of the swap. -/
abbrev A : Type := R × R

/-- `q = T 1`, a unit. -/
noncomputable def qU : Rˣ := ⟨T 1, T (-1), by rw [← T_add]; simp, by rw [← T_add]; simp⟩

/-- The generator `(q, −q⁻¹)`. -/
noncomputable def gen : A := (T 1, -T (-1))

/-- Its inverse `(q⁻¹, −q)`. -/
noncomputable def genInv : A := (T (-1), -T 1)

theorem genInv_mul : genInv * gen = 1 := by
  simp only [genInv, gen, Prod.mk_mul_mk, neg_mul_neg, ← T_add]
  simp

theorem gen_mul_inv : gen * genInv = 1 := by
  simp only [genInv, gen, Prod.mk_mul_mk, neg_mul_neg, ← T_add]
  simp

/-- The generator as a unit. -/
noncomputable def genU : Aˣ := ⟨gen, genInv, gen_mul_inv, genInv_mul⟩

/-- The tower: every level is the whole algebra, trace the first projection. -/
noncomputable def tower : MarkovTrace R A where
  H := fun _ => ⊤
  H_mono := fun _ _ _ => le_rfl
  g := fun _ => gen
  g_mem := fun _ => trivial
  ginv := fun _ => genInv
  ginv_mem := fun _ => trivial
  ginv_mul := fun _ => genInv_mul
  mul_ginv := fun _ => gen_mul_inv
  tr := LinearMap.fst R R R
  tr_mul_comm := fun a b => mul_comm a.1 b.1
  tr_one := rfl
  z := T 1
  zinv := T (-1)
  markov := fun _ a _ => mul_comm a.1 _
  markov_inv := fun _ a _ => mul_comm a.1 _

/-- The model of the postulate. -/
noncomputable def factorizable :
    BridgeAFactorizableAction tower qU (Multiplicative ℤ) (fun _ => Multiplicative.ofAdd 1) A where
  monodromy := zpowersHom Aˣ genU
  pairEmbed := fun _ => AlgHom.id R A
  twoBody := gen
  transport := fun _ => 1
  local_factor := fun _ => by simp [genU]
  scalar := 1
  tower_gen := fun _ => by simp [tower, genU]

theorem artin : ArtinBraidRelations (fun _ : ℕ => Multiplicative.ofAdd (1 : ℤ)) :=
  ⟨fun _ => rfl, fun _ _ _ => rfl⟩

theorem levelt : LeveltDeligneNormalForm (factorizable.twoBody) (factorizable.scalar) qU := by
  refine ⟨(1, 0), (0, 1), ?_, ?_, ?_⟩
  · simp
  · simp
  · simp [gen, qU, factorizable]

/-- Evaluation at `q = 1` on the first eigenline. -/
noncomputable def shadow : A →+* ℤ := (eval₂ (RingHom.id ℤ) 1).comp (RingHom.fst R R)

theorem shadow_at_one : shadow (algebraMap R A qU) = 1 := by
  simp [shadow, qU, eval₂_T]

/-- **The postulate class is consistent with a non-scalar generator**: the model satisfies the
assembled Hecke presentation. -/
theorem heckeMonodromy : QOU.Mass.HeckeMonodromy tower qU shadow :=
  heckeMonodromy_of_factorizable (F := factorizable) artin levelt shadow shadow_at_one

/-- The generator has two distinct eigenvalues: it is not a scalar `k • 1`. -/
theorem gen_not_scalar : ∀ k : R, gen ≠ algebraMap R A k := by
  intro k h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp only [gen, Prod.algebraMap_apply, Algebra.algebraMap_self_apply] at h1 h2
  have h3 := congrArg (eval₂ (RingHom.id ℤ) 1) (h1.trans h2.symm)
  simp [eval₂_T] at h3

end TwoEigenModel

end QOU.MassTheory.BridgeAAssembly
