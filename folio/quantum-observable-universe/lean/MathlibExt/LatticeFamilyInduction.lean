import MathlibExt.LatticeFamily

/-!
# Induction over primes for the groups of lattice stabilisers

* `LocalLattice.act_τ_std`: a transvection with entries in `ϖ O` fixes every standard lattice.
-/

open IsDedekindDomain LatticeFlags LocalLattice

namespace LocalLattice

variable {O : Type*} [CommRing O] {K : Type*} [CommRing K] [Algebra O K] {N : ℕ}
  (ϖ : O) [IsLocalization.Away ϖ K]

theorem ex_sub_ge (a : ℤ) (i j : Fin N) : 0 ≤ ex N a i - ex N a j + 1 := by
  unfold ex; split_ifs <;> omega

theorem zpow_u_mem_integral {d : ℤ} (hd : 0 ≤ d) : ((u K ϖ ^ d : Kˣ) : K) ∈ integral O K := by
  obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hd
  rw [zpow_natCast, Units.val_pow_eq_pow_val, coe_u, ← map_pow]
  exact ⟨_, rfl⟩

theorem act_τ_std_le (a : ℤ) (j : Fin N) (w : Fin N → K) (hw : w j = 0)
    (hwi : ∀ i, ∃ o : O, w i = algebraMap O K (ϖ * o)) :
    act O (CoordTransvection.τ j w hw) (std K N ϖ a) ≤ std K N ϖ a := by
  rintro _ ⟨x, hx, rfl⟩ i
  change ((u K ϖ ^ ex N a i : Kˣ) : K) * (x i + x j * w i) ∈ integral O K
  rw [mul_add]
  refine add_mem (hx i) ?_
  obtain ⟨o, ho⟩ := hwi i
  have he : (u K ϖ ^ (ex N a i - ex N a j + 1) : Kˣ) =
      u K ϖ ^ ex N a i * (u K ϖ ^ ex N a j)⁻¹ * u K ϖ := by
    rw [zpow_add, zpow_sub, zpow_one]
  have key : ((u K ϖ ^ ex N a i : Kˣ) : K) * (x j * w i) =
      (((u K ϖ ^ ex N a j : Kˣ) : K) * x j) *
        (((u K ϖ ^ (ex N a i - ex N a j + 1) : Kˣ) : K) * algebraMap O K o) := by
    rw [he, ho, map_mul, ← coe_u]
    simp only [Units.val_mul]
    have h1 : ((u K ϖ ^ ex N a j : Kˣ) : K) * (((u K ϖ ^ ex N a j)⁻¹ : Kˣ) : K) = 1 :=
      Units.mul_inv _
    linear_combination (-(((u K ϖ ^ ex N a i : Kˣ) : K) * x j * (u K ϖ : K) *
      algebraMap O K o)) * h1
  rw [key]
  exact mul_mem_integral (hx j) (mul_mem_integral (zpow_u_mem_integral ϖ (ex_sub_ge a i j))
    ⟨o, rfl⟩)

theorem ex_zero (i : Fin N) : ex N 0 i = 0 := by
  unfold ex
  rw [Int.zero_ediv, Int.zero_emod, if_neg (by omega), add_zero]

theorem act_τ_std_zero_le (j : Fin N) (w : Fin N → K) (hw : w j = 0)
    (hwi : ∀ i, ∃ o : O, w i = algebraMap O K o) :
    act O (CoordTransvection.τ j w hw) (std K N ϖ 0) ≤ std K N ϖ 0 := by
  rintro _ ⟨x, hx, rfl⟩ i
  change ((u K ϖ ^ ex N 0 i : Kˣ) : K) * (x i + x j * w i) ∈ integral O K
  have hx' := fun i => hx i
  simp only [ex_zero, zpow_zero, Units.val_one, one_mul] at hx' ⊢
  obtain ⟨o, ho⟩ := hwi i
  exact add_mem (hx' i) (mul_mem_integral (hx' j) ⟨o, ho.symm⟩)

/-- A transvection with entries in `O` fixes `std 0 = O^N`. -/
theorem act_τ_std_zero (j : Fin N) (w : Fin N → K) (hw : w j = 0)
    (hwi : ∀ i, ∃ o : O, w i = algebraMap O K o) :
    act O (CoordTransvection.τ j w hw) (std K N ϖ 0) = std K N ϖ 0 := by
  refine le_antisymm (act_τ_std_zero_le ϖ j w hw hwi) ?_
  have hneg : ∀ i, ∃ o : O, (-w) i = algebraMap O K o := fun i => by
    obtain ⟨o, ho⟩ := hwi i
    exact ⟨-o, by rw [Pi.neg_apply, ho, map_neg]⟩
  have h : act O (CoordTransvection.τ j w hw) (act O (CoordTransvection.τ j (-w) (by simp [hw]))
      (std K N ϖ 0)) ≤ act O (CoordTransvection.τ j w hw) (std K N ϖ 0) :=
    Submodule.map_mono (act_τ_std_zero_le ϖ j (-w) (by simp [hw]) hneg)
  rwa [← LatticeFlags.τ_inv j w hw, ← act_mul, mul_inv_cancel, act_one] at h

/-- **A transvection with entries in `ϖ O` fixes every standard lattice.** -/
theorem act_τ_std (a : ℤ) (j : Fin N) (w : Fin N → K) (hw : w j = 0)
    (hwi : ∀ i, ∃ o : O, w i = algebraMap O K (ϖ * o)) :
    act O (CoordTransvection.τ j w hw) (std K N ϖ a) = std K N ϖ a := by
  refine le_antisymm (act_τ_std_le ϖ a j w hw hwi) ?_
  have hneg : ∀ i, ∃ o : O, (-w) i = algebraMap O K (ϖ * o) := fun i => by
    obtain ⟨o, ho⟩ := hwi i
    exact ⟨-o, by rw [Pi.neg_apply, ho, mul_neg, map_neg]⟩
  have h : act O (CoordTransvection.τ j w hw) (act O (CoordTransvection.τ j (-w) (by simp [hw]))
      (std K N ϖ a)) ≤ act O (CoordTransvection.τ j w hw) (std K N ϖ a) :=
    Submodule.map_mono (act_τ_std_le ϖ a j (-w) (by simp [hw]) hneg)
  rwa [← LatticeFlags.τ_inv j w hw, ← act_mul, mul_inv_cancel, act_one] at h

end LocalLattice

namespace LatticeFamily

variable {R : Type} [CommRing R] [IsDomain R] [IsDedekindDomain R] {N : ℕ}

local notation "K" => FractionRing R
local notation "V" => Fin N → FractionRing R

omit [IsDedekindDomain R] in
theorem upd_self (D : Data R N) (p : HeightOneSpectrum R) : upd D p (D p) = D := by
  funext v
  ext L
  constructor
  · rintro (⟨rfl, h⟩ | ⟨-, h⟩) <;> exact h
  · intro h
    by_cases hv : v = p
    · subst hv; exact Or.inl ⟨rfl, h⟩
    · exact Or.inr ⟨hv, h⟩

omit [IsDedekindDomain R] in
theorem upd_apply_self (D : Data R N) (p : HeightOneSpectrum R)
    (X : Set (Submodule (DedekindLocal.O p) V)) : upd D p X p = X := by
  ext L
  constructor
  · rintro (⟨_, h⟩ | ⟨h, -⟩)
    · exact h
    · exact absurd rfl h
  · intro h; exact Or.inl ⟨rfl, h⟩

omit [IsDedekindDomain R] in
theorem upd_apply_ne (D : Data R N) {p v : HeightOneSpectrum R} (h : v ≠ p)
    (X : Set (Submodule (DedekindLocal.O p) V)) : upd D p X v = D v := by
  ext L
  constructor
  · rintro (⟨h', -⟩ | ⟨-, h'⟩)
    · exact absurd h' h
    · exact h'
  · intro h'; exact Or.inr ⟨h, h'⟩

variable (N) in
/-- **Standard data**: at every prime a nonempty set of standard lattices, and `O_v^N` alone at
all but finitely many primes.  The groups `Γ₀ ∅ D` of standard data are commensurable with
`GL_N(R)` when the residue fields are finite. -/
def Std (D : Data R N) : Prop :=
  (∀ v, (D v).Nonempty ∧ D v ⊆ stdAll N v) ∧
    {v | D v ≠ {std K N (DedekindLocal.ϖ v) 0}}.Finite

theorem std_upd {D : Data R N} (hD : Std N D) {p : HeightOneSpectrum R}
    {X : Set (Submodule (DedekindLocal.O p) V)} (hX : X.Nonempty) (hXs : X ⊆ stdAll N p) :
    Std N (upd D p X) := by
  refine ⟨fun v => ?_, (hD.2.insert p).subset fun v hv => ?_⟩
  · by_cases h : v = p
    · subst h; rw [upd_apply_self]; exact ⟨hX, hXs⟩
    · rw [upd_apply_ne D h]; exact hD.1 v
  · by_cases h : v = p
    · exact Or.inl h
    · refine Or.inr ?_
      have hv' : upd D p X v ≠ _ := hv
      rwa [upd_apply_ne D h] at hv'

theorem stdSet_nonempty {p : HeightOneSpectrum R} {l : List ℤ} (hl : l ≠ []) :
    (stdSet N p l).Nonempty := by
  obtain ⟨a, ha⟩ := List.exists_mem_of_ne_nil l hl
  exact ⟨_, a, ha, rfl⟩

theorem stdAll_nonempty (p : HeightOneSpectrum R) : (stdAll N p).Nonempty := ⟨_, 0, rfl⟩

/-- Admissibility passes to the data updated with standard lattices at `p`. -/
theorem admissible_upd {S : Set (HeightOneSpectrum R)} {p : HeightOneSpectrum R} {D : Data R N}
    {T : Set (HeightOneSpectrum R)} {M : ℕ} (hD : Admissible (insert p S) D T M)
    {X : Set (Submodule (DedekindLocal.O p) V)} (hX : X ⊆ stdAll N p) :
    Admissible S (upd D p X) (insert p T) (max M 1) := by
  intro v hv L hL j w hw hint hT'
  rcases hL with ⟨rfl, hL⟩ | ⟨hvp, hL⟩
  · obtain ⟨a, rfl⟩ := hX hL
    refine act_τ_std (DedekindLocal.ϖ v) a j w hw fun i => ?_
    obtain ⟨o, ho⟩ := hT' (Set.mem_insert _ _) i
    refine ⟨DedekindLocal.ϖ v ^ (max M 1 - 1) * o, ?_⟩
    rw [ho, ← mul_assoc, ← pow_succ']
    congr 3
    omega
  · refine hD v (by rintro (h | h) <;> [exact hvp h; exact hv h]) L hL j w hw hint
      fun hvT i => ?_
    obtain ⟨o, ho⟩ := hT' (Set.mem_insert_of_mem _ hvT) i
    refine ⟨DedekindLocal.ϖ v ^ (max M 1 - M) * o, ?_⟩
    rw [ho, ← mul_assoc, ← pow_add]
    congr 3
    omega

variable (N) in
/-- **Good data** away from `S`: admissible for some finite `T` and some `M`. -/
def Good (S : Set (HeightOneSpectrum R)) (D : Data R N) : Prop :=
  ∃ T : Set (HeightOneSpectrum R), T.Finite ∧ ∃ M, Admissible S D T M

theorem good_upd {S : Set (HeightOneSpectrum R)} {p : HeightOneSpectrum R} {D : Data R N}
    (hD : Good N (insert p S) D) {X : Set (Submodule (DedekindLocal.O p) V)}
    (hX : X ⊆ stdAll N p) : Good N S (upd D p X) := by
  obtain ⟨T, hT, M, h⟩ := hD
  exact ⟨insert p T, hT.insert p, max M 1, admissible_upd h hX⟩

/-- `GL_N(K)` has decidable equality when `K` does: compare on the standard basis. -/
instance decEqGL [DecidableEq K] : DecidableEq (V ≃ₗ[K] V) := fun g h =>
  decidable_of_iff (∀ j : Fin N, g (Pi.single j 1) = h (Pi.single j 1)) (by
    constructor
    · intro H
      refine LinearEquiv.toLinearMap_injective ((Pi.basisFun K (Fin N)).ext fun j => ?_)
      simpa using H j
    · rintro rfl _; rfl)

variable (N) in
/-- **The comparison statement at `S`**: inclusions between groups of good standard data away
from `S` induce bijections on `H_t(-; k)` for `t ≤ n`. -/
def Claim (k : Type) [CommRing k] (n : ℕ) (S : Set (HeightOneSpectrum R)) : Prop :=
  ∀ (D D' : Data R N), Std N D → Std N D' → Good N S D → Good N S D' →
    ∀ (h : Γ₀ R S D' ≤ Γ₀ R S D), ∀ t ≤ n,
    Function.Bijective (KTheory.homologyMap k (Subgroup.inclusion h) t)

section Induction

variable {k : Type} [CommRing k] [DecidableEq (FractionRing R)]
  (hflat : ∀ (M : Type) [AddCommGroup M] [Module k M], Module.Flat k M)
  {n : ℕ} {S : Set (HeightOneSpectrum R)} {p : HeightOneSpectrum R}

include hflat in
/-- The orbit argument at `p` for good data, from the comparison statement at `S`. -/
theorem step_of_claim (hp : p ∉ S) (hN : 0 < N) (hC : Claim N k n S) (D : Data R N)
    (hDs : Std N D) (hD : Good N (insert p S) D) {q : ℕ} (hq : q ≤ n) :
    Function.Bijective (KTheory.homologyMap k
      (Subgroup.inclusion (upd_le hp D (stdAll N p))) q) := by
  obtain ⟨T, hT, M, hA⟩ := hD
  have hG := exists_τ_mem S D hT hA
  have hH : ∀ l : List ℤ, l ≠ [] → ∀ t ≤ n, Function.Bijective (KTheory.homologyMap k
      (Subgroup.inclusion (upd_mono hp D (stdSet_subset (p := p) (N := N) l))) t) := by
    intro l hl t ht
    exact hC (upd D p (stdSet N p l)) (upd D p (stdAll N p))
      (std_upd hDs (stdSet_nonempty hl) (stdSet_subset l))
      (std_upd hDs (stdAll_nonempty p) subset_rfl) (good_upd ⟨T, hT, M, hA⟩ (stdSet_subset l))
      (good_upd ⟨T, hT, M, hA⟩ subset_rfl) _ t ht
  exact step_bijective hp D hN k hflat hG hH hq

omit [DecidableEq (FractionRing R)] in
theorem bijective_of_comp {G₁ G₂ G₃ G₄ : Type} [Group G₁] [Group G₂] [Group G₃] [Group G₄]
    (a : G₁ →* G₂) (b : G₂ →* G₄) (c : G₁ →* G₃) (d : G₃ →* G₄) (hsq : b.comp a = d.comp c)
    (t : ℕ) (ha : Function.Bijective (KTheory.homologyMap k a t))
    (hc : Function.Bijective (KTheory.homologyMap k c t))
    (hd : Function.Bijective (KTheory.homologyMap k d t)) :
    Function.Bijective (KTheory.homologyMap k b t) := by
  have h : KTheory.homologyMap k b t ∘ KTheory.homologyMap k a t =
      KTheory.homologyMap k d t ∘ KTheory.homologyMap k c t := by
    funext x
    simp only [Function.comp_apply]
    rw [← KTheory.homologyMap_comp, ← KTheory.homologyMap_comp, hsq]
  have := hd.comp hc
  rw [← h] at this
  exact (Function.Bijective.of_comp_iff _ ha).1 this

include hflat in
/-- **The induction step**: the comparison statement passes from `S` to `insert p S`. -/
theorem claim_insert (hp : p ∉ S) (hN : 0 < N) (hC : Claim N k n S) :
    Claim N k n (insert p S) := by
  intro D D' hDs hD's hD hD' h t ht
  have hBB' : Γ₀ R S (upd D' p (stdAll N p)) ≤ Γ₀ R S (upd D p (stdAll N p)) := by
    rw [Γ₀_upd hp, Γ₀_upd hp]; exact inf_le_inf_right _ h
  exact bijective_of_comp (Subgroup.inclusion (upd_le hp D' (stdAll N p))) (Subgroup.inclusion h)
    (Subgroup.inclusion hBB') (Subgroup.inclusion (upd_le hp D (stdAll N p))) rfl t
    (step_of_claim hflat hp hN hC D' hD's hD' ht)
    (hC _ _ (std_upd hDs (stdAll_nonempty p) subset_rfl) (std_upd hD's (stdAll_nonempty p)
      subset_rfl) (good_upd hD subset_rfl) (good_upd hD' subset_rfl) hBB' t ht)
    (step_of_claim hflat hp hN hC D hDs hD ht)

include hflat in
/-- **Adding a prime does not change the homology**: if the lattices of `D` at `p` are standard,
`H_t(Γ₀ S D; k) → H_t(Γ₀ (insert p S) D; k)` is bijective for `t ≤ n`. -/
theorem bijective_insert (hp : p ∉ S) (hN : 0 < N) (hC : Claim N k n S) (D : Data R N)
    (hDs : Std N D) (hD : Good N (insert p S) D) (hDp : D p ⊆ stdAll N p) {t : ℕ} (ht : t ≤ n) :
    Function.Bijective (KTheory.homologyMap k (Subgroup.inclusion
      (show Γ₀ R S D ≤ Γ₀ R (insert p S) D from fun _ hg =>
        ⟨hg.1, fun v hv => hg.2 v fun h => hv (Set.mem_insert_of_mem _ h)⟩)) t) := by
  have hle : Γ₀ R S (upd D p (stdAll N p)) ≤ Γ₀ R S D := by
    have := upd_mono hp D (X := stdAll N p) hDp
    rwa [upd_self] at this
  have hgood : Good N S D := by
    have := good_upd hD hDp
    rwa [upd_self] at this
  exact bijective_of_comp (Subgroup.inclusion hle) _ (MonoidHom.id _)
    (Subgroup.inclusion (upd_le hp D (stdAll N p))) rfl t
    (hC _ _ hDs (std_upd hDs (stdAll_nonempty p) subset_rfl) hgood (good_upd hD subset_rfl) hle t
      ht)
    (by simpa using (_root_.homologyMap_equiv_bijective k
      (MulEquiv.refl (Γ₀ R S (upd D p (stdAll N p)))) t))
    (step_of_claim hflat hp hN hC D hDs hD ht)

end Induction

/-! ## All finite sets of primes -/

section Finite

variable (N) in
/-- The default data: `O_v^N` at every prime. -/
def def0 : Data R N := fun v => {std K N (DedekindLocal.ϖ v) 0}

theorem good_def0 (S : Set (HeightOneSpectrum R)) : Good N S (def0 N) := by
  refine ⟨∅, Set.finite_empty, 0, fun v _ L hL j w hw hint _ => ?_⟩
  rw [hL]
  exact act_τ_std_zero (DedekindLocal.ϖ v) j w hw hint

theorem def0_subset (p : HeightOneSpectrum R) : def0 N p ⊆ stdAll N p := by
  rintro L rfl; exact ⟨0, rfl⟩

theorem std_def0 : Std N (def0 (R := R) N) :=
  ⟨fun v => ⟨Set.singleton_nonempty _, def0_subset v⟩, by
    convert Set.finite_empty
    ext v
    exact iff_of_false (fun h => h rfl) (Set.notMem_empty v)⟩

variable {k : Type} [CommRing k] [DecidableEq (FractionRing R)]
  (hflat : ∀ (M : Type) [AddCommGroup M] [Module k M], Module.Flat k M) {n : ℕ}

include hflat in
/-- **The comparison statement for every finite set of primes**, from the one at `S = ∅`. -/
theorem claim_of_finite (hN : 0 < N) (h0 : Claim (R := R) N k n ∅) {S : Set (HeightOneSpectrum R)}
    (hS : S.Finite) : Claim N k n S := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact h0
  | insert hp _ ih => exact claim_insert hflat hp hN ih

omit [IsDedekindDomain R] [DecidableEq (FractionRing R)] in
theorem Γ₀_mono {S S' : Set (HeightOneSpectrum R)} (h : S ⊆ S') (D : Data R N) :
    Γ₀ R S D ≤ Γ₀ R S' D := fun _ hg => ⟨hg.1, fun v hv => hg.2 v fun h' => hv (h h')⟩

include hflat in
/-- **Inverting finitely many primes does not change the homology**: for `S` finite,
`H_t(Γ₀ ∅ def0; k) → H_t(Γ₀ S def0; k)` is bijective for `t ≤ n`. -/
theorem bijective_finite (hN : 0 < N) (h0 : Claim (R := R) N k n ∅) {S : Set (HeightOneSpectrum R)}
    (hS : S.Finite) {t : ℕ} (ht : t ≤ n) :
    Function.Bijective (KTheory.homologyMap k
      (Subgroup.inclusion (Γ₀_mono (Set.empty_subset S) (def0 N))) t) := by
  induction S, hS using Set.Finite.induction_on with
  | empty => simpa using (_root_.homologyMap_equiv_bijective k
      (MulEquiv.refl (Γ₀ R ∅ (def0 N))) t)
  | @insert p s hp hs ih =>
    have h1 := bijective_insert hflat hp hN (claim_of_finite hflat hN h0 hs) (def0 N)
      std_def0 (good_def0 _) (def0_subset p) ht
    have h2 := h1.comp ih
    have e : KTheory.homologyMap k (Subgroup.inclusion (Γ₀_mono (Set.subset_insert p s) (def0 N)))
        t ∘ KTheory.homologyMap k (Subgroup.inclusion (Γ₀_mono (Set.empty_subset s) (def0 N))) t =
        KTheory.homologyMap k (Subgroup.inclusion (Γ₀_mono (Set.empty_subset (insert p s))
          (def0 N))) t := by
      funext x; simp only [Function.comp_apply]; rw [← KTheory.homologyMap_comp]; rfl
    rw [← e]
    exact h2

end Finite

end LatticeFamily
