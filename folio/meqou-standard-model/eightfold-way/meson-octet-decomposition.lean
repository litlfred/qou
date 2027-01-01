import Mathlib.Tactic
import QOU.EightfoldWay.TraceSplitting
import QOU.EightfoldWay.MesonOctetTracelessSplit
import MathlibExt.AdjointQuantum
import MathlibExt.AdjointUnitary
import MathlibExt.QuantumAdjointModule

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

section Quantum

open QuantumWeight QuantumWeight.QWt UqSl2Mod

/-- **`V ⊗ V^∨` for `U_q(𝔰𝔩_{n+1})`.** Let `q` and `[n+1]_q` be units of a commutative ring `A`.
(1) The quantum trace and the coevaluation vector are invariant, with `qtr cup = [n+1]_q`. (2) The module
is `ker qtr ⊕ A cup`, and `ker qtr` is free of rank `(n+1)² − 1`. (3) A submodule is stable under all
`E_i`, `F_i` if and only if it is `I · ker qtr ⊕ J · cup` for ideals `I`, `J`. (4) If `A` has no ideals
except `0` and `A`, then `ker qtr` has no stable submodules except `0` and itself. -/
theorem meson_octet (n : ℕ) {A : Type*} [CommRing A] [Nontrivial A] (q : Aˣ)
    (hN : IsUnit (qInt q (n + 1) : A)) :
    ((∀ i x, qtr q ((vecVecDual n q).E i x) = 0 ∧ qtr q ((vecVecDual n q).F i x) = 0) ∧
      (∀ i, (vecVecDual n q).E i (cup n A) = 0 ∧ (vecVecDual n q).F i (cup n A) = 0) ∧
      qtr q (cup n A) = qInt q (n + 1)) ∧
    (IsCompl (LinearMap.ker (qtr q)) (Submodule.span A {cup n A}) ∧
      Module.Free A (LinearMap.ker (qtr (n := n) (A := A) q)) ∧
      Module.finrank A (LinearMap.ker (qtr (n := n) (A := A) q)) = (n + 1) ^ 2 - 1) ∧
    (∀ M : Submodule A (VV n A),
      (∀ i, ∀ x ∈ M, (vecVecDual n q).E i x ∈ M ∧ (vecVecDual n q).F i x ∈ M) ↔
        ∃ I J : Ideal A, M = I • LinearMap.ker (qtr q) ⊔ J • Submodule.span A {cup n A}) ∧
    (IsSimpleOrder (Ideal A) → ∀ M : Submodule A (VV n A), M ≤ LinearMap.ker (qtr q) →
      (∀ i, ∀ x ∈ M, (vecVecDual n q).E i x ∈ M ∧ (vecVecDual n q).F i x ∈ M) →
        M = ⊥ ∨ M = LinearMap.ker (qtr q)) := by
  refine ⟨⟨fun i x => ⟨qtr_E q i x, qtr_F q i x⟩, fun i => ⟨E_cup q i, F_cup q i⟩, qtr_cup q⟩,
    ⟨isCompl_ker_cup q hN, Module.Free.of_equiv (kerEquiv q).symm, finrank_ker_qtr q⟩,
    fun M => ⟨fun h => stable_eq q hN (fun i x hx => (h i x hx).1) fun i x hx => (h i x hx).2, ?_⟩,
    fun _ M hM h => octet_irreducible q hN hM (fun i x hx => (h i x hx).1) fun i x hx => (h i x hx).2⟩
  rintro ⟨I, J, rfl⟩ i x hx
  exact stable_sup q I J i x hx

/-- The quark-count coordinates `(n_u − n_s, n_d − n_s)` of a weight `(n_u − n_d, n_d − n_s)`. -/
def quarkCoord (μ : Fin 2 → ℤ) : ℤ × ℤ := (μ 0 + μ 1, μ 1)

/-- **`3 ⊗ 3̄ = 8 ⊕ 1`.** Over a linearly ordered field and for every `q ≠ 0`, `[3]_q = q² + 1 + q⁻²` is not
zero, `V ⊗ V^∨` is the sum of `ker qtr`, of dimension `8`, and the line of `cup`, and the only stable
subspaces are `0`, these two and the whole space. The vector `e_a ⊗ f_b` has the weight of the table. -/
theorem meson_octet_three {A : Type*} [CommRing A] [LinearOrder A] [IsStrictOrderedRing A]
    [IsSimpleOrder (Ideal A)] (q : Aˣ) :
    (qInt q 3 : A) = (q : A) ^ 2 + 1 + ((q⁻¹ : Aˣ) : A) ^ 2 ∧ (qInt q 3 : A) ≠ 0 ∧
    IsCompl (LinearMap.ker (qtr q)) (Submodule.span A {cup 2 A}) ∧
    Module.finrank A (LinearMap.ker (qtr (n := 2) (A := A) q)) = 8 ∧
    Module.finrank A (Submodule.span A {cup 2 A}) = 1 ∧
    (∀ M : Submodule A (VV 2 A),
      (∀ i, ∀ x ∈ M, (vecVecDual 2 q).E i x ∈ M ∧ (vecVecDual 2 q).F i x ∈ M) →
        M = ⊥ ∨ M = Submodule.span A {cup 2 A} ∨ M = LinearMap.ker (qtr q) ∨ M = ⊤) ∧
    (∀ a b, (vecVecDual 2 q).P (vwt a - vwt b) (eb (A := A) a b) = eb a b) ∧
    (quarkCoord (vwt 0 - vwt 1) = (1, -1) ∧ quarkCoord (vwt 1 - vwt 0) = (-1, 1) ∧
      quarkCoord (vwt 0 - vwt 2) = (2, 1) ∧ quarkCoord (vwt 1 - vwt 2) = (1, 2) ∧
      quarkCoord (vwt 2 - vwt 0) = (-2, -1) ∧ quarkCoord (vwt 2 - vwt 1) = (-1, -2) ∧
      ∀ a : Fin 3, quarkCoord (vwt a - vwt a) = (0, 0)) := by
  have h3 : (qInt q 3 : A) = (q : A) ^ 2 + 1 + ((q⁻¹ : Aˣ) : A) ^ 2 := by
    simp only [qInt]
    linear_combination q.inv_mul
  have h0 : (qInt q 3 : A) ≠ 0 := h3 ▸ qint_three_ne_zero q
  have hN : IsUnit (qInt q (2 + 1) : A) := by
    rcases eq_bot_or_eq_top (Ideal.span {(qInt q 3 : A)}) with h | h
    · exact absurd (Ideal.span_singleton_eq_bot.1 h) h0
    · exact Ideal.span_singleton_eq_top.1 h
  have hc : ∀ r : A, r • cup 2 A = 0 → r = 0 := fun r hr => by
    have h := congrArg (qtr q) hr
    rw [map_smul, qtr_cup, map_zero, smul_eq_mul] at h
    exact hN.mul_left_eq_zero.1 h
  refine ⟨h3, h0, isCompl_ker_cup q hN, finrank_ker_qtr q, ?_,
    fun M h => stable_cases q hN (fun i x hx => (h i x hx).1) fun i x hx => (h i x hx).2,
    fun a b => tensor_P_basis q a b, by decide, by decide, by decide, by decide, by decide, by decide,
    by decide⟩
  refine Eq.trans (LinearEquiv.finrank_eq (LinearEquiv.ofBijective
    (LinearMap.toSpanSingleton A _ (⟨cup 2 A, Submodule.mem_span_singleton_self _⟩ :
      Submodule.span A {cup 2 A})) ⟨(injective_iff_map_eq_zero _).2 fun r hr =>
        hc r (congrArg Subtype.val hr), ?_⟩)).symm (Module.finrank_self A)
  rintro ⟨x, hx⟩
  obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.1 hx
  exact ⟨r, rfl⟩

end Quantum

/-- Over the real numbers every quantum integer `[n+1]_q` with `q ≠ 0` is nonzero. -/
theorem qInt_succ_ne_zero_real (q : ℝˣ) (n : ℕ) : (UqSl2Mod.qInt q (n + 1) : ℝ) ≠ 0 := by
  have hqp : (q : ℝ) * ((q⁻¹ : ℝˣ) : ℝ) = 1 := q.mul_inv
  by_cases hd : (q : ℝ) ^ 2 = 1
  · have hi : ((q⁻¹ : ℝˣ) : ℝ) = q := by linear_combination (q : ℝ) * hqp - ((q⁻¹ : ℝˣ) : ℝ) * hd
    have h : ∀ m : ℕ, (UqSl2Mod.qInt q (m + 1) : ℝ) = (m + 1) * (q : ℝ) ^ m := by
      intro m
      induction m with
      | zero => simp [UqSl2Mod.qInt]
      | succ m ih =>
        rw [UqSl2Mod.qInt, ih, hi]
        push_cast
        ring
    rw [h n]
    exact mul_ne_zero (by positivity) (pow_ne_zero _ q.ne_zero)
  · intro h
    have h1 := UqSl2Mod.sub_mul_qInt q (n + 1)
    rw [h, mul_zero] at h1
    have h2 : (q : ℝ) ^ (n + 1) * ((q⁻¹ : ℝˣ) : ℝ) ^ (n + 1) = 1 := by rw [← mul_pow, hqp, one_pow]
    have h3 : ((q : ℝ) ^ 2) ^ (n + 1) = 1 := by
      rw [← pow_mul, mul_comm, pow_mul]
      linear_combination h2 - (q : ℝ) ^ (n + 1) * h1
    exact hd ((pow_eq_one_iff_of_nonneg (sq_nonneg _) n.succ_ne_zero).1 h3)

/-- **`V ⊗ V* = 1 ⊕ Ad` for every rank `n` (`prop:meson-octet-decomposition`).** The splitting of
    `V ⊗ V*` into the image of coevaluation and the kernel of evaluation, in any linear category over
    a commutative ring; the kernel has rank `n² − 1` when `V` has rank `n ≥ 1`; its `SL(V)`-stable
    submodules are given by the ideals of the base ring when `n` is a unit; it is irreducible under
    `SU(n)`; the submodules of `V ⊗ V*` under `U_q(sl_n)` are given by two ideals when `q` and `[n]_q`
    are units, so the kernel is irreducible for every real `q ≠ 0`. The octet is `n = 3`. -/
theorem meson_octet_decomposition :
    (∀ {k : Type} [CommRing k] {C : Type} [Category.{0} C] [Preadditive C] [Linear k C] {U W : C}
        (c : U ⟶ W) (e : W ⟶ U) (d : kˣ), c ≫ e = (d : k) • 𝟙 U →
      proj c e d ≫ proj c e d = proj c e d ∧ coproj c e d ≫ coproj c e d = coproj c e d ∧
        proj c e d + coproj c e d = 𝟙 W ∧ proj c e d ≫ coproj c e d = 0 ∧
        c ≫ proj c e d = c ∧ coproj c e d ≫ e = 0) ∧
    (∀ {R V : Type} [CommRing R] [Nontrivial R] [AddCommGroup V] [Module R V] [Module.Free R V]
        [Module.Finite R V], finrank R V ≠ 0 →
      finrank R (LinearMap.ker (LinearMap.trace R V)) = finrank R V ^ 2 - 1) ∧
    (∀ {R V : Type} [CommRing R] [AddCommGroup V] [Module R V] [Module.Free R V]
        [Module.Finite R V], IsUnit (finrank R V : R) → ∀ N : Submodule R (End R V),
      (N ≤ LinearMap.ker (LinearMap.trace R V) ∧ ∀ g g' : End R V, g * g' = 1 → g' * g = 1 →
        LinearMap.det g = 1 → ∀ x ∈ N, g * x * g' ∈ N) ↔
      ∃ I : Ideal R,
        N = I • (⊤ : Submodule R (End R V)) ⊓ LinearMap.ker (LinearMap.trace R V)) ∧
    (∀ {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V],
      ∀ N : Submodule ℂ (End ℂ V), N ≤ LinearMap.ker (LinearMap.trace ℂ V) →
        SpecialUnitaryStable N → N = ⊥ ∨ N = LinearMap.ker (LinearMap.trace ℂ V)) ∧
    (∀ (n : ℕ) {A : Type} [CommRing A] [Nontrivial A] (q : Aˣ), IsUnit (UqSl2Mod.qInt q (n + 1) : A) →
      finrank A (LinearMap.ker (QuantumWeight.QWt.qtr (n := n) (A := A) q)) = (n + 1) ^ 2 - 1 ∧
        IsCompl (LinearMap.ker (QuantumWeight.QWt.qtr q)) (Submodule.span A {QuantumWeight.QWt.cup n A}) ∧
        ∀ M : Submodule A (QuantumWeight.QWt.VV n A),
          (∀ i, ∀ x ∈ M, (QuantumWeight.QWt.vecVecDual n q).E i x ∈ M ∧
            (QuantumWeight.QWt.vecVecDual n q).F i x ∈ M) ↔
          ∃ I J : Ideal A, M = I • LinearMap.ker (QuantumWeight.QWt.qtr q) ⊔
            J • Submodule.span A {QuantumWeight.QWt.cup n A}) ∧
    (∀ (n : ℕ) (q : ℝˣ) (M : Submodule ℝ (QuantumWeight.QWt.VV n ℝ)), M ≤ LinearMap.ker (QuantumWeight.QWt.qtr q) →
      (∀ i, ∀ x ∈ M, (QuantumWeight.QWt.vecVecDual n q).E i x ∈ M ∧
        (QuantumWeight.QWt.vecVecDual n q).F i x ∈ M) →
      M = ⊥ ∨ M = LinearMap.ker (QuantumWeight.QWt.qtr q)) := by
  refine ⟨fun c e d h => ?_, fun h => ?_, fun h N => special_stable_iff N h,
    special_unitary_irreducible, fun n _ _ _ q hq =>
      ⟨(meson_octet n q hq).2.1.2.2, (meson_octet n q hq).2.1.1, (meson_octet n q hq).2.2.1⟩,
    fun n q M => (meson_octet n q (qInt_succ_ne_zero_real q n).isUnit).2.2.2 inferInstance M⟩
  · obtain ⟨h1, h2, h3, h4, h5, -, h7, -⟩ := meson_octet_splitting c e d h
    exact ⟨h1, h2, h3, h4, h5, h7⟩
  · have := finrank_ker_trace h
    omega

end QOU.Eightfold.MesonOctet
