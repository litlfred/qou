import CompactQuantumMetrics.BringCanonicalRing.Gluing

set_option autoImplicit false

/-!
# The canonical ring of Bring's curve

Let `k` be a commutative ring in which `10` is invertible. `CanonicalRing k` is the ring of the
pairs of sections of all symmetric powers of the differentials, one on the chart `x₄ = 1` and one
on the chart `x₃ = 1`, that agree on the overlap. These two charts cover the curve
(`coord_cube_mem`), so the part of degree `m` is the module of global sections of the `m`-th power
of the canonical sheaf.

`canonicalEquiv` is an isomorphism of this ring with `R = k[x₀, …, x₄] / (e₁, e₂, e₃)`, and
`mem_piece_iff_sections` says that it respects the degrees. The computation behind it is
`ovForm_gen`: on the overlap the generators of the differentials of the two charts differ by the
factor `-x₃/x₄`, so up to sign the canonical sheaf is `O(1)`.
-/

namespace QOU.BringCanonicalRing

open KaehlerDifferential MathlibExt.SymmetricDifferentials

/-! ### The differentials on the overlap -/

section Transition

variable {B : Type*} [CommRing B] {a b c u v : B}

theorem trans0 (h : IsPoint a b c u) (hu : u * v = 1) :
    a * -(v ^ 2 * m3 a b c) + v * m0 b c u = -u * m0 (b * v) (c * v) v := by
  have s := h.swap0
  simp only [m0, m3, vdm] at *
  linear_combination u * v ^ 3 * s - v * ((b - c) * (b - u) * (c - u)) * (u * v + 1) * hu -
    a * v ^ 2 * ((a - b) * (a - c) * (b - c)) * hu

theorem trans1 (h : IsPoint a b c u) (hu : u * v = 1) :
    b * -(v ^ 2 * m3 a b c) + v * m1 a c u = -u * m1 (a * v) (c * v) v := by
  have s := h.swap1
  simp only [m1, m3, vdm] at *
  linear_combination u * v ^ 3 * s + v * ((a - c) * (a - u) * (c - u)) * (u * v + 1) * hu -
    b * v ^ 2 * ((a - b) * (a - c) * (b - c)) * hu

theorem trans2 (h : IsPoint a b c u) (hu : u * v = 1) :
    c * -(v ^ 2 * m3 a b c) + v * m2 a b u = -u * m2 (a * v) (b * v) v := by
  have s := h.swap2
  simp only [m2, m3, vdm] at *
  linear_combination u * v ^ 3 * s - v * ((a - b) * (a - u) * (b - u)) * (u * v + 1) * hu -
    c * v ^ 2 * ((a - b) * (a - c) * (b - c)) * hu

theorem trans3 (hu : u * v = 1) :
    -(v ^ 2 * m3 a b c) = -u * m3 (a * v) (b * v) (c * v) := by
  simp only [m3, vdm]
  linear_combination -v ^ 2 * ((a - b) * (a - c) * (b - c)) * hu

variable {B' : Type*} [CommRing B'] (f : B →+* B')

theorem map_vdm : f (vdm a b c) = vdm (f a) (f b) (f c) := by simp only [vdm, map_mul, map_sub]
theorem map_m0 : f (m0 a b c) = m0 (f a) (f b) (f c) := map_vdm f
theorem map_m1 : f (m1 a b c) = m1 (f a) (f b) (f c) := (map_neg f _).trans (by rw [map_vdm]; rfl)
theorem map_m2 : f (m2 a b c) = m2 (f a) (f b) (f c) := map_vdm f
theorem map_m3 : f (m3 a b c) = m3 (f a) (f b) (f c) := (map_neg f _).trans (by rw [map_vdm]; rfl)

end Transition

section Overlap

variable (k : Type*) [CommRing k]

theorem exists_ovDer : ∃ d : Derivation k (Overlap k) (Overlap k),
    ∀ a, d (res₄ k a) = res₄ k (minorDer k a) := exists_locDer (Overlap k) (cx k 3) (minorDer k)

/-- The derivation with values the minors, on the overlap. -/
noncomputable def ovDer : Derivation k (Overlap k) (Overlap k) := (exists_ovDer k).choose

theorem ovDer_res₄ (a : Chart k) : ovDer k (res₄ k a) = res₄ k (minorDer k a) :=
  (exists_ovDer k).choose_spec a

/-- The coordinate of a differential on a chart with respect to the generator. -/
noncomputable def form : Ω[Chart k⁄k] →ₗ[Chart k] Chart k := (minorDer k).liftKaehlerDifferential

/-- The coordinate of a differential on the overlap with respect to the generator. -/
noncomputable def ovForm : Ω[Overlap k⁄k] →ₗ[Overlap k] Overlap k :=
  (ovDer k).liftKaehlerDifferential

theorem ovForm_D (b : Overlap k) : ovForm k (D k _ b) = ovDer k b :=
  Derivation.liftKaehlerDifferential_comp_D _ _

theorem ovForm_res₄ (ω : Ω[Chart k⁄k]) : ovForm k (omegaRes (res₄ k) ω) = res₄ k (form k ω) := by
  have hω : ω ∈ Submodule.span (Chart k) (Set.range (D k (Chart k))) := by
    rw [KaehlerDifferential.span_range_derivation]; trivial
  induction hω using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨a, rfl⟩ := hx
    rw [omegaRes_D, ovForm_D, ovDer_res₄, form, Derivation.liftKaehlerDifferential_comp_D]
  | zero => simp only [map_zero]
  | add x y _ _ hx hy => simp only [map_add, hx, hy]
  | smul a x _ hx =>
    rw [LinearMap.map_smulₛₗ, map_smul, map_smul, smul_eq_mul, smul_eq_mul, map_mul, hx]; rfl

theorem ovDer_inv₃ : ovDer k (inv₃ k) = -(inv₃ k ^ 2 * res₄ k (minor k 3)) := by
  have hu : res₄ k (cx k 3) * inv₃ k = 1 := mul_inv₃
  have h := congrArg (ovDer k) hu
  rw [Derivation.leibniz, Derivation.map_one_eq_zero, ovDer_res₄, minorDer_cx, smul_eq_mul,
    smul_eq_mul] at h
  linear_combination inv₃ k * h - ovDer k (inv₃ k) * hu

theorem res₃_minor (i : Fin 4) : ovDer k (res₃ k (cx k i)) =
    -res₄ k (cx k 3) * res₃ k (minor k i) := by
  have hu : res₄ k (cx k 3) * inv₃ k = 1 := mul_inv₃
  have hp : IsPoint (res₄ k (cx k 0)) (res₄ k (cx k 1)) (res₄ k (cx k 2)) (res₄ k (cx k 3)) :=
    (isPoint_cx k).map (res₄ k).toRingHom
  have r0 : res₃ k (cx k 0) = res₄ k (cx k 0) * inv₃ k := res₃_cx k 0
  have r1 : res₃ k (cx k 1) = res₄ k (cx k 1) * inv₃ k := res₃_cx k 1
  have r2 : res₃ k (cx k 2) = res₄ k (cx k 2) * inv₃ k := res₃_cx k 2
  have r3 : res₃ k (cx k 3) = inv₃ k := res₃_cx k 3
  have dv : ovDer k (inv₃ k) = -(inv₃ k ^ 2 * m3 (res₄ k (cx k 0)) (res₄ k (cx k 1))
      (res₄ k (cx k 2))) :=
    (ovDer_inv₃ k).trans (congrArg (fun z => -(_ * z)) (map_m3 (res₄ k).toRingHom))
  have d0 : ovDer k (res₄ k (cx k 0)) = m0 (res₄ k (cx k 1)) (res₄ k (cx k 2)) (res₄ k (cx k 3)) :=
    ((ovDer_res₄ k _).trans (congrArg _ (minorDer_cx 0))).trans (map_m0 (res₄ k).toRingHom)
  have d1 : ovDer k (res₄ k (cx k 1)) = m1 (res₄ k (cx k 0)) (res₄ k (cx k 2)) (res₄ k (cx k 3)) :=
    ((ovDer_res₄ k _).trans (congrArg _ (minorDer_cx 1))).trans (map_m1 (res₄ k).toRingHom)
  have d2 : ovDer k (res₄ k (cx k 2)) = m2 (res₄ k (cx k 0)) (res₄ k (cx k 1)) (res₄ k (cx k 3)) :=
    ((ovDer_res₄ k _).trans (congrArg _ (minorDer_cx 2))).trans (map_m2 (res₄ k).toRingHom)
  have t0 : res₃ k (minor k 0) = m0 (res₃ k (cx k 1)) (res₃ k (cx k 2)) (res₃ k (cx k 3)) :=
    map_m0 (res₃ k).toRingHom
  have t1 : res₃ k (minor k 1) = m1 (res₃ k (cx k 0)) (res₃ k (cx k 2)) (res₃ k (cx k 3)) :=
    map_m1 (res₃ k).toRingHom
  have t2 : res₃ k (minor k 2) = m2 (res₃ k (cx k 0)) (res₃ k (cx k 1)) (res₃ k (cx k 3)) :=
    map_m2 (res₃ k).toRingHom
  have t3 : res₃ k (minor k 3) = m3 (res₃ k (cx k 0)) (res₃ k (cx k 1)) (res₃ k (cx k 2)) :=
    map_m3 (res₃ k).toRingHom
  fin_cases i
  · change ovDer k (res₃ k (cx k 0)) = -res₄ k (cx k 3) * res₃ k (minor k 0)
    rw [t0, r0, r1, r2, r3, ← trans0 hp hu, ← dv, ← d0, Derivation.leibniz]; rfl
  · change ovDer k (res₃ k (cx k 1)) = -res₄ k (cx k 3) * res₃ k (minor k 1)
    rw [t1, r0, r1, r2, r3, ← trans1 hp hu, ← dv, ← d1, Derivation.leibniz]; rfl
  · change ovDer k (res₃ k (cx k 2)) = -res₄ k (cx k 3) * res₃ k (minor k 2)
    rw [t2, r0, r1, r2, r3, ← trans2 hp hu, ← dv, ← d2, Derivation.leibniz]; rfl
  · change ovDer k (res₃ k (cx k 3)) = -res₄ k (cx k 3) * res₃ k (minor k 3)
    rw [t3, r0, r1, r2, r3, ← trans3 hu, ← dv]

variable {k} {w : k} (hw : 10 * w = 1)
include hw

theorem form_gen' : form k (gen k w) = 1 := form_gen hw

/-- Every differential on a chart is its coordinate times the generator. -/
theorem form_smul (ω : Ω[Chart k⁄k]) : form k ω • gen k w = ω := by
  obtain ⟨f, rfl⟩ := (gen_bijective hw).2 ω
  change form k (f • gen k w) • gen k w = f • gen k w
  rw [map_smul, form_gen' hw, smul_eq_mul, mul_one]

theorem form_injective : Function.Injective (form k) := fun a b h => by
  rw [← form_smul hw a, h, form_smul hw]

/-- On the overlap the generator of the chart `x₃ = 1` is `-x₃/x₄` times that of the chart
`x₄ = 1`. -/
theorem ovForm_gen : ovForm k (omegaRes (res₃ k) (gen k w)) = -res₄ k (cx k 3) := by
  rw [gen]
  simp only [LinearMap.map_smulₛₗ, map_sum, omegaRes_D, map_smul, ovForm_D, res₃_minor,
    smul_eq_mul]
  have h : res₃ k (algebraMap k (Chart k) (w ^ 2 * 2)) *
      ∑ i, res₃ k (coef k i) * res₃ k (minor k i) = 1 := by
    simp only [← map_mul, ← map_sum]
    rw [sum_coef, fifty hw, map_one]
  calc _ = -res₄ k (cx k 3) * (res₃ k (algebraMap k (Chart k) (w ^ 2 * 2)) *
      ∑ i, res₃ k (coef k i) * res₃ k (minor k i)) := by
        rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum]
        exact Finset.sum_congr rfl fun i _ => by
          change res₃ k _ * (res₃ k _ * _) = _
          ring
    _ = _ := by rw [h, mul_one]

theorem ovForm_res₃ (ω : Ω[Chart k⁄k]) :
    ovForm k (omegaRes (res₃ k) ω) = -(res₄ k (cx k 3) * res₃ k (form k ω)) := by
  conv_lhs => rw [← form_smul hw ω]
  rw [LinearMap.map_smulₛₗ, map_smul, ovForm_gen hw, smul_eq_mul]
  change res₃ k (form k ω) * _ = _
  ring

theorem ovForm_one : ovForm k (omegaRes (res₄ k) (gen k w)) = 1 := by
  rw [ovForm_res₄, form_gen' hw, map_one]

theorem ovForm_smul (ω : Ω[Overlap k⁄k]) :
    ovForm k ω • omegaRes (res₄ k) (gen k w) = ω := by
  have key : ∀ a : Chart k, D k (Overlap k) (res₄ k a) =
      res₄ k (form k (D k _ a)) • omegaRes (res₄ k) (gen k w) := fun a => by
    rw [← omegaRes_D]
    conv_lhs => rw [← form_smul hw (D k _ a), LinearMap.map_smulₛₗ]
    rfl
  have hω : ω ∈ Submodule.span (Overlap k) (Set.range (D k (Overlap k))) := by
    rw [KaehlerDifferential.span_range_derivation]; trivial
  induction hω using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨b, rfl⟩ := hx
    obtain ⟨⟨a, y⟩, hy⟩ := IsLocalization.surj (Submonoid.powers (cx k 3)) b
    obtain ⟨z, hz⟩ := IsLocalization.map_units (Overlap k) y
    have h1 : b * res₄ k y = res₄ k a := hy
    have hz' : (z : Overlap k) = res₄ k y := hz
    have h2 := congrArg (D k (Overlap k)) h1
    rw [Derivation.leibniz, key, key] at h2
    have h3 := congrArg (ovForm k) h2
    simp only [map_add, map_smul, ovForm_one hw, smul_eq_mul, mul_one] at h3
    have h4 : (z : Overlap k) • (ovForm k (D k _ b) • omegaRes (res₄ k) (gen k w)) =
        (z : Overlap k) • D k _ b := by
      rw [hz', smul_smul, ← sub_eq_zero]
      have : res₄ k y * ovForm k (D k _ b) = res₄ k (form k (D k _ a)) -
          b * res₄ k (form k (D k _ (y : Chart k))) := by linear_combination h3
      rw [this, sub_smul, ← h2, mul_smul]
      abel
    exact MulAction.injective z h4
  | zero => rw [map_zero, zero_smul]
  | add x y _ _ hx hy => rw [map_add, add_smul, hx, hy]
  | smul a x _ hx => rw [map_smul, smul_eq_mul, mul_smul, hx]

theorem ovForm_injective : Function.Injective (ovForm k) := fun a b h => by
  rw [← ovForm_smul hw a, h, ovForm_smul hw]

/-! ### The canonical ring -/

omit hw in
variable (k) in
/-- **The canonical ring of Bring's curve**: the pairs of sections of all symmetric powers of the
differentials on the two charts that agree on the overlap. As the differentials are free of rank
one on each chart, the part of degree `m` is the module of global `m`-canonical forms. -/
noncomputable def CanonicalRing : Subalgebra k
    (SymmetricAlgebra (Chart k) (Ω[Chart k⁄k]) × SymmetricAlgebra (Chart k) (Ω[Chart k⁄k])) :=
  AlgHom.equalizer ((symRes (res₄ k)).comp (AlgHom.fst k _ _))
    ((symRes (res₃ k)).comp (AlgHom.snd k _ _))

/-- Sections on the chart `x₄ = 1` as polynomials. -/
noncomputable def sec₄ :
    SymmetricAlgebra (Chart k) (Ω[Chart k⁄k]) ≃ₐ[Chart k] Polynomial (Chart k) :=
  symEquiv (form k) (gen k w) (form_gen' hw) (form_injective hw)

/-- Sections on the chart `x₃ = 1` as polynomials, with the opposite generator. -/
noncomputable def sec₃ :
    SymmetricAlgebra (Chart k) (Ω[Chart k⁄k]) ≃ₐ[Chart k] Polynomial (Chart k) :=
  symEquiv (-form k) (-gen k w) (by rw [LinearMap.neg_apply, map_neg, neg_neg, form_gen' hw])
    (fun a b h => form_injective hw (neg_injective h))

theorem sec₃_ι (ω : Ω[Chart k⁄k]) : sec₃ hw (SymmetricAlgebra.ι (Chart k) _ ω) =
    Polynomial.C ((-form k) ω) * Polynomial.X := symEquiv_ι ..

/-- Sections on the overlap as polynomials. -/
noncomputable def ovSec :
    SymmetricAlgebra (Overlap k) (Ω[Overlap k⁄k]) ≃ₐ[Overlap k] Polynomial (Overlap k) :=
  symEquiv (ovForm k) (omegaRes (res₄ k) (gen k w)) (ovForm_one hw) (ovForm_injective hw)

theorem ovSec_res₄ (s : SymmetricAlgebra (Chart k) (Ω[Chart k⁄k])) :
    ovSec hw (symRes (res₄ k) s) = polyRes₄ k (sec₄ hw s) := by
  induction s using SymmetricAlgebra.induction with
  | algebraMap a =>
    rw [symRes_algebraMap, AlgEquiv.commutes, AlgEquiv.commutes]
    exact (polyRes₄_C k a).symm
  | ι ω =>
    rw [symRes_ι, ovSec, sec₄, symEquiv_ι, symEquiv_ι, map_mul, polyRes₄_C, polyRes₄_X,
      ovForm_res₄]
  | mul a b ha hb => simp only [map_mul, ha, hb]
  | add a b ha hb => simp only [map_add, ha, hb]

theorem ovSec_res₃ (s : SymmetricAlgebra (Chart k) (Ω[Chart k⁄k])) :
    ovSec hw (symRes (res₃ k) s) = polyRes₃ k (sec₃ hw s) := by
  induction s using SymmetricAlgebra.induction with
  | algebraMap a =>
    rw [symRes_algebraMap, AlgEquiv.commutes, AlgEquiv.commutes]
    exact (polyRes₃_C k a).symm
  | ι ω =>
    rw [symRes_ι, ovSec, sec₃_ι, symEquiv_ι, map_mul, polyRes₃_C, polyRes₃_X,
      ovForm_res₃ hw, LinearMap.neg_apply, map_neg, map_neg, map_neg, Polynomial.C_mul]
    ring
  | mul a b ha hb => simp only [map_mul, ha, hb]
  | add a b ha hb => simp only [map_add, ha, hb]

/-- An element of the coordinate ring as a pair of sections. -/
noncomputable def toSections : BringRing k →ₐ[k]
    SymmetricAlgebra (Chart k) (Ω[Chart k⁄k]) × SymmetricAlgebra (Chart k) (Ω[Chart k⁄k]) :=
  AlgHom.prod (((sec₄ hw).symm.toAlgHom.restrictScalars k).comp (chart₄ k))
    (((sec₃ hw).symm.toAlgHom.restrictScalars k).comp (chart₃ k))

theorem sec₄_toSections (r : BringRing k) : sec₄ hw (toSections hw r).1 = chart₄ k r :=
  (sec₄ hw).apply_symm_apply _
theorem sec₃_toSections (r : BringRing k) : sec₃ hw (toSections hw r).2 = chart₃ k r :=
  (sec₃ hw).apply_symm_apply _

theorem toSections_mem (r : BringRing k) : toSections hw r ∈ CanonicalRing k := by
  change symRes (res₄ k) (toSections hw r).1 = symRes (res₃ k) (toSections hw r).2
  apply (ovSec hw).injective
  rw [ovSec_res₄, ovSec_res₃, sec₄_toSections, sec₃_toSections, polyRes_chart]

theorem existsUnique_toSections {s} (hs : s ∈ CanonicalRing k) :
    ∃! r, toSections hw r = s := by
  have h : symRes (res₄ k) s.1 = symRes (res₃ k) s.2 := hs
  have h' := congrArg (ovSec hw) h
  rw [ovSec_res₄, ovSec_res₃] at h'
  obtain ⟨r, ⟨h1, h2⟩, hu⟩ := existsUnique_glue k h'
  refine ⟨r, Prod.ext ((sec₄ hw).injective ?_) ((sec₃ hw).injective ?_), fun t ht => hu t ?_⟩
  · rw [sec₄_toSections, h1]
  · rw [sec₃_toSections, h2]
  · have ht' : toSections hw t = s := ht
    exact ⟨by rw [← sec₄_toSections hw, ht'], by rw [← sec₃_toSections hw, ht']⟩

/-- **The canonical ring of Bring's curve is its homogeneous coordinate ring**, over every
commutative ring in which `10` is invertible. -/
noncomputable def canonicalEquiv : BringRing k ≃ₐ[k] CanonicalRing k :=
  AlgEquiv.ofBijective ((toSections hw).codRestrict _ (toSections_mem hw))
    ⟨fun a b h => (existsUnique_toSections hw (toSections_mem hw b)).unique
      (congrArg Subtype.val h) rfl,
      fun s => by
        obtain ⟨r, hr, -⟩ := existsUnique_toSections hw s.2
        exact ⟨r, Subtype.ext hr⟩⟩

/-- The five coordinates are canonical forms: on the chart `x₄ = 1` they are the generator times
the coordinates of the chart and `1`. -/
theorem canonicalEquiv_coord (i : Fin 5) : (canonicalEquiv hw (coord k i)).1.1 =
    SymmetricAlgebra.ι (Chart k) _ (![cx k 0, cx k 1, cx k 2, cx k 3, 1] i • gen k w) := by
  apply (sec₄ hw).injective
  refine (sec₄_toSections hw _).trans ?_
  rw [sec₄, symEquiv_ι, map_smul, form_gen' hw, chart₄_coord]
  fin_cases i <;> simp

omit hw in
/-- The value of an element at `x₄ = 1`. -/
theorem chart₄_eq :  ∃ e : BringRing k →+* Chart k,
    ∀ r, chart₄ k r = Polynomial.map e (scale k r) := by
  let e : BringRing k →ₐ[k] Chart k := lift ![cx k 0, cx k 1, cx k 2, cx k 3, 1]
    (isPoint_cx k).one (isPoint_cx k).two (isPoint_cx k).three
  have h : chart₄ k = (Polynomial.mapAlgHom e).comp (scale k) := by
    refine hom_ext (k := k) (B := Polynomial (Chart k)) (f := chart₄ k)
      (g := (Polynomial.mapAlgHom e).comp (scale k)) fun i => ?_
    change _ = Polynomial.map e.toRingHom (scale k (coord k i))
    rw [scale, lift_coord, Polynomial.map_mul, Polynomial.map_C, Polynomial.map_X, chart₄_coord]
    have : e.toRingHom (coord k i) = ![cx k 0, cx k 1, cx k 2, cx k 3, 1] i :=
      lift_coord _ _ _ _ i
    rw [this]
    fin_cases i <;> simp
  exact ⟨e.toRingHom, fun r => DFunLike.congr_fun h r⟩

omit hw in
/-- The value of an element at `x₃ = 1`. -/
theorem chart₃_eq :  ∃ e : BringRing k →+* Chart k,
    ∀ r, chart₃ k r = Polynomial.map e (scale k r) := by
  obtain ⟨p1, p2, p3⟩ := isPoint_cx k
  let e : BringRing k →ₐ[k] Chart k := lift ![cx k 0, cx k 1, cx k 2, 1, cx k 3]
    (by simp only [Matrix.cons_val]; linear_combination p1)
    (by simp only [Matrix.cons_val]; linear_combination p2)
    (by simp only [Matrix.cons_val]; linear_combination p3)
  have h : chart₃ k = (Polynomial.mapAlgHom e).comp (scale k) := by
    refine hom_ext (k := k) (B := Polynomial (Chart k)) (f := chart₃ k)
      (g := (Polynomial.mapAlgHom e).comp (scale k)) fun i => ?_
    change _ = Polynomial.map e.toRingHom (scale k (coord k i))
    rw [scale, lift_coord, Polynomial.map_mul, Polynomial.map_C, Polynomial.map_X, chart₃_coord]
    have : e.toRingHom (coord k i) = ![cx k 0, cx k 1, cx k 2, 1, cx k 3] i :=
      lift_coord _ _ _ _ i
    rw [this]
    fin_cases i <;> simp
  exact ⟨e.toRingHom, fun r => DFunLike.congr_fun h r⟩

/-- **The part of degree `m` is the module of `m`-canonical forms**: an element is homogeneous of
degree `m` exactly when its restrictions lie in the `m`-th symmetric power of the differentials. -/
theorem mem_piece_iff_sections (r : BringRing k) (m : ℕ) : r ∈ piece k m ↔
    (canonicalEquiv hw r).1.1 ∈ LinearMap.range (SymmetricAlgebra.ι (Chart k) (Ω[Chart k⁄k])) ^ m ∧
    (canonicalEquiv hw r).1.2 ∈
      LinearMap.range (SymmetricAlgebra.ι (Chart k) (Ω[Chart k⁄k])) ^ m := by
  obtain ⟨e₄, h₄⟩ := chart₄_eq (k := k)
  obtain ⟨e₃, h₃⟩ := chart₃_eq (k := k)
  have i₄ := mem_range_pow_iff (form k) (gen k w) (form_gen' hw) (form_injective hw) m
    (canonicalEquiv hw r).1.1
  have i₃ := mem_range_pow_iff (-form k) (-gen k w)
    (by rw [LinearMap.neg_apply, map_neg, neg_neg, form_gen' hw])
    (fun a b h => form_injective hw (neg_injective h)) m (canonicalEquiv hw r).1.2
  have j₄ : symEquiv (form k) (gen k w) (form_gen' hw) (form_injective hw)
    (canonicalEquiv hw r).1.1 = chart₄ k r := sec₄_toSections hw r
  have j₃ : symEquiv (-form k) (-gen k w) _ (fun a b h => form_injective hw (neg_injective h))
    (canonicalEquiv hw r).1.2 = chart₃ k r := sec₃_toSections hw r
  rw [i₄, i₃, j₄, j₃]
  constructor
  · intro h
    rw [mem_piece_iff] at h
    refine ⟨⟨e₄ r, ?_⟩, ⟨e₃ r, ?_⟩⟩
    · rw [h₄, h, Polynomial.map_mul, Polynomial.map_C, Polynomial.map_pow, Polynomial.map_X]
    · rw [h₃, h, Polynomial.map_mul, Polynomial.map_C, Polynomial.map_pow, Polynomial.map_X]
  · rintro ⟨⟨a, ha⟩, -⟩
    have key : r = (scale k r).coeff m := by
      apply chart₄_injective k
      have hm := mem_piece_iff.1 (coeff_scale_mem r m)
      rw [h₄ ((scale k r).coeff m), hm, Polynomial.map_mul, Polynomial.map_C, Polynomial.map_pow,
        Polynomial.map_X, ha]
      congr 2
      have := congrArg (Polynomial.coeff · m) ((h₄ r).symm.trans ha)
      simpa [Polynomial.coeff_map] using this.symm
    rw [key]; exact coeff_scale_mem r m

omit hw in
/-- The two charts cover the curve: the other three coordinates are nilpotent modulo `x₃`, `x₄`. -/
theorem coord_cube_mem (i : Fin 5) :
    coord k i ^ 3 ∈ Ideal.span {coord k 3, coord k 4} := by
  have h1 := rel_one (k := k)
  have h2 := rel_two (k := k)
  have h3 := rel_three (k := k)
  rw [Ideal.mem_span_pair]
  fin_cases i
  · refine ⟨-coord k 1 * coord k 2 - coord k 1 * coord k 4 - coord k 2 * coord k 4,
      -coord k 1 * coord k 2, ?_⟩
    change _ = coord k 0 ^ 3
    linear_combination -(coord k 0 ^ 2 * h1 - coord k 0 * h2 + h3)
  · refine ⟨-coord k 0 * coord k 2 - coord k 0 * coord k 4 - coord k 2 * coord k 4,
      -coord k 0 * coord k 2, ?_⟩
    change _ = coord k 1 ^ 3
    linear_combination -(coord k 1 ^ 2 * h1 - coord k 1 * h2 + h3)
  · refine ⟨-coord k 0 * coord k 1 - coord k 0 * coord k 4 - coord k 1 * coord k 4,
      -coord k 0 * coord k 1, ?_⟩
    change _ = coord k 2 ^ 3
    linear_combination -(coord k 2 ^ 2 * h1 - coord k 2 * h2 + h3)
  · exact ⟨coord k 3 ^ 2, 0, by change _ = coord k 3 ^ 3; ring⟩
  · exact ⟨0, coord k 4 ^ 2, by change _ = coord k 4 ^ 3; ring⟩

/-- **The canonical ring of Bring's curve.** If `10` is invertible in `k`, the differentials of the
chart `x₄ = 1` are free on one generator `η`, and there is an isomorphism of
`k[x₀, …, x₄] / (e₁, e₂, e₃)` with the ring of all pluricanonical forms. It sends the part of degree
`m` onto the `m`-canonical forms, and on the chart `x₄ = 1` it sends `x_i` to `x_i η` for `i < 4`
and `x₄` to `η`. -/
theorem exists_canonicalEquiv : ∃ (η : Ω[Chart k⁄k]) (e : BringRing k ≃ₐ[k] CanonicalRing k),
    (Function.Bijective fun f : Chart k => f • η) ∧
    (∀ i, (e (coord k i)).1.1 =
      SymmetricAlgebra.ι (Chart k) _ (![cx k 0, cx k 1, cx k 2, cx k 3, 1] i • η)) ∧
    ∀ r m, r ∈ piece k m ↔
      (e r).1.1 ∈ LinearMap.range (SymmetricAlgebra.ι (Chart k) (Ω[Chart k⁄k])) ^ m ∧
      (e r).1.2 ∈ LinearMap.range (SymmetricAlgebra.ι (Chart k) (Ω[Chart k⁄k])) ^ m :=
  ⟨gen k w, canonicalEquiv hw, gen_bijective hw, canonicalEquiv_coord hw,
    mem_piece_iff_sections hw⟩

end Overlap

end QOU.BringCanonicalRing
