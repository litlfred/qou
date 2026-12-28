import BraidKnotOctonion.SU2SchurOrthogonality

/-!
# The Frobenius pairing on the coordinate algebra of `SU(2)`, for every invariant mean

For an invariant mean `H` on the coordinate algebra `A` and any choice of unitary matrices for the representations `V(n)`:

* `pairing_items`: the coefficients `D_x` are a basis of `A`, and so are their conjugates. `H(conj D_x · f)` is `1 / (n
  + 1)` times the coordinate of
  `f` at `D_x`. So `f ↦ H(f · −)` is injective, with image the span of the coordinate functionals. The snake identity
  `Σ_x (n + 1) H(f D_x) conj D_x = f` holds, with finitely many nonzero terms for each `f`.
* `spin_half`: the matrix of `V(1)` is `(α, β; −conj β, conj α)`, which is unitary, and `H(conj α · α) = 1/2`, `H(α²) =
  0`, `H(conj α · β) = 0`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.SU2PeterWeyl

section Generic

variable {R : Type*} [CommRing R] {V : Type*} [AddCommGroup V] [Module R V] {ι : Type*}

/-- An involution that is conjugate linear carries a basis to a basis. -/
theorem conj_basis [StarRing R] (C : V →+ V) (h1 : ∀ (r : R) f, C (r • f) = star r • C f) (h2 : ∀ f, C (C f) = f)
    (b : Module.Basis ι R V) : ∃ c : Module.Basis ι R V, ∀ x, c x = C (b x) := by
  have li : LinearIndependent R fun x => C (b x) := by
    rw [linearIndependent_iff']
    intro s g hg x hx
    have h3 := congrArg C hg
    rw [map_sum, map_zero] at h3
    have h4 : ∑ y ∈ s, star (g y) • b y = 0 := by
      rw [← h3]
      exact Finset.sum_congr rfl fun y _ => by rw [h1, h2]
    exact star_eq_zero.1 (linearIndependent_iff'.1 b.linearIndependent s _ h4 x hx)
  have sp : ⊤ ≤ Submodule.span R (Set.range fun x => C (b x)) := by
    rintro f -
    have e : f = ∑ x ∈ (b.repr (C f)).support, star (b.repr (C f) x) • C (b x) := by
      conv_lhs => rw [← h2 f, ← b.linearCombination_repr (C f), Finsupp.linearCombination_apply, Finsupp.sum]
      exact (map_sum C _ _).trans (Finset.sum_congr rfl fun x _ => h1 _ _)
    rw [e]
    exact Submodule.sum_mem _ fun x _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨x, rfl⟩)
  exact ⟨Module.Basis.mk li sp, fun x => Module.Basis.mk_apply li sp x⟩

/-- **Dual bases for a pairing**: if `B(c_x, b_y) = δ_{xy} w_x` with `w_x` invertible, then `B(c_x, −)` is `w_x` times the coordinate at
`b_x`, the pairing is injective with image the span of the coordinates, and `Σ_x w_x⁻¹ B(f, b_x) c_x = f`. -/
theorem dual_items [DecidableEq ι] (b c : Module.Basis ι R V) (B : V →ₗ[R] Module.Dual R V) (w' w : ι → R)
    (hw : ∀ x, w' x * w x = 1) (hB : ∀ x y, B (c x) (b y) = if x = y then w x else 0) :
    (∀ x, B (c x) = w x • b.coord x) ∧ Function.Injective B ∧
      LinearMap.range B = Submodule.span R (Set.range b.coord) ∧
      ∀ f, {x | B f (b x) ≠ 0}.Finite ∧ ∑ᶠ x, (w' x * B f (b x)) • c x = f := by
  have hdual : ∀ x, B (c x) = w x • b.coord x := fun x => b.ext fun y => by
    rw [hB, LinearMap.smul_apply, b.coord_apply, b.repr_self, smul_eq_mul]
    by_cases e : x = y
    · subst e; simp
    · rw [if_neg e, Finsupp.single_eq_of_ne e, mul_zero]
  have hval : ∀ f x, B f (b x) = c.repr f x * w x := fun f x => by
    conv_lhs => rw [← c.linearCombination_repr f, Finsupp.linearCombination_apply, Finsupp.sum, map_sum, LinearMap.sum_apply]
    simp only [map_smul, LinearMap.smul_apply, hB, smul_eq_mul]
    rw [Finset.sum_eq_single x (fun y _ hy => by rw [if_neg hy, mul_zero])
      (fun hx => by rw [Finsupp.notMem_support_iff.1 hx, zero_mul]), if_pos rfl]
  have hsup : ∀ f, {x | B f (b x) ≠ 0} ⊆ (c.repr f).support := fun f x hx =>
    Finsupp.mem_support_iff.2 fun h0 => hx (by rw [hval, h0, zero_mul])
  have hsn : ∀ f, ∑ᶠ x, (w' x * B f (b x)) • c x = f := fun f => by
    have e : ∀ x, (w' x * B f (b x)) • c x = c.repr f x • c x := fun x => by
      rw [hval, mul_left_comm, hw, mul_one]
    rw [finsum_congr e, finsum_eq_sum_of_support_subset (s := (c.repr f).support) _ (fun x hx => by
      refine Finsupp.mem_support_iff.2 fun h0 => hx ?_
      change c.repr f x • c x = 0
      rw [h0, zero_smul])]
    exact c.linearCombination_repr f
  refine ⟨hdual, fun f g hfg => by rw [← hsn f, ← hsn g, hfg], ?_, fun f =>
    ⟨(c.repr f).support.finite_toSet.subset (hsup f), hsn f⟩⟩
  rw [LinearMap.range_eq_map, ← c.span_eq, Submodule.map_span, ← Set.range_comp]
  apply le_antisymm
  · refine Submodule.span_le.2 ?_
    rintro _ ⟨x, rfl⟩
    rw [Function.comp_apply, hdual]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨x, rfl⟩)
  · refine Submodule.span_le.2 ?_
    rintro _ ⟨x, rfl⟩
    have : b.coord x = w' x • B (c x) := by rw [hdual, smul_smul, hw, one_smul]
    rw [this]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨x, rfl⟩)

end Generic

variable {G : Type*} [Group G] {q : G →* SL2 ℂ}

theorem Mean.zero {H : (G → ℂ) → ℂ} (h : Mean q H) : H 0 = 0 := by
  have := h.smul 0 1 (one_mem _)
  rwa [zero_smul, zero_mul] at this

/-- The pairing with `f`, as a functional on the coordinate algebra. -/
def pair {H : (G → ℂ) → ℂ} (h : Mean q H) : coord q →ₗ[ℂ] Module.Dual ℂ (coord q) :=
  LinearMap.mk₂ ℂ (fun f g => H (f.1 * g.1))
    (fun f f' g => (congrArg H (add_mul f.1 f'.1 g.1)).trans (h.add _ (mul_mem f.2 g.2) _ (mul_mem f'.2 g.2)))
    (fun c f g => (congrArg H (smul_mul_assoc c f.1 g.1)).trans (h.smul _ _ (mul_mem f.2 g.2)))
    (fun f g g' => (congrArg H (mul_add f.1 g.1 g'.1)).trans (h.add _ (mul_mem f.2 g.2) _ (mul_mem f.2 g'.2)))
    (fun c f g => (congrArg H (mul_smul_comm c f.1 g.1)).trans (h.smul _ _ (mul_mem f.2 g.2)))

theorem pair_apply {H : (G → ℂ) → ℂ} (h : Mean q H) (f g : coord q) : pair h f g = H (f.1 * g.1) := rfl

/-- The conjugate of a function of the coordinate algebra. -/
def cj (f : coord q) : coord q := ⟨star f.1, star_mem q f.2⟩

theorem cj_cj (f : coord q) : cj (cj f) = f := Subtype.ext (star_star _)

variable (P : ∀ n : ℕ, (Fin (n + 1) → ℂ) ≃ₗ[ℂ] (Fin (n + 1) → ℂ))

/-- **Peter–Weyl, the dual basis and the snake identity.** -/
theorem pairing_items (hq : ∀ g, q g ∈ SL2.unitary ℂ) (hs : ∀ u ∈ SL2.unitary ℂ, ∃ g, q g = u)
    (hP : ∀ n, IsUnitaryForm q n (P n)) {H : (G → ℂ) → ℂ} (h : Mean q H) :
    ∃ b c : Module.Basis Idx ℂ (coord q), (∀ x, (b x : G → ℂ) = cf q P x) ∧ (∀ x, (c x : G → ℂ) = star (cf q P x)) ∧
      (∀ x, pair h (c x) = ((x.1 : ℂ) + 1)⁻¹ • b.coord x) ∧
      Function.Injective (pair h) ∧ LinearMap.range (pair h) = Submodule.span ℂ (Set.range b.coord) ∧
      ∀ f : coord q, {x | pair h f (b x) ≠ 0}.Finite ∧
        ∑ᶠ x, (((x.1 : ℂ) + 1) * pair h f (b x)) • c x = f := by
  obtain ⟨b, hb⟩ := exists_basis P hq hs hP h
  have hn : ∀ x : Idx, ((x.1 : ℂ) + 1) * ((x.1 : ℂ) + 1)⁻¹ = 1 := fun x =>
    mul_inv_cancel₀ (by exact_mod_cast Nat.succ_ne_zero x.1)
  obtain ⟨c, hc⟩ := conj_basis (AddMonoidHom.mk' (cj (q := q)) fun f g => Subtype.ext (star_add _ _))
    (fun r f => Subtype.ext (star_smul _ _)) cj_cj b
  have hpair : ∀ x y, pair h (c x) (b y) = if x = y then ((x.1 : ℂ) + 1)⁻¹ else 0 := fun x y => by
    rw [pair_apply, hc]
    change H (star (b x).1 * (b y).1) = _
    rw [hb, hb]; exact orth P hq hs hP h x y
  obtain ⟨h1, h2, h3, h4⟩ := dual_items b c (pair h) _ _ hn hpair
  exact ⟨b, c, hb, fun x => (congrArg Subtype.val (hc x)).trans (congrArg star (hb x)), h1, h2, h3, h4⟩

/-- The matrix of `V(1)`. -/
theorem repV_one (u : SL2 ℂ) (v : Fin 2 → ℂ) : SL2.repV 1 u v = ![u.a * v 0 + u.b * v 1, u.c * v 0 + u.d * v 1] := by
  refine SL2.form_injective 1 ?_
  rw [SL2.form_repV]
  funext z
  rw [SL2.subst_apply, SL2.form_apply, SL2.form_apply, Fin.sum_univ_two, Fin.sum_univ_two]
  simp
  ring

/-- **The coefficients of spin one half.** -/
theorem spin_half (hq : ∀ g, q g ∈ SL2.unitary ℂ) (hs : ∀ u ∈ SL2.unitary ℂ, ∃ g, q g = u) {H : (G → ℂ) → ℂ} (h : Mean q H) :
    IsUnitaryForm q 1 (LinearEquiv.refl ℂ _) ∧
    mc q (LinearEquiv.refl ℂ (Fin 2 → ℂ)) 0 0 = al q ∧ mc q (LinearEquiv.refl ℂ (Fin 2 → ℂ)) 0 1 = be q ∧
    mc q (LinearEquiv.refl ℂ (Fin 2 → ℂ)) 1 0 = -star (be q) ∧ mc q (LinearEquiv.refl ℂ (Fin 2 → ℂ)) 1 1 = star (al q) ∧
    H (star (al q) * al q) = 1 / 2 ∧ H (al q * al q) = 0 ∧ H (star (al q) * be q) = 0 := by
  have e : ∀ i j g, mc (n := 1) q (LinearEquiv.refl ℂ (Fin 2 → ℂ)) i j g = SL2.repV 1 (q g) (Pi.single j 1) i := fun _ _ _ => rfl
  have e00 : mc (n := 1) q (LinearEquiv.refl ℂ (Fin 2 → ℂ)) 0 0 = al q := by
    funext g; rw [e, repV_one]; simp [al]
  have e01 : mc (n := 1) q (LinearEquiv.refl ℂ (Fin 2 → ℂ)) 0 1 = be q := by
    funext g; rw [e, repV_one]; simp [be]
  have e10 : mc (n := 1) q (LinearEquiv.refl ℂ (Fin 2 → ℂ)) 1 0 = -star (be q) := by
    funext g; rw [e, repV_one]; simp [be, (hq g).2]
  have e11 : mc (n := 1) q (LinearEquiv.refl ℂ (Fin 2 → ℂ)) 1 1 = star (al q) := by
    funext g; rw [e, repV_one]; simp [al, (hq g).1]
  have hU : IsUnitaryForm q 1 (LinearEquiv.refl ℂ (Fin 2 → ℂ)) := fun g v w => by
    have hd := (q g).det
    rw [(hq g).1, (hq g).2] at hd
    change ∑ i : Fin 2, star (SL2.repV 1 (q g) v i) * SL2.repV 1 (q g) w i = ∑ i : Fin 2, star (v i) * w i
    rw [repV_one, repV_one, Fin.sum_univ_two, Fin.sum_univ_two, (hq g).1, (hq g).2]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, star_add, star_mul', star_neg, star_star]
    linear_combination (star (v 0) * w 0 + star (v 1) * w 1) * hd
  refine ⟨hU, e00, e01, e10, e11, ?_, ?_, ?_⟩
  · have := orth_same hq h hs hU 0 0 0 0
    rw [e00] at this
    rw [this]; norm_num
  · have := orth_same hq h hs hU 1 1 0 0
    rw [e00, e11, star_star] at this
    rw [this]; simp
  · have := orth_same hq h hs hU 0 0 0 1
    rw [e00, e01] at this
    rw [this]; simp

end QOU.BraidKnot.SU2PeterWeyl
