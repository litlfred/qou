import MathlibExt.LieCohomology.PairCount

/-!
# Passing to the kernel of a trace

Let `L = K ⊕ P` be a symmetric pair and `τ : L → R` a linear form that vanishes on brackets and on
`K` and is preserved by the symmetries (`IsTraceForm`). Its kernel `L¹` contains `K` and is again a
symmetric pair, with `P¹ = P ∩ L¹` (`IsTraceForm.isSymmetricPair`).

Suppose that `z ∈ P` commutes with `K`, is fixed by the symmetries and has `τ z = 1`. Then
`P = R z ⊕ P¹`, and the line `R z` contributes one class in degree `0` and one in degree `1`:

  `Hⁿ(L, K; M) ≃ ∏_{p + q = n} (R z part in degree p) ⊗ H^q(L¹, K; M)`,

which is the sum of `Hⁿ(L¹, K; M)` and `Hⁿ⁻¹(L¹, K; M)`; see
`IsTraceForm.nonempty_relCohomology_equiv`, over any commutative ring.

The example to keep in mind is `L = ∏_v 𝔤𝔩_N(F_v)` over the infinite places of a number field, with
`τ` a multiple of the weighted sum of the real parts of the traces: `L¹` is the Lie algebra of the
elements with `∏_v |det g_v|_v = 1`.
-/

set_option autoImplicit false

namespace LieCohomology

universe u

variable {R : Type*} {L : Type u} [CommRing R] [LieRing L] [LieAlgebra R L] {G : Type*}

/-- A linear form that vanishes on brackets and on `K` and is preserved by the symmetries. -/
structure IsTraceForm (K : LieSubalgebra R L) (σ : G → L →ₗ⁅R⁆ L) (τ : L →ₗ[R] R) : Prop where
  map_lie : ∀ x y : L, τ ⁅x, y⁆ = 0
  map_K : ∀ x ∈ K, τ x = 0
  map_symm : ∀ g x, τ (σ g x) = τ x

namespace IsTraceForm

variable {K : LieSubalgebra R L} {σ : G → L →ₗ⁅R⁆ L} {τ : L →ₗ[R] R} (h : IsTraceForm K σ τ)
include h

/-- The kernel of the trace form, a Lie subalgebra. -/
def ker : LieSubalgebra R L where
  __ := LinearMap.ker τ
  lie_mem' _ _ := h.map_lie _ _

theorem mem_ker {x : L} : x ∈ h.ker ↔ τ x = 0 := Iff.rfl

/-- `K` as a subalgebra of the kernel. -/
def kerK : LieSubalgebra R h.ker := K.comap h.ker.incl

theorem mem_kerK {x : h.ker} : x ∈ h.kerK ↔ (x : L) ∈ K := Iff.rfl

/-- The intersection of `P` with the kernel. -/
def kerP (P : Submodule R L) : Submodule R h.ker := P.comap h.ker.toSubmodule.subtype

/-- The symmetries, restricted to the kernel. -/
def kerSymm (g : G) : h.ker →ₗ⁅R⁆ h.ker where
  toFun x := ⟨σ g x, (h.map_symm g x).trans x.2⟩
  map_add' _ _ := Subtype.ext ((σ g).map_add _ _)
  map_smul' _ _ := Subtype.ext ((σ g).map_smul _ _)
  map_lie' := Subtype.ext ((σ g).map_lie _ _)

theorem coe_kerSymm (g : G) (x : h.ker) : (h.kerSymm g x : L) = σ g x := rfl

omit h in
/-- The symmetries of a pair, restricted to the kernel of a trace form. -/
def kerSymmetries {M : Type*} [AddCommGroup M] [Module R M] [LieRingModule L M]
    {T : Symmetries R L M G} (h : IsTraceForm K T.onLie τ) : Symmetries R h.ker M G where
  onLie := h.kerSymm
  onMod := T.onMod
  compat g x m := T.compat g x m

omit h in
/-- **The kernel of a trace form is a symmetric pair.** -/
theorem isSymmetricPair {P : Submodule R L} {M : Type*} [AddCommGroup M] [Module R M]
    [LieRingModule L M] {T : Symmetries R L M G} (h : IsTraceForm K T.onLie τ)
    (hP : IsSymmetricPair K P T) : IsSymmetricPair h.kerK (h.kerP P) h.kerSymmetries where
  isCompl := by
    refine ⟨Submodule.disjoint_def.mpr fun x hx hx' => Subtype.ext
      (Submodule.disjoint_def.mp hP.isCompl.disjoint _ hx hx'),
      codisjoint_iff.mpr (eq_top_iff.mpr fun x _ => ?_)⟩
    have h₁ : τ (x - hP.proj x) = 0 := h.map_K _ (hP.sub_proj_mem _)
    have h₂ : τ (hP.proj x : L) = 0 := by
      rw [map_sub, sub_eq_zero] at h₁
      exact h₁.symm.trans x.2
    exact Submodule.mem_sup.mpr ⟨⟨_, h₁⟩, hP.sub_proj_mem _, ⟨_, h₂⟩, (hP.proj x).2,
      Subtype.ext (sub_add_cancel ..)⟩
  lie_KP x hx y hy := hP.lie_KP _ hx _ hy
  lie_PP x hx y hy := hP.lie_PP _ hx _ hy
  symm_K g x hx := hP.symm_K g _ hx
  symm_P g x hx := hP.symm_P g _ hx

variable {P : Submodule R L} {z : L} (hz : z ∈ P) (hτ : τ z = 1)

omit h in
include hτ in
/-- The line through `z`. -/
def lineEquiv : Submodule.span R {z} ≃ₗ[R] R where
  toFun x := τ x
  map_add' _ _ := map_add τ _ _
  map_smul' _ _ := map_smul τ _ _
  invFun c := ⟨c • z, Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self z)⟩
  left_inv x := by
    obtain ⟨x, hx⟩ := x
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hx
    refine Subtype.ext ?_
    change τ (c • z) • z = c • z
    rw [map_smul, hτ, smul_eq_mul, mul_one]
  right_inv c := by
    change τ (c • z) = c
    rw [map_smul, hτ, smul_eq_mul, mul_one]

include hz in
/-- `P = R z ⊕ P¹`. -/
def partEquiv : P ≃ₗ[R] Submodule.span R {z} × h.kerP P where
  toFun y := ((lineEquiv hτ).symm (τ y), ⟨⟨y - τ y • z, by
    rw [h.mem_ker, map_sub, map_smul, hτ, smul_eq_mul, mul_one, sub_self]⟩,
      P.sub_mem y.2 (P.smul_mem _ hz)⟩)
  map_add' x y := by
    refine Prod.ext (by simp) (Subtype.ext (Subtype.ext ?_))
    change (x : L) + y - τ (x + y) • z = x - τ x • z + (y - τ y • z)
    rw [map_add]; module
  map_smul' c x := by
    refine Prod.ext ?_ (Subtype.ext (Subtype.ext ?_))
    · change (lineEquiv hτ).symm (τ (c • (x : L))) = c • (lineEquiv hτ).symm (τ x)
      rw [map_smul, map_smul]
    change c • (x : L) - τ (c • x) • z = c • (x - τ x • z)
    rw [map_smul, smul_eq_mul]; module
  invFun w := ⟨w.1 + (w.2 : h.ker), P.add_mem
    ((Submodule.span_singleton_le_iff_mem z P).mpr hz w.1.2) w.2.2⟩
  left_inv y := Subtype.ext (add_sub_cancel (τ (y : L) • z) (y : L))
  right_inv w := by
    obtain ⟨x, y⟩ := w
    have hx : τ (x + (y : h.ker) : L) = τ x := by
      rw [map_add, (y : h.ker).2, add_zero]
    have hx' : τ (x : L) • z = x := congrArg Subtype.val ((lineEquiv hτ).symm_apply_apply x)
    refine Prod.ext (Subtype.ext ?_) (Subtype.ext (Subtype.ext ?_))
    · change τ (x + (y : h.ker) : L) • z = x
      rw [hx, hx']
    · change (x + (y : h.ker) : L) - τ (x + (y : h.ker) : L) • z = (y : h.ker)
      rw [hx, hx', add_sub_cancel_left]

theorem coe_partEquiv_snd (y : P) :
    (((h.partEquiv hz hτ y).2 : h.ker) : L) = y - τ y • z := rfl

/-- The derivations of `P` match those of `R z × P¹`. -/
theorem partEquiv_der {x : L} (hx : ⁅x, z⁆ = 0) (d : P →ₗ[R] P) (d' : h.kerP P →ₗ[R] h.kerP P)
    (h₁ : ∀ y : P, (d y : L) = ⁅x, (y : L)⁆)
    (h₂ : ∀ y : h.kerP P, ((d' y : h.ker) : L) = ⁅x, ((y : h.ker) : L)⁆) :
    (h.partEquiv hz hτ).toLinearMap ∘ₗ d =
      (0 : Submodule.span R {z} →ₗ[R] _).prodMap d' ∘ₗ (h.partEquiv hz hτ).toLinearMap := by
  refine LinearMap.ext fun y => ?_
  have h₃ : τ (d y) = 0 := by rw [h₁, h.map_lie]
  refine Prod.ext ?_ (Subtype.ext (Subtype.ext ?_))
  · change (lineEquiv hτ).symm (τ (d y)) = 0
    rw [h₃, map_zero]
  · change (d y : L) - τ (d y) • z = ((d' (h.partEquiv hz hτ y).2 : h.ker) : L)
    rw [h₃, zero_smul, sub_zero, h₁, h₂, coe_partEquiv_snd, lie_sub, lie_smul, hx, smul_zero,
      sub_zero]

/-- The symmetries of `P` match those of `R z × P¹`. -/
theorem partEquiv_symm {g : G} (hg : σ g z = z) (a : P →ₗ[R] P) (a' : h.kerP P →ₗ[R] h.kerP P)
    (h₁ : ∀ y : P, (a y : L) = σ g y)
    (h₂ : ∀ y : h.kerP P, ((a' y : h.ker) : L) = σ g ((y : h.ker) : L)) :
    (h.partEquiv hz hτ).toLinearMap ∘ₗ a =
      (LinearMap.id : Submodule.span R {z} →ₗ[R] _).prodMap a' ∘ₗ
        (h.partEquiv hz hτ).toLinearMap := by
  refine LinearMap.ext fun y => ?_
  have h₃ : τ (a y) = τ y := by rw [h₁, h.map_symm]
  refine Prod.ext ?_ (Subtype.ext (Subtype.ext ?_))
  · change (lineEquiv hτ).symm (τ (a y)) = (lineEquiv hτ).symm (τ y)
    rw [h₃]
  · change (a y : L) - τ (a y) • z = ((a' (h.partEquiv hz hτ y).2 : h.ker) : L)
    rw [h₃, h₂, h₁, coe_partEquiv_snd, LieHom.map_sub, LieHom.map_smul, hg]

variable {S : Type*} [CommRing S] [Algebra R S] (M : Type u) [AddCommGroup M] [Module R M]
variable [Module S M] [IsScalarTower R S M]

variable (S) in
include hz hτ in
/-- The invariant forms on `P` are those on `R z × P¹`. -/
theorem nonempty_invAlt_prod (hK : ∀ x ∈ K, ⁅x, z⁆ = 0) (hσ : ∀ g, σ g z = z)
    (hKP : ∀ x ∈ K, ∀ y ∈ P, ⁅x, y⁆ ∈ P) (hσP : ∀ g, ∀ y ∈ P, σ g y ∈ P) (n : ℕ) :
    Nonempty (invAlt S (pairDer K P) (pairSubst σ P) n M ≃ₗ[R]
      invAlt S (Set.image2 LinearMap.prodMap {(0 : Submodule.span R {z} →ₗ[R] _)}
          (pairDer h.kerK (h.kerP P)))
        (Set.image2 LinearMap.prodMap {(LinearMap.id : Submodule.span R {z} →ₗ[R] _)}
          (pairSubst h.kerSymm (h.kerP P))) n M) := by
  refine nonempty_invAlt_congr (h.partEquiv hz hτ) ?_ ?_ ?_ ?_ n
  · rintro _ ⟨_, rfl, d', ⟨x, hx, hd'⟩, rfl⟩
    let d : P →ₗ[R] P := (LieAlgebra.ad R L (x : L)).restrict (hKP _ hx)
    exact ⟨d, ⟨x, hx, fun _ => rfl⟩, h.partEquiv_der hz hτ (hK _ hx) d d' (fun _ => rfl)
      fun y => congrArg Subtype.val (hd' y)⟩
  · rintro d ⟨x, hx, hdx⟩
    let x' : h.ker := ⟨x, h.map_K x hx⟩
    let d' : h.kerP P →ₗ[R] h.kerP P :=
      (LieAlgebra.ad R h.ker x').restrict fun y hy => hKP _ hx _ hy
    exact ⟨_, ⟨0, rfl, d', ⟨x', hx, fun _ => rfl⟩, rfl⟩,
      h.partEquiv_der hz hτ (hK _ hx) d d' hdx fun _ => rfl⟩
  · rintro _ ⟨_, rfl, a', ⟨g, ha'⟩, rfl⟩
    let a : P →ₗ[R] P := (σ g : L →ₗ[R] L).restrict (hσP g)
    exact ⟨a, ⟨g, fun _ => rfl⟩, h.partEquiv_symm hz hτ (hσ g) a a' (fun _ => rfl)
      fun y => congrArg Subtype.val (ha' y)⟩
  · rintro a ⟨g, hag⟩
    let a' : h.kerP P →ₗ[R] h.kerP P :=
      (h.kerSymm g : h.ker →ₗ[R] h.ker).restrict fun y hy => hσP g _ hy
    exact ⟨_, ⟨LinearMap.id, rfl, a', ⟨g, fun _ => rfl⟩, rfl⟩,
      h.partEquiv_symm hz hτ (hσ g) a a' hag fun _ => rfl⟩

variable (S) in
include hz hτ in
/-- The invariant forms on `P` are those of the line `R z` with values in those on `P¹`. -/
theorem nonempty_invAlt_equiv (hK : ∀ x ∈ K, ⁅x, z⁆ = 0) (hσ : ∀ g, σ g z = z)
    (hone : ∃ g, ∀ x, σ g x = x)
    (hKP : ∀ x ∈ K, ∀ y ∈ P, ⁅x, y⁆ ∈ P) (hσP : ∀ g, ∀ y ∈ P, σ g y ∈ P) (n : ℕ) :
    Nonempty (invAlt S (pairDer K P) (pairSubst σ P) n M ≃ₗ[R]
      ((a : Finset.antidiagonal n) → Fin (PowerSeries.coeff a.1.1 (1 + PowerSeries.X)) →
        invAlt S (pairDer h.kerK (h.kerP P)) (pairSubst h.kerSymm (h.kerP P)) a.1.2 M)) := by
  obtain ⟨g₁, h₁⟩ := hone
  obtain ⟨e⟩ := h.nonempty_invAlt_prod hz hτ S M hK hσ hKP hσP n
  have e' := invAltKunneth (M := M) S (Set.mem_singleton (0 : Submodule.span R {z} →ₗ[R] _))
    (zero_mem_pairDer h.kerK (h.kerP P)) (Set.mem_singleton LinearMap.id)
    (id_mem_pairSubst (σ := h.kerSymm) (h.kerP P) fun x => Subtype.ext (h₁ x)) n
  have e'' : ∀ a : Finset.antidiagonal n, Nonempty _ := fun a =>
    hasCount_line (S := S) (N := a.1.1) (lineEquiv hτ) a.1.1 le_rfl
      (invAlt S (pairDer h.kerK (h.kerP P)) (pairSubst h.kerSymm (h.kerP P)) a.1.2 M)
  exact ⟨e.trans (e'.trans (LinearEquiv.piCongrRight fun a => (e'' a).some))⟩

omit h in
variable {M} in
include hz hτ in
/-- **The relative cohomology of `(L, K)` in terms of the kernel `L¹` of a trace form.** The
coefficients of `1 + X` are `1` in degrees `0` and `1` and `0` elsewhere, so the right hand side is
`Hⁿ(L¹, K; M) × Hⁿ⁻¹(L¹, K; M)`. -/
theorem nonempty_relCohomology_equiv [LieRingModule L M] [LieModule R L M] [LieModule.IsTrivial L M]
    {T : Symmetries R L M G} (h : IsTraceForm K T.onLie τ) (hP : IsSymmetricPair K P T)
    (hm : ∀ g m, T.onMod g m = m) (hK : ∀ x ∈ K, ⁅x, z⁆ = 0) (hσ : ∀ g, T.onLie g z = z)
    (hone : ∃ g, ∀ x, T.onLie g x = x) (n : ℕ) :
    Nonempty (relCohomology K T n ≃ₗ[R] ((a : Finset.antidiagonal n) →
      Fin (PowerSeries.coeff a.1.1 (1 + PowerSeries.X)) →
        relCohomology h.kerK h.kerSymmetries a.1.2)) := by
  have : LieModule.IsTrivial h.ker M := ⟨fun x m => trivial_lie_zero L M (x : L) m⟩
  obtain ⟨e⟩ := h.nonempty_invAlt_equiv hz hτ R M hK hσ hone hP.lie_KP hP.symm_P n
  exact ⟨(hP.relCohomologyEquivInvAlt R hm n).trans (e.trans (LinearEquiv.piCongrRight fun a =>
    LinearEquiv.piCongrRight fun _ =>
      ((h.isSymmetricPair hP).relCohomologyEquivInvAlt R hm a.1.2).symm))⟩

end IsTraceForm

end LieCohomology
