import Mathlib.Geometry.Manifold.GroupLieAlgebra
import QOU.Transcendental.MathlibExt.PrincipalBundle.SmoothSection

/-!
# Connections on a trivialised principal bundle

`π : P → M` is a principal bundle of class `C^n`, `n ≥ 1`, for the Lie group `G` with Lie algebra
`𝔤`, acting on the left. A connection is given by its form `ω`, a `𝔤`-valued `1`-form on `P` that
returns `ξ` on the vertical vector of `ξ ∈ 𝔤` and satisfies `(L_g)^* ω = Ad_g ω`
(`IsConnectionForm`). Forms are taken pointwise; their regularity is in
`ConnectionSmooth`.

* `pull ω s = s^* ω`: the `𝔤`-valued `1`-form on `M` given by a section `s`;
* `existsUnique_connection`: for a `C^n` section `s`, `ω ↦ s^* ω` is a bijection from the connection
  forms to the `𝔤`-valued `1`-forms on `M`;
* `pull_gauge`: `(g • s)^* ω = Ad_g (s^* ω) + dg · g⁻¹` for a differentiable `g : M → G`.

Archimedean step: T3 existsUnique_connection
-/

set_option autoImplicit false

namespace PrincipalBundle

open Set Topology Manifold

variable {EM HM M : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
  [TopologicalSpace HM] {IM : ModelWithCorners ℝ EM HM} [TopologicalSpace M] [ChartedSpace HM M]
  {EP HP P : Type*} [NormedAddCommGroup EP] [NormedSpace ℝ EP]
  [TopologicalSpace HP] {IP : ModelWithCorners ℝ EP HP} [TopologicalSpace P] [ChartedSpace HP P]
  {E H G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} [TopologicalSpace G] [ChartedSpace H G] [Group G]
  [MulAction G P] {n : ℕ∞}

variable (I) in
/-- The adjoint action of `g`: the derivative of `h ↦ g h g⁻¹` at `1`. -/
noncomputable def Ad (g : G) : GroupLieAlgebra I G →L[ℝ] GroupLieAlgebra I G :=
  mfderiv I I (fun h : G => g * h * g⁻¹) 1

variable (I) in
/-- `ζ ↦ ζ · g⁻¹`, from the tangent space at `g` to the Lie algebra. -/
noncomputable def divRight (g : G) : TangentSpace I g →L[ℝ] GroupLieAlgebra I G :=
  mfderiv I I (fun h : G => h * g⁻¹) g

variable (IP I) in
/-- `ω` is a connection form for the left action of `G` on `P`. -/
structure IsConnectionForm (ω : ∀ p : P, TangentSpace IP p →L[ℝ] GroupLieAlgebra I G) : Prop where
  /-- `ω` returns `ξ` on the vertical vector of `ξ`. -/
  vertical : ∀ (p : P) (ξ : GroupLieAlgebra I G),
    ω p (mfderiv I IP (fun g : G => g • p) 1 ξ) = ξ
  /-- `(L_g)^* ω = Ad_g ω`. -/
  equivariant : ∀ (g : G) (p : P) (w : TangentSpace IP p),
    ω (g • p) (mfderiv IP IP (fun q : P => g • q) p w) = Ad I g (ω p w)

variable (IM) in
/-- The form `s^* ω` on the base. -/
noncomputable def pull (ω : ∀ p : P, TangentSpace IP p →L[ℝ] GroupLieAlgebra I G) (s : M → P)
    (x : M) : TangentSpace IM x →L[ℝ] GroupLieAlgebra I G :=
  (ω (s x)).comp (mfderiv IM IP s x)

namespace IsSmoothPrincipalBundle

variable {π : P → M} (hπ : IsSmoothPrincipalBundle (G := G) IM IP I n π) (hn : 1 ≤ n)
include hπ hn

theorem mdiff_smul : MDifferentiable (I.prod IP) IP fun z : G × P => z.1 • z.2 :=
  hπ.contMDiff_smul.mdifferentiable (mod_cast hn)

theorem mdiff_smul_left (g : G) : MDifferentiable IP IP fun q : P => g • q := fun q =>
  (hπ.mdiff_smul hn (g, q)).comp q (mdifferentiableAt_const.prodMk mdifferentiableAt_id)

theorem mdiff_smul_right (p : P) : MDifferentiable I IP fun g : G => g • p := fun g =>
  (hπ.mdiff_smul hn (g, p)).comp g (mdifferentiableAt_id.prodMk mdifferentiableAt_const)

omit hπ in
theorem mdiff_mul_right [LieGroup I n G] (a : G) : MDifferentiable I I fun h : G => h * a :=
  (contMDiff_mul_right (I := I) (n := n) (a := a)).mdifferentiable (mod_cast hn)

omit hπ in
theorem mdiff_mul_left [LieGroup I n G] (a : G) : MDifferentiable I I fun h : G => a * h :=
  (contMDiff_mul_left (I := I) (n := n) (a := a)).mdifferentiable (mod_cast hn)

/-- The value of a connection form on the derivative of `(x, g) ↦ g • s x`. -/
theorem form_apply [LieGroup I n G] {ω : ∀ p : P, TangentSpace IP p →L[ℝ] GroupLieAlgebra I G}
    (hω : IsConnectionForm IP I ω) {s : M → P} (hs : MDifferentiable IM IP s) (x : M) (g : G)
    (v : TangentSpace IM x) (ζ : TangentSpace I g) :
    ω (g • s x) (mfderiv (IM.prod I) IP (fun z : M × G => z.2 • s z.1) (x, g) (v, ζ)) =
      Ad I g (pull IM ω s x v) + divRight I g ζ := by
  have d : MDifferentiableAt (IM.prod I) IP (fun z : M × G => z.2 • s z.1) (x, g) :=
    MDifferentiableAt.comp (x, g) (hπ.mdiff_smul hn (g, s x))
      (mdifferentiableAt_snd.prodMk ((hs x).comp (x, g) mdifferentiableAt_fst))
  have e1 : mfderiv IM IP (fun y => g • s y) x v =
      mfderiv IP IP (fun q : P => g • q) (s x) (mfderiv IM IP s x v) :=
    mfderiv_comp_apply (g := fun q : P => g • q) x (hπ.mdiff_smul_left hn g _) (hs x) v
  have e2 : mfderiv I IP (fun h : G => h • s x) g ζ =
      mfderiv I IP (fun h : G => h • (g • s x)) 1 (divRight I g ζ) := by
    have h1 : (fun h : G => h • s x) = (fun h : G => h • (g • s x)) ∘ fun h => h * g⁻¹ :=
      funext fun h => by simp [smul_smul]
    rw [h1]
    exact mfderiv_comp_apply_of_eq (g := fun h : G => h • (g • s x)) g
      (hπ.mdiff_smul_right hn _ 1) (mdiff_mul_right hn _ g) (mul_inv_cancel g) ζ
  rw [mfderiv_prod_eq_add_apply d]
  refine (map_add (ω (g • s x)) _ _).trans (congrArg₂ (· + ·) ?_ ?_)
  · exact (congrArg (ω (g • s x)) e1).trans (hω.equivariant g (s x) _)
  · exact (congrArg (ω (g • s x)) e2).trans (hω.vertical _ _)

/-- **Change of trivialisation**: `(g • s)^* ω = Ad_g (s^* ω) + dg · g⁻¹`. -/
theorem pull_gauge [LieGroup I n G] {ω : ∀ p : P, TangentSpace IP p →L[ℝ] GroupLieAlgebra I G}
    (hω : IsConnectionForm IP I ω) {s : M → P} (hs : MDifferentiable IM IP s) {g : M → G}
    (hg : MDifferentiable IM I g) (x : M) (v : TangentSpace IM x) :
    pull IM ω (fun y => g y • s y) x v =
      Ad I (g x) (pull IM ω s x v) + divRight I (g x) (mfderiv IM I g x v) := by
  have d : MDifferentiableAt (IM.prod I) IP (fun z : M × G => z.2 • s z.1) (x, g x) :=
    MDifferentiableAt.comp (x, g x) (hπ.mdiff_smul hn (g x, s x))
      (mdifferentiableAt_snd.prodMk ((hs x).comp (x, g x) mdifferentiableAt_fst))
  rw [← hπ.form_apply hn hω hs]
  refine congrArg (ω (g x • s x)) ?_
  refine (mfderiv_comp_apply (g := fun z : M × G => z.2 • s z.1) (f := fun y => (y, g y)) x d
    (mdifferentiableAt_id.prodMk (hg x)) v).trans ?_
  refine congrArg (mfderiv (IM.prod I) IP (fun z : M × G => z.2 • s z.1) (x, g x)) ?_
  change mfderiv IM (IM.prod I) (fun y => (id y, g y)) x v = _
  rw [mdifferentiableAt_id.mfderiv_prod (hg x), mfderiv_id]
  rfl

/-- **Connections in a trivialisation.** For a `C^n` section `s`, every `𝔤`-valued `1`-form on `M`
is `s^* ω` for exactly one connection form `ω`. -/
theorem existsUnique_connection [LieGroup I n G] {s : M → P} (hs : ContMDiff IM IP n s)
    (hs' : ∀ x, π (s x) = x) (A : ∀ x : M, TangentSpace IM x →L[ℝ] GroupLieAlgebra I G) :
    ∃! ω : ∀ p : P, TangentSpace IP p →L[ℝ] GroupLieAlgebra I G,
      IsConnectionForm IP I ω ∧ ∀ x, pull IM ω s x = A x := by
  have hn1 : (1 : WithTop ℕ∞) ≤ n := mod_cast hn
  have ds : MDifferentiable IM IP s := hs.mdifferentiable hn1
  obtain ⟨Φ, hΦ, hΦ'⟩ := hπ.exists_diffeomorph hs hs'
  have hΦf : ⇑Φ = fun z : M × G => z.2 • s z.1 := funext fun z => hΦ z.1 z.2
  have dΦ : MDifferentiable (IM.prod I) IP fun z : M × G => z.2 • s z.1 :=
    hΦf ▸ Φ.contMDiff.mdifferentiable hn1
  set ψ : P → M × G := ⇑Φ.symm with hψ
  have dψ : MDifferentiable IP (IM.prod I) ψ := Φ.symm.contMDiff.mdifferentiable hn1
  have hΦψ : ∀ p, (ψ p).2 • s (ψ p).1 = p := fun p =>
    (hΦ _ _).symm.trans (Φ.apply_symm_apply p)
  have hψΦ : ∀ x g, ψ (g • s x) = (x, g) := fun x g => by
    rw [← hΦ, hψ]; exact Φ.symm_apply_apply _
  have hψs : ∀ (k : G) (p : P), ψ (k • p) = ((ψ p).1, k * (ψ p).2) := fun k p => by
    conv_lhs => rw [← hΦψ p, smul_smul]
    exact hψΦ _ _
  let ω : ∀ p : P, TangentSpace IP p →L[ℝ] GroupLieAlgebra I G := fun p =>
    (((Ad I (ψ p).2).comp (A (ψ p).1)).comp (ContinuousLinearMap.fst ℝ EM E) +
      (divRight I (ψ p).2 : E →L[ℝ] E).comp (ContinuousLinearMap.snd ℝ EM E)).comp
        (mfderiv IP (IM.prod I) ψ p)
  -- the value of `ω`, from the two components of `dψ`
  have ωval : ∀ (p : P) (w : TangentSpace IP p) (x : M) (g : G) (v : EM) (ζ : E), ψ p = (x, g) →
      mfderiv IP (IM.prod I) ψ p w = (v, ζ) →
      ω p w = (Ad I g (A x v) + divRight I g ζ : E) := by
    intro p w x g v ζ hp hw
    change (Ad I (ψ p).2 (A (ψ p).1 (mfderiv IP (IM.prod I) ψ p w).1) +
      divRight I (ψ p).2 (mfderiv IP (IM.prod I) ψ p w).2 : E) = _
    rw [hw, hp]
  have Ad_one : ∀ ξ : GroupLieAlgebra I G, Ad I (1 : G) ξ = ξ := fun ξ => by
    have : (fun h : G => 1 * h * 1⁻¹) = id := funext fun h => by simp
    rw [Ad, this, mfderiv_id]; rfl
  have div_zero : ∀ g : G, divRight I g (0 : E) = (0 : E) := fun g => map_zero _
  have hω : IsConnectionForm IP I ω := by
    refine ⟨fun p ξ => ?_, fun k p w => ?_⟩
    · have e : ψ ∘ (fun h : G => h • p) = fun h => ((ψ p).1, h * (ψ p).2) :=
        funext fun h => hψs h p
      have h1 : mfderiv IP (IM.prod I) ψ ((1 : G) • p) (mfderiv I IP (fun h : G => h • p) 1 ξ) =
          ((0 : EM), (mfderiv I I (fun h : G => h * (ψ p).2) 1 ξ : E)) := by
        rw [← mfderiv_comp_apply (g := ψ) (1 : G) (dψ _) (hπ.mdiff_smul_right hn p 1), e,
          mdifferentiableAt_const.mfderiv_prod (mdiff_mul_right hn _ 1), mfderiv_const]
        rfl
      rw [one_smul] at h1
      refine (ωval p _ _ _ _ _ rfl h1).trans ?_
      have h2 : (divRight I (ψ p).2 (mfderiv I I (fun h : G => h * (ψ p).2) 1 ξ) : E) = ξ := by
        have e2 : (fun h : G => h * (ψ p).2⁻¹) ∘ (fun h => h * (ψ p).2) = id :=
          funext fun h => by simp
        refine (mfderiv_comp_apply_of_eq (g := fun h : G => h * (ψ p).2⁻¹)
          (f := fun h : G => h * (ψ p).2) (1 : G) (mdiff_mul_right hn _ (ψ p).2)
          (mdiff_mul_right hn _ 1) (one_mul _) ξ).symm.trans ?_
        rw [e2, mfderiv_id]; rfl
      have h3 : (Ad I (ψ p).2 (A (ψ p).1 (0 : EM)) : E) = 0 :=
        (congrArg (Ad I (ψ p).2) (map_zero (A (ψ p).1))).trans (map_zero (Ad I (ψ p).2))
      exact (congrArg₂ (fun a b : E => a + b) h3 h2).trans (zero_add _)
    · obtain ⟨⟨v, ζ⟩, hw⟩ : ∃ z : EM × E, mfderiv IP (IM.prod I) ψ p w = z := ⟨_, rfl⟩
      obtain ⟨⟨x, g⟩, hp⟩ : ∃ z : M × G, ψ p = z := ⟨_, rfl⟩
      have e : ψ ∘ (fun q : P => k • q) = (fun z : M × G => (z.1, k * z.2)) ∘ ψ :=
        funext fun q => hψs k q
      have dk : MDifferentiable (IM.prod I) (IM.prod I) fun z : M × G => (z.1, k * z.2) :=
        fun z => mdifferentiableAt_fst.prodMk
          ((mdiff_mul_left hn k z.2).comp z mdifferentiableAt_snd)
      have h0 : mfderiv (IM.prod I) (IM.prod I) (fun z : M × G => (z.1, k * z.2)) (x, g) (v, ζ) =
          (v, (mfderiv I I (fun h : G => k * h) g ζ : E)) := by
        change mfderiv (IM.prod I) (IM.prod I)
          (fun z : M × G => (z.1, ((fun h : G => k * h) ∘ Prod.snd) z)) (x, g) (v, ζ) = _
        rw [mdifferentiableAt_fst.mfderiv_prod
          ((mdiff_mul_left hn k g).comp (x, g) mdifferentiableAt_snd), mfderiv_fst]
        refine Prod.ext rfl ?_
        refine (mfderiv_comp_apply (g := fun h : G => k * h) (f := Prod.snd) (x, g)
          (mdiff_mul_left hn k g) mdifferentiableAt_snd (v, ζ)).trans ?_
        rw [mfderiv_snd]; rfl
      have h1 : mfderiv IP (IM.prod I) ψ (k • p) (mfderiv IP IP (fun q : P => k • q) p w) =
          (v, (mfderiv I I (fun h : G => k * h) g ζ : E)) := by
        rw [← mfderiv_comp_apply (g := ψ) p (dψ _) (hπ.mdiff_smul_left hn k p), e,
          mfderiv_comp_apply p (dk _) (dψ p), hw]
        rw [hp]; exact h0
      have hkp : ψ (k • p) = (x, k * g) := by rw [hψs, hp]
      rw [ωval _ _ _ _ _ _ hkp h1, ωval p w x g v ζ hp hw]
      have conj : ∀ a : G, MDifferentiable I I fun h : G => a * h * a⁻¹ := fun a h =>
        (mdiff_mul_right hn a⁻¹ (a * h)).comp h (mdiff_mul_left hn a h)
      have a1 : ∀ ξ : GroupLieAlgebra I G, Ad I (k * g) ξ = Ad I k (Ad I g ξ) := fun ξ => by
        have e3 : (fun h : G => k * g * h * (k * g)⁻¹) =
            (fun h => k * h * k⁻¹) ∘ fun h => g * h * g⁻¹ := funext fun h => by
          simp [mul_assoc]
        rw [Ad, e3]
        exact mfderiv_comp_apply_of_eq (g := fun h : G => k * h * k⁻¹) (1 : G) (conj k 1)
          (conj g 1) (by simp) ξ
      have a2 : (divRight I (k * g) (mfderiv I I (fun h : G => k * h) g ζ) : E) =
          Ad I k (divRight I g ζ) := by
        have l := mfderiv_comp_apply (I := I) (I' := I) (I'' := I)
          (g := fun h : G => h * (k * g)⁻¹) (f := fun h : G => k * h) g
          (mdiff_mul_right hn _ _) (mdiff_mul_left hn k g) ζ
        have r := mfderiv_comp_apply_of_eq (I := I) (I' := I) (I'' := I)
          (g := fun h : G => k * h * k⁻¹)
          (f := fun h : G => h * g⁻¹) g (conj k 1) (mdiff_mul_right hn _ g) (mul_inv_cancel g) ζ
        have e4 : (fun h : G => h * (k * g)⁻¹) ∘ (fun h => k * h) =
            (fun h => k * h * k⁻¹) ∘ fun h => h * g⁻¹ := funext fun h => by simp [mul_assoc]
        rw [e4] at l
        exact l.symm.trans r
      rw [a2]
      refine Eq.trans ?_ (map_add (Ad I k) _ _).symm
      exact congrArg (· + _) (a1 _)
  have hpull : ∀ x, pull IM ω s x = A x := fun x => by
    refine ContinuousLinearMap.ext fun v => ?_
    have hx : ψ (s x) = (x, 1) := by simpa using hψΦ x 1
    have e : ψ ∘ s = fun y => (id y, (1 : G)) := funext fun y => by simpa using hψΦ y 1
    have h1 : mfderiv IP (IM.prod I) ψ (s x) (mfderiv IM IP s x v) = ((v : EM), (0 : E)) := by
      rw [← mfderiv_comp_apply (g := ψ) x (dψ _) (ds x), e,
        mdifferentiableAt_id.mfderiv_prod mdifferentiableAt_const, mfderiv_id, mfderiv_const]
      rfl
    refine (ωval (s x) _ _ _ _ _ hx h1).trans ?_
    rw [div_zero, Ad_one]
    exact add_zero _
  refine ⟨ω, ⟨hω, hpull⟩, ?_⟩
  -- uniqueness: `dΦ` is onto
  rintro ω' ⟨hω', hpull'⟩
  funext p
  refine ContinuousLinearMap.ext fun w => ?_
  obtain ⟨⟨x, g⟩, hp⟩ : ∃ z : M × G, ψ p = z := ⟨_, rfl⟩
  obtain rfl : g • s x = p := by have := hΦψ p; rwa [hp] at this
  obtain ⟨⟨v, ζ⟩, hw⟩ : ∃ z : EM × E, mfderiv IP (IM.prod I) ψ (g • s x) w = z := ⟨_, rfl⟩
  have hw' : mfderiv (IM.prod I) IP (fun z : M × G => z.2 • s z.1) (x, g) (v, ζ) = w := by
    have h1 := mfderiv_comp_apply_of_eq (g := fun z : M × G => z.2 • s z.1) (f := ψ) (g • s x)
      (dΦ (x, g)) (dψ _) hp w
    have e : (fun z : M × G => z.2 • s z.1) ∘ ψ = id := funext hΦψ
    rw [e, mfderiv_id, hw] at h1
    exact h1.symm
  rw [← hw']
  rw [hπ.form_apply hn hω' ds, hπ.form_apply hn hω ds, hpull', hpull]

end IsSmoothPrincipalBundle

end PrincipalBundle
