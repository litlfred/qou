import QOU.Transcendental.BraidKnotOctonion.HaarMeanSU2
import BraidKnotOctonion.SU2PeterWeylDecomposition
import BraidKnotOctonion.SL2RightTranslation
import BraidKnotOctonion.SL2BraneTower

/-!
# The brane tower of `SU(2)`: every item

The levels `A₀ = O(SU(2))`, `A₁ = T(A₀)`, `A₂ = T(A₁)`, … over `ℂ`. The algebra is in `BraidKnotOctonion/SL2BraneTower.lean`,
`SL2RightTranslation.lean` and `SU2PeterWeylDecomposition.lean`. The Haar integral gives the independence of the matrix coefficients.

Archimedean step: T3 `brane_tower_every_item`
-/

set_option autoImplicit false

open MeasureTheory
open scoped TensorProduct DirectSum KaehlerDifferential

namespace QOU.BraidKnot.SU2PeterWeyl

open SL2Coordinate hiding tower
open SL2BraneTower TangentAlgebra MathlibExt.SL2SymPowerSpinOne MathlibExt.TangentTowerPolynomial MathlibExt.AffineGroupPoints

universe w

set_option maxHeartbeats 1000000 in
/-- **The brane tower of `SU(2)`, every item.** `S3` is the group of unit quaternions and `quat` its isomorphism with `SU(2)`;
`Vs n` is the space of `V(n)`, the representation of spin `n / 2`. -/
theorem brane_tower_every_item [MeasurableSpace S3] [BorelSpace S3] (μ : Measure S3) [μ.IsHaarMeasure] [IsProbabilityMeasure μ] :
    -- `quat` is a homeomorphism onto `SU(2)`
    (Topology.IsClosedEmbedding (fun p : S3 => ((quat p).a, (quat p).b)) ∧
      Set.range quat = {u | u ∈ SL2.unitary ℂ} ∧ Function.Injective quat) ∧
    -- LEVEL 0. `O ℂ = ℂ[a, b, c, d]/(ad − bc − 1)` is the algebra of polynomial functions on `SU(2)`
    ((∀ f p, toFun quat f p = ev (quat p) f) ∧ Function.Injective (toFun quat) ∧ (toFun quat).range = coord quat) ∧
    -- `V(n)` is irreducible of dimension `n + 1`
    (∀ n, Module.finrank ℂ (Vs n) = n + 1 ∧
      ∀ W : Submodule ℂ (Vs n), (∀ p, ∀ v ∈ W, SL2.repV n (quat p) v ∈ W) → W = ⊥ ∨ W = ⊤) ∧
    -- `⨁ₙ V(n) ⊗ V(n)*` is isomorphic to `A₀` by matrix coefficients, as a representation of `SU(2) × SU(2)`, orthogonally
    ((∀ n v (l : Module.Dual ℂ (Vs n)) p, coeff quat (DirectSum.lof ℂ ℕ _ n (v ⊗ₜ l)) p = l (SL2.repV n (quat p) v)) ∧
      Function.Injective (coeff quat) ∧ LinearMap.range (coeff quat) = Subalgebra.toSubmodule (toFun quat).range ∧
      (∀ n g h t p, coeff quat (DirectSum.lof ℂ ℕ _ n (biact n (quat g) (quat h) t)) p =
        coeff quat (DirectSum.lof ℂ ℕ _ n t) (g⁻¹ * p * h)) ∧
      ∀ m n, m ≠ n → ∀ s t, ∫ p, star (coeff quat (DirectSum.lof ℂ ℕ _ m s) p) * coeff quat (DirectSum.lof ℂ ℕ _ n t) p ∂μ = 0) ∧
    -- LEVEL 1. The differentials are free on the left-invariant forms, and `A₁ = A₀[om 0, om 1, om 2]`
    ((∀ i, formBasis i = (SL2Coordinate.w i : Ω[O ℂ⁄ℂ])) ∧
      (∀ i, SymmetricAlgebra.ι (O ℂ) (Ω[O ℂ⁄ℂ]) (SL2Coordinate.w i) = om i) ∧
      (∀ i, Algebra.TensorProduct.map (retr ℂ) (AlgHom.id ℂ _) (Coalgebra.comul (R := ℂ) (om i : TangentAlgebra ℂ (O ℂ))) = 1 ⊗ₜ om i) ∧
      (∀ a : O ℂ, polyEquiv (incl ℂ a) = MvPolynomial.C a) ∧ ∀ i, polyEquiv (om i : TangentAlgebra ℂ (O ℂ)) = MvPolynomial.X i) ∧
    -- right translation; on `A₁` it is the map induced on the differentials
    ((∀ g p f, toFun quat (rtr (quat g) f) p = toFun quat f (p * g)) ∧
      (∀ g (a : O ℂ), rtrT g (incl ℂ a) = incl ℂ (rtr g a) ∧ rtrT g (diff ℂ a) = diff ℂ (rtr g a)) ∧
      -- the forms span a copy of `V(2)`: `sub` is `V(2)` on the linear forms, and `spin` sends `X₀, X₁, X₂` to `om 2, −2 om 0, −om 1`
      (∀ g (v : Vs 2), sub g (∑ i, v i • MvPolynomial.X i) = ∑ i, SL2.repV 2 g v i • MvPolynomial.X i) ∧
      (spin (R := ℂ) (MvPolynomial.X 0) = om 2 ∧ spin (R := ℂ) (MvPolynomial.X 1) = -(2 * om 0) ∧
        spin (R := ℂ) (MvPolynomial.X 2) = -om 1) ∧
      -- `A₁ = A₀ ⊗ Sym(V(2))`
      (∃ E : O ℂ ⊗[ℂ] MvPolynomial (Fin 3) ℂ ≃ₐ[ℂ] TangentAlgebra ℂ (O ℂ),
        (∀ a p, E (a ⊗ₜ p) = incl ℂ a * spin p) ∧ ∀ g a p, rtrT g (E (a ⊗ₜ p)) = E (rtr g a ⊗ₜ sub g p)) ∧
      -- `Sym^d(V(2)) = V(2d) ⊕ V(2d − 4) ⊕ ⋯`
      ∀ d, ∃ E : (∀ k : Fin (d / 2 + 1), Vs (2 * (d - 2 * k.val))) →ₗ[ℂ] MvPolynomial (Fin 3) ℂ, Function.Injective E ∧
        LinearMap.range E = MvPolynomial.homogeneousSubmodule (Fin 3) ℂ d ∧
        ∀ (g : SL2 ℂ) y, E (fun k => SL2.repV (2 * (d - 2 * k.val)) g (y k)) = sub g (E y)) ∧
    -- the jets are the part of degree at most one, free of rank four
    ((∀ p : O ℂ × Ω[O ℂ⁄ℂ], (jet p : TangentAlgebra ℂ (O ℂ)) = incl ℂ p.1 + SymmetricAlgebra.ι (O ℂ) _ p.2) ∧
      Function.Injective (jet (R := ℂ)) ∧
      (∀ z : TangentAlgebra ℂ (O ℂ), z ∈ LinearMap.range (jet (R := ℂ)) ↔ (polyEquiv z).totalDegree ≤ 1) ∧
      Module.Free (O ℂ) (O ℂ × Ω[O ℂ⁄ℂ]) ∧ Module.finrank (O ℂ) (O ℂ × Ω[O ℂ⁄ℂ]) = 4) ∧
    -- THE TOWER. `A₀ = O ℂ` and `Aₙ₊₁ = T(Aₙ)`
    (((tower (hopfO ℂ) 0).carrier = O ℂ ∧ ∀ n, (tower (hopfO ℂ) (n + 1)).carrier = TangentAlgebra ℂ (tower (hopfO ℂ) n).carrier) ∧
      -- the inclusions, with a left inverse; they are not onto
      (∀ n a, towerRetr (hopfO ℂ) n (towerIncl (hopfO ℂ) n a) = a) ∧ (∀ n, ¬Function.Surjective (towerIncl (hopfO ℂ) n)) ∧
      -- the differentials of `Aₙ` are free of rank `3 · 2ⁿ`, and `Aₙ₊₁` is a polynomial algebra over `Aₙ` in as many variables
      (∀ n, Module.Free (tower (hopfO ℂ) n).carrier (Ω[(tower (hopfO ℂ) n).carrier⁄ℂ]) ∧
        Module.finrank (tower (hopfO ℂ) n).carrier (Ω[(tower (hopfO ℂ) n).carrier⁄ℂ]) = 3 * 2 ^ n ∧
        Nonempty (TangentAlgebra ℂ (tower (hopfO ℂ) n).carrier ≃ₐ[(tower (hopfO ℂ) n).carrier]
          MvPolynomial (Fin (3 * 2 ^ n)) (tower (hopfO ℂ) n).carrier)) ∧
      -- `Aₙ` is a polynomial algebra over `A₀` in `3 (2ⁿ − 1)` variables
      (∀ n, ∃ Φ : MvPolynomial (Fin (3 * (2 ^ n - 1))) (O ℂ) ≃ₐ[ℂ] (tower (hopfO ℂ) n).carrier,
        ∀ a, Φ (MvPolynomial.C a) = ascent (hopfO ℂ) n a) ∧
      -- `Aₙ₊₁` represents the tangent group: its points over `B` are the points of `Aₙ` over the dual numbers `B[ε]`, as groups;
      -- the part without `ε` is the composite with the inclusion, and the isomorphisms are natural in `B`
      ∀ n, ∃ Θ : ∀ (B : Type w) [CommRing B] [Algebra ℂ B],
          Pts ℂ (tower (hopfO ℂ) (n + 1)).carrier B ≃* Pts ℂ (tower (hopfO ℂ) n).carrier (DualNumber B),
        (∀ (B : Type w) [CommRing B] [Algebra ℂ B] (F : Pts ℂ (tower (hopfO ℂ) (n + 1)).carrier B) a,
          ((Θ B F).toAlgHom a).fst = F.toAlgHom (towerIncl (hopfO ℂ) n a) ∧
          ((Θ B F).toAlgHom a).snd = F.toAlgHom (diff ℂ (A := (tower (hopfO ℂ) n).carrier) a)) ∧
        ∀ (B B' : Type w) [CommRing B] [Algebra ℂ B] [CommRing B'] [Algebra ℂ B'] (φ : B →ₐ[ℂ] B')
          (F : Pts ℂ (tower (hopfO ℂ) (n + 1)).carrier B) a,
          ((Θ B' (φ.comp F.toAlgHom)).toAlgHom a).fst = φ ((Θ B F).toAlgHom a).fst ∧
          ((Θ B' (φ.comp F.toAlgHom)).toAlgHom a).snd = φ ((Θ B F).toAlgHom a).snd) := by
  obtain ⟨H, h1, h2, h3, P, hP⟩ := haar_mean μ
  obtain ⟨f1, f2⟩ := fun_items P quat_mem quat_surj hP H
  obtain ⟨p1, p2⟩ := peter_weyl P quat_mem quat_surj hP H
  have L := levels.{0, w} ℂ
  have hc : Continuous fun p : S3 => ((quat p).a, (quat p).b) :=
    (h1 _ (al_mem quat)).prodMk (h1 _ (be_mem quat))
  have hi : Function.Injective fun p : S3 => ((quat p).a, (quat p).b) := fun p r e => by
    obtain ⟨e1, e2⟩ := Prod.ext_iff.1 e
    refine quat_injective (SL2.ext e1 e2 ?_ ?_)
    · rw [(quat_mem p).2, (quat_mem r).2]; exact congrArg _ (congrArg star e2)
    · rw [(quat_mem p).1, (quat_mem r).1]; exact congrArg star e1
  haveI : ProperSpace (Quaternion ℝ) := FiniteDimensional.proper ℝ _
  refine ⟨⟨hc.isClosedEmbedding hi, Set.ext fun u => ⟨?_, fun hu => quat_surj u hu⟩, quat_injective⟩,
    ⟨fun _ _ => rfl, f1, f2⟩, fun n => ⟨by simp [Vs], fun W hW => SL2.eq_bot_or_top_of_unitary_surj quat quat_surj W hW⟩,
    ⟨fun n v l p => by rw [coeff_lof, coeffN_tmul], p1, by rw [f2, p2], fun n g h t p => ?_, fun m n hmn s t => ?_⟩,
    ⟨formBasis_apply, ι_w, om_invariant, polyEquiv_incl, polyEquiv_om⟩,
    ⟨fun g p f => ?_, rtrT_incl_diff, fun g v => ?_, ⟨?_, ?_, ?_⟩, split (Ne.isUnit two_ne_zero), group_decomposition⟩,
    ⟨fun p => rfl, jet_injective, mem_range_jet, ?_, ?_⟩,
    ⟨rfl, fun _ => rfl⟩, fun n a => towerRetr_towerIncl _ n a, fun n => (L n).2.2.2.2.1,
    fun n => ⟨(L n).1, (L n).2.1, (L n).2.2.1⟩, fun n => (L n).2.2.2.1, fun n => (L n).2.2.2.2.2⟩
  · rintro ⟨p, rfl⟩; exact quat_mem p
  · rw [coeff_lof, coeff_lof, coeff_translate]
  · rw [coeff_lof, coeff_lof]; exact coeff_orth P quat_mem quat_surj hP H hmn s t
  · rw [toFun_apply, ev_rtr, ← map_mul]; rfl
  · rw [repV_two, Fin.sum_univ_three, Fin.sum_univ_three, map_add, map_add, map_smul, map_smul, map_smul, (sub_X g).1, (sub_X g).2.1,
      (sub_X g).2.2]
    simp only [MvPolynomial.smul_eq_C_mul, Matrix.cons_val, map_add, map_mul, map_pow, map_ofNat]; ring
  · simp [spin]
  · simp [spin]
  · simp [spin]
  · exact ((jet_every_item ℂ).2.2.2.2.2.2.1).2.2.2.1
  · exact ((jet_every_item ℂ).2.2.2.2.2.2.1).2.2.2.2 inferInstance

end QOU.BraidKnot.SU2PeterWeyl
