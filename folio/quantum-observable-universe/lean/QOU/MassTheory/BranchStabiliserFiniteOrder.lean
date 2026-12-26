import Mathlib.Topology.Compactification.OnePoint.ProjectiveLine
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic

/-!
# QOU.MassTheory.BranchStabiliserFiniteOrder — a Möbius map preserving three points has finite order

Bean `qou-ei4q` (wall W1, `qou-d8de`) needs the following step, which until now was
written out in prose only (`docs/audits/2026-09-08-w1-palindromic-involution-lifts-and-is-elliptic.md`,
"Not formalised, prose only"). A base automorphism of `ℙ¹` that preserves the six
branch points `B` of the colour spectral curve `Σ` has **finite order**, so no such
automorphism supplies the infinite-order q-shift `z ↦ q·z`.

The argument has two steps, and both are formalised here over an arbitrary field `K`.

1. **Three fixed points force the identity** (`isScalar_of_three_fixed`). A Möbius map
   `g ∈ GL₂(K)` fixes a finite point `c` exactly when `c` is a root of the quadratic
   `g.fixpointPolynomial` (Mathlib). A polynomial of degree at most 2 with three
   distinct roots is zero, and Mathlib's `fixpointPolynomial_eq_zero_iff` says this
   happens exactly when `g` is scalar, i.e. acts as the identity on `ℙ¹`.
2. **Preserving a finite set gives finite order** (`pow_isScalar_of_mapsTo`). If `g`
   maps a finite set `S ⊆ ℙ¹` into itself, it permutes `S`, and the permutation has
   finite order `N`. So `g ^ N` fixes every point of `S`. When `S` contains three
   distinct finite points, step 1 makes `g ^ N` scalar.

The corollary (`no_finite_invariant_set_of_dilation`) is the q-shift statement: the
dilation `z ↦ q·z` preserves no set containing three distinct finite points unless `q`
is a root of unity. In particular this holds for any `q > 1` in an ordered field
(`no_finite_invariant_set_of_one_lt`). #6769 (`DilationBranchLocusRigidity`) proved the
dilation case for the specific sextic `B`; this file proves the general structural
fact behind the W1 prune, for every base automorphism and every finite `B` with at
least three finite points.

Scope: this does not construct `D_q` and says nothing about q-difference structures
that do not come from a base automorphism. The bound "order ≤ 6" in the audit is not
formalised; finiteness is. Only Mathlib's `GL (Fin 2) K` action on `OnePoint K` is used.
-/

namespace QOU.MassTheory.BranchStabiliserFiniteOrder

open Polynomial Matrix.GeneralLinearGroup OnePoint

variable {K : Type*} [Field K] [DecidableEq K]

omit [DecidableEq K] in
/-- The fixed-point polynomial of a `2 × 2` Möbius map has degree at most 2. -/
theorem fixpointPolynomial_natDegree_le_two (g : GL (Fin 2) K) :
    g.fixpointPolynomial.natDegree ≤ 2 := by
  unfold fixpointPolynomial
  compute_degree

/-- **Three fixed points force the identity.** A Möbius map fixing three distinct finite
points of `ℙ¹(K)` is scalar. -/
theorem isScalar_of_three_fixed (g : GL (Fin 2) K) {c₁ c₂ c₃ : K}
    (h12 : c₁ ≠ c₂) (h13 : c₁ ≠ c₃) (h23 : c₂ ≠ c₃)
    (f1 : g • (c₁ : OnePoint K) = c₁) (f2 : g • (c₂ : OnePoint K) = c₂)
    (f3 : g • (c₃ : OnePoint K) = c₃) :
    g.val ∈ Set.range (Matrix.scalar (Fin 2)) := by
  rw [← fixpointPolynomial_eq_zero_iff]
  rw [← fixpointPolynomial_aeval_eq_zero_iff] at f1 f2 f3
  simp only [Polynomial.aeval_def, Algebra.algebraMap_self, eval₂_id] at f1 f2 f3
  refine Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero' _ {c₁, c₂, c₃} ?_ ?_
  · intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl <;> assumption
  · rw [Finset.card_insert_of_notMem (by simp [h12, h13]),
      Finset.card_pair h23]
    have := fixpointPolynomial_natDegree_le_two g
    omega

/-- A scalar matrix acts as the identity on `ℙ¹(K)`. -/
theorem smul_eq_self_of_isScalar (g : GL (Fin 2) K)
    (hg : g.val ∈ Set.range (Matrix.scalar (Fin 2))) (x : OnePoint K) : g • x = x := by
  obtain ⟨a, ha⟩ := hg
  have h00 : g 0 0 = a := by rw [← ha]; simp
  have h11 : g 1 1 = a := by rw [← ha]; simp
  have h01 : g 0 1 = 0 := by rw [← ha]; simp
  have h10 : g 1 0 = 0 := by rw [← ha]; simp
  have ha0 : a ≠ 0 := by
    intro h0
    apply g.det_ne_zero
    rw [Matrix.det_fin_two, h00, h11, h01, h10, h0]; ring
  cases x with
  | infty => rw [smul_infty_eq_self_iff]; exact h10
  | coe c =>
    rw [smul_some_eq_ite, h10, h11, h00, h01]
    simp [ha0]

/-- **Preserving a finite set gives finite order.** If `g` maps a finite set `S` of
`ℙ¹(K)` into itself, some positive power of `g` fixes every point of `S`. -/
theorem exists_pow_fix_of_mapsTo (g : GL (Fin 2) K) (S : Finset (OnePoint K))
    (hS : ∀ x ∈ S, g • x ∈ S) :
    ∃ N : ℕ, 0 < N ∧ ∀ x ∈ S, (g ^ N) • x = x := by
  let f : S → S := fun x => ⟨g • x.1, hS x.1 x.2⟩
  have hf : Function.Injective f := by
    intro x y hxy
    apply Subtype.ext
    simpa [f] using congrArg Subtype.val hxy
  let σ : Equiv.Perm S := Equiv.ofBijective f (Finite.injective_iff_bijective.mp hf)
  have hpow : ∀ n : ℕ, ∀ x : S, ((σ ^ n) x).1 = (g ^ n) • x.1 := by
    intro n
    induction n with
    | zero => intro x; simp
    | succ n ih =>
      intro x
      rw [pow_succ', Equiv.Perm.mul_apply, pow_succ', MulAction.mul_smul, ← ih]
      rfl
  refine ⟨orderOf σ, (isOfFinOrder_of_finite σ).orderOf_pos, fun x hx => ?_⟩
  have := hpow (orderOf σ) ⟨x, hx⟩
  rw [pow_orderOf_eq_one] at this
  simpa using this.symm

/-- **Main theorem.** A Möbius map preserving a finite set that contains three distinct
finite points has finite order on `ℙ¹(K)`: some positive power of it is the identity. -/
theorem exists_pow_eq_id_of_mapsTo (g : GL (Fin 2) K) (S : Finset (OnePoint K))
    (hS : ∀ x ∈ S, g • x ∈ S) {c₁ c₂ c₃ : K}
    (h12 : c₁ ≠ c₂) (h13 : c₁ ≠ c₃) (h23 : c₂ ≠ c₃)
    (m1 : (c₁ : OnePoint K) ∈ S) (m2 : (c₂ : OnePoint K) ∈ S)
    (m3 : (c₃ : OnePoint K) ∈ S) :
    ∃ N : ℕ, 0 < N ∧ ∀ x : OnePoint K, (g ^ N) • x = x := by
  obtain ⟨N, hN, hfix⟩ := exists_pow_fix_of_mapsTo g S hS
  exact ⟨N, hN, smul_eq_self_of_isScalar _
    (isScalar_of_three_fixed _ h12 h13 h23 (hfix _ m1) (hfix _ m2) (hfix _ m3))⟩

/-- The dilation `z ↦ q·z` as an element of `GL₂(K)`. -/
noncomputable def dilation (q : K) (hq : q ≠ 0) : GL (Fin 2) K :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero !![q, 0; 0, 1] (by simpa [Matrix.det_fin_two] using hq)

theorem dilation_pow_smul_coe (q : K) (hq : q ≠ 0) (n : ℕ) (c : K) :
    (dilation q hq ^ n) • (c : OnePoint K) = ((q ^ n * c : K) : OnePoint K) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', MulAction.mul_smul, ih, smul_some_eq_ite]
    simp [dilation, pow_succ', mul_assoc]

/-- **The q-shift corollary.** If no positive power of `q` is 1, the dilation `z ↦ q·z`
preserves no finite subset of `ℙ¹(K)` that contains three distinct finite points. -/
theorem no_finite_invariant_set_of_dilation (q : K) (hq : q ≠ 0)
    (hroot : ∀ n : ℕ, 0 < n → q ^ n ≠ 1) (S : Finset (OnePoint K)) {c₁ c₂ c₃ : K}
    (h12 : c₁ ≠ c₂) (h13 : c₁ ≠ c₃) (h23 : c₂ ≠ c₃)
    (m1 : (c₁ : OnePoint K) ∈ S) (m2 : (c₂ : OnePoint K) ∈ S)
    (m3 : (c₃ : OnePoint K) ∈ S) :
    ¬ ∀ x ∈ S, dilation q hq • x ∈ S := by
  intro hS
  obtain ⟨N, hN, hid⟩ := exists_pow_eq_id_of_mapsTo _ S hS h12 h13 h23 m1 m2 m3
  apply hroot N hN
  have h1 := hid (1 : K)
  rw [dilation_pow_smul_coe, coe_eq_coe] at h1
  simpa using h1

/-- For `q > 1` in an ordered field, the dilation `z ↦ q·z` preserves no finite subset
of `ℙ¹(K)` containing three distinct finite points. -/
theorem no_finite_invariant_set_of_one_lt {L : Type*} [Field L] [LinearOrder L]
    [IsStrictOrderedRing L] [DecidableEq L] (q : L) (hq : 1 < q) (S : Finset (OnePoint L))
    {c₁ c₂ c₃ : L} (h12 : c₁ ≠ c₂) (h13 : c₁ ≠ c₃) (h23 : c₂ ≠ c₃)
    (m1 : (c₁ : OnePoint L) ∈ S) (m2 : (c₂ : OnePoint L) ∈ S)
    (m3 : (c₃ : OnePoint L) ∈ S) :
    ¬ ∀ x ∈ S, dilation q (by positivity) • x ∈ S :=
  no_finite_invariant_set_of_dilation q _
    (fun _ hn => (one_lt_pow₀ hq hn.ne').ne') S h12 h13 h23 m1 m2 m3

end QOU.MassTheory.BranchStabiliserFiniteOrder
