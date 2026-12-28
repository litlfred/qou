/-
  Categorical linking operation Lk_R: ribbon-category dual of
  topological linking number.

  Companion: categorical-linking-operation.md
  Path: folio/quantum-observable-universe/mass-theory/

  `LinkingData` carries the substrate: the trace `τ`, the braiding as a unit
  `c : Aˣ`, the dual and the bar involution.  `LinkingData.lk` is the linking
  operation `Lk^{(k)}(a,b) = τ(c^k b) • a^*`.

  * Properties 1, 2 and the pre-trace half of 3: `lk_bilinear`, `lk_zero`,
    `preLk_add`.
  * Property 3 after the trace holds exactly for a scalar braiding:
    `postTraceMultiplicative_iff`.
  * Property 4 forces `A = R v`: `traceCutSymmetric_cyclic`; it fails on every
    Hecke algebra with at least two strands: `traceCutSymmetric_fails_hecke`.
  * Property 5 holds for bar-compatible traces: `lk_barCompatible`.

  Refs:
    [kassel1995] Kassel, "Quantum Groups," Springer 1995,
       §X (rigid monoidal categories), §XIV (ribbon-category braiding).
    [turaev2010quantum] Turaev, "Quantum Invariants of Knots
       and 3-Manifolds," de Gruyter 2010, §I (closed-braid
       invariants).
    [jones1987] Jones, Ann. Math. 126 (1987) — the Markov trace.
-/

import HeckeTemperleyLieb.OcneanuTraceAnyRing
import HeckeTemperleyLieb.HeckeRegularRep
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Algebra.Prod
import Mathlib.Algebra.Module.Basic
import Mathlib.LinearAlgebra.Prod
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace QOU.BraidsAndKnots

/-! ## Cyclicity of the Markov trace

`R` is a commutative ring, `q`, `qi` and `z` are any elements of `R`, and `H_{n+1}` is the Hecke algebra
with generators `σ_1, …, σ_n` and `σ_i² = (q - qi) σ_i + q qi`. `OcneanuTraceAnyRing.tr q qi z n` is the
Markov trace of `H_{n+1}` with parameter `z`: it is `1` on `1`, it is compatible with the inclusions, and
`tr (x σ_n) = z tr x` for `x ∈ H_n`. It exists over every commutative ring, and it is the only one
(`OcneanuTraceAnyRing.eq_ocneanuTrace`). The statements below are about this trace. -/

section MarkovTrace

open QOU.SchurWeyl

variable {R : Type*} [CommRing R] (q qi z : R) (n : ℕ)

/-- **The Markov trace is cyclic**: `tr (A B) = tr (B A)` on `H_{n+1}`, over every commutative ring and
    for every parameter `z`. So the Gram matrix `tr (b_i b_j)` of `prop:frobenius-gram-matrix` is
    symmetric. -/
-- Ref: [leitner2026] prop:frobenius-gram-matrix
-- Ref: [jones1987] DOI:10.2307/1971403 (the Markov trace of H_n)
theorem markov_trace_swap (A B : Hecke R q qi n) :
    OcneanuTraceAnyRing.tr q qi z n (A * B) = OcneanuTraceAnyRing.tr q qi z n (B * A) :=
  (OcneanuTraceAnyRing.ocneanuTraceFamily q qi z).tr_cyclic n A B

/-- **Three-factor rotation**: `tr (A B C) = tr (B C A)`. With `A = c^{k₁}`, `B = X`, `C = c^{k₂}` it reads
    `tr (c^{k₁} X c^{k₂}) = tr (X c^{k₂} c^{k₁})`, so the powers of the braiding come together under the
    trace. It does not give the post-trace half of property 3, which fails for some data
    (`postTraceMultiplicative_fails`). -/
-- Ref: [leitner2026] prop:frobenius-gram-matrix
theorem markov_trace_cyclic_three_factor (A B C : Hecke R q qi n) :
    OcneanuTraceAnyRing.tr q qi z n (A * B * C) = OcneanuTraceAnyRing.tr q qi z n (B * C * A) := by
  rw [mul_assoc]
  exact markov_trace_swap q qi z n A (B * C)

/-- **Cyclicity for a product of two factors**: `tr ((a b) c) = tr (c (a b))`. This does not give
    property 4 of `categorical-linking-operation.md`: that property is false even for bar-compatible
    traces (`traceCutSymmetric_fails`). -/
-- Ref: [leitner2026] prop:frobenius-gram-matrix
theorem trace_cut_cyclicity_step (a b c : Hecke R q qi n) :
    OcneanuTraceAnyRing.tr q qi z n (a * b * c) = OcneanuTraceAnyRing.tr q qi z n (c * (a * b)) :=
  markov_trace_swap q qi z n (a * b) c

end MarkovTrace

/-! ## The substrate the linking operation is defined over -/

/-- **The data the `.md`'s linking operation is built from.**  An
    `R`-algebra `A` (intended: the Frobenius–Hopf substrate, `H_n(q)`
    inside `End_R(V^{⊗n})`) together with

    * `tau` — the Frobenius trace `τ_R : A →ₗ[R] R`;
    * `c` — the braiding `c_{A,A}` as a **unit** of `A`, which is what
      makes the integer power `c^k` for `k : ℤ` (the linking index)
      available at all;
    * `dual` — the rigid dual `a ↦ a^*`, an `R`-linear map;
    * `bar` — the bar involution `ι` (the Hecke antipode
      `ι(σ_i) = σ_i^{-1}` at the substrate level).

    The structure only *names* the data; which of its inhabitants are
    the ribbon-categorical ones is not asserted here. -/
structure LinkingData (R : Type*) [CommRing R] (A : Type*) [Ring A] [Algebra R A] where
  /-- The Frobenius trace `τ_R : A →ₗ[R] R`. -/
  tau : A →ₗ[R] R
  /-- The braiding `c_{A,A}`, as a unit (so `c ^ (k : ℤ)` exists). -/
  c : Aˣ
  /-- The rigid dual `a ↦ a^*`. -/
  dual : A →ₗ[R] A
  /-- The bar involution `ι`. -/
  bar : A → A

namespace LinkingData

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- **The pre-trace morphism** `PreLk_R^{(k)}(a, b) := c_{A,A}^k ∘ (a ⊗ b)`
    of `categorical-linking-operation.md` §"Proof of Property 3". -/
def preLk (D : LinkingData R A) (k : ℤ) (a b : A) : A := ↑(D.c ^ k) * (a * b)

/-- **The categorical linking operation** `Lk_R^{(k)}(a, b)` of the `.md`:
    close the second component through the Frobenius trace after linking
    it to the first by `k` braidings, leaving the first as the free
    endomorphism `a^*`:

        Lk_R^{(k)}(a, b) = τ_R(c^k · b) · a^*.

    At `k = 0` this is the `.md`'s Property 2 verbatim
    (`Lk_R^{(0)}(a, b) = τ_R(b) · a^*`) — see `lk_zero`. -/
def lk (D : LinkingData R A) (k : ℤ) (a b : A) : A := D.tau (↑(D.c ^ k) * b) • D.dual a

end LinkingData

/-! ## Property 1 — bilinearity (PROVED, about `lk` itself)

The previous revision "proved" this as `∀ a b c : R, a*(b+c) = a*b+a*c`,
i.e. distributivity in the coefficient ring, which holds in every
`CommRing` and says nothing about any linking operation.  What follows is
the bilinearity of `lk`, discharged from `LinearMap.map_add` /
`LinearMap.map_smul` on `tau` and `dual`. -/

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- `Lk_R^{(k)}(−, b)` is additive. -/
-- Ref: [kassel1995] §XIV (R-linear rigid monoidal axioms)
-- Ref: [leitner2026] categorical-linking-operation.md §"Proof of Property 1"
theorem lk_add_left (D : LinkingData R A) (k : ℤ) (a a' b : A) :
    D.lk k (a + a') b = D.lk k a b + D.lk k a' b := by
  unfold LinkingData.lk
  rw [map_add, smul_add]

/-- `Lk_R^{(k)}(−, b)` is `R`-homogeneous. -/
theorem lk_smul_left (D : LinkingData R A) (k : ℤ) (r : R) (a b : A) :
    D.lk k (r • a) b = r • D.lk k a b := by
  unfold LinkingData.lk
  rw [map_smul, smul_comm]

/-- `Lk_R^{(k)}(a, −)` is additive. -/
theorem lk_add_right (D : LinkingData R A) (k : ℤ) (a b b' : A) :
    D.lk k a (b + b') = D.lk k a b + D.lk k a b' := by
  unfold LinkingData.lk
  rw [mul_add, map_add, add_smul]

/-- `Lk_R^{(k)}(a, −)` is `R`-homogeneous. -/
theorem lk_smul_right (D : LinkingData R A) (k : ℤ) (r : R) (a b : A) :
    D.lk k a (r • b) = r • D.lk k a b := by
  unfold LinkingData.lk
  rw [mul_smul_comm, map_smul, smul_assoc]

/-- **Property 1 (`.md`), proved: `Lk_R^{(k)}` is `R`-bilinear.** -/
theorem lk_bilinear (D : LinkingData R A) (k : ℤ) :
    (∀ a a' b : A, D.lk k (a + a') b = D.lk k a b + D.lk k a' b) ∧
    (∀ (r : R) (a b : A), D.lk k (r • a) b = r • D.lk k a b) ∧
    (∀ a b b' : A, D.lk k a (b + b') = D.lk k a b + D.lk k a b') ∧
    (∀ (r : R) (a b : A), D.lk k a (r • b) = r • D.lk k a b) :=
  ⟨lk_add_left D k, lk_smul_left D k, lk_add_right D k, lk_smul_right D k⟩

/-! ## Property 2 — reduction at `k = 0` (PROVED, about `lk` itself) -/

/-- **Property 2 (`.md`), proved:** `Lk_R^{(0)}(a, b) = τ_R(b) · a^*`.
    The previous revision "proved" this as `q ^ (0 : ℕ) = 1`. -/
-- Ref: [kassel1995] §X (rigid monoidal categories, coev/eval, duals)
-- Ref: [leitner2026] categorical-linking-operation.md §"Proof of Property 2"
theorem lk_zero (D : LinkingData R A) (a b : A) :
    D.lk 0 a b = D.tau b • D.dual a := by
  unfold LinkingData.lk
  rw [zpow_zero, Units.val_one, one_mul]

/-! ## Property 3 — multiplicativity in the linking index

The **pre-trace** half is proved here from the integer-power group law of
`c_{A,A}` in `Aˣ`; the **post-trace** half needs a substrate-specific
condition, `postTraceMultiplicative_iff` below. -/

/-- **Property 3, pre-trace half (PROVED):** additional linkings are
    pre-composition with `c_{A,A}`,
    `PreLk^{(k₁+k₂)}(a, b) = c^{k₂} · PreLk^{(k₁)}(a, b)`, by
    `zpow_add` in the group `Aˣ`. -/
-- Ref: [kassel1995] §X (integer-power group law in monoidal categories)
-- Ref: [leitner2026] categorical-linking-operation.md §"Proof of Property 3"
theorem preLk_add (D : LinkingData R A) (k₁ k₂ : ℤ) (a b : A) :
    D.preLk (k₁ + k₂) a b = ↑(D.c ^ k₂) * D.preLk k₁ a b := by
  unfold LinkingData.preLk
  rw [add_comm k₁ k₂, zpow_add, Units.val_mul, mul_assoc]

/-! ## Property 3 after the trace can fail

The data: `A = ℚ × ℚ` with the sum of the coordinates as trace and the
non-scalar braiding unit `c = (2, 3)`. -/

/-- Counterexample data over `ℚ × ℚ`: trace `(x, y) ↦ x + y`, braiding
    `c = (2, 3)`, dual and bar the identity. -/
def counterexampleData : LinkingData ℚ (ℚ × ℚ) where
  tau := LinearMap.fst ℚ ℚ ℚ + LinearMap.snd ℚ ℚ ℚ
  c := ⟨(2, 3), (2⁻¹, 3⁻¹), by norm_num [Prod.ext_iff], by norm_num [Prod.ext_iff]⟩
  dual := LinearMap.id
  bar := id

/-- **Property 3 after the trace fails** for `counterexampleData` at `k₁ = 0`,
    `k₂ = 1`, `a = (1,1)`, `b = (1,0)`: the left side is `(2, 2)` and the right
    side is `(2, 3)`. -/
theorem postTraceMultiplicative_fails :
    ¬ (∀ (k₁ k₂ : ℤ) (a b : ℚ × ℚ),
        counterexampleData.lk (k₁ + k₂) a b
          = ↑(counterexampleData.c ^ k₂) * counterexampleData.lk k₁ a b) := by
  intro h
  have := h 0 1 (1, 1) (1, 0)
  simp [LinkingData.lk, counterexampleData, Prod.ext_iff] at this

/-! ## Bar-compatible traces (definition of 2026-12-15) and Properties 4, 5

Owner card tap 17:28:37Z 2026-12-15, option "Bar-compatible spherical
trace": the trace condition that Properties 4 and 5 assume is named.
`BarCompatible D barR` says the bar involution `ι = D.bar` is
multiplicative, semilinear over the ring involution `barR`, inverts the
braiding at every power, and commutes with the trace and the dual.
Under it Property 5 is proved (`lk_barCompatible`).  Property 4 fails
for bar-compatible data (`traceCutSymmetric_fails`): `Lk^{(k)}(a,b)` is a
multiple of `a^*` and `ι(Lk^{(-k)}(b,a))` a multiple of `(ι b)^*`.  In the
algebra model there is no left/right trace distinction, so sphericity
adds nothing and cannot repair it. -/

/-- **Bar compatibility of linking data** (definition, 2026-12-15). -/
structure BarCompatible {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    (D : LinkingData R A) (barR : R →+* R) : Prop where
  /-- `ι(r • x) = r̄ • ι(x)`. -/
  bar_smul : ∀ (r : R) (x : A), D.bar (r • x) = barR r • D.bar x
  /-- `ι(x y) = ι(x) ι(y)`. -/
  bar_mul : ∀ x y : A, D.bar (x * y) = D.bar x * D.bar y
  /-- `ι(c^k) = c^{-k}` for every integer `k`. -/
  bar_czpow : ∀ k : ℤ, D.bar ↑(D.c ^ k) = ↑(D.c ^ (-k))
  /-- `τ ∘ ι = ι ∘ τ`, with `ι` acting on `R` as `barR`. -/
  tau_bar : ∀ x : A, D.tau (D.bar x) = barR (D.tau x)
  /-- `ι(x^*) = (ι x)^*`. -/
  dual_bar : ∀ x : A, D.bar (D.dual x) = D.dual (D.bar x)

/-- **Property 5 (PROVED under bar compatibility):**
    `ι(Lk^{(k)}(a,b)) = Lk^{(-k)}(ι a, ι b)`. -/
theorem lk_barCompatible {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    {D : LinkingData R A} {barR : R →+* R} (h : BarCompatible D barR)
    (k : ℤ) (a b : A) :
    D.bar (D.lk k a b) = D.lk (-k) (D.bar a) (D.bar b) := by
  unfold LinkingData.lk
  rw [h.bar_smul, ← h.tau_bar, h.bar_mul, h.bar_czpow, h.dual_bar]

/-- Bar-compatible data over `ℤ`: `A = ℤ × ℤ`, trace `(x, y) ↦ x + y`,
    braiding `1`, dual and bar the identity. -/
def traceCutData : LinkingData ℤ (ℤ × ℤ) where
  tau := LinearMap.fst ℤ ℤ ℤ + LinearMap.snd ℤ ℤ ℤ
  c := 1
  dual := LinearMap.id
  bar := id

/-- `traceCutData` is bar-compatible, with the identity ring involution. -/
theorem traceCutData_barCompatible : BarCompatible traceCutData (RingHom.id ℤ) where
  bar_smul := fun _ _ => rfl
  bar_mul := fun _ _ => rfl
  bar_czpow := fun k => by simp [traceCutData]
  tau_bar := fun _ => rfl
  dual_bar := fun _ => rfl

/-- **Property 4 is false for bar-compatible data:** at `k = 0`,
    `a = (1, 0)`, `b = (0, 1)`, the left side `Lk^{(0)}(a,b) = τ(b) • a`
    is `(1, 0)` and the right side `ι(Lk^{(0)}(b,a)) = τ(a) • b` is `(0, 1)`. -/
theorem traceCutSymmetric_fails :
    ¬ (∀ (k : ℤ) (a b : ℤ × ℤ),
        traceCutData.lk k a b = traceCutData.bar (traceCutData.lk (-k) b a)) := by
  intro h
  have := h 0 (1, 0) (0, 1)
  simp [LinkingData.lk, traceCutData, Prod.ext_iff] at this

/-! ## When properties 3 and 4 hold -/

/-- **Property 3 after the trace holds exactly when the braiding is a scalar.** The trace takes the
value `1` somewhere and the dual fixes `1`. Then `Lk^{(k₁+k₂)}(a,b) = c^{k₂} Lk^{(k₁)}(a,b)` for all
`k₁, k₂, a, b` if and only if `c` is a unit of the coefficient ring. -/
-- Ref: [leitner2026] prop:categorical-linking-operation
theorem postTraceMultiplicative_iff (D : LinkingData R A) (h1 : D.dual 1 = 1) {b₀ : A}
    (hb : D.tau b₀ = 1) :
    (∀ (k₁ k₂ : ℤ) (a b : A), D.lk (k₁ + k₂) a b = ↑(D.c ^ k₂) * D.lk k₁ a b) ↔
      ∃ u : Rˣ, D.c = Units.map (algebraMap R A).toMonoidHom u := by
  constructor
  · intro h
    have key : ∀ k : ℤ, ((D.c ^ k : Aˣ) : A) = algebraMap R A (D.tau (↑(D.c ^ k) * b₀)) := fun k => by
      have := h 0 k 1 b₀
      rw [lk_zero, hb, one_smul, h1, mul_one, zero_add, LinkingData.lk, h1] at this
      rw [Algebra.algebraMap_eq_smul_one, this]
    have inv : ∀ k : ℤ, D.tau (↑(D.c ^ k) * b₀) * D.tau (↑(D.c ^ (-k)) * b₀) = 1 := fun k => by
      have e : algebraMap R A (D.tau (↑(D.c ^ k) * b₀) * D.tau (↑(D.c ^ (-k)) * b₀)) = 1 := by
        rw [map_mul, ← key, ← key, ← Units.val_mul, ← zpow_add, add_neg_cancel, zpow_zero,
          Units.val_one]
      have := congrArg (fun x => D.tau (x * b₀)) e
      simpa only [Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul, map_smul, hb, smul_eq_mul,
        mul_one] using this
    refine ⟨⟨_, _, inv 1, (mul_comm _ _).trans (inv 1)⟩, Units.ext ?_⟩
    exact (congrArg Units.val (zpow_one D.c)).symm.trans (key 1)
  · rintro ⟨u, hu⟩ k₁ k₂ a b
    have key : ∀ (k : ℤ) (x : A), ((D.c ^ k : Aˣ) : A) * x = ((u ^ k : Rˣ) : R) • x := fun k x => by
      rw [hu, ← map_zpow, Algebra.smul_def]
      rfl
    rw [LinkingData.lk, LinkingData.lk, add_comm k₁ k₂, zpow_add, Units.val_mul, mul_assoc, key k₂,
      map_smul, key k₂, smul_assoc]

/-- **Property 4 forces the algebra to be generated by one element as a module.** Suppose `ι` is
semilinear, every element is a dual, and the trace takes the value `1`. If
`Lk^{(k)}(a,b) = ι(Lk^{(-k)}(b,a))` holds, already for `k = 0`, then `A = R v` for one `v`. -/
-- Ref: [leitner2026] prop:categorical-linking-operation
theorem traceCutSymmetric_cyclic (D : LinkingData R A) (barR : R → R)
    (hs : ∀ (r : R) (x : A), D.bar (r • x) = barR r • D.bar x) (hd : Function.Surjective D.dual)
    {b₀ : A} (hb : D.tau b₀ = 1) (h : ∀ a b : A, D.lk 0 a b = D.bar (D.lk 0 b a)) :
    ∃ v : A, ∀ x : A, ∃ r : R, x = r • v := by
  refine ⟨D.bar (D.dual b₀), fun x => ?_⟩
  obtain ⟨a, rfl⟩ := hd x
  refine ⟨barR (D.tau a), ?_⟩
  have := h a b₀
  rwa [lk_zero, lk_zero, hb, one_smul, hs] at this

/-- **Property 4 fails on every Hecke algebra with at least two strands**, for the Markov trace, any
braiding unit, any dual that is onto and any semilinear `ι`. -/
-- Ref: [leitner2026] prop:categorical-linking-operation
theorem traceCutSymmetric_fails_hecke {R : Type*} [CommRing R] [Nontrivial R] (q qi z : R) {n : ℕ}
    (hn : 1 ≤ n) (D : LinkingData R (QOU.SchurWeyl.Hecke R q qi n))
    (ht : D.tau = QOU.SchurWeyl.OcneanuTraceAnyRing.tr q qi z n) (barR : R → R)
    (hs : ∀ (r : R) (x : QOU.SchurWeyl.Hecke R q qi n), D.bar (r • x) = barR r • D.bar x)
    (hd : Function.Surjective D.dual) :
    ¬ ∀ (k : ℤ) (a b : QOU.SchurWeyl.Hecke R q qi n), D.lk k a b = D.bar (D.lk (-k) b a) := by
  intro h
  obtain ⟨v, hv⟩ := traceCutSymmetric_cyclic D barR hs hd (b₀ := 1)
    (by rw [ht, QOU.SchurWeyl.OcneanuTraceAnyRing.tr_one]) fun a b => by simpa using h 0 a b
  let b := QOU.SchurWeyl.HeckeCoset.stdBasisAny q qi n
  obtain ⟨i, j, hij⟩ : ∃ i j : Equiv.Perm (Fin (n + 1)), i ≠ j :=
    ⟨1, Equiv.swap 0 ⟨1, by omega⟩, fun e => by
      have := congrArg (fun f : Equiv.Perm (Fin (n + 1)) => ((f 0 : Fin (n + 1)) : ℕ)) e
      simp at this⟩
  obtain ⟨r, hr⟩ := hv (b i)
  obtain ⟨s, hs'⟩ := hv (b j)
  have e : s • b i = r • b j := by rw [hr, hs', smul_smul, smul_smul, mul_comm]
  have hr0 : r = 0 := by
    have := congrArg (fun x => b.repr x j) e
    simpa [Finsupp.single_apply, hij] using this.symm
  have : b i = 0 := by rw [hr, hr0, zero_smul]
  exact b.ne_zero i this

/-- **The properties of the linking operation together**: 1, 2, 3 before the
trace, 3 after the trace, 4 and 5. -/
-- Ref: [leitner2026] prop:categorical-linking-operation
theorem linking_operation_properties (D : LinkingData R A) :
    (∀ (k : ℤ) (r : R) (a a' b : A), D.lk k (r • a + a') b = r • D.lk k a b + D.lk k a' b) ∧
    (∀ (k : ℤ) (r : R) (a b b' : A), D.lk k a (r • b + b') = r • D.lk k a b + D.lk k a b') ∧
    (∀ a b : A, D.lk 0 a b = D.tau b • D.dual a) ∧
    (∀ (k₁ k₂ : ℤ) (a b : A), D.preLk (k₁ + k₂) a b = ↑(D.c ^ k₂) * D.preLk k₁ a b) ∧
    (∀ b₀ : A, D.dual 1 = 1 → D.tau b₀ = 1 →
      ((∀ (k₁ k₂ : ℤ) (a b : A), D.lk (k₁ + k₂) a b = ↑(D.c ^ k₂) * D.lk k₁ a b) ↔
        ∃ u : Rˣ, D.c = Units.map (algebraMap R A).toMonoidHom u)) ∧
    (∀ (barR : R → R) (b₀ : A), (∀ (r : R) (x : A), D.bar (r • x) = barR r • D.bar x) →
      Function.Surjective D.dual → D.tau b₀ = 1 →
      (∀ (k : ℤ) (a b : A), D.lk k a b = D.bar (D.lk (-k) b a)) → ∃ v : A, ∀ x : A, ∃ r : R, x = r • v) ∧
    (∀ barR : R →+* R, BarCompatible D barR →
      ∀ (k : ℤ) (a b : A), D.bar (D.lk k a b) = D.lk (-k) (D.bar a) (D.bar b)) :=
  ⟨fun k r a a' b => by rw [lk_add_left, lk_smul_left], fun k r a b b' => by
      rw [lk_add_right, lk_smul_right], lk_zero D, preLk_add D,
    fun _ h1 hb => postTraceMultiplicative_iff D h1 hb,
    fun barR _ hs hd hb h => traceCutSymmetric_cyclic D barR hs hd hb fun a b => by simpa using h 0 a b,
    fun _ h => lk_barCompatible h⟩

end QOU.BraidsAndKnots
