import BraidKnotOctonion.SiteRMatrix

/-!
# Tensor products of maps, one at each block of sites

Let the sites `Fin N` be cut into blocks `ι_a : Fin r ↪ Fin N`, one for each point `a : Fin n` (`IsSplit`), and in the
same way `ι'_a : Fin r' ↪ Fin N'`. Linear maps `T_a : (R^d)^{⊗r} → (R^d')^{⊗r'}` give

  `pt ι ι' T = ⊗_a T_a : (R^d)^{⊗N} → (R^d')^{⊗N'}`.

* `pt_comp`, `pt_one`: composition and identity;
* `siteEnd_eq_pt`: an operator at the block `a` is the case `T_b = 1` for `b ≠ a`;
* `pt_mul_siteEnd`, `siteEnd_mul_pt`: `⊗T` followed or preceded by an operator at one block;
* `permE_pt`: a permutation of the points moves the factors `T_a`;
* `pt_sum`: `⊗_a Σ_s T_s = Σ_f ⊗_a T_{f a}`, the sum over all colourings `f` of the points;
* `pt_pairHom`: `⊗T` carries the operator of `X ∈ End ⊗ End` at two points to the operator of its image.

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.SiteFamily

open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.SiteEmbedding QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SiteRMatrix

variable {R : Type*} [CommRing R] {d d' d'' n r r' r'' N N' N'' : ℕ}

/-- The blocks `ι_a` partition the sites. -/
def IsSplit (ι : Fin n → (Fin r ↪ Fin N)) : Prop := Function.Bijective fun x : Fin n × Fin r => ι x.1 x.2

/-- The word cut into its blocks. -/
def split (ι : Fin n → (Fin r ↪ Fin N)) (c : Fin N → Fin d) (a : Fin n) : Fin r → Fin d := c ∘ ι a

section Split

variable {ι : Fin n → (Fin r ↪ Fin N)} (h : IsSplit ι)

include h

theorem IsSplit.disj {a b : Fin n} (hab : a ≠ b) : Disj (ι a) (ι b) := fun s t e =>
  hab (congrArg Prod.fst (h.1 (a₁ := (a, s)) (a₂ := (b, t)) e))

theorem split_bijective : Function.Bijective (split (d := d) ι) := by
  constructor
  · intro c c' e
    funext x
    obtain ⟨⟨a, s⟩, rfl⟩ := h.2 x
    exact congrFun (congrFun e a) s
  · intro w
    refine ⟨fun x => w (Equiv.ofBijective _ h |>.symm x).1 (Equiv.ofBijective _ h |>.symm x).2,
      funext fun a => funext fun s => ?_⟩
    change w ((Equiv.ofBijective _ h).symm (Equiv.ofBijective _ h (a, s))).1 _ = _
    rw [show ι a s = Equiv.ofBijective _ h (a, s) from rfl, Equiv.symm_apply_apply]

/-- A sum over the words of a product over the blocks. -/
theorem sum_prod_split (g : Fin n → (Fin r → Fin d) → R) :
    ∑ c : Fin N → Fin d, ∏ a, g a (split ι c a) = ∏ a, ∑ w, g a w := by
  rw [Finset.prod_univ_sum, Fintype.piFinset_univ]
  exact Fintype.sum_bijective _ (split_bijective h) _ _ fun _ => rfl

end Split

theorem hom_apply_sum (T : Tensor R d r →ₗ[R] Tensor R d' r') (f : Tensor R d r) (w : Fin r' → Fin d') :
    T f w = ∑ b, T (Pi.single b 1) w * f b := by
  conv_lhs => rw [show f = ∑ b, f b • (Pi.single b 1 : Tensor R d r) from funext fun c => by
    rw [Finset.sum_apply, Finset.sum_eq_single c (fun b _ hb => by
      rw [Pi.smul_apply, Pi.single_eq_of_ne hb.symm, smul_zero]) fun h => absurd (Finset.mem_univ _) h,
      Pi.smul_apply, Pi.single_eq_same, smul_eq_mul, mul_one]]
  rw [map_sum, Finset.sum_apply]
  exact Finset.sum_congr rfl fun b _ => by rw [map_smul, Pi.smul_apply, smul_eq_mul, mul_comm]

/-- **`⊗_a T_a`.** -/
noncomputable def pt (ι : Fin n → (Fin r ↪ Fin N)) (ι' : Fin n → (Fin r' ↪ Fin N'))
    (T : Fin n → (Tensor R d r →ₗ[R] Tensor R d' r')) : Tensor R d N →ₗ[R] Tensor R d' N' where
  toFun ψ c' := ∑ c, (∏ a, T a (Pi.single (split ι c a) 1) (split ι' c' a)) * ψ c
  map_add' ψ φ := funext fun c' => by simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]
  map_smul' x ψ := funext fun c' => by
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum, mul_left_comm]

theorem pt_apply (ι : Fin n → (Fin r ↪ Fin N)) (ι' : Fin n → (Fin r' ↪ Fin N'))
    (T : Fin n → (Tensor R d r →ₗ[R] Tensor R d' r')) (ψ : Tensor R d N) (c') :
    pt ι ι' T ψ c' = ∑ c, (∏ a, T a (Pi.single (split ι c a) 1) (split ι' c' a)) * ψ c := rfl

section Calculus

variable {ι : Fin n → (Fin r ↪ Fin N)} {ι' : Fin n → (Fin r' ↪ Fin N')} {ι'' : Fin n → (Fin r'' ↪ Fin N'')}

theorem pt_comp (h' : IsSplit ι') (S : Fin n → (Tensor R d' r' →ₗ[R] Tensor R d'' r''))
    (T : Fin n → (Tensor R d r →ₗ[R] Tensor R d' r')) :
    pt ι' ι'' S ∘ₗ pt ι ι' T = pt ι ι'' fun a => S a ∘ₗ T a := by
  refine LinearMap.ext fun ψ => funext fun c'' => ?_
  rw [LinearMap.comp_apply, pt_apply, pt_apply]
  simp only [pt_apply, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun c _ => ?_
  simp only [← mul_assoc, ← Finset.sum_mul, ← Finset.prod_mul_distrib]
  refine congrArg (· * _) ?_
  rw [sum_prod_split h' fun a w => S a (Pi.single w 1) (split ι'' c'' a) * T a (Pi.single (split ι c a) 1) w]
  exact Finset.prod_congr rfl fun a _ => (hom_apply_sum _ _ _).symm

theorem siteEnd_eq_pt (h : IsSplit ι) (a : Fin n) (X : Module.End R (Tensor R d r)) :
    siteEnd (ι a) X = pt ι ι (Function.update (fun _ => LinearMap.id) a X) := by
  refine LinearMap.ext fun ψ => funext fun c' => ?_
  rw [siteEnd_apply, hom_apply_sum, pt_apply]
  refine (Fintype.sum_of_injective (repl (ι a) c') (fun b b' e => ?_) _ _ (fun c hc => ?_) fun b => ?_)
  · rw [← repl_comp (ι a) c' b, e, repl_comp]
  · obtain ⟨b, hb⟩ : ∃ b, split ι c b ≠ split ι c' b ∧ b ≠ a := by
      by_contra hne
      push_neg at hne
      refine hc ⟨c ∘ ι a, (repl_eq_iff (ι a)).2 ⟨fun x hx => ?_, rfl⟩⟩
      obtain ⟨⟨b, s⟩, rfl⟩ := h.2 x
      by_contra hs
      exact hx s (by rw [hne b fun e => hs (congrFun e s).symm])
    rw [Finset.prod_eq_zero (Finset.mem_univ b), zero_mul]
    rw [Function.update_of_ne hb.2, LinearMap.id_apply, Pi.single_eq_of_ne hb.1.symm]
  · rw [show slice (ι a) c' ψ b = ψ (repl (ι a) c' b) from rfl]
    refine congrArg (· * _) ?_
    rw [Finset.prod_eq_single a]
    · rw [Function.update_self, split, repl_comp]; rfl
    · intro b' _ hb'
      rw [Function.update_of_ne hb', LinearMap.id_apply, split, repl_comp_disj (h.disj hb'.symm)]
      exact Pi.single_eq_same (M := fun _ => R) _ _
    · intro e; exact absurd (Finset.mem_univ _) e

theorem pt_one (h : IsSplit ι) : pt (R := R) (d := d) ι ι (fun _ => LinearMap.id) = LinearMap.id := by
  refine LinearMap.ext fun ψ => funext fun c' => ?_
  rw [pt_apply, Finset.sum_eq_single c']
  · rw [Finset.prod_eq_one fun a _ => ?_, one_mul]; rfl
    exact Pi.single_eq_same (M := fun _ => R) _ _
  · intro c _ hc
    obtain ⟨a, ha⟩ : ∃ a, split ι c a ≠ split ι c' a := by
      by_contra hne
      push_neg at hne
      exact hc ((split_bijective h).1 (funext hne))
    rw [Finset.prod_eq_zero (Finset.mem_univ a) (Pi.single_eq_of_ne ha.symm _), zero_mul]
  · intro e; exact absurd (Finset.mem_univ _) e

theorem pt_comp_siteEnd (h : IsSplit ι) (T : Fin n → (Tensor R d r →ₗ[R] Tensor R d' r')) (a : Fin n)
    (X : Module.End R (Tensor R d r)) :
    pt ι ι' T ∘ₗ siteEnd (ι a) X = pt ι ι' (Function.update T a (T a ∘ₗ X)) := by
  rw [siteEnd_eq_pt h, pt_comp h]
  refine congrArg _ (funext fun b => ?_)
  by_cases hb : b = a
  · subst hb; rw [Function.update_self, Function.update_self]
  · rw [Function.update_of_ne hb, Function.update_of_ne hb, LinearMap.comp_id]

theorem siteEnd_comp_pt (h' : IsSplit ι') (T : Fin n → (Tensor R d r →ₗ[R] Tensor R d' r')) (a : Fin n)
    (X : Module.End R (Tensor R d' r')) :
    siteEnd (ι' a) X ∘ₗ pt ι ι' T = pt ι ι' (Function.update T a (X ∘ₗ T a)) := by
  rw [siteEnd_eq_pt h', pt_comp h']
  refine congrArg _ (funext fun b => ?_)
  by_cases hb : b = a
  · subst hb; rw [Function.update_self, Function.update_self]
  · rw [Function.update_of_ne hb, Function.update_of_ne hb, LinearMap.id_comp]

/-- `⊗T` carries `X` at a point to `Y` at the point, when `T_a X = Y T_a`. -/
theorem pt_siteEnd (h : IsSplit ι) (h' : IsSplit ι') (T : Fin n → (Tensor R d r →ₗ[R] Tensor R d' r')) {a : Fin n}
    {X : Module.End R (Tensor R d r)} {Y : Module.End R (Tensor R d' r')} (hXY : T a ∘ₗ X = Y ∘ₗ T a) :
    pt ι ι' T ∘ₗ siteEnd (ι a) X = siteEnd (ι' a) Y ∘ₗ pt ι ι' T := by
  rw [pt_comp_siteEnd h, siteEnd_comp_pt h', hXY]

/-- A permutation of the points. -/
theorem permE_pt (σ : Equiv.Perm (Fin n)) {g : Equiv.Perm (Fin N)} {g' : Equiv.Perm (Fin N')}
    (hg : ∀ a s, g (ι a s) = ι (σ a) s) (hg' : ∀ a s, g' (ι' a s) = ι' (σ a) s)
    (T : Fin n → (Tensor R d r →ₗ[R] Tensor R d' r')) :
    permE R d' g' ∘ₗ pt ι ι' T = pt ι ι' (T ∘ σ.symm) ∘ₗ permE R d g := by
  refine LinearMap.ext fun ψ => funext fun c' => ?_
  change pt ι ι' T ψ (c' ∘ g') = pt ι ι' _ (permE R d g ψ) c'
  rw [pt_apply, pt_apply]
  refine Fintype.sum_equiv (Equiv.arrowCongr g (Equiv.refl _)) _ _ fun c => ?_
  refine congrArg₂ (· * ·) ?_ ?_
  · refine Fintype.prod_equiv σ _ _ fun a => ?_
    have e1 : split ι' (c' ∘ g') a = split ι' c' (σ a) := funext fun s => congrArg c' (hg' a s)
    have e2 : split ι ((Equiv.arrowCongr g (Equiv.refl _)) c) (σ a) = split ι c a := funext fun s => by
      change c (g.symm (ι (σ a) s)) = _
      rw [← hg, Equiv.symm_apply_apply]; rfl
    rw [e1, e2, Function.comp_apply, Equiv.symm_apply_apply]
  · change _ = ψ (fun x => c (g.symm (g x)))
    simp only [Equiv.symm_apply_apply]

/-- **The tensor product of sums is the sum over all colourings.** -/
theorem pt_sum {m : ℕ} (T : Fin m → Fin n → (Tensor R d r →ₗ[R] Tensor R d' r')) :
    pt ι ι' (fun a => ∑ s, T s a) = ∑ f : Fin n → Fin m, pt ι ι' fun a => T (f a) a := by
  refine LinearMap.ext fun ψ => funext fun c' => ?_
  rw [LinearMap.sum_apply, Finset.sum_apply, pt_apply]
  simp only [pt_apply, LinearMap.sum_apply, Finset.sum_apply]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [Finset.prod_univ_sum, Fintype.piFinset_univ, Finset.sum_mul]

/-- If one factor is `0`, the product is `0`. -/
theorem pt_eq_zero (T : Fin n → (Tensor R d r →ₗ[R] Tensor R d' r')) {a : Fin n} (ha : T a = 0) : pt ι ι' T = 0 :=
  LinearMap.ext fun ψ => funext fun c' => by
    rw [pt_apply]
    exact Finset.sum_eq_zero fun c _ => by
      rw [Finset.prod_eq_zero (Finset.mem_univ a) (by rw [ha]; rfl), zero_mul]

/-- An operator that carries each `X_a` to `X'_a` carries `⊗X` to `⊗X'`. -/
theorem semiconj_pt (h : IsSplit ι) {U : Module.End R (Tensor R d N)} {X X' : Fin n → Module.End R (Tensor R d r)}
    (hU : ∀ a, U * siteEnd (ι a) (X a) = siteEnd (ι a) (X' a) * U) : U * pt ι ι X = pt ι ι X' * U := by
  have key : ∀ S : Finset (Fin n), U * pt ι ι (fun a => if a ∈ S then X a else LinearMap.id) =
      pt ι ι (fun a => if a ∈ S then X' a else LinearMap.id) * U := by
    intro S
    induction S using Finset.induction_on with
    | empty =>
      simp only [Finset.notMem_empty, if_false]
      rw [pt_one h]; exact (mul_one U).trans (one_mul U).symm
    | insert a S ha ih =>
      have e : ∀ Y : Fin n → Module.End R (Tensor R d r), pt ι ι (fun b => if b ∈ insert a S then Y b else LinearMap.id) =
          siteEnd (ι a) (Y a) * pt ι ι (fun b => if b ∈ S then Y b else LinearMap.id) := by
        intro Y
        refine Eq.trans (congrArg _ (funext fun b => ?_)) (siteEnd_comp_pt h _ a (Y a)).symm
        by_cases hb : b = a
        · subst hb; rw [if_pos (Finset.mem_insert_self _ _), Function.update_self, if_neg ha, LinearMap.comp_id]
        · rw [Function.update_of_ne hb]
          exact if_congr (by rw [Finset.mem_insert, or_iff_right hb]) rfl rfl
      rw [e, e, ← mul_assoc, hU, mul_assoc, ih, mul_assoc]
  simpa using key Finset.univ

end Calculus

end QOU.SchurWeyl.SiteFamily
