import BraidKnotOctonion.KohnoBCDRMatrix
import BraidKnotOctonion.KohnoBCDRMatrixBraid
import Mathlib.Data.Fintype.Sort

/-!
# The braid relation for `rCheckT`, on any finite linear order

`KohnoBCDRMatrix` defines `Ř` (`rCheckT`) on `V ⊗ V`, `V = I → K`, for a finite linear order `I`
with an order-reversing involution `ι` and unit weights `d`. `KohnoBCDRMatrixBraid` proves the braid
relation for the operator `rMat` on `K^N`. This file identifies the two on `Fin N`
(`rCheckT_rev_eq_rMat`) and carries the braid relation to every `I`:

* `rCheckT_isBraiding`: `Ř` satisfies the braid relation whenever
  `d_{ι a} q^{#{x | a ≤ x < ι a}} = ρ d_a` for `a < ι a`, where `ρ` is a unit with
  `ρ - ρ⁻¹ = q - q⁻¹`, and `ρ = q` if `I` has an odd number of elements.
* `rCheckT_so_isBraiding`, `rCheckT_sp_isBraiding`: the weights of `so(N)` and `sp(N)` on `Fin N`.

An order-reversing involution of a finite linear order is unique, so the order isomorphism
`Fin N ≃o I` takes `Fin.rev` to `ι`, and the coordinates of `K^N` to those of `I → K`.

-- Ref: [faddeev-reshetikhin-takhtajan1988] "Quantization of Lie groups and Lie algebras"
-/

namespace QOU.KohnoBCD.RMatrixBraid

open TensorProduct RMatrix HeckeTemperleyLieb.YangBaxterBraidAction

section Coord

variable {K I : Type*} [CommRing K] [LinearOrder I] [Fintype I]

lemma coord_tmul (a b x y : I) :
    (tEquiv (K := K) (I := I)).symm (Pi.basisFun K I a ⊗ₜ Pi.basisFun K I b) (x, y) =
      if x = a ∧ y = b then 1 else 0 := by
  rw [Pi.basisFun_apply, Pi.basisFun_apply, tEquiv_symm_tmul, ev_apply]
  simp only [Prod.mk.injEq]

/-- The coordinates of `Ř (e_a ⊗ e_b)`. -/
lemma coord_rCheckT (ι : I → I) (q q' : K) (d : I → Kˣ) (a b : I) (p : I × I) :
    (tEquiv (K := K) (I := I)).symm
      (rCheckT ι q q' d (Pi.basisFun K I a ⊗ₜ Pi.basisFun K I b)) p =
      rCheck ι q q' d (ev (a, b)) p := by
  rw [rCheckT, LinearEquiv.conj_apply_apply, LinearEquiv.symm_apply_apply, Pi.basisFun_apply,
    Pi.basisFun_apply, tEquiv_symm_tmul]

end Coord

/-- On `Fin N` with `Fin.rev`, the operator `rCheckT` is `rMat`. -/
theorem rCheckT_rev_eq_rMat {K : Type*} [CommRing K] {N : ℕ} (q q' : K) (d : Fin N → Kˣ) :
    rCheckT Fin.rev q q' d = rMat q q' d := by
  refine tensor_ext fun a b => (tEquiv (K := K) (I := Fin N)).symm.injective ?_
  funext p
  obtain ⟨x, y⟩ := p
  have hs : (tEquiv (K := K) (I := Fin N)).symm (∑ i, if a < i then
      ((d i * (d a)⁻¹ : Kˣ) : K) • e i.rev ⊗ₜ e i else 0) (x, y) =
      if y = x.rev ∧ a < y then (d y : K) * ((d a)⁻¹ : Kˣ) else 0 := by
    rw [map_sum, Finset.sum_apply, Finset.sum_eq_single y]
    · by_cases h : a < y
      · rw [if_pos h, map_smul, Pi.smul_apply, coord_tmul, smul_eq_mul, Units.val_mul, mul_ite,
          mul_one, mul_zero]
        exact if_congr ⟨fun hh => ⟨by rw [hh.1, Fin.rev_rev], h⟩,
          fun hh => ⟨by rw [hh.1, Fin.rev_rev], rfl⟩⟩ rfl rfl
      · rw [if_neg h, LinearEquiv.map_zero, if_neg fun hh => h hh.2]; rfl
    · intro i _ hi
      by_cases h : a < i
      · rw [if_pos h, map_smul, Pi.smul_apply, coord_tmul, if_neg fun hh => hi hh.2.symm, smul_zero]
      · rw [if_neg h, LinearEquiv.map_zero, Pi.zero_apply]
    · exact fun h => absurd (Finset.mem_univ _) h
  have hr : ∀ i : Fin N, i.rev.rev = i := Fin.rev_rev
  refine (coord_rCheckT _ _ _ _ _ _ _).trans ?_
  rw [rCheck_single_apply, rMat_apply, rVal]
  by_cases hb : b = a.rev
  · rw [if_pos hb, map_sub, map_add, map_smul, map_smul, map_smul, Pi.sub_apply, Pi.add_apply,
      Pi.smul_apply, Pi.smul_apply, Pi.smul_apply, hs, coord_tmul, coord_tmul]
    simp only [smul_eq_mul]
    clear hs
    grind (splits := 24)
  · rw [if_neg hb, map_add, map_smul, map_smul, Pi.add_apply, Pi.smul_apply, Pi.smul_apply,
      coord_tmul, coord_tmul]
    simp only [smul_eq_mul]
    clear hs
    grind (splits := 24)

section Transport

universe u

variable {K V W : Type u} [CommRing K] [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]

/-- The braid relation is invariant under an isomorphism `φ : V ≃ W`. -/
lemma isBraiding_of_conj (φ : V ≃ₗ[K] W) {c : Module.End K (V ⊗[K] V)}
    {c' : Module.End K (W ⊗[K] W)}
    (h : ∀ x, c' (TensorProduct.congr φ φ x) = TensorProduct.congr φ φ (c x))
    (hc : IsBraiding c) : IsBraiding c' := by
  let Φ := TensorProduct.congr (TensorProduct.congr φ φ) φ
  have h1 (x) : leg12 c' (Φ x) = Φ (leg12 c x) := by
    refine LinearMap.congr_fun (f := leg12 c' ∘ₗ Φ.toLinearMap) (g := Φ.toLinearMap ∘ₗ leg12 c)
      (TensorProduct.ext (LinearMap.ext fun x => LinearMap.ext fun t => ?_)) x
    exact congrArg (· ⊗ₜ φ t) (h x)
  have h2 (x) : leg23 c' (Φ x) = Φ (leg23 c x) := by
    refine LinearMap.congr_fun (f := leg23 c' ∘ₗ Φ.toLinearMap) (g := Φ.toLinearMap ∘ₗ leg23 c)
      (TensorProduct.ext_threefold fun u v t => ?_) x
    have e (y : V ⊗[K] V) : (TensorProduct.assoc K W W W).symm (φ u ⊗ₜ TensorProduct.congr φ φ y) =
        Φ ((TensorProduct.assoc K V V V).symm (u ⊗ₜ y)) := by
      induction y using TensorProduct.induction_on with
      | zero => simp only [tmul_zero, map_zero]
      | tmul a b => rfl
      | add a b ha hb => simp only [tmul_add, map_add, ha, hb]
    exact (congrArg (fun y => (TensorProduct.assoc K W W W).symm (φ u ⊗ₜ y)) (h (v ⊗ₜ t))).trans
      (e _)
  refine LinearMap.ext fun y => ?_
  obtain ⟨x, rfl⟩ := Φ.surjective y
  have := LinearMap.congr_fun hc x
  simp only [Module.End.mul_apply] at this ⊢
  rw [h1, h2, h1, h2, h1, h2, this]

end Transport

section General

universe u

variable {K : Type u} [CommRing K] {I : Type u} [LinearOrder I] [Fintype I]

/-- **The braid relation for `Ř` on any finite linear order** `I` with an order-reversing
involution `ι`, over any commutative ring. -/
theorem rCheckT_isBraiding {ι : I → I} {q q' ρ ρ' : K} (hι : ∀ a, ι (ι a) = a)
    (hlt : ∀ a b, a < b → ι b < ι a) (hq : q * q' = 1) (hρ : ρ * ρ' = 1)
    (h0 : q - q' + ρ' - ρ = 0) (hN : Odd (Fintype.card I) → ρ = q) (d : I → Kˣ)
    (hd : ∀ a, a < ι a →
      (d (ι a) : K) * q ^ (Finset.univ.filter fun x => a ≤ x ∧ x < ι a).card = ρ * d a) :
    IsBraiding (rCheckT ι q q' d) := by
  let f : Fin (Fintype.card I) ≃o I := Fintype.orderIsoFinOfCardEq I rfl
  have hf (i) : ι (f i) = f i.rev := by
    have h := (StrictMono.range_inj (f := fun i => ι (f i.rev)) (g := f)
      (fun i j hij => hlt _ _ (f.strictMono (Fin.rev_lt_rev.mpr hij))) f.strictMono).mp (by
        rw [f.surjective.range_eq]
        exact Set.range_eq_univ.mpr fun a => ⟨(f.symm (ι a)).rev, by
          rw [Fin.rev_rev, f.apply_symm_apply, hι]⟩)
    have := congrFun h i.rev
    rwa [Fin.rev_rev] at this
  let φ : (Fin (Fintype.card I) → K) ≃ₗ[K] (I → K) := LinearEquiv.funCongrLeft K K f.symm.toEquiv
  have hB := rMat_isBraiding hq hρ h0 hN (d ∘ f) fun i hi => by
    have hi' : f i < ι (f i) := by rw [hf]; exact f.lt_iff_lt.mpr hi
    have hc : (Finset.univ.filter fun x => f i ≤ x ∧ x < ι (f i)).card = (i.rev : ℕ) - i := by
      rw [← Fin.card_Ico, ← Finset.card_map f.toEquiv.toEmbedding]
      congr 1
      ext x
      obtain ⟨j, rfl⟩ := f.surjective x
      rw [hf]
      simp
    have := hd (f i) hi'
    rwa [hc, hf] at this
  rw [← rCheckT_rev_eq_rMat] at hB
  have hφ (i) : φ (Pi.basisFun K _ i) = Pi.basisFun K I (f i) := by
    funext x
    obtain ⟨j, rfl⟩ := f.surjective x
    simp [φ, LinearEquiv.funCongrLeft_apply, LinearMap.funLeft_apply, Pi.single_apply]
  have hc (z) (i j) : (tEquiv (K := K) (I := I)).symm (TensorProduct.congr φ φ z) (f i, f j) =
      (tEquiv (K := K)).symm z (i, j) := by
    refine LinearMap.congr_fun
      (f := LinearMap.proj (f i, f j) ∘ₗ (tEquiv (K := K) (I := I)).symm.toLinearMap ∘ₗ
        (TensorProduct.congr φ φ).toLinearMap)
      (g := LinearMap.proj (i, j) ∘ₗ (tEquiv (K := K)).symm.toLinearMap)
      (tensor_ext fun a b => ?_) z
    change (tEquiv (K := K) (I := I)).symm (φ (Pi.basisFun K _ a) ⊗ₜ φ (Pi.basisFun K _ b)) _ =
      (tEquiv (K := K)).symm (Pi.basisFun K _ a ⊗ₜ Pi.basisFun K _ b) _
    rw [hφ, hφ, coord_tmul, coord_tmul]
    simp only [f.injective.eq_iff]
  refine isBraiding_of_conj φ (fun x => ?_) hB
  refine LinearMap.congr_fun (f := rCheckT ι q q' d ∘ₗ (TensorProduct.congr φ φ).toLinearMap)
    (g := (TensorProduct.congr φ φ).toLinearMap ∘ₗ rCheckT Fin.rev q q' (d ∘ f))
    (tensor_ext fun a b => (tEquiv (K := K) (I := I)).symm.injective ?_) x
  funext p
  obtain ⟨x, y⟩ := p
  obtain ⟨x, rfl⟩ := f.surjective x
  obtain ⟨y, rfl⟩ := f.surjective y
  refine Eq.trans ?_ ((hc _ x y).trans (coord_rCheckT _ _ _ _ _ _ _)).symm
  change (tEquiv (K := K) (I := I)).symm
    (rCheckT ι q q' d (φ (Pi.basisFun K _ a) ⊗ₜ φ (Pi.basisFun K _ b))) _ = _
  rw [hφ, hφ, coord_rCheckT, rCheck_single_apply, rCheck_single_apply]
  simp only [hf, f.injective.eq_iff, f.lt_iff_lt, Function.comp_apply]

/-- **`so(N)`, every `N`**: `rCheckT` with the weights `s^{2ρ_i}` satisfies the braid relation. -/
theorem rCheckT_so_isBraiding (s : Kˣ) (N : ℕ) : IsBraiding
    (rCheckT Fin.rev (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (soWeight (N := N) s)) := by
  rw [rCheckT_rev_eq_rMat]; exact so_isBraiding s N

/-- **`sp(N)`, every even `N`**: `rCheckT` with the weights `ε_i s^{2ρ_i}` satisfies the braid
relation. -/
theorem rCheckT_sp_isBraiding (s : Kˣ) {N : ℕ} (hN : Even N) : IsBraiding
    (rCheckT Fin.rev (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (spWeight (N := N) s)) := by
  rw [rCheckT_rev_eq_rMat]; exact sp_isBraiding s hN

end General

end QOU.KohnoBCD.RMatrixBraid
