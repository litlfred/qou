import Mathlib.Geometry.Manifold.Complex
import Mathlib.RingTheory.Ideal.Quotient.Basic
import QOU.MathlibExt.FunctionFieldGenus.Valuations
import QOU.MathlibExt.BringGenus.WeierstrassPoints
import QOU.Transcendental.MathlibExt.CompactSurface.Orders

/-!
# The field of meromorphic functions on a Riemann surface

`Mero X` is the ring of meromorphic functions modulo those that vanish outside a discrete set. For
`X` connected it is a field, with the order `ord x` at each point. `regular F` is the
representative that is holomorphic where the order is not negative (`regular_spec`).

Archimedean step: T3 regular_spec
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

universe u

open Set Filter Topology
open scoped Manifold ContDiff

namespace CompactSurface

variable (X : Type u) [TopologicalSpace X] [ChartedSpace ℂ X]

/-- The meromorphic functions on `X`. A function has arbitrary values at its poles. -/
def merFun : Subalgebra ℂ (X → ℂ) where
  carrier := {f | ∀ x, MerAt (chartAt ℂ x) f x}
  mul_mem' := fun hf hg x => (hf x).mul (hg x)
  add_mem' := fun hf hg x => (hf x).add (hg x)
  algebraMap_mem' := fun c _ => MeromorphicAt.const c _

/-- The functions that vanish outside a discrete set. -/
def nullIdeal : Ideal (merFun X) where
  carrier := {f | ∀ x, ∀ᶠ y in 𝓝[≠] x, (f : X → ℂ) y = 0}
  zero_mem' := fun _ => Eventually.of_forall fun _ => rfl
  add_mem' := fun {f g} hf hg x => by
    filter_upwards [hf x, hg x] with y h1 h2
    change (f : X → ℂ) y + (g : X → ℂ) y = 0
    rw [h1, h2, add_zero]
  smul_mem' := fun c f hf x => by
    filter_upwards [hf x] with y h1
    change (c : X → ℂ) y * (f : X → ℂ) y = 0
    rw [h1, mul_zero]

variable {X}

/-- A meromorphic function that vanishes near one point vanishes. -/
theorem mem_nullIdeal [T1Space X] [PreconnectedSpace X] {f : merFun X} {x₀ : X}
    (h : ∀ᶠ y in 𝓝[≠] x₀, (f : X → ℂ) y = 0) : f ∈ nullIdeal X := by
  set S : Set X := {x | ∀ᶠ y in 𝓝[≠] x, (f : X → ℂ) y = 0} with hS
  have spread : ∀ {x : X} {p : X → Prop}, (∀ᶠ y in 𝓝[≠] x, p y) →
      ∀ᶠ y in 𝓝 x, y ≠ x → ∀ᶠ z in 𝓝[≠] y, p z := fun {x p} hp => by
    have h1 := eventually_nhdsWithin_iff.1 (eventually_eventually_nhdsWithin.2 hp)
    filter_upwards [h1] with y hy hne
    have h2 := hy hne
    have h3 : ({x}ᶜ : Set X) ∈ 𝓝 y := isOpen_compl_singleton.mem_nhds hne
    rw [nhdsWithin_eq_nhds.2 h3] at h2
    exact h2.filter_mono nhdsWithin_le_nhds
  have hopen : IsOpen S := isOpen_iff_mem_nhds.2 fun x hx => by
    filter_upwards [spread hx] with y hy
    rcases eq_or_ne y x with rfl | hne
    · exact hx
    · exact hy hne
  have hclosed : IsClosed S := ⟨isOpen_iff_mem_nhds.2 fun x hx => by
    have h1 : ∀ᶠ y in 𝓝[≠] x, (f : X → ℂ) y ≠ 0 := by
      refine (eventually_coordinate (mem_chart_source ℂ x)).1 ?_
      refine (f.2 x).eventually_eq_zero_or_eventually_ne_zero.resolve_left fun h => hx ?_
      exact (eventually_coordinate (mem_chart_source ℂ x)).1 h
    filter_upwards [spread h1] with y hy
    rcases eq_or_ne y x with rfl | hne
    · exact hx
    · intro hyS
      haveI := neBot_punctured y
      obtain ⟨z, h2, h3⟩ := ((hy hne).and hyS).exists
      exact h2 h3⟩
  have : S = univ := IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨x₀, h⟩
  exact fun x => show x ∈ S by rw [this]; exact mem_univ x

/-- The pointwise inverse. -/
noncomputable def merInv (f : merFun X) : merFun X := ⟨fun x => ((f : X → ℂ) x)⁻¹, fun x =>
  (f.2 x).inv⟩

/-- A nonzero meromorphic function is nonzero outside a discrete set. -/
theorem eventually_ne_zero [T1Space X] [PreconnectedSpace X] {f : merFun X}
    (h : f ∉ nullIdeal X) (x : X) : ∀ᶠ y in 𝓝[≠] x, (f : X → ℂ) y ≠ 0 := by
  refine (eventually_coordinate (mem_chart_source ℂ x)).1 ?_
  refine (f.2 x).eventually_eq_zero_or_eventually_ne_zero.resolve_left fun h' => h ?_
  exact mem_nullIdeal ((eventually_coordinate (mem_chart_source ℂ x)).1 h')

instance nullIdeal_isMaximal [T1Space X] [PreconnectedSpace X] [Nonempty X] :
    (nullIdeal X).IsMaximal := by
  refine Ideal.isMaximal_iff.2 ⟨fun h => ?_, fun J f hJ hf hfJ => ?_⟩
  · obtain ⟨x⟩ := ‹Nonempty X›
    haveI := neBot_punctured x
    obtain ⟨y, hy⟩ := (h x).exists
    exact one_ne_zero hy
  · have h1 : f * merInv f - 1 ∈ nullIdeal X := fun x => by
      filter_upwards [eventually_ne_zero hf x] with y hy
      change (f : X → ℂ) y * ((f : X → ℂ) y)⁻¹ - 1 = 0
      rw [mul_inv_cancel₀ hy, sub_self]
    have h2 := J.sub_mem (J.mul_mem_right (merInv f) hfJ) (hJ h1)
    rwa [sub_sub_cancel] at h2

variable (X) in
/-- **The field of meromorphic functions.** -/
def Mero : Type u := merFun X ⧸ nullIdeal X

section field

variable [T1Space X] [PreconnectedSpace X] [Nonempty X]

noncomputable instance : Field (Mero X) := Ideal.Quotient.field (nullIdeal X)

noncomputable instance : Algebra ℂ (Mero X) :=
  inferInstanceAs (Algebra ℂ (merFun X ⧸ nullIdeal X))

/-- The class of a function. -/
noncomputable def mk : merFun X →ₐ[ℂ] Mero X := Ideal.Quotient.mkₐ ℂ (nullIdeal X)

theorem mk_surjective : Function.Surjective (mk (X := X)) := Ideal.Quotient.mk_surjective

theorem mk_eq_zero {f : merFun X} : mk f = 0 ↔ f ∈ nullIdeal X := Ideal.Quotient.eq_zero_iff_mem

theorem mk_eq {f g : merFun X} :
    mk f = mk g ↔ ∀ x, ∀ᶠ y in 𝓝[≠] x, (f : X → ℂ) y = (g : X → ℂ) y := by
  refine (Ideal.Quotient.eq (I := nullIdeal X)).trans ?_
  refine forall_congr' fun x => eventually_congr (Eventually.of_forall fun y => ?_)
  exact sub_eq_zero

end field

theorem ordAt_congr {f g : X → ℂ} {x : X} (h : ∀ᶠ y in 𝓝[≠] x, f y = g y) :
    ordAt (chartAt ℂ x) f x = ordAt (chartAt ℂ x) g x :=
  meromorphicOrderAt_congr ((eventually_coordinate (mem_chart_source ℂ x)).2 h)

/-- **The order at `x`**, with the value `0` at `0`. -/
noncomputable def ord (x : X) (F : Mero X) : ℤ :=
  Quotient.liftOn' F (fun f => (ordAt (chartAt ℂ x) f x).untop₀) fun f g h => by
    have h1 : f - g ∈ nullIdeal X := (Submodule.quotientRel_def _).1 h
    have h2 := ordAt_congr (f := f) (g := g) (x := x) ((h1 x).mono fun y => sub_eq_zero.1)
    change (ordAt (chartAt ℂ x) f x).untop₀ = (ordAt (chartAt ℂ x) g x).untop₀
    rw [h2]

section connected

variable [T1Space X] [PreconnectedSpace X] [Nonempty X]

theorem ord_mk (x : X) (f : merFun X) : ord x (mk f) = (ordAt (chartAt ℂ x) f x).untop₀ := rfl

theorem ordAt_ne_top {f : merFun X} (h : f ∉ nullIdeal X) (x : X) :
    ordAt (chartAt ℂ x) f x ≠ ⊤ := by
  rw [ordAt, Ne, meromorphicOrderAt_eq_top_iff, eventually_coordinate (mem_chart_source ℂ x)
    (p := fun y => (f : X → ℂ) y = 0)]
  exact fun h' => h (mem_nullIdeal h')

theorem coe_ord {f : merFun X} (h : mk f ≠ 0) (x : X) :
    ordAt (chartAt ℂ x) f x = (ord x (mk f) : ℤ) := by
  rw [ord_mk, WithTop.coe_untop₀_of_ne_top (ordAt_ne_top (fun h' => h (mk_eq_zero.2 h')) x)]

theorem ord_zero (x : X) : ord x (0 : Mero X) = 0 := by
  have h : ordAt (chartAt ℂ x) ((0 : merFun X) : X → ℂ) x = ⊤ :=
    meromorphicOrderAt_eq_top_iff.2 (Eventually.of_forall fun _ => rfl)
  change (ordAt (chartAt ℂ x) ((0 : merFun X) : X → ℂ) x).untop₀ = 0
  rw [h]; rfl

theorem ord_mul (x : X) {F G : Mero X} (hF : F ≠ 0) (hG : G ≠ 0) :
    ord x (F * G) = ord x F + ord x G := by
  obtain ⟨f, rfl⟩ := mk_surjective F
  obtain ⟨g, rfl⟩ := mk_surjective G
  have h1 : ordAt (chartAt ℂ x) (f * g : merFun X) x = _ + _ :=
    meromorphicOrderAt_mul (f.2 x) (g.2 x)
  have h2 : mk (f * g) ≠ 0 := by rw [map_mul]; exact mul_ne_zero hF hG
  have h3 : ordAt (chartAt ℂ x) (f * g : merFun X) x =
      ordAt (chartAt ℂ x) f x + ordAt (chartAt ℂ x) g x := h1
  rw [coe_ord h2, coe_ord hF, coe_ord hG] at h3
  rw [← map_mul]
  exact_mod_cast h3

theorem ord_add (x : X) {F G : Mero X} (hF : F ≠ 0) (hG : G ≠ 0) (hFG : F + G ≠ 0) :
    min (ord x F) (ord x G) ≤ ord x (F + G) := by
  obtain ⟨f, rfl⟩ := mk_surjective F
  obtain ⟨g, rfl⟩ := mk_surjective G
  have h1 : min (ordAt (chartAt ℂ x) f x) (ordAt (chartAt ℂ x) g x) ≤
      ordAt (chartAt ℂ x) (f + g : merFun X) x := meromorphicOrderAt_add (f.2 x) (g.2 x)
  have h2 : mk (f + g) ≠ 0 := by rw [map_add]; exact hFG
  rw [coe_ord h2, coe_ord hF, coe_ord hG] at h1
  rw [← map_add]
  exact_mod_cast h1

theorem ord_algebraMap (x : X) {c : ℂ} (hc : c ≠ 0) : ord x (algebraMap ℂ (Mero X) c) = 0 := by
  have h : ordAt (chartAt ℂ x) ((algebraMap ℂ (merFun X) c : merFun X) : X → ℂ) x = 0 := by
    refine (AnalyticAt.meromorphicOrderAt_eq (analyticAt_const (v := c))).trans ?_
    rw [analyticAt_const.analyticOrderAt_eq_zero.2 hc]; rfl
  change (ordAt (chartAt ℂ x) ((algebraMap ℂ (merFun X) c : merFun X) : X → ℂ) x).untop₀ = 0
  rw [h]; rfl

/-- The local behaviour of a class. -/
theorem ordAt_eq_of_mk {f : merFun X} {F : Mero X} (h : mk f = F) (hF : F ≠ 0) (x : X) :
    ordAt (chartAt ℂ x) f x = (ord x F : ℤ) := by subst h; exact coe_ord hF x

/-- A representative. -/
noncomputable def rep (F : Mero X) : merFun X := Quotient.out F

theorem mk_rep (F : Mero X) : mk (rep F) = F := Quotient.out_eq F

/-- A representative that is holomorphic where the order is not negative. -/
noncomputable def regular (F : Mero X) (y : X) : ℂ :=
  if 0 ≤ ord y F then toMeromorphicNFAt (fun w => (rep F : X → ℂ) ((chartAt ℂ y).symm w))
    (chartAt ℂ y y) (chartAt ℂ y y) else 0

theorem regular_eq {F : Mero X} {x : X} (h : ord x F < 0) : regular F x = 0 :=
  if_neg (not_le.2 h)

theorem analyticAt_ext {g h : ℂ → ℂ} {z : ℂ} (hh : AnalyticAt ℂ h z)
    (hgh : ∀ᶠ w in 𝓝 z, g w = h w) :
    AnalyticAt ℂ g z := hh.congr (hgh.mono fun _ h => h.symm)

/-- If the order is not negative, the function extends analytically. -/
theorem exists_analytic {f : merFun X} {x : X} (h : 0 ≤ ord x (mk f)) :
    ∃ h : ℂ → ℂ, AnalyticAt ℂ h (chartAt ℂ x x) ∧
      ∀ᶠ w in 𝓝[≠] (chartAt ℂ x x), (f : X → ℂ) ((chartAt ℂ x).symm w) = h w := by
  rcases eq_or_ne (mk f) 0 with h0 | h0
  · refine ⟨fun _ => 0, analyticAt_const, ?_⟩
    exact (eventually_coordinate (mem_chart_source ℂ x)).2 (mk_eq_zero.1 h0 x)
  · obtain ⟨g, hg, -, hgf⟩ := (meromorphicOrderAt_eq_int_iff (f.2 x)).1 (coe_ord h0 x)
    obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le h
    refine ⟨fun w => (w - chartAt ℂ x x) ^ n * g w,
      ((analyticAt_id.sub analyticAt_const).pow n).mul hg, ?_⟩
    filter_upwards [hgf] with w hw
    rw [hw, hn, zpow_natCast, smul_eq_mul]

theorem regular_of_tendsto {F : Mero X} {y : X} {c : ℂ}
    (h : Tendsto (rep F : X → ℂ) (𝓝[≠] y) (𝓝 c)) :
    0 ≤ ord y F ∧ regular F y = c := by
  set f := rep F with hf
  have hF : mk f = F := mk_rep F
  have h0 : 0 ≤ ord y F := by
    rcases eq_or_ne F 0 with h0 | h0
    · rw [h0, ord_zero]
    · have h1 := (tendsto_nhds_iff_meromorphicOrderAt_nonneg (f.2 y)).1
        ⟨c, h.comp (tendsto_coordinate_symm (mem_chart_source ℂ y))⟩
      have h2 := ordAt_eq_of_mk hF h0 y
      rw [ordAt] at h2
      rw [h2] at h1
      exact_mod_cast h1
  have h1 := h.comp (tendsto_coordinate_symm (mem_chart_source ℂ y))
  refine ⟨h0, ?_⟩
  rw [regular, if_pos h0]
  exact tendsto_nhds_unique (tendsto_normalForm (f.2 y)
    ((tendsto_nhds_iff_meromorphicOrderAt_nonneg (f.2 y)).1 ⟨c, h1⟩)) h1

/-- **The regular representative**: near every point it equals the given function outside the point,
and it is holomorphic where the order is not negative. -/
theorem regular_spec (F : Mero X) {f : merFun X} (hf : mk f = F) (x : X) :
    (∀ᶠ y in 𝓝[≠] x, regular F y = (f : X → ℂ) y) ∧
      (0 ≤ ord x F → AnalyticAt ℂ (fun w => regular F ((chartAt ℂ x).symm w)) (chartAt ℂ x x)) := by
  set f₀ := rep F with hf₀
  have hF : mk f₀ = F := mk_rep F
  have hff : ∀ x, ∀ᶠ y in 𝓝[≠] x, (f₀ : X → ℂ) y = (f : X → ℂ) y := mk_eq.1 (hF.trans hf.symm)
  set e := chartAt ℂ x with he
  have hx : x ∈ e.source := mem_chart_source ℂ x
  -- limits in the coordinate `e`
  have key : ∀ w ∈ e.target, ∀ c, Tendsto (fun w => (f₀ : X → ℂ) (e.symm w)) (𝓝[≠] w) (𝓝 c) →
      regular F (e.symm w) = c := fun w hw c h => by
    have hs := e.map_target hw
    refine (regular_of_tendsto ?_).2
    have h1 : Tendsto e (𝓝[≠] (e.symm w)) (𝓝[≠] w) := by
      have := tendsto_coordinate hs
      rwa [e.right_inv hw] at this
    refine (h.comp h1).congr' ?_
    filter_upwards [mem_nhdsWithin_of_mem_nhds (e.open_source.mem_nhds hs)] with y hy
    simp only [Function.comp_apply, e.left_inv hy]
    rfl
  have hnear : ∀ᶠ w in 𝓝[≠] (e x), regular F (e.symm w) = (f₀ : X → ℂ) (e.symm w) := by
    filter_upwards [(f₀.2 x).eventually_analyticAt,
      mem_nhdsWithin_of_mem_nhds (e.open_target.mem_nhds (e.map_source hx))] with w hw hwt
    exact key w hwt _ (hw.continuousAt.tendsto.mono_left nhdsWithin_le_nhds)
  constructor
  · have h1 := (eventually_coordinate hx
      (p := fun y => regular F y = (f₀ : X → ℂ) y)).1 hnear
    filter_upwards [h1, hff x] with y h2 h3
    rw [h2, h3]
  · intro h
    obtain ⟨g, hg, hgf⟩ := exists_analytic (f := f₀) (x := x) (by rw [hF]; exact h)
    refine analyticAt_ext hg ?_
    have h1 : ∀ᶠ w in 𝓝[≠] (e x), regular F (e.symm w) = g w := by
      filter_upwards [hnear, hgf] with w h2 h3
      rw [h2, h3]
    have h2 : regular F (e.symm (e x)) = g (e x) :=
      key _ (e.map_source hx) _ ((hg.continuousAt.tendsto.mono_left nhdsWithin_le_nhds).congr'
        (hgf.mono fun w hw => hw.symm))
    filter_upwards [eventually_nhdsWithin_iff.1 h1] with w hw
    rcases eq_or_ne w (e x) with rfl | hne
    · exact h2
    · exact hw hne

end connected

end CompactSurface
