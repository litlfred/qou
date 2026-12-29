import HeckeTemperleyLieb.GarsiaProcesiSpecht
import HeckeTemperleyLieb.SpringerDataExists

/-!
# Springer's theorem for `GL_n` for the Garsia–Procesi rings

For a unipotent `x ∈ GL_n(k)` let `H_x` be the Garsia–Procesi ring of the partition whose columns
are the numbers `rank (x-1)^j - rank (x-1)^{j+1}` (`cols x`). By De Concini–Procesi and Tanisaki it
is the cohomology ring of the Springer fibre of `x`, with `x_1, …, x_n` in degree `2`; this
identification is cited and not used. For these rings Springer's theorem holds with no hypothesis:

* `gpTop_dual`: over every non-zero commutative ring the top degree of `H_x` is the dual of the
  Specht module of the type of `x`;
* `gpTop_specht`: it is the Specht module when `n!` is a unit;
* `springer_gp_ring`: so `x ↦ H_x^{top}` is injective on classes and every Specht module occurs;
* `springer_gp`: `SpringerThm21` for the Springer data made of these rings (`gpData`);
* `gpData_flagCount`: for these data the number of complete flags fixed by a nilpotent of the type
  of `x` over a field with `q` elements is exactly `∑_d dim H^{2d}_x q^d`.

`springerThm21_of_iso` is the part of Springer's theorem that is algebra: clause (iv), `H_x ≅ S^μ`,
implies the clauses (ii) and (iii).

This does not prove Theorem 2.1 of Shoji's survey, which is about étale cohomology.

* C. De Concini, C. Procesi, *Symmetric functions, conjugacy classes and the flag variety*,
  Invent. Math. 64 (1981).
* A. M. Garsia, C. Procesi, *On certain graded S_n-modules and the q-Kostka polynomials*,
  Adv. Math. 94 (1992).
-/

open scoped BigOperators
open Module QOU.Mathlib GarsiaProcesi
open QOU.BraidKnot.Specht QOU.BraidKnot.SpechtClassification QOU.BraidKnot.SpechtSign
open QOU.BraidKnot.SpechtIrreducible
open Equiv (Perm)

namespace QOU.Springer

/-! ### Clause (iv) implies the others -/

section OfIso

variable {k : Type} [Field k] {n : ℕ} {C : Type} [CommRing C]

/-- **`H_x ≅ S^μ` implies the classification**, over any non-zero commutative ring in which `n!`
is a unit: `H_x ≅ H_y` exactly when `x` and `y` are conjugate. -/
theorem repEquivalent_iff_conj [Nontrivial C] (hC : IsUnit (n.factorial : C))
    {H : Unipotent k n → Type} [∀ x, AddCommGroup (H x)] [∀ x, Module C (H x)]
    (ρ : ∀ x, Representation C (Perm (Fin n)) (H x))
    (h : ∀ (μ : YoungDiagram) (hμ : nOf μ = n) (x : Unipotent k n), HasJordanType x μ →
      RepEquivalent (W := SpechtSubmodule (k := C) μ) (ρ x) (spechtRepAt (k := C) hμ)) (x y : Unipotent k n) :
    RepEquivalent (ρ x) (ρ y) ↔ ∃ g, conjU g x = y := by
  obtain ⟨μ, hμ⟩ := exists_hasJordanType x
  obtain ⟨a, ha⟩ := h μ hμ.1 x hμ
  constructor
  · rintro ⟨e, he⟩
    obtain ⟨ν, hν⟩ := exists_hasJordanType y
    obtain ⟨b, hb⟩ := h ν hν.1 y hν
    obtain rfl : μ = ν := by
      refine eq_of_iso hC hμ.1 hν.1 (a.symm.trans (e.trans b)) fun g v => ?_
      obtain ⟨w, rfl⟩ := a.surjective v
      simp only [LinearEquiv.trans_apply]
      rw [← ha, LinearEquiv.symm_apply_apply, LinearEquiv.symm_apply_apply, he, hb]
    exact exists_conj_of_hasJordanType hμ hν
  · rintro ⟨g, rfl⟩
    obtain ⟨b, hb⟩ := h μ hμ.1 _ (hasJordanType_conj g hμ)
    refine ⟨a.trans b.symm, fun σ v => ?_⟩
    rw [LinearEquiv.trans_apply, LinearEquiv.trans_apply, ha, LinearEquiv.symm_apply_eq, hb,
      LinearEquiv.apply_symm_apply]

lemma isoToSpecht_iff {V : Type} [AddCommGroup V] [Module C V]
    (ρ : Representation C (Perm (Fin n)) V) {μ : YoungDiagram} (h : nOf μ = n) :
    IsoToSpecht ρ μ h.symm ↔ RepEquivalent (W := SpechtSubmodule (k := C) μ) ρ (spechtRepAt (k := C) h) :=
  exists_congr fun _ => forall_congr' fun _ => forall_congr' fun _ =>
    ⟨fun h => Subtype.ext h, fun h => congrArg Subtype.val h⟩

/-- **Clause (iv) of Springer's theorem implies the clauses (ii) and (iii)**, for any Springer
data. -/
theorem springerThm21_of_iso [IsAlgClosed k] {C : Type} [Field C] [IsAlgClosed C] [CharZero C]
    (S : SpringerData k n C)
    (h : ∀ (μ : YoungDiagram) (h : n = nOf μ) (x : Unipotent k n),
      HasJordanType x μ → IsoToSpecht (S.top x) μ h) : SpringerThm21 S := by
  have hC : IsUnit (n.factorial : C) :=
    isUnit_iff_ne_zero.2 (Nat.cast_ne_zero.2 n.factorial_ne_zero)
  have h' : ∀ (μ : YoungDiagram) (hμ : nOf μ = n) (x : Unipotent k n), HasJordanType x μ →
      RepEquivalent (W := SpechtSubmodule (k := C) μ) (S.top x) (spechtRepAt (k := C) hμ) := fun μ hμ x hx =>
    (isoToSpecht_iff _ hμ).1 (h μ hμ.symm x hx)
  refine ⟨fun x => ?_, repEquivalent_iff_conj hC _ h', fun V _ _ _ ρ hρ => ?_, h⟩
  · obtain ⟨μ, hμ⟩ := exists_hasJordanType x
    exact irreducible_of_equiv (h' μ hμ.1 x hμ) (specht_irreducible hμ.1)
  · haveI := hρ.1
    obtain ⟨v, hv⟩ := exists_ne (0 : V)
    obtain ⟨μ, hμ, θ, hθ, hθv⟩ := exists_specht_quotient ρ hv
    obtain ⟨x, hx⟩ := exists_unipotent (k := k) (hμ : μ.cells.card = n)
    obtain ⟨a, ha⟩ := h' μ hμ x hx
    have hker : LinearMap.ker θ = ⊥ := (hρ.2 _ fun g u hu => by
      rw [LinearMap.mem_ker] at hu ⊢; rw [hθ, hu, map_zero]).resolve_right fun ht =>
        hθv (LinearMap.congr_fun (LinearMap.ker_eq_top.1 ht) v)
    have hran : LinearMap.range θ = ⊤ := (spechtRepAt_stable (k := C) hμ _ (by
      rintro g _ ⟨u, rfl⟩; exact ⟨ρ g u, hθ g u⟩)).resolve_left fun hb =>
        hθv (LinearMap.congr_fun (LinearMap.range_eq_bot.1 hb) v)
    let e := LinearEquiv.ofBijective θ ⟨(injective_iff_map_eq_zero θ).2 fun u hu =>
      (Submodule.eq_bot_iff _).1 hker u (LinearMap.mem_ker.2 hu), LinearMap.range_eq_top.1 hran⟩
    refine ⟨x, e.trans a.symm, fun g u => ?_⟩
    rw [LinearEquiv.trans_apply, LinearEquiv.trans_apply, LinearEquiv.symm_apply_eq, ha,
      LinearEquiv.apply_symm_apply]
    exact hθ g u

end OfIso

/-! ### The Specht module is self-dual when `n!` is a unit -/

section SelfDual

variable {R : Type} [CommRing R] {n : ℕ} {μ : YoungDiagram}

/-- `κ_f` on the dual is the transpose of `κ_f`. -/
lemma act_kap_dual {V : Type} [AddCommGroup V] [Module R V]
    (ρ : Representation R (Perm (Fin n)) V) (f : Fin n → ℕ) (φ : Dual R V) (v : V) :
    act ρ.dual (kap f) φ v = φ (act ρ (kap f) v) := by
  rw [act_kap, act_kap, map_sum, LinearMap.sum_apply]
  refine Finset.sum_equiv (Equiv.inv _) (fun π => ?_) fun π _ => ?_
  · simp only [Finset.mem_filter, Finset.mem_univ, true_and, Equiv.inv_apply]
    exact ⟨fun h i => by rw [← h (π⁻¹ i), Equiv.Perm.inv_def, Equiv.apply_symm_apply],
      fun h i => by rw [← h (π i), Equiv.Perm.inv_def, Equiv.symm_apply_apply]⟩
  · rw [LinearMap.smul_apply, map_zsmul, Equiv.inv_apply, Equiv.Perm.sign_inv]
    rfl

/-- **The dual of a Specht module is the Specht module**, over any non-zero commutative ring in
which `n!` is a unit. -/
theorem dual_specht [Nontrivial R] (hR : IsUnit (n.factorial : R)) (h : nOf μ = n) :
    RepEquivalent (V := Module.Dual R (SpechtSubmodule (k := R) μ)) (W := SpechtSubmodule (k := R) μ)
      (spechtRepAt (k := R) h).dual (spechtRepAt (k := R) h) := by
  obtain ⟨t, _⟩ := exists_tableau h
  obtain ⟨u, hu⟩ := isUnit_card_colStab hR h t
  -- the form `⟨e_t, ·⟩`
  let v : Dual R (SpechtSubmodule (k := R) μ) :=
    bilinM (k := R) μ (polytabloid t) ∘ₗ (SpechtSubmodule (k := R) μ).subtype
  have hv : v ∈ signVec (V := Module.Dual R (SpechtSubmodule (k := R) μ)) (spechtRepAt (k := R) h).dual (colFn h t) := by
    have hp := polytabloid_mem_signVec (k := R) h t
    subst h
    intro π hπ
    refine LinearMap.ext fun x => ?_
    have h1 : Mtab.rep μ π (polytabloid (k := R) t) = (Perm.sign π : ℤ) • polytabloid t :=
      congrArg Subtype.val (hp π hπ)
    show bilinM (k := R) μ (polytabloid t) (Mtab.rep μ π⁻¹ (x : Mtab (k := R) μ)) = _
    rw [← bilinM_rep_invariant μ π, h1, ← Module.End.mul_apply, ← map_mul, mul_inv_cancel,
      map_one, map_zsmul]
    rfl
  let l : Dual R (SpechtSubmodule (k := R) μ) →ₗ[R] R :=
    ((u⁻¹ : Rˣ) : R) • Module.Dual.eval R _ (poly R t)
  have hl : l v = 1 := by
    show ((u⁻¹ : Rˣ) : R) * bilinM (k := R) μ (polytabloid t) (polytabloid t) = 1
    rw [bilinM_polytabloid_self, ← hu, Units.inv_mul]
  have hd : finrank R (SpechtSubmodule (k := R) μ) =
      finrank R (Dual R (SpechtSubmodule (k := R) μ)) :=
    (Module.finrank_linearMap_self R R (SpechtSubmodule (k := R) μ)).symm
  have h2 : ∀ (ν : YoungDiagram) (hν : nOf ν = n) (s : Tableau ν), ν ≠ μ → partitionDom μ ν →
      signVec (V := Module.Dual R (SpechtSubmodule (k := R) μ)) (spechtRepAt (k := R) h).dual (colFn hν s) = ⊥ := by
    refine fun ν hν s hne hdom => (Submodule.eq_bot_iff _).2 fun φ hφ => LinearMap.ext fun x => ?_
    -- a sign vector for `ν` in the dual kills `κ x`, which is a sign vector for `ν` in `S^μ`
    have h1 : act (spechtRepAt (k := R) h) (kap (colFn hν s)) x = 0 := by
      by_contra h0
      refine hne (partitionDom_antisymm ν μ
        (dom_of_signVec hν h s (act_kap_mem _ _ x) ?_) hdom)
      rwa [← Nat.cast_smul_eq_nsmul R, Ne, (isUnit_card_colStab hR hν s).smul_eq_zero]
    have h2 := act_kap_dual (spechtRepAt (k := R) h) (colFn hν s) φ x
    rw [h1, map_zero, act_kap_of_mem hφ, LinearMap.smul_apply, ← Nat.cast_smul_eq_nsmul R,
      (isUnit_of_dvd_unit (Nat.cast_dvd_cast (ord_dvd _)) hR).smul_eq_zero] at h2
    exact h2
  obtain ⟨e, he, _⟩ := iso_specht_of_signVec_ring hR (spechtRepAt (k := R) h).dual h t h2
    hv l hl (LinearEquiv.ofFinrankEq _ _ hd).toLinearMap (LinearEquiv.surjective _)
  exact ⟨e, he⟩

end SelfDual

/-! ### The rings of the unipotents -/

section Unipotent

variable {k : Type} [Field k] {n : ℕ}

/-- The column lengths of the Jordan type of `x`, from the ranks of the powers of `x - 1`. -/
noncomputable def cols (x : Unipotent k n) (j : ℕ) : ℕ :=
  finrank k (LinearMap.range (nil x ^ j)) - finrank k (LinearMap.range (nil x ^ (j + 1)))

lemma cols_eq {x : Unipotent k n} {μ : YoungDiagram} (h : HasJordanType x μ) :
    cols x = μ.colLen := by
  funext j
  have h1 := ((hasJordanType_iff x μ).1 h).2.2 j
  rw [Submodule.map_top, Submodule.map_top] at h1
  unfold cols
  omega

lemma isCols_cols (x : Unipotent k n) : IsCols n (cols x) := by
  obtain ⟨μ, hμ⟩ := exists_hasJordanType x
  rw [cols_eq hμ]
  exact isCols' hμ.1

lemma cols_conj (g : GLn k n) (x : Unipotent k n) : cols (conjU g x) = cols x := by
  obtain ⟨μ, hμ⟩ := exists_hasJordanType x
  rw [cols_eq hμ, cols_eq (hasJordanType_conj g hμ)]

/-- `d_x = ∑_j c_j (c_j - 1) / 2`, `c_j` the columns of the type of `x`. -/
noncomputable def gpDim (x : Unipotent k n) : ℕ := GP.top n (cols x)

lemma gpDim_eq {x : Unipotent k n} {μ : YoungDiagram} (h : HasJordanType x μ) :
    gpDim x = nStat μ := by
  rw [gpDim, cols_eq h, top_eq_nStat h.1]

/-- The action of `S_n` on the top degree of the Garsia–Procesi ring of `x`. -/
noncomputable abbrev gpTop (R : Type) [CommRing R] (x : Unipotent k n) :
    Representation R (Perm (Fin n)) (GP.deg (n := n) R (cols x) (gpDim x)) :=
  GP.repDeg R (cols x) (gpDim x)

/-- **The top degree of the ring of `x` is the dual of the Specht module of the type of `x`**, over
every non-zero commutative ring. -/
theorem gpTop_dual (R : Type) [CommRing R] [Nontrivial R] {x : Unipotent k n} {μ : YoungDiagram}
    (hx : HasJordanType x μ) (h : nOf μ = n) :
    RepEquivalent (W := Module.Dual R (SpechtSubmodule (k := R) μ)) (gpTop R x) (spechtRepAt (k := R) h).dual := by
  unfold gpTop
  rw [gpDim_eq hx, cols_eq hx]
  clear hx x
  subst h
  exact ⟨LinearEquiv.ofBijective _ toDual_top_bijective, fun σ v =>
    toDual_rep σ (v : GP (nOf μ) R μ.colLen)⟩

/-- **The top degree of the ring of `x` is the Specht module of the type of `x`**, over every
non-zero commutative ring in which `n!` is a unit. -/
theorem gpTop_specht {R : Type} [CommRing R] [Nontrivial R] (hR : IsUnit (n.factorial : R))
    (μ : YoungDiagram) (h : nOf μ = n) (x : Unipotent k n) (hx : HasJordanType x μ) :
    RepEquivalent (W := SpechtSubmodule (k := R) μ) (gpTop R x) (spechtRepAt (k := R) h) := by
  obtain ⟨a, ha⟩ := gpTop_dual R hx h
  obtain ⟨b, hb⟩ := dual_specht hR h
  exact ⟨a.trans b, fun σ v => by rw [LinearEquiv.trans_apply, ha, hb]; rfl⟩

/-- **Springer's theorem for the Garsia–Procesi rings, over a coefficient ring**: `k` is any field
and `R` any non-zero commutative ring in which `n!` is a unit. For `x` of type `μ`, `d_x = n(μ)` and
the top degree of the ring of `x` is `S^μ`; the top degrees for `x` and `y` are isomorphic exactly
when `x` and `y` are conjugate; and every `S^μ` occurs. -/
theorem springer_gp_ring {R : Type} [CommRing R] [Nontrivial R] (hR : IsUnit (n.factorial : R)) :
    (∀ (μ : YoungDiagram) (h : n = nOf μ) (x : Unipotent k n),
        HasJordanType x μ → gpDim x = nStat μ ∧ IsoToSpecht (gpTop R x) μ h) ∧
    (∀ x y : Unipotent k n, RepEquivalent (gpTop R x) (gpTop R y) ↔ ∃ g, conjU g x = y) ∧
    (∀ (μ : YoungDiagram) (h : n = nOf μ), ∃ x : Unipotent k n, IsoToSpecht (gpTop R x) μ h) := by
  have h1 := gpTop_specht (k := k) hR
  refine ⟨fun μ h x hx => ⟨gpDim_eq hx, (isoToSpecht_iff _ h.symm).2 (h1 μ h.symm x hx)⟩,
    repEquivalent_iff_conj hR _ h1, fun μ h => ?_⟩
  obtain ⟨x, hx⟩ := exists_unipotent (k := k) (h.symm : μ.cells.card = n)
  exact ⟨x, (isoToSpecht_iff _ h.symm).2 (h1 μ h.symm x hx)⟩

end Unipotent

/-! ### Springer data -/

section Data

variable {k : Type} [Field k] {n : ℕ} (C : Type)

/-- Cohomological degree: the variables have degree `2`. -/
noncomputable def coh [CommRing C] (c : ℕ → ℕ) (i : ℕ) : Submodule C (GP n C c) :=
  if Even i then GP.deg C c (i / 2) else ⊥

lemma coh_two_mul [CommRing C] (c : ℕ → ℕ) (d : ℕ) : coh (n := n) C c (2 * d) = GP.deg C c d := by
  rw [coh, if_pos (even_two_mul d), Nat.mul_div_cancel_left d two_pos]

lemma finite_coh [CommRing C] {c : ℕ → ℕ} (hc : IsCols n c) (i : ℕ) :
    Module.Finite C (coh (n := n) C c i) := by
  by_cases h : Even i
  · rw [coh, if_pos h]; exact GP.finite_deg hc _
  · rw [coh, if_neg h]; infer_instance

/-- The action of `S_n` in one cohomological degree. -/
noncomputable def cohRep [CommRing C] (c : ℕ → ℕ) (i : ℕ) :
    Representation C (Perm (Fin n)) (coh (n := n) C c i) where
  toFun σ := (GP.rep C c σ).restrict fun x hx => by
    unfold coh at hx ⊢
    split_ifs at hx ⊢
    · exact GP.rep_mem_deg σ hx
    · rw [(Submodule.mem_bot C).1 hx, map_zero]; exact Submodule.zero_mem _
  map_one' := LinearMap.ext fun x => Subtype.ext (by
    rw [LinearMap.restrict_coe_apply, map_one]; rfl)
  map_mul' σ τ := LinearMap.ext fun x => Subtype.ext (by
    rw [LinearMap.restrict_coe_apply, map_mul]; rfl)

lemma cohRep_two_mul [CommRing C] (c : ℕ → ℕ) (d : ℕ) :
    RepEquivalent (cohRep (n := n) C c (2 * d)) (GP.repDeg C c d) :=
  ⟨LinearEquiv.ofEq _ _ (coh_two_mul C c d), fun _ _ => rfl⟩

lemma cohRep_congr [CommRing C] {c c' : ℕ → ℕ} (h : c = c') (i : ℕ) :
    RepEquivalent (cohRep (n := n) C c i) (cohRep C c' i) := by
  subst h
  exact ⟨LinearEquiv.refl C _, fun _ _ => rfl⟩

variable [IsAlgClosed k] [Field C] [IsAlgClosed C] [CharZero C]

/-- **The Springer data made of the Garsia–Procesi rings.** -/
noncomputable def gpData (ell : ℕ) (h1 : ell.Prime) (h2 : ringChar k ≠ ell) :
    SpringerData k n C where
  ell := ell
  ell_prime := h1
  ell_ne_char := h2
  dim := gpDim
  H x i := coh (n := n) C (cols x) i
  act x i := cohRep C (cols x) i
  fin x i := finite_coh C (isCols_cols x) i
  vanish x i hi := by
    have : coh (n := n) C (cols x) i = ⊥ := by
      unfold coh
      split_ifs with h
      · obtain ⟨m, rfl⟩ := h
        exact GP.deg_eq_bot (isCols_cols x) (show gpDim x < (m + m) / 2 by omega)
      · rfl
    rw [this]; infer_instance
  top_nontrivial x := by
    rw [coh_two_mul]
    haveI := GP.finite_deg (R := C) (isCols_cols x) (gpDim x)
    refine Submodule.nontrivial_iff_ne_bot.2 fun h0 => ?_
    have hp := GP.finrank_top_pos (R := C) (isCols_cols x)
    rw [show GP.deg C (cols x) (GP.top n (cols x)) = ⊥ from h0, finrank_bot] at hp
    exact lt_irrefl _ hp
  dim_conj g x := by rw [gpDim, cols_conj]; rfl
  conj g x i := cohRep_congr C (cols_conj g x).symm i
  dim_one := by
    rw [gpDim_eq (ty_spec _)]
    exact nStat_ty_one

/-- **Springer's theorem for `GL_n` for the Garsia–Procesi rings**: the clauses (ii), (iii) and (iv)
of Theorem 2.1 of Shoji's survey, with the Garsia–Procesi ring of the type of `x` for the
cohomology ring of the Springer fibre of `x`, and no counting hypothesis. -/
theorem springer_gp (ell : ℕ) (h1 : ell.Prime) (h2 : ringChar k ≠ ell) :
    SpringerThm21 (gpData (k := k) (n := n) C ell h1 h2) := by
  refine springerThm21_of_iso _ fun μ h x hx => (isoToSpecht_iff _ h.symm).2 ?_
  obtain ⟨a, ha⟩ := cohRep_two_mul (n := n) C (cols x) (gpDim x)
  obtain ⟨b, hb⟩ := gpTop_specht (R := C)
    (isUnit_iff_ne_zero.2 (Nat.cast_ne_zero.2 n.factorial_ne_zero)) μ h.symm x hx
  exact ⟨a.trans b, fun σ v => (congrArg b (ha σ v)).trans (hb σ (a v))⟩

/-- **The trace formula for these data**: a nilpotent `N` of the type of `x` over a field with `q`
elements fixes `∑_d dim H^{2d}_x q^d` complete flags. -/
theorem gpData_flagCount (ell : ℕ) (h1 : ell.Prime) (h2 : ringChar k ≠ ell) (x : Unipotent k n)
    {F : Type} [Field F] [Finite F] (N : End F (Fin n → F))
    (hN : ∀ j, finrank F (LinearMap.range (N ^ j)) = finrank k (LinearMap.range (nil x ^ j))) :
    flagCount N ⊤ (List.replicate n 1) =
      ∑ d ∈ Finset.range ((gpData (k := k) (n := n) C ell h1 h2).dim x + 1),
        finrank C ((gpData (k := k) (n := n) C ell h1 h2).H x (2 * d)) * Nat.card F ^ d := by
  obtain ⟨μ, hx⟩ := exists_hasJordanType x
  have hJ : JType N ⊤ μ.colLen := by
    refine (jType_iff_rank (by rw [finrank_fin_fun]; exact hx.1)).2 fun j => ?_
    have hle : ∑ i ∈ Finset.range j, μ.colLen i ≤ n := by
      rw [sum_colLen]; exact (Finset.card_filter_le _ _).trans (le_of_eq hx.1)
    have hj := hx.2 j
    change finrank k (LinearMap.range (nil x ^ j)) = _ at hj
    rw [hN j, hj, finrank_fin_fun]
    omega
  rw [flagCount_eq N C hx.1 (finrank_fin_fun F) hJ]
  show _ = ∑ d ∈ Finset.range (gpDim x + 1), finrank C (coh (n := n) C (cols x) (2 * d)) * _
  rw [gpDim_eq hx, cols_eq hx]
  exact Finset.sum_congr rfl fun d _ => by rw [coh_two_mul]

end Data

end QOU.Springer
