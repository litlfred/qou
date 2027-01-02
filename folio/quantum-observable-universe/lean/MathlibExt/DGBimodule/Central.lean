import MathlibExt.DGBimodule.Kill

/-!
# Central elements act in the same way on both sides of the cohomology of a rigid dualizing complex

`same_of_rigid`: if `X` is a rigid dualizing complex over `L` and `z` is a homogeneous central element of `L`, then
`z x - x z` is a coboundary for every cocycle `x` of `X` (Yekutieli–Zhang, Corollary 3.6).
-/

set_option autoImplicit false

open TensorProduct DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R S T : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [AddCommGroup G]
  [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T}

/-- `a` on the left and `b` on the right act in the same way on the cohomology. -/
def Same (Y : BiCpx 𝒮 𝒯) (a : S) (b : T) : Prop := ∀ y, Y.d y = 0 → ∃ w, diff Y a b y = Y.d w

theorem Same.iff {X Y : BiCpx 𝒮 𝒯} (h : BiCpx.QIso X Y) (a : S) (b : T) : Same X a b ↔ Same Y a b := by
  refine h.iff (p := fun X => Same X a b) fun X Y ρ hρ => ?_
  have e : ∀ x, ρ.f (diff X a b x) = diff Y a b (ρ.f x) := fun x => by
    rw [diff_apply, diff_apply, map_sub, ρ.left, ρ.right]
  constructor
  · intro H y hy
    obtain ⟨x, hx, z, rfl⟩ := hρ.surj y hy
    obtain ⟨w, hw⟩ := H x hx
    exact ⟨ρ.f w + diff Y a b z, by rw [map_add, map_add, ← e, hw, ρ.comm, diff_d]⟩
  · intro H x hx
    refine hρ.inj _ (by rw [diff_d, hx, map_zero]) ?_
    rw [e]; exact H _ (by rw [← ρ.comm, hx, map_zero])

/-- It is enough to look at homogeneous cocycles. -/
theorem same_of_homogeneous {Y : BiCpx 𝒮 𝒯} {a : S} {b : T}
    (h : ∀ i, ∀ y ∈ Y.gr i, Y.d y = 0 → ∃ w, diff Y a b y = Y.d w) : Same Y a b := fun y hy => by
  choose w hw using fun i => h i _ (proj_mem Y.internal i y) (BiCpx.proj_cocycle hy i)
  obtain ⟨s, hs⟩ := exists_sum Y.internal y
  exact ⟨∑ i ∈ s, w i, by
    rw [map_sum]; exact (congrArg _ hs).trans ((map_sum _ _ _).trans (Finset.sum_congr rfl fun i _ => hw i))⟩

/-- A central element of `S` acts on `I` like an element of `T`, up to an `S`-linear homotopy. -/
theorem exists_right {I : BiCpx 𝒮 𝒯} (h : I.DualLeft) {z : S} {g : G} (hz : z ∈ 𝒮 g) (hzc : ∀ a : S, z * a = a * z) :
    ∃ b ∈ 𝒯 g, ∃ ψ : I.X →ₗ[R] I.X, (∀ (a : S) x, ψ (a • x) = a • ψ x) ∧ Bideg (X := I) (Y := I) ψ (-1) g ∧
      ∀ x, diff I z b x = I.d (ψ x) + ψ (I.d x) := by
  obtain ⟨b, hb, -, ψ, h1, h2⟩ := h.surj 0 g
    { toFun := fun x => z • x, map_add' := smul_add z
      map_smul' := fun a x => by rw [RingHom.id_apply, smul_smul, hzc, mul_smul] }
    (fun p k x hx => by rw [add_zero, add_comm]; exact I.left_mem hz hx)
    fun x => by rw [Int.negOnePow_zero, one_smul]; exact I.d_left z x
  refine ⟨b, hb, ψ.restrictScalars R, fun a x => map_smul ψ a x, fun p k x hx => ?_, fun x => ?_⟩
  · have := h1 p k x hx
    rwa [zero_sub] at this
  · have := h2 x
    rw [Int.negOnePow_zero, one_smul] at this
    exact sub_eq_iff_eq_add'.2 this

section Rigid

variable {L : Type u} [Ring L] [Algebra R L] {𝓛 : G → Submodule R L}

theorem eps_add (p q : ℤ) : (eps (p + q) : R) = eps p * eps q := by
  rw [eps, eps, eps, Int.negOnePow_add, Units.val_mul, Int.cast_mul]

/-- The differential of `Hom (P, F ⊗ F)` on maps of degree `m`. -/
theorem homD_deg {P F : Bi 𝓛} {m : ℤ} {k : G} {φ : P.X →ₗ[R] SqX F}
    (h : ∀ j, ∀ x ∈ P.gr j, φ x ∈ sqGr F (j + (m, k))) : homD P F φ = sqD F ∘ₗ φ - (eps m : R) • φ ∘ₗ P.d := by
  refine hom_ext P.internal fun i x hx => ?_
  have h1 := P.d_mem (p := i.1) (g := i.2) hx
  rw [homD_apply, P.sgn_apply h1, map_smul, map_smul, sqSgn_apply (h _ _ h1)]
  change _ - (eps (i.1 + 1) : R) • (eps (i.1 + 1 + m) : R) • φ (P.d x) = _ - (eps m : R) • φ (P.d x)
  rw [smul_smul, eps_add (i.1 + 1) m, ← mul_assoc, eps_mul_self, one_mul]; rfl

/-- Left and right multiplication by a central element are homotopic on a projective resolution of `L`. -/
theorem exists_homotopy_resolution (hg : IsGradedAlg 𝓛) {P : Bi 𝓛} (hP : IsBimoduleResolution hg P) {z : L} {g : G}
    (hz : z ∈ 𝓛 g) (hzc : ∀ a : L, z * a = a * z) :
    ∃ η : P.X →ₗ[R] P.X, Bilin (X := P) (Y := P) η ∧ Bideg (X := P) (Y := P) η (-1) g ∧
      ∀ x, diff P z (op z) x = P.d (η x) + η (P.d x) := by
  obtain ⟨ρ, hρ⟩ := hP.exists_hom
  have h1 : Bilin (X := P) (Y := P) (diff P z (op z)) := by
    refine ⟨fun a x => ?_, fun a x => ?_⟩
    · rw [diff_apply, diff_apply, smul_sub, smul_smul, hzc, mul_smul, ← smul_comm a (op z)]
    · rw [diff_apply, diff_apply, smul_sub, smul_comm z a, smul_smul, smul_smul]
      refine congrArg (_ - · • x) (unop_injective ?_)
      exact (hzc (unop a)).symm
  obtain ⟨η, a1, a2, a3⟩ := hom_inj (P := P) (Y := P) (Y' := reg hg) (m := 0) (g := g) (φ := diff P z (op z))
    hg.internal (opGr_internal hg.internal) hP.projective.projective ⟨0, hP.nonpos⟩ hρ h1
    (fun p k x hx => by
      rw [add_zero, add_comm]; exact diff_mem (i := (p, k)) hz (show op z ∈ opGr 𝓛 g from hz) hx)
    (fun x => by rw [eps_zero, one_smul]; exact diff_d x)
    ⟨0, Bilin.zero, Bideg.zero _ _, fun x => by
      rw [diff_apply, map_sub, ρ.left, ρ.right, LinearMap.zero_apply, LinearMap.zero_apply, map_zero, smul_zero, add_zero]
      exact sub_eq_zero.2 (hzc _)⟩
  exact ⟨η, a1, by rwa [zero_sub] at a2, fun x => by rw [a3, eps_zero, one_smul]⟩

/-- **A central element acts in the same way on both sides of the cohomology of a rigid dualizing complex.** -/
theorem same_of_rigid (hg : IsGradedAlg 𝓛) {X : Bi 𝓛} (h : IsRigidDualizing hg X) {z : L} {g : G} (hz : z ∈ 𝓛 g)
    (hzc : ∀ a : L, z * a = a * z) : Same X z (op z) := by
  obtain ⟨⟨-, -, I, hI, hl, hr⟩, F, hFb, hFf, hFX, P, hP, hXP⟩ := h
  have hzc' : ∀ a : Lᵐᵒᵖ, op z * a = a * op z := fun a => unop_injective (hzc (unop a)).symm
  have hz' : op z ∈ opGr 𝓛 g := hz
  have hL := hg.internal
  have hL' := opGr_internal hg.internal
  obtain ⟨b, hb, ψ, a1, a2, a3⟩ := exists_right hl hz hzc
  obtain ⟨c, hc, ψ', b1, b2, b3⟩ := exists_right (I := I.swap) hr hz' hzc'
  have s1 : Same X z b := (Same.iff hI.qiso z b).2 fun y hy => ⟨ψ y, by rw [a3, hy, map_zero, add_zero]⟩
  have s2 : Same X.swap (op z) c := (Same.iff hI.qiso.swap (op z) c).2 fun y hy => ⟨ψ' y, by
    rw [b3, show I.swap.d y = 0 from hy, map_zero, add_zero]⟩
  have hPp := hP.projective.projective
  have hPb : P.BoundedAbove := ⟨0, hP.nonpos⟩
  have k1 : Kills P (ten F F hL) (tmap (X' := F) (Y' := F) (diff F z b) LinearMap.id) g :=
    kills_left hL hL' hPp hPb hFb hz hzc hb a1 a2 a3 (hFX.trans hI.qiso)
  haveI : Module.Flat R F.swap.X := hFf
  have k2' : Kills P.swap (ten F.swap F.swap hL') (tmap (X' := F.swap) (Y' := F.swap) (diff F.swap (op z) c) LinearMap.id) g :=
    kills_left (I := I.swap) hL' hL hPp.swap hPb hFb hz' hzc' hc b1 b2 b3 (hFX.trans hI.qiso).swap
  have k2 : Kills P (ten F F hL) (tmap (X' := F) (Y' := F) LinearMap.id (diff F.swap (op z) c)) g :=
    k2'.of_twist hL hL' fun w => LinearMap.congr_fun (ten_ext
      (f := twistMap F F ∘ₗ tmap (X' := F) (Y' := F) LinearMap.id (diff F.swap (op z) c))
      (g := tmap (X' := F.swap) (Y' := F.swap) (diff F.swap (op z) c) LinearMap.id ∘ₗ twistMap F F) fun x y => by
        change twistMap F F (tn x (diff F.swap (op z) c y)) = tmap _ _ (twistMap F F (tn x y))
        erw [twistMap_tn]; (try erw [twistMap_tn]); rw [map_add]
        exact congrArg (_ + tn (X := F.swap) (Y := F.swap) · (par F 1 x)) (diff_sgn (X := F.swap) hz' hc y)) w
  obtain ⟨η, c1, c2, c3⟩ := exists_homotopy_resolution hg hP hz hzc
  have s3 : Same (homOuter P F hL) c b := same_of_homogeneous fun i φ hφ hd => by
    obtain ⟨m, k⟩ := i
    obtain ⟨φ, hφ'⟩ := φ
    have h1 : OuterLinear P F φ := hφ.1
    have h2 : ∀ j, ∀ x ∈ P.gr j, φ x ∈ sqGr F (j + (m, k)) := hφ.2
    have h3 : ∀ x, sqD F (φ x) = (eps m : R) • φ (P.d x) := fun x => by
      have := LinearMap.congr_fun ((homD_deg h2).symm.trans (congrArg Subtype.val hd)) x
      exact sub_eq_zero.1 this
    have f1 : Bilin (X := P) (Y := ten F F hL) φ := ⟨h1.1, h1.2⟩
    have f2 : Bideg (X := P) (Y := ten F F hL) φ m k := fun p l x hx => h2 (p, l) x hx
    obtain ⟨(χ₁ : P.X →ₗ[R] SqX F), d1, d2, d3⟩ := k1 m k φ f1 f2 h3
    obtain ⟨(χ₂ : P.X →ₗ[R] SqX F), e1, e2, e3⟩ := k2 m k φ f1 f2 h3
    let χ₃ : P.X →ₗ[R] SqX F := (eps m : R) • φ ∘ₗ η
    have g1 : Bilin (X := P) (Y := ten F F hL) χ₃ := (f1.comp c1).smul _
    have g2 : Bideg (X := P) (Y := ten F F hL) χ₃ (m - 1) (k + g) := (f2.comp c2 (by ring) (add_comm _ _)).smul _
    let χ : P.X →ₗ[R] SqX F := χ₁ - χ₂ - χ₃
    have i1 : Bilin (X := P) (Y := ten F F hL) χ := (d1.sub e1).sub g1
    have i2 : Bideg (X := P) (Y := ten F F hL) χ (m - 1) (k + g) := (d2.sub e2).sub g2
    have i3 : χ ∈ homGr P F (m - 1, k + g) := ⟨⟨i1.left, i1.right⟩, fun j x hx => i2 j.1 j.2 x hx⟩
    refine ⟨⟨χ, Submodule.mem_iSup_of_mem _ i3⟩, Subtype.ext (LinearMap.ext fun x => ?_)⟩
    refine Eq.trans ?_ (LinearMap.congr_fun (homD_deg i3.2) x).symm
    change c • φ x - b • φ x = sqD F (χ₁ x - χ₂ x - (eps m : R) • φ (η x)) -
      (eps (m - 1) : R) • (χ₁ (P.d x) - χ₂ (P.d x) - (eps m : R) • φ (η (P.d x)))
    have j1 : outerL F z (φ x) - b • φ x = sqD F (χ₁ x) + (eps m : R) • χ₁ (P.d x) := by
      refine Eq.trans ?_ (d3 x)
      exact sq_ext (f := outerL F z - Algebra.lsmul R R (SqX F) b) (g := tmap (X' := F) (Y' := F) (diff F z b) LinearMap.id)
        (fun x y => (TensorProduct.sub_tmul _ _ _).symm) (φ x)
    have j2 : outerR F (op z) (φ x) - c • φ x = sqD F (χ₂ x) + (eps m : R) • χ₂ (P.d x) := by
      refine Eq.trans ?_ (e3 x)
      exact sq_ext (f := outerR F (op z) - Algebra.lsmul R R (SqX F) c)
        (g := tmap (X' := F) (Y' := F) LinearMap.id (diff F.swap (op z) c))
        (fun x y => (TensorProduct.tmul_sub _ _ _).symm) (φ x)
    have j3 : outerL F z (φ x) - outerR F (op z) (φ x) = φ (P.d (η x)) + φ (η (P.d x)) := by
      rw [← map_add, ← c3, diff_apply, map_sub, h1.1, h1.2]
    rw [map_sub, map_sub, map_smul, h3, eps_sq, eps_pred, neg_smul, sub_neg_eq_add, smul_sub, smul_sub, eps_sq]
    have : c • φ x - b • φ x = (outerL F z (φ x) - b • φ x) - (outerR F (op z) (φ x) - c • φ x) -
        (outerL F z (φ x) - outerR F (op z) (φ x)) := by abel
    rw [this, j1, j2, j3]; abel
  have s4 : Same X c b := (Same.iff hXP c b).2 s3
  intro x hx
  obtain ⟨w1, h1⟩ := s1 x hx
  obtain ⟨(w2 : X.X), h2⟩ := s2 x hx
  obtain ⟨w3, h3⟩ := s4 x hx
  refine ⟨w1 - w2 - w3, ?_⟩
  rw [map_sub, map_sub, ← h1, ← h3]
  rw [show X.d w2 = _ from h2.symm]
  change _ = z • x - b • x - ((op z • x : X.X) - (c • x : X.X)) - (c • x - b • x)
  rw [diff_apply]; abel

end Rigid

end MathlibExt.DGBimodule
