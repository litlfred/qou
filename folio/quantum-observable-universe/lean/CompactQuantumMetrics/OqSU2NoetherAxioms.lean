import CompactQuantumMetrics.NoetherUniverse
import CompactQuantumMetrics.OqSU2StrandUniverse

/-!
# The comodules of `O_q(SU(2))` satisfy the Noether axioms

* `state_eq`: if `s⁸ - 1` is a unit, every state of `V ⊗ V` is a multiple of `cup`.
* `hidden_free`: N1 for `V`.
* `noether_axioms`: N0 and N2 for `V`.
* `noetherUniverse`: the comodules are a quantum observable universe with the axioms of the paper.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open TensorProduct DualQuasiBialgebra CategoryTheory MonoidalCategory

namespace QOU.AlgebraicSubstrate.OqSU2.Transmutation

universe u
variable {R : Type u} [CommRing R] {s : Rˣ}

theorem scalar_unit (f : 𝟙_ (Cat s) ⟶ 𝟙_ (Cat s)) : ∃ t : R, f = t • 𝟙 _ :=
  ⟨f.lin (1 : R), Comod.Hom.ext (LinearMap.ext_ring (by
    change f.lin (1 : R) = f.lin (1 : R) * (1 : R)
    rw [_root_.mul_one]))⟩

/-- **Every state of `V ⊗ V` is a multiple of `cup`.** -/
theorem state_eq (h8 : IsUnit ((s : R) ^ 8 - 1)) (c : 𝟙_ (Cat s) ⟶ vObj s ⊗ vObj s) :
    ∃ r : R, c = r • cupC s := by
  obtain ⟨t, ht⟩ := scalar_unit (c ≫ capC s)
  obtain ⟨l, hl⟩ := isUnit_loop h8
  refine ⟨t * ((l⁻¹ : Rˣ) : R), sub_eq_zero.1 (invariant_eq_zero h8 _ ?_)⟩
  rw [Preadditive.sub_comp, ht, Linear.smul_comp, cup_cap, ← hl, smul_smul, _root_.mul_assoc, Units.inv_mul,
    _root_.mul_one, sub_self]

theorem hidden_free [Nontrivial R] (h8 : IsUnit ((s : R) ^ 8 - 1)) : MathlibExt.Noether.HiddenFree (vObj s) :=
  ⟨vObj s,
    { coevaluation' := cupC s
      evaluation' := capC s
      coevaluation_evaluation' := by
        rw [← cancel_epi (ρ_ (vObj s)).inv, ← cancel_mono (λ_ (vObj s)).hom]
        simpa using snake_right' s
      evaluation_coevaluation' := by
        rw [← cancel_epi (λ_ (vObj s)).inv, ← cancel_mono (ρ_ (vObj s)).hom]
        simpa using snake_left' s },
    invariant_eq_zero h8, fun hm => by
      have : Mono (capC s) := hm
      have h : adIncl' h8 = 0 := (cancel_mono (capC s)).1 (by
        rw [Limits.zero_comp]; exact Comod.kerIncl_comp _ _ (capSection_cap h8))
      refine adIncl_ne_zero h8 ?_
      rw [adIncl, h, Limits.zero_comp]⟩

/-- **N0 and N2 for `V`**: every coform with a pairing is `r cup`, and `cup` is antidiagonal. -/
theorem noether_axioms (h8 : IsUnit ((s : R) ^ 8 - 1)) (S : MathlibExt.VolumeForm (vObj s))
    (h2 : S.degree = 2) :
    MathlibExt.Noether.NoetherAxioms (Comod.forget (ofBialgebra R (SU2 s))) S := by
  refine MathlibExt.Noether.noetherAxioms_of_two_letters _ S h2 (Pi.basisFun R (Fin 2)) fun e c _ => ?_
  obtain ⟨r, rfl⟩ := state_eq h8 c
  refine ⟨-(r * ((s⁻¹ : Rˣ) : R) ^ 2), r, ?_⟩
  change r • ((1 : R) • ∑ i, ∑ j, cupM s i j • (bv R i ⊗ₜ[R] bv R j)) =
    (-(r * ((s⁻¹ : Rˣ) : R) ^ 2)) • (Pi.basisFun R (Fin 2) 0 ⊗ₜ[R] Pi.basisFun R (Fin 2) 1) +
      r • (Pi.basisFun R (Fin 2) 1 ⊗ₜ[R] Pi.basisFun R (Fin 2) 0)
  rw [Pi.basisFun_apply, Pi.basisFun_apply]
  change _ = _ • (bv R 0 ⊗ₜ[R] bv R 1) + r • (bv R 1 ⊗ₜ[R] bv R 0)
  simp [Fin.sum_univ_two, cupM, smul_smul]
  exact (neg_smul _ _).symm

/-- **The comodules of `O_q(SU(2))` are a quantum observable universe**, with the axioms N0, N1, N2, W2 and W3
on the strand `R²`. -/
noncomputable def noetherUniverse [Nontrivial R] [IsNoetherianRing R]
    (hq : ∀ n : ℕ, 0 < n → IsUnit (((s ^ 2 : Rˣ) : R) ^ n - 1)) :
    QOU.Core.FunctorialModels.NoetherUniverse.{u + 1, u, u + 1, u, u} R :=
  have h8 : IsUnit ((s : R) ^ 8 - 1) := by
    have h := hq 4 (by norm_num)
    rwa [Units.val_pow_eq_pow_val, ← pow_mul] at h
  (observableUniverse hq).toNoether (noether_axioms h8 (strandV hq).form rfl) (hidden_free h8)

/-- **The comodules of `O_q(SU(2))` form a quantum observable universe**: the statement of the paper. The first
two parts are those of `comodule_universe_full`. The third is `noetherUniverse`: the strand `R²` has volume form `cap`,
one turn `s³`, and satisfies N0, N1, N2, W2 and W3. -/
theorem comodule_universe_noether :
    ((∀ (h : SU2 s →ₗ[R] R) (hh : IsHaar s h), (quModel hh).transcribedHopfHaar.obj = aObj s ∧
        (quModel hh).transcribedHopfHaar.haarIntegral = haarC hh) ∧
      ∀ i j : Fin 2, (capC s).lin (bv R i ⊗ₜ[R] bv R j) = capM s i j) ∧
    ∀ [Nontrivial R] [IsNoetherianRing R] (hq : ∀ n : ℕ, 0 < n → IsUnit (((s ^ 2 : Rˣ) : R) ^ n - 1)),
      (noetherUniverse hq).toUniverseModel = universeModel s ∧ (noetherUniverse hq).fundamental = vObj s ∧
      (noetherUniverse hq).integral = haarC (isHaar_haarState hq) ∧
      (noetherUniverse hq).strand.form = (strandV hq).form ∧ (strandV hq).form.topProj = capC s ∧
      (noetherUniverse hq).strand.turn = s ^ 3 :=
  ⟨comodule_universe_full.1, fun _ => ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩⟩

end QOU.AlgebraicSubstrate.OqSU2.Transmutation
