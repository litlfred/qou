import MathlibExt.Electrical.ElectricalLiePresentation
import MathlibExt.Electrical.ElectricalSymplectic
import Mathlib.Algebra.Lie.SkewAdjoint
import Mathlib.LinearAlgebra.Basis.Prod
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.RingTheory.FiniteType

/-!
# The electrical Lie algebra is the symplectic Lie algebra (Lam–Pylyavskyy, Theorem 3.1)

Let `ω` be an alternating form on a module `V` over a commutative ring `k`, and let
`x₀, …, x_{m-1}` satisfy `ω(xᵢ, xᵢ₊₁) = 1` and `ω(xᵢ, xⱼ) = 0` for `|i - j| > 1` (`IsPath`). Then
`eᵢ = (-1)ⁱ ω(xᵢ, ·) xᵢ` satisfy the relations of the electrical Lie algebra. The iterated bracket
of `eᵢ, …, eⱼ` is, up to sign, `ω(xᵢ, ·) xⱼ + ω(xⱼ, ·) xᵢ`. These operators are linearly
independent when `x` has a dual family, and they span all skew-adjoint operators when `x` is a
basis. Since the iterated brackets span the electrical Lie algebra, it follows that:

* the electrical Lie algebra on `m` generators is free of rank `m(m+1)/2`, for every `m`
  (`ElectricalLie.basis`, `ElectricalLie.two_mul_finrank`; Lemma 3.2 is `m = 2n`);
* for `m = 2n` it is isomorphic to the Lie algebra of the skew-adjoint operators of `ω`, for `V`
  free of rank `2n` with a path (`ElectricalLie.equivSkewAdjoint`), in particular to `sp_{2n}`
  (`ElectricalLie.equivSymplectic`, Theorem 3.1).

Both hold over every commutative ring in which `2` is invertible. For `ElectricalLieInt`, which has
one more relation, they hold over every commutative ring.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Theorem 3.1 and Lemma 3.2. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical

open ExpBraid

variable {k V : Type*} [CommRing k] [AddCommGroup V] [Module k V] {ω : LinearMap.BilinForm k V}

/-! ## Symmetric operators -/

variable (ω) in
/-- The operator `ω(u, ·) v + ω(v, ·) u`. -/
def symOp (u v : V) : Module.End k V := (ω u).smulRight v + (ω v).smulRight u

theorem symOp_apply (u v w : V) : symOp ω u v w = ω u w • v + ω v w • u := rfl

theorem symOp_comm (u v : V) : symOp ω u v = symOp ω v u := add_comm _ _

theorem lie_trans_trans (hω : ω.IsAlt) (x u : V) :
    ⁅trans ω x, trans ω u⁆ = ω x u • symOp ω x u := by
  have h : ω u x = -ω x u := (hω.neg_eq x u).symm
  ext w
  simp only [Ring.lie_def, LinearMap.sub_apply, Module.End.mul_apply, trans_apply, map_smul,
    LinearMap.smul_apply, symOp_apply, h]
  module

theorem lie_trans_symOp (hω : ω.IsAlt) (x u v : V) :
    ⁅trans ω x, symOp ω u v⁆ = ω x v • symOp ω u x + ω x u • symOp ω v x := by
  have h : ω u x = -ω x u := (hω.neg_eq x u).symm
  have h' : ω v x = -ω x v := (hω.neg_eq x v).symm
  ext w
  simp only [Ring.lie_def, LinearMap.sub_apply, LinearMap.add_apply, Module.End.mul_apply,
    trans_apply, map_smul, map_add, LinearMap.smul_apply, symOp_apply, h, h']
  module

/-! ## The relations -/

section Path

variable {m : ℕ} {x : Fin m → V}

theorem neg_one_pow_mul_self (i : ℕ) : (-1 : k) ^ i * (-1 : k) ^ i = 1 := by
  rw [← mul_pow]; simp

theorem isElectrical_gen (hω : ω.IsAlt) (hx : IsPath ω x) : IsElectrical (ExpBraid.gen ω x) where
  far i j hij := by
    have hs := serreFamily_gen hω hx
    rw [Ring.lie_def, sub_eq_zero]
    exact hij.elim (fun h => (hs.far i j h).eq) fun h => (hs.far j i h).eq.symm
  near i j hij := by
    have sq : ExpBraid.gen ω x i * ExpBraid.gen ω x i = 0 := by rw [← pow_two, gen_sq hω]
    have h3 := gen_mul_gen_mul_gen hω hx hij
    simp only [Ring.lie_def, mul_sub, sub_mul]
    rw [← mul_assoc, ← mul_assoc, h3, sq, zero_mul, mul_assoc _ _ (ExpBraid.gen ω x i), sq, mul_zero]
    module

/-- The bracket of two consecutive generators. -/
theorem lie_gen_next (hω : ω.IsAlt) (hx : IsPath ω x) {i j : Fin m} (hij : (i : ℕ) + 1 = j) :
    ⁅ExpBraid.gen ω x i, ExpBraid.gen ω x j⁆ = -symOp ω (x i) (x j) := by
  have s : (-1 : k) ^ (i : ℕ) * (-1 : k) ^ (j : ℕ) = -1 := by
    rw [← hij, pow_succ, ← mul_assoc, neg_one_pow_mul_self, one_mul]
  rw [ExpBraid.gen, ExpBraid.gen, smul_lie, lie_smul, smul_smul, s, lie_trans_trans hω,
    hx.next i j hij, one_smul, neg_one_smul]

theorem isMiddle_gen (hω : ω.IsAlt) (hx : IsPath ω x) : IsMiddle (ExpBraid.gen ω x) := by
  intro i j l hij hjl
  have h1 := hx.next i j hij
  have h2 := hx.next j l hjl
  have h3 := hx.far i l (by omega)
  have h4 : ω (x j) (x i) = -1 := by rw [← hω.neg_eq, h1]
  have s : (-1 : k) ^ (j : ℕ) * (-1 : k) ^ (i : ℕ) = -1 := by
    rw [← hij, pow_succ, mul_right_comm, neg_one_pow_mul_self, one_mul]
  rw [lie_gen_next hω hx hij, lie_gen_next hω hx hjl, lie_neg, lie_neg, ExpBraid.gen, ExpBraid.gen]
  simp only [smul_lie, lie_smul, smul_smul, mul_comm _ ((-1 : k) ^ (j : ℕ)), s]
  rw [lie_trans_symOp hω, h1, h3, zero_smul, zero_add,
    one_smul, lie_trans_symOp hω, h2, h4, symOp_comm (x l) (x j)]
  module

/-- The chains of length at least two are the operators `±(ω(xᵢ, ·) xⱼ + ω(xⱼ, ·) xᵢ)`. -/
theorem chain_gen (hω : ω.IsAlt) (hx : IsPath ω x) (d : ℕ) : ∀ i j : Fin m, (i : ℕ) + d + 1 = j →
    ∃ s : k, s * s = 1 ∧
      chain (extend (ExpBraid.gen ω x)) i (d + 1) = s • symOp ω (x i) (x j) := by
  induction d with
  | zero =>
    intro i j hij
    refine ⟨-1, by ring, ?_⟩
    rw [chain_succ, chain_zero, show (i : ℕ) + 1 = j from hij, extend_of_lt _ i.2,
      extend_of_lt _ j.2, neg_one_smul]
    exact lie_gen_next hω hx hij
  | succ d ih =>
    intro i j hij
    have hi : (i : ℕ) + 1 < m := by have := j.2; omega
    obtain ⟨s, hs, h⟩ := ih ⟨i + 1, hi⟩ j (by simp only; omega)
    refine ⟨(-1 : k) ^ (i : ℕ) * s, ?_, ?_⟩
    · rw [mul_mul_mul_comm, neg_one_pow_mul_self, hs, one_mul]
    · rw [chain_succ]
      simp only at h
      rw [h, extend_of_lt _ i.2, ExpBraid.gen, smul_lie, lie_smul, lie_trans_symOp hω,
        hx.far i j (by omega), hx.next i ⟨i + 1, hi⟩ rfl, zero_smul, zero_add, one_smul, smul_smul,
        symOp_comm]

/-- The chains of length one are the operators `±ω(xᵢ, ·) xᵢ`. -/
theorem chain_gen_zero (i : Fin m) : chain (extend (ExpBraid.gen ω x)) i 0
    = (-1 : k) ^ (i : ℕ) • trans ω (x i) := by
  rw [chain_zero, extend_of_lt _ i.2]; rfl

/-! ## Linear independence -/

/-- A dual family for `x`. -/
def IsDualFamily (ω : LinearMap.BilinForm k V) (x y : Fin m → V) : Prop :=
  ∀ i j, ω (y i) (x j) = if i = j then 1 else 0

/-- The chains of the generators are linearly independent when `x` has a dual family. -/
theorem linearIndependent_chainOf_gen (hω : ω.IsAlt) (hx : IsPath ω x) {y : Fin m → V}
    (hy : IsDualFamily ω x y) : LinearIndependent k (chainOf (ExpBraid.gen ω x)) := by
  have hy0 : ∀ i j, ω (y i) (x j) = if i = j then 1 else 0 := hy
  have hy' : ∀ i j, ω (x j) (y i) = -if i = j then (1 : k) else 0 := fun i j => by
    rw [← hω.neg_eq, hy]
  have hlt : ∀ q : ChainIndex m, (q.1 : ℕ) + q.2 < m := fun q => by
    have := q.2.2; omega
  -- the coefficient of the chain `q`
  let F : ChainIndex m → Module.End k V → k := fun q f => ω (y q.1) (f (y ⟨q.1 + q.2, hlt q⟩))
  have hF : ∀ q p, ∃ s : k, s * s = 1 ∧
      F q (chainOf (ExpBraid.gen ω x) p) = if p = q then s else 0 := by
    rintro ⟨i, d⟩ ⟨i', d'⟩
    have hq := hlt ⟨i, d⟩
    have hp := hlt ⟨i', d'⟩
    simp only at hq hp
    have hiff : ((⟨i', d'⟩ : ChainIndex m) = ⟨i, d⟩) ↔ (i' : ℕ) = i ∧ (d' : ℕ) = d := by
      constructor
      · intro h; cases h; exact ⟨rfl, rfl⟩
      · rintro ⟨h1, h2⟩
        obtain rfl := Fin.ext h1
        obtain rfl := Fin.ext h2
        rfl
    rcases Nat.eq_zero_or_pos (d' : ℕ) with h0 | h0
    · refine ⟨-(-1 : k) ^ (i' : ℕ), by rw [neg_mul_neg, neg_one_pow_mul_self], ?_⟩
      simp only [F, chainOf, h0, chain_gen_zero, LinearMap.smul_apply, trans_apply, map_smul, hy0,
        hy', smul_eq_mul, hiff, Fin.ext_iff]
      split_ifs <;> first | omega | ring
    · obtain ⟨c, hc⟩ : ∃ c, (d' : ℕ) = c + 1 := ⟨d' - 1, by omega⟩
      obtain ⟨s, hs, h⟩ := chain_gen hω hx c i' ⟨i' + d', hp⟩ (by simp only; omega)
      refine ⟨-s, by rw [neg_mul_neg, hs], ?_⟩
      simp only [F, chainOf, hc, h, LinearMap.smul_apply, symOp_apply, map_add, map_smul, hy0, hy',
        smul_eq_mul, hiff, Fin.ext_iff]
      split_ifs <;> first | omega | ring
  rw [Fintype.linearIndependent_iff]
  intro c hc q
  obtain ⟨s, hs, hq⟩ := hF q q
  have h1 : F q (∑ p, c p • chainOf (ExpBraid.gen ω x) p) = c q * s := by
    simp only [F, LinearMap.sum_apply, map_sum, LinearMap.smul_apply, map_smul, smul_eq_mul]
    rw [Finset.sum_eq_single q]
    · rw [if_pos rfl] at hq; exact congrArg _ hq
    · intro p _ hp
      obtain ⟨_, _, h⟩ := hF q p
      rw [if_neg hp] at h
      exact (congrArg _ h).trans (mul_zero _)
    · exact fun h => absurd (Finset.mem_univ q) h
  have h2 : c q * s = 0 := by rw [← h1, hc]; simp [F]
  rw [← mul_one (c q), ← hs, ← mul_assoc, h2, zero_mul]

end Path

/-! ## Injectivity -/

section Hom

variable {L L' : Type*} [LieRing L] [LieAlgebra k L] [LieRing L'] [LieAlgebra k L'] {m : ℕ}

theorem map_chain (f : L →ₗ⁅k⁆ L') (e : ℕ → L) (d : ℕ) : ∀ i,
    f (chain e i d) = chain (fun i => f (e i)) i d := by
  induction d with
  | zero => exact fun _ => rfl
  | succ d ih => intro i; rw [chain_succ, chain_succ, LieHom.map_lie, ih]

theorem map_chainOf (f : L →ₗ⁅k⁆ L') (e : Fin m → L) (p : ChainIndex m) :
    f (chainOf e p) = chainOf (fun i => f (e i)) p := by
  rw [chainOf, map_chain, chainOf]
  congr 1
  funext i
  by_cases h : i < m
  · rw [extend_of_lt _ h, extend_of_lt _ h]
  · simp [extend, h]

/-- The chains are linearly independent if they are so in a homomorphic image. -/
theorem linearIndependent_chainOf_of_map (f : L →ₗ⁅k⁆ L') (e : Fin m → L)
    (h : LinearIndependent k (chainOf fun i => f (e i))) : LinearIndependent k (chainOf e) := by
  apply LinearIndependent.of_comp (f : L →ₗ[k] L')
  convert h using 1
  funext p
  exact map_chainOf f e p

/-- A map is injective if the chains span its source and have linearly independent images. -/
theorem injective_of_chainOf (f : L →ₗ⁅k⁆ L') (e : Fin m → L)
    (hs : Submodule.span k (Set.range (chainOf e)) = ⊤)
    (h : LinearIndependent k (chainOf fun i => f (e i))) : Function.Injective f := by
  refine (injective_iff_map_eq_zero (f : L →ₗ[k] L')).mpr fun z hz => ?_
  have hz' : z ∈ Submodule.span k (Set.range (chainOf e)) := hs ▸ Submodule.mem_top
  obtain ⟨c, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun k).mp hz'
  have h1 : ∑ p, c p • chainOf (fun i => f (e i)) p = 0 := by
    rw [← hz, map_sum]
    exact Finset.sum_congr rfl fun p _ => by
      rw [map_smul]; exact congrArg _ (map_chainOf f e p).symm
  have h2 := Fintype.linearIndependent_iff.mp h c h1
  exact Finset.sum_eq_zero fun p _ => by rw [h2 p, zero_smul]

end Hom

/-! ## Surjectivity -/

section Surjective

variable {m : ℕ} {x y : Fin m → V}

/-- A double sum, written with the diagonal and the pairs `i < j`. -/
theorem sum_sum_eq_diag_add {M : Type*} [AddCommMonoid M] (a : Fin m → Fin m → M) :
    ∑ i, ∑ j, a i j = ∑ i, ∑ j, ((if i = j then a i j else 0) + if i < j then a i j + a j i else 0) := by
  have h1 : ∑ i, ∑ j, (if i < j then a j i else 0) = ∑ i, ∑ j, (if j < i then a i j else 0) :=
    Finset.sum_comm
  have h2 : ∀ i j, ((if i = j then a i j else 0) + if i < j then a i j + a j i else 0)
      = ((if i = j then a i j else 0) + if i < j then a i j else 0) + if i < j then a j i else 0 :=
    fun i j => by split_ifs <;> simp [add_assoc]
  simp only [h2]
  simp only [Finset.sum_add_distrib]
  rw [h1]
  simp only [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  rcases lt_trichotomy i j with h | h | h
  · simp [h, h.ne, h.not_gt]
  · simp [h]
  · simp [h, h.ne', h.not_gt]

/-- A skew-adjoint operator lies in every submodule that contains the operators `ω(xᵢ, ·) xᵢ` and
`ω(xᵢ, ·) xⱼ + ω(xⱼ, ·) xᵢ`. -/
theorem mem_of_isSkewAdjoint (hω : ω.IsAlt) (hexp : ∀ v, ∑ i, ω (y i) v • x i = v)
    {f : Module.End k V} (hf : ∀ v w, ω (f v) w = -ω v (f w)) (N : Submodule k (Module.End k V))
    (h1 : ∀ i, trans ω (x i) ∈ N) (h2 : ∀ i j, i < j → symOp ω (x i) (x j) ∈ N) : f ∈ N := by
  have hsym : ∀ i j, ω (y i) (f (y j)) = ω (y j) (f (y i)) := fun i j => by
    rw [← neg_eq_iff_eq_neg.mpr (hf (y i) (y j)), hω.neg_eq]
  have hsum : f = ∑ i, ∑ j, -ω (y i) (f (y j)) • (ω (x i)).smulRight (x j) := by
    ext v
    rw [Finset.sum_comm]
    simp only [LinearMap.sum_apply, LinearMap.smul_apply, LinearMap.smulRight_apply, smul_smul]
    simp only [← Finset.sum_smul]
    conv_lhs => rw [← hexp (f v)]
    refine Finset.sum_congr rfl fun j _ => ?_
    congr 1
    rw [← neg_eq_iff_eq_neg.mpr (hf (y j) v), ← hexp (f (y j)), map_sum, LinearMap.sum_apply,
      ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [hexp, map_smul, LinearMap.smul_apply, smul_eq_mul, neg_mul]
  rw [hsum, sum_sum_eq_diag_add]
  refine Submodule.sum_mem _ fun i _ => Submodule.sum_mem _ fun j _ => add_mem ?_ ?_
  · split_ifs with h
    · subst h; exact Submodule.smul_mem _ _ (h1 i)
    · exact zero_mem _
  · split_ifs with h
    · rw [hsym j i, ← smul_add]; exact Submodule.smul_mem _ _ (h2 i j h)
    · exact zero_mem _

/-- The generators are skew-adjoint. -/
theorem gen_mem_skewAdjoint (hω : ω.IsAlt) (x : Fin m → V) (i : Fin m) :
    ExpBraid.gen ω x i ∈ skewAdjointLieSubalgebra ω := by
  change ExpBraid.gen ω x i ∈ ω.skewAdjointSubmodule
  rw [LinearMap.mem_skewAdjointSubmodule]
  intro v w
  have h : ω v (x i) = -ω (x i) v := (hω.neg_eq _ _).symm
  simp only [ExpBraid.gen, Pi.neg_apply, LinearMap.smul_apply, trans_apply,
    map_smul, map_neg, h, smul_eq_mul]
  ring

/-- The generators as elements of the Lie algebra of skew-adjoint operators. -/
def skewGen (hω : ω.IsAlt) (x : Fin m → V) (i : Fin m) : skewAdjointLieSubalgebra ω :=
  ⟨ExpBraid.gen ω x i, gen_mem_skewAdjoint hω x i⟩

theorem isElectrical_skewGen (hω : ω.IsAlt) (hx : IsPath ω x) : IsElectrical (skewGen hω x) where
  far i j hij := Subtype.ext ((isElectrical_gen hω hx).far i j hij)
  near i j hij := Subtype.ext ((isElectrical_gen hω hx).near i j hij)

theorem isMiddle_skewGen (hω : ω.IsAlt) (hx : IsPath ω x) : IsMiddle (skewGen hω x) :=
  fun i j l hij hjl => Subtype.ext (isMiddle_gen hω hx i j l hij hjl)

variable {L : Type*} [LieRing L] [LieAlgebra k L]

theorem injective_of_skewGen (hω : ω.IsAlt) (hx : IsPath ω x) (hy : IsDualFamily ω x y)
    (f : L →ₗ⁅k⁆ skewAdjointLieSubalgebra ω) (e : Fin m → L) (hf : ∀ i, f (e i) = skewGen hω x i)
    (hs : Submodule.span k (Set.range (chainOf e)) = ⊤) : Function.Injective f := by
  have h1 : Function.Injective ((skewAdjointLieSubalgebra ω).incl.comp f) := by
    refine injective_of_chainOf _ e hs ?_
    have h2 : (fun i => ((skewAdjointLieSubalgebra ω).incl.comp f) (e i)) = ExpBraid.gen ω x := by
      funext i; rw [LieHom.comp_apply, hf]; rfl
    rw [h2]
    exact linearIndependent_chainOf_gen hω hx hy
  exact fun a b hab => h1 (by rw [LieHom.comp_apply, LieHom.comp_apply, hab])

theorem surjective_of_skewGen (hω : ω.IsAlt) (hx : IsPath ω x)
    (hexp : ∀ v, ∑ i, ω (y i) v • x i = v)
    (f : L →ₗ⁅k⁆ skewAdjointLieSubalgebra ω) (e : Fin m → L) (hf : ∀ i, f (e i) = skewGen hω x i) :
    Function.Surjective f := by
  let g := (skewAdjointLieSubalgebra ω).incl.comp f
  have hg : (fun i => g (e i)) = ExpBraid.gen ω x := by
    funext i; simp only [g]; rw [LieHom.comp_apply, hf]; rfl
  have hch : ∀ i d, chain (extend (ExpBraid.gen ω x)) i d ∈ LinearMap.range (g : L →ₗ[k] _) := by
    intro i d
    refine ⟨chain (extend e) i d, ?_⟩
    refine (map_chain g _ d i).trans ?_
    rw [← hg]
    congr 1
    funext i
    by_cases h : i < m
    · rw [extend_of_lt _ h, extend_of_lt _ h]
    · simp [extend, h]
  intro z
  have hz : (z : Module.End k V) ∈ LinearMap.range (g : L →ₗ[k] _) := by
    refine mem_of_isSkewAdjoint hω hexp (fun v w => ?_) _ (fun i => ?_) fun i j hij => ?_
    · have := (LinearMap.mem_skewAdjointSubmodule (B := ω) (f := z)).mp z.2 v w
      rw [this]; simp
    · have h := Submodule.smul_mem _ ((-1 : k) ^ (i : ℕ)) (hch i 0)
      rwa [chain_gen_zero, smul_smul, neg_one_pow_mul_self, one_smul] at h
    · obtain ⟨d, hd⟩ : ∃ d, (i : ℕ) + d + 1 = j := ⟨j - i - 1, by have := Fin.lt_def.mp hij; omega⟩
      obtain ⟨s, hs, h⟩ := chain_gen hω hx d i j hd
      have h' := Submodule.smul_mem _ s (hch i (d + 1))
      rwa [h, smul_smul, hs, one_smul] at h'
  obtain ⟨a, ha⟩ := hz
  exact ⟨a, Subtype.ext ha⟩

end Surjective

end MathlibExt.Electrical
