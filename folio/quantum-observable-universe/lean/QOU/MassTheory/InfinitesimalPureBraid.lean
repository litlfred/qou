import Mathlib.Tactic
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.Algebra.CharZero.Infinite
import Mathlib.LinearAlgebra.TensorProduct.Map

/-!
# Bridge A, step A3 — infinitesimal pure braid relations and flatness for every `n`

Audit `qou-derivation-chain/derivation-chain-audit-2026-11-15.md`, §2.5 (gap G2.2) and §8
step 8. The content block `def:kz-connection-sl2` proves the relations for the `𝔰𝔩₂`
fundamental residues `s_{ij} − ½` in `R[S_n]`, and the equivalence *relations ⇔ flat* at
three points only; its docstring records that the general-`n` bookkeeping "is not
formalised". This file supplies both missing pieces.

## Part I — the relations from invariance of `Ω` (any Lie algebra, any `n`)

`L` is a Lie algebra over a commutative ring `R` and `Ω ∈ L ⊗ L` is **invariant**:
`(ad z ⊗ 1 + 1 ⊗ ad z) Ω = 0` for every `z ∈ L`, i.e. `Ω` commutes with the coproduct
`Δ(z) = z ⊗ 1 + 1 ⊗ z`. `SlotReps` is a family of Lie representations `ρ_i : L → A`,
`i ∈ Fin n`, into one associative algebra `A`, whose images in different slots commute
(the motivating case is `A = End(V₁ ⊗ ⋯ ⊗ Vₙ)` with `ρ_i` acting in factor `i`). Put
`Ω_{ij} = (ρ_i ⊗ ρ_j)(Ω)`. Then (`casimir_isFlat`)

* `[Ω_{ij}, Ω_{kl}] = 0` for `{i, j} ∩ {k, l} = ∅`;
* `[Ω_{ij}, Ω_{ik} + Ω_{jk}] = 0` for `i, j, k` distinct.

The proof is the textbook one and is purely algebraic: `Ω_{ik} + Ω_{jk} = ((ρ_i + ρ_j) ⊗ ρ_k)(Ω)`,
and `Ω_{ij}` commutes with `ρ_i(z) + ρ_j(z)` (that is invariance, `commute_slot_coproduct`)
and with `ρ_k` (disjoint slots). Symmetry of `Ω` is **not** used, and no basis of `L` is
chosen: the argument is by induction on the tensor `Ω`.

## Part II — relations ⇒ zero curvature, for every `n`

For residues `M : Fin n → Fin n → A` with `M i j = M j i`, and the logarithmic forms
`ω_{ij} = d log(z_i − z_j)` (`omegaAt`), the connection form is
`ω = ½ Σ_{i,j} ω_{ij} M_{ij} = Σ_{i<j} ω_{ij} M_{ij}` (the diagonal drops out because
`ω_{ii} = 0`). `curvature_zero_of_isFlat` proves `ω(u)ω(v) − ω(v)ω(u) = 0` at every
configuration with distinct coordinates, for all tangent vectors, from the two relations and
the Arnold relation. With each `ω_{ij}` closed, this is `dω − ω ∧ ω = 0`.

The bookkeeping avoids filtered sums. The double sum over ordered pairs of pairs collapses,
term by term, onto the four "one shared index" patterns (`term_split`), each of which is the
same triple sum `S = Σ_{a,b,c} ω_{ab}(u) ω_{ac}(v) [M_{ab}, M_{ac}]`. That sum is invariant
under the six permutations of `(a, b, c)`, so `6S` is the sum over triples of the
`S₃`-orbit sum, and each orbit sum is the three-point curvature, which the Arnold relation and
the braid relations kill (`orbit_sum_zero`).

Part III proves the converse for every `n` (`isFlat_of_curvature_zero`), so flatness and the
relations are equivalent (`curvature_zero_iff_isFlat`).

Combined with Part I (`casimir_curvature_zero`): **for every Lie algebra, every invariant
`Ω`, every family of slot representations and every `n`, the KZ-type connection
`Σ_{i<j} Ω_{ij} d log(z_i − z_j)` is flat.** This is the algebraic half of Drinfeld–Kohno;
the monodromy half (holonomy = `R`-matrix representation) is not touched here.

Base ring §7c: Part I over any `CommRing R`; Part II and Part III over any `CommRing k`
with unit hypotheses (unit differences `z_i − z_j` and unit `2, 3` or positive naturals).
Nothing archimedean.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987), §1.1.
-- Ref: [drinfeld1991] Drinfeld, Leningrad Math. J. 2 (1991), §2.
-- Ref: [leitner2026] mass-endomorphism/kz-connection-sl2.md (the `n = 3` case).
-/

/- Prefer the instances that do not use Zorn's lemma (bean `qou-wb99`): `K` is free and finite
over itself by `Module.Free.self` / `Module.Finite.self`. -/
attribute [local instance high] Module.Free.self Module.Finite.self

namespace QOU.Mass.InfinitesimalPureBraid

open TensorProduct

/-- The infinitesimal pure braid relations on a family of residues (the same predicate as
`QOU.Mass.KZConnectionSl2.IsFlatLogConnection`, restated so this library file does not import
a content-block sibling). -/
def IsFlatLogConnection {A : Type*} [Ring A] {n : ℕ} (M : Fin n → Fin n → A) : Prop :=
  (∀ i j k l : Fin n, i ≠ k → i ≠ l → j ≠ k → j ≠ l →
      M i j * M k l = M k l * M i j) ∧
  (∀ i j k : Fin n, i ≠ j → i ≠ k → j ≠ k →
      M i j * (M i k + M j k) = (M i k + M j k) * M i j)

/-! ## Part I -/

section PartI

variable {R : Type*} [CommRing R] {L : Type*} [LieRing L] [LieAlgebra R L]
variable {A : Type*} [Ring A] [Algebra R A]

/-- `(f ⊗ g)(Ω)` read in `A`: the bilinear map `(u, v) ↦ f u * g v` applied to `Ω`. -/
def pairOp (f g : L →ₗ[R] A) : L ⊗[R] L →ₗ[R] A :=
  TensorProduct.lift ((LinearMap.mul R A).compl₁₂ f g)

@[simp] theorem pairOp_tmul (f g : L →ₗ[R] A) (u v : L) : pairOp f g (u ⊗ₜ v) = f u * g v := by
  simp [pairOp]

theorem pairOp_add_left (f f' g : L →ₗ[R] A) (Ω : L ⊗[R] L) :
    pairOp (f + f') g Ω = pairOp f g Ω + pairOp f' g Ω := by
  induction Ω using TensorProduct.induction_on with
  | zero => simp
  | tmul u v => simp [add_mul]
  | add x y hx hy => simp only [map_add, hx, hy]; abel

/-- If `a` commutes with every `f u` and every `g v`, it commutes with `(f ⊗ g)(Ω)`. -/
theorem commute_pairOp {a : A} {f g : L →ₗ[R] A} (hf : ∀ u, Commute a (f u))
    (hg : ∀ v, Commute a (g v)) (Ω : L ⊗[R] L) : Commute a (pairOp f g Ω) := by
  induction Ω using TensorProduct.induction_on with
  | zero => simp
  | tmul u v => simpa using (hf u).mul_right (hg v)
  | add x y hx hy => simpa only [map_add] using hx.add_right hy

/-- The coproduct action of `z` on `L ⊗ L`: `ad z ⊗ 1 + 1 ⊗ ad z`. -/
def adPair (z : L) : L ⊗[R] L →ₗ[R] L ⊗[R] L :=
  TensorProduct.map (LieAlgebra.ad R L z : L →ₗ[R] L) LinearMap.id +
    TensorProduct.map LinearMap.id (LieAlgebra.ad R L z : L →ₗ[R] L)

/-- `Ω` is invariant: it commutes with the coproduct, `(ad z ⊗ 1 + 1 ⊗ ad z) Ω = 0`. -/
def IsInvariant (Ω : L ⊗[R] L) : Prop := ∀ z : L, adPair (R := R) z Ω = 0

/-- Lie representations of `L` in `n` slots of one algebra, commuting across slots. -/
structure SlotReps (R L A : Type*) [CommRing R] [LieRing L] [LieAlgebra R L] [Ring A]
    [Algebra R A] (n : ℕ) where
  /-- The action in slot `i`. -/
  ρ : Fin n → L →ₗ[R] A
  /-- Each `ρ i` is a Lie map into the commutator algebra. -/
  map_lie : ∀ i x y, ρ i ⁅x, y⁆ = ρ i x * ρ i y - ρ i y * ρ i x
  /-- Different slots commute. -/
  slot_comm : ∀ i j, i ≠ j → ∀ x y, Commute (ρ i x) (ρ j y)

namespace SlotReps

variable {n : ℕ} (S : SlotReps R L A n)

/-- The residue `Ω_{ij} = (ρ_i ⊗ ρ_j)(Ω)`. -/
def omega (Ω : L ⊗[R] L) (i j : Fin n) : A := pairOp (S.ρ i) (S.ρ j) Ω

/-- **Invariance in slots `i, j`.** The commutator of `ρ_i z + ρ_j z` with `Ω_{ij}` is the
image of `(ad z ⊗ 1 + 1 ⊗ ad z) Ω`. -/
theorem commutator_slot_coproduct {i j : Fin n} (hij : i ≠ j) (z : L) (Ω : L ⊗[R] L) :
    (S.ρ i z + S.ρ j z) * S.omega Ω i j - S.omega Ω i j * (S.ρ i z + S.ρ j z) =
      pairOp (S.ρ i) (S.ρ j) (adPair z Ω) := by
  unfold omega
  induction Ω using TensorProduct.induction_on with
  | zero => simp
  | tmul u v =>
    have h1 : S.ρ j z * S.ρ i u = S.ρ i u * S.ρ j z := (S.slot_comm j i hij.symm z u).eq
    have h2 : S.ρ j v * S.ρ i z = S.ρ i z * S.ρ j v := (S.slot_comm j i hij.symm v z).eq
    simp only [adPair, LinearMap.add_apply, TensorProduct.map_tmul, LinearMap.id_apply,
      LieAlgebra.ad_apply, map_add, pairOp_tmul, S.map_lie]
    calc (S.ρ i z + S.ρ j z) * (S.ρ i u * S.ρ j v) - S.ρ i u * S.ρ j v * (S.ρ i z + S.ρ j z)
        = S.ρ i z * S.ρ i u * S.ρ j v + (S.ρ j z * S.ρ i u) * S.ρ j v
            - S.ρ i u * (S.ρ j v * S.ρ i z) - S.ρ i u * S.ρ j v * S.ρ j z := by noncomm_ring
      _ = _ := by rw [h1, h2]; noncomm_ring
  | add x y hx hy =>
    simp only [map_add, mul_add, add_mul] at hx hy ⊢
    rw [← hx, ← hy]; noncomm_ring

/-- With `Ω` invariant, `Ω_{ij}` commutes with the coproduct image `ρ_i z + ρ_j z`. -/
theorem commute_slot_coproduct {Ω : L ⊗[R] L} (hΩ : IsInvariant Ω) {i j : Fin n} (hij : i ≠ j)
    (z : L) : Commute (S.omega Ω i j) (S.ρ i z + S.ρ j z) := by
  have h := S.commutator_slot_coproduct hij z Ω
  rw [hΩ z, map_zero, sub_eq_zero] at h
  exact h.symm

/-- `Ω_{ij}` commutes with anything acting only in a third slot. -/
theorem commute_third_slot (Ω : L ⊗[R] L) {i j k : Fin n} (hik : i ≠ k) (hjk : j ≠ k) (w : L) :
    Commute (S.omega Ω i j) (S.ρ k w) :=
  (commute_pairOp (fun u => (S.slot_comm k i hik.symm w u))
    (fun v => (S.slot_comm k j hjk.symm w v)) Ω).symm

/-- **The infinitesimal pure braid relations for every `n`**, from invariance of `Ω` alone. -/
theorem casimir_isFlat {Ω : L ⊗[R] L} (hΩ : IsInvariant Ω) : IsFlatLogConnection (S.omega Ω) := by
  refine ⟨fun i j k l hik hil hjk hjl => ?_, fun i j k hij hik hjk => ?_⟩
  · -- disjoint slots
    exact (commute_pairOp (fun u => S.commute_third_slot Ω hik hjk u)
      (fun v => S.commute_third_slot Ω hil hjl v) Ω).eq
  · have hsum : S.omega Ω i k + S.omega Ω j k = pairOp (S.ρ i + S.ρ j) (S.ρ k) Ω := by
      simp only [omega, pairOp_add_left]
    rw [hsum]
    exact (commute_pairOp (fun u => S.commute_slot_coproduct hΩ hij u)
      (fun v => S.commute_third_slot Ω hik hjk v) Ω).eq

end SlotReps

end PartI

/-! ## Part II -/

section PartII

variable {k : Type*} [CommRing k] {A : Type*} [Ring A] [Algebra k A] {n : ℕ}

private lemma ring_inverse_neg {R : Type*} [CommRing R] (x : R) :
    Ring.inverse (-x) = -Ring.inverse x := by
  by_cases hx : IsUnit x
  · obtain ⟨u, rfl⟩ := hx
    rw [show -(u : R) = ((-u : Rˣ) : R) from rfl, Ring.inverse_unit, Ring.inverse_unit]
    simp
  · have hnx : ¬ IsUnit (-x) := fun h => hx (by simpa using h.neg)
    rw [Ring.inverse_non_unit _ hx, Ring.inverse_non_unit _ hnx, neg_zero]

private lemma ring_inverse_mul_of_isUnit {R : Type*} [CommRing R] {a b : R}
    (ha : IsUnit a) (hb : IsUnit b) :
    Ring.inverse (a * b) = Ring.inverse a * Ring.inverse b := by
  obtain ⟨u, rfl⟩ := ha
  obtain ⟨v, rfl⟩ := hb
  rw [show (u : R) * (v : R) = ((u * v : Rˣ) : R) from rfl, Ring.inverse_unit,
    Ring.inverse_unit, Ring.inverse_unit, mul_inv_rev, mul_comm]
  rfl

private lemma ring_inverse_mul_right_of_isUnit {R : Type*} [CommRing R] {a : R}
    (ha : IsUnit a) (b : R) :
    Ring.inverse (a * b) = Ring.inverse a * Ring.inverse b := by
  by_cases hb : IsUnit b
  · exact ring_inverse_mul_of_isUnit ha hb
  · have hab : ¬ IsUnit (a * b) := fun h => hb (isUnit_of_mul_isUnit_right h)
    rw [Ring.inverse_non_unit _ hab, Ring.inverse_non_unit _ hb, mul_zero]

private lemma smul_eq_zero_of_isUnit {R M : Type*} [CommRing R] [AddCommMonoid M] [Module R M]
    {a : R} (ha : IsUnit a) {x : M} (h : a • x = 0) : x = 0 := by
  have := congrArg (Ring.inverse a • ·) h
  simpa [smul_smul, Ring.inverse_mul_cancel _ ha] using this

/-- Configuration points whose pairwise differences are units in `k`. -/
def UnitDistinct {R : Type*} [CommRing R] {m : ℕ} (z : Fin m → R) : Prop :=
  ∀ i j, i ≠ j → IsUnit (z i - z j)

/-- `d log(z_i − z_j)` at `z`, on the tangent vector `u`. On the diagonal it is `0`. -/
noncomputable def omegaAt (z u : Fin n → k) (i j : Fin n) : k :=
  (u i - u j) * Ring.inverse (z i - z j)

theorem omegaAt_symm (z u : Fin n → k) (i j : Fin n) : omegaAt z u j i = omegaAt z u i j := by
  unfold omegaAt
  rw [← neg_sub (u i), ← neg_sub (z i), ring_inverse_neg, neg_mul_neg]

@[simp] theorem omegaAt_self (z u : Fin n → k) (i : Fin n) : omegaAt z u i i = 0 := by
  simp [omegaAt]

/-- The connection form `ω(u) = ½ Σ_{i,j} ω_{ij}(u) M_{ij}` (`= Σ_{i<j}` for symmetric `M`). -/
noncomputable def connForm (M : Fin n → Fin n → A) (z u : Fin n → k) : A :=
  ∑ p : Fin n × Fin n, (Ring.inverse (2 : k) * omegaAt z u p.1 p.2) • M p.1 p.2

/-- The quadratic part of the curvature, `(ω ∧ ω)(u, v) = ω(u)ω(v) − ω(v)ω(u)`. -/
noncomputable def omegaWedgeOmega (M : Fin n → Fin n → A) (z u v : Fin n → k) : A :=
  connForm M z u * connForm M z v - connForm M z v * connForm M z u

/-- One term of `ω ∧ ω`: `ω_{ij}(u) ω_{lm}(v) [M_{ij}, M_{lm}]`. -/
noncomputable def term (M : Fin n → Fin n → A) (z u v : Fin n → k) (i j l m : Fin n) : A :=
  (omegaAt z u i j * omegaAt z v l m) • (M i j * M l m - M l m * M i j)

theorem omegaWedgeOmega_eq_sum (h2 : IsUnit (2 : k)) (M : Fin n → Fin n → A) (z u v : Fin n → k) :
    omegaWedgeOmega M z u v =
      Ring.inverse (4 : k) • ∑ p : Fin n × Fin n, ∑ p' : Fin n × Fin n,
        term M z u v p.1 p.2 p'.1 p'.2 := by
  unfold omegaWedgeOmega connForm term
  rw [Finset.sum_mul_sum, Finset.sum_mul_sum]
  conv_lhs => arg 2; rw [Finset.sum_comm]
  rw [← Finset.sum_sub_distrib, Finset.smul_sum]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [← Finset.sum_sub_distrib, Finset.smul_sum]
  refine Finset.sum_congr rfl fun p' _ => ?_
  simp only [smul_mul_smul_comm, smul_sub, smul_smul]
  have h4 : Ring.inverse (4 : k) = Ring.inverse (2 : k) * Ring.inverse (2 : k) := by
    rw [show (4 : k) = 2 * 2 by norm_num, ring_inverse_mul_of_isUnit h2 h2]
  rw [h4]
  congr 1 <;> congr 1 <;> ring

variable (M : Fin n → Fin n → A) (z u v : Fin n → k)

/-- The triple summand `f(a, b, c) = ω_{ab}(u) ω_{ac}(v) [M_{ab}, M_{ac}]`. -/
noncomputable def tri (a b c : Fin n) : A := term M z u v a b a c

section Split

variable {M}
variable (hsym : ∀ i j, M i j = M j i) (hM : IsFlatLogConnection M)
include hsym hM

/-- **Term split.** Each term of `ω ∧ ω` equals the sum of its four "shared index" parts:
disjoint pairs vanish by the first relation, and a pair of pairs sharing both indices gives a
zero commutator. -/
theorem term_split (i j l m : Fin n) :
    term M z u v i j l m =
      (if i = l then term M z u v i j l m else 0) + (if i = m then term M z u v i j l m else 0) +
      (if j = l then term M z u v i j l m else 0) + (if j = m then term M z u v i j l m else 0) := by
  by_cases hij : i = j
  · subst hij; simp [term]
  by_cases hlm : l = m
  · subst hlm; simp [term]
  have hsame : i = l → j = m → term M z u v i j l m = 0 := by
    intro h h'; rw [term, ← h, ← h', sub_self, smul_zero]
  have hswap : i = m → j = l → term M z u v i j l m = 0 := by
    intro h h'; rw [term, ← h, ← h', hsym j i, sub_self, smul_zero]
  split_ifs with h1 h2 h3 h4 h4 h3 h4 h4 h2 h3 h4 h4 h3 h4 h4
  all_goals first
    | (exfalso; subst_vars; contradiction)
    | (rw [hsame ‹_› ‹_›]; simp)
    | (rw [hswap ‹_› ‹_›]; simp)
    | (unfold term; rw [hM.1 i j l m ‹_› ‹_› ‹_› ‹_›, sub_self, smul_zero]; simp)
    | simp

/-- `ω ∧ ω` is the triple sum `Σ_{a,b,c} ω_{ab}(u) ω_{ac}(v) [M_{ab}, M_{ac}]`. -/
theorem omegaWedgeOmega_eq_tri (h2 : IsUnit (2 : k)) :
    omegaWedgeOmega M z u v = ∑ a, ∑ b, ∑ c, tri M z u v a b c := by
  rw [omegaWedgeOmega_eq_sum h2]
  have hsplit : ∀ p p' : Fin n × Fin n, term M z u v p.1 p.2 p'.1 p'.2 = _ :=
    fun p p' => term_split z u v hsym hM p.1 p.2 p'.1 p'.2
  rw [Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun p' _ => hsplit p p']
  simp only [Finset.sum_add_distrib]
  simp only [Fintype.sum_prod_type]
  -- the four shared-index sums, each equal to the triple sum
  have e1 : ∑ i, ∑ j, ∑ l, ∑ m, (if i = l then term M z u v i j l m else 0) =
      ∑ a, ∑ b, ∑ c, tri M z u v a b c := by
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.sum_comm]
    simp [tri]
  have e2 : ∑ i, ∑ j, ∑ l, ∑ m, (if i = m then term M z u v i j l m else 0) =
      ∑ a, ∑ b, ∑ c, tri M z u v a b c := by
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ =>
      Finset.sum_congr rfl fun l _ => ?_
    simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true, tri, term]
    rw [omegaAt_symm z v l i, hsym l i]
  have e3 : ∑ i, ∑ j, ∑ l, ∑ m, (if j = l then term M z u v i j l m else 0) =
      ∑ a, ∑ b, ∑ c, tri M z u v a b c := by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.sum_comm]
    simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true, tri, term]
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [omegaAt_symm z u i j, hsym i j]
  have e4 : ∑ i, ∑ j, ∑ l, ∑ m, (if j = m then term M z u v i j l m else 0) =
      ∑ a, ∑ b, ∑ c, tri M z u v a b c := by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ =>
      Finset.sum_congr rfl fun l _ => ?_
    simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true, tri, term]
    rw [omegaAt_symm z u i j, omegaAt_symm z v l j, hsym i j, hsym l j]
  rw [e1, e2, e3, e4]
  set S := ∑ a, ∑ b, ∑ c, tri M z u v a b c
  have h4 : IsUnit (4 : k) := by rw [show (4 : k) = 2 * 2 by norm_num]; exact h2.mul h2
  rw [show S + S + S + S = (4 : k) • S by module, smul_smul,
    Ring.inverse_mul_cancel _ h4, one_smul]

end Split

/-- **Arnold relation** at a configuration with unit differences `z_a − z_b, z_a − z_c, z_b − z_c`. -/
theorem arnold {a b c : Fin n} (hab : IsUnit (z a - z b)) (hac : IsUnit (z a - z c))
    (hbc : IsUnit (z b - z c)) :
    (omegaAt z u a b * omegaAt z v a c - omegaAt z v a b * omegaAt z u a c)
      - (omegaAt z u a b * omegaAt z v b c - omegaAt z v a b * omegaAt z u b c)
      + (omegaAt z u a c * omegaAt z v b c - omegaAt z v a c * omegaAt z u b c) = 0 := by
  have e1 : (z a - z b) * Ring.inverse (z a - z b) = 1 := Ring.mul_inverse_cancel _ hab
  have e2 : (z a - z c) * Ring.inverse (z a - z c) = 1 := Ring.mul_inverse_cancel _ hac
  have e3 : (z b - z c) * Ring.inverse (z b - z c) = 1 := Ring.mul_inverse_cancel _ hbc
  unfold omegaAt
  generalize Ring.inverse (z a - z b) = pab at e1 ⊢
  generalize Ring.inverse (z a - z c) = r at e2 ⊢
  generalize Ring.inverse (z b - z c) = s at e3 ⊢
  linear_combination (-r*s*u a*v b + r*s*u a*v c + r*s*u b*v a - r*s*u b*v c - r*s*u c*v a + r*s*u c*v b) * e1 + (pab*s*u a*v b - pab*s*u a*v c - pab*s*u b*v a + pab*s*u b*v c + pab*s*u c*v a - pab*s*u c*v b) * e2 + (-pab*r*u a*v b + pab*r*u a*v c + pab*r*u b*v a - pab*r*u b*v c - pab*r*u c*v a + pab*r*u c*v b) * e3

/-- The `S₃`-orbit of a triple summand: the three-point curvature. -/
noncomputable def orbit (a b c : Fin n) : A :=
  tri M z u v a b c + tri M z u v a c b + tri M z u v b a c + tri M z u v b c a +
    tri M z u v c a b + tri M z u v c b a

variable {M}

/-- **The three-point curvature vanishes** for every triple, given the relations, symmetric
residues and unit pairwise differences. -/
theorem orbit_zero (hsym : ∀ i j, M i j = M j i) (hM : IsFlatLogConnection M)
    (hz : UnitDistinct z) (a b c : Fin n) : orbit M z u v a b c = 0 := by
  by_cases hab : a = b
  · subst hab; simp [orbit, tri, term, hsym]
  by_cases hac : a = c
  · subst hac; simp [orbit, tri, term, hsym]
  by_cases hbc : b = c
  · subst hbc; simp [orbit, tri, term, hsym]
  set X := M a b
  set Y := M a c
  set Z := M b c
  have r1 := hM.2 a b c hab hac hbc
  have r2 := hM.2 a c b hac hab (Ne.symm hbc)
  rw [show M c b = Z from hsym c b] at r2
  -- [X, Z] = -[X, Y] and [Y, Z] = [X, Y]
  have hXZ : X * Z - Z * X = -(X * Y - Y * X) := by
    rw [mul_add, add_mul] at r1; rw [eq_neg_iff_add_eq_zero]
    calc X * Z - Z * X + (X * Y - Y * X) = (X * Y + X * Z) - (Y * X + Z * X) := by abel
      _ = 0 := by rw [r1, sub_self]
  have hYZ : Y * Z - Z * Y = X * Y - Y * X := by
    rw [mul_add, add_mul] at r2
    rw [← sub_eq_zero]
    calc Y * Z - Z * Y - (X * Y - Y * X) = (Y * X + Y * Z) - (X * Y + Z * Y) := by abel
      _ = 0 := by rw [r2, sub_self]
  have hA := arnold z u v (hz a b hab) (hz a c hac) (hz b c hbc)
  have expand0 : orbit M z u v a b c =
      (omegaAt z u a b * omegaAt z v a c - omegaAt z v a b * omegaAt z u a c) • (X * Y - Y * X)
      + (omegaAt z u a b * omegaAt z v b c - omegaAt z v a b * omegaAt z u b c) • (X * Z - Z * X)
      + (omegaAt z u a c * omegaAt z v b c - omegaAt z v a c * omegaAt z u b c) •
          (Y * Z - Z * Y) := by
    unfold orbit tri term
    rw [omegaAt_symm z u a b, omegaAt_symm z v a b, omegaAt_symm z u a c, omegaAt_symm z v a c,
      omegaAt_symm z u b c, omegaAt_symm z v b c, hsym b a, hsym c a, hsym c b]
    module
  have expand : orbit M z u v a b c =
      ((omegaAt z u a b * omegaAt z v a c - omegaAt z v a b * omegaAt z u a c)
        - (omegaAt z u a b * omegaAt z v b c - omegaAt z v a b * omegaAt z u b c)
        + (omegaAt z u a c * omegaAt z v b c - omegaAt z v a c * omegaAt z u b c)) •
      (X * Y - Y * X) := by
    rw [expand0, hXZ, hYZ]; module
  rw [expand, hA, zero_smul]

/-- **Flatness for every `n`.** For symmetric residues satisfying the infinitesimal pure
braid relations, `(ω ∧ ω)(u, v) = 0` at every configuration with unit pairwise differences,
for all tangent vectors `u, v`, whenever `2` and `3` are units in `k`. -/
theorem curvature_zero_of_isFlat (h2 : IsUnit (2 : k)) (h3 : IsUnit (3 : k))
    (hsym : ∀ i j, M i j = M j i)
    (hM : IsFlatLogConnection M) (hz : UnitDistinct z) :
    omegaWedgeOmega M z u v = 0 := by
  rw [omegaWedgeOmega_eq_tri z u v hsym hM h2]
  set S := ∑ a, ∑ b, ∑ c, tri M z u v a b c with hS
  -- `S` is invariant under the six coordinate permutations
  have sw12 : ∀ g : Fin n → Fin n → Fin n → A,
      ∑ a, ∑ b, ∑ c, g b a c = ∑ a, ∑ b, ∑ c, g a b c := fun g => Finset.sum_comm
  have sw23 : ∀ g : Fin n → Fin n → Fin n → A,
      ∑ a, ∑ b, ∑ c, g a c b = ∑ a, ∑ b, ∑ c, g a b c :=
    fun g => Finset.sum_congr rfl fun a _ => Finset.sum_comm
  have p1 : ∑ a, ∑ b, ∑ c, tri M z u v a c b = S := sw23 (tri M z u v)
  have p2 : ∑ a, ∑ b, ∑ c, tri M z u v b a c = S := sw12 (tri M z u v)
  have p3 : ∑ a, ∑ b, ∑ c, tri M z u v b c a = S :=
    (sw12 fun x y w => tri M z u v x w y).trans p1
  have p4 : ∑ a, ∑ b, ∑ c, tri M z u v c a b = S :=
    (sw23 fun x y w => tri M z u v y x w).trans p2
  have p5 : ∑ a, ∑ b, ∑ c, tri M z u v c b a = S :=
    (sw23 fun x y w => tri M z u v y w x).trans p3
  have h6 : (6 : k) • S = 0 := by
    have : ∑ a, ∑ b, ∑ c, orbit M z u v a b c = 0 := by
      simp [orbit_zero z u v hsym hM hz]
    simp only [orbit, Finset.sum_add_distrib, p1, p2, p3, p4, p5] at this
    rw [← this]; module
  have h6u : IsUnit (6 : k) := by rw [show (6 : k) = 2 * 3 by norm_num]; exact h2.mul h3
  exact smul_eq_zero_of_isUnit h6u h6

/-! ### The Euler (radial) direction, for Bridge B

Along the Euler field `E = Σ z_i ∂_i` (tangent vector `u = z`) every `ω_{ij}` with `i ≠ j`
equals `1`, so `ι_E ω = Σ_{i<j} M_{ij}` is a **constant** element of `A`. Flatness then makes
it commute with `ω(u)` for every tangent vector `u`: the radial component of the connection
splits off as a central (parallel) term. Over `ℂ` the rotation field `i·E` (the Reeb field of
the link of the configuration space) gives `ι_{iE} ω = i·Σ_{i<j} M_{ij}` by linearity in the
tangent vector (`connForm_smul`). Translations `Σ ∂_i` contract to `0` (`connForm_translation`).
-/

theorem omegaAt_euler (z : Fin n → k) (hz : UnitDistinct z) (i j : Fin n) :
    omegaAt z z i j = if i = j then 0 else 1 := by
  split_ifs with h
  · subst h; simp
  · exact Ring.mul_inverse_cancel _ (hz i j h)

theorem connForm_smul (M : Fin n → Fin n → A) (z u : Fin n → k) (c : k) :
    connForm M z (c • u) = c • connForm M z u := by
  unfold connForm omegaAt
  rw [Finset.smul_sum]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [smul_smul]; congr 1
  simp only [Pi.smul_apply, smul_eq_mul]; ring

theorem connForm_translation (M : Fin n → Fin n → A) (z : Fin n → k) :
    connForm M z (fun _ : Fin n => (1 : k)) = 0 := by
  simp [connForm, omegaAt]

/-- `ι_E ω = ½ Σ_{i ≠ j} M_{ij}`, independent of the point `z`. -/
theorem connForm_euler (M : Fin n → Fin n → A) (z : Fin n → k) (hz : UnitDistinct z) :
    connForm M z z = ∑ p : Fin n × Fin n,
      (if p.1 = p.2 then (0 : k) else Ring.inverse (2 : k)) • M p.1 p.2 := by
  unfold connForm
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [omegaAt_euler z hz]; split_ifs <;> simp

/-- **The radial component is central for the connection.** For a flat logarithmic
connection, `ι_E ω` commutes with `ω(u)` for every tangent vector `u`. -/
theorem euler_commute (h2 : IsUnit (2 : k)) (h3 : IsUnit (3 : k)) {M : Fin n → Fin n → A}
    (hsym : ∀ i j, M i j = M j i) (hM : IsFlatLogConnection M) (z : Fin n → k)
    (hz : UnitDistinct z) (u : Fin n → k) :
    Commute (connForm M z u) (connForm M z z) :=
  sub_eq_zero.1 (curvature_zero_of_isFlat z u z h2 h3 hsym hM hz)

/-! ### The transverse part

`ω` is additive in the tangent vector, kills translations, and is homogeneous of degree `−1`
in the base point. So on the quotient of the tangent space by `span{T, E}` (translations and
the Euler field) the transverse part `ω(u) mod k·ι_E ω` is well defined: shifting `u` by
`a·E + b·T` shifts `ω(u)` by `a·ι_E ω` only (`connForm_add_euler_translation`). -/

theorem connForm_add (M : Fin n → Fin n → A) (z u w : Fin n → k) :
    connForm M z (u + w) = connForm M z u + connForm M z w := by
  unfold connForm omegaAt
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [← add_smul]; congr 1
  simp only [Pi.add_apply]; ring

theorem connForm_add_euler_translation (M : Fin n → Fin n → A) (z u : Fin n → k) (a b : k) :
    connForm M z (u + a • z + b • (fun _ : Fin n => (1 : k))) =
      connForm M z u + a • connForm M z z := by
  rw [connForm_add, connForm_add, connForm_smul, connForm_smul, connForm_translation, smul_zero,
    add_zero]

/-- Homogeneity: `ω` at the dilated point `c·z` is `c⁻¹ ω` at `z`, for unit `c`. -/
theorem connForm_dilate (M : Fin n → Fin n → A) (z u : Fin n → k) {c : k} (hc : IsUnit c) :
    connForm M (c • z) u = Ring.inverse c • connForm M z u := by
  unfold connForm omegaAt
  rw [Finset.smul_sum]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [smul_smul]; congr 1
  simp only [Pi.smul_apply, smul_eq_mul]
  rw [← mul_sub, ring_inverse_mul_right_of_isUnit hc]; ring

/-- Translation invariance in the base point. -/
theorem connForm_shift (M : Fin n → Fin n → A) (z u : Fin n → k) (b : k) :
    connForm M (z + b • (fun _ : Fin n => (1 : k))) u = connForm M z u := by
  simp [connForm, omegaAt]

end PartII

/-! ## Part III — zero curvature ⇒ relations, for every `n`

The converse of Part II, so that flatness and the relations are **equivalent** for every `n`
(the content block proves this at `n = 3` only). The argument is purely algebraic: `ω(e_i)` is
the residue sum `Σ_b (z_i − z_b)⁻¹ M_{ib}` (`connForm_single`), and moving a single point `z_m`
turns `[ω(e_i), ω(e_j)] = 0` into a rational function of one variable with simple poles. Clearing
denominators and Lagrange interpolation at three fresh integer points (`pole_two`; `pole_one` for
one pole) isolates each pole coefficient. The pole at `z_m = z_i` gives `first_residue`; moving a
fourth point `z_{m'}` inside it gives `disjoint_commute`; and with those, `first_residue`
collapses to `[M_{ab}, M_{ac} + M_{bc}] = 0`. Configurations are sampled at `i ↦ (f i : k)` for
injective `f : Fin n → ℕ`, so only unit positive naturals `∀ m ≠ 0, IsUnit (m : k)` are used. No
limits, no analysis.
-/

section Converse

variable {k : Type*} [CommRing k] {A : Type*} [Ring A] [Algebra k A] {n : ℕ}

/-- A function of `s` of the form `K₀ + (a − s)⁻¹ K₁` vanishing at two points with
unit differences has `K₁ = 0`. -/
theorem pole_one {a s₁ s₂ : k} {K₀ K₁ : A}
    (h12 : IsUnit (s₁ - s₂)) (h1a : IsUnit (a - s₁)) (h2a : IsUnit (a - s₂))
    (e1 : K₀ + Ring.inverse (a - s₁) • K₁ = 0)
    (e2 : K₀ + Ring.inverse (a - s₂) • K₁ = 0) : K₁ = 0 := by
  have hsub : (Ring.inverse (a - s₁) - Ring.inverse (a - s₂)) • K₁ = 0 := by
    rw [sub_smul]; linear_combination (norm := module) e1 - e2
  have hmul := congrArg (((a - s₁) * (a - s₂)) • ·) hsub
  simp only [smul_smul, smul_zero] at hmul
  have hcoeff : (a - s₁) * (a - s₂) * (Ring.inverse (a - s₁) - Ring.inverse (a - s₂)) =
      s₁ - s₂ := by
    have c1 : (a - s₁) * Ring.inverse (a - s₁) = 1 := Ring.mul_inverse_cancel _ h1a
    have c2 : (a - s₂) * Ring.inverse (a - s₂) = 1 := Ring.mul_inverse_cancel _ h2a
    linear_combination (a - s₂) * c1 - (a - s₁) * c2
  rw [hcoeff] at hmul
  exact smul_eq_zero_of_isUnit h12 hmul

/-- A function of `s` of the form `K₀ + (a − s)⁻¹ K₁ + (b − s)⁻¹ K₂`, with unit differences,
vanishing at three points off `{a, b}` has `K₁ = 0`. -/
theorem pole_two {a b s₁ s₂ s₃ : k} {K₀ K₁ K₂ : A}
    (hab : IsUnit (b - a)) (h12 : IsUnit (s₁ - s₂)) (h13 : IsUnit (s₁ - s₃))
    (h23 : IsUnit (s₂ - s₃)) (h1a : IsUnit (a - s₁)) (h2a : IsUnit (a - s₂))
    (h3a : IsUnit (a - s₃)) (h1b : IsUnit (b - s₁)) (h2b : IsUnit (b - s₂))
    (h3b : IsUnit (b - s₃))
    (e1 : K₀ + Ring.inverse (a - s₁) • K₁ + Ring.inverse (b - s₁) • K₂ = 0)
    (e2 : K₀ + Ring.inverse (a - s₂) • K₁ + Ring.inverse (b - s₂) • K₂ = 0)
    (e3 : K₀ + Ring.inverse (a - s₃) • K₁ + Ring.inverse (b - s₃) • K₂ = 0) : K₁ = 0 := by
  -- clear denominators: q(s) = (a−s)(b−s)K₀ + (b−s)K₁ + (a−s)K₂ vanishes at s₁, s₂, s₃
  have q : ∀ s : k, IsUnit (a - s) → IsUnit (b - s) →
      K₀ + Ring.inverse (a - s) • K₁ + Ring.inverse (b - s) • K₂ = 0 →
      ((a - s) * (b - s)) • K₀ + (b - s) • K₁ + (a - s) • K₂ = 0 := by
    intro s ha hb e
    have := congrArg (fun x => ((a - s) * (b - s)) • x) e
    simp only [smul_add, smul_smul, smul_zero] at this
    have c1 : (a - s) * (b - s) * Ring.inverse (a - s) = b - s := by
      linear_combination (b - s) * Ring.mul_inverse_cancel _ ha
    have c2 : (a - s) * (b - s) * Ring.inverse (b - s) = a - s := by
      linear_combination (a - s) * Ring.mul_inverse_cancel _ hb
    rwa [c1, c2] at this
  have q1 := q _ h1a h1b e1
  have q2 := q _ h2a h2b e2
  have q3 := q _ h3a h3b e3
  -- Lagrange: D · q(a) = Σ N_r(a) q(s_r), and q(a) = (b − a) K₁
  have key : ((s₁ - s₂) * (s₁ - s₃) * (s₂ - s₃) * (b - a)) • K₁ = 0 := by
    linear_combination (norm := module)
      ((a - s₂) * (a - s₃) * (s₂ - s₃)) • q1 - ((a - s₁) * (a - s₃) * (s₁ - s₃)) • q2 +
        ((a - s₁) * (a - s₂) * (s₁ - s₂)) • q3
  have hD : IsUnit ((s₁ - s₂) * (s₁ - s₃) * (s₂ - s₃) * (b - a)) :=
    ((h12.mul h13).mul h23).mul hab
  exact smul_eq_zero_of_isUnit hD key

/-- `ω(e_a) = Σ_b (z_a − z_b)⁻¹ M_{ab}`: the residue sum at the point `a`. -/
noncomputable def resid (M : Fin n → Fin n → A) (z : Fin n → k) (a : Fin n) : A :=
  ∑ b, Ring.inverse (z a - z b) • M a b

theorem connForm_single (h2 : IsUnit (2 : k)) {M : Fin n → Fin n → A}
    (hsym : ∀ i j, M i j = M j i) (z : Fin n → k) (a : Fin n) :
    connForm M z (Pi.single a 1) = resid M z a := by
  unfold connForm resid omegaAt
  rw [Fintype.sum_prod_type]
  simp only [Pi.single_apply, sub_mul, mul_sub, sub_smul, Finset.sum_sub_distrib, ite_mul,
    zero_mul, one_mul, mul_ite, mul_zero, ite_smul, zero_smul, Finset.sum_ite_eq',
    Finset.mem_univ, if_true]
  rw [Finset.sum_eq_single a (fun b _ hb => by simp [hb]) (by simp)]
  simp only [if_true, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [hsym b a, ← neg_sub (z a) (z b), ring_inverse_neg, mul_neg, neg_smul, sub_neg_eq_add,
    ← add_smul]
  congr 1
  rw [← add_mul, ← two_mul, Ring.mul_inverse_cancel _ h2, one_mul]

theorem sum_split (f : Fin n → A) (m : Fin n) :
    ∑ b, f b = f m + ∑ b, if b = m then 0 else f b := by
  have : ∀ b, f b = (if b = m then f b else 0) + (if b = m then 0 else f b) := by
    intro b; split_ifs <;> simp
  conv_lhs => rw [Finset.sum_congr rfl fun b _ => this b]
  rw [Finset.sum_add_distrib, Finset.sum_ite_eq']; simp

private lemma isUnit_natCast_sub {R : Type*} [CommRing R]
    (hnat : ∀ m : ℕ, m ≠ 0 → IsUnit (m : R)) {p q : ℕ} (hpq : p ≠ q) :
    IsUnit ((p : R) - (q : R)) := by
  rcases lt_or_gt_of_ne hpq with h | h
  · have hpos : q - p ≠ 0 := by omega
    have hsub : (p : R) - (q : R) = -((q - p : ℕ) : R) := by
      rw [Nat.cast_sub h.le]; ring
    rw [hsub]
    exact (hnat (q - p) hpos).neg
  · have hpos : p - q ≠ 0 := by omega
    have hsub : (p : R) - (q : R) = ((p - q : ℕ) : R) := (Nat.cast_sub h.le).symm
    rw [hsub]
    exact hnat (p - q) hpos

private lemma unitDistinct_of_nat_injective {R : Type*} [CommRing R]
    (hnat : ∀ m : ℕ, m ≠ 0 → IsUnit (m : R)) {f : Fin n → ℕ} (hf : Function.Injective f) :
    UnitDistinct (fun i => (f i : R)) :=
  fun _ _ hij => isUnit_natCast_sub hnat (hf.ne hij)

private lemma nat_update_injective {f : Fin n → ℕ} (hf : Function.Injective f) {s : ℕ}
    (hs : ∀ b, f b < s) (m : Fin n) : Function.Injective (Function.update f m s) := by
  intro a b h
  by_cases ha : a = m <;> by_cases hb : b = m
  · rw [ha, hb]
  · rw [ha, Function.update_self, Function.update_of_ne hb] at h; exact absurd h.symm (hs b).ne
  · rw [hb, Function.update_self, Function.update_of_ne ha] at h; exact absurd h (hs a).ne
  · rw [Function.update_of_ne ha, Function.update_of_ne hb] at h; exact hf h

/-- `ω(e_a)` with the term at `m` removed. -/
noncomputable def residOff (M : Fin n → Fin n → A) (z : Fin n → k) (a m : Fin n) : A :=
  ∑ b, (if b = m then (0 : k) else Ring.inverse (z a - z b)) • M a b

theorem resid_update {M : Fin n → Fin n → A} (z : Fin n → k) {a m : Fin n} (ham : a ≠ m)
    (s : k) :
    resid M (Function.update z m s) a = residOff M z a m + Ring.inverse (z a - s) • M a m := by
  unfold resid residOff
  rw [sum_split _ m, add_comm, Function.update_self, Function.update_of_ne ham]
  congr 1
  refine Finset.sum_congr rfl fun b _ => ?_
  split_ifs with hb
  · simp
  · rw [Function.update_of_ne hb]

/-- **First residue.** If `[ω(e_i), ω(e_j)] = 0` on all unit-distinct configurations, then for
every integer-sampled configuration `z = (f · : k)` and `m ∉ {i, j}`, the coefficient of the pole
at `z_m = z_i` vanishes:
`[M_{im}, ω(e_j) − (pole at m)] + (z_j − z_i)⁻¹ [M_{im}, M_{jm}] = 0`. -/
theorem first_residue (hnat : ∀ m : ℕ, m ≠ 0 → IsUnit (m : k)) {M : Fin n → Fin n → A}
    (hR : ∀ z : Fin n → k, UnitDistinct z → ∀ a b,
      resid M z a * resid M z b = resid M z b * resid M z a)
    {i j m : Fin n} (hij : i ≠ j) (him : i ≠ m) (hjm : j ≠ m) (f : Fin n → ℕ)
    (hf : Function.Injective f) :
    M i m * residOff M (fun t => (f t : k)) j m - residOff M (fun t => (f t : k)) j m * M i m +
      Ring.inverse ((f j : k) - (f i : k)) • (M i m * M j m - M j m * M i m) = 0 := by
  set z : Fin n → k := fun t => (f t : k)
  set Xi := residOff M z i m
  set Xj := residOff M z j m
  set P := M i m
  set Q := M j m
  have hji : IsUnit (z j - z i) := isUnit_natCast_sub hnat (hf.ne hij.symm)
  -- the identity at a fresh integer value `s > sup f` of `z_m`
  have hs : ∀ s : ℕ, (∀ b, f b < s) →
      (Xi * Xj - Xj * Xi) + Ring.inverse (z i - (s : k)) • (P * Xj - Xj * P +
        Ring.inverse (z j - z i) • (P * Q - Q * P)) +
        Ring.inverse (z j - (s : k)) • (Xi * Q - Q * Xi -
          Ring.inverse (z j - z i) • (P * Q - Q * P)) = 0 := by
    intro s hsT
    have hupd_eq : Function.update z m (s : k) = fun t => ((Function.update f m s t : ℕ) : k) := by
      ext t; by_cases ht : t = m <;> simp [ht, z]
    have hupd : UnitDistinct (Function.update z m (s : k)) := by
      rw [hupd_eq]
      exact unitDistinct_of_nat_injective hnat (nat_update_injective hf hsT m)
    have h := hR _ hupd i j
    rw [resid_update z him, resid_update z hjm, ← sub_eq_zero] at h
    have his : IsUnit (z i - (s : k)) := isUnit_natCast_sub hnat (hsT i).ne
    have hjs : IsUnit (z j - (s : k)) := isUnit_natCast_sub hnat (hsT j).ne
    have hαβ : Ring.inverse (z i - (s : k)) * Ring.inverse (z j - (s : k)) =
        Ring.inverse (z j - z i) * Ring.inverse (z i - (s : k)) -
        Ring.inverse (z j - z i) * Ring.inverse (z j - (s : k)) := by
      linear_combination
        (-(Ring.inverse (z j - z i) * Ring.inverse (z j - (s : k)))) *
          Ring.mul_inverse_cancel _ his
        + (Ring.inverse (z j - z i) * Ring.inverse (z i - (s : k))) *
          Ring.mul_inverse_cancel _ hjs
        - (Ring.inverse (z i - (s : k)) * Ring.inverse (z j - (s : k))) *
          Ring.mul_inverse_cancel _ hji
    rw [← h]
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, smul_smul, smul_add, smul_sub,
      hαβ, mul_comm (Ring.inverse (z j - (s : k))) (Ring.inverse (z i - (s : k)))]
    module
  -- three fresh integer values strictly above `sup f`
  set N : ℕ := Finset.univ.sup f + 1
  have hN0 : ∀ b, f b < N := fun b =>
    Nat.lt_succ_of_le (Finset.le_sup (f := f) (Finset.mem_univ b))
  have hN1 : ∀ b, f b < N + 1 := fun b => lt_trans (hN0 b) (Nat.lt_succ_self N)
  have hN2 : ∀ b, f b < N + 2 := fun b => lt_trans (hN1 b) (Nat.lt_succ_self (N + 1))
  exact pole_two hji
    (isUnit_natCast_sub hnat (by omega : N ≠ N + 1))
    (isUnit_natCast_sub hnat (by omega : N ≠ N + 2))
    (isUnit_natCast_sub hnat (by omega : N + 1 ≠ N + 2))
    (isUnit_natCast_sub hnat (hN0 i).ne)
    (isUnit_natCast_sub hnat (hN1 i).ne)
    (isUnit_natCast_sub hnat (hN2 i).ne)
    (isUnit_natCast_sub hnat (hN0 j).ne)
    (isUnit_natCast_sub hnat (hN1 j).ne)
    (isUnit_natCast_sub hnat (hN2 j).ne)
    (hs N hN0) (hs (N + 1) hN1) (hs (N + 2) hN2)

theorem residOff_update {M : Fin n → Fin n → A} (z : Fin n → k) {j m m' : Fin n} (hjm' : j ≠ m')
    (hmm' : m ≠ m') (s : k) :
    residOff M (Function.update z m' s) j m =
      (∑ b, (if b = m' then (0 : A) else
        (if b = m then (0 : k) else Ring.inverse (z j - z b)) • M j b)) +
        Ring.inverse (z j - s) • M j m' := by
  unfold residOff
  rw [sum_split _ m', add_comm, if_neg hmm'.symm, Function.update_self,
    Function.update_of_ne hjm']
  congr 1
  refine Finset.sum_congr rfl fun b _ => ?_
  split_ifs with h1 h2 <;> simp_all [Function.update_of_ne]

/-- **Second residue: disjoint commutators vanish.** -/
theorem disjoint_commute (hnat : ∀ m : ℕ, m ≠ 0 → IsUnit (m : k)) {M : Fin n → Fin n → A}
    (hR : ∀ z : Fin n → k, UnitDistinct z → ∀ a b,
      resid M z a * resid M z b = resid M z b * resid M z a)
    {i j m m' : Fin n} (hij : i ≠ j) (him : i ≠ m) (hjm : j ≠ m) (him' : i ≠ m') (hjm' : j ≠ m')
    (hmm' : m ≠ m') : M i m * M j m' = M j m' * M i m := by
  set f : Fin n → ℕ := fun t => (t : ℕ)
  set z : Fin n → k := fun t => (f t : k)
  have hf : Function.Injective f := Fin.val_injective
  obtain ⟨R2, hR2⟩ : ∃ R2 : A, R2 = ∑ b, (if b = m' then (0 : A) else
      (if b = m then (0 : k) else Ring.inverse (z j - z b)) • M j b) := ⟨_, rfl⟩
  have hs : ∀ s : ℕ, (∀ b, f b < s) →
      (M i m * R2 - R2 * M i m + Ring.inverse (z j - z i) • (M i m * M j m - M j m * M i m)) +
        Ring.inverse (z j - (s : k)) • (M i m * M j m' - M j m' * M i m) = 0 := by
    intro s hsT
    have h := first_residue hnat hR hij him hjm (Function.update f m' s)
      (nat_update_injective hf hsT m')
    have hupd_eq : (fun t => ((Function.update f m' s t : ℕ) : k)) = Function.update z m' (s : k) := by
      ext t; by_cases ht : t = m' <;> simp [ht, z]
    rw [hupd_eq, residOff_update z hjm' hmm', Function.update_of_ne hjm',
      Function.update_of_ne him', ← hR2] at h
    rw [← h]
    simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm]
    module
  set N : ℕ := Finset.univ.sup f + 1
  have hN0 : ∀ b, f b < N := fun b =>
    Nat.lt_succ_of_le (Finset.le_sup (f := f) (Finset.mem_univ b))
  have hN1 : ∀ b, f b < N + 1 := fun b => lt_trans (hN0 b) (Nat.lt_succ_self N)
  exact sub_eq_zero.1 (pole_one
    (isUnit_natCast_sub hnat (by omega : N ≠ N + 1))
    (isUnit_natCast_sub hnat (hN0 j).ne)
    (isUnit_natCast_sub hnat (hN1 j).ne)
    (hs N hN0) (hs (N + 1) hN1))

/-- **Flat ⇒ relations, every `n`.** If `ω ∧ ω = 0` at every unit-distinct configuration
for all tangent vectors, the residues satisfy the infinitesimal pure braid relations. The
diagonal residues `M_{ii}` never enter `ω` (`ω_{ii} = 0`), so they are unconstrained by
curvature; the relations that mention them hold when they are central (`hdiag`). -/
theorem isFlat_of_curvature_zero (hnat : ∀ m : ℕ, m ≠ 0 → IsUnit (m : k)) {M : Fin n → Fin n → A}
    (hsym : ∀ i j, M i j = M j i) (hdiag : ∀ i a b, M i i * M a b = M a b * M i i)
    (hF : ∀ z : Fin n → k, UnitDistinct z → ∀ u v, omegaWedgeOmega M z u v = 0) :
    IsFlatLogConnection M := by
  have h2 : IsUnit (2 : k) := hnat 2 (by decide)
  have hR : ∀ z : Fin n → k, UnitDistinct z → ∀ a b,
      resid M z a * resid M z b = resid M z b * resid M z a := by
    intro z hz a b
    have h := hF z hz (Pi.single a 1) (Pi.single b 1)
    rw [omegaWedgeOmega, connForm_single h2 hsym, connForm_single h2 hsym] at h
    exact sub_eq_zero.1 h
  refine ⟨fun i j l m hil him hjl hjm => ?_, fun a b c hab hac hbc => ?_⟩
  · by_cases hij : i = j
    · subst hij; exact hdiag i l m
    by_cases hlm : l = m
    · subst hlm; exact (hdiag l i j).symm
    exact disjoint_commute hnat hR hil hij (Ne.symm hjl) him hlm hjm
  · -- `[M_ab, M_ac + M_bc] = 0` from the first residue at `(i, m, j) = (a, b, c)`
    set f : Fin n → ℕ := fun t => (t : ℕ)
    set z : Fin n → k := fun t => (f t : k)
    have hf : Function.Injective f := Fin.val_injective
    have h := first_residue hnat hR hac hab (Ne.symm hbc) f hf
    have hX : M a b * residOff M z c b - residOff M z c b * M a b =
        Ring.inverse (z c - z a) • (M a b * M c a - M c a * M a b) := by
      unfold residOff
      rw [Finset.mul_sum, Finset.sum_mul, ← Finset.sum_sub_distrib,
        Finset.sum_eq_single a]
      · rw [if_neg hab.symm.symm, mul_smul_comm, smul_mul_assoc, smul_sub]
      · intro d _ hda
        by_cases hdb : d = b
        · simp [hdb]
        by_cases hdc : d = c
        · simp [hdc]
        rw [if_neg hdb, mul_smul_comm, smul_mul_assoc, ← smul_sub,
          disjoint_commute hnat hR hac hab (Ne.symm hbc) (Ne.symm hda) (Ne.symm hdc) (Ne.symm hdb),
          sub_self, smul_zero]
      · simp
    rw [hX, ← smul_add] at h
    have hca : IsUnit (z c - z a) := isUnit_natCast_sub hnat (hf.ne hac.symm)
    have hca_inv : IsUnit (Ring.inverse (z c - z a)) :=
      isUnit_iff_exists_inv.mpr ⟨z c - z a, Ring.inverse_mul_cancel _ hca⟩
    have h' := smul_eq_zero_of_isUnit hca_inv h
    rw [hsym c a, hsym c b] at h'
    rw [← sub_eq_zero, ← h']
    noncomm_ring

/-- **Flatness ⇔ the infinitesimal pure braid relations, for every `n`.** For symmetric residues
whose diagonal entries are central, `ω ∧ ω = 0` on all unit-distinct configurations iff the
residues satisfy the relations. -/
theorem curvature_zero_iff_isFlat (hnat : ∀ m : ℕ, m ≠ 0 → IsUnit (m : k)) {M : Fin n → Fin n → A}
    (hsym : ∀ i j, M i j = M j i) (hdiag : ∀ i a b, M i i * M a b = M a b * M i i) :
    (∀ z : Fin n → k, UnitDistinct z → ∀ u v, omegaWedgeOmega M z u v = 0) ↔
      IsFlatLogConnection M :=
  ⟨isFlat_of_curvature_zero hnat hsym hdiag,
    fun hM z hz u v => curvature_zero_of_isFlat z u v (hnat 2 (by decide)) (hnat 3 (by decide))
      hsym hM hz⟩

end Converse

/-! ## Part I + Part II -/

/-- **Every KZ-type connection is flat, for every `n`.** For a Lie algebra `L` over a commutative
ring `k` with `2, 3 ∈ kˣ`, an invariant symmetric `Ω ∈ L ⊗ L`, and slot representations `ρ`, the
connection `ω = Σ_{i<j} Ω_{ij} d log(z_i − z_j)` has `ω ∧ ω = 0` on unit-distinct configurations. -/
theorem casimir_curvature_zero {k : Type*} [CommRing k] (h2 : IsUnit (2 : k)) (h3 : IsUnit (3 : k))
    {L : Type*} [LieRing L] [LieAlgebra k L] {A : Type*} [Ring A] [Algebra k A] {n : ℕ}
    (S : SlotReps k L A n) {Ω : L ⊗[k] L} (hΩ : IsInvariant Ω)
    (hsym : ∀ i j, S.omega Ω i j = S.omega Ω j i)
    (z : Fin n → k) (hz : UnitDistinct z) (u v : Fin n → k) :
    omegaWedgeOmega (S.omega Ω) z u v = 0 :=
  curvature_zero_of_isFlat z u v h2 h3 hsym (S.casimir_isFlat hΩ) hz

/-! ## The `𝔰𝔩₂` KZ residues, every `n`

The residues of the content block `def:kz-connection-sl2` are `s_{ij} − ½` in `k[S_n]`
(on `ℂ² ⊗ ℂ²` the split Casimir is the flip minus `½`). Their relations are
`QOU.Mass.KZConnectionSl2.kz_isFlat`; that file is a content-block sibling, not a library
module, so the two transposition identities are repeated here. With Part II this is the
general-`n` flatness the block's docstring leaves unformalised. Any representation of `S_n`
(in particular `S_n → End(V^{⊗n})` permuting factors) is an algebra map out of `k[S_n]` and
carries the zero curvature with it. -/

section KZsl2

open Equiv

variable {k : Type*} [CommRing k] {n : ℕ}

/-- The `𝔰𝔩₂` KZ residue `s_{ij} − ½` in `k[S_n]`. -/
noncomputable def kzResidue (i j : Fin n) : MonoidAlgebra k (Perm (Fin n)) :=
  MonoidAlgebra.of k (Perm (Fin n)) (swap i j) - algebraMap k _ (Ring.inverse (2 : k))

private lemma swap_mul_swap_eq {i j l : Fin n} (hil : i ≠ l) (hjl : j ≠ l) :
    swap i j * swap i l = swap j l * swap i j := by
  have h := swap_apply_apply (swap i j) i l
  rw [swap_apply_left, swap_apply_of_ne_of_ne hil.symm hjl.symm] at h
  rw [h, swap_inv, mul_assoc, mul_assoc, swap_mul_self, mul_one]

private lemma swap_mul_swap_eq' {i j l : Fin n} (hil : i ≠ l) (hjl : j ≠ l) :
    swap i j * swap j l = swap i l * swap i j := by
  have h := swap_apply_apply (swap i j) j l
  rw [swap_apply_right, swap_apply_of_ne_of_ne hil.symm hjl.symm] at h
  rw [h, swap_inv, mul_assoc, mul_assoc, swap_mul_self, mul_one]

private lemma swap_comm_disj {i j l m : Fin n} (hil : i ≠ l) (him : i ≠ m) (hjl : j ≠ l)
    (hjm : j ≠ m) : swap i j * swap l m = swap l m * swap i j := by
  have h := swap_apply_apply (swap i j) l m
  rw [swap_apply_of_ne_of_ne hil.symm hjl.symm, swap_apply_of_ne_of_ne him.symm hjm.symm] at h
  conv_rhs => rw [h]
  rw [swap_inv, mul_assoc, mul_assoc, swap_mul_self, mul_one]

private lemma commute_sub_central {X Y : MonoidAlgebra k (Perm (Fin n))} (h : Commute X Y)
    (a b : k) : Commute (X - algebraMap k _ a) (Y - algebraMap k _ b) :=
  (h.sub_right (Algebra.commute_algebraMap_right b X)).sub_left
    ((Algebra.commute_algebraMap_left a Y).sub_right (Algebra.commute_algebraMap_left a _))

theorem kzResidue_symm (i j : Fin n) : kzResidue (k := k) i j = kzResidue j i := by
  simp [kzResidue, swap_comm]

/-- The `𝔰𝔩₂` KZ residues satisfy the infinitesimal pure braid relations, every `n`. -/
theorem kzResidue_isFlat : IsFlatLogConnection (kzResidue (k := k) (n := n)) := by
  refine ⟨fun i j l m hil him hjl hjm => ?_, fun i j l hij hil hjl => ?_⟩
  · refine (commute_sub_central ?_ _ _).eq
    rw [Commute, SemiconjBy, ← map_mul, ← map_mul, swap_comm_disj hil him hjl hjm]
  · have hsum : kzResidue (k := k) i l + kzResidue j l =
        (MonoidAlgebra.of k (Perm (Fin n)) (swap i l) +
          MonoidAlgebra.of k (Perm (Fin n)) (swap j l)) -
          algebraMap k _ (Ring.inverse (2 : k) + Ring.inverse (2 : k)) := by
      simp only [kzResidue, map_add]; abel
    rw [hsum]
    refine (commute_sub_central ?_ _ _).eq
    rw [Commute, SemiconjBy, mul_add, add_mul, ← map_mul, ← map_mul, ← map_mul, ← map_mul,
      swap_mul_swap_eq hil hjl, swap_mul_swap_eq' hil hjl, add_comm]

/-- **The `𝔰𝔩₂` KZ connection is flat on `n` points, for every `n`.** -/
theorem kz_sl2_curvature_zero (h2 : IsUnit (2 : k)) (h3 : IsUnit (3 : k))
    (z : Fin n → k) (hz : UnitDistinct z) (u v : Fin n → k) :
    omegaWedgeOmega (kzResidue (k := k) (n := n)) z u v = 0 :=
  curvature_zero_of_isFlat z u v h2 h3 kzResidue_symm kzResidue_isFlat hz

end KZsl2

end QOU.Mass.InfinitesimalPureBraid
