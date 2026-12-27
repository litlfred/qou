import MathlibExt.DGBimodule.EvQuasiIso
import MathlibExt.DGBimodule.Balanced

/-!
# Left linear maps into the graded dual of the algebra

* `formMap`: a linear form `β` on a left module `V` gives the left linear map `V → L^*`, `v ↦ (l ↦ β (l v))`.
* `homLeftPre_gradedDual_isQuasiIso`: a map of complexes `Q → N` with a homotopy inverse that is linear over the base ring
  induces a quasi-isomorphism `Hom_L (N, L^*) → Hom_L (Q, L^*)`.
* `exists_bidual`: the map `F → Hom_L (F^*, L^*)`, `x ↦ (n ↦ (l ↦ n (x l)))`, is a quasi-isomorphism if `F` is
  perfect in each degree.
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R L : Type u} [CommRing R] [Ring L] [Algebra R L] {𝓛 : ℤ → Submodule R L} {h : IsGradedAlg 𝓛}

/-- The form underlying an element of `L^*`. -/
def gv : (gradedDual h).X →ₗ[R] L →ₗ[R] R :=
  (show (⨆ i, inZero (dualGr 𝓛) i : Submodule R (RigidDual.Omega R L)) →ₗ[R] RigidDual.Omega R L from Submodule.subtype _)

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
  exact (Submodule.mem_bot R).2 (gradedDual_ne (abs_pos.1 hp) hf)⟩

variable {V : Type u} [AddCommGroup V] [Module R V] [Module L V] [IsScalarTower R L V]

/-- The map `v ↦ (l ↦ β (l v))`. -/
def formMap (β : V →ₗ[R] R) : V →ₗ[R] RigidDual.Omega R L :=
  (show V →ₗ[R] L →ₗ[R] R from (LinearMap.llcomp R L V R β) ∘ₗ (Algebra.lsmul R R V (A := L)).toLinearMap.flip)

theorem formMap_apply (β : V →ₗ[R] R) (v : V) (l : L) : (show L →ₗ[R] R from formMap β v) l = β (l • v) := rfl

/-- A homogeneous form gives a homogeneous left linear map to `L^*`. -/
theorem exists_formMap {N : Bi 𝓛} {m g : ℤ} (β : N.X →ₗ[R] R) (hβ : ∀ j, j ≠ (-m, -g) → ∀ n ∈ N.gr j, β n = 0) :
    ∃ f : N.X →ₗ[R] (gradedDual h).X, IsMap N (gradedDual h) f m g ∧ ∀ n l, gv (f n) l = β (l • n) := by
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
theorem form_of_map {N : Bi 𝓛} {m g : ℤ} {f : N.X →ₗ[R] (gradedDual h).X} (hf : IsMap N (gradedDual h) f m g) :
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
  let K : F.X →ₗ[R] (homLeft (dualCpx F h.internal) (gradedDual h) h.internal).X :=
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
        (gradedDual h).d (hlVal (K x) n) - (eps i.1 : R) • hlVal (K x) ((dualCpx F h.internal).d n) :=
      hlD_deg (hl_isMap (m := i.1) (k := i.2) h.internal (hmem i x hx)).deg n
    have h2 : (gradedDual h).d (hlVal (K x) n) = 0 := rfl
    have h3 := F.d_mem (p := i.1) (g := i.2) hx
    rw [LinearMap.comp_apply, LinearMap.comp_apply, h1, h2, zero_sub, map_neg, map_smul, LinearMap.neg_apply,
      LinearMap.smul_apply, hK, hK, dv_d, F.d_right, F.sgn_right (opGr_internal h.internal), F.sgn_apply h3,
      smul_comm (op l) (eps (R := R) (i.1 + 1)) (F.d x), map_smul (dv n) (eps (R := R) (i.1 + 1)),
      smul_smul]
    change _ = -((eps i.1 * eps (i.1 + 1) : R) • _)
    rw [eps_succ, mul_neg, eps_mul_self, neg_smul, neg_neg, one_smul]

variable {F}

/-- A cocycle of `Hom_L (N, L^*)` is given by a form that is zero on boundaries. -/
theorem form_cocycle {N : Bi 𝓛} {i : ℤ × ℤ} {φ : (homLeft N (gradedDual h) h.internal).X}
    (hφ : φ ∈ (homLeft N (gradedDual h) h.internal).gr i) :
    (homLeft N (gradedDual h) h.internal).d φ = 0 ↔ ∀ n, gv (hlVal φ (N.d n)) 1 = 0 := by
  have hd0 : ∀ f, (gradedDual h).d f = 0 := fun _ => rfl
  rw [hl_cocycle (m := i.1) (k := i.2) h.internal hφ]
  constructor
  · intro h1 n
    have := h1 n
    rw [hd0] at this
    rw [← eps_sq (R := R) i.1 (hlVal φ (N.d n)), ← this, smul_zero, map_zero]; rfl
  · intro h1 n
    have : hlVal φ (N.d n) = 0 := gv_injective (LinearMap.ext fun l => by
      rw [(form_of_map (hl_isMap (m := i.1) (k := i.2) h.internal hφ)).2, ← N.d_left, h1, map_zero]; rfl)
    rw [this, hd0, smul_zero]

/-- An element of `Hom_L (N, L^*)` is a coboundary if its form is `γ ∘ d` for a form `γ`. -/
theorem form_coboundary {N : Bi 𝓛} {i : ℤ × ℤ} {φ : (homLeft N (gradedDual h) h.internal).X}
    (hφ : φ ∈ (homLeft N (gradedDual h) h.internal).gr i) :
    (∃ w, φ = (homLeft N (gradedDual h) h.internal).d w) ↔ ∃ γ : N.X →ₗ[R] R,
      (∀ j, j ≠ (-(i.1 - 1), -i.2) → ∀ n ∈ N.gr j, γ n = 0) ∧ ∀ n, gv (hlVal φ n) 1 = γ (N.d n) := by
  have hd0 : ∀ f, (gradedDual h).d f = 0 := fun _ => rfl
  rw [hl_coboundary (m := i.1) (k := i.2) h.internal hφ]
  constructor
  · rintro ⟨χ, c1, c2⟩
    refine ⟨(eps i.1 : R) • LinearMap.applyₗ 1 ∘ₗ gv ∘ₗ χ, fun j hj n hn => ?_, fun n => ?_⟩
    · change (eps i.1 : R) • gv (χ n) 1 = 0
      rw [(form_of_map c1).1 j hj n hn, smul_zero]
    · rw [c2, hd0, zero_add, map_smul]; rfl
  · rintro ⟨γ, c1, c2⟩
    obtain ⟨χ, d1, d2⟩ := exists_formMap (h := h) (N := N) (m := i.1 - 1) (g := i.2) ((eps i.1 : R) • γ) fun j hj n hn => by
      rw [LinearMap.smul_apply, c1 j hj n hn, smul_zero]
    refine ⟨χ, d1, fun n => gv_injective (LinearMap.ext fun l => ?_)⟩
    rw [hd0, zero_add, map_smul, LinearMap.smul_apply, d2, LinearMap.smul_apply, eps_sq,
      (form_of_map (hl_isMap (m := i.1) (k := i.2) h.internal hφ)).2, c2, N.d_left]

/-- **`Hom_L (-, L^*)` takes homotopy equivalences over the base ring to quasi-isomorphisms.** Here `σ` is the homotopy
inverse of `α : Q → N`. -/
theorem homLeftPre_gradedDual_isQuasiIso {Q N : Bi 𝓛} {α : BiCpx.Hom Q N} {σ : N.X →ₗ[R] Q.X} {H : Q.X →ₗ[R] Q.X}
    (h1 : ∀ i, ∀ n ∈ N.gr i, σ n ∈ Q.gr i) (h2 : ∀ n, Q.d (σ n) = σ (N.d n)) (h3 : ∀ n, α.f (σ n) = n)
    (h4 : ∀ p g, ∀ x ∈ Q.gr (p, g), H x ∈ Q.gr (p - 1, g)) (h5 : ∀ z, z = σ (α.f z) + Q.d (H z) + H (Q.d z)) :
    (homLeftPre h.internal (gradedDual h) α).IsQuasiIso := by
  have hH : ∀ (i : ℤ × ℤ) (β : Q.X →ₗ[R] R), (∀ j, j ≠ (-i.1, -i.2) → ∀ n ∈ Q.gr j, β n = 0) →
      ∀ j, j ≠ (-(i.1 - 1), -i.2) → ∀ n ∈ Q.gr j, (β ∘ₗ H) n = 0 := fun i β hβ j hj n hn =>
    hβ _ (fun e => hj (by
      rw [Prod.ext_iff] at e
      have e1 : j.1 - 1 = -i.1 := e.1
      exact Prod.ext (by change j.1 = -(i.1 - 1); omega) e.2)) _ (h4 j.1 j.2 n hn)
  refine BiCpx.Hom.isQuasiIso_of_homogeneous _ (fun i φ hφ hd => ?_) fun i φ hφ hd hz => ?_
  · obtain ⟨b1, b2⟩ := form_of_map (hl_isMap (m := i.1) (k := i.2) h.internal hφ)
    have hc := (form_cocycle hφ).1 hd
    let β : Q.X →ₗ[R] R := LinearMap.applyₗ 1 ∘ₗ gv ∘ₗ hlVal φ
    obtain ⟨f, a1, a2⟩ := exists_formMap (h := h) (N := N) (m := i.1) (g := i.2) (β ∘ₗ σ) fun j hj n hn => b1 j hj _ (h1 j n hn)
    have hf : hlMk h.internal f (mem_hlGr a1) ∈ (homLeft N (gradedDual h) h.internal).gr i := hlMk_mem _ _
    have hf1 : ∀ n, gv (f n) 1 = β (σ n) := fun n => by rw [a2, one_smul]; rfl
    refine ⟨hlMk h.internal f (mem_hlGr a1), (form_cocycle hf).2 fun n => ?_, ?_⟩
    · change gv (f (N.d n)) 1 = 0
      rw [hf1, ← h2]; exact hc _
    · obtain ⟨w, hw⟩ := (form_coboundary (sub_mem hφ ((homLeftPre h.internal (gradedDual h) α).mem hf))).2
        ⟨β ∘ₗ H, hH i β b1, fun z => by
          change gv (hlVal φ z - f (α.f z)) 1 = β (H (Q.d z))
          rw [map_sub, LinearMap.sub_apply, hf1]
          change β z - _ = _
          have h6 : β (Q.d (H z)) = 0 := hc _
          have h7 := congrArg β (h5 z)
          rw [map_add, map_add, h6, add_zero] at h7
          exact sub_eq_of_eq_add' h7⟩
      exact ⟨w, sub_eq_iff_eq_add'.1 hw⟩
  · obtain ⟨γ, c1, c2⟩ := (form_coboundary ((homLeftPre h.internal (gradedDual h) α).mem hφ)).1 hz
    refine (form_coboundary hφ).2 ⟨γ ∘ₗ σ, fun j hj n hn => c1 j hj _ (h1 j n hn), fun n => ?_⟩
    have := c2 (σ n)
    rw [h2] at this
    change gv (hlVal φ (α.f (σ n))) 1 = _ at this
    rwa [h3] at this

/-- **The map to the double dual is a quasi-isomorphism** if `F` is perfect in each degree. -/
theorem bidual_isQuasiIso (hF : IsPerfect F) {κ : BiCpx.Hom F (homLeft (dualCpx F h.internal) (gradedDual h) h.internal)}
    (hκ : ∀ x n l, gv (hlVal (κ.f x) n) l = dv n (op l • x)) : κ.IsQuasiIso := by
  have hL := h.internal
  obtain ⟨s, hs, hfin⟩ := hF.homotopy
  obtain ⟨s', hs', -, h3⟩ := exists_dual_homotopy (hL := hL) hs
  have hκ1 : ∀ x n, gv (hlVal (κ.f x) n) 1 = dv n x := fun x n => by rw [hκ, op_one, one_smul]
  have hsep : ∀ x y : F.X, (∀ n : (dualCpx F hL).X, dv n x = dv n y) → x = y := fun x y hxy =>
    sub_eq_zero.1 (eq_zero_of_dv (hL := hL) hF.projective fun n => by rw [map_sub, hxy, sub_self])
  -- a homogeneous form on `F^*`, composed with `π`, is evaluation at an element of `F`
  have ev : ∀ (i : ℤ × ℤ) (β : (dualCpx F hL).X →ₗ[R] R), (∀ j, j ≠ -i → ∀ n ∈ (dualCpx F hL).gr j, β n = 0) →
      ∃ x ∈ F.gr i, ∀ n, dv n x = β (hpi (dualCpx F hL) s' n) := fun i β hβ => by
    obtain ⟨A, _, w, ω, a1, a2, a3⟩ := exists_dual_family (hL := hL) hF.projective hs hfin (-i)
    have hx : ∑ t, β (ω t) • w t ∈ F.gr i :=
      Submodule.sum_mem _ fun t _ => Submodule.smul_mem _ _ (by have := a1 t; rwa [neg_neg] at this)
    refine ⟨_, hx, fun n => ?_⟩
    refine LinearMap.congr_fun (hom_ext (dualCpx F hL).internal (f := LinearMap.applyₗ (∑ t, β (ω t) • w t) ∘ₗ dv)
      (g := β ∘ₗ hpi (dualCpx F hL) s') fun j n hn => ?_) n
    change dv n (∑ t, β (ω t) • w t) = β (hpi (dualCpx F hL) s' n)
    by_cases hj : j = -i
    · subst hj
      rw [dual_hpi hs h3 a2 a3 hn, map_sum, map_sum]
      exact Finset.sum_congr rfl fun t _ => by rw [map_smul, map_smul]; exact mul_comm _ _
    · rw [hβ j hj _ (hpi_mem hs' hn), dv_eq_zero hn (fun e => hj (by rw [e, neg_neg])) hx]
  refine BiCpx.Hom.isQuasiIso_of_homogeneous _ (fun i φ hφ hd => ?_) fun i x hx hd hz => ?_
  · obtain ⟨b1, b2⟩ := form_of_map (hl_isMap (m := i.1) (k := i.2) hL hφ)
    have hc := (form_cocycle hφ).1 hd
    let β : (dualCpx F hL).X →ₗ[R] R := LinearMap.applyₗ 1 ∘ₗ gv ∘ₗ hlVal φ
    have hc : ∀ n, β ((dualCpx F hL).d n) = 0 := hc
    obtain ⟨x, hx, hxv⟩ := ev i β b1
    have hxd : F.d x = 0 := hsep _ _ fun n => by
      have h1 := F.d_mem (p := i.1) (g := i.2) hx
      have h2 : dv n (F.sgn (F.d x)) = 0 := by rw [← dv_d, hxv, hpi_d, hc]
      rw [F.sgn_apply h1, map_smul] at h2
      rw [map_zero, ← eps_sq (R := R) (i.1 + 1) (dv n (F.d x)), h2, smul_zero]
    refine ⟨x, hxd, ?_⟩
    obtain ⟨w, hw⟩ := (form_coboundary (sub_mem hφ (κ.mem hx))).2 ⟨β ∘ₗ s', fun j hj n hn => b1 _ (fun e => hj (by
        rw [Prod.ext_iff] at e
        have e1 : j.1 - 1 = -i.1 := e.1
        exact Prod.ext (by change j.1 = -(i.1 - 1); omega) e.2)) _ (hs' j.1 j.2 n hn), fun n => by
      change gv (hlVal φ n - hlVal (κ.f x) n) 1 = β (s' ((dualCpx F hL).d n))
      rw [map_sub, LinearMap.sub_apply, hκ1, hxv]
      change β n - _ = _
      have e0 := congrArg β (eq_hpi (dualCpx F hL) s' n)
      rw [map_add, map_add, hc, zero_add] at e0
      exact sub_eq_of_eq_add' e0⟩
    exact ⟨w, sub_eq_iff_eq_add'.1 hw⟩
  · obtain ⟨γ, c1, c2⟩ := (form_coboundary (κ.mem hx)).1 hz
    obtain ⟨y, hy, hyv⟩ := ev (i.1 - 1, i.2) γ fun j hj => c1 j hj
    have hdy : F.d y ∈ F.gr i := F.d_mem' (sub_add_cancel i.1 1) hy
    have h7 : hpi F s x = (eps i.1 : R) • F.d y := hsep _ _ fun n => by
      rw [← h3, ← hκ1, c2, ← hpi_d, ← hyv, dv_d, F.sgn_apply hdy]
    refine ⟨(eps i.1 : R) • y + s x, ?_⟩
    rw [map_add, map_smul, ← h7]
    have := eq_hpi F s x
    rwa [hd, map_zero, add_zero] at this

end MathlibExt.DGBimodule
