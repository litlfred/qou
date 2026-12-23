import Mathlib.Tactic
import QOU.EightfoldWay.TraceSplitting
import QOU.EightfoldWay.MesonOctetTracelessSplit
import MathlibExt.AdjointQuantum
import MathlibExt.AdjointUnitary

/-!
# QOU.Eightfold.MesonOctet — meson-nonet dimension shadow (`3 ⊗ 3̄ = 8 ⊕ 1`)

Backs `prop:meson-octet-decomposition` at the **dimension** level: the
fundamental ⊗ anti-fundamental of `gl_N` (dimension `N²`) splits as the adjoint
(octet, dimension `N² − 1`) ⊕ the singlet (dimension `1`), so at `N = 3` the
meson nonet is `9 = 8 + 1`.

This file proves only the dimension arithmetic — the block's stated
`(9 = 8 + 1)`.  The weight / quantum-number content and the rep-level
Clebsch–Gordan decomposition `𝟑 ⊗ 𝟑̄ = 𝟖 ⊕ 𝟏` are the genuine `SU(3)`
representation-theoretic content argued in the block (a Mathlib gap at the
rep level, like the baryon side in `RowCapObstruction`).
Bean `qou-8fl1` (T1).

Reference: Georgi, *Lie Algebras in Particle Physics*, §7
(`𝟑 ⊗ 𝟑̄ = 𝟖 ⊕ 𝟏`, adjoint ⊕ singlet).
-/

namespace QOU.Eightfold.MesonOctet

/-- Dimension of the fundamental ⊗ anti-fundamental of `gl_N`: `N · N = N²`. -/
def fundAntifundDim (N : ℕ) : ℕ := N * N

/-- Dimension of the adjoint representation of `su_N` (the traceless part of
    `gl_N`), i.e. `N² − 1`. -/
def adjointDim (N : ℕ) : ℕ := N * N - 1

/-- **Meson-nonet dimension shadow** (general `N ≥ 1`): the fundamental ⊗
    anti-fundamental splits as adjoint ⊕ singlet at the dimension level,
    `N² = (N² − 1) + 1`.  This is `dim(V ⊗ V*) = dim(adjoint) + dim(singlet)`. -/
theorem meson_nonet_dim (N : ℕ) (hN : 1 ≤ N) :
    fundAntifundDim N = adjointDim N + 1 := by
  unfold fundAntifundDim adjointDim
  have h : 0 < N * N := Nat.mul_pos hN hN
  omega

/-- At `N = 3`: `𝟑 ⊗ 𝟑̄ = 𝟖 ⊕ 𝟏` — nonet dimension `9`, octet (adjoint)
    dimension `8`, singlet dimension `1`, with `9 = 8 + 1`. -/
theorem meson_octet_at_three :
    fundAntifundDim 3 = 9 ∧ adjointDim 3 = 8
      ∧ fundAntifundDim 3 = adjointDim 3 + 1 := by
  refine ⟨by decide, by decide, by decide⟩

end QOU.Eightfold.MesonOctet

namespace QOU.Eightfold.MesonOctet

open CategoryTheory QOU.Eightfold.TraceSplitting

/-- **`3 ⊗ 3̄ = 8 ⊕ 1` as a canonical splitting.** In any `k`-linear category over a commutative
    ring, a coevaluation `c : 𝟙 ⟶ V ⊗ V*` and pivotal evaluation `e` with `c ≫ e = d • 𝟙`, `d` a
    unit, give complementary idempotents `p = d⁻¹ (e ≫ c)` (the singlet, through `c`) and `1 − p`
    (the octet, killed by `e`). For `U_q(sl₃)`, `d = [3]_q = q² + 1 + q⁻²` is nonzero for every
    nonzero real `q`. -/
-- Ref: [leitner2026] eightfold-way/meson-octet-decomposition-proof.md
theorem meson_octet_splitting {k : Type*} [CommRing k] {C : Type*} [Category C] [Preadditive C]
    [Linear k C] {U W : C} (c : U ⟶ W) (e : W ⟶ U) (d : kˣ) (h : c ≫ e = (d : k) • 𝟙 U) :
    proj c e d ≫ proj c e d = proj c e d ∧
    coproj c e d ≫ coproj c e d = coproj c e d ∧
    proj c e d + coproj c e d = 𝟙 W ∧
    proj c e d ≫ coproj c e d = 0 ∧
    c ≫ proj c e d = c ∧ c ≫ coproj c e d = 0 ∧ coproj c e d ≫ e = 0 ∧
    (∀ q : ℝ, q ^ 2 + 1 + q⁻¹ ^ 2 ≠ 0) ∧
    fundAntifundDim 3 = adjointDim 3 + 1 :=
  ⟨proj_idem c e d h, coproj_idem c e d h, proj_add_coproj c e d,
    proj_comp_coproj c e d h, coev_comp_proj c e d h, coev_comp_coproj c e d h,
    coproj_comp_ev c e d h, fun q => by positivity, meson_octet_at_three.2.2⟩

open Module MathlibExt.Adjoint

/-- **The octet of `U_q(sl₃)` at real `q`.** For real `q ≠ 0`, `q² ≠ 1`, the kernel of the quantum
    trace on `V ⊗ V* = End V`, `dim V = 3`, has dimension `8`, and it has no submodule for the
    adjoint action except zero and itself. -/
theorem quantum_octet {V : Type*} [AddCommGroup V] [Module ℝ V] (b : Basis (Fin 3) ℝ V) {q : ℝ}
    (hq : q ≠ 0) (hq1 : q ^ 2 ≠ 1) :
    finrank ℝ (LinearMap.ker (qtr b (Units.mk0 q hq))) = 8 ∧
      ∀ N : Submodule ℝ (End ℝ V), N ≤ LinearMap.ker (qtr b (Units.mk0 q hq)) →
        QStable b (Units.mk0 q hq) N → N = ⊥ ∨ N = LinearMap.ker (qtr b (Units.mk0 q hq)) := by
  have h1 : q ≠ 1 := fun h => hq1 (by rw [h, one_pow])
  have h3 : IsUnit (((Units.mk0 q hq : ℝˣ) : ℝ) ^ 3 - 1) := by
    refine Ne.isUnit fun h => h1 ?_
    have h' : (q - 1) * (q ^ 2 + q + 1) = 0 := by
      have : q ^ 3 - 1 = 0 := h
      linear_combination this
    exact sub_eq_zero.1 ((mul_eq_zero.1 h').resolve_right (by nlinarith [sq_nonneg (q + 1)]))
  have h4 : IsUnit (((Units.mk0 q hq : ℝˣ) : ℝ) ^ 4 - 1) := by
    refine Ne.isUnit fun h => hq1 ?_
    have h' : (q ^ 2 - 1) * (q ^ 2 + 1) = 0 := by
      have : q ^ 4 - 1 = 0 := h
      linear_combination this
    exact sub_eq_zero.1 ((mul_eq_zero.1 h').resolve_right (by positivity))
  have hn : IsUnit (∑ a : Fin (2 + 1), ((Units.mk0 q hq : ℝˣ) : ℝ) ^ (2 * (a : ℕ))) := by
    refine Ne.isUnit ?_
    rw [Fin.sum_univ_three]
    change q ^ 0 + q ^ 2 + q ^ 4 ≠ 0
    positivity
  refine ⟨?_, fun N hN h => quantum_irreducible h3 h4 (Semifield.toIsField ℝ) hn hN h⟩
  have := finrank_ker_qtr (m := 2) (b := b) (q := Units.mk0 q hq)
  omega

/-- **The meson octet (`prop:meson-octet-decomposition`).** The splitting of `V ⊗ V*` into the
    image of coevaluation and the kernel of evaluation, in any linear category over a commutative
    ring; the kernel has rank `8` when `V` has rank `3`; its `SL(V)`-stable submodules are given by
    the ideals of the base ring when `3` is a unit; it is irreducible under `SU(3)`, and under
    `U_q(sl₃)` for real `q ≠ 0`, `q² ≠ 1`. -/
theorem meson_octet_decomposition :
    (∀ {k : Type} [CommRing k] {C : Type} [Category.{0} C] [Preadditive C] [Linear k C] {U W : C}
        (c : U ⟶ W) (e : W ⟶ U) (d : kˣ), c ≫ e = (d : k) • 𝟙 U →
      proj c e d ≫ proj c e d = proj c e d ∧ coproj c e d ≫ coproj c e d = coproj c e d ∧
        proj c e d + coproj c e d = 𝟙 W ∧ proj c e d ≫ coproj c e d = 0 ∧
        c ≫ proj c e d = c ∧ coproj c e d ≫ e = 0) ∧
    (∀ {R V : Type} [CommRing R] [Nontrivial R] [AddCommGroup V] [Module R V] [Module.Free R V]
        [Module.Finite R V], finrank R V = 3 →
      finrank R (LinearMap.ker (LinearMap.trace R V)) = 8) ∧
    (∀ {R V : Type} [CommRing R] [AddCommGroup V] [Module R V] [Module.Free R V]
        [Module.Finite R V], finrank R V = 3 → IsUnit (3 : R) → ∀ N : Submodule R (End R V),
      (N ≤ LinearMap.ker (LinearMap.trace R V) ∧ ∀ g g' : End R V, g * g' = 1 → g' * g = 1 →
        LinearMap.det g = 1 → ∀ x ∈ N, g * x * g' ∈ N) ↔
      ∃ I : Ideal R,
        N = I • (⊤ : Submodule R (End R V)) ⊓ LinearMap.ker (LinearMap.trace R V)) ∧
    (∀ {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V],
      finrank ℂ V = 3 → ∀ N : Submodule ℂ (End ℂ V), N ≤ LinearMap.ker (LinearMap.trace ℂ V) →
        SpecialUnitaryStable N → N = ⊥ ∨ N = LinearMap.ker (LinearMap.trace ℂ V)) ∧
    (∀ {V : Type} [AddCommGroup V] [Module ℝ V] (b : Basis (Fin 3) ℝ V) {q : ℝ} (hq : q ≠ 0),
      q ^ 2 ≠ 1 → finrank ℝ (LinearMap.ker (qtr b (Units.mk0 q hq))) = 8 ∧
        ∀ N : Submodule ℝ (End ℝ V), N ≤ LinearMap.ker (qtr b (Units.mk0 q hq)) →
          QStable b (Units.mk0 q hq) N → N = ⊥ ∨ N = LinearMap.ker (qtr b (Units.mk0 q hq))) := by
  refine ⟨fun c e d h => ?_, fun h => ?_, fun h h3 N => ?_, fun _ N hN h =>
    special_unitary_irreducible N hN h, fun b _ hq hq1 => quantum_octet b hq hq1⟩
  · obtain ⟨h1, h2, h3, h4, h5, -, h7, -⟩ := meson_octet_splitting c e d h
    exact ⟨h1, h2, h3, h4, h5, h7⟩
  · have := finrank_ker_trace (by rw [h]; decide)
    rw [h] at this
    omega
  · exact special_stable_iff N (by rw [h]; exact_mod_cast h3)

end QOU.Eightfold.MesonOctet
