import BraidKnotOctonion.GhostCasimir
import BraidKnotOctonion.GhostArrays
import BraidKnotOctonion.BlockSites

/-!
# The Casimir tensor of `𝔤𝔩_I` on any module, at two factors of a tensor power

Let `X_{uv}`, `u, v ∈ I`, satisfy the relations of the matrix units of `𝔤𝔩_I` (`IsGl`).

* `glT X = Σ_{u,v} X_{uv} ⊗ X_{vu}`; `glT_commute`: it commutes with `X_{wz} ⊗ 1 + 1 ⊗ X_{wz}`;
* `glR X n x y`: this tensor at the factors `x ≠ y` of `V^{⊗n}`, and `0` for `x = y`; `glR_fourT`, `glR_equivariant`: the
  4T relations and the equivariance that the KZ connection needs;
* `isGl_mv`, `isGl_totS`: the operators on one letter, and their sums over a word, satisfy the relations;
* `endOf_blockSum_gl`: the residue of two clusters of strands is the tensor `glT` of the two clusters;
* `pt_glT`: maps of `𝔤𝔩_I`-modules at the points intertwine these tensors.

Base ring: any commutative ring.

-- Ref: [kassel1995] Ch. XIX.
-- Ref: [toledano-laredo2000] §5.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.GlCasimir

open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.SiteEmbedding QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SiteRMatrix
  QOU.SchurWeyl.SymPowerModel QOU.SchurWeyl.SiteFamily QOU.SchurWeyl.WeightCorner QOU.SchurWeyl.CasimirSites KZHolonomy
  KZHolonomy.General KZHolonomy.Cabling QOU.Mass.KohnoAssemblyGL QOU.HeckeTemperleyLieb.CableBraid
open scoped TensorProduct

variable {R : Type*} [CommRing R] {I : Type*} [Fintype I] [DecidableEq I] {d n : ℕ}

/-- The relations of the matrix units: `[X_{uv}, X_{wz}] = δ_{vw} X_{uz} − δ_{zu} X_{wv}`. -/
def IsGl {A : Type*} [Ring A] (X : I → I → A) : Prop := ∀ u v w z,
  X u v * X w z = X w z * X u v + ((if v = w then X u z else 0) - if z = u then X w v else 0)

section Tensor

variable {A : Type*} [Ring A] [Algebra R A]

variable (R) in
/-- **`Σ_{u,v} X_{uv} ⊗ X_{vu}`.** -/
def glT (X : I → I → A) : A ⊗[R] A := ∑ u, ∑ v, X u v ⊗ₜ X v u

theorem glT_commute {X : I → I → A} (H : IsGl X) (w z : I) : Commute (glT R X) (X w z ⊗ₜ 1 + 1 ⊗ₜ X w z) := by
  have h1 : glT R X * (X w z ⊗ₜ 1) = (X w z ⊗ₜ 1) * glT R X + (∑ u, X u z ⊗ₜ X w u - ∑ v, X w v ⊗ₜ X v z) := by
    simp only [glT, Finset.sum_mul, Finset.mul_sum, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul, H _ _ w z,
      TensorProduct.add_tmul, TensorProduct.sub_tmul, Finset.sum_add_distrib, Finset.sum_sub_distrib]
    congr 2
    · refine Finset.sum_congr rfl fun u _ => ?_
      rw [Finset.sum_eq_single w (fun v _ h => by rw [if_neg h, TensorProduct.zero_tmul]) fun h => absurd (Finset.mem_univ _) h,
        if_pos rfl]
    · rw [Finset.sum_eq_single z (fun u _ h => Finset.sum_eq_zero fun v _ => by rw [if_neg (Ne.symm h), TensorProduct.zero_tmul])
        fun h => absurd (Finset.mem_univ _) h]
      exact Finset.sum_congr rfl fun v _ => by rw [if_pos rfl]
  have h2 : glT R X * (1 ⊗ₜ X w z) = (1 ⊗ₜ X w z) * glT R X + (∑ v, X w v ⊗ₜ X v z - ∑ u, X u z ⊗ₜ X w u) := by
    simp only [glT, Finset.sum_mul, Finset.mul_sum, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul, H _ _ w z,
      TensorProduct.tmul_add, TensorProduct.tmul_sub, Finset.sum_add_distrib, Finset.sum_sub_distrib]
    congr 2
    · rw [Finset.sum_eq_single w (fun u _ h => Finset.sum_eq_zero fun v _ => by rw [if_neg h, TensorProduct.tmul_zero])
        fun h => absurd (Finset.mem_univ _) h]
      exact Finset.sum_congr rfl fun v _ => by rw [if_pos rfl]
    · refine Finset.sum_congr rfl fun u _ => ?_
      rw [Finset.sum_eq_single z (fun v _ h => by rw [if_neg (Ne.symm h), TensorProduct.tmul_zero]) fun h => absurd (Finset.mem_univ _) h,
        if_pos rfl]
  change _ * _ = _ * _
  rw [mul_add, add_mul, h1, h2]
  abel

end Tensor

/-! ### Two factors of a tensor power -/

section Sites

variable (X : I → I → Module.End R (Tensor R d 1))

/-- **The Casimir tensor at the factors `x ≠ y`.** -/
noncomputable def glR (n : ℕ) (x y : Fin n) : Module.End R (Tensor R d n) :=
  if x = y then 0 else ∑ u, ∑ v, siteEnd (one x) (X u v) * siteEnd (one y) (X v u)

omit [DecidableEq I] in
theorem glR_eq {x y : Fin n} (hxy : x ≠ y) : glR X n x y = pairHom (one x) (one y) (disj_one hxy) (glT R X) := by
  rw [glR, if_neg hxy, glT, map_sum]
  refine Finset.sum_congr rfl fun u _ => ?_
  rw [map_sum]
  exact Finset.sum_congr rfl fun v _ => (pairHom_tmul _ _ _ _ _).symm

omit [DecidableEq I] in
theorem glR_equivariant : Equivariant (permHom R d n) (glR X n) where
  comm π x y := by
    have hs : ∀ (z : Fin n) (Y : Module.End R (Tensor R d 1)), permE R d π * siteEnd (one z) Y =
        siteEnd (one (π z)) Y * permE R d π := fun z Y => permE_mul_siteEnd π (one z) Y
    rw [permHom_apply, glR, glR]
    by_cases hxy : x = y
    · rw [if_pos hxy, if_pos (congrArg π hxy), mul_zero, zero_mul]
    · rw [if_neg hxy, if_neg fun h => hxy (π.injective h), Finset.mul_sum, Finset.sum_mul]
      refine Finset.sum_congr rfl fun u _ => ?_
      rw [Finset.mul_sum, Finset.sum_mul]
      exact Finset.sum_congr rfl fun v _ => by rw [← mul_assoc, hs, mul_assoc, hs, mul_assoc]

variable {X}

theorem glR_fourT (H : IsGl X) : FourT (glR X n) where
  symm x y := by
    by_cases hxy : x = y
    · rw [hxy]
    rw [glR, glR, if_neg hxy, if_neg (Ne.symm hxy), Finset.sum_comm]
    exact Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun v _ => (siteEnd_commute (disj_one hxy) _ _).eq
  disj x y z w h1 h2 h3 h4 := by
    have hc : ∀ {u v : Fin n}, u ≠ v → ∀ X Y : Module.End R (Tensor R d 1), Commute (siteEnd (one u) X) (siteEnd (one v) Y) :=
      fun huv X Y => siteEnd_commute (disj_one huv) X Y
    rw [glR, glR]
    split_ifs
    · exact Commute.zero_left _
    · exact Commute.zero_left _
    · exact Commute.zero_right _
    · exact Commute.sum_left _ _ _ fun _ _ => Commute.sum_left _ _ _ fun _ _ => Commute.sum_right _ _ _ fun _ _ =>
        Commute.sum_right _ _ _ fun _ _ => ((hc h1 _ _).mul_right (hc h2 _ _)).mul_left ((hc h3 _ _).mul_right (hc h4 _ _))
  tri x y w hxy hyw hxw := by
    have key : ∀ u v, Commute (glR X n x y) (siteEnd (one x) (X u v) + siteEnd (one y) (X u v)) := fun u v => by
      have := (glT_commute (R := R) H u v).map (pairHom (one x) (one y) (disj_one hxy))
      rwa [map_add, pairHom_tmul, pairHom_tmul, map_one, map_one, mul_one, one_mul, ← glR_eq X hxy] at this
    have far : ∀ Y, Commute (glR X n x y) (siteEnd (one w) Y) := fun Y => by
      rw [glR, if_neg hxy]
      exact Commute.sum_left _ _ _ fun _ _ => Commute.sum_left _ _ _ fun _ _ =>
        (siteEnd_commute (disj_one hxw) _ _).mul_left (siteEnd_commute (disj_one hyw) _ _)
    have e1 : glR X n x w + glR X n y w = ∑ u, ∑ v, (siteEnd (one x) (X u v) + siteEnd (one y) (X u v)) * siteEnd (one w) (X v u) := by
      rw [glR, glR, if_neg hxw, if_neg hyw, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun u _ => ?_
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun v _ => (add_mul _ _ _).symm
    rw [e1]
    exact Commute.sum_right _ _ _ fun u _ => Commute.sum_right _ _ _ fun v _ => (key u v).mul_right (far _)

/-- The residues as arrays. -/
noncomputable def glRes (X : I → I → Module.End R (Tensor R d 1)) (m : ℕ) (x y : Fin (m + 1)) : MatW R d (m + 1) :=
  (endOf R d (m + 1)).symm (glR X (m + 1) x y)

theorem glRes_fourT {m : ℕ} (H : IsGl X) : FourT (glRes X m) := by
  have h := glR_fourT (n := m + 1) H
  exact ⟨fun x y => congrArg _ (h.symm x y),
    fun x y z w h1 h2 h3 h4 => (h.disj x y z w h1 h2 h3 h4).map (endOf R d (m + 1)).symm,
    fun x y w h1 h2 h3 => by
      have := (h.tri x y w h1 h2 h3).map (endOf R d (m + 1)).symm
      rwa [map_add] at this⟩

omit [DecidableEq I] in
theorem glRes_equivariant (X : I → I → Module.End R (Tensor R d 1)) (m : ℕ) :
    Equivariant (permRepN : Equiv.Perm (Fin (m + 1)) →* MatW R d (m + 1)) (glRes X m) where
  comm π x y := (endOf R d (m + 1)).injective (by
    rw [map_mul, map_mul, glRes, glRes, AlgEquiv.apply_symm_apply, AlgEquiv.apply_symm_apply]
    exact (glR_equivariant X).comm π x y)

end Sites

/-! ### Letters and words -/

section Words

omit [Fintype I] in
/-- The operators `e_v ↦ e_u` on one letter. -/
theorem isGl_mv (f : I → Fin d) (hf : Function.Injective f) :
    IsGl fun u v => (mv 0 (f v) (f u) : Module.End R (Tensor R d 1)) := fun u v w z => by
  have h : ∀ u v w z, (mv 0 (f v) (f u) * mv 0 (f z) (f w) : Module.End R (Tensor R d 1)) = if v = w then mv 0 (f z) (f u) else 0 :=
    fun u v w z => by
      split_ifs with e
      · rw [e, mv_mv]
      · exact mv_mv_ne _ fun h => e (hf h)
  dsimp only
  rw [h, h]
  abel

omit [Fintype I] in
/-- The sums over a word satisfy the relations. -/
theorem isGl_totS {X : I → I → Module.End R (Tensor R d 1)} (H : IsGl X) (k : ℕ) : IsGl fun u v => totS k (X u v) := fun u v w z => by
  dsimp only
  have h : totS k (X u v) * totS k (X w z) - totS k (X w z) * totS k (X u v) =
      totS k ((if v = w then X u z else 0) - if z = u then X w v else 0) := by
    simp only [totS, Finset.sum_mul_sum]
    rw [Finset.sum_comm (f := fun i j => siteEnd (one i) (X w z) * siteEnd (one j) (X u v)), ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← Finset.sum_sub_distrib, Finset.sum_eq_single i]
    · rw [← map_mul, ← map_mul, ← map_sub, H u v w z, add_sub_cancel_left]
    · intro j _ hj
      rw [(siteEnd_commute (disj_one (Ne.symm hj)) _ _).eq, sub_self]
    · exact fun h => absurd (Finset.mem_univ _) h
  have h2 : totS k ((if v = w then X u z else 0) - if z = u then X w v else 0) =
      (if v = w then totS k (X u z) else 0) - if z = u then totS k (X w v) else 0 := by
    have hz : totS k (0 : Module.End R (Tensor R d 1)) = 0 := Finset.sum_eq_zero fun _ _ => map_zero _
    have hs : ∀ Y Z : Module.End R (Tensor R d 1), totS k (Y - Z) = totS k Y - totS k Z := fun Y Z => by
      simp only [totS, map_sub, Finset.sum_sub_distrib]
    rw [hs]
    split_ifs <;> simp only [hz]
  rw [← h2, ← h]; abel

omit [Fintype I] in
theorem isGl_tot (f : I → Fin d) (hf : Function.Injective f) (k : ℕ) :
    IsGl fun u v => (tot k (f v) (f u) : Module.End R (Tensor R d k)) := by
  have := isGl_totS (isGl_mv (R := R) f hf) k
  simpa only [totS_mv] using this

/-- Two strands: the flip of the real letters. -/
theorem sRes_eq_glR {x y : Fin n} (hxy : x ≠ y) :
    sRes (permHom R (d + 1) n) (realE R d) (0 : R) x y =
      glR (fun u v : Fin d => mv 0 v.castSucc u.castSucc) n x y := by
  refine LinearMap.ext fun ψ => funext fun c => ?_
  rw [glR, if_neg hxy, sRes, gRes, permHom_apply, zero_smul, sub_zero]
  simp only [siteEnd_mv, LinearMap.sum_apply, Finset.sum_apply]
  change (if c (Equiv.swap x y x) = Fin.last d then 0 else if c (Equiv.swap x y y) = Fin.last d then 0 else
    ψ (c ∘ Equiv.swap x y)) = ∑ u : Fin d, ∑ v : Fin d, if c x = u.castSucc then
      if Function.update c x v.castSucc y = v.castSucc then ψ (Function.update (Function.update c x v.castSucc) y u.castSucc) else 0 else 0
  rw [Equiv.swap_apply_left, Equiv.swap_apply_right]
  simp only [Function.update_of_ne hxy.symm]
  have e : c ∘ Equiv.swap x y = Function.update (Function.update c x (c y)) y (c x) := by
    funext z
    rw [Function.comp_apply]
    by_cases h1 : z = y
    · subst h1; rw [Equiv.swap_apply_right, Function.update_self]
    by_cases h2 : z = x
    · subst h2; rw [Equiv.swap_apply_left, Function.update_of_ne h1, Function.update_self]
    · rw [Equiv.swap_apply_of_ne_of_ne h2 h1, Function.update_of_ne h1, Function.update_of_ne h2]
  rw [e]
  have hl : ∀ u : Fin d, Fin.last d ≠ u.castSucc := fun u => (Fin.castSucc_lt_last u).ne'
  rcases Fin.eq_castSucc_or_eq_last (c x) with ⟨u, hu⟩ | hx
  · rcases Fin.eq_castSucc_or_eq_last (c y) with ⟨v, hv⟩ | hy
    · rw [Finset.sum_eq_single u, Finset.sum_eq_single v]
      · rw [hu, hv, if_neg (hl _).symm, if_neg (hl _).symm, if_pos rfl, if_pos rfl]
      · intro v' _ h
        rw [hv, if_neg fun h' => h (Fin.castSucc_injective d h').symm, ite_self]
      · exact fun h => absurd (Finset.mem_univ _) h
      · intro u' _ h
        exact Finset.sum_eq_zero fun v' _ => by rw [hu, if_neg fun h' => h (Fin.castSucc_injective d h').symm]
      · exact fun h => absurd (Finset.mem_univ _) h
    · rw [hy, if_pos rfl]
      exact (Finset.sum_eq_zero fun u' _ => Finset.sum_eq_zero fun v' _ => by rw [if_neg (hl v'), ite_self]).symm
  · rw [hx]
    refine Eq.trans ?_ (Finset.sum_eq_zero fun u' _ => Finset.sum_eq_zero fun v' _ => by rw [if_neg (hl u')]).symm
    simp

variable {m k : ℕ}

/-- **The residue of two clusters is the Casimir tensor of the two clusters.** -/
theorem endOf_blockSum_gl {a b : Fin (m + 1)} (hab : a ≠ b) :
    endOf R (d + 1) (len m k + 1) (blockSum (pairRes d m k (0 : R)) a b) =
      pairHom (blockSites m k a) (blockSites m k b) ((isSplit_blockSites m k).disj hab)
        (glT R fun u v : Fin d => tot (k + 1) v.castSucc u.castSucc) := by
  have hd := (isSplit_blockSites m k).disj hab
  have h1 : pairHom (blockSites m k a) (blockSites m k b) hd (glT R fun u v : Fin d => tot (k + 1) v.castSucc u.castSucc) =
      ∑ i, ∑ j, glR (fun u v : Fin d => (mv 0 v.castSucc u.castSucc : Module.End R (Tensor R (d + 1) 1))) (len m k + 1)
        (blockSites m k a i) (blockSites m k b j) := by
    simp only [glT, map_sum, pairHom_tmul, ← totS_mv, siteEnd_totS, Finset.sum_mul_sum, glR, if_neg (hd _ _)]
    rw [Finset.sum_comm' (t' := Finset.univ) (s' := fun _ => Finset.univ) (by simp)]
    simp only [Finset.sum_comm (s := (Finset.univ : Finset (Fin d))) (t := (Finset.univ : Finset (Fin (k + 1))))]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_comm
  rw [h1, blockSum, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [← sRes_eq_glR (hd i j), ← endOf_ghostRes, ← strands_pairRes]
  refine congrArg _ ?_
  change _ = pairRes d m k (0 : R) (finProdFinEquiv.symm (finProdFinEquiv (a, i))) (finProdFinEquiv.symm (finProdFinEquiv (b, j)))
  rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply]

end Words

omit [DecidableEq I] in
/-- **A family of maps of `𝔤𝔩_I`-modules intertwines the Casimir tensors.** -/
theorem pt_glT {d' r r' N N' : ℕ} {ι : Fin n → (Fin r ↪ Fin N)} {ι' : Fin n → (Fin r' ↪ Fin N')} (hs : IsSplit ι)
    (hs' : IsSplit ι') (T : Fin n → (Tensor R d r →ₗ[R] Tensor R d' r')) {a b : Fin n} (hab : Disj (ι a) (ι b))
    (hab' : Disj (ι' a) (ι' b)) {X : I → I → Module.End R (Tensor R d r)} {Y : I → I → Module.End R (Tensor R d' r')}
    (h : ∀ c u v, T c ∘ₗ X u v = Y u v ∘ₗ T c) :
    pt ι ι' T ∘ₗ pairHom (ι a) (ι b) hab (glT R X) = pairHom (ι' a) (ι' b) hab' (glT R Y) ∘ₗ pt ι ι' T := by
  refine LinearMap.ext fun ψ => ?_
  simp only [glT, map_sum, LinearMap.comp_apply, LinearMap.sum_apply]
  exact Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun v _ =>
    LinearMap.congr_fun (pt_tmul hs hs' T hab hab' (h a u v) (h b v u)) ψ

end QOU.SchurWeyl.GlCasimir
