import MathlibExt.Electrical.ElectricalLieSymplectic

/-!
# Theorem 3.1 and Lemma 3.2 of Lam–Pylyavskyy

The electrical Lie algebra on `m` generators is free of rank `m(m+1)/2`
(`ElectricalLie.basis`, `ElectricalLie.two_mul_finrank`), and for `m = 2n` it is isomorphic to the
Lie algebra of the skew-adjoint operators of any alternating form on a free module of rank `2n` for
which there is a path `x₀, …, x_{2n-1}` (`ElectricalLie.equivSkewAdjoint`). The standard symplectic
form on `kⁿ × kⁿ` has such a path, so the electrical Lie algebra on `2n` generators is `sp_{2n}`
(`ElectricalLie.equivSymplectic`).

The base ring is any commutative ring in which `2` is invertible. For `ElectricalLieInt`, which has
one more relation, it is any commutative ring.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Theorem 3.1 and Lemma 3.2. [lam-pylyavskyy2015]
-/

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

namespace MathlibExt.Electrical

open ExpBraid

noncomputable section

variable {k V : Type*} [CommRing k] [AddCommGroup V] [Module k V] {ω : LinearMap.BilinForm k V}

/-! ## Dual families -/

variable (k) in
/-- The family dual to the standard basis for the form `pathForm`. -/
def pathDual (n : ℕ) (a : Fin (2 * n)) : Fin (2 * n) → k := fun i =>
  if (a : ℕ) % 2 = 0 then (if (i : ℕ) % 2 = 1 ∧ a < i then -1 else 0)
  else if (i : ℕ) % 2 = 0 ∧ i < a then 1 else 0

theorem isDualFamily_pathDual (n : ℕ) :
    IsDualFamily (pathForm k (2 * n)) (fun i => Pi.single i 1) (pathDual k n) := by
  intro a j
  have ha := a.2
  have hj := j.2
  rw [pathForm_single]
  simp only [pad, LinearMap.coe_mk, AddHom.coe_mk, pathDual, Fin.lt_def, Fin.ext_iff]
  split_ifs <;> first | omega | simp

/-- The linear map that sends the standard basis to a path carries `pathForm` to the given form. -/
theorem map_form (hω : ω.IsAlt) {m : ℕ} {x : Fin m → V} (hx : IsPath ω x)
    (v w : Fin m → k) :
    ω (Fintype.linearCombination k x v) (Fintype.linearCombination k x w) = pathForm k m v w := by
  have h : ω.compl₁₂ (Fintype.linearCombination k x) (Fintype.linearCombination k x)
      = pathForm k m := by
    refine LinearMap.pi_ext' fun i => LinearMap.ext_ring ?_
    refine LinearMap.pi_ext' fun j => LinearMap.ext_ring ?_
    have hs := isPath_single (k := k) m
    have ha := pathForm_isAlt (k := k) m
    simp only [LinearMap.comp_apply, LinearMap.compl₁₂_apply, LinearMap.single_apply,
      Fintype.linearCombination_apply_single, one_smul]
    have up : ∀ i j : Fin m, i < j →
        ω (x i) (x j) = pathForm k m (Pi.single i 1) (Pi.single j 1) := fun i j hij => by
      rcases Nat.lt_or_ge ((i : ℕ) + 1) j with h | h
      · rw [hx.far i j h, hs.far i j h]
      · have h' : (i : ℕ) + 1 = j := le_antisymm hij h
        rw [hx.next i j h', hs.next i j h']
    rcases lt_trichotomy i j with h | rfl | h
    · exact up i j h
    · rw [hω, ha]
    · rw [← hω.neg_eq, ← ha.neg_eq, up j i h]
  exact LinearMap.congr_fun₂ h v w

/-- A path of even length has a dual family. -/
theorem exists_dual (hω : ω.IsAlt) {n : ℕ} {x : Fin (2 * n) → V} (hx : IsPath ω x) :
    ∃ y, IsDualFamily ω x y := by
  refine ⟨fun a => Fintype.linearCombination k x (pathDual k n a), fun a j => ?_⟩
  have h := map_form hω hx (pathDual k n a) (Pi.single j 1)
  rw [Fintype.linearCombination_apply_single, one_smul] at h
  exact h.trans (isDualFamily_pathDual n a j)

/-- In a free module of rank `m`, a family of `m` vectors with a dual family is a basis: every
vector is the combination of the family with the dual coefficients. -/
theorem IsDualFamily.sum_smul {m : ℕ} {x y : Fin m → V} (hy : IsDualFamily ω x y)
    {ι : Type*} [Fintype ι] (b : Module.Basis ι k V) (hι : Fintype.card ι = m) (v : V) :
    ∑ i, ω (y i) v • x i = v := by
  let E : V ≃ₗ[k] (Fin m → k) :=
    (b.reindex (Fintype.equivFinOfCardEq hι)).equivFun
  let P : V →ₗ[k] (Fin m → k) := LinearMap.pi fun i => ω (y i)
  have hP : ∀ c : Fin m → k, P (∑ i, c i • x i) = c := fun c => by
    funext j
    have hy' : ∀ i, ω (y j) (x i) = if j = i then 1 else 0 := hy j
    simp [P, hy']
  have hsurj : Function.Surjective (P ∘ₗ (E.symm : (Fin m → k) →ₗ[k] V)) := fun c =>
    ⟨E (∑ i, c i • x i), by
      rw [LinearMap.comp_apply, LinearEquiv.coe_coe, E.symm_apply_apply, hP]⟩
  have hinj := OrzechProperty.injective_of_surjective_endomorphism _ hsurj
  have hPinj : Function.Injective P := fun a c h => by
    have : E a = E c := hinj (by simpa using h)
    exact E.injective this
  exact hPinj (hP fun i => ω (y i) v)

/-- For every `m` there is a path of length `m` with a dual family. -/
theorem exists_path (k : Type*) [CommRing k] (m : ℕ) :
    ∃ x y : Fin m → (Fin (2 * m) → k), IsPath (pathForm k (2 * m)) x ∧
      IsDualFamily (pathForm k (2 * m)) x y := by
  have hm : m ≤ 2 * m := by omega
  refine ⟨fun i => Pi.single (Fin.castLE hm i) 1, fun i => pathDual k m (Fin.castLE hm i),
    ⟨fun i j h => (isPath_single (2 * m)).next _ _ h, fun i j h => (isPath_single (2 * m)).far _ _ h⟩,
    fun i j => ?_⟩
  refine (isDualFamily_pathDual m (Fin.castLE hm i) (Fin.castLE hm j)).trans ?_
  simp [Fin.ext_iff]

/-! ## The integral form, over any commutative ring -/

namespace ElectricalLieInt

variable (k) in
theorem span_chainOf (m : ℕ) :
    Submodule.span k (Set.range (chainOf (gen k : Fin m → ElectricalLieInt k m))) = ⊤ :=
  (isElectrical k m).span_chainOf k (isMiddle k m) (lieSpan_gen k m)

variable (k) in
theorem linearIndependent_chainOf (m : ℕ) :
    LinearIndependent k (chainOf (gen k : Fin m → ElectricalLieInt k m)) := by
  obtain ⟨x, y, hx, hy⟩ := exists_path k m
  have hω := pathForm_isAlt (k := k) (2 * m)
  refine linearIndependent_chainOf_of_map (lift (isElectrical_gen hω hx) (isMiddle_gen hω hx)) _ ?_
  simp only [lift_gen]
  exact linearIndependent_chainOf_gen hω hx hy

variable (k) in
/-- The iterated brackets of consecutive generators form a basis. -/
def basis (m : ℕ) : Module.Basis (ChainIndex m) k (ElectricalLieInt k m) :=
  .mk (linearIndependent_chainOf k m) (span_chainOf k m).ge

variable (k) in
theorem two_mul_finrank [Nontrivial k] (m : ℕ) :
    2 * Module.finrank k (ElectricalLieInt k m) = m * (m + 1) := by
  rw [Module.finrank_eq_card_basis (basis k m), card_chainIndex]

/-- The integral form on `2n` generators is the Lie algebra of the skew-adjoint operators of an
alternating form on a free module of rank `2n` with a path, over any commutative ring. -/
def equivSkewAdjoint (hω : ω.IsAlt) {n : ℕ} {x : Fin (2 * n) → V} (hx : IsPath ω x) {ι : Type*}
    [Fintype ι] (b : Module.Basis ι k V) (hι : Fintype.card ι = 2 * n) :
    ElectricalLieInt k (2 * n) ≃ₗ⁅k⁆ skewAdjointLieSubalgebra ω :=
  LieEquiv.ofBijective (lift (isElectrical_skewGen hω hx) (isMiddle_skewGen hω hx)) (by
    obtain ⟨y, hy⟩ := exists_dual hω hx
    exact ⟨injective_of_skewGen hω hx hy _ (gen k) (lift_gen _ _) (span_chainOf k _),
      surjective_of_skewGen hω hx (hy.sum_smul b hι) _ (gen k) (lift_gen _ _)⟩)

theorem equivSkewAdjoint_gen (hω : ω.IsAlt) {n : ℕ} {x : Fin (2 * n) → V} (hx : IsPath ω x)
    {ι : Type*} [Fintype ι] (b : Module.Basis ι k V) (hι : Fintype.card ι = 2 * n)
    (i : Fin (2 * n)) : equivSkewAdjoint hω hx b hι (gen k i) = skewGen hω x i :=
  lift_gen (isElectrical_skewGen hω hx) (isMiddle_skewGen hω hx) i

end ElectricalLieInt

/-! ## The electrical Lie algebra -/

namespace ElectricalLie

variable (k) in
/-- The map to the integral form. -/
def toInt (m : ℕ) : ElectricalLie k m →ₗ⁅k⁆ ElectricalLieInt k m :=
  lift (ElectricalLieInt.isElectrical k m)

variable (k) in
/-- The map to the integral form is surjective over every commutative ring. -/
theorem toInt_surjective (m : ℕ) : Function.Surjective (toInt k m) := by
  intro z
  have h : LieSubalgebra.lieSpan k (ElectricalLieInt k m) (Set.range (ElectricalLieInt.gen k))
      ≤ (toInt k m).range := by
    rw [LieSubalgebra.lieSpan_le]
    rintro _ ⟨i, rfl⟩
    exact ⟨gen k i, lift_gen _ i⟩
  rw [ElectricalLieInt.lieSpan_gen] at h
  exact h (LieSubalgebra.mem_top z)

/-- The map to the integral form is an isomorphism exactly when the relation on three consecutive
generators holds in the electrical Lie algebra. -/
theorem toInt_injective_iff {m : ℕ} :
    Function.Injective (toInt k m) ↔ IsMiddle (gen k : Fin m → ElectricalLie k m) := by
  constructor
  · intro h i j l hij hjl
    apply h
    simp only [LieHom.map_lie, map_sub, toInt, lift_gen]
    exact ElectricalLieInt.isMiddle k m i j l hij hjl
  · intro h
    refine Function.LeftInverse.injective
      (g := ElectricalLieInt.lift (isElectrical k m) h) fun z => ?_
    have h1 : (ElectricalLieInt.lift (isElectrical k m) h).comp (toInt k m) = LieHom.id :=
      hom_ext fun i => by simp [toInt]
    exact LieHom.congr_fun h1 z

/-- The electrical Lie algebra is its integral form when `2` is invertible. -/
def equivInt (h2 : IsUnit (2 : k)) (m : ℕ) : ElectricalLie k m ≃ₗ⁅k⁆ ElectricalLieInt k m :=
  LieEquiv.ofBijective (toInt k m)
    ⟨toInt_injective_iff.mpr ((isElectrical k m).isMiddle h2), toInt_surjective k m⟩

theorem equivInt_gen (h2 : IsUnit (2 : k)) {m : ℕ} (i : Fin m) :
    equivInt h2 m (gen k i) = ElectricalLieInt.gen k i :=
  lift_gen (ElectricalLieInt.isElectrical k m) i

/-- The electrical Lie algebra on `m` generators is free, with basis the iterated brackets of
consecutive generators, when `2` is invertible. -/
def basis (h2 : IsUnit (2 : k)) (m : ℕ) : Module.Basis (ChainIndex m) k (ElectricalLie k m) :=
  (ElectricalLieInt.basis k m).map (equivInt h2 m).toLinearEquiv.symm

theorem basis_apply (h2 : IsUnit (2 : k)) (m : ℕ) (p : ChainIndex m) :
    basis h2 m p = chainOf (gen k) p := by
  have h : equivInt h2 m (chainOf (gen k) p) = ElectricalLieInt.basis k m p := by
    refine (map_chainOf (toInt k m) (gen k) p).trans ?_
    rw [ElectricalLieInt.basis, Module.Basis.mk_apply]
    congr 1
    funext i
    exact lift_gen (ElectricalLieInt.isElectrical k m) i
  rw [basis, Module.Basis.map_apply, ← h]
  exact (equivInt h2 m).toLinearEquiv.symm_apply_apply _

/-- The rank of the electrical Lie algebra on `m` generators is `m(m+1)/2`. -/
theorem two_mul_finrank [Nontrivial k] (h2 : IsUnit (2 : k)) (m : ℕ) :
    2 * Module.finrank k (ElectricalLie k m) = m * (m + 1) := by
  rw [Module.finrank_eq_card_basis (basis h2 m), card_chainIndex]

/-- **Lam–Pylyavskyy, Lemma 3.2.** The dimension of `el_{2n}` is `n(2n+1)`.
Ref: [lam-pylyavskyy2015] Lemma 3.2. Cited result: arxiv-1103.3475v3#lemma:3.2 -/
theorem lemma_3_2 [Nontrivial k] (h2 : IsUnit (2 : k)) (n : ℕ) :
    Module.finrank k (ElectricalLie k (2 * n)) = n * (2 * n + 1) := by
  have h := two_mul_finrank h2 (2 * n)
  rw [mul_assoc] at h
  exact Nat.eq_of_mul_eq_mul_left two_pos h

/-- The electrical Lie algebra on `2n` generators is the Lie algebra of the skew-adjoint operators
of an alternating form on a free module of rank `2n` with a path. -/
def equivSkewAdjoint (h2 : IsUnit (2 : k)) (hω : ω.IsAlt) {n : ℕ} {x : Fin (2 * n) → V}
    (hx : IsPath ω x) {ι : Type*} [Fintype ι] (b : Module.Basis ι k V)
    (hι : Fintype.card ι = 2 * n) :
    ElectricalLie k (2 * n) ≃ₗ⁅k⁆ skewAdjointLieSubalgebra ω :=
  (equivInt h2 _).trans (ElectricalLieInt.equivSkewAdjoint hω hx b hι)

theorem equivSkewAdjoint_gen (h2 : IsUnit (2 : k)) (hω : ω.IsAlt) {n : ℕ} {x : Fin (2 * n) → V}
    (hx : IsPath ω x) {ι : Type*} [Fintype ι] (b : Module.Basis ι k V)
    (hι : Fintype.card ι = 2 * n) (i : Fin (2 * n)) :
    equivSkewAdjoint h2 hω hx b hι (gen k i) = skewGen hω x i := by
  rw [equivSkewAdjoint, LieEquiv.trans_apply, equivInt_gen, ElectricalLieInt.equivSkewAdjoint_gen]

end ElectricalLie

/-! ## The standard symplectic form -/

variable (k) in
/-- The standard symplectic form `ω((a, b), (c, d)) = Σᵢ (aᵢ dᵢ - bᵢ cᵢ)` on `kⁿ × kⁿ`. -/
def symplecticForm (n : ℕ) : LinearMap.BilinForm k ((Fin n → k) × (Fin n → k)) :=
  LinearMap.mk₂ k (fun v w => ∑ i, (v.1 i * w.2 i - v.2 i * w.1 i))
    (fun v v' w => by simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply, ← Finset.sum_add_distrib]
                      exact Finset.sum_congr rfl fun _ _ => by ring)
    (fun a v w => by simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul,
                       Finset.mul_sum]
                     exact Finset.sum_congr rfl fun _ _ => by ring)
    (fun v w w' => by simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply, ← Finset.sum_add_distrib]
                      exact Finset.sum_congr rfl fun _ _ => by ring)
    (fun a v w => by simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul,
                       Finset.mul_sum]
                     exact Finset.sum_congr rfl fun _ _ => by ring)

theorem symplecticForm_apply (n : ℕ) (v w : (Fin n → k) × (Fin n → k)) :
    symplecticForm k n v w = ∑ i, (v.1 i * w.2 i - v.2 i * w.1 i) := rfl

theorem symplecticForm_isAlt (n : ℕ) : (symplecticForm k n).IsAlt := fun v => by
  rw [symplecticForm_apply]
  exact Finset.sum_eq_zero fun _ _ => by ring

variable (k) in
/-- The symplectic Lie algebra `sp_{2n}`: the operators on `kⁿ × kⁿ` that are skew-adjoint for the
standard symplectic form. -/
abbrev Symplectic (n : ℕ) : LieSubalgebra k (Module.End k ((Fin n → k) × (Fin n → k))) :=
  skewAdjointLieSubalgebra (symplecticForm k n)

variable (k) in
/-- The vector `aᵢ₊₁ = εᵢ₋₁ + εᵢ` of the paper, with `ε₋₁ = 0`; here `ε₀, …, ε_{n-1}` is the standard
basis of `kⁿ`. -/
def vecA (n i : ℕ) : Fin n → k := fun l => if (l : ℕ) = i ∨ (l : ℕ) + 1 = i then 1 else 0

variable (k) in
/-- The vector `bᵢ₊₁ = εᵢ` of the paper. -/
def vecB (n i : ℕ) : Fin n → k := fun l => if (l : ℕ) = i then 1 else 0

theorem sum_vecA_mul_vecB {n i j : ℕ} (hj : j < n) :
    ∑ l, vecA k n i l * vecB k n j l = if j = i ∨ j + 1 = i then 1 else 0 := by
  rw [Finset.sum_eq_single ⟨j, hj⟩]
  · simp [vecA, vecB]
  · intro l _ hl
    have : (l : ℕ) ≠ j := fun h => hl (Fin.ext h)
    simp [vecB, this]
  · exact fun h => absurd (Finset.mem_univ _) h

variable (k) in
/-- The path `(a₁, 0), (0, b₁), -(a₂, 0), -(0, b₂), (a₃, 0), …`. -/
def paperVec (n : ℕ) (a : Fin (2 * n)) : (Fin n → k) × (Fin n → k) :=
  if (a : ℕ) % 2 = 0 then ((-1 : k) ^ ((a : ℕ) / 2) • vecA k n (a / 2), 0)
  else (0, (-1 : k) ^ ((a : ℕ) / 2) • vecB k n (a / 2))

theorem symplecticForm_inl_inr {n : ℕ} (s t : k) (u v : Fin n → k) :
    symplecticForm k n (s • u, 0) (0, t • v) = s * t * ∑ l, u l * v l := by
  rw [symplecticForm_apply, Finset.mul_sum]
  exact Finset.sum_congr rfl fun l _ => by
    simp only [Pi.smul_apply, Pi.zero_apply, smul_eq_mul]; ring

theorem symplecticForm_inr_inl {n : ℕ} (s t : k) (u v : Fin n → k) :
    symplecticForm k n (0, t • v) (s • u, 0) = -(s * t * ∑ l, u l * v l) := by
  rw [← (symplecticForm_isAlt n).neg_eq, symplecticForm_inl_inr]

theorem isPath_paperVec (n : ℕ) : IsPath (symplecticForm k n) (paperVec k n) where
  next a b hab := by
    have hb := b.2
    rcases Nat.mod_two_eq_zero_or_one (a : ℕ) with ha | ha
    · rw [paperVec, paperVec, if_pos ha, if_neg (by omega), symplecticForm_inl_inr,
        sum_vecA_mul_vecB (by omega), if_pos (by omega), show (b : ℕ) / 2 = a / 2 by omega,
        neg_one_pow_mul_self, one_mul]
    · rw [paperVec, paperVec, if_neg (by omega), if_pos (by omega), symplecticForm_inr_inl,
        sum_vecA_mul_vecB (by omega), if_pos (by omega), show (b : ℕ) / 2 = a / 2 + 1 by omega,
        pow_succ]
      linear_combination neg_one_pow_mul_self (k := k) ((a : ℕ) / 2)
  far a b hab := by
    have hb := b.2
    rcases Nat.mod_two_eq_zero_or_one (a : ℕ) with ha | ha <;>
      rcases Nat.mod_two_eq_zero_or_one (b : ℕ) with hb' | hb'
    · rw [paperVec, paperVec, if_pos ha, if_pos hb', symplecticForm_apply]; simp
    · rw [paperVec, paperVec, if_pos ha, if_neg (by omega), symplecticForm_inl_inr,
        sum_vecA_mul_vecB (by omega), if_neg (by omega), mul_zero]
    · rw [paperVec, paperVec, if_neg (by omega), if_pos hb', symplecticForm_inr_inl,
        sum_vecA_mul_vecB (by omega), if_neg (by omega), mul_zero, neg_zero]
    · rw [paperVec, paperVec, if_neg (by omega), if_neg (by omega), symplecticForm_apply]; simp

/-- **Lam–Pylyavskyy, Theorem 3.1.** The electrical Lie algebra `el_{2n}` is isomorphic to the
symplectic Lie algebra `sp_{2n}`, over any commutative ring in which `2` is invertible (the paper
has the real numbers). `ElectricalLie.nonempty_equiv_symplectic_iff` states it as a theorem. -/
def ElectricalLie.equivSymplectic (h2 : IsUnit (2 : k)) (n : ℕ) :
    ElectricalLie k (2 * n) ≃ₗ⁅k⁆ Symplectic k n :=
  equivSkewAdjoint h2 (symplecticForm_isAlt n) (isPath_paperVec n)
    ((Pi.basisFun k (Fin n)).prod (Pi.basisFun k (Fin n))) (by simp [two_mul])

/-- The integral form on `2n` generators is `sp_{2n}`, over any commutative ring. -/
def ElectricalLieInt.equivSymplectic (n : ℕ) : ElectricalLieInt k (2 * n) ≃ₗ⁅k⁆ Symplectic k n :=
  equivSkewAdjoint (symplecticForm_isAlt n) (isPath_paperVec n)
    ((Pi.basisFun k (Fin n)).prod (Pi.basisFun k (Fin n))) (by simp [two_mul])

end

end MathlibExt.Electrical
