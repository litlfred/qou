import Mathlib.RingTheory.Flat.EquationalCriterion
import Mathlib.RingTheory.Noetherian.Basic
import Mathlib.Algebra.Module.Injective
import Mathlib.LinearAlgebra.TensorProduct.RightExactness

/-!
# Flat dimension of injective modules, by syzygies

`R` is a noetherian commutative ring. `IsSyz i W` says that `W` is an `i`-th syzygy of a finitely generated module, formed with
finite free modules, and `Good i M` says that `Tor_1 (W, M) = 0` for all such `W`, that is `Tor_(i+1) (V, M) = 0` for all
finitely generated `V`.

* `Good.flat`, `good_of_flat`: `Good 0 M` means that `M` is flat.
* `Good.ker`: for `0 → M' → M → M'' → 0`, `Good i M` and `Good (i + 1) M''` give `Good i M'`.
* `good_of_injective`: if maps from `(m + 1)`-st syzygies to `R` extend to the free module, then `Good m E` for every injective
  module `E`.
-/

set_option autoImplicit false

open TensorProduct LinearMap

namespace MathlibExt.DGBimodule

universe u

variable {R : Type u} [CommRing R]

/-- `Tor_1 (W, M) = 0`: for every finite free presentation `K → R^n → W`, the map `K ⊗ M → R^n ⊗ M` is injective. -/
def TorZero (R : Type u) [CommRing R] (W M : Type u) [AddCommGroup W] [Module R W] [AddCommGroup M] [Module R M] : Prop :=
  ∀ (n : ℕ) (p : (Fin n → R) →ₗ[R] W), Function.Surjective p → Function.Injective ((ker p).subtype.rTensor M)

/-- `W` is an `i`-th syzygy of a finitely generated module. -/
def IsSyz (R : Type u) [CommRing R] : ℕ → (W : Type u) → [AddCommGroup W] → [Module R W] → Prop
  | 0, W, _, _ => Module.Finite R W
  | i + 1, W, _, _ => ∃ (V : Type u) (_ : AddCommGroup V) (_ : Module R V), IsSyz R i V ∧
      ∃ (n : ℕ) (p : (Fin n → R) →ₗ[R] V) (j : W →ₗ[R] (Fin n → R)), Function.Surjective p ∧ Function.Injective j ∧
        Function.Exact j p

theorem IsSyz.kernel {i : ℕ} {V : Type u} [AddCommGroup V] [Module R V] (h : IsSyz R i V) {n : ℕ} {p : (Fin n → R) →ₗ[R] V}
    (hp : Function.Surjective p) : IsSyz R (i + 1) (ker p) :=
  ⟨V, _, _, h, n, p, (ker p).subtype, hp, Subtype.val_injective, LinearMap.exact_subtype_ker_map p⟩

theorem IsSyz.pred [IsNoetherianRing R] : ∀ {i : ℕ} {W : Type u} [AddCommGroup W] [Module R W], IsSyz R (i + 1) W → IsSyz R i W
  | 0, _, _, _, ⟨_, _, _, _, _, _, j, _, hj, _⟩ => Module.Finite.of_injective j hj
  | _ + 1, _, _, _, ⟨V, _, _, hV, n, p, j, h⟩ => ⟨V, _, _, hV.pred, n, p, j, h⟩

theorem IsSyz.finite [IsNoetherianRing R] : ∀ {i : ℕ} {W : Type u} [AddCommGroup W] [Module R W], IsSyz R i W → Module.Finite R W
  | 0, _, _, _, h => h
  | _ + 1, _, _, _, h => h.pred.finite

/-- `Tor_(i+1) (V, M) = 0` for all finitely generated `V`. -/
def Good (R : Type u) [CommRing R] (i : ℕ) (M : Type u) [AddCommGroup M] [Module R M] : Prop :=
  ∀ (W : Type u) [AddCommGroup W] [Module R W], IsSyz R i W → TorZero R W M

section

variable {M M' M'' : Type u} [AddCommGroup M] [Module R M] [AddCommGroup M'] [Module R M'] [AddCommGroup M''] [Module R M'']

theorem Good.succ [IsNoetherianRing R] {i : ℕ} (h : Good R i M) : Good R (i + 1) M := fun W _ _ hW => h W hW.pred

theorem good_of_flat [Module.Flat R M] (i : ℕ) : Good R i M := fun _ _ _ _ _ _ _ =>
  Module.Flat.rTensor_preserves_injective_linearMap _ Subtype.val_injective

/-- The two ways to compute `Tor_1` agree, in the form that is needed. -/
theorem lTensor_injective_of_exact {W W₁ P : Type u} [AddCommGroup W] [Module R W] [AddCommGroup W₁] [Module R W₁]
    [AddCommGroup P] [Module R P] [Module.Flat R P] {a : W₁ →ₗ[R] P} {b : P →ₗ[R] W} (hb : Function.Surjective b)
    (hab : Function.Exact a b) {f : M' →ₗ[R] M} {g : M →ₗ[R] M''} (hf : Function.Injective f) (hg : Function.Surjective g)
    (hfg : Function.Exact f g) (h : Function.Injective (a.rTensor M'')) : Function.Injective (f.lTensor W) := by
  refine (injective_iff_map_eq_zero _).2 fun x hx => ?_
  obtain ⟨y, rfl⟩ := rTensor_surjective M' hb x
  have h1 : b.rTensor M (f.lTensor P y) = 0 := by
    rw [← hx, ← comp_apply, ← comp_apply, rTensor_comp_lTensor, lTensor_comp_rTensor]
  obtain ⟨t, ht⟩ := (rTensor_exact M hab hb _).1 h1
  have h2 : g.lTensor W₁ t = 0 := h (by
    rw [map_zero, ← comp_apply, rTensor_comp_lTensor, ← lTensor_comp_rTensor, comp_apply, ht, ← comp_apply, ← lTensor_comp,
      hfg.linearMap_comp_eq_zero, lTensor_zero, zero_apply])
  obtain ⟨t', rfl⟩ := (lTensor_exact W₁ hfg hg _).1 h2
  have h3 : a.rTensor M' t' = y := Module.Flat.lTensor_preserves_injective_linearMap (M := P) f hf (by
    rw [← ht, ← comp_apply, ← comp_apply, lTensor_comp_rTensor, rTensor_comp_lTensor])
  rw [← h3, ← comp_apply, ← rTensor_comp, hab.linearMap_comp_eq_zero, rTensor_zero, zero_apply]

theorem Good.ker [IsNoetherianRing R] {i : ℕ} (hM : Good R i M) (hM'' : Good R (i + 1) M'') {f : M' →ₗ[R] M} {g : M →ₗ[R] M''}
    (hf : Function.Injective f) (hg : Function.Surjective g) (hfg : Function.Exact f g) : Good R i M' := by
  intro W _ _ hW n p hp
  haveI := (hW.kernel hp).finite
  obtain ⟨m, q, hq⟩ := Module.Finite.exists_fin' R (LinearMap.ker p)
  refine (injective_iff_map_eq_zero _).2 fun z hz => ?_
  have h1 : f.lTensor (LinearMap.ker p) z = 0 := hM W hW n p hp (by
    rw [map_zero, ← comp_apply, rTensor_comp_lTensor, ← lTensor_comp_rTensor, comp_apply, hz, map_zero])
  exact lTensor_injective_of_exact hq (LinearMap.exact_subtype_ker_map q) hf hg hfg (hM'' _ (hW.kernel hp) m q hq)
    (h1.trans (map_zero _).symm)

theorem Good.flat (h : Good R 0 M) : Module.Flat R M := by
  refine Module.Flat.iff_rTensor_injective'.2 fun I => ?_
  let p : (Fin 1 → R) →ₗ[R] R ⧸ I := I.mkQ ∘ₗ LinearMap.proj 0
  have hp : Function.Surjective p := (Submodule.mkQ_surjective I).comp fun r => ⟨fun _ => r, rfl⟩
  let c : R →ₗ[R] Fin 1 → R := LinearMap.pi fun _ => LinearMap.id
  let e : I →ₗ[R] LinearMap.ker p := (c ∘ₗ I.subtype).codRestrict _ fun x => (Submodule.Quotient.mk_eq_zero I).2 x.2
  let e' : LinearMap.ker p →ₗ[R] I := (LinearMap.proj 0 ∘ₗ (LinearMap.ker p).subtype).codRestrict _ fun x =>
    (Submodule.Quotient.mk_eq_zero I).1 x.2
  have h1 : e' ∘ₗ e = LinearMap.id := rfl
  have h2 := h (R ⧸ I) (show Module.Finite R (R ⧸ I) from inferInstance) 1 p hp
  refine (injective_iff_map_eq_zero _).2 fun z hz => ?_
  have h3 : e.rTensor M z = 0 := h2 (by
    rw [map_zero, ← comp_apply, ← rTensor_comp, show (LinearMap.ker p).subtype ∘ₗ e = c ∘ₗ I.subtype from rfl, rTensor_comp,
      comp_apply, hz, map_zero])
  rw [← id_apply (R := R) z, ← rTensor_id, ← h1, rTensor_comp, comp_apply, h3, map_zero]

end

/-- **Injective modules have finite flat dimension** if `R` has finite injective dimension over itself. The hypothesis on `R` is
that maps to `R` from an `(m + 1)`-st syzygy extend to the free module that contains it. -/
theorem good_of_injective [IsNoetherianRing R] {m : ℕ}
    (hR : ∀ (V : Type u) [AddCommGroup V] [Module R V], IsSyz R m V → ∀ (n : ℕ) (p : (Fin n → R) →ₗ[R] V), Function.Surjective p →
      ∀ f : ker p →ₗ[R] R, ∃ f' : (Fin n → R) →ₗ[R] R, ∀ x : ker p, f' x = f x)
    (E : Type u) [AddCommGroup E] [Module R E] [Module.Injective R E] : Good R m E := by
  intro V _ _ hV n p hp
  haveI := (hV.kernel hp).finite
  obtain ⟨k, q, hq⟩ := Module.Finite.exists_fin' R (ker p)
  obtain ⟨l, r', hr'⟩ := Module.Finite.exists_fin' R (ker q)
  refine (injective_iff_map_eq_zero _).2 fun z hz => ?_
  obtain ⟨e, rfl⟩ : ∃ e : Fin k → E, z = ∑ j, q (Pi.single j 1) ⊗ₜ[R] e j := by
    obtain ⟨y, rfl⟩ := rTensor_surjective E hq z
    clear hz
    induction y with
    | zero => exact ⟨0, by simp⟩
    | add x y hx hy =>
      obtain ⟨a, ha⟩ := hx
      obtain ⟨b, hb⟩ := hy
      exact ⟨a + b, by rw [map_add, ha, hb, ← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun j _ => (tmul_add _ _ _).symm⟩
    | tmul x y =>
      refine ⟨fun j => x j • y, ?_⟩
      rw [rTensor_tmul]
      conv_lhs => rw [pi_eq_sum_univ' x, map_sum, sum_tmul]
      exact Finset.sum_congr rfl fun j _ => by rw [map_smul, smul_tmul]
  -- the relations between the generators `q (ε j)` of the kernel of `p`, and their transpose
  let B : (Fin k → R) →ₗ[R] Fin l → R := LinearMap.pi fun t => Fintype.linearCombination R fun j => (r' (Pi.single t 1)).1 j
  let e₀ : (Fin k → R) →ₗ[R] E := Fintype.linearCombination R e
  have hB : ker B ≤ ker e₀ := fun x hx => by
    -- `x` defines a form on `ker p`, which extends to the free module
    have hx' : ∀ y, q y = 0 → ∑ j, y j • x j = 0 := fun y hy => by
      let c : (Fin k → R) →ₗ[R] R := Fintype.linearCombination R x
      have h1 : c ∘ₗ (ker q).subtype ∘ₗ r' = 0 := LinearMap.pi_ext' fun t => LinearMap.ext_ring (by
        have : ∑ j, x j • (r' (Pi.single t 1)).1 j = 0 := congrFun (show B x = 0 from hx) t
        exact (Finset.sum_congr rfl fun j _ => mul_comm _ _).trans this)
      obtain ⟨u, hu⟩ := hr' ⟨y, hy⟩
      have := LinearMap.congr_fun h1 u
      rw [comp_apply, comp_apply, hu] at this
      exact this
    let φ : ker p →ₗ[R] R := (ker q).liftQ (Fintype.linearCombination R x) (fun y hy => hx' y hy) ∘ₗ
      (q.quotKerEquivOfSurjective hq).symm.toLinearMap
    have hφ : ∀ y, φ (q y) = ∑ j, y j • x j := fun y => by
      have h1 : (q.quotKerEquivOfSurjective hq).symm (q y) = Submodule.Quotient.mk y := by
        rw [LinearEquiv.symm_apply_eq]; rfl
      exact congrArg ((ker q).liftQ (Fintype.linearCombination R x) fun y hy => hx' y hy) h1
    obtain ⟨φ', hφ'⟩ := hR V hV n p hp φ
    have h2 : φ'.rTensor E ((ker p).subtype.rTensor E (∑ j, q (Pi.single j 1) ⊗ₜ[R] e j)) = 0 := by rw [hz, map_zero]
    rw [map_sum, map_sum] at h2
    have h3 := congrArg (TensorProduct.lid R E) h2
    rw [map_sum, map_zero] at h3
    change ∑ j, x j • e j = 0
    rw [← h3]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [rTensor_tmul, rTensor_tmul, TensorProduct.lid_tmul]
    refine congrArg (· • e j) (Eq.trans ?_ (hφ' (q (Pi.single j 1))).symm)
    rw [hφ, Finset.sum_eq_single j (fun i _ hi => by rw [Pi.single_eq_of_ne hi, zero_smul])
      (fun h => (h (Finset.mem_univ j)).elim), Pi.single_eq_same, one_smul]
  obtain ⟨e', he'⟩ := Module.Injective.out (R := R) (Q := E) ((ker B).liftQ B le_rfl) (ker_eq_bot.1 (Submodule.ker_liftQ_eq_bot _ _ _ le_rfl))
    ((ker B).liftQ e₀ hB)
  have he : ∀ j, e j = ∑ t, (r' (Pi.single t 1)).1 j • e' (Pi.single t 1) := fun j => by
    have h1 : e' (B (Pi.single j 1)) = e₀ (Pi.single j 1) := he' (Submodule.Quotient.mk (Pi.single j 1))
    have h2 : e₀ (Pi.single j 1) = e j := by
      change Fintype.linearCombination R e _ = _
      rw [Fintype.linearCombination_apply_single, one_smul]
    rw [← h2, ← h1]
    conv_lhs => rw [pi_eq_sum_univ' (B (Pi.single j 1)), map_sum]
    refine Finset.sum_congr rfl fun t _ => ?_
    rw [map_smul]
    refine congrArg (· • e' _) ?_
    change Fintype.linearCombination R (fun j => (r' (Pi.single t 1)).1 j) (Pi.single j 1) = _
    rw [Fintype.linearCombination_apply_single, one_smul]
  calc ∑ j, q (Pi.single j 1) ⊗ₜ[R] e j
      = ∑ j, ∑ t, ((r' (Pi.single t 1)).1 j • q (Pi.single j 1)) ⊗ₜ[R] e' (Pi.single t 1) :=
        Finset.sum_congr rfl fun j _ => by
          conv_lhs => rw [he j, tmul_sum]
          exact Finset.sum_congr rfl fun t _ => by rw [smul_tmul]
    _ = ∑ t, q (r' (Pi.single t 1)).1 ⊗ₜ[R] e' (Pi.single t 1) := by
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun t _ => ?_
        conv_rhs => rw [pi_eq_sum_univ' (r' (Pi.single t 1)).1, map_sum, sum_tmul]
        exact Finset.sum_congr rfl fun j _ => by rw [map_smul]
    _ = 0 := Finset.sum_eq_zero fun t _ => by rw [show q (r' (Pi.single t 1)).1 = 0 from (r' (Pi.single t 1)).2, zero_tmul]

/-- A flat module that is a retract of a projective module, up to a finitely generated submodule, is projective. -/
theorem projective_of_flat [IsNoetherianRing R] {M N : Type u} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
    [Module.Flat R M] [Module.Projective R N] (s : N →ₗ[R] M) (d : M →ₗ[R] N) (W : Submodule R M) [Module.Finite R W]
    (h : ∀ x, x - s (d x) ∈ W) : Module.Projective R M := by
  haveI : Module.FinitePresentation R W := Module.finitePresentation_of_finite R W
  obtain ⟨k, h₂, h₃, e⟩ := Module.Flat.exists_factorization_of_isFinitelyPresented (R := R) W.subtype
  let f : M →ₗ[R] W := (LinearMap.id - s ∘ₗ d).codRestrict W h
  refine Module.Projective.of_split (R := R) (P := M) (M := N × (Fin k →₀ R)) (d.prod (h₂ ∘ₗ f)) (s.coprod h₃) (LinearMap.ext fun x => ?_)
  have := LinearMap.congr_fun e (f x)
  change s (d x) + h₃ (h₂ (f x)) = x
  rw [← comp_apply h₃, ← this]
  change s (d x) + (x - s (d x)) = x
  abel1

end MathlibExt.DGBimodule
