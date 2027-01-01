import MathlibExt.ThreeSymmetricSphereProduct
import Mathlib.Data.Complex.BigOperators
import Mathlib.LinearAlgebra.Complex.Module
import Mathlib.LinearAlgebra.Trace

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Complexification of a real nearly Kähler structure

A real space `V` with basis `b` sits in a complex space `W` with basis `b'` by a map `j`
(`IsComplexification`). Linear maps, bilinear maps and forms of `V` extend to `W`, and so does a
nearly Kähler structure (`IsComplexification.exists_structure`).

If the complexified Lie algebra is `𝔰𝔬(3, ℂ) ⊕ 𝔰𝔬(3, ℂ)`, then the metric gives a positive invariant
form on the real Lie algebra (`exists_invariant_form`). The reason is an identity on
`𝔰𝔬(3) ⊕ 𝔰𝔬(3)`: the operator of the sum of the two dot products with respect to the metric is a
combination of the identity and of a square. So its value on a real vector is a sum of squares, and
the sum of the dot products is, up to a factor, a real and definite form.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1.
-/

namespace MathlibExt.ThreeSymmetric

open Module So3

/-- The trace as a sum over a basis. -/
theorem trace_eq_sum_coord {ι R M : Type*} [Fintype ι] [CommRing R] [AddCommGroup M] [Module R M]
    (b : Basis ι R M) (f : M →ₗ[R] M) : LinearMap.trace R M f = ∑ i, b.repr (f (b i)) i := by
  have := Module.Finite.of_basis b
  have := Module.Free.of_basis b
  have e : f = ∑ i, (b.coord i).smulRight (f (b i)) := b.ext fun k => by
    rw [LinearMap.sum_apply, Finset.sum_eq_single k]
    · rw [LinearMap.smulRight_apply, Basis.coord_apply, b.repr_self, Finsupp.single_eq_same,
        one_smul]
    · intro i _ hi
      rw [LinearMap.smulRight_apply, Basis.coord_apply, b.repr_self,
        Finsupp.single_eq_of_ne hi, zero_smul]
    · exact fun hk => (hk (Finset.mem_univ _)).elim
  conv_lhs => rw [e, map_sum]
  exact Finset.sum_congr rfl fun i _ => LinearMap.trace_smulRight _ _

variable {ι V : Type*} [Fintype ι] [AddCommGroup V] [Module ℝ V]

/-- `j` presents the complex vector space `W` as the complexification of `V`. -/
structure IsComplexification {W : Type*} [AddCommGroup W] [Module ℂ W] (b : Basis ι ℝ V)
    (b' : Basis ι ℂ W) (j : V →+ W) : Prop where
  smul : ∀ (r : ℝ) v, j (r • v) = (r : ℂ) • j v
  basis : ∀ i, j (b i) = b' i

section Extend

variable {W : Type*} [AddCommGroup W] [Module ℂ W] {b : Basis ι ℝ V} {b' : Basis ι ℂ W}
  {j : V →+ W} (h : IsComplexification b b' j)
include h

/-- The image of a vector in the basis of the complex space. -/
theorem IsComplexification.sum (v : V) : j v = ∑ i, (b.repr v i : ℂ) • b' i := by
  conv_lhs => rw [← b.sum_repr v]
  rw [map_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [h.smul, h.basis]

omit [Fintype ι] in
/-- Complex linear maps are equal if they agree on the real space. -/
theorem IsComplexification.ext {N : Type*} [AddCommGroup N] [Module ℂ N] {f f' : W →ₗ[ℂ] N}
    (H : ∀ v, f (j v) = f' (j v)) : f = f' :=
  b'.ext fun i => by rw [← h.basis, H]

/-- The extension of a linear map. -/
theorem IsComplexification.exists_map (T : V →ₗ[ℝ] V) :
    ∃ T' : W →ₗ[ℂ] W, ∀ v, T' (j v) = j (T v) := by
  refine ⟨b'.constr ℂ fun i => j (T (b i)), fun v => ?_⟩
  conv_rhs => rw [← b.sum_repr v, map_sum, map_sum]
  rw [h.sum, map_sum]
  exact Finset.sum_congr rfl fun i _ => by
    rw [map_smul, Basis.constr_basis, map_smul, h.smul]

/-- The extension of a bilinear map. -/
theorem IsComplexification.exists_bilin (T : V →ₗ[ℝ] V →ₗ[ℝ] V) :
    ∃ T' : W →ₗ[ℂ] W →ₗ[ℂ] W, ∀ v u, T' (j v) (j u) = j (T v u) := by
  choose F hF using fun i => h.exists_map (T (b i))
  refine ⟨b'.constr ℂ F, fun v u => ?_⟩
  conv_rhs => rw [← b.sum_repr v, map_sum, LinearMap.sum_apply, map_sum]
  rw [h.sum v, map_sum, LinearMap.sum_apply]
  exact Finset.sum_congr rfl fun i _ => by
    rw [map_smul, Basis.constr_basis, LinearMap.smul_apply, hF, map_smul, LinearMap.smul_apply,
      h.smul]

/-- The extension of a bilinear form. -/
theorem IsComplexification.exists_form (T : LinearMap.BilinForm ℝ V) :
    ∃ T' : LinearMap.BilinForm ℂ W, ∀ v u, T' (j v) (j u) = (T v u : ℂ) := by
  have one : ∀ f : V →ₗ[ℝ] ℝ, ∃ f' : W →ₗ[ℂ] ℂ, ∀ v, f' (j v) = (f v : ℂ) := fun f => by
    refine ⟨b'.constr ℂ fun i => (f (b i) : ℂ), fun v => ?_⟩
    conv_rhs => rw [← b.sum_repr v, map_sum, Complex.ofReal_sum]
    rw [h.sum, map_sum]
    exact Finset.sum_congr rfl fun i _ => by
      rw [map_smul, Basis.constr_basis, map_smul, smul_eq_mul, smul_eq_mul, Complex.ofReal_mul]
  choose F hF using fun i => one (T (b i))
  refine ⟨b'.constr ℂ F, fun v u => ?_⟩
  conv_rhs => rw [← b.sum_repr v, map_sum, LinearMap.sum_apply, Complex.ofReal_sum]
  rw [h.sum v, map_sum, LinearMap.sum_apply]
  exact Finset.sum_congr rfl fun i _ => by
    rw [map_smul, Basis.constr_basis, LinearMap.smul_apply, hF, map_smul, LinearMap.smul_apply,
      smul_eq_mul, smul_eq_mul, Complex.ofReal_mul]

omit [Fintype ι] in
/-- Two bilinear maps are equal if they are equal on `V`. -/
theorem IsComplexification.ext₂ {N : Type*} [AddCommGroup N] [Module ℂ N]
    {f f' : W →ₗ[ℂ] W →ₗ[ℂ] N} (H : ∀ x y, f (j x) (j y) = f' (j x) (j y)) (X Y : W) :
    f X Y = f' X Y :=
  LinearMap.congr_fun₂ (h.ext fun x => h.ext fun y => H x y) X Y

/-- The coordinates of the image are the coordinates of the vector. -/
theorem IsComplexification.repr (v : V) (i : ι) : b'.repr (j v) i = (b.repr v i : ℂ) := by
  rw [h.sum, map_sum, Finset.sum_apply', Finset.sum_eq_single i]
  · rw [map_smul, Finsupp.smul_apply, b'.repr_self, Finsupp.single_eq_same, smul_eq_mul, mul_one]
  · intro k _ hk
    rw [map_smul, Finsupp.smul_apply, b'.repr_self, Finsupp.single_eq_of_ne hk.symm, smul_zero]
  · exact fun hi => (hi (Finset.mem_univ _)).elim

/-- The trace of the extension is the trace. -/
theorem IsComplexification.trace {T : V →ₗ[ℝ] V} {T' : W →ₗ[ℂ] W} (hT : ∀ v, T' (j v) = j (T v)) :
    LinearMap.trace ℂ W T' = (LinearMap.trace ℝ V T : ℂ) := by
  rw [trace_eq_sum_coord b, trace_eq_sum_coord b', Complex.ofReal_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [← h.basis, hT, h.repr]

/-- The real space embeds. -/
theorem IsComplexification.injective (x y : V) (hxy : j x = j y) : x = y :=
  b.repr.injective <| Finsupp.ext fun i => Complex.ofReal_injective (by
    rw [← h.repr, ← h.repr, hxy])

/-- **The extension of a nearly Kähler structure.** The metric, the operator `K` and the connection
extend to the complexification and have the same properties. -/
theorem IsComplexification.exists_structure {br : V →ₗ[ℝ] V →ₗ[ℝ] V} {br' : W →ₗ[ℂ] W →ₗ[ℂ] W}
    (hbr : ∀ x y, j (br x y) = br' (j x) (j y))
    {g : LinearMap.BilinForm ℝ V} {K : V →ₗ[ℝ] V} {Λ : V →ₗ[ℝ] V →ₗ[ℝ] V}
    (hg : Function.Bijective g) (hsymm : ∀ X Y, g X Y = g Y X)
    (hskew : ∀ X Y, g (K X) Y = -g X (K Y)) (hK : ∀ X, K (K X) = -((3 : ℝ) • X))
    (hΛ : IsLeviCivita g br Λ) (hnk : ∀ X, Λ X (K X) = K (Λ X X)) :
    ∃ (g' : LinearMap.BilinForm ℂ W) (K' : W →ₗ[ℂ] W) (Λ' : W →ₗ[ℂ] W →ₗ[ℂ] W),
      (∀ v u, g' (j v) (j u) = (g v u : ℂ)) ∧ (∀ v, K' (j v) = j (K v)) ∧
      (∀ v u, Λ' (j v) (j u) = j (Λ v u)) ∧ Function.Bijective g' ∧ (∀ X Y, g' X Y = g' Y X) ∧
      (∀ X Y, g' (K' X) Y = -g' X (K' Y)) ∧ (∀ X, K' (K' X) = -((3 : ℂ) • X)) ∧
      IsLeviCivita g' br' Λ' ∧ ∀ X, Λ' X (K' X) = K' (Λ' X X) := by
  have := Module.Finite.of_basis b
  obtain ⟨g', hg'⟩ := h.exists_form g
  obtain ⟨K', hK'⟩ := h.exists_map K
  obtain ⟨Λ', hΛ'⟩ := h.exists_bilin Λ
  have polar : ∀ X Y, Λ X (K Y) + Λ Y (K X) = K (Λ X Y) + K (Λ Y X) := fun X Y => by
    have := hnk (X + Y)
    simp only [map_add, LinearMap.add_apply] at this
    rw [hnk X, hnk Y] at this
    linear_combination (norm := abel) this
  have hsurj := hg.2
  have s1 : ∀ X Y, g' X Y = g' Y X := fun X Y =>
    h.ext₂ (f := g') (f' := g'.flip) (fun x y => by
      change g' (j x) (j y) = g' (j y) (j x)
      rw [hg', hg', hsymm]) X Y
  -- the extended form is nondegenerate
  have hinj' : Function.Injective g' := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro X hX
    refine b'.repr.map_eq_zero_iff.1 (Finsupp.ext fun i => ?_)
    obtain ⟨u, hu⟩ := hsurj (b.coord i)
    have e : g' (j u) = b'.coord i := b'.ext fun k => by
      rw [← h.basis, hg', hu, h.basis, Basis.coord_apply, Basis.coord_apply, b.repr_self,
        b'.repr_self]
      by_cases hik : i = k
      · rw [hik, Finsupp.single_eq_same, Finsupp.single_eq_same, Complex.ofReal_one]
      · rw [Finsupp.single_eq_of_ne hik, Finsupp.single_eq_of_ne hik, Complex.ofReal_zero]
    have : b'.coord i X = 0 := by rw [← e, s1, hX]; rfl
    exact this
  have hfin : Module.Finite ℂ W := Module.Finite.of_basis b'
  have hbij : Function.Bijective g' := ⟨hinj',
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank (Subspace.dual_finrank_eq).symm).1
      hinj'⟩
  have s2 : ∀ X Y, g' (K' X) Y = -g' X (K' Y) := fun X Y =>
    h.ext₂ (f := g' ∘ₗ K') (f' := -(g'.compl₂ K')) (fun x y => by
      change g' (K' (j x)) (j y) = -g' (j x) (K' (j y))
      rw [hK', hK', hg', hg', hskew, Complex.ofReal_neg]) X Y
  have s3 : ∀ X, K' (K' X) = -((3 : ℂ) • X) := fun X =>
    LinearMap.congr_fun (h.ext (f := K' ∘ₗ K') (f' := -((3 : ℂ) • (LinearMap.id :
      W →ₗ[ℂ] W))) fun x => by
      change K' (K' (j x)) = -((3 : ℂ) • j x)
      rw [hK', hK', hK, map_neg, h.smul, Complex.ofReal_ofNat]) X
  have s4 : ∀ X Y, Λ' X Y - Λ' Y X = br' X Y := fun X Y =>
    h.ext₂ (f := Λ' - Λ'.flip) (f' := br') (fun x y => by
      change Λ' (j x) (j y) - Λ' (j y) (j x) = _
      rw [hΛ', hΛ', ← map_sub, hΛ.torsionFree, hbr]) X Y
  have s5 : ∀ X Y Z, g' (Λ' X Y) Z + g' Y (Λ' X Z) = 0 := fun X Y Z => by
    have a : ∀ x Y Z, g' (Λ' (j x) Y) Z + g' Y (Λ' (j x) Z) = 0 := fun x Y Z =>
      h.ext₂ (f := g' ∘ₗ Λ' (j x) + g'.compl₂ (Λ' (j x))) (f' := 0) (fun y z => by
        change g' (Λ' (j x) (j y)) (j z) + g' (j y) (Λ' (j x) (j z)) = 0
        rw [hΛ', hΛ', hg', hg', ← Complex.ofReal_add, hΛ.metric, Complex.ofReal_zero]) Y Z
    exact LinearMap.congr_fun (h.ext (f := (g'.flip Z) ∘ₗ Λ'.flip Y + g' Y ∘ₗ Λ'.flip Z) (f' := 0)
      fun x => a x Y Z) X
  have s6 : ∀ X, Λ' X (K' X) = K' (Λ' X X) := fun X => by
    have a := h.ext₂ (f := Λ'.compl₂ K' + (Λ'.compl₂ K').flip) (f' := (Λ' + Λ'.flip).compr₂ K')
      (fun x y => by
        change Λ' (j x) (K' (j y)) + Λ' (j y) (K' (j x)) = K' (Λ' (j x) (j y) + Λ' (j y) (j x))
        rw [hK', hK', hΛ', hΛ', hΛ', hΛ', ← map_add, ← map_add, hK', polar, ← map_add]) X X
    change Λ' X (K' X) + Λ' X (K' X) = K' (Λ' X X + Λ' X X) at a
    rw [map_add, ← two_smul ℂ, ← two_smul ℂ (K' _)] at a
    exact smul_right_injective _ two_ne_zero a
  exact ⟨g', K', Λ', hg', hK', hΛ', hbij, s1, s2, s3, ⟨s4, s5⟩, s6⟩

end Extend

/-- A positive form is nondegenerate. -/
theorem bijective_of_pos [Module.Finite ℝ V] {g : LinearMap.BilinForm ℝ V}
    (hpos : ∀ x, x ≠ 0 → 0 < g x x) : Function.Bijective g := by
  have hinj : Function.Injective g := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro x hx
    by_contra hne
    exact (hpos x hne).ne' (by rw [hx]; rfl)
  exact ⟨hinj, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
    (Subspace.dual_finrank_eq).symm).1 hinj⟩

section Standard

variable {R : Type*} [CommRing R] [IsDomain R]

/-- The invariant scalar product of `𝔰𝔬(3) ⊕ 𝔰𝔬(3)`. -/
def dotSum (X Y : So3 R × So3 R) : R := dot R X.1 Y.1 + dot R X.2 Y.2

omit [IsDomain R] in
/-- The sum of the two dot products is invariant. -/
theorem dotSum_lie (X Y Z : So3 R × So3 R) :
    dotSum (prodLie R X Y) Z = -dotSum Y (prodLie R X Z) := by
  simp only [dotSum, prodLie_apply, dot_lie]; ring

/-- The standard form of the metric in terms of an automorphism `Q'` of `𝔤`, and the operator `β`
that relates it to the invariant scalar product. -/
theorem exists_dotSum_operator (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R))
    {g : LinearMap.BilinForm R (So3 R × So3 R)} {K : So3 R × So3 R →ₗ[R] So3 R × So3 R}
    {Λ : So3 R × So3 R →ₗ[R] So3 R × So3 R →ₗ[R] So3 R × So3 R}
    (hg : Function.Bijective g) (hsymm : ∀ X Y, g X Y = g Y X)
    (hskew : ∀ X Y, g (K X) Y = -g X (K Y)) (hK : ∀ X, K (K X) = -((3 : R) • X))
    (hΛ : IsLeviCivita g (prodLie R) Λ) (hnk : ∀ X, Λ X (K X) = K (Λ X X)) :
    ∃ m : R, m ≠ 0 ∧ (∀ X, 4 * g X X = m * (3 * dotSum X X + dotSum (K X) (K X))) ∧
      ∀ X, ∃ Y, (∀ Z, g Y Z = dotSum X Z) ∧
        4 * m * dotSum X X = 3 * m ^ 2 * g Y Y + g X X := by
  obtain ⟨α, m, Q, Q', hα, hm, q1, q2, q3, k1, k2, g1, g2, g3⟩ :=
    prod_nearlyKahler_unique h2 h3 hg hsymm hskew hK hΛ hnk
  have h20 : (2 : R) ≠ 0 := h2.ne_zero
  have split : ∀ X : So3 R × So3 R, X = (X.1, 0) + (0, X.2) := fun X => by simp
  have hQ : ∀ x y, dot R (Q x) (Q y) = dot R x y := fun x y => by
    have k3 := hskew (x, 0) (y, 0)
    rw [k1, k1, split (α • x, (2 * α) • Q x), split (α • y, (2 * α) • Q y), map_add, map_add,
      LinearMap.add_apply, g1, hsymm (0, _) (y, 0), g2, g1, g2] at k3
    simp only [map_smul, LinearMap.smul_apply, smul_eq_mul] at k3
    rw [dot_symm (Q y)] at k3
    have ha : α ≠ 0 := fun e => by rw [e, zero_mul] at hα; exact zero_ne_one hα
    exact mul_left_cancel₀ (mul_ne_zero (mul_ne_zero (mul_ne_zero h20 h20) hm.ne_zero) ha)
      (by linear_combination -k3)
  have gX : ∀ X Y, g X Y = m * (2 * dot R X.1 Y.1 - dot R (Q X.1) Y.2 - dot R X.2 (Q Y.1) +
      2 * dot R X.2 Y.2) := fun X Y => by
    conv_lhs => rw [split X, split Y, map_add, map_add, LinearMap.add_apply,
      LinearMap.add_apply, g1, g2, g3, hsymm (0, _) (_, 0), g2]
    rw [dot_symm (Q Y.1)]
    ring
  have KX : ∀ X, K X = (α • X.1 - (2 * α) • Q' X.2, (2 * α) • Q X.1 - α • X.2) := fun X => by
    conv_lhs => rw [split X, map_add, k1, k2]
    simp [sub_eq_add_neg]
  have hQ' : ∀ x y, dot R (Q' x) (Q' y) = dot R x y := fun x y => by rw [← hQ, q2, q2]
  have hQ2 : ∀ x y, dot R x (Q' y) = dot R (Q x) y := fun x y => by rw [← hQ, q2]
  have hQ3 : ∀ x y, dot R (Q' x) y = dot R x (Q y) := fun x y => by rw [← hQ, q2]
  refine ⟨m, hm.ne_zero, fun X => ?_, fun X => ?_⟩
  · rw [gX, KX, dotSum, dotSum]
    simp only [map_sub, LinearMap.sub_apply, map_smul, LinearMap.smul_apply, smul_eq_mul, hQ, hQ',
      hQ2, hQ3]
    rw [dot_symm X.2 (Q X.1)]
    linear_combination (-(m * (5 * dot R X.1 X.1 + 5 * dot R X.2 X.2 -
      8 * dot R (Q X.1) X.2))) * hα
  · obtain ⟨n, hn⟩ := (h3.mul hm).exists_right_inv
    refine ⟨n • ((2 : R) • X.1 + Q' X.2, Q X.1 + (2 : R) • X.2), fun Z => ?_, ?_⟩
    · rw [map_smul, LinearMap.smul_apply, gX, dotSum]
      simp only [map_add, LinearMap.add_apply, map_smul, LinearMap.smul_apply, smul_eq_mul, hQ,
        hQ3, q2]
      linear_combination (dot R X.1 Z.1 + dot R X.2 Z.2) * hn
    · simp only [map_smul, LinearMap.smul_apply, gX, dotSum, map_add, LinearMap.add_apply,
        smul_eq_mul, hQ, hQ', hQ2, hQ3, q2]
      rw [dot_symm X.2 (Q X.1)]
      linear_combination (-(2 * m * (dot R X.1 X.1 + dot R X.2 X.2 + dot R (Q X.1) X.2)) *
        (3 * m * n + 1)) * hn

omit [IsDomain R] in
/-- The invariant scalar product is a multiple of the Killing form. -/
theorem trace_prodLie (X Y : So3 R × So3 R) :
    LinearMap.trace R _ (prodLie R X ∘ₗ prodLie R Y) = -(2 * dotSum X Y) := by
  let b : Basis (Fin 3 ⊕ Fin 3) R (So3 R × So3 R) :=
    (Pi.basisFun R (Fin 3) : Basis (Fin 3) R (So3 R)).prod
      (Pi.basisFun R (Fin 3) : Basis (Fin 3) R (So3 R))
  have b1 : ∀ i, b (Sum.inl i) = (e R i, 0) := fun i => by
    refine Prod.ext ?_ ?_
    · simp only [b, Basis.prod_apply_inl_fst]
      funext k
      change Pi.basisFun R (Fin 3) i k = _
      rw [Pi.basisFun_apply, Pi.single_apply]; rfl
    · simp only [b, Basis.prod_apply_inl_snd]
  have b2 : ∀ i, b (Sum.inr i) = (0, e R i) := fun i => by
    refine Prod.ext ?_ ?_
    · simp only [b, Basis.prod_apply_inr_fst]
    · simp only [b, Basis.prod_apply_inr_snd]
      funext k
      change Pi.basisFun R (Fin 3) i k = _
      rw [Pi.basisFun_apply, Pi.single_apply]; rfl
  have r1 : ∀ Z i, b.repr Z (Sum.inl i) = Z.1 i := fun Z i => rfl
  have r2 : ∀ Z i, b.repr Z (Sum.inr i) = Z.2 i := fun Z i => rfl
  rw [trace_eq_sum_coord b, Fintype.sum_sum_type]
  simp only [r1, r2, b1, b2, LinearMap.comp_apply, prodLie_apply, dotSum, dot_apply,
    Fin.sum_univ_three, lie_apply, e]
  simp
  ring

end Standard

section Positive

variable {b : Basis ι ℝ V} {b' : Basis ι ℂ (So3 ℂ × So3 ℂ)} {j : V →+ So3 ℂ × So3 ℂ}
  {br : V →ₗ[ℝ] V →ₗ[ℝ] V}

/-- **Compactness without integration.** Let `V` be a real Lie algebra whose complexification is
`𝔰𝔬(3, ℂ) ⊕ 𝔰𝔬(3, ℂ)`. If it has a nearly Kähler structure with a positive metric, then it has an
invariant positive form, so it is compact. -/
theorem exists_invariant_form (h : IsComplexification b b' j)
    (hbr : ∀ x y, j (br x y) = prodLie ℂ (j x) (j y)) [Nontrivial V]
    {g : LinearMap.BilinForm ℝ V} {K : V →ₗ[ℝ] V} {Λ : V →ₗ[ℝ] V →ₗ[ℝ] V}
    (hpos : ∀ x, x ≠ 0 → 0 < g x x) (hsymm : ∀ X Y, g X Y = g Y X)
    (hskew : ∀ X Y, g (K X) Y = -g X (K Y)) (hK : ∀ X, K (K X) = -((3 : ℝ) • X))
    (hΛ : IsLeviCivita g br Λ) (hnk : ∀ X, Λ X (K X) = K (Λ X X)) :
    ∃ B : LinearMap.BilinForm ℝ V, (∀ x y, B x y = B y x) ∧ (∀ x, x ≠ 0 → 0 < B x x) ∧
      (∀ x y z, B (br x y) z = -B y (br x z)) ∧ ∀ x, br x = 0 → B x x = 0 := by
  have := Module.Finite.of_basis b
  have cancel := h.injective
  have hsurj : Function.Surjective g := (bijective_of_pos hpos).2
  obtain ⟨g', K', Λ', hg', hK', hΛ', hbij, s1, s2, s3, s4, s6⟩ :=
    h.exists_structure hbr (bijective_of_pos hpos) hsymm hskew hK hΛ hnk
  have hinj' := hbij.1
  obtain ⟨m, hm, m1, m2⟩ := exists_dotSum_operator (IsUnit.mk0 2 two_ne_zero)
    (IsUnit.mk0 3 three_ne_zero) hbij s1 s2 s3 s4 s6
  -- the invariant form is real on `V`
  let S : LinearMap.BilinForm ℝ V := LinearMap.mk₂ ℝ
    (fun x y => -(1 / 2) * LinearMap.trace ℝ V (br x ∘ₗ br y))
    (fun x x' y => by
      beta_reduce
      rw [map_add, LinearMap.add_comp, map_add]
      ring)
    (fun c x y => by
      beta_reduce
      rw [map_smul, LinearMap.smul_comp, map_smul, smul_eq_mul, smul_eq_mul]
      ring)
    (fun x y y' => by
      beta_reduce
      rw [map_add, LinearMap.comp_add, map_add]
      ring)
    (fun c x y => by
      beta_reduce
      rw [map_smul, LinearMap.comp_smul, map_smul, smul_eq_mul, smul_eq_mul]
      ring)
  have hS : ∀ x y, (S x y : ℂ) = dotSum (j x) (j y) := fun x y => by
    have t := h.trace (T := br x ∘ₗ br y) (T' := prodLie ℂ (j x) ∘ₗ prodLie ℂ (j y)) fun v => by
      rw [LinearMap.comp_apply, LinearMap.comp_apply, ← hbr, ← hbr]
    rw [trace_prodLie] at t
    change ((-(1 / 2) * LinearMap.trace ℝ V (br x ∘ₗ br y) : ℝ) : ℂ) = _
    rw [Complex.ofReal_mul, ← t]
    push_cast; ring
  -- the factor `m` is real
  obtain ⟨n, hn⟩ : ∃ n : ℝ, m = (n : ℂ) := by
    obtain ⟨v, hv⟩ := exists_ne (0 : V)
    have e := m1 (j v)
    rw [hK', hg', ← hS, ← hS] at e
    have e' : (4 * g v v : ℝ) = m * ((3 * S v v + S (K v) (K v) : ℝ) : ℂ) := by
      push_cast; exact e
    have r0 : (3 * S v v + S (K v) (K v) : ℝ) ≠ 0 := fun k => by
      rw [k, Complex.ofReal_zero, mul_zero, Complex.ofReal_eq_zero] at e'
      have := hpos v hv
      linarith
    exact ⟨4 * g v v / (3 * S v v + S (K v) (K v)), by
      rw [Complex.ofReal_div, e', mul_div_cancel_right₀ _ (Complex.ofReal_ne_zero.2 r0)]⟩
  have n0 : n ≠ 0 := fun k => hm (by rw [hn, k, Complex.ofReal_zero])
  refine ⟨n • S, fun x y => ?_, fun x hx => ?_, fun x y z => ?_, fun x hx => ?_⟩
  · change n * (-(1 / 2) * _) = n * (-(1 / 2) * _)
    rw [LinearMap.trace_comp_comm']
  · -- the operator `β` is real
    obtain ⟨u, hu⟩ := hsurj (S x)
    obtain ⟨Y, y1, y2⟩ := m2 (j x)
    have hY : Y = j u := hinj' <| h.ext fun z => by rw [y1, hg', hu, hS]
    rw [hY, hg', hg', ← hS, hn] at y2
    have y3 : 4 * n * S x x = 3 * n ^ 2 * g u u + g x x := by exact_mod_cast y2
    have p1 := hpos x hx
    have p2 : 0 ≤ g u u := by
      by_cases k : u = 0
      · rw [k, map_zero]
      · exact (hpos u k).le
    change 0 < n * S x x
    nlinarith [mul_nonneg (sq_nonneg n) p2]
  · have k : S (br x y) z = -S y (br x z) := Complex.ofReal_injective (by
      rw [Complex.ofReal_neg, hS, hS, hbr, hbr, dotSum_lie])
    change n * S (br x y) z = -(n * S y (br x z))
    rw [k]; ring
  · change n * (-(1 / 2) * LinearMap.trace ℝ V (br x ∘ₗ br x)) = 0
    rw [hx, LinearMap.zero_comp, map_zero, mul_zero, mul_zero]

end Positive

end MathlibExt.ThreeSymmetric
