import Leitner2005.Thesis.DistPresentation

/-!
# Divided-power bialgebras and formal group laws, without a counit hypothesis

Two general facts used for Proposition 6.2.13.

* `exists_law_of_comul`: let `U` be an algebra with a basis `b_J` indexed by multi-indices,
  `b_0 = 1`, and let `Δ : U → U ⊗ U` be a homomorphism of algebras with
  `Δ b_J = ∑_{A + B = J} b_A ⊗ b_B`. Then `U = Dist(G)` for a formal group law `G`, with
  `b_J = δ_J`. Coassociativity follows from the formula, and the counit `b_J ↦ [J = 0]` is
  automatically multiplicative (`eps_mul`): `m(A, B) = ε(b_A b_B)` satisfies
  `m(A, B) = 2 m(A, B)` once `m` vanishes in lower degree.
* `comul_orderedMono`: the comultiplication of an ordered product of divided power sequences.
* `exists_presBasis`: if the relations of a presentation `TX / I` form a Gröbner–Shirshov basis,
  then the normal words form a basis of `TX / I`.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Prop. 4.2.7, Prop. 6.2.13.
-/

namespace Leitner2005.Thesis.DistDvps

open FormalGroups Leitner2005.DistPresentation UGB.GrobnerShirshov QOU.GrobnerShirshov
  UGB.GrobnerShirshov.Diamond QOU.GrobnerShirshov.Diamond QOU.GrobnerShirshov.BlockSplay
  QOU.GrobnerShirshov.Quadratic AlgElement
open scoped TensorProduct

noncomputable section

set_option linter.unusedSectionVars false

section Dvps

variable {R : Type*} [CommRing R] {ι : Type*} [DecidableEq ι] {U : Type*} [Ring U] [Algebra R U]
  (b : Module.Basis (ι →₀ ℕ) R U) (Δ : U →ₐ[R] U ⊗[R] U)
  (hΔ : ∀ J, Δ (b J) = ∑ q ∈ Finset.antidiagonal J, b q.1 ⊗ₜ[R] b q.2) (hb0 : b 0 = 1)

/-- The counit `b_J ↦ [J = 0]`, as a linear map. -/
def eps : U →ₗ[R] R := Finsupp.lapply 0 ∘ₗ b.repr.toLinearMap

lemma eps_basis (J : ι →₀ ℕ) : eps b (b J) = if J = 0 then 1 else 0 := by
  change b.repr (b J) 0 = _
  rw [Module.Basis.repr_self, Finsupp.single_apply]

include hΔ in
lemma eps_comul (w : U) : LinearMap.mul' R R (TensorProduct.map (eps b) (eps b) (Δ w)) = eps b w := by
  have : (LinearMap.mul' R R ∘ₗ TensorProduct.map (eps b) (eps b)) ∘ₗ Δ.toLinearMap = eps b := by
    refine b.ext fun J => ?_
    change LinearMap.mul' R R (TensorProduct.map (eps b) (eps b) (Δ (b J))) = _
    rw [hΔ, map_sum, map_sum, eps_basis]
    simp only [TensorProduct.map_tmul, LinearMap.mul'_apply, eps_basis]
    split_ifs with h
    · subst h
      rw [Finset.HasAntidiagonal.antidiagonal_zero, Finset.sum_singleton]; simp
    · refine Finset.sum_eq_zero fun q hq => ?_
      rw [Finset.mem_antidiagonal] at hq
      by_cases h1 : q.1 = 0
      · rw [if_neg (show q.2 ≠ 0 from fun h2 => h (by rw [← hq, h1, h2, add_zero])), mul_zero]
      · rw [if_neg h1, zero_mul]
  exact LinearMap.congr_fun this w

include hΔ in
lemma eps_mul_basis (A B : ι →₀ ℕ) : eps b (b A * b B) =
    ∑ x ∈ Finset.antidiagonal A ×ˢ Finset.antidiagonal B,
      eps b (b x.1.1 * b x.2.1) * eps b (b x.1.2 * b x.2.2) := by
  rw [← eps_comul b Δ hΔ, map_mul, hΔ, hΔ, Finset.sum_mul_sum, ← Finset.sum_product', map_sum,
    map_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Algebra.TensorProduct.tmul_mul_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply]

include hΔ hb0 in
/-- The counit is multiplicative. -/
lemma eps_mul_eq (A B : ι →₀ ℕ) :
    eps b (b A * b B) = if A = 0 ∧ B = 0 then 1 else 0 := by
  induction hn : A.degree + B.degree using Nat.strong_induction_on generalizing A B with
  | _ n ih =>
    by_cases hA : A = 0
    · subst hA; rw [hb0, one_mul, eps_basis]; simp
    by_cases hB : B = 0
    · subst hB; rw [hb0, mul_one, eps_basis]; simp
    rw [if_neg fun h => hA h.1]
    have h := eps_mul_basis b Δ hΔ A B
    rw [Finset.sum_eq_add (a := ((A, 0), (B, 0))) (b := ((0, A), (0, B)))] at h
    · dsimp only at h
      rw [hb0, one_mul, ← hb0, eps_basis, if_pos rfl, mul_one, one_mul] at h
      exact left_eq_add.mp h
    · intro he; exact hA (Prod.ext_iff.mp (Prod.ext_iff.mp he).1).1
    · rintro ⟨⟨a, a'⟩, ⟨c, c'⟩⟩ hx ⟨hx1, hx2⟩
      simp only [Finset.mem_product, Finset.mem_antidiagonal] at hx
      obtain ⟨ha, hc⟩ := hx
      have hd1 : a.degree + a'.degree = A.degree := by rw [← ha, Finsupp.degree_add]
      have hd2 : c.degree + c'.degree = B.degree := by rw [← hc, Finsupp.degree_add]
      have hne : ¬(a' = 0 ∧ c' = 0) := by
        rintro ⟨rfl, rfl⟩
        rw [add_zero] at ha hc; subst ha; subst hc; exact hx1 rfl
      have hne' : ¬(a = 0 ∧ c = 0) := by
        rintro ⟨rfl, rfl⟩
        rw [zero_add] at ha hc; subst ha; subst hc; exact hx2 rfl
      have hlt : a.degree + c.degree < n := by
        have : a'.degree ≠ 0 ∨ c'.degree ≠ 0 := by
          by_contra h0
          push_neg at h0
          exact hne ⟨(Finsupp.degree_eq_zero_iff _).mp h0.1, (Finsupp.degree_eq_zero_iff _).mp h0.2⟩
        omega
      dsimp only
      rw [ih _ hlt a c rfl, if_neg hne', zero_mul]
    · intro h0; exact absurd (by simp) h0
    · intro h0; exact absurd (by simp) h0

/-- The counit, as a homomorphism of algebras. -/
def epsHom : U →ₐ[R] R := AlgHom.ofLinearMap (eps b)
  (by rw [← hb0, eps_basis, if_pos rfl])
  (by
    have : (LinearMap.mul R U).compr₂ (eps b) = (LinearMap.mul R R).compl₁₂ (eps b) (eps b) := by
      refine b.ext fun A => b.ext fun B => ?_
      change eps b (b A * b B) = eps b (b A) * eps b (b B)
      rw [eps_mul_eq b Δ hΔ hb0, eps_basis, eps_basis]
      by_cases hA : A = 0 <;> by_cases hB : B = 0 <;> simp [hA, hB]
    exact fun x y => LinearMap.congr_fun₂ this x y)

lemma algHom_ext_basis {V : Type*} [Semiring V] [Algebra R V] {f g : U →ₐ[R] V}
    (h : ∀ J, f (b J) = g (b J)) : f = g :=
  AlgHom.toLinearMap_injective (b.ext h)

/-- The bialgebra structure of `U`. -/
abbrev dvpsBialgebra : Bialgebra R U :=
  Bialgebra.ofAlgHom Δ (epsHom b Δ hΔ hb0)
    (algHom_ext_basis b fun J => by
      simp only [AlgHom.comp_apply, hΔ, map_sum, Algebra.TensorProduct.map_tmul, AlgHom.id_apply,
        TensorProduct.sum_tmul, TensorProduct.tmul_sum, Finset.sum_sigma']
      refine Finset.sum_nbij' (fun ⟨⟨_, j⟩, ⟨k, l⟩⟩ => ⟨(k, l + j), (l, j)⟩)
        (fun ⟨⟨i, _⟩, ⟨k, l⟩⟩ => ⟨(i + k, l), (i, k)⟩) ?_ ?_ ?_ ?_ ?_ <;>
      · rintro ⟨⟨i, j⟩, ⟨k, l⟩⟩ h
        simp only [Finset.mem_sigma, Finset.mem_antidiagonal] at h ⊢
        obtain ⟨h1, h2⟩ := h
        subst h2; subst h1
        first | rfl | (simp [add_assoc]))
    (algHom_ext_basis b fun J => by
      change (Algebra.TensorProduct.map _ _) (Δ (b J)) = 1 ⊗ₜ[R] b J
      rw [hΔ, map_sum, Finset.sum_eq_single (0, J)]
      · change eps b (b 0) ⊗ₜ[R] b J = _
        rw [eps_basis, if_pos rfl]
      · rintro ⟨A, B⟩ hq hne
        rw [Finset.mem_antidiagonal] at hq
        change eps b (b A) ⊗ₜ[R] b B = _
        rw [eps_basis, if_neg, TensorProduct.zero_tmul]
        rintro rfl
        rw [zero_add] at hq; exact hne (by rw [← hq])
      · intro h0; exact absurd (by simp) h0)
    (algHom_ext_basis b fun J => by
      change (Algebra.TensorProduct.map _ _) (Δ (b J)) = b J ⊗ₜ[R] 1
      rw [hΔ, map_sum, Finset.sum_eq_single (J, 0)]
      · change b J ⊗ₜ[R] eps b (b 0) = _
        rw [eps_basis, if_pos rfl]
      · rintro ⟨A, B⟩ hq hne
        rw [Finset.mem_antidiagonal] at hq
        change b A ⊗ₜ[R] eps b (b B) = _
        rw [eps_basis, if_neg, TensorProduct.tmul_zero]
        rintro rfl
        rw [add_zero] at hq; exact hne (by rw [← hq])
      · intro h0; exact absurd (by simp) h0)

include hΔ hb0 in
/-- **From a divided-power basis to a formal group law** (Prop. 4.2.7). An algebra with a basis
`b_J`, `b_0 = 1`, and an algebra homomorphism `Δ` with `Δ b_J = ∑_{A + B = J} b_A ⊗ b_B` is
`Dist(G)` for a formal group law `G`, with `b_J = δ_J`. -/
theorem exists_law_of_comul [Finite ι] : ∃ G : FormalGroupLaw R ι,
    (∀ u v, b.repr (u * v) = conv G (b.repr u) (b.repr v)) ∧ b.repr 1 = one := by
  letI := dvpsBialgebra b Δ hΔ hb0
  obtain ⟨G, -, h1, h2⟩ := cartier b (fun J => hΔ J) hb0
  exact ⟨G, h1, h2⟩

end Dvps

/-! ### Ordered products of divided power sequences -/

section Ordered

variable {R : Type*} [CommRing R] {ι : Type*} [DecidableEq ι] {U : Type*} [Ring U] [Algebra R U]
  (Δ : U →ₐ[R] U ⊗[R] U) (e : ι → ℕ → U)
  (heΔ : ∀ j m, Δ (e j m) = ∑ q ∈ Finset.antidiagonal m, e j q.1 ⊗ₜ[R] e j q.2)

include heΔ in
/-- For `J` supported on `l`, `Δ(∏_j e_j(J_j)) = ∑_{A + B = J} ∏_j e_j(A_j) ⊗ ∏_j e_j(B_j)`. -/
theorem comul_orderedMono (l : List ι) (hl : l.Nodup) (J : ι →₀ ℕ)
    (hJ : ∀ x, x ∉ l → J x = 0) :
    Δ (orderedMono e l J) =
      ∑ q ∈ Finset.antidiagonal J, orderedMono e l q.1 ⊗ₜ[R] orderedMono e l q.2 := by
  induction l generalizing J with
  | nil =>
    have hJ0 : J = 0 := by ext x; exact hJ x (List.not_mem_nil)
    subst hJ0
    rw [Finset.HasAntidiagonal.antidiagonal_zero, Finset.sum_singleton]
    exact map_one Δ
  | cons j l ih =>
    have hjl : j ∉ l := (List.nodup_cons.1 hl).1
    have hJ' : ∀ x, x ∉ l → J.erase j x = 0 := by
      intro x hx
      by_cases hxj : x = j
      · subst hxj; simp
      · rw [Finsupp.erase_ne hxj]; exact hJ x (by simp [hxj, hx])
    have hrest : orderedMono e l J = orderedMono e l (J.erase j) :=
      orderedMono_congr e l fun x hx => by
        rw [Finsupp.erase_ne (fun h => hjl (by rw [← h]; exact hx))]
    rw [orderedMono_cons, map_mul, heΔ, hrest, ih (List.nodup_cons.1 hl).2 _ hJ',
      Finset.sum_mul_sum, ← Finset.sum_product', sum_antidiagonal_split j J]
    refine Finset.sum_congr rfl fun x hx => ?_
    simp only [Finset.mem_product, Finset.mem_antidiagonal] at hx
    have hp : ∀ (a : ℕ) (p : ι →₀ ℕ), p j = 0 →
        orderedMono e (j :: l) (Finsupp.single j a + p) = e j a * orderedMono e l p := by
      intro a p hpj
      rw [orderedMono_cons]
      simp only [Finsupp.add_apply, Finsupp.single_eq_same, hpj, add_zero]
      congr 1
      exact orderedMono_congr e l fun y hy => by
        rw [Finsupp.add_apply, Finsupp.single_eq_of_ne (fun h => hjl (by rw [← h]; exact hy)),
          zero_add]
    have h1 : x.2.1 j = 0 := by
      have := congrArg (fun F => F j) hx.2
      simp only [Finsupp.add_apply, Finsupp.erase_same] at this; omega
    have h2 : x.2.2 j = 0 := by
      have := congrArg (fun F => F j) hx.2
      simp only [Finsupp.add_apply, Finsupp.erase_same] at this; omega
    rw [hp _ _ h1, hp _ _ h2, Algebra.TensorProduct.tmul_mul_tmul]

end Ordered

/-! ### The basis of normal words -/

section PresBasis

variable {X : Type*} [DecidableEq X] {R : Type*} [CommRing R] [DecidableEq R] [Nontrivial R]
  {β : Type*} [LinearOrder β] [WellFoundedLT β] (P : DistPresentationData X R β)

/-- If the relations form a Gröbner–Shirshov basis, the normal words are a basis of `TX / I`. -/
theorem exists_presBasis (hgs : IsGrobnerShirshovBasis X R P.ord P.sys) :
    ∃ B : Module.Basis {m : Monomial X // NormalFormMonomial P.ord P.sys m} R P.PresentedAlg,
      ∀ m, B m = RingQuot.mkAlgHom R P.PresRel (ofW m.val) := by
  obtain ⟨B, hB⟩ := NFBasis.normalFormBasis_of_isGrobnerShirshovBasis hgs P.lc_isUnit
  let eQuot : QuotAlg P.sys ≃ₗ[R] MA X R ⧸ ctxSpan (sysRels P.sys) :=
    Submodule.Quotient.equiv _ _ freeAlgEquivMA (systemIdeal_map P.sys)
  have hker_mk : ctxSpan (sysRels P.sys) =
      LinearMap.ker (RingQuot.mkAlgHom R P.PresRel).toLinearMap := by
    ext z
    rw [LinearMap.mem_ker, AlgHom.toLinearMap_apply]
    exact (P.mkAlgHom_eq_zero_iff_mem_ctxSpan z).symm
  let ePres : QuotAlg P.sys ≃ₗ[R] P.PresentedAlg :=
    eQuot.trans ((Submodule.quotEquivOfEq _ _ hker_mk).trans
      (LinearMap.quotKerEquivOfSurjective (RingQuot.mkAlgHom R P.PresRel).toLinearMap
        (RingQuot.mkAlgHom_surjective R P.PresRel)))
  refine ⟨B.map ePres, fun m => ?_⟩
  rw [Module.Basis.map_apply, hB]
  simp only [ePres, eQuot, toQuot, LinearEquiv.trans_apply, Submodule.Quotient.equiv_apply,
    Submodule.mapQ_apply, Submodule.mkQ_apply, Submodule.quotEquivOfEq_mk,
    LinearMap.quotKerEquivOfSurjective_apply_mk, AlgHom.toLinearMap_apply,
    LinearEquiv.coe_toLinearMap, freeAlgEquivMA_mk, toMA_single]

end PresBasis

end

end Leitner2005.Thesis.DistDvps
