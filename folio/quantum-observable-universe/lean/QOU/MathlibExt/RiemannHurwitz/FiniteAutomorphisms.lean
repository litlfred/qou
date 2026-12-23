import QOU.MathlibExt.RiemannHurwitz.TransitiveCurves

/-!
# The automorphism group is finite if there are enough Weierstrass points

`E` is the function field of a curve of genus `g` over an algebraically closed field `k` of
characteristic zero.

* `eq_zero_of_zeros`: a function with one pole, of order at most `n`, and more than `n` zeros is 0.
* `finite_of_fix`: the automorphisms that fix a nonconstant function form a finite set.
* `finite_autEquiv`: if the curve has finitely many Weierstrass points and more than `g + 1` of
  them, then `Aut_k E` is finite.
* `transitive_aut`: if `g ≥ 3` and `Aut_k E` permutes `g³ - g` Weierstrass points transitively,
  then `g = 3` and `Aut_k E ≅ S₄`, or the curve is Klein's quartic, or Bring's curve, or `g = 4`
  and `|Aut_k E| = 60`.

Proof of `finite_autEquiv`. Let `ν₀` be a Weierstrass point, and `f` a nonconstant function whose
only pole is at `ν₀`, of order at most `g`. If `σ` fixes all Weierstrass points, then `σ f - f` has
a zero at each other one. So `σ f = f`, and only finitely many `σ` have this property.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Theorem 3.4.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

open Hyperelliptic

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]
  [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- A function with one pole, of order at most `n`, and more than `n` zeros is 0. -/
theorem eq_zero_of_zeros {f : E} {ν₀ : curvePoints k E} {n : ℕ} (h0 : Near ν₀.1 (-(n : ℤ)) f)
    (h1 : ∀ ν : curvePoints k E, ν ≠ ν₀ → Near ν.1 0 f) (T : Finset (curvePoints k E))
    (hT0 : ν₀ ∉ T) (hT : ∀ ν ∈ T, Near ν.1 1 f) (hn : n < T.card) : f = 0 := by
  by_contra hf
  replace h0 := h0.resolve_left hf
  replace h1 := fun ν hν => (h1 ν hν).resolve_left hf
  let e := Equiv.ofBijective _ (toPoint_bijective (k := k) (E := E))
  let S := T.map e.symm.toEmbedding
  let P := e.symm ν₀
  have hdeg : ∀ S : Finset (Place (chart₁ k E) (chart₂ k E)),
      deg k (divEquiv k E (Finsupp.single P (n : ℤ) + ∑ q ∈ S, Finsupp.single q (-1))) =
        n - S.card := fun S => by
    induction S using Finset.cons_induction_on with
    | empty =>
      rw [Finset.sum_empty, add_zero, deg_divEquiv_single, placeDeg_eq_one (k := k)]
      simp
    | cons q S hq ih =>
      rw [Finset.sum_cons, add_left_comm, map_add, deg_add, ih, deg_divEquiv_single,
        placeDeg_eq_one (k := k), Finset.card_cons]
      push_cast; ring
  have h2 : L k E (divEquiv k E (Finsupp.single P (n : ℤ) + ∑ q ∈ S, Finsupp.single q (-1))) = ⊥ := by
    refine L_eq_bot_of_deg_neg _ (riemann k E) ?_
    rw [hdeg, Finset.card_map]; omega
  have h3 : f ∈ L k E (divEquiv k E (Finsupp.single P (n : ℤ) + ∑ q ∈ S, Finsupp.single q (-1))) := by
    rw [mem_L_iff_pord hf]
    intro p
    have hp : pord p f = (e p).1 f := rfl
    have hmem : p ∈ S ↔ e p ∈ T := by
      simp only [S, Finset.mem_map_equiv, Equiv.symm_symm]
    have hoff : ∀ (A B : Place (chart₁ k E) (chart₂ k E)) (a : ℤ), A ≠ B →
        Finsupp.single A a B = 0 := fun A B a hAB => by first
      | exact Finsupp.single_eq_of_ne hAB
      | exact Finsupp.single_eq_of_ne hAB.symm
    have hout : e p ∉ T → ∑ q ∈ S, Finsupp.single q (-1 : ℤ) p = 0 := fun h5 =>
      Finset.sum_eq_zero fun q hq => hoff _ _ _ fun h6 => h5 (hmem.1 (h6 ▸ hq))
    rw [dcoeff_divEquiv, hp, Finsupp.add_apply, Finsupp.finset_sum_apply]
    by_cases h4 : e p = ν₀
    · have h5 : P = p := by rw [← e.symm_apply_apply p, h4]
      rw [hout (h4 ▸ hT0), h5, Finsupp.single_eq_same, h4]
      simpa using h0
    · rw [hoff _ _ _ fun h => h4 (by rw [← h]; exact e.apply_symm_apply ν₀)]
      by_cases h5 : e p ∈ T
      · rw [Finset.sum_eq_single p (fun q _ hq => hoff _ _ _ hq)
          (fun h6 => absurd (hmem.2 h5) h6), Finsupp.single_eq_same]
        have := (hT _ h5).resolve_left hf
        omega
      · rw [hout h5]
        have := h1 _ h4
        omega
  rw [h2] at h3
  exact hf h3

/-- The automorphisms that fix a nonconstant function form a finite set. -/
theorem finite_of_fix {f : E} (hf : Transcendental k f) :
    {σ : E ≃ₐ[k] E | σ f = f}.Finite := by
  haveI : Fact (Transcendental k f) := ⟨hf⟩
  haveI := finiteDimensional_rebase (k := k) f
  have hcomm : ∀ σ : E ≃ₐ[k] E, σ f = f → ∀ u : RatFunc k,
      σ ((Rebase.equiv (k := k) f).symm (Rebase.lift f u)) =
        (Rebase.equiv (k := k) f).symm (Rebase.lift f u) := fun σ hσ u => by
    have h : (σ.toAlgHom.comp (Rebase.equiv (k := k) f).symm.toAlgHom).comp (Rebase.lift f) =
        (Rebase.equiv (k := k) f).symm.toAlgHom.comp (Rebase.lift f) := by
      apply algHom_ext_X
      change σ (Rebase.lift f RatFunc.X) = Rebase.lift f RatFunc.X
      rw [Rebase.lift_X]
      exact hσ
    exact DFunLike.congr_fun h u
  let φ : {σ : E ≃ₐ[k] E | σ f = f} → (Rebase k E f ≃ₐ[RatFunc k] Rebase k E f) := fun σ =>
    AlgEquiv.ofRingEquiv (f := ((Rebase.equiv (k := k) f).symm.trans
      (σ.1.trans (Rebase.equiv (k := k) f))).toRingEquiv) fun u => hcomm σ.1 σ.2 u
  have hφ : Function.Injective φ := fun σ τ h => Subtype.ext (AlgEquiv.ext fun x =>
    DFunLike.congr_fun h (Rebase.equiv (k := k) f x))
  haveI := Finite.of_injective φ hφ
  exact Set.toFinite _

/-- **`Aut_k E` is finite** if the curve has more than `g + 1` Weierstrass points. -/
theorem finite_autEquiv (hW : genus k E + 1 < (weierstrassSet k E (genus k E)).ncard) :
    Finite (E ≃ₐ[k] E) := by
  set g := genus k E with hg
  have hfin : (weierstrassSet k E g).Finite := Set.finite_of_ncard_ne_zero (by omega)
  let W : Set (curvePoints k E) := {ν | ν.1 ∈ weierstrassSet k E g}
  have hWim : Subtype.val '' W = weierstrassSet k E g := by
    ext ν
    exact ⟨fun ⟨_, h, h'⟩ => h' ▸ h, fun h => ⟨⟨ν, h.1⟩, h, rfl⟩⟩
  have hWfin : W.Finite := Set.Finite.of_finite_image (hWim ▸ hfin) Subtype.val_injective.injOn
  have hWcard : W.ncard = (weierstrassSet k E g).ncard := by
    rw [← hWim, Set.ncard_image_of_injective _ Subtype.val_injective]
  obtain ⟨ν₀, hν₀⟩ : W.Nonempty := Set.nonempty_of_ncard_ne_zero (by omega)
  obtain ⟨f, hf, hf0, hf1⟩ := hν₀.2
  have hft : Transcendental k f := fun h => hf (mem_range_of_isAlgClosed f h)
  -- the automorphisms that fix all Weierstrass points
  have hker : {σ : E ≃ₐ[k] E | ∀ ν ∈ W, σ • ν = ν}.Finite := by
    refine (finite_of_fix hft).subset fun σ hσ => ?_
    refine sub_eq_zero.1 (eq_zero_of_zeros (ν₀ := ν₀) (n := g) ?_ ?_ (hWfin.diff (t := {ν₀})).toFinset
      (by simp) ?_ ?_)
    · exact Near.sub ν₀.2.1 (.inr (by rw [apply_of_fix (hσ ν₀ hν₀)]; exact hf0)) (.inr hf0)
    · intro ν hν
      have h2 : ∀ μ : curvePoints k E, μ ≠ ν₀ → 0 ≤ μ.1 f := fun μ hμ =>
        hf1 _ μ.2 fun h => hμ (Subtype.ext h)
      refine Near.sub ν.2.1 (.inr ?_) (.inr (h2 ν hν))
      have h3 := h2 (σ⁻¹ • ν) fun h => hν (by rw [← hσ ν₀ hν₀, ← h, smul_inv_smul])
      rwa [← smul_apply_apply σ, smul_inv_smul] at h3
    · intro ν hν
      rw [Set.Finite.mem_toFinset] at hν
      obtain ⟨c, hc⟩ := exists_value_of_nonneg ν f
        (.inr (hf1 _ ν.2 fun h => hν.2 (Subtype.ext h)))
      have h1 : Near ν.1 1 (σ (f - algebraMap k E c)) := hc.imp (fun h => by rw [h, map_zero])
        fun h => by rwa [apply_of_fix (hσ ν hν.1)]
      rw [map_sub, σ.commutes] at h1
      have h2 := Near.sub ν.2.1 h1 hc
      rwa [sub_sub_sub_cancel_right] at h2
    · rw [← Set.ncard_eq_toFinset_card _ hWfin.diff, Set.ncard_diff_singleton_of_mem hν₀]
      omega
  -- the action on the Weierstrass points
  have hmaps : ∀ (σ : E ≃ₐ[k] E) (ν : W), σ • ν.1 ∈ W := fun σ ν =>
    comp_mem_weierstrassSet ν.2 σ.symm
  haveI : Finite W := hWfin
  let ψ : (E ≃ₐ[k] E) → (W → W) := fun σ ν => ⟨σ • ν.1, hmaps σ ν⟩
  refine Set.finite_univ_iff.1 (Set.Finite.of_finite_fibers ψ (Set.toFinite _) ?_)
  rintro _ ⟨σ, -, rfl⟩
  refine (hker.image fun τ => σ * τ).subset fun τ hτ => ⟨σ⁻¹ * τ, fun ν hν => ?_, by simp⟩
  have h1 : ψ τ = ψ σ := hτ.2
  have h2 : τ • ν = σ • ν := congrArg Subtype.val (congrFun h1 ⟨ν, hν⟩)
  rw [mul_smul, h2, inv_smul_smul]

/-- **Curves whose automorphism group is transitive on `g³ - g` Weierstrass points.**

Cited result: s40879-023-00706-0#theorem:3.4 (part; missing: that the curve of genus 4 with a
group of order 60 is Bring's; and that the meromorphic functions on a compact Riemann surface form
such a function field) -/
theorem transitive_aut (hg : 3 ≤ genus k E)
    (hcard : (weierstrassSet k E (genus k E)).ncard = genus k E ^ 3 - genus k E)
    (htrans : ∀ ν ∈ weierstrassSet k E (genus k E), ∀ ν' ∈ weierstrassSet k E (genus k E),
      ∃ σ : E ≃ₐ[k] E, ν' = fun f => ν (σ f)) :
    Finite (E ≃ₐ[k] E) ∧ ((genus k E = 3 ∧ Nonempty ((E ≃ₐ[k] E) ≃* Equiv.Perm (Fin 4))) ∨
      (genus k E = 3 ∧ ∃ u v : E, IsKlein k u v) ∨
      (genus k E = 4 ∧ ∃ x t : E, IsBringModel k x t) ∨
      (genus k E = 4 ∧ Nat.card (E ≃ₐ[k] E) = 60)) := by
  haveI : Finite (E ≃ₐ[k] E) := finite_autEquiv (by
    rw [hcard]
    have : genus k E * 9 ≤ genus k E ^ 3 := by nlinarith [Nat.pow_le_pow_left hg 2]
    omega)
  refine ⟨this, ?_⟩
  rcases transitive_curves hg hcard ⊤ (fun ν hν ν' hν' => by
    obtain ⟨σ, h⟩ := htrans ν hν ν' hν'
    exact ⟨σ, Subgroup.mem_top σ, h⟩) with ⟨h1, ⟨e⟩⟩ | h | h | ⟨h1, h2⟩
  · exact .inl ⟨h1, ⟨Subgroup.topEquiv.symm.trans e⟩⟩
  · exact .inr (.inl h)
  · exact .inr (.inr (.inl h))
  · exact .inr (.inr (.inr ⟨h1, by rwa [Subgroup.card_top] at h2⟩))

end RiemannRoch
