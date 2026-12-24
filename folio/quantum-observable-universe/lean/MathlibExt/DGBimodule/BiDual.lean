import MathlibExt.DGBimodule.EvQuasiIso
import MathlibExt.DGBimodule.Balanced

/-!
# Left linear maps into the graded dual of the algebra

* `formMap`: a linear form `β` on a left module `V` gives the left linear map `V → L^*`, `v ↦ (l ↦ β (l v))`.
* `gradedDual_injectiveLeft`: over a field `L^*` is injective as a graded left module.
* `exists_bidual`: the map `F → Hom_L (F^*, L^*)`, `x ↦ (n ↦ (l ↦ n (x l)))`, is a quasi-isomorphism if the cohomology of
  `F` is finite.
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u

section Ring

variable {k L : Type u} [CommRing k] [Ring L] [Algebra k L] {𝓛 : ℤ → Submodule k L} {h : IsGradedAlg 𝓛}

/-- The form underlying an element of `L^*`. -/
def gv : (gradedDual h).X →ₗ[k] L →ₗ[k] k :=
  (show (⨆ i, inZero (dualGr 𝓛) i : Submodule k (RigidDual.Omega k L)) →ₗ[k] RigidDual.Omega k L from Submodule.subtype _)

theorem gv_injective : Function.Injective (gv (h := h)) := Subtype.val_injective
theorem gv_left (a : L) (f : (gradedDual h).X) (l : L) : gv (a • f) l = gv f (l * a) := rfl
theorem gv_right (a : Lᵐᵒᵖ) (f : (gradedDual h).X) (l : L) : gv (a • f) l = gv f (unop a * l) := rfl

theorem gradedDual_ne {p g : ℤ} (hp : p ≠ 0) {f : (gradedDual h).X} (hf : f ∈ (gradedDual h).gr (p, g)) : f = 0 := by
  obtain ⟨h0, -⟩ | h0 := mem_inZero (gr := dualGr 𝓛) (x := f.1) hf
  · exact (hp h0).elim
  · exact Subtype.ext h0

theorem gv_eq_zero {p g : ℤ} {f : (gradedDual h).X} (hf : f ∈ (gradedDual h).gr (p, g)) {j : ℤ} (hj : j ≠ -g) {l : L}
    (hl : l ∈ 𝓛 j) : gv f l = 0 := by
  obtain ⟨-, h0⟩ | h0 := mem_inZero (gr := dualGr 𝓛) (x := f.1) hf
  · exact h0 j hj l hl
  · rw [show f = 0 from Subtype.ext h0, map_zero]; rfl

theorem gradedDual_bounded : (gradedDual h).Bounded := ⟨0, fun p g hp => by
  rw [eq_bot_iff]
  intro f hf
  exact (Submodule.mem_bot k).2 (gradedDual_ne (abs_pos.1 hp) hf)⟩

variable {V : Type u} [AddCommGroup V] [Module k V] [Module L V] [IsScalarTower k L V]

/-- The map `v ↦ (l ↦ β (l v))`. -/
def formMap (β : V →ₗ[k] k) : V →ₗ[k] RigidDual.Omega k L :=
  (show V →ₗ[k] L →ₗ[k] k from (LinearMap.llcomp k L V k β) ∘ₗ (Algebra.lsmul k k V (A := L)).toLinearMap.flip)

theorem formMap_apply (β : V →ₗ[k] k) (v : V) (l : L) : (show L →ₗ[k] k from formMap β v) l = β (l • v) := rfl

end Ring

variable {k L : Type u} [Field k] [Ring L] [Algebra k L] {𝓛 : ℤ → Submodule k L} {h : IsGradedAlg 𝓛}

/-- **`L^*` is injective** as a graded left module. -/
theorem gradedDual_injectiveLeft : (gradedDual h).InjectiveLeft := by
  intro p M N i hi hig φ hφ
  by_cases hp : p = 0
  swap
  · refine ⟨0, fun g n _ => zero_mem _, fun m => ?_⟩
    refine (LinearMap.congr_fun (hom_ext M.internal (f := φ.restrictScalars k) (g := 0) fun g m hm => ?_) m).symm
    exact gradedDual_ne hp (hφ g m hm)
  subst hp
  let β : M.X →ₗ[k] k := LinearMap.applyₗ 1 ∘ₗ gv ∘ₗ φ.restrictScalars k
  obtain ⟨r, hr⟩ := (i.restrictScalars k).exists_leftInverse_of_injective (LinearMap.ker_eq_bot.2 hi)
  let β' : N.X →ₗ[k] k := β ∘ₗ r ∘ₗ proj N.internal 0
  have hβ : ∀ g ≠ 0, ∀ m ∈ M.gr g, β m = 0 := fun g hg m hm =>
    gv_eq_zero (hφ g m hm) (j := 0) (fun e => hg (by omega)) h.one_mem
  have hβ' : ∀ g ≠ 0, ∀ n ∈ N.gr g, β' n = 0 := fun g hg n hn => by
    change β (r (proj N.internal 0 n)) = 0
    rw [proj_ne _ hg hn, map_zero, map_zero]
  have hβi : ∀ m, β' (i m) = β m := fun m => LinearMap.congr_fun (hom_ext M.internal (f := β' ∘ₗ i.restrictScalars k) (g := β)
    fun g m hm => by
      by_cases hg : g = 0
      · subst hg
        change β (r (proj N.internal 0 (i m))) = β m
        rw [proj_same _ (hig 0 m hm)]
        exact congrArg β (LinearMap.congr_fun hr m)
      · rw [hβ g hg m hm]; exact hβ' g hg _ (hig g m hm)) m
  have h1 : ∀ g, ∀ n ∈ N.gr g, formMap (L := L) β' n ∈ inZero (dualGr 𝓛) (0, g) := fun g n hn => by
    rw [inZero_zero]
    exact fun j hj l hl => hβ' (j + g) (fun e => hj (by omega)) _ (N.smul_mem hl hn)
  have h2 : ∀ n, formMap (L := L) β' n ∈ ⨆ i, inZero (dualGr 𝓛) i := fun n => by
    refine induction N.internal (p := fun n => formMap (L := L) β' n ∈ ⨆ i, inZero (dualGr 𝓛) i) ?_ ?_
      (fun g n hn => Submodule.mem_iSup_of_mem _ (h1 g n hn)) n
    · simp only [map_zero]; exact zero_mem _
    · intro x y hx hy; simp only [map_add]; exact add_mem hx hy
  refine ⟨{ toFun := fun n => (⟨formMap (L := L) β' n, h2 n⟩ : (gradedDual h).X)
            map_add' := fun x y => Subtype.ext (map_add _ _ _)
            map_smul' := fun a x => gv_injective (LinearMap.ext fun l => ?_) }, fun g n hn => h1 g n hn, fun m =>
    gv_injective (LinearMap.ext fun l => ?_)⟩
  · change β' (l • a • x) = β' ((l * a) • x)
    rw [mul_smul]
  · change β' (l • i m) = gv (φ m) l
    rw [← map_smul i, hβi]
    change gv (φ (l • m)) 1 = _
    rw [map_smul, gv_left, one_mul]

/-- A homogeneous form gives a homogeneous left linear map to `L^*`. -/
theorem exists_formMap {N : Bi 𝓛} {m g : ℤ} (β : N.X →ₗ[k] k) (hβ : ∀ j, j ≠ (-m, -g) → ∀ n ∈ N.gr j, β n = 0) :
    ∃ f : N.X →ₗ[k] (gradedDual h).X, IsMap N (gradedDual h) f m g ∧ ∀ n l, gv (f n) l = β (l • n) := by
  have h1 : ∀ p q, ∀ n ∈ N.gr (p, q), formMap (L := L) β n ∈ inZero (dualGr 𝓛) (p + m, q + g) := fun p q n hn => by
    by_cases hp : p + m = 0
    · rw [hp, inZero_zero]
      refine fun j hj l hl => hβ (p, j + q) (fun e => hj ?_) _ (N.left_mem hl hn)
      have : j + q = -g := congrArg Prod.snd e
      omega
    · have : formMap (L := L) β n = 0 := by
        refine LinearMap.ext fun l => ?_
        change β (l • n) = 0
        exact induction h.internal (p := fun l => β (l • n) = 0) (by simp only [zero_smul, map_zero])
          (fun a b ha hb => by simp only [add_smul, map_add, ha, hb, add_zero])
          (fun j l hl => hβ (p, j + q) (fun e => hp (by
            have : p = -m := congrArg Prod.fst e
            omega)) _ (N.left_mem hl hn)) l
      rw [this]; exact zero_mem _
  have h2 : ∀ n, formMap (L := L) β n ∈ ⨆ i, inZero (dualGr 𝓛) i := fun n => by
    refine induction N.internal (p := fun n => formMap (L := L) β n ∈ ⨆ i, inZero (dualGr 𝓛) i) ?_ ?_
      (fun i n hn => Submodule.mem_iSup_of_mem _ (h1 i.1 i.2 n hn)) n
    · simp only [map_zero]; exact zero_mem _
    · intro x y hx hy; simp only [map_add]; exact add_mem hx hy
  refine ⟨(formMap (L := L) β).codRestrict _ h2, ⟨fun a n => gv_injective (LinearMap.ext fun l => ?_), h1⟩, fun n l => rfl⟩
  change β (l • a • n) = β ((l * a) • n)
  rw [mul_smul]

/-- A homogeneous left linear map to `L^*` is given by a form. -/
theorem form_of_map {N : Bi 𝓛} {m g : ℤ} {f : N.X →ₗ[k] (gradedDual h).X} (hf : IsMap N (gradedDual h) f m g) :
    (∀ j, j ≠ (-m, -g) → ∀ n ∈ N.gr j, gv (f n) 1 = 0) ∧ ∀ n l, gv (f n) l = gv (f (l • n)) 1 := by
  refine ⟨fun j hj n hn => ?_, fun n l => by rw [hf.left, gv_left, one_mul]⟩
  have h1 := hf.deg j.1 j.2 n hn
  by_cases hp : j.1 + m = 0
  · exact gv_eq_zero h1 (j := 0) (fun e => hj (Prod.ext (by change j.1 = -m; omega) (by change j.2 = -g; omega))) h.one_mem
  · rw [gradedDual_ne hp h1, map_zero]; rfl

variable (F : Bi 𝓛)

/-- **The map to the double dual** `F → Hom_L (F^*, L^*)`. -/
theorem exists_bidual_hom : ∃ κ : BiCpx.Hom F (homLeft (dualCpx F h.internal) (gradedDual h) h.internal),
    ∀ x n l, gv (hlVal (κ.f x) n) l = dv n (op l • x) := by
  have key : ∀ i, ∀ x ∈ F.gr i, ∃ y ∈ (homLeft (dualCpx F h.internal) (gradedDual h) h.internal).gr i,
      ∀ n l, gv (hlVal y n) l = dv n (op l • x) := fun i x hx => by
    obtain ⟨f, h1, h2⟩ := exists_formMap (h := h) (N := dualCpx F h.internal) (m := i.1) (g := i.2)
      (LinearMap.applyₗ x ∘ₗ dv) fun j hj n hn => dv_eq_zero hn (fun e => hj (by rw [e]; exact (neg_neg j).symm) : i ≠ -j) hx
    exact ⟨hlMk h.internal f (mem_hlGr h1), hlMk_mem _ _, h2⟩
  have key2 : ∀ x, ∃ y : (homLeft (dualCpx F h.internal) (gradedDual h) h.internal).X,
      ∀ n l, gv (hlVal y n) l = dv n (op l • x) := fun x => by
    refine induction F.internal (p := fun x => ∃ y : (homLeft (dualCpx F h.internal) (gradedDual h) h.internal).X,
      ∀ n l, gv (hlVal y n) l = dv n (op l • x)) ?_ ?_ (fun i x hx => ?_) x
    · exact ⟨0, fun n l => by rw [smul_zero, map_zero]; rfl⟩
    · rintro x y ⟨x', hx⟩ ⟨y', hy⟩
      refine ⟨x' + y', fun n l => ?_⟩
      rw [smul_add, map_add, ← hx, ← hy]; rfl
    · obtain ⟨y, -, hy⟩ := key i x hx; exact ⟨y, hy⟩
  have uniq : ∀ {y y' : (homLeft (dualCpx F h.internal) (gradedDual h) h.internal).X},
      (∀ n l, gv (hlVal y n) l = gv (hlVal y' n) l) → y = y' := fun h1 =>
    Subtype.ext (LinearMap.ext fun n => gv_injective (LinearMap.ext fun l => h1 n l))
  choose κ hκ using key2
  let K : F.X →ₗ[k] (homLeft (dualCpx F h.internal) (gradedDual h) h.internal).X :=
    { toFun := κ
      map_add' := fun x y => uniq fun n l => (hκ _ n l).trans (by rw [smul_add, map_add, ← hκ, ← hκ]; rfl)
      map_smul' := fun r x => uniq fun n l => (hκ _ n l).trans (by rw [smul_comm, map_smul, ← hκ]; rfl) }
  have hK : ∀ x n l, gv (hlVal (K x) n) l = dv n (op l • x) := hκ
  have hmem : ∀ i, ∀ x ∈ F.gr i, K x ∈ (homLeft (dualCpx F h.internal) (gradedDual h) h.internal).gr i := fun i x hx => by
    obtain ⟨y, hy, e⟩ := key i x hx
    have : K x = y := uniq fun n l => (hK x n l).trans (e n l).symm
    rw [this]; exact hy
  refine ⟨⟨K, fun a x => uniq fun n l => ?_, fun a x => uniq fun n l => ?_, fun {i x} hx => hmem i x hx, fun x => ?_⟩, hK⟩
  · exact (hK _ n l).trans (Eq.trans (congrArg (dv n) (smul_comm a (op l) x).symm) (hK x (op a • n) l).symm)
  · refine (hK _ n l).trans (Eq.trans ?_ (hK x n (unop a * l)).symm)
    rw [smul_smul]; rfl
  · refine LinearMap.congr_fun (hom_ext F.internal (f := K ∘ₗ F.d)
      (g := (homLeft (dualCpx F h.internal) (gradedDual h) h.internal).d ∘ₗ K) fun i x hx => uniq fun n l => ?_) x
    have h1 : hlVal ((homLeft (dualCpx F h.internal) (gradedDual h) h.internal).d (K x)) n =
        (gradedDual h).d (hlVal (K x) n) - (eps i.1 : k) • hlVal (K x) ((dualCpx F h.internal).d n) :=
      hlD_deg (hl_isMap (m := i.1) (k := i.2) h.internal (hmem i x hx)).deg n
    have h2 : (gradedDual h).d (hlVal (K x) n) = 0 := rfl
    have h3 := F.d_mem (p := i.1) (g := i.2) hx
    rw [LinearMap.comp_apply, LinearMap.comp_apply, h1, h2, zero_sub, map_neg, map_smul, LinearMap.neg_apply,
      LinearMap.smul_apply, hK, hK, dv_d, F.d_right, F.sgn_right (opGr_internal h.internal), F.sgn_apply h3,
      smul_comm (op l) (eps (R := k) (i.1 + 1)) (F.d x), map_smul (dv n) (eps (R := k) (i.1 + 1)),
      smul_smul]
    change _ = -((eps i.1 * eps (i.1 + 1) : k) • _)
    rw [eps_succ, mul_neg, eps_mul_self, neg_smul, neg_neg, one_smul]

variable {F}

/-- **The map to the double dual is a quasi-isomorphism** if the cohomology of `F` is finite. -/
theorem bidual_isQuasiIso (hF : IsFinCoh F) {κ : BiCpx.Hom F (homLeft (dualCpx F h.internal) (gradedDual h) h.internal)}
    (hκ : ∀ x n l, gv (hlVal (κ.f x) n) l = dv n (op l • x)) : κ.IsQuasiIso := by
  have hL := h.internal
  obtain ⟨s, hs, h1, h2, h5, -⟩ := hF.exists_contraction
  obtain ⟨s', hs', hv, h3⟩ := exists_dual_homotopy (hL := hL) hs
  have h4 : ∀ n, (dualCpx F hL).d (hpi (dualCpx F hL) s' n) = 0 := fun n => dv_injective (LinearMap.ext fun x => by
    rw [dv_d, h3, hpi_sgn hs, h2, map_zero, map_zero, map_zero]; rfl)
  have hd0 : ∀ f, (gradedDual h).d f = 0 := fun _ => rfl
  refine BiCpx.Hom.isQuasiIso_of_homogeneous _ (fun i φ hφ hd => ?_) fun i x hx hd hz => ?_
  · have hφ' := hl_isMap (m := i.1) (k := i.2) hL hφ
    obtain ⟨b1, b2⟩ := form_of_map hφ'
    have hc : ∀ n, hlVal φ ((dualCpx F hL).d n) = 0 := fun n => by
      have := (hl_cocycle (m := i.1) (k := i.2) hL hφ).1 hd n
      rw [hd0] at this
      rw [← eps_sq (R := k) i.1 (hlVal φ ((dualCpx F hL).d n)), ← this, smul_zero]
    let β : (dualCpx F hL).X →ₗ[k] k := LinearMap.applyₗ 1 ∘ₗ gv ∘ₗ hlVal φ
    have hβ : ∀ n, β n = gv (hlVal φ n) 1 := fun _ => rfl
    obtain ⟨r, w, ω, a1, a2, a3, a4⟩ := exists_dual_family (hL := hL) hs h5 (-i)
    let x : F.X := ∑ t, β (ω t) • w t
    have hx : x ∈ F.gr i := Submodule.sum_mem _ fun t _ => Submodule.smul_mem _ _ (by have := a1 t; rwa [neg_neg] at this)
    have hxd : F.d x = 0 := by
      rw [map_sum]
      refine Finset.sum_eq_zero fun t _ => ?_
      obtain ⟨y, hy⟩ := a2 t
      rw [map_smul, hy, h1, smul_zero]
    -- the form `β` is evaluation at `x`, up to a coboundary
    have hβx : ∀ n, β n = dv n x + β (s' ((dualCpx F hL).d n)) := fun n => by
      refine LinearMap.congr_fun (hom_ext (dualCpx F hL).internal (f := β)
        (g := LinearMap.applyₗ x ∘ₗ dv + β ∘ₗ s' ∘ₗ (dualCpx F hL).d) fun j n hn => ?_) n
      change β n = dv n x + β (s' ((dualCpx F hL).d n))
      have hnd : β ((dualCpx F hL).d (s' n)) = 0 := by rw [hβ, hc, map_zero]; rfl
      have e0 := congrArg β (eq_hpi (dualCpx F hL) s' n)
      rw [map_add, map_add, hnd, zero_add] at e0
      rw [e0]
      refine congrArg (· + _) ?_
      by_cases hj : j = -i
      · subst hj
        have e2 : hpi (dualCpx F hL) s' n = ∑ t, dv n (w t) • ω t := dv_injective (LinearMap.ext fun x => by
          rw [h3, a4 n hn x, map_sum, LinearMap.sum_apply]
          exact Finset.sum_congr rfl fun t _ => (LinearMap.congr_fun (map_smul dv (dv n (w t)) (ω t)) x).symm)
        rw [e2, map_sum, map_sum]
        refine Finset.sum_congr rfl fun t _ => ?_
        rw [map_smul, map_smul]; exact mul_comm _ _
      · have hj' : j ≠ (-i.1, -i.2) := hj
        rw [hβ, b1 j hj' _ (hpi_mem hs' hn), dv_eq_zero hn (fun e => hj (by rw [e, neg_neg])) hx]
    obtain ⟨χ, c1, c2⟩ := exists_formMap (h := h) (N := dualCpx F hL) (m := i.1 - 1) (g := i.2) ((eps i.1 : k) • β ∘ₗ s')
      fun j hj n hn => by
        have := hs' j.1 j.2 n hn
        change (eps i.1 : k) • β (s' n) = 0
        rw [hβ, b1 _ (fun e => hj ?_) _ this, smul_zero]
        rw [Prod.ext_iff] at e
        have e1 : j.1 - 1 = -i.1 := e.1
        exact Prod.ext (by change j.1 = -(i.1 - 1); omega) e.2
    have hcob : ∀ n, hlVal (φ - κ.f x) n = (gradedDual h).d (χ n) + (eps i.1 : k) • χ ((dualCpx F hL).d n) := fun n => by
      refine gv_injective (LinearMap.ext fun l => ?_)
      rw [hd0, zero_add, map_smul, LinearMap.smul_apply, c2]
      change gv (hlVal φ n - hlVal (κ.f x) n) l = (eps i.1 : k) • (eps i.1 : k) • β (s' (l • (dualCpx F hL).d n))
      rw [eps_sq, map_sub, LinearMap.sub_apply, hκ, b2, ← hβ, hβx, (dualCpx F hL).d_left, dv_left]
      exact add_sub_cancel_left _ _
    obtain ⟨u, hu⟩ := (hl_coboundary (m := i.1) (k := i.2) hL (sub_mem hφ (κ.mem hx))).2 ⟨χ, c1, hcob⟩
    exact ⟨x, hxd, u, sub_eq_iff_eq_add'.1 hu⟩
  · obtain ⟨χ, c1, c2⟩ := (hl_coboundary (m := i.1) (k := i.2) hL (κ.mem hx)).1 hz
    have h6 : ∀ n, dv n (hpi F s x) = 0 := fun n => by
      have e1 := hκ x (hpi (dualCpx F hL) s' n) 1
      rw [op_one, one_smul, h3, c2, h4, map_zero, smul_zero, add_zero, hd0, map_zero] at e1
      exact e1.symm
    have h7 : hpi F s x = 0 := by
      have h8 := hpi_mem hs hx
      refine (Module.forall_dual_apply_eq_zero_iff k _).1 fun f => ?_
      have h9 := h6 (dvMk hL (-i) (f ∘ₗ proj F.internal i) fun j hj y hy => by
        rw [LinearMap.comp_apply, proj_ne _ (fun e => hj (by rw [e, neg_neg])) hy, map_zero])
      rw [dv_mk, LinearMap.comp_apply, proj_same _ h8] at h9
      exact h9
    refine ⟨s x, ?_⟩
    have := eq_hpi F s x
    rwa [h7, hd, map_zero, add_zero, zero_add] at this

end MathlibExt.DGBimodule
