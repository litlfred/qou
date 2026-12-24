import QOU.Transcendental.MathlibExt.SphereBundleEuler
import QOU.Transcendental.MathlibExt.OpenInduction

/-!
# The Euler characteristic of a tower of fibre bundles

Let `p : E → B` be a fibre bundle with fibre `F`, where `B` has open induction
(`MathlibExt.OpenInduction`) and `F` has finite singular homology over a commutative Artinian ring
`k`. Then `E` and `B` have finite singular homology and `ℓ(k) · χ(E) = χ(F) · χ(B)`
(`euler_mul_openInduction`), with `ℓ(k)` the length of `k` (`1` for a field).

A linearly triangulated space has open induction (`openInduction_gtri`), and so does the total
space of a bundle whose base and fibre have it (`MathlibExt.OpenInduction.of_bundle`). So the formula
can be iterated: for a tower `⋯ → S₂ → S₁ → S₀` of `Sᵈ`-bundles over a triangulated `S₀`,

  `χ(Sₙ) = (1 + (-1)ᵈ)ⁿ · χ(S₀)`  (`euler_sphere_tower`),

which for `d = 2` doubles at each level (`euler_two_sphere_tower`). No level above `S₀` is assumed to
be triangulated.

**Why.** The property "`V` and `p⁻¹(V)` have finite homology and `ℓ(k) · χ(p⁻¹V) = χ(F) · χ(V)`" of
subsets `V` of the base is glued, by the Mayer–Vietoris sequences of `V ∪ V'` and of its preimage
(`MathlibExt.FibreEulerStep.Good.union`). It holds for a small contractible `V`, over which the
bundle is a product, so that `p⁻¹(V)` has the homotopy type of `F`. Open induction on the base gives
it for the whole base.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.FibreEulerTower

open Set Metric CentralExtension.Cech CentralExtension.Cech.PL MathlibExt.EulerCharFinite
  MathlibExt.SingularOpenMayerVietoris MathlibExt.MayerVietorisChains MathlibExt.SingularAffine
  MathlibExt.SingularChainsBridge MathlibExt.FibreEulerStep MathlibExt.FibreEulerBase

local notation "χ" => EulerCharExactSequence.eulerChar

section Bundle

universe u

variable (k : Type u) [CommRing k] {E B F : Type u} [TopologicalSpace E] [TopologicalSpace B]
  [TopologicalSpace F]

/-- **`ℓ(k) · χ(E) = χ(F) · χ(B)` for a fibre bundle over a base with open induction.** -/
theorem euler_mul_openInduction [IsArtinianRing k] (hB : OpenInduction B) (p : C(E, B)) {N : ℕ}
    (fF : FinLen (fullCpx k (singular F))) (bF : Bdd (fullCpx k (singular F)) N)
    (hloc : ∀ x : B, ∃ U : Set B, IsOpen U ∧ x ∈ U ∧
      ∃ e : p ⁻¹' U ≃ₜ U × F, ∀ z, ((e z).1 : B) = p z) :
    FinLen (fullCpx k (singular E)) ∧ FinLen (fullCpx k (singular B)) ∧ ∃ M,
      Bdd (fullCpx k (singular E)) M ∧ Bdd (fullCpx k (singular B)) M ∧ ∀ M', M ≤ M' →
        EulerCharExactSequence.len (k := k) k * χ (fullCpx k (singular E)) M' =
          χ (fullCpx k (singular F)) N * χ (fullCpx k (singular B)) M' := by
  have key : Good k p F N univ := by
    refine hB (Good k p F N) (Good.of_trivial k fF bF (Or.inl rfl))
      (fun A A' hA hA' a a' b => Good.union k hA hA' a a' b) fun x => ?_
    obtain ⟨U, hU, hxU, e, he⟩ := hloc x
    refine ⟨U, hU, hxU, fun W hWU _ hWc => Good.of_trivial k fF bF (Or.inr ?_)⟩
    obtain ⟨c⟩ := ContractibleSpace.hequiv_unit W
    have hc : Nonempty (ContinuousMap.HomotopyEquiv W PUnit.{u + 1}) :=
      ⟨c.trans (Homeomorph.homeomorphOfUnique Unit PUnit.{u + 1}).toHomotopyEquiv⟩
    exact ⟨hc, MathlibExt.FibreRestrictTrivial.preimage_hequiv p hWU e he hc⟩
  obtain ⟨fB, fE, M, bB, bE, hχ⟩ := key
  rw [preimage_univ] at fE bE hχ
  let eB := chainHomotopyEquiv k (Homeomorph.Set.univ B).toHomotopyEquiv
  let eE := chainHomotopyEquiv k (Homeomorph.Set.univ E).toHomotopyEquiv
  refine ⟨fE.of_homotopyEquiv eE, fB.of_homotopyEquiv eB, M, bE.of_homotopyEquiv eE,
    bB.of_homotopyEquiv eB, fun M' hM' => ?_⟩
  rw [← eulerChar_eq eE, ← eulerChar_eq eB]
  exact hχ M' hM'

end Bundle

/-! ### Triangulated spaces have open induction -/

/-- **A linearly triangulated space has open induction.** -/
theorem openInduction_gtri {m : ℕ} {Ω : Set (Fin m → ℝ)} (S₀ : GTri Ω) : OpenInduction Ω := by
  refine OpenInduction.of_refinement fun U hU => ?_
  letI : CompactSpace Ω := S₀.T.H.compactSpace
  obtain ⟨δ, hδ, hleb⟩ := lebesgue_number_lemma_of_metric isCompact_univ (fun x => (hU x).1)
    fun x _ => mem_iUnion.2 ⟨x, (hU x).2⟩
  obtain ⟨S, hB, -⟩ := S₀.exists_fine (G := Unit) (gtriBound S₀) (gtri_bounded S₀)
    (reach_self_gtri S₀ Unit) (show 0 < (δ / 4) ^ 2 by positivity)
  let H := S.T.H
  let P : Finset S.T.V → Set Ω := fun T => H.symm ⁻¹' piece S.T.F T ∅
  refine ⟨{A | ∃ T : Finset S.T.V, T.Nonempty ∧ A = P T}, ?_, ?_, ?_, Fintype.card S.T.V,
    fun i => P {(Fintype.equivFin S.T.V).symm i}, fun i => ⟨_, Finset.singleton_nonempty _, rfl⟩, ?_⟩
  · rintro W ⟨T, -, rfl⟩
    have : piece S.T.F T (∅ : Set (S.T.V → ℝ)) = ⋂ v ∈ T, {x : PSpace S.T.F | 0 < x.1 v} := by
      ext x
      simp [piece]
    refine IsOpen.preimage H.symm.continuous ?_
    rw [this]
    exact isOpen_biInter_finset fun v _ =>
      isOpen_lt continuous_const ((continuous_apply v).comp continuous_subtype_val)
  · rintro W ⟨T, hT, rfl⟩ W' ⟨T', -, rfl⟩
    refine ⟨T ∪ T', hT.mono Finset.subset_union_left, ?_⟩
    simp only [P]
    rw [← preimage_inter, piece_inter, union_empty]
  · rintro W ⟨T, hT, rfl⟩
    rcases MathlibExt.SimplicialPieceContractible.piece_hequiv S.T.F hT with ⟨-, ⟨c⟩⟩ | ⟨-, h0⟩
    · have hPT : P T = H '' piece S.T.F T ∅ := (H.image_eq_preimage _).symm
      obtain ⟨v, hv⟩ := hT
      let y : Ω := H (c.invFun PUnit.unit : PSpace S.T.F)
      have hy : y ∈ (S.T.fam v : Set Ω) := by
        have h1 : y ∈ P T := by
          show H.symm (H (c.invFun PUnit.unit : PSpace S.T.F)) ∈ piece S.T.F T ∅
          rw [Homeomorph.symm_apply_apply]
          exact (c.invFun PUnit.unit).2
        exact h1.1 v hv
      obtain ⟨x, hx⟩ := hleb y (mem_univ y)
      refine Or.inr ⟨(((Homeomorph.setCongr hPT).trans
        (H.image (piece S.T.F T ∅)).symm).toHomotopyEquiv.trans c).contractibleSpace, x,
        fun q hq => hx ?_⟩
      rw [Metric.mem_ball]
      exact S.dist_lt_of_mem_fam (by positivity) hB (by linarith) (hq.1 v hv) hy
    · exact Or.inl (by simp only [P, h0, preimage_empty])
  · refine eq_univ_of_forall fun q => ?_
    obtain ⟨v, hv⟩ := stars_cover S.T.F (H.symm q)
    exact mem_iUnion.2 ⟨Fintype.equivFin S.T.V v, by simpa [P, piece] using hv⟩

/-- The realisation of a finite simplicial complex has open induction. -/
theorem openInduction_pspace {m : ℕ} (F : Finset (Finset (Fin m))) : OpenInduction (PSpace F) :=
  openInduction_gtri (Ω := Real4 (K := ℝ) F)
    { T := ⟨Fin m, F, Homeomorph.refl _⟩
      P := fun w => Pi.single w 1
      hP := fun q => by
        funext i
        change q.1 i = _
        simp [Pi.single_apply] }

/-- The unit sphere of `ℝᵈ⁺¹` has open induction. -/
theorem openInduction_sphere (d : ℕ) :
    OpenInduction (sphere (0 : EuclideanSpace ℝ (Fin (d + 1))) 1) := by
  obtain ⟨e⟩ := MathlibExt.SimplexBoundarySphere.nonempty_homeomorph_sphere d
  exact (openInduction_pspace _).of_homeomorph e

/-! ### Towers -/

variable (k : Type) [CommRing k]

/-- A space with open induction has finite singular homology, vanishing in high degrees. -/
theorem finite_openInduction [IsArtinianRing k] {B : Type} [TopologicalSpace B]
    (hB : OpenInduction B) :
    FinLen (fullCpx k (singular B)) ∧ ∃ M, Bdd (fullCpx k (singular B)) M := by
  obtain ⟨fP, bP, -⟩ := MathlibExt.SingularPoint.point k
  obtain ⟨-, fB, M, -, bB, -⟩ := euler_mul_openInduction k hB (ContinuousMap.id B) fP bP
    fun x => ⟨univ, isOpen_univ, mem_univ x, (Homeomorph.prodPUnit _).symm, fun _ => rfl⟩
  exact ⟨fB, M, bB⟩

/-- **`χ(E) = (1 + (-1)ᵈ) · χ(B)` for an `Sᵈ`-bundle over a base with open induction.** -/
theorem euler_sphere_bundle [IsArtinianRing k] {E B : Type} [TopologicalSpace E]
    [TopologicalSpace B] (hB : OpenInduction B) (d : ℕ) (p : C(E, B))
    (hloc : ∀ x : B, ∃ U : Set B, IsOpen U ∧ x ∈ U ∧
      ∃ e : p ⁻¹' U ≃ₜ U × sphere (0 : EuclideanSpace ℝ (Fin (d + 1))) 1,
        ∀ z, ((e z).1 : B) = p z) :
    ∃ M, ∀ M', M ≤ M' →
      χ (fullCpx k (singular E)) M' = (1 + (-1) ^ d) * χ (fullCpx k (singular B)) M' := by
  obtain ⟨fS, N, bS, hS⟩ := MathlibExt.SphereEuler.euler_sphere k d
  obtain ⟨-, -, M, -, -, h⟩ := euler_mul_openInduction k hB p fS bS hloc
  refine ⟨M, fun M' hM' => ?_⟩
  have h' := h M' hM'
  rw [hS N le_rfl] at h'
  rcases subsingleton_or_nontrivial k with hk | hk
  · have hz : ∀ (K : ChainComplex (ModuleCat.{0} k) ℕ) (m : ℕ), χ K m = 0 := fun K m => by
      simp [EulerCharExactSequence.eulerChar, EulerCharExactSequence.len,
        Module.length_eq_zero_of_subsingleton_ring]
    rw [hz, hz, mul_zero]
  · have hl : (0 : ℤ) < EulerCharExactSequence.len (k := k) k := by
      have h1 : 0 < Module.length k k := Module.length_pos
      have h2 : Module.length k k ≠ ⊤ := Module.length_ne_top
      unfold EulerCharExactSequence.len
      exact_mod_cast Nat.pos_of_ne_zero fun h0 =>
        (ENat.toNat_eq_zero.1 h0).elim (fun h => h1.ne' h) h2
    exact mul_left_cancel₀ hl.ne' (by rw [h']; ring)

/-- **`χ(Sₙ) = (1 + (-1)ᵈ)ⁿ · χ(S₀)` for a tower of `Sᵈ`-bundles over a base with open
induction.** Every level has open induction and finite singular homology. -/
theorem euler_sphere_tower [IsArtinianRing k] (d : ℕ) (S : ℕ → Type)
    [∀ n, TopologicalSpace (S n)] (h₀ : OpenInduction (S 0)) (p : ∀ n, C(S (n + 1), S n))
    (hloc : ∀ n, ∀ x : S n, ∃ U : Set (S n), IsOpen U ∧ x ∈ U ∧
      ∃ e : p n ⁻¹' U ≃ₜ U × sphere (0 : EuclideanSpace ℝ (Fin (d + 1))) 1,
        ∀ z, ((e z).1 : S n) = p n z) (n : ℕ) :
    OpenInduction (S n) ∧ FinLen (fullCpx k (singular (S n))) ∧ ∃ M,
      Bdd (fullCpx k (singular (S n))) M ∧ ∀ M', M ≤ M' →
        χ (fullCpx k (singular (S n))) M' =
          (1 + (-1) ^ d) ^ n * χ (fullCpx k (singular (S 0))) M' := by
  have hI : ∀ n, OpenInduction (S n) := fun n => by
    induction n with
    | zero => exact h₀
    | succ n ih => exact ih.of_bundle (openInduction_sphere d) (p n) (hloc n)
  have hχ : ∃ M, ∀ M', M ≤ M' → χ (fullCpx k (singular (S n))) M' =
      (1 + (-1) ^ d) ^ n * χ (fullCpx k (singular (S 0))) M' := by
    induction n with
    | zero => exact ⟨0, fun M' _ => by rw [pow_zero, one_mul]⟩
    | succ n ih =>
      obtain ⟨M, h⟩ := ih
      obtain ⟨L, h'⟩ := euler_sphere_bundle k (hI n) d (p n) (hloc n)
      refine ⟨max M L, fun M' hM' => ?_⟩
      rw [h' M' ((le_max_right _ _).trans hM'), h M' ((le_max_left _ _).trans hM'), pow_succ]
      ring
  obtain ⟨M, h⟩ := hχ
  obtain ⟨f, L, b⟩ := finite_openInduction k (hI n)
  exact ⟨hI n, f, max M L, b.mono (le_max_right _ _),
    fun M' hM' => h M' ((le_max_left _ _).trans hM')⟩

/-- **The Euler characteristic doubles at each level of a tower of `S²`-bundles** over a
triangulated space. -/
theorem euler_two_sphere_tower [IsArtinianRing k] {m : ℕ} {Ω : Set (Fin m → ℝ)} (S₀ : GTri Ω)
    (S : ℕ → Type) [∀ n, TopologicalSpace (S n)] (e₀ : Ω ≃ₜ S 0) (p : ∀ n, C(S (n + 1), S n))
    (hloc : ∀ n, ∀ x : S n, ∃ U : Set (S n), IsOpen U ∧ x ∈ U ∧
      ∃ e : p n ⁻¹' U ≃ₜ U × sphere (0 : EuclideanSpace ℝ (Fin 3)) 1,
        ∀ z, ((e z).1 : S n) = p n z) (n : ℕ) :
    FinLen (fullCpx k (singular (S n))) ∧ ∃ M, Bdd (fullCpx k (singular (S n))) M ∧
      ∀ M', M ≤ M' → χ (fullCpx k (singular (S n))) M' =
        2 ^ n * χ (fullCpx k (singular Ω)) M' := by
  obtain ⟨-, f, M, b, h⟩ :=
    euler_sphere_tower k 2 S ((openInduction_gtri S₀).of_homeomorph e₀) p hloc n
  refine ⟨f, M, b, fun M' hM' => ?_⟩
  rw [h M' hM', ← eulerChar_eq (chainHomotopyEquiv k e₀.toHomotopyEquiv)]
  norm_num

end MathlibExt.FibreEulerTower

end
