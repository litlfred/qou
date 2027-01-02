import MathlibExt.ThreeSymmetricPair
import MathlibExt.ThreeSymmetricG2

/-!
# The models with isotropy `𝔰𝔬(3)` and `𝔰𝔲(3)`

* `exists_pair_triple`: `𝔰𝔬(3) × 𝔰𝔬(3) × 𝔰𝔬(3)` with the cyclic shift. The isotropy algebra is the
  diagonal, of dimension 3. This is the space `S³ × S³`.
* `exists_pair_g2`: the compact form of `G₂` with the automorphism `(A, X) ↦ (A, ω X)`. The isotropy
  algebra is `𝔰𝔲(3)`, of dimension 8. This is the space `S⁶`.

In both cases `𝔪` has dimension 6.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §2 and §4.
-/

namespace MathlibExt.ThreeSymmetric

open Module So3 Commutant

/-- A square root of three. -/
theorem exists_sq_eq_three : ∃ s : ℝ, s * s = 3 := by
  obtain ⟨s, hs⟩ := (Real.isSquare_iff (x := 3)).mpr (by norm_num)
  exact ⟨s, hs.symm⟩

section triple

/-- The diagonal of `𝔤 × 𝔤 × 𝔤`. -/
def fixedCyclic : fixed (cyclic ℝ (So3 ℝ)) ≃ₗ[ℝ] So3 ℝ where
  toFun x := x.1 0
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  invFun y := ⟨fun _ => y, rfl⟩
  left_inv x := Subtype.ext (funext fun i => ((mem_fixed_cyclic ℝ).mp x.2 i).symm)
  right_inv _ := rfl

theorem finrank_so3 : finrank ℝ (So3 ℝ) = 3 := by
  change finrank ℝ (Fin 3 → ℝ) = 3
  rw [finrank_fin_fun]

instance : FiniteDimensional ℝ (So3 ℝ) := inferInstanceAs (FiniteDimensional ℝ (Fin 3 → ℝ))

instance : FiniteDimensional ℝ (Triple (So3 ℝ)) :=
  inferInstanceAs (FiniteDimensional ℝ (Fin 3 → So3 ℝ))

theorem finrank_triple : finrank ℝ (Triple (So3 ℝ)) = 9 := by
  change finrank ℝ (Fin 3 → So3 ℝ) = 9
  rw [finrank_pi_fintype]
  simp [finrank_so3]

variable [Invertible (3 : ℝ)] [Invertible (2 : ℝ)]

/-- **The space `S³ × S³`** as a nearly Kähler pair. -/
theorem pair_triple {s : ℝ} (hs : s * s = 3) :
    IsNearlyKahlerPair ((sumForm (dot ℝ)).restrict (compl (cyclic ℝ (So3 ℝ))))
        (s⁻¹ • twice (shiftCompl (cyclic_cube ℝ))) (⅟(2 : ℝ) • bracket (cyclic_cube ℝ))
        (compl (cyclic ℝ (So3 ℝ))).subtype (proj (cyclic_cube ℝ)) ∧
      finrank ℝ (LinearMap.ker (proj (cyclic_cube (𝔤 := So3 ℝ) ℝ))) = 3 ∧
      finrank ℝ (compl (cyclic ℝ (So3 ℝ))) = 6 := by
  have h3 : finrank ℝ (LinearMap.ker (proj (cyclic_cube (𝔤 := So3 ℝ) ℝ))) = 3 := by
    rw [ker_proj]; exact fixedCyclic.finrank_eq.trans finrank_so3
  have h9 := finrank_ker_proj_add (cyclic_cube (𝔤 := So3 ℝ) ℝ)
  rw [h3, finrank_triple] at h9
  refine ⟨isNearlyKahlerPair_of_invariantForm (cyclic_cube ℝ) hs (fun f h => ?_)
    (fun f h => ?_) (fun f h k => ?_) (fun f _ hf => ?_) (fun f hf h => ?_)
    (ledgerObata_strict_iff.mpr ⟨e ℝ 0, e ℝ 1, fun h => ?_⟩), h3, by omega⟩
  · rw [sumForm_apply, sumForm_apply]
    change dot ℝ (f 1) (h 1) + dot ℝ (f 2) (h 2) + dot ℝ (f 0) (h 0) = _
    ring
  · simp only [sumForm_apply, dot_symm (h _)]
  · simp only [sumForm_apply, Triple.lie_apply, dot_lie]; ring
  · obtain ⟨i, hi⟩ := Function.ne_iff.mp hf
    obtain ⟨j, hj⟩ := Function.ne_iff.mp hi
    have hj' : 0 < f i j * f i j := mul_self_pos.mpr hj
    simp only [sumForm_apply, dot_apply]
    fin_cases i <;> fin_cases j <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
      Fin.isValue] at hj' <;>
    linarith [mul_self_nonneg (f 0 0), mul_self_nonneg (f 0 1), mul_self_nonneg (f 0 2),
      mul_self_nonneg (f 1 0), mul_self_nonneg (f 1 1), mul_self_nonneg (f 1 2),
      mul_self_nonneg (f 2 0), mul_self_nonneg (f 2 1), mul_self_nonneg (f 2 2)]
  · have hk : ∀ k, ⁅f 0, e ℝ k⁆ = 0 := fun k => by
      have hX : (![e ℝ k, -e ℝ k, 0] : Fin 3 → So3 ℝ) ∈ compl (cyclic ℝ (So3 ℝ)) :=
        (mem_compl_cyclic ℝ).mpr (by simp)
      exact congrFun (h _ hX) 0
    have h0 : f 0 = 0 := funext fun i => by
      have a0 := congrFun (hk 0)
      have a1 := congrFun (hk 1)
      have b1 := a0 1
      have b2 := a0 2
      have b3 := a1 2
      simp [So3.lie_apply, e] at b1 b2 b3
      fin_cases i
      exacts [b3, neg_eq_zero.mp b2, b1]
    exact funext fun i => ((mem_fixed_cyclic ℝ).mp hf i).trans h0
  · have := congrFun h 2
    simp [So3.lie_apply, e] at this
    exact one_ne_zero this

end triple

section g2

theorem complex_star (r : ℝ) : star (algebraMap ℝ ℂ r) = algebraMap ℝ ℂ r := Complex.conj_ofReal r

theorem finrank_su3_complex : finrank ℝ (su3 ℝ ℂ complex_star) = 8 :=
  finrank_su3 complex_star Complex.ofReal_injective
    (fun z hz => ⟨z.re, Complex.conj_eq_iff_re.mp hz⟩)
    ⟨Complex.I, fun h => by
      have := congrArg Complex.im h
      norm_num at this⟩ two_ne_zero

theorem herm_single (X : Fin 3 → ℂ) (k : Fin 3) : herm X (Pi.single k 1) = X k := by
  fin_cases k <;> simp [herm_eq]

theorem single_herm (X : Fin 3 → ℂ) (k : Fin 3) : herm (Pi.single k 1) X = star (X k) := by
  fin_cases k <;> simp [herm_eq]

/-- The isotropy algebra of the six-sphere is the algebra `𝔰𝔲(3)`. -/
theorem mem_g2Isotropy_iff_su3 {A : End ℂ (Fin 3 → ℂ)} :
    A ∈ g2Isotropy ℝ ℂ ↔ A ∈ su3 ℝ ℂ complex_star := by
  rw [mem_g2Isotropy_iff_trace, mem_su3, tr_apply, Fin.sum_univ_three]
  refine and_congr ⟨fun h i j => ?_, fun h X Y => ?_⟩ Iff.rfl
  · have := h (Pi.single i 1) (Pi.single j 1)
    rw [herm_single, single_herm] at this
    change star (A (Pi.single i 1) j) = -A (Pi.single j 1) i
    rw [this]; simp
  · have h' : ∀ i j, star (entry j i A) = -entry i j A := h
    simp only [herm_eq, apply_eq A, Fin.sum_univ_three, star_add, star_mul', h']
    ring

theorem finrank_g2Isotropy : finrank ℝ (g2Isotropy ℝ ℂ) = 8 := by
  have : g2Isotropy ℝ ℂ = su3 ℝ ℂ complex_star := SetLike.ext fun _ => mem_g2Isotropy_iff_su3
  rw [this, finrank_su3_complex]

variable [Invertible (3 : ℝ)] {ω : ℂ} (hω : ω * ω + ω + 1 = 0) (hstar : star ω = ω * ω)

/-- The fixed subalgebra of `G₂` is the isotropy algebra. -/
def fixedShift : fixed (G2.shift ℝ hω hstar) ≃ₗ[ℝ] g2Isotropy ℝ ℂ where
  toFun x := x.1.1
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  invFun A := ⟨(A, 0), (G2.mem_fixed_shift hω hstar).mpr rfl⟩
  left_inv x := Subtype.ext (Prod.ext rfl ((G2.mem_fixed_shift hω hstar).mp x.2).symm)
  right_inv _ := rfl

theorem finrank_shift : finrank ℝ (LinearMap.ker (proj (G2.shift_cube (R := ℝ) hω hstar))) = 8 ∧
    finrank ℝ (compl (G2.shift ℝ hω hstar)) = 6 := by
  rw [ker_proj (G2.shift_cube hω hstar)]
  refine ⟨(fixedShift hω hstar).finrank_eq.trans finrank_g2Isotropy, ?_⟩
  rw [← (G2.tangent hω hstar).finrank_eq, finrank_pi_fintype]
  simp

/-- The isotropy algebra acts on the tangent space of the six-sphere by its natural action. -/
theorem lie_tangent {a : G2 ℝ ℂ} (ha : a.2 = 0) (X : Fin 3 → ℂ) :
    ⁅a, (G2.tangent (R := ℝ) hω hstar X : G2 ℝ ℂ)⁆ =
      (G2.tangent (R := ℝ) hω hstar (a.1.1 X) : G2 ℝ ℂ) := by
  have h1 : ((G2.tangent (R := ℝ) hω hstar X : compl _) : G2 ℝ ℂ) = ((0, X) : G2 ℝ ℂ) := rfl
  have h2 : ((G2.tangent (R := ℝ) hω hstar (a.1.1 X) : compl _) : G2 ℝ ℂ) =
      ((0, a.1.1 X) : G2 ℝ ℂ) := rfl
  rw [h1, h2]
  refine Prod.ext ?_ ?_
  · change ⁅a.1, (0 : g2Isotropy ℝ ℂ)⁆ + isotropyDer a.2 X = 0
    rw [ha, lie_zero, map_zero, LinearMap.zero_apply, add_zero]
  · change a.1.1 X - (0 : End ℂ (Fin 3 → ℂ)) a.2 + (2 : ℝ) • crossStar ℝ a.2 X = a.1.1 X
    rw [ha, map_zero, map_zero, LinearMap.zero_apply, smul_zero, add_zero, sub_zero]

/-- The metric `Re ∑ Xᵢ Yᵢ*` on the tangent space of the six-sphere. -/
noncomputable def tangentForm : LinearMap.BilinForm ℝ (compl (G2.shift ℝ hω hstar)) :=
  (sphereForm Complex.reLm).compl₁₂ (G2.tangent hω hstar).symm.toLinearMap
    (G2.tangent hω hstar).symm.toLinearMap

theorem tangentForm_apply (X Y : Fin 3 → ℂ) :
    tangentForm hω hstar (G2.tangent hω hstar X) (G2.tangent hω hstar Y) =
      sphereForm Complex.reLm X Y := rfl

variable [Invertible (2 : ℝ)]

/-- **The six-sphere** as a nearly Kähler pair. -/
theorem pair_g2 {s : ℝ} (hs : s * s = 3) :
    IsNearlyKahlerPair (tangentForm hω hstar)
      (s⁻¹ • twice (shiftCompl (G2.shift_cube hω hstar)))
      (⅟(2 : ℝ) • bracket (G2.shift_cube hω hstar)) (compl (G2.shift ℝ hω hstar)).subtype
      (proj (G2.shift_cube hω hstar)) := by
  have hre : ∀ x : ℂ, Complex.reLm (star x) = Complex.reLm x := fun x => Complex.conj_re x
  have ht : ∀ x, ∃ X, G2.tangent (R := ℝ) hω hstar X = x := (G2.tangent hω hstar).surjective
  have hm := isMetric_sphere (R := ℝ) (τ := Complex.reLm) hω hstar hre fun x hx => by
    have h1 := hx (star x)
    have h2 : (x * star x).re = 0 := h1
    rw [Complex.star_def, Complex.mul_conj, Complex.ofReal_re] at h2
    exact Complex.normSq_eq_zero.mp h2
  refine isNearlyKahlerPair_of_automorphism (G2.shift_cube hω hstar) hs (fun x y => ?_)
    (fun x hx => ?_) (fun x y => ?_) (fun x y z => ?_) (fun a x y ha => ?_) (fun a ha h => ?_) ?_
  · exact hm.symm _ _
  · obtain ⟨X, rfl⟩ := ht x
    have hX : X ≠ 0 := fun h => hx (h ▸ (G2.tangent (R := ℝ) hω hstar).map_zero)
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hX
    rw [tangentForm_apply, sphereForm_apply, map_sum]
    have hn : ∀ i, Complex.reLm (X i * star (X i)) = Complex.normSq (X i) := fun i => by
      rw [Complex.star_def, Complex.mul_conj]; exact Complex.ofReal_re _
    simp only [hn]
    exact Finset.sum_pos' (fun i _ => Complex.normSq_nonneg _)
      ⟨i, Finset.mem_univ i, Complex.normSq_pos.mpr hi⟩
  · obtain ⟨X, rfl⟩ := ht x
    obtain ⟨Y, rfl⟩ := ht y
    rw [G2.shiftCompl_tangent, G2.shiftCompl_tangent]
    exact hm.invariant X Y
  · obtain ⟨X, rfl⟩ := ht x
    obtain ⟨Y, rfl⟩ := ht y
    obtain ⟨Z, rfl⟩ := ht z
    rw [G2.bracket_tangent, G2.bracket_tangent, tangentForm_apply, tangentForm_apply, map_smul,
      map_smul, LinearMap.smul_apply, LinearMap.smul_apply,
      isNaturallyReductive_sphere (R := ℝ) hre X Y Z, smul_neg]
  · obtain ⟨X, rfl⟩ := ht x
    obtain ⟨Y, rfl⟩ := ht y
    have ha2 := (G2.mem_fixed_shift hω hstar).mp ha
    have hp : ∀ X, proj (G2.shift_cube hω hstar) ⁅a, (G2.tangent (R := ℝ) hω hstar X : G2 ℝ ℂ)⁆ =
        G2.tangent hω hstar (a.1.1 X) := fun X => by
      rw [lie_tangent hω hstar ha2, proj_coe]
    rw [hp, hp, tangentForm_apply, tangentForm_apply, sphereForm_apply, sphereForm_apply, ← map_neg]
    exact congrArg _ (((mem_g2Isotropy (R := ℝ)).mp a.1.2).1 X Y)
  · have ha2 := (G2.mem_fixed_shift hω hstar).mp ha
    refine G2.ext (fun X => ?_) ha2
    have h1 := congrArg Prod.snd (h _ (G2.tangent (R := ℝ) hω hstar X).2)
    rw [lie_tangent hω hstar ha2] at h1
    exact h1
  · refine ⟨G2.tangent hω hstar (Pi.single 0 1), G2.tangent hω hstar (Pi.single 1 1), fun h => ?_⟩
    rw [G2.bracket_tangent] at h
    have := congrFun ((G2.tangent (R := ℝ) hω hstar).map_eq_zero_iff.mp h) 2
    simp [crossStar_apply] at this

end g2

end MathlibExt.ThreeSymmetric
