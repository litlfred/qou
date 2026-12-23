import Mathlib.Tactic
import QOU.EightfoldWay.TraceSplitting
import QOU.EightfoldWay.MesonOctetTracelessSplit
import MathlibExt.QuantumAdjointModule

/-!
# QOU.Eightfold.MesonOctet — `V ⊗ V^∨ = octet ⊕ singlet` for `U_q(𝔰𝔩_N)`

Backs `prop:meson-octet-decomposition`.

* `meson_octet_splitting`: the splitting by the idempotents `d⁻¹ c ∘ e` and `1 − d⁻¹ c ∘ e` in any
  category linear over a commutative ring in which `d` is a unit.
* `meson_octet`: over a commutative ring `A` with units `q` and `[N]_q`, `N = n + 1`, the module
  `V ⊗ V^∨` of `U_q(𝔰𝔩_N)` is the sum of the kernel of the quantum trace, free of rank `N² − 1`, and the
  line of the coevaluation vector. The stable submodules are the `I · ker ⊕ J · cup` with ideals
  `I`, `J`, so over a field the first summand is irreducible.
* `meson_octet_three`: at `N = 3` over a linearly ordered field, for every `q ≠ 0`, the ranks are `8` and
  `1`, both summands are irreducible, and the weights are those of the table.

-- Ref: [fulton-harris1991] Fulton–Harris, "Representation Theory", §13
-/

set_option autoImplicit false

namespace QOU.Eightfold.MesonOctet

open CategoryTheory QOU.Eightfold.TraceSplitting

/-- **The canonical splitting.** In any category linear over a commutative ring `k`, a coevaluation
`c : U ⟶ W` and an evaluation `e` with `c ≫ e = d • 𝟙`, `d` a unit, give complementary idempotents
`p = d⁻¹ (e ≫ c)`, through `c`, and `1 − p`, killed by `e`. -/
theorem meson_octet_splitting {k : Type*} [CommRing k] {C : Type*} [Category C] [Preadditive C]
    [Linear k C] {U W : C} (c : U ⟶ W) (e : W ⟶ U) (d : kˣ) (h : c ≫ e = (d : k) • 𝟙 U) :
    proj c e d ≫ proj c e d = proj c e d ∧
    coproj c e d ≫ coproj c e d = coproj c e d ∧
    proj c e d + coproj c e d = 𝟙 W ∧
    proj c e d ≫ coproj c e d = 0 ∧
    c ≫ proj c e d = c ∧ c ≫ coproj c e d = 0 ∧ coproj c e d ≫ e = 0 :=
  ⟨proj_idem c e d h, coproj_idem c e d h, proj_add_coproj c e d,
    proj_comp_coproj c e d h, coev_comp_proj c e d h, coev_comp_coproj c e d h,
    coproj_comp_ev c e d h⟩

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

end QOU.Eightfold.MesonOctet
