import MathlibExt.LineStabilizer

/-!
# The homology of the chains on lines in general position

Let `E` be a free module of rank `N` over a commutative ring `R` with many units, and let `C_n` be the
alternating chains on the configurations of `n` lines of `E`. Let `θ : Rⁿ ⊕ E' ≃ E`.

* `LineHomology.leviClass_surjective`: `H_q((Rˣ)ⁿ × GL(E'); k) → H_q(GL(E); C_n)` is surjective.
* `LineHomology.eq_zero_of_lt`: `H_q(GL(E); C_n) = 0` for `q + 2 ≤ n ≤ N`.
* `LineHomology.eq_zero_succ`: `H_q(GL(E); C_{N+1}) = 0` for all `q`.
-/

open AlternatingChains Config Submodule Module groupHomology KTheory LineConfiguration LineStabilizer
open scoped Pointwise

universe u

namespace LineHomology

local notation "GL" => LinearMap.GeneralLinearGroup

variable {R E E' : Type u} [CommRing R] [AddCommGroup E] [Module R E] [AddCommGroup E'] [Module R E'] {n : ℕ}
  (θ : ((Fin n → R) × E') ≃ₗ[R] E)

/-- The lines of a decomposition. -/
def frame (i : Fin n) : Submodule R E := R ∙ θ (vec R E' i)

/-- The block diagonal automorphisms. -/
def levi : (Fin n → Rˣ) × GL R E' →* GL R E := (LinearMap.GeneralLinearGroup.congrLinearEquiv θ).toMonoidHom.comp diag

theorem congr_smul (g : GL R ((Fin n → R) × E')) (x : (Fin n → R) × E') :
    LinearMap.GeneralLinearGroup.congrLinearEquiv θ g • θ x = θ (g • x) := by
  change θ (g • θ.symm (θ x)) = _
  rw [LinearEquiv.symm_apply_apply]

theorem congr_smul_frame (g : GL R ((Fin n → R) × E')) (i : Fin n) :
    LinearMap.GeneralLinearGroup.congrLinearEquiv θ g • frame θ i = (g • coordLine R E' i).map θ.toLinearMap := by
  rw [frame, smul_span_singleton, congr_smul, coordLine, smul_span_singleton, map_span, Set.image_singleton]
  rfl

theorem levi_smul (l : (Fin n → Rˣ) × GL R E') (x : (Fin n → R) × E') :
    levi θ l • θ x = θ (fun i => l.1 i * x.1 i, l.2 • x.2) := congr_smul θ _ x

theorem levi_smul_frame (l : (Fin n → Rˣ) × GL R E') : levi θ l • frame θ = frame θ := funext fun i => by
  have h : diag l = para (SemidirectProduct.inr l : Para R E' n) := (SemidirectProduct.lift_inr _ _ _ _).symm
  refine (congr_smul_frame θ (diag l) i).trans ?_
  rw [h, para_smul_coordLine, coordLine, map_span, Set.image_singleton]
  rfl

variable {N : ℕ}

theorem frame_mem {b : Basis (Fin N) R E} (e : Fin n ↪ Fin N) (h : ∀ i, θ (vec R E' i) = b (e i)) :
    frame θ ∈ (lines R E N).S n := by
  have : frame θ = fun i => R ∙ b (e i) := funext fun i => congrArg (R ∙ ·) (h i)
  rw [this]
  exact span_basis_mem b e

variable (k : Type u) [CommRing k]

noncomputable section

variable (hθ : frame θ ∈ (lines R E N).S n) (q : ℕ)

/-- The class of the lines of a decomposition, on the homology of the block diagonal automorphisms. -/
abbrev leviClass : groupHomology (Rep.trivial k ((Fin n → Rˣ) × GL R E') k) q →ₗ[k]
    groupHomology ((lines R E N).C k n) q :=
  classOf k (levi θ) q hθ (levi_smul_frame θ)

/-- The homology of the block diagonal automorphisms maps onto the homology with coefficients in the chains, if
it maps onto the homology of the block matrices. -/
theorem leviClass_surjective_of [DecidableEq (GL R E)] (hn : IsUnit (n.factorial : k)) (hN : n ≤ N)
    (hs : Function.Surjective (homologyMap k (SemidirectProduct.inr : _ →* Para R E' n) q)) :
    Function.Surjective (leviClass θ k hθ q) := by
  refine classOf_surjective k (levi θ) q hn hθ _ (fun y hy => exists_smul_eq hN hθ hy) fun H hH hH' => ?_
  let j : Para R E' n →* GL R E := (LinearMap.GeneralLinearGroup.congrLinearEquiv θ).toMonoidHom.comp para
  have hj (p) : j p ∈ H := (hH' _).2 (funext fun i => by
    refine (congr_smul_frame θ (para p) i).trans ?_
    rw [para_smul_coordLine, coordLine, map_span, Set.image_singleton]
    rfl)
  have hb : Function.Bijective (j.codRestrict H hj) := by
    constructor
    · intro p p' h
      exact para_injective ((LinearMap.GeneralLinearGroup.congrLinearEquiv θ).injective (congrArg Subtype.val h))
    · rintro ⟨g, hg⟩
      obtain ⟨g, rfl⟩ := (LinearMap.GeneralLinearGroup.congrLinearEquiv θ).surjective g
      obtain ⟨p, hp⟩ := exists_para_eq g fun i => by
        have h := (congr_smul_frame θ g i).symm.trans (congrFun ((hH' _).1 hg) i)
        refine Submodule.map_injective_of_injective θ.injective (h.trans ?_)
        rw [coordLine, map_span, Set.image_singleton]
        rfl
      exact ⟨p, Subtype.ext (congrArg (LinearMap.GeneralLinearGroup.congrLinearEquiv θ) hp)⟩
  have e : (levi θ).codRestrict H hH = (MulEquiv.ofBijective _ hb).toMonoidHom.comp SemidirectProduct.inr :=
    MonoidHom.ext fun l => Subtype.ext (congrArg (LinearMap.GeneralLinearGroup.congrLinearEquiv θ)
      (SemidirectProduct.lift_inr _ _ _ _).symm)
  intro y
  obtain ⟨z, rfl⟩ := (homologyMap_equiv_bijective k (MulEquiv.ofBijective _ hb) q).2 y
  obtain ⟨w, rfl⟩ := hs z
  exact ⟨w, by rw [e, homologyMap_comp]⟩

/-- **The homology of the block diagonal automorphisms maps onto the homology with coefficients in the
chains**, for a ring with many units. -/
theorem leviClass_surjective [SSet.SplitChains k] [ManyUnits R] [DecidableEq R]
    [DecidableEq (E' →ₗ[R] (Fin n → R))] [DecidableEq (GL R E')] [DecidableEq (GL R E)]
    (hn : IsUnit (n.factorial : k)) (hN : n ≤ N) : Function.Surjective (leviClass θ k hθ q) :=
  leviClass_surjective_of θ k hθ q hn hN (inr_bijective k q).2

/-- If `E' = 0`, this holds for every commutative ring. -/
theorem leviClass_surjective_of_subsingleton [Subsingleton E'] [DecidableEq (GL R E)]
    (hn : IsUnit (n.factorial : k)) (hN : n ≤ N) : Function.Surjective (leviClass θ k hθ q) := by
  refine leviClass_surjective_of θ k hθ q hn hN ?_
  have hb : Function.Bijective (SemidirectProduct.inr : _ →* Para R E' n) :=
    ⟨SemidirectProduct.inr_injective, fun p => ⟨p.right, SemidirectProduct.ext (LinearMap.ext fun x => by
      rw [Subsingleton.elim x 0, map_zero, map_zero]) rfl⟩⟩
  exact (homologyMap_equiv_bijective k (MulEquiv.ofBijective _ hb) q).2

/-! ### Permutations of the lines -/

/-- A permutation of the coordinates. -/
def permGL (σ : Equiv.Perm (Fin n)) : GL R E :=
  LinearMap.GeneralLinearGroup.congrLinearEquiv θ (LinearMap.GeneralLinearGroup.ofLinearEquiv
    ((LinearEquiv.funCongrLeft R R σ).prodCongr (LinearEquiv.refl R E')))

theorem permGL_smul (σ : Equiv.Perm (Fin n)) (x : (Fin n → R) × E') : permGL θ σ • θ x = θ (x.1 ∘ σ, x.2) :=
  congr_smul θ _ x

theorem permGL_smul_frame (σ : Equiv.Perm (Fin n)) : permGL θ σ • frame θ = frame θ ∘ σ.symm := funext fun i => by
  rw [Pi.smul_apply, frame, smul_span_singleton, permGL_smul]
  refine congrArg (fun x => R ∙ θ x) (Prod.ext (funext fun j => ?_) rfl)
  change (Pi.single i 1 : Fin n → R) (σ j) = (Pi.single (σ.symm i) 1 : Fin n → R) j
  by_cases h : σ j = i
  · rw [h, ← h, Equiv.symm_apply_apply, Pi.single_eq_same, Pi.single_eq_same]
  · rw [Pi.single_eq_of_ne h, Pi.single_eq_of_ne fun h' => h (by rw [h', Equiv.apply_symm_apply])]

theorem permGL_mul_levi (σ : Equiv.Perm (Fin n)) (l : (Fin n → Rˣ) × GL R E') :
    permGL θ σ * levi θ l = levi θ (l.1 ∘ σ, l.2) * permGL θ σ := Units.ext (LinearMap.ext fun x => by
  obtain ⟨x, rfl⟩ := θ.surjective x
  change permGL θ σ • levi θ l • θ x = levi θ (l.1 ∘ σ, l.2) • permGL θ σ • θ x
  rw [levi_smul, permGL_smul, permGL_smul, levi_smul]
  rfl)

/-- Two block diagonal families that differ by a permutation of the coordinates give the same class up to the
sign. -/
theorem leviClass_perm [DecidableEq (GL R E)] (σ : Equiv.Perm (Fin n)) {K : Type u} [Group K]
    (u u' : K →* (Fin n → Rˣ) × GL R E') (h : ∀ s, u' s = ((u s).1 ∘ σ, (u s).2)) (z) :
    leviClass θ k hθ q (homologyMap k u' q z) = Equiv.Perm.sign σ • leviClass θ k hθ q (homologyMap k u q z) := by
  have e : (MulAut.conj (permGL θ σ)).toMonoidHom.comp ((levi θ).comp u) = (levi θ).comp u' :=
    MonoidHom.ext fun s => by
      change permGL θ σ * levi θ (u s) * (permGL θ σ)⁻¹ = levi θ (u' s)
      rw [permGL_mul_levi, mul_inv_cancel_right, ← h]
  have hx (s) : ((levi θ).comp u) s • frame θ = frame θ := levi_smul_frame θ _
  have hx' (s) : ((levi θ).comp u') s • frame θ = frame θ := levi_smul_frame θ _
  have h₁ (s) : ((levi θ).comp u') s • permGL θ σ • frame θ = permGL θ σ • frame θ := by
    rw [← e]
    change (permGL θ σ * levi θ (u s) * (permGL θ σ)⁻¹) • permGL θ σ • frame θ = _
    rw [mul_smul, inv_smul_smul, mul_smul, levi_smul_frame]
  have h₂ (s) : ((levi θ).comp u') s • (frame θ ∘ σ.symm) = frame θ ∘ σ.symm := permGL_smul_frame θ σ ▸ h₁ s
  rw [leviClass, classOf_comp, classOf_comp]
  have e₁ := classOf_smul k ((levi θ).comp u) q (permGL θ σ) hθ hx (by rw [e]; exact h₁) z
  rw [classOf_congr k q e (permGL_smul_frame θ σ)] at e₁
  rw [← e₁, classOf_perm k _ q σ.symm hθ hx' h₂, Equiv.Perm.sign_symm, smul_smul, Int.units_mul_self, one_smul]

theorem eq_zero_of_neg (h2 : IsUnit (2 : k)) {M : Type*} [AddCommGroup M] [Module k M] {x : M}
    (h : x = (-1 : ℤˣ) • x) : x = 0 := by
  rw [Units.neg_smul, one_smul] at h
  obtain ⟨c, hc⟩ := h2.exists_left_inv
  have h' : (2 : k) • x = 0 := by
    rw [two_smul]
    nth_rw 1 [h]
    exact neg_add_cancel _
  rw [← one_smul k x, ← hc, mul_smul, h', smul_zero]

/-- A class with two equal coordinates is zero. -/
theorem leviClass_eq_zero [DecidableEq (GL R E)] (h2 : IsUnit (2 : k)) {i j : Fin n} (hij : i ≠ j) {K : Type u}
    [Group K] (u : K →* (Fin n → Rˣ) × GL R E') (h : ∀ s, (u s).1 i = (u s).1 j) (z) :
    leviClass θ k hθ q (homologyMap k u q z) = 0 := by
  refine eq_zero_of_neg k h2 ((leviClass_perm θ k hθ q (Equiv.swap i j) u u (fun s => ?_) z).trans ?_)
  · refine Prod.ext (funext fun l => ?_) rfl
    change (u s).1 l = (u s).1 (Equiv.swap i j l)
    rw [Equiv.swap_apply_def]
    split_ifs with h₁ h₂
    · rw [h₁, h]
    · rw [h₂, h]
    · rfl
  · rw [Equiv.Perm.sign_swap hij]

variable {θ} in
/-- **The homology with coefficients in the chains on `n` lines is zero in degrees `q ≤ n - 2`.** -/
theorem eq_zero_of_lt [SSet.SplitChains k] [ManyUnits R] [DecidableEq R]
    [DecidableEq (E' →ₗ[R] (Fin n → R))] [DecidableEq (GL R E')] [DecidableEq (GL R E)]
    (h2 : IsUnit (2 : k)) (hn : IsUnit (n.factorial : k)) (hN : n ≤ N) (hθ : frame θ ∈ (lines R E N).S n)
    {q : ℕ} (hq : q + 2 ≤ n) (x : groupHomology ((lines R E N).C k n) q) : x = 0 := by
  obtain ⟨x, rfl⟩ := leviClass_surjective θ k hθ q hn hN x
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  refine LinearMap.congr_fun (eq_zero_of_two_cuts k (by omega) (leviClass θ k hθ q) fun ε i j hij hi hj z => ?_) x
  refine leviClass_eq_zero θ k hθ q h2 hij _ (fun s => ?_) z
  change (if ε i then s.1 i else 1) = if ε j then s.1 j else 1
  rw [hi, hj]; rfl

variable (R E) in
/-- The scalars. -/
def scalar : Rˣ →* GL R E := Units.map (algebraMap R (Module.End R E)).toMonoidHom

omit [CommRing k] in
theorem scalar_smul (a : Rˣ) (v : E) : scalar R E a • v = a • v := rfl

omit [CommRing k] in
theorem scalar_smul_line (a : Rˣ) (v : E) : scalar R E a • (R ∙ v) = R ∙ v := by
  rw [smul_span_singleton, scalar_smul]
  exact span_singleton_group_smul_eq R _ _

omit [CommRing k] in
/-- An automorphism that fixes `N + 1` lines in general position is a scalar. -/
theorem exists_scalar_eq (hN : 0 < N) (b : Basis (Fin N) R E) (g : GL R E) (hb : ∀ i, g • (R ∙ b i) = R ∙ b i)
    (hs : g • (R ∙ ∑ i, b i) = R ∙ ∑ i, b i) : ∃ a : Rˣ, scalar R E a = g := by
  have key (g : GL R E) (v : E) (h : g • (R ∙ v) = R ∙ v) : ∃ r : R, g • v = r • v := by
    have h' : g • v ∈ g • (R ∙ v) := smul_mem_pointwise_smul _ _ _ (mem_span_singleton_self _)
    rw [h] at h'
    obtain ⟨r, hr⟩ := mem_span_singleton.1 h'
    exact ⟨r, hr.symm⟩
  have key₂ (g : GL R E) (hb : ∀ i, g • (R ∙ b i) = R ∙ b i) (hs : g • (R ∙ ∑ i, b i) = R ∙ ∑ i, b i) :
      ∃ r : R, ∀ v : E, g • v = r • v := by
    obtain ⟨r, hr⟩ := key g _ hs
    choose c hc using fun i => key g _ (hb i)
    have hcr (i) : c i = r := by
      have h : ∑ j, c j • b j = ∑ j, r • b j := by
        rw [← Finset.smul_sum, ← hr, Finset.smul_sum]
        exact Finset.sum_congr rfl fun j _ => (hc j).symm
      have h' := congrArg (fun v => b.repr v i) h
      simpa [Finsupp.single_apply] using h'
    refine ⟨r, fun v => ?_⟩
    have : g.val = r • LinearMap.id := b.ext fun i => by
      rw [LinearMap.smul_apply, LinearMap.id_apply, ← hcr i]; exact hc i
    exact LinearMap.congr_fun this v
  obtain ⟨r, hr⟩ := key₂ g hb hs
  obtain ⟨r', hr'⟩ := key₂ g⁻¹ (fun i => inv_smul_eq_iff.2 (hb i).symm) (inv_smul_eq_iff.2 hs.symm)
  have h (r r' : R) (g : GL R E) (hr : ∀ v : E, g • v = r • v) (hr' : ∀ v : E, g⁻¹ • v = r' • v) : r * r' = 1 := by
    have h := smul_inv_smul g (b ⟨0, hN⟩)
    rw [hr', hr, smul_smul] at h
    have h' := congrArg (fun v => b.repr v ⟨0, hN⟩) h
    simpa using h'
  refine ⟨⟨r, r', h r r' g hr hr', h r' r g⁻¹ hr' (by rwa [inv_inv])⟩, Units.ext (LinearMap.ext fun v => (hr v).symm)⟩

/-- **The homology with coefficients in the chains on `N + 1` lines is zero.** -/
theorem eq_zero_succ [DecidableEq (GL R E)] (h2 : IsUnit (2 : k)) (hn : IsUnit ((N + 1).factorial : k))
    (hN : 0 < N) {y : Fin (N + 1) → Submodule R E} (hy : y ∈ (lines R E N).S (N + 1)) (q : ℕ)
    (x : groupHomology ((lines R E N).C k (N + 1)) q) : x = 0 := by
  obtain ⟨b, hb, hl⟩ := exists_basis_succ hy
  have hf (a : Rˣ) : scalar R E a • y = y := funext fun i => by
    rcases Fin.eq_castSucc_or_eq_last i with ⟨i, rfl⟩ | rfl
    · rw [Pi.smul_apply, hb, scalar_smul_line]
    · rw [Pi.smul_apply, hl, scalar_smul_line]
  have hs := classOf_surjective k (scalar R E) q hn hy hf (fun z hz => exists_smul_eq_succ hy hz) fun H hH hH' => by
    have hbij : Function.Bijective ((scalar R E).codRestrict H hH) := by
      constructor
      · intro a a' h
        have h' := congrArg (fun g : H => b.repr ((g : GL R E) • b ⟨0, hN⟩) ⟨0, hN⟩) h
        change b.repr ((a : R) • b ⟨0, hN⟩) ⟨0, hN⟩ = b.repr ((a' : R) • b ⟨0, hN⟩) ⟨0, hN⟩ at h'
        exact Units.ext (by simpa using h')
      · rintro ⟨g, hg⟩
        have h := (hH' g).1 hg
        obtain ⟨a, ha⟩ := exists_scalar_eq hN b g (fun i => by rw [← hb i]; exact congrFun h _)
          (by rw [← hl]; exact congrFun h _)
        exact ⟨a, Subtype.ext ha⟩
    exact (homologyMap_equiv_bijective k (MulEquiv.ofBijective _ hbij) q).2
  obtain ⟨z, rfl⟩ := hs x
  let σ : Equiv.Perm (Fin (N + 1)) := Equiv.swap ⟨0, by omega⟩ ⟨1, by omega⟩
  obtain ⟨g, hg⟩ := exists_smul_eq_succ hy ((lines R E N).perm_mem σ hy)
  refine classOf_eq_zero k (scalar R E) q h2 hy hf g σ (Equiv.Perm.sign_swap fun h => ?_) hg (fun a => ?_) z
  · exact absurd (congrArg Fin.val h) (by norm_num)
  · refine Units.ext (LinearMap.ext fun v => ?_)
    change g • ((a : R) • v) = (a : R) • g • v
    rw [smul_comm]

end

end LineHomology
