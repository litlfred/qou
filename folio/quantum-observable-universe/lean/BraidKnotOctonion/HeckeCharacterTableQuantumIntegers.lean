import BraidKnotOctonion.HeckeCharacterTableInvertible
import BraidKnotOctonion.HeckeSplitQuantumIntegers
import BraidKnotOctonion.QuantumGLIsotypic
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Trace

/-!
# The Hecke character table over a commutative ring

Let `R` be a commutative ring and `q` a unit of `R`. Suppose `H_{m+1}(R, q)` is a product of
endomorphism algebras of free modules `V_λ` of positive rank, one for each partition `λ` of `m + 1`;
by `exists_split_quantum_integers` this holds when `[1]_q, …, [m+1]_q` are units. Let
`χ_λ(x) = tr(x | V_λ)` and let `w_μ` be the block word of `μ` (`cycleWord`).

* `isUnit_charTable`: the square table `A_{μλ} = χ_λ(w_μ)` is invertible over `R`.
* `charTable_existsUnique`: `Σ_λ χ_λ(w_μ) y_λ = b_μ` has exactly one solution for every `b`.
* `trace_eq_sum_iff`: `t = Σ_λ y_λ χ_λ` exactly when `y` solves the system with `b_μ = t(w_μ)`.
* `markov_weights_unique_ring`: the statement for the Markov trace.

Proof. The map `x ↦ (χ_λ(x))_λ` from `H_{m+1}` to `R^p` is onto. The quotient of `R^p` by the span of
the vectors `(χ_λ(w_μ))_λ` therefore receives a trace of `H_{m+1}` that vanishes on every `w_μ`, so
that trace is zero (`trace_eq_zero_of_cycleWord`) and the `p` vectors span `R^p`. A square matrix
whose rows span is invertible.

LaTeX label: `prop:jones-markov-weights-unique`

-- Ref: [geckpfeiffer2000] §8.2
-/

namespace QOU.SchurWeyl.CharTableRing

open Finset QOU.IwahoriHecke.JonesNormalForm QOU.SchurWeyl.HeckeSpecialization
open QOU.SchurWeyl.HeckeSeparable QOU.SchurWeyl.HeckeDeltaQ QOU.SchurWeyl.HeckeCoset
open QOU.Mathlib (StandardYoungTableau partitionShape)

variable {R : Type*} [CommRing R] {q qi : R} {m : ℕ}
  {T : Nat.Partition (m + 1) → Type*} [∀ l, Fintype (T l)] [∀ l, DecidableEq (T l)]
  (e : Hecke R q qi m ≃ₐ[R] ∀ l, Module.End R (T l → R))

/-- The character `χ_λ(x) = tr(x | V_λ)` of the block `λ` of a splitting. -/
noncomputable def blockChar (l : Nat.Partition (m + 1)) : Hecke R q qi m →ₗ[R] R :=
  LinearMap.trace R (T l → R) ∘ₗ LinearMap.proj l ∘ₗ e.toLinearMap

omit [∀ l, Fintype (T l)] [∀ l, DecidableEq (T l)] in
theorem blockChar_apply (l : Nat.Partition (m + 1)) (x : Hecke R q qi m) :
    blockChar e l x = LinearMap.trace R (T l → R) (e x l) := rfl

omit [∀ l, Fintype (T l)] [∀ l, DecidableEq (T l)] in
theorem blockChar_cyclic (l : Nat.Partition (m + 1)) (x y : Hecke R q qi m) :
    blockChar e l (x * y) = blockChar e l (y * x) := by
  rw [blockChar_apply, blockChar_apply, map_mul, map_mul, Pi.mul_apply, Pi.mul_apply,
    LinearMap.trace_mul_comm]

omit [∀ l, DecidableEq (T l)] in
/-- `χ_λ(1)` is the rank of `V_λ`. -/
theorem blockChar_one (l : Nat.Partition (m + 1)) : blockChar e l 1 = Fintype.card (T l) := by
  rw [blockChar_apply, map_one, Pi.one_apply, LinearMap.trace_one]
  rcases subsingleton_or_nontrivial R with _ | _
  · exact Subsingleton.elim _ _
  · rw [Module.finrank_fintype_fun_eq_card]

/-- The characters take any prescribed values together. -/
theorem blockChar_surjective [∀ l, Nonempty (T l)] :
    Function.Surjective (LinearMap.pi (blockChar e)) := by
  intro c
  have h : ∀ l, ∃ X : Module.End R (T l → R), LinearMap.trace R _ X = c l := fun l => by
    let a : T l := Nonempty.some inferInstance
    refine ⟨(LinearMap.proj a : (T l → R) →ₗ[R] R).smulRight (Pi.single a (c l)), ?_⟩
    rw [LinearMap.trace_smulRight]
    simp
  choose X hX using h
  refine ⟨e.symm X, funext fun l => ?_⟩
  rw [LinearMap.pi_apply, blockChar_apply, AlgEquiv.apply_symm_apply, hX]

/-- **The table** `A_{μλ} = χ_λ(w_μ)`. -/
noncomputable def charTable : Matrix (Nat.Partition (m + 1)) (Nat.Partition (m + 1)) R :=
  fun mu l => blockChar e l (cycleWord q qi m mu)

/-- **The character table of a split Hecke algebra is invertible**, over any commutative ring. -/
theorem isUnit_charTable (hq : q * qi = 1) [∀ l, Nonempty (T l)] : IsUnit (charTable e) := by
  rw [← Matrix.vecMul_surjective_iff_isUnit]
  let N := Submodule.span R (Set.range (charTable e))
  have h0 : N.mkQ ∘ₗ LinearMap.pi (blockChar e) = 0 := by
    refine trace_eq_zero_of_cycleWord hq m _ (fun x y => ?_) fun mu => ?_
    · refine congrArg N.mkQ (funext fun l => ?_)
      exact blockChar_cyclic e l x y
    · exact (Submodule.Quotient.mk_eq_zero N).2 (Submodule.subset_span ⟨mu, rfl⟩)
  intro v
  obtain ⟨x, hx⟩ := blockChar_surjective e v
  have hv : v ∈ N := by
    rw [← Submodule.Quotient.mk_eq_zero N, ← hx]
    exact LinearMap.congr_fun h0 x
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun R).1 hv
  refine ⟨c, ?_⟩
  rw [← hc]
  funext l
  simp [Matrix.vecMul, dotProduct]

/-- **The table system has exactly one solution**, for every right-hand side. -/
theorem charTable_existsUnique (hq : q * qi = 1) [∀ l, Nonempty (T l)]
    (b : Nat.Partition (m + 1) → R) :
    ∃! y : Nat.Partition (m + 1) → R, ∀ mu,
      ∑ l, blockChar e l (cycleWord q qi m mu) * y l = b mu := by
  have h : Function.Bijective (charTable e).mulVec :=
    ⟨Matrix.mulVec_injective_of_isUnit (isUnit_charTable e hq),
      Matrix.mulVec_surjective_iff_isUnit.2 (isUnit_charTable e hq)⟩
  obtain ⟨y, hy, hu⟩ := h.existsUnique b
  exact ⟨y, fun mu => congrFun hy mu, fun y' hy' => hu y' (funext hy')⟩

omit [∀ l, Fintype (T l)] [∀ l, DecidableEq (T l)] in
/-- A trace is `Σ_λ y_λ χ_λ` exactly when `y` solves the system with its values on the words. -/
theorem trace_eq_sum_iff (hq : q * qi = 1) (t : Hecke R q qi m →ₗ[R] R)
    (hcyc : ∀ x y, t (x * y) = t (y * x)) (y : Nat.Partition (m + 1) → R) :
    (∀ x, t x = ∑ l, y l * blockChar e l x) ↔
      ∀ mu, ∑ l, blockChar e l (cycleWord q qi m mu) * y l = t (cycleWord q qi m mu) := by
  constructor
  · intro h mu
    rw [h]
    exact sum_congr rfl fun _ _ => mul_comm _ _
  · intro h x
    have hs : ∀ x, (∑ l, y l • blockChar e l) x = ∑ l, y l * blockChar e l x := fun x => by
      simp [LinearMap.sum_apply]
    rw [← hs]
    refine LinearMap.congr_fun (trace_ext_cycleWord hq m hcyc (fun a b => ?_) fun mu => ?_) x
    · rw [hs, hs]
      exact sum_congr rfl fun l _ => by rw [blockChar_cyclic]
    · rw [hs, ← h]
      exact sum_congr rfl fun _ _ => mul_comm _ _

/-- **`prop:jones-markov-weights-unique`, over a commutative ring.** Let `q` be a unit of `R` and let
`[1]_q, …, [m+1]_q` be units (`q^{k-1} [k]_q = 1 + q² + ⋯ + q^{2(k-1)}`). Then `H_{m+1}(R, q)` is a
product of endomorphism algebras of the free modules `V_λ` on the standard tableaux of the shapes
`λ ⊢ m + 1`, with the Jucys–Murphy elements acting by contents, and for the characters `χ_λ` of the
`V_λ`:

1. the table `χ_λ(w_μ)` is invertible over `R`;
2. every trace is a unique combination of the `χ_λ`;
3. for every `z` the system `Σ_λ χ_λ(w_μ) y_λ = z^{m + 1 - len μ}` has exactly one solution;
4. the Markov trace of parameter `z` is `Σ_λ y_λ χ_λ` exactly for that solution, and
   `Σ_λ f^λ y_λ = 1`, with `f^λ` the number of standard tableaux of shape `λ`. -/
theorem markov_weights_unique_ring (q qi : R) (hq : q * qi = 1) (m : ℕ)
    (hN : ∀ k, 1 ≤ k → k ≤ m + 1 → IsUnit (∑ i ∈ range k, q ^ (2 * i))) :
    ∃ e : Hecke R q qi m ≃ₐ[R] ∀ lam : Nat.Partition (m + 1),
        Module.End R (StandardYoungTableau (partitionShape lam) → R),
      (∀ (s : Tab m), ∀ k ≤ m,
        e (jm q qi m k) s.1 (Pi.single s.2 1) = num q qi (s.content k) • Pi.single s.2 1) ∧
      IsUnit (charTable e) ∧
      (∀ t : Hecke R q qi m →ₗ[R] R, (∀ x y, t (x * y) = t (y * x)) →
        ∃! y : Nat.Partition (m + 1) → R, ∀ x, t x = ∑ l, y l * blockChar e l x) ∧
      (∀ z : R, ∃! y : Nat.Partition (m + 1) → R, ∀ mu : Nat.Partition (m + 1),
        ∑ l, blockChar e l (cycleWord q qi m mu) * y l = z ^ (m + 1 - Multiset.card mu.parts)) ∧
      ∀ (z : R) (t : Hecke R q qi m →ₗ[R] R), t 1 = 1 → (∀ x y, t (x * y) = t (y * x)) →
        (∀ k, k < m → ∀ x ∈ Algebra.adjoin R (hgen q qi m '' Set.Iio k),
          t (x * hgen q qi m k) = z * t x) →
        ∀ y : Nat.Partition (m + 1) → R,
          ((∀ x, t x = ∑ l, y l * blockChar e l x) ↔
            ∀ mu : Nat.Partition (m + 1), ∑ l, blockChar e l (cycleWord q qi m mu) * y l =
              z ^ (m + 1 - Multiset.card mu.parts)) ∧
          ((∀ x, t x = ∑ l, y l * blockChar e l x) →
            ∑ l, (Fintype.card (StandardYoungTableau (partitionShape l)) : R) * y l = 1) := by
  obtain ⟨e, he⟩ := HeckeSplit.exists_split_quantum_integers q qi hq m hN
  haveI : ∀ l : Nat.Partition (m + 1), Nonempty (StandardYoungTableau (partitionShape l)) :=
    fun l => ⟨QuantumGL.baseTab m l⟩
  refine ⟨e, he, isUnit_charTable e hq, fun t hcyc => ?_, fun z => charTable_existsUnique e hq _,
    fun z t h1 hcyc hmk y => ⟨?_, fun h => ?_⟩⟩
  · simpa only [trace_eq_sum_iff e hq t hcyc] using charTable_existsUnique e hq _
  · rw [trace_eq_sum_iff e hq t hcyc y]
    simp only [markov_cycleWord q qi m z t h1 hcyc hmk]
  · rw [← h1, h]
    exact sum_congr rfl fun l _ => by rw [blockChar_one, mul_comm]

end QOU.SchurWeyl.CharTableRing
