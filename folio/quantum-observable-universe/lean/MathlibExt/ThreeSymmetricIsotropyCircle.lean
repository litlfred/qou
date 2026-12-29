import MathlibExt.ThreeSymmetricNoCompact
import MathlibExt.ThreeSymmetricPerfectSeven

/-!
# Isotropy `𝔲(1)` without compactness

Let `𝔤 = 𝔥 ⊕ 𝔪` be the pair of a homogeneous nearly Kähler space of dimension 6 that is not Kähler,
with isotropy algebra `𝔥` of dimension 1. Then the space is locally the group `S³ × S³` with its
standard structure (`IsHermitianPair.standard_of_finrank_seven`). There is no hypothesis that `𝔤` is
the Lie algebra of a compact group, and none on the fundamental group.

* The structure has no closed invariant one-form, so `𝔤 = 𝔥 + [𝔤, 𝔤]`
  (`IsHermitianPair.sup_commutator_eq_top`). This holds for every isotropy algebra.
* If `[𝔤, 𝔤] ≠ 𝔤`, then `[𝔤, 𝔤]` is a complement of `𝔥`. It is a Lie algebra of dimension 6 with a
  nearly Kähler structure, and `nearlyKahler_standard_of_lie` applies.
* If `[𝔤, 𝔤] = 𝔤`, then `𝔤` has a derivation that is zero on `𝔥` and has trace 4
  (`exists_derivation_of_finrank_seven_real`). By `trace_derivation_of_pair` its trace is zero, a
  contradiction (`IsHermitianPair.commutator_ne_top`).

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1.
-/

namespace MathlibExt.ThreeSymmetric

open Module So3
open LieModule (toEnd)

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-- `nearlyKahler_standard_of_lie` for a bracket on a vector space. -/
theorem nearlyKahler_standard_of_bracket {V : Type*} [AddCommGroup V] [Module ℝ V]
    (h6 : finrank ℝ V = 6) {br : V →ₗ[ℝ] V →ₗ[ℝ] V} (anti : ∀ x y, br x y = -br y x)
    (jacobi : ∀ x y z, br x (br y z) = br (br x y) z + br y (br x z))
    {g : LinearMap.BilinForm ℝ V} {K : V →ₗ[ℝ] V} {Λ : V →ₗ[ℝ] V →ₗ[ℝ] V}
    (hpos : ∀ x, x ≠ 0 → 0 < g x x) (hsymm : ∀ X Y, g X Y = g Y X)
    (hskew : ∀ X Y, g (K X) Y = -g X (K Y)) (hK : ∀ X, K (K X) = -((3 : ℝ) • X))
    (hΛ : IsLeviCivita g br Λ) (hnk : ∀ X, Λ X (K X) = K (Λ X X))
    (hP0 : ¬ ∀ X Y, Λ X (K Y) = K (Λ X Y)) :
    ∃ φ : V ≃ₗ[ℝ] So3 ℝ × So3 ℝ, (∀ X Y, φ (br X Y) = prodLie ℝ (φ X) (φ Y)) ∧
      (∀ X, φ (K X) = ((φ X).1 - (2 : ℝ) • (φ X).2, (2 : ℝ) • (φ X).1 - (φ X).2)) ∧
      ∃ m : ℝ, m ≠ 0 ∧ ∀ X Y, g X Y = m * (2 * dot ℝ (φ X).1 (φ Y).1 - dot ℝ (φ X).1 (φ Y).2 -
        dot ℝ (φ X).2 (φ Y).1 + 2 * dot ℝ (φ X).2 (φ Y).2) := by
  letI : LieRing V :=
    { bracket := fun x y => br x y
      add_lie := fun x y z => by change br (x + y) z = _; rw [map_add]; rfl
      lie_add := fun x y z => map_add (br x) y z
      lie_self := fun x => by
        have := anti x x
        change br x x = 0
        have h : (2 : ℝ) • br x x = 0 := by rw [two_smul]; nth_rewrite 1 [this]; simp
        exact (smul_eq_zero.1 h).resolve_left two_ne_zero
      leibniz_lie := jacobi }
  letI : LieAlgebra ℝ V := { lie_smul := fun t x y => map_smul (br x) t y }
  exact nearlyKahler_standard_of_lie h6 hpos hsymm hskew hK hΛ hnk hP0

section Circle

variable {L M : Type*} [LieRing L] [LieAlgebra ℝ L] [FiniteDimensional ℝ L] [AddCommGroup M]
  [Module ℝ M] [FiniteDimensional ℝ M] {g : LinearMap.BilinForm ℝ M} {J : Module.End ℝ M}
  {Λ : M →ₗ[ℝ] Module.End ℝ M} {ι : M →ₗ[ℝ] L} {π : L →ₗ[ℝ] M}

omit [FiniteDimensional ℝ M] in
/-- A nearly Kähler structure of dimension 6 that is not Kähler has an adapted basis. -/
theorem exists_isAdapted_of_nearlyKahler (h6 : finrank ℝ M = 6) (hpos : ∀ x, x ≠ 0 → 0 < g x x)
    (hsymm : ∀ x y, g x y = g y x) (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y))
    (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z)) (hnk : ∀ x, Λ x (J x) = J (Λ x x))
    (hP0 : ¬ ∀ x y, Λ x (J y) = J (Λ x y)) :
    ∃ μ : ℝ, 0 < μ ∧ ∃ b : Basis (Fin 3 ⊕ Fin 3) ℝ M,
      IsAdapted g J (Λ.compl₂ J - Λ.compr₂ J) μ b ∧
        ∀ x y, (Λ.compl₂ J - Λ.compr₂ J) x y = -(Λ.compl₂ J - Λ.compr₂ J) y x := by
  have : FiniteDimensional ℝ M := FiniteDimensional.of_finrank_pos (by omega)
  have : Nontrivial M := nontrivial_of_finrank_pos (R := ℝ) (by omega)
  have hP : ∀ x y, (Λ.compl₂ J - Λ.compr₂ J) x y = -(Λ.compl₂ J - Λ.compr₂ J) y x := fun x y => by
    change Λ x (J y) - J (Λ x y) = -(Λ y (J x) - J (Λ y x))
    have k := hnk (x + y)
    simp only [map_add, LinearMap.add_apply, hnk] at k
    linear_combination (norm := abel) k
  obtain ⟨μ, hμ, b, hb⟩ := exists_isAdapted hsymm hJ hgJ hP
    (P_J_right hJ fun _ _ => rfl) (form_P_right hsymm hΛ hgJ fun _ _ => rfl) h6 hpos
    (fun k => hP0 fun X Y => sub_eq_zero.1 (LinearMap.congr_fun₂ k X Y))
  exact ⟨μ, hμ, b, hb, hP⟩

omit [FiniteDimensional ℝ L] [FiniteDimensional ℝ M] in
/-- **`𝔤 = 𝔥 + [𝔤, 𝔤]`** for the pair of a nearly Kähler structure of dimension 6 that is not
Kähler. There is no hypothesis on `𝔥`. -/
theorem IsHermitianPair.sup_commutator_eq_top (hp : IsHermitianPair g J Λ ι π)
    (h6 : finrank ℝ M = 6) (hpos : ∀ x, x ≠ 0 → 0 < g x x) (hsymm : ∀ x y, g x y = g y x)
    (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y))
    (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z)) (hnk : ∀ x, Λ x (J x) = J (Λ x x))
    (hP0 : ¬ ∀ x y, Λ x (J y) = J (Λ x y)) :
    LinearMap.ker π ⊔ Submodule.span ℝ (Set.range fun p : L × L => ⁅p.1, p.2⁆) = ⊤ := by
  obtain ⟨μ, hμ, b, hb, hP⟩ := exists_isAdapted_of_nearlyKahler h6 hpos hsymm hJ hgJ hΛ hnk hP0
  by_contra hne
  obtain ⟨f, hf, hf'⟩ := Submodule.exists_le_ker_of_lt_top _ (lt_top_iff_ne_top.2 hne)
  have nn : ∀ x, 0 ≤ g x x := fun x => by
    by_cases h : x = 0
    · rw [h, map_zero]
    · exact (hpos x h).le
  refine hf (hp.red.functional_eq_zero hp.torsion (IsUnit.mk0 2 two_ne_zero) hsymm hΛ hp.form hb
    (fun r hr => (mul_eq_zero.1 hr).resolve_right hμ.ne') (IsUnit.mk0 3 three_ne_zero) hJ hgJ
    hp.complex (fun _ _ => rfl) hP ?_ (fun a ha => hf' (Submodule.mem_sup_left ha))
    fun a c => hf' (Submodule.mem_sup_right (Submodule.subset_span ⟨(a, c), rfl⟩)))
  intro A w hA hw
  by_contra hw0
  have p : 0 < 5 * μ ^ 2 * g w w := by have := hpos w hw0; positivity
  have q : 0 ≤ LinearMap.trace ℝ M (A * A) := by
    rw [hb.trace_eq]
    refine Finset.sum_nonneg fun s _ => ?_
    rw [Module.End.mul_apply, hsymm, hA]
    exact nn _
  linarith

/-- **Isotropy `𝔲(1)`, without compactness.** Let `𝔤` have dimension 7 and `𝔪` dimension 6, and let
`𝔤` be larger than `[𝔤, 𝔤]`. Then `[𝔤, 𝔤]` is a complement of `𝔥`, it is `𝔰𝔬(3) ⊕ 𝔰𝔬(3)`, and the
structure on `𝔪` is the standard one. Here `s ^ 2 = 3`. -/
theorem IsHermitianPair.standard_of_commutator_ne_top (hp : IsHermitianPair g J Λ ι π)
    (h7 : finrank ℝ L = 7) (h6 : finrank ℝ M = 6)
    (hperf : Submodule.span ℝ (Set.range fun p : L × L => ⁅p.1, p.2⁆) ≠ ⊤)
    (hpos : ∀ x, x ≠ 0 → 0 < g x x) (hsymm : ∀ x y, g x y = g y x) (hJ : ∀ x, J (J x) = -x)
    (hgJ : ∀ x y, g (J x) y = -g x (J y)) (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z))
    (hnk : ∀ x, Λ x (J x) = J (Λ x x)) (hP0 : ¬ ∀ x y, Λ x (J y) = J (Λ x y))
    {s : ℝ} (hs : s ^ 2 = 3) :
    ∃ (ι' : M →ₗ[ℝ] L) (φ : M ≃ₗ[ℝ] So3 ℝ × So3 ℝ), (∀ x, π (ι' x) = x) ∧
      (∀ x y, ⁅ι' x, ι' y⁆ = ι' (π ⁅ι' x, ι' y⁆)) ∧
      (∀ x y, φ (π ⁅ι' x, ι' y⁆) = prodLie ℝ (φ x) (φ y)) ∧
      (∀ x, φ (s • J x) = ((φ x).1 - (2 : ℝ) • (φ x).2, (2 : ℝ) • (φ x).1 - (φ x).2)) ∧
      ∃ m : ℝ, m ≠ 0 ∧ ∀ x y, g x y = m * (2 * dot ℝ (φ x).1 (φ y).1 - dot ℝ (φ x).1 (φ y).2 -
        dot ℝ (φ x).2 (φ y).1 + 2 * dot ℝ (φ x).2 (φ y).2) := by
  have hsup := hp.sup_commutator_eq_top h6 hpos hsymm hJ hgJ hΛ hnk hP0
  obtain ⟨D, hD⟩ : ∃ D, D = Submodule.span ℝ (Set.range fun p : L × L => ⁅p.1, p.2⁆) := ⟨_, rfl⟩
  have mem : ∀ x y : L, ⁅x, y⁆ ∈ D := fun x y => hD ▸ Submodule.subset_span ⟨(x, y), rfl⟩
  have surj : Function.Surjective π := fun x => ⟨ι x, hp.red.proj x⟩
  have k1 : finrank ℝ (LinearMap.ker π) = 1 := by
    have := π.finrank_range_add_finrank_ker
    rw [LinearMap.range_eq_top.2 surj, finrank_top] at this
    omega
  rw [← hD] at hsup hperf
  have dim := Submodule.finrank_sup_add_finrank_inf_eq (LinearMap.ker π) D
  rw [hsup, finrank_top, k1, h7] at dim
  have lt := Submodule.finrank_lt (lt_top_iff_ne_top.2 hperf).ne
  have d6 : finrank ℝ D = 6 := by omega
  have hdis : LinearMap.ker π ⊓ D = ⊥ := Submodule.finrank_eq_zero.1 (by omega)
  let ρ : D →ₗ[ℝ] M := π.domRestrict D
  have hρ : Function.Injective ρ := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro x hx
    have : (x : L) ∈ LinearMap.ker π ⊓ D := ⟨hx, x.2⟩
    rw [hdis] at this
    exact Subtype.ext this
  let E := LinearEquiv.ofInjectiveOfFinrankEq ρ hρ (by rw [d6, h6])
  let ι' : M →ₗ[ℝ] L := D.subtype ∘ₗ E.symm.toLinearMap
  have p1 : ∀ x, π (ι' x) = x := fun x => E.apply_symm_apply x
  have m1 : ∀ x, ι' x ∈ D := fun x => (E.symm x).2
  have p2 : ∀ d ∈ D, ι' (π d) = d := fun d hd => by
    have : (⟨ι' (π d), m1 _⟩ : D) = ⟨d, hd⟩ := hρ (p1 (π d))
    exact congrArg Subtype.val this
  -- the new complement carries the structure
  have hp' : IsHermitianPair g J (Λ - isotropyAction ι π ∘ₗ (ι - ι')) ι' π := by
    have := hp.change_complement (κ := ι - ι')
      (fun x => by rw [LinearMap.sub_apply, map_sub, hp.red.proj, p1, sub_self]) fun a x ha => by
        have e1 : π ⁅a, ι' x⁆ = π ⁅a, ι x⁆ := by
          have := hp.red.lie_mem a (ι x - ι' x) ha (by rw [map_sub, hp.red.proj, p1, sub_self])
          rw [lie_sub, map_sub, sub_eq_zero] at this
          exact this.symm
        rw [LinearMap.sub_apply, LinearMap.sub_apply, lie_sub, hp.red.lie_stable a x ha, ← e1,
          p2 _ (mem _ _)]
    rwa [sub_sub_cancel] at this
  obtain ⟨Λ', hΛ'⟩ : ∃ Λ', Λ' = Λ - isotropyAction ι π ∘ₗ (ι - ι') := ⟨_, rfl⟩
  have k0 : ∀ x, π (ι x - ι' x) = 0 := fun x => by rw [map_sub, hp.red.proj, p1, sub_self]
  have Λe : ∀ x y, Λ' x y = Λ x y - π ⁅ι x - ι' x, ι y⁆ := fun x y => by rw [hΛ']; rfl
  rw [← hΛ'] at hp'
  let br : M →ₗ[ℝ] M →ₗ[ℝ] M := ((lieBilin L).compl₁₂ ι' ι').compr₂ π
  have hbr : ∀ x y, br x y = π ⁅ι' x, ι' y⁆ := fun _ _ => rfl
  have bι : ∀ x y, ι' (br x y) = ⁅ι' x, ι' y⁆ := fun x y => p2 _ (mem _ _)
  have hs0 : s ≠ 0 := fun e => by rw [e] at hs; norm_num at hs
  have cJ : ∀ x y, Λ' x (J y) - J (Λ' x y) = Λ x (J y) - J (Λ x y) := fun x y => by
    rw [Λe, Λe, hp.complex _ _ (k0 x), map_sub]; abel
  obtain ⟨φ, f1, f2, f3⟩ := nearlyKahler_standard_of_bracket h6 (br := br) (g := g)
    (K := s • J) (Λ := Λ')
    (fun x y => by rw [hbr, hbr, ← map_neg, lie_skew])
    (fun x y z => by
      rw [hbr x (br y z), hbr (br x y) z, hbr y (br x z), bι, bι, bι, leibniz_lie, map_add])
    hpos hsymm
    (fun x y => by
      simp only [LinearMap.smul_apply, map_smul, hgJ, smul_eq_mul, mul_neg])
    (fun x => by
      simp only [LinearMap.smul_apply, map_smul, hJ, smul_neg, smul_smul, ← sq, hs])
    ⟨fun x y => hp'.torsion x y, fun x y z => by
      rw [Λe, Λe, map_sub, map_sub, LinearMap.sub_apply, hΛ, hp.form _ _ _ (k0 x)]; ring⟩
    (fun x => by
      change Λ' x (s • J x) = s • J (Λ' x x)
      rw [map_smul, sub_eq_zero.1 ((cJ x x).trans (sub_eq_zero.2 (hnk x)))])
    (fun k => hP0 fun x y => sub_eq_zero.1 (by
      have k : Λ' x (s • J y) = s • J (Λ' x y) := k x y
      rw [map_smul] at k
      rw [← cJ, smul_right_injective M hs0 k, sub_self]))
  exact ⟨ι', φ, p1, fun x y => (p2 _ (mem _ _)).symm, f1, f2, f3⟩

/-- **Isotropy `𝔲(1)`: the Lie algebra is larger than its commutators.** If `𝔤` has dimension 7 and
is spanned by its brackets, then it has a derivation that is zero on `𝔥` and has trace 4. A nearly
Kähler structure that is not Kähler does not allow such a derivation. -/
theorem IsHermitianPair.commutator_ne_top (hp : IsHermitianPair g J Λ ι π)
    (h7 : finrank ℝ L = 7) (h6 : finrank ℝ M = 6) (hpos : ∀ x, x ≠ 0 → 0 < g x x)
    (hsymm : ∀ x y, g x y = g y x) (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y))
    (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z)) (hnk : ∀ x, Λ x (J x) = J (Λ x x))
    (hP0 : ¬ ∀ x y, Λ x (J y) = J (Λ x y)) :
    Submodule.span ℝ (Set.range fun p : L × L => ⁅p.1, p.2⁆) ≠ ⊤ := by
  intro hL
  have hL : Submodule.span ℝ {z : L | ∃ x y : L, ⁅x, y⁆ = z} = ⊤ := by
    rw [← hL]
    congr 1
    ext z
    simp
  obtain ⟨μ, hμ, b, hb, hP⟩ := exists_isAdapted_of_nearlyKahler h6 hpos hsymm hJ hgJ hΛ hnk hP0
  have h2 : IsUnit (2 : ℝ) := IsUnit.mk0 2 two_ne_zero
  have nn : ∀ x, 0 ≤ g x x := fun x => by
    by_cases h : x = 0
    · rw [h, map_zero]
    · exact (hpos x h).le
  -- a generator of the isotropy algebra
  have surj : Function.Surjective π := fun x => ⟨ι x, hp.red.proj x⟩
  have k1 : finrank ℝ (LinearMap.ker π) = 1 := by
    have := π.finrank_range_add_finrank_ker
    rw [LinearMap.range_eq_top.2 surj, finrank_top] at this
    omega
  obtain ⟨⟨a, ha⟩, ha0, ha1⟩ := finrank_eq_one_iff'.1 k1
  have ha : π a = 0 := ha
  have hk : ∀ x, π x = 0 → ∃ c : ℝ, x = c • a := fun x hx => by
    obtain ⟨c, hc⟩ := ha1 ⟨x, hx⟩
    exact ⟨c, (congrArg Subtype.val hc).symm⟩
  have hd : ∀ x, ∃ c : ℝ, x = ι (π x) + c • a := fun x => by
    obtain ⟨c, hc⟩ := hk (x - ι (π x)) (by rw [map_sub, hp.red.proj, sub_self])
    exact ⟨c, by rw [← hc]; abel⟩
  let A : Module.End ℝ M := isotropyAction ι π a
  have hA : ∀ x, A x = π ⁅a, ι x⁆ := fun _ => rfl
  have eA : ∀ x, ⁅a, x⁆ = ι (A (π x)) := fun x => by
    obtain ⟨c, hc⟩ := hd x
    rw [hA, hp.red.lie_stable a _ ha]
    conv_lhs => rw [hc, lie_add, lie_smul, lie_self, smul_zero, add_zero]
  have A0 : A ≠ 0 := fun k => ha0 (Subtype.ext
    (center_eq_zero_of_finrank_seven_real h7 hL fun y => by rw [eA, k]; simp))
  -- the Killing form at `a` is negative
  have tA : LinearMap.trace ℝ L (toEnd ℝ L L a ∘ₗ toEnd ℝ L L a) ≠ 0 := by
    have e1 : toEnd ℝ L L a ∘ₗ toEnd ℝ L L a = (ι ∘ₗ A ∘ₗ A) ∘ₗ π := LinearMap.ext fun x => by
      change ⁅a, ⁅a, x⁆⁆ = ι (A (A (π x)))
      rw [eA, eA, hp.red.proj]
    have e2 : π ∘ₗ ι ∘ₗ A ∘ₗ A = A ∘ₗ A := LinearMap.ext fun x => hp.red.proj _
    rw [e1, ← LinearMap.trace_comp_comm', e2, hb.trace_eq]
    intro k
    refine A0 (b.ext fun s => ?_)
    have e3 : ∀ s, g (b s) ((A ∘ₗ A) (b s)) = -g (A (b s)) (A (b s)) := fun s => by
      have := hp.form a (b s) (A (b s)) ha
      change g (b s) (A (A (b s))) = _
      rw [hA (A (b s)), eq_neg_iff_add_eq_zero, ← eq_neg_iff_add_eq_zero.1 this, hA (b s)]
      ring
    rw [Finset.sum_congr rfl fun s _ => e3 s, Finset.sum_neg_distrib, neg_eq_zero,
      Finset.sum_eq_zero_iff_of_nonneg fun s _ => nn _] at k
    by_contra h0
    exact (hpos _ h0).ne' (k s (Finset.mem_univ s))
  obtain ⟨D, hD, Da, tD⟩ := exists_derivation_of_finrank_seven_real h7 hL tA
  have Dι : ∀ x, D (ι (π x)) = D x := fun x => by
    obtain ⟨c, hc⟩ := hd x
    conv_rhs => rw [hc, map_add, map_smul, Da, smul_zero, add_zero]
  -- the derivation on `𝔪`
  let δ : Module.End ℝ M := π ∘ₗ D ∘ₗ ι
  have tδ : LinearMap.trace ℝ M δ = 4 := by
    rw [← tD]
    change LinearMap.trace ℝ M (π ∘ₗ D ∘ₗ ι) = _
    rw [LinearMap.trace_comp_comm']
    congr 1
    exact LinearMap.ext Dι
  -- the Lie algebra is unimodular
  have tr : ∀ v : L, LinearMap.trace ℝ L (LieAlgebra.ad ℝ L v) = 0 := fun v => by
    have : v ∈ Submodule.span ℝ {z : L | ∃ x y : L, ⁅x, y⁆ = z} := by rw [hL]; trivial
    induction this using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨x, y, rfl⟩ := hx
      rw [LieHom.map_lie, Ring.lie_def, map_sub, LinearMap.trace_mul_comm, sub_self]
    | zero => rw [map_zero, map_zero]
    | add x y _ _ hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | smul c x _ hx => rw [map_smul, map_smul, hx, smul_zero]
  have hu : ∑ s, Λ (b s) (b s) = 0 := hb.bijective.1 (by
    rw [map_zero]
    refine LinearMap.ext fun v => ?_
    have t1 := hb.trace_skew h2 hsymm (hΛ v)
    have t2 : LinearMap.trace ℝ M (π ∘ₗ LieAlgebra.ad ℝ L (ι v) ∘ₗ ι) = 0 := by
      rw [LinearMap.trace_comp_comm', ← tr (ι v), ← sub_eq_zero, ← map_sub]
      -- the difference maps `𝔤` to `𝔪` and factors through `𝔥`
      refine (LinearMap.isNilpotent_trace_of_isNilpotent ⟨2, LinearMap.ext fun x => ?_⟩).eq_zero
      obtain ⟨c, hc⟩ := hd x
      obtain ⟨E, dE⟩ : ∃ E, E = (LieAlgebra.ad ℝ L (ι v) ∘ₗ ι) ∘ₗ π - LieAlgebra.ad ℝ L (ι v) :=
        ⟨_, rfl⟩
      have E1 : ∀ x, E (ι x) = 0 := fun x => by
        rw [dE]
        change ⁅ι v, ι (π (ι x))⁆ - ⁅ι v, ι x⁆ = 0
        rw [hp.red.proj, sub_self]
      have E2 : E a = ι (A v) := by
        rw [dE]
        change ⁅ι v, ι (π a)⁆ - ⁅ι v, a⁆ = _
        rw [ha, map_zero, lie_zero, zero_sub, lie_skew, eA, hp.red.proj]
      rw [← dE, pow_two]
      change E (E x) = 0
      rw [hc, map_add, E1, zero_add, map_smul, E2, map_smul, E1, smul_zero]
    rw [hb.trace_eq] at t1 t2
    have e : ∀ s, g (Λ (b s) (b s)) v =
        g (b s) ((π ∘ₗ LieAlgebra.ad ℝ L (ι v) ∘ₗ ι) (b s)) - g (b s) (Λ v (b s)) := fun s => by
      change _ = g (b s) (π ⁅ι v, ι (b s)⁆) - _
      rw [← hp.torsion, map_sub, hΛ]; ring
    rw [map_sum, LinearMap.sum_apply, LinearMap.zero_apply, Finset.sum_congr rfl fun s _ => e s,
      Finset.sum_sub_distrib, t1, t2, sub_zero])
  -- the action on `𝔪` of the isotropy part of `D (ι x)`
  let Ξ : M →ₗ[ℝ] Module.End ℝ M := isotropyAction ι π ∘ₗ (D ∘ₗ ι - ι ∘ₗ δ)
  have pΞ : ∀ x, π (D (ι x) - ι (δ x)) = 0 := fun x => by
    rw [map_sub, hp.red.proj]; exact sub_self _
  have Ξv : ∀ x y, Ξ x y = π ⁅D (ι x), ι y⁆ - π ⁅ι (δ x), ι y⁆ := fun x y => by
    change π ⁅D (ι x) - ι (δ x), ι y⁆ = _
    rw [sub_lie, map_sub]
  have := trace_derivation_of_pair hb (fun r hr => (mul_eq_zero.1 hr).resolve_right hμ.ne') h2
    (IsUnit.mk0 3 three_ne_zero) hsymm hΛ hJ hgJ (fun _ _ => rfl) hP
    (bianchi_isotropy hp.torsion) isotropyCurvature_anti
    (fun x y z t => hp.form _ z t (hp.red.part_mem x y))
    (fun x y z => hp.complex _ z (hp.red.part_mem x y)) hu δ (Ξ := Ξ)
    (fun x y => hp.complex _ y (pΞ x)) fun x y => by
      rw [hp.torsion, hp.torsion, hp.torsion, Ξv, Ξv]
      change π (D (ι (π ⁅ι x, ι y⁆))) = _
      rw [Dι, hD, map_add, ← lie_skew (ι x) (D (ι y)), ← lie_skew (ι x) (ι (δ y)), map_neg, map_neg]
      abel
  rw [tδ] at this
  norm_num at this

/-- **Isotropy `𝔲(1)`, without compactness.** Let `𝔤` have dimension 7 and `𝔪` dimension 6, with a
nearly Kähler structure on `𝔪` that is not Kähler. Then `[𝔤, 𝔤]` is a complement of `𝔥`, it is
`𝔰𝔬(3) ⊕ 𝔰𝔬(3)`, and the structure on `𝔪` is the standard one. Here `s ^ 2 = 3`. -/
theorem IsHermitianPair.standard_of_finrank_seven (hp : IsHermitianPair g J Λ ι π)
    (h7 : finrank ℝ L = 7) (h6 : finrank ℝ M = 6) (hpos : ∀ x, x ≠ 0 → 0 < g x x)
    (hsymm : ∀ x y, g x y = g y x) (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y))
    (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z)) (hnk : ∀ x, Λ x (J x) = J (Λ x x))
    (hP0 : ¬ ∀ x y, Λ x (J y) = J (Λ x y)) {s : ℝ} (hs : s ^ 2 = 3) :
    ∃ (ι' : M →ₗ[ℝ] L) (φ : M ≃ₗ[ℝ] So3 ℝ × So3 ℝ), (∀ x, π (ι' x) = x) ∧
      (∀ x y, ⁅ι' x, ι' y⁆ = ι' (π ⁅ι' x, ι' y⁆)) ∧
      (∀ x y, φ (π ⁅ι' x, ι' y⁆) = prodLie ℝ (φ x) (φ y)) ∧
      (∀ x, φ (s • J x) = ((φ x).1 - (2 : ℝ) • (φ x).2, (2 : ℝ) • (φ x).1 - (φ x).2)) ∧
      ∃ m : ℝ, m ≠ 0 ∧ ∀ x y, g x y = m * (2 * dot ℝ (φ x).1 (φ y).1 - dot ℝ (φ x).1 (φ y).2 -
        dot ℝ (φ x).2 (φ y).1 + 2 * dot ℝ (φ x).2 (φ y).2) :=
  hp.standard_of_commutator_ne_top h7 h6
    (hp.commutator_ne_top h7 h6 hpos hsymm hJ hgJ hΛ hnk hP0) hpos hsymm hJ hgJ hΛ hnk hP0 hs

end Circle

end MathlibExt.ThreeSymmetric
