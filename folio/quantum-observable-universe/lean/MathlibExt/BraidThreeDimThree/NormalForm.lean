/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BraidThreeDimThree.FiniteImage
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.OrzechProperty

/-!
# The normal form of a three-dimensional representation of the three-strand braid group

Let `a b a = b a b` in `GL(V)`, `dim V = 3`, over any field, absolutely irreducible: no invariant subspace, and only scalars
commute with `a` and `b`. Put `X = a b a` and `Y = (a b)⁻¹`, so `a = Y X` and `b = X Y`. Then `X² = (a b)³ = Y⁻³` is a scalar, and
it is the square of `ρ = ± (det a)³ / (a b)³`. So `X / ρ` is a reflection. Its root `e`, with `Y e` and `Y² e`, is a basis, and
in these coordinates `X (p, q, r) = ρ (-p + s q + u r, q, r)` and `Y (p, q, r) = (c r, p, q)`.
-/

set_option autoImplicit false

namespace MathlibExt.BraidThreeDimThree

open Module

variable {k V : Type*} [CommRing k] [AddCommGroup V] [Module k V]

/-- No subspace except `0` and `V` is invariant under `a` and `b`. -/
def IsIrreduciblePair (a b : V ≃ₗ[k] V) : Prop :=
  ∀ W : Submodule k V, (∀ v ∈ W, a v ∈ W) → (∀ v ∈ W, b v ∈ W) → W = ⊥ ∨ W = ⊤

/-- Only scalars commute with `a` and `b`. -/
def HasScalarCommutant (a b : V ≃ₗ[k] V) : Prop :=
  ∀ z : V →ₗ[k] V, (∀ v, z (a v) = a (z v)) → (∀ v, z (b v) = b (z v)) → ∃ c : k, ∀ v, z v = c • v

/-- The coordinates of the normal form. -/
structure NormalForm (X Y : V ≃ₗ[k] V) where
  Ψ : V ≃ₗ[k] k × k × k
  (c ρ s u : k)
  c_ne : c ≠ 0
  ρ_ne : ρ ≠ 0
  hX : ∀ v, Ψ (X v) = ρ • refl s u (Ψ v)
  hY : ∀ v, Ψ (Y v) = (c * (Ψ v).2.2, (Ψ v).1, (Ψ v).2.1)

/-- A reflection and an automorphism whose cube is a scalar, without a common invariant subspace. -/
theorem exists_normalForm_aux (hk : IsField k) (hV : finrank k V = 3) {X Y : V ≃ₗ[k] V} {c ρ : k} (hc : c ≠ 0) (hρ : ρ ≠ 0)
    (hY3 : ∀ v, Y (Y (Y v)) = c • v) (hX2 : ∀ v, X (X v) = ρ ^ 2 • v)
    (hinv : ∀ W : Submodule k V, (∀ v ∈ W, X v ∈ W) → (∀ v ∈ W, Y v ∈ W) → W = ⊥ ∨ W = ⊤)
    {W : Submodule k V} (hW : ∀ v, v ∈ W ↔ X v = -ρ • v) (hW1 : finrank k W = 1) : Nonempty (NormalForm X Y) := by
  letI := hk.toField
  haveI : FiniteDimensional k V := FiniteDimensional.of_finrank_pos (by rw [hV]; norm_num)
  obtain ⟨⟨e, heW⟩, he0, hspan⟩ := finrank_eq_one_iff'.1 hW1
  have he : e ≠ 0 := fun h => he0 (Subtype.ext h)
  have hXe : X e = -ρ • e := (hW e).1 heW
  -- `X v = ρ v + ρ f(v) e`
  have hf : ∀ v, ∃ t : k, X v = ρ • v + (ρ * t) • e := fun v => by
    have h1 : X v - ρ • v ∈ W := (hW _).2 (by
      rw [map_sub, hX2, map_smul, smul_sub, smul_smul, neg_smul, neg_mul, neg_smul, sq]; abel)
    obtain ⟨t, ht⟩ := hspan ⟨_, h1⟩
    refine ⟨ρ⁻¹ * t, ?_⟩
    rw [← mul_assoc, mul_inv_cancel₀ hρ, one_mul]
    have h2 : t • e = X v - ρ • v := congrArg Subtype.val ht
    rw [h2]; abel
  obtain ⟨s, hs⟩ := hf (Y e)
  obtain ⟨u, hu⟩ := hf (Y (Y e))
  obtain ⟨w, hw⟩ : ∃ w : Fin 3 → V, w = ![e, Y e, Y (Y e)] := ⟨_, rfl⟩
  have w0 : w 0 = e := by rw [hw]; rfl
  have w1 : w 1 = Y e := by rw [hw]; rfl
  have w2 : w 2 = Y (Y e) := by rw [hw]; rfl
  have hm : ∀ i, w i ∈ Submodule.span k (Set.range w) := fun i => Submodule.subset_span ⟨i, rfl⟩
  have hspanW : Submodule.span k (Set.range w) = ⊤ := by
    refine (hinv _ (fun v hv => ?_) (fun v hv => ?_)).resolve_left fun h => ?_
    · obtain ⟨t, ht⟩ := hf v
      rw [ht]
      exact Submodule.add_mem _ (Submodule.smul_mem _ _ hv) (Submodule.smul_mem _ _ (w0 ▸ hm 0))
    · have : (Submodule.span k (Set.range w)).map (Y : V →ₗ[k] V) ≤ Submodule.span k (Set.range w) := by
        rw [Submodule.map_span, Submodule.span_le]
        rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
        fin_cases i
        · change Y (w 0) ∈ _; rw [w0, ← w1]; exact hm 1
        · change Y (w 1) ∈ _; rw [w1, ← w2]; exact hm 2
        · change Y (w 2) ∈ _; rw [w2, hY3, ← w0]; exact Submodule.smul_mem _ _ (hm 0)
      exact this ⟨v, hv, rfl⟩
    · have := hm 0
      rw [h, Submodule.mem_bot, w0] at this
      exact he this
  let B : Basis (Fin 3) k V := basisOfTopLeSpanOfCardEqFinrank w hspanW.ge (by rw [hV]; rfl)
  have hB : ∀ i, B i = w i := fun i => by simp [B]
  let Θ : (k × k × k) →ₗ[k] V :=
    { toFun := fun t => t.1 • e + t.2.1 • Y e + t.2.2 • Y (Y e)
      map_add' := fun x y => by simp only [Prod.fst_add, Prod.snd_add, add_smul]; abel
      map_smul' := fun a x => by simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, mul_smul, smul_add, RingHom.id_apply] }
  have hΘ : ∀ t, Θ t = B.equivFun.symm ![t.1, t.2.1, t.2.2] := fun t => by
    rw [Basis.equivFun_symm_apply, Fin.sum_univ_three, hB, hB, hB, w0, w1, w2]; rfl
  have hbij : Function.Bijective Θ := by
    constructor
    · intro x y hxy
      rw [hΘ, hΘ] at hxy
      have h := B.equivFun.symm.injective hxy
      exact Prod.ext (congrFun h 0) (Prod.ext (congrFun h 1) (congrFun h 2))
    · intro v
      refine ⟨(B.equivFun v 0, B.equivFun v 1, B.equivFun v 2), ?_⟩
      rw [hΘ, LinearEquiv.symm_apply_eq]
      funext i; fin_cases i <;> rfl
  let Ψ := (LinearEquiv.ofBijective Θ hbij).symm
  have hΨ : ∀ v t, v = Θ t → Ψ v = t := fun v t h => by
    rw [h]; exact (LinearEquiv.ofBijective Θ hbij).symm_apply_apply t
  have hΨ' : ∀ v, v = Θ (Ψ v) := fun v => ((LinearEquiv.ofBijective Θ hbij).apply_symm_apply v).symm
  refine ⟨⟨Ψ, c, ρ, s, u, hc, hρ, fun v => hΨ _ _ ?_, fun v => hΨ _ _ ?_⟩⟩
  · conv_lhs => rw [hΨ' v]
    change X ((Ψ v).1 • e + (Ψ v).2.1 • Y e + (Ψ v).2.2 • Y (Y e)) =
      (ρ * (-(Ψ v).1 + s * (Ψ v).2.1 + u * (Ψ v).2.2)) • e + (ρ * (Ψ v).2.1) • Y e + (ρ * (Ψ v).2.2) • Y (Y e)
    rw [map_add, map_add, map_smul, map_smul, map_smul, hXe, hs, hu]
    module
  · conv_lhs => rw [hΨ' v]
    change Y ((Ψ v).1 • e + (Ψ v).2.1 • Y e + (Ψ v).2.2 • Y (Y e)) =
      (c * (Ψ v).2.2) • e + (Ψ v).1 • Y e + (Ψ v).2.1 • Y (Y e)
    rw [map_add, map_add, map_smul, map_smul, map_smul, hY3]
    module

/-- **The normal form.** -/
theorem exists_normalForm [CharZero k] (hk : IsField k) (hV : finrank k V = 3) {a b : V ≃ₗ[k] V} (hab : a * b * a = b * a * b)
    (hirr : IsIrreduciblePair a b) (hcom : HasScalarCommutant a b) : Nonempty (NormalForm (a * b * a) (a * b)⁻¹) := by
  letI := hk.toField
  haveI : FiniteDimensional k V := FiniteDimensional.of_finrank_pos (by rw [hV]; norm_num)
  haveI : Nontrivial V := Module.nontrivial_of_finrank_pos (R := k) (by rw [hV]; norm_num)
  obtain ⟨X, hX⟩ : ∃ X, X = a * b * a := ⟨_, rfl⟩
  obtain ⟨Y, hY⟩ : ∃ Y, Y = (a * b)⁻¹ := ⟨_, rfl⟩
  have haYX : a = Y * X := by rw [hX, hY]; group
  have hbXY : b = X * Y := by rw [hX, hY, hab]; group
  have hXX : X * X = (a * b) * (a * b) * (a * b) := by
    calc X * X = (a * b * a) * (b * a * b) := by rw [hX]; nth_rewrite 2 [hab]; rfl
      _ = _ := by group
  have hXa : X * a = b * X := by rw [hX]; nth_rewrite 1 [hab]; group
  have hXb : X * b = a * X := by
    rw [hX]
    calc a * b * a * b = a * (b * a * b) := by group
      _ = _ := by rw [← hab]
  -- `X²` is a scalar
  obtain ⟨z, hz⟩ := hcom ((X * X : V ≃ₗ[k] V) : V →ₗ[k] V)
    (fun v => by
      have : X * X * a = a * (X * X) := by rw [mul_assoc, hXa, ← mul_assoc, hXb, mul_assoc]
      exact congrArg (fun g : V ≃ₗ[k] V => g v) this)
    (fun v => by
      have : X * X * b = b * (X * X) := by rw [mul_assoc, hXb, ← mul_assoc, hXa, mul_assoc]
      exact congrArg (fun g : V ≃ₗ[k] V => g v) this)
  have hz' : ∀ v, X (X v) = z • v := hz
  obtain ⟨v₀, hv₀⟩ := exists_ne (0 : V)
  have hz0 : z ≠ 0 := fun h => by
    have := hz' v₀
    rw [h, zero_smul] at this
    exact hv₀ (X.injective (X.injective (by rw [this, map_zero, map_zero])))
  -- a square root of the scalar
  obtain ⟨d, hd⟩ : ∃ d, d = LinearMap.det (a : V →ₗ[k] V) := ⟨_, rfl⟩
  have hdb : LinearMap.det (b : V →ₗ[k] V) = d := by
    have h := congrArg (fun g : V ≃ₗ[k] V => LinearMap.det (g : V →ₗ[k] V)) hXa
    change LinearMap.det ((X : V →ₗ[k] V) * (a : V →ₗ[k] V)) = LinearMap.det ((b : V →ₗ[k] V) * (X : V →ₗ[k] V)) at h
    rw [map_mul, map_mul, ← hd] at h
    have hx : LinearMap.det (X : V →ₗ[k] V) ≠ 0 := (LinearEquiv.isUnit_det' X).ne_zero
    exact mul_right_cancel₀ hx (by rw [← h, mul_comm])
  have hz6 : z ^ 3 = d ^ 6 := by
    have h1 : (X : V →ₗ[k] V) * (X : V →ₗ[k] V) = z • (1 : V →ₗ[k] V) := LinearMap.ext hz'
    have h2 : (X : V →ₗ[k] V) = (a : V →ₗ[k] V) * (b : V →ₗ[k] V) * (a : V →ₗ[k] V) := by rw [hX]; rfl
    have h3 := congrArg LinearMap.det h1
    rw [LinearMap.det_smul, hV, map_one, h2, map_mul, map_mul, map_mul, ← hd, hdb] at h3
    linear_combination -h3
  have hd0 : d ≠ 0 := fun h => hz0 (by rw [h] at hz6; simpa using hz6)
  obtain ⟨ρ, hρ⟩ : ∃ ρ, ρ = d ^ 3 * z⁻¹ := ⟨_, rfl⟩
  have hρ2 : ρ ^ 2 = z := by
    rw [hρ, mul_pow, ← pow_mul, ← hz6]
    calc z ^ 3 * z⁻¹ ^ 2 = z * (z * z⁻¹) ^ 2 := by ring
      _ = z := by rw [mul_inv_cancel₀ hz0]; ring
  have hρ0 : ρ ≠ 0 := fun h => hz0 (by rw [← hρ2, h]; ring)
  have hX2 : ∀ v, X (X v) = ρ ^ 2 • v := fun v => by rw [hρ2]; exact hz' v
  have hY3 : ∀ v, Y (Y (Y v)) = z⁻¹ • v := fun v => by
    have h1 : ((a * b) * (a * b) * (a * b)) (z⁻¹ • v) = v := by
      rw [← hXX]
      change X (X (z⁻¹ • v)) = v
      rw [hz', smul_smul, mul_inv_cancel₀ hz0, one_smul]
    have h2 : Y * (Y * Y) * ((a * b) * (a * b) * (a * b)) = 1 := by rw [hY]; group
    calc Y (Y (Y v)) = (Y * (Y * Y)) (((a * b) * (a * b) * (a * b)) (z⁻¹ • v)) := by rw [h1]; rfl
      _ = (Y * (Y * Y) * ((a * b) * (a * b) * (a * b))) (z⁻¹ • v) := rfl
      _ = z⁻¹ • v := by rw [h2]; rfl
  have hinv : ∀ W : Submodule k V, (∀ v ∈ W, X v ∈ W) → (∀ v ∈ W, Y v ∈ W) → W = ⊥ ∨ W = ⊤ := fun W h1 h2 =>
    hirr W (fun v hv => by rw [haYX]; exact h2 _ (h1 _ hv)) (fun v hv => by rw [hbXY]; exact h1 _ (h2 _ hv))
  -- the two eigenspaces of `X`
  let E : k → Submodule k V := fun t =>
    { carrier := {v | X v = t • v}
      add_mem' := fun {v w} hv hw => by
        change X (v + w) = t • (v + w); rw [map_add, show X v = _ from hv, show X w = _ from hw, smul_add]
      zero_mem' := by change X 0 = t • (0 : V); rw [map_zero, smul_zero]
      smul_mem' := fun x v hv => by
        change X (x • v) = t • (x • v); rw [map_smul, show X v = _ from hv, smul_comm] }
  have hE : ∀ t v, v ∈ E t ↔ X v = t • v := fun _ _ => Iff.rfl
  have h2ρ : 2 * ρ ≠ 0 := mul_ne_zero two_ne_zero hρ0
  have hcompl : IsCompl (E ρ) (E (-ρ)) := by
    refine isCompl_iff.2 ⟨Submodule.disjoint_def.2 fun v h1 h2 => ?_, codisjoint_iff.2 (eq_top_iff.2 fun v _ => ?_)⟩
    · rw [hE] at h1 h2
      have h3 : (2 * ρ) • v = 0 := by
        have : ρ • v = -ρ • v := h1.symm.trans h2
        rw [two_mul, add_smul]; nth_rewrite 2 [this]; rw [neg_smul, add_neg_cancel]
      exact (smul_eq_zero.1 h3).resolve_left h2ρ
    · refine Submodule.mem_sup.2 ⟨(2 * ρ)⁻¹ • (ρ • v + X v), Submodule.smul_mem _ _ ?_, (2 * ρ)⁻¹ • (ρ • v - X v),
        Submodule.smul_mem _ _ ?_, ?_⟩
      · rw [hE, map_add, map_smul, hX2]; module
      · rw [hE, map_sub, map_smul, hX2]; module
      · rw [← smul_add, show ρ • v + X v + (ρ • v - X v) = (2 * ρ) • v by module, smul_smul, inv_mul_cancel₀ h2ρ, one_smul]
  have hdim : finrank k (E ρ) + finrank k (E (-ρ)) = 3 := by rw [Submodule.finrank_add_eq_of_isCompl hcompl, hV]
  -- `X` is not a scalar
  have hns : ∀ t, E t ≠ ⊤ := fun t ht => by
    have h1 : ∀ v, X v = t • v := fun v => (hE t v).1 (ht ▸ Submodule.mem_top)
    obtain ⟨x, hx⟩ := hcom (Y : V →ₗ[k] V)
      (fun v => by rw [haYX]; change Y (Y (X v)) = Y (X (Y v)); rw [h1, h1, map_smul])
      (fun v => by rw [hbXY]; change Y (X (Y v)) = X (Y (Y v)); rw [h1, h1, map_smul])
    have h3 := hinv (Submodule.span k {v₀})
      (fun v hv => by rw [h1]; exact Submodule.smul_mem _ _ hv)
      (fun v hv => by rw [show Y v = _ from hx v]; exact Submodule.smul_mem _ _ hv)
    have h4 : finrank k (Submodule.span k {v₀}) = 1 := finrank_span_singleton hv₀
    rcases h3 with h3 | h3
    · rw [h3, finrank_bot] at h4; omega
    · rw [h3, finrank_top, hV] at h4; omega
  have hlt : ∀ t, finrank k (E t) < 3 := fun t => hV ▸ Submodule.finrank_lt (hns t)
  rw [← hX, ← hY]
  have h1 := hlt ρ
  have h2 := hlt (-ρ)
  rcases (by omega : finrank k (E (-ρ)) = 1 ∨ finrank k (E ρ) = 1) with h | h
  · exact exists_normalForm_aux hk hV (inv_ne_zero hz0) hρ0 hY3 hX2 hinv (hE (-ρ)) h
  · refine exists_normalForm_aux hk hV (inv_ne_zero hz0) (neg_ne_zero.2 hρ0) hY3 (fun v => by rw [neg_sq]; exact hX2 v) hinv
      (W := E ρ) (fun v => by rw [neg_neg]; exact hE ρ v) h

end MathlibExt.BraidThreeDimThree
