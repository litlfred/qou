import Mathlib.LinearAlgebra.TensorProduct.Associator
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# Adding an outer pair to a braiding with an invariant form

Let `T` be an operator on `W ⊗ W`, `Ω ∈ W ⊗ W` a tensor and `β` a form on `W ⊗ W` which satisfy the
relations of the Birman–Murakami–Wenzl algebra (`IsBMW`): the braid relation, `T Ω = r Ω`,
`β T = r β`, the skein relation `T - T⁻¹ = (q - q⁻¹)(1 - Ω ∘ β)`, the zigzag identities, and the
rule that a strand slides past `Ω` and past `β`. Let `V = R e ⊕ W ⊕ R f`, and extend `T`, `Ω`, `β`
to `V` by the formulas of `IsPairExtension`, which are those of the vector `R`-matrices of `so` and
`sp` when an outermost pair of basis vectors `e < W < f` is added.

**Theorem** (`IsPairExtension.isBMW`). The extension satisfies the same relations, with `r`
replaced by `r q⁻²`.

This is the induction step from `N` to `N + 2` for the braid relation of the vector `R`-matrices of
`so(N)` and `sp(N)` (`BraidKnotOctonion.KohnoBCDRMatrixBraid`). `W` is any module over any
commutative ring; it needs no basis and need not be finite.

## Why it holds

`V ⊗ V ⊗ V` is spanned by 27 types of tensors, according to which factors lie in `R e`, `W`, `R f`.
On each type both sides of the braid relation are evaluated by the formulas for the extension
(`leg1_j3`, …, `leg2_post_f`). What is left is an identity in `W ⊗ W ⊗ W`, `W ⊗ W`, `W` or `R` that
follows from the relations for `T`. On `W ⊗ W ⊗ W` itself it is the braid relation of `T` together
with `(β ⊗ 1)(1 ⊗ T)(T ⊗ 1) = 1 ⊗ β`. The other relations have to be carried along because they
are used in the mixed types.

-- Ref: [faddeev-reshetikhin-takhtajan1988] "Quantization of Lie groups and Lie algebras"
-/

-- One `simp only` set evaluates all 27 types of tensors, and no single type uses every lemma of it.
set_option linter.unusedSimpArgs false

namespace QOU.KohnoBCD.PairExtension

open TensorProduct

variable {R : Type*} [CommRing R]

section Legs

variable {W : Type*} [AddCommGroup W] [Module R W]

/-- `y ↦ u ⊗ y`, into `(W ⊗ W) ⊗ W`. -/
noncomputable def pre (u : W) : W ⊗[R] W →ₗ[R] (W ⊗[R] W) ⊗[R] W :=
  (TensorProduct.assoc R W W W).symm.toLinearMap ∘ₗ TensorProduct.mk R W (W ⊗[R] W) u

/-- `x ↦ x ⊗ t`, into `(W ⊗ W) ⊗ W`. -/
noncomputable def post (t : W) : W ⊗[R] W →ₗ[R] (W ⊗[R] W) ⊗[R] W :=
  (TensorProduct.mk R (W ⊗[R] W) W).flip t

/-- `T ⊗ 1` on `(W ⊗ W) ⊗ W`. -/
noncomputable def leg1 (T : Module.End R (W ⊗[R] W)) : Module.End R ((W ⊗[R] W) ⊗[R] W) :=
  T.rTensor W

/-- `1 ⊗ T` on `(W ⊗ W) ⊗ W`. -/
noncomputable def leg2 (T : Module.End R (W ⊗[R] W)) : Module.End R ((W ⊗[R] W) ⊗[R] W) :=
  (TensorProduct.assoc R W W W).symm.toLinearMap ∘ₗ T.lTensor W ∘ₗ
    (TensorProduct.assoc R W W W).toLinearMap

/-- `β ⊗ 1 : (W ⊗ W) ⊗ W → W`. -/
noncomputable def cap1 (β : W ⊗[R] W →ₗ[R] R) : (W ⊗[R] W) ⊗[R] W →ₗ[R] W :=
  (TensorProduct.lid R W).toLinearMap ∘ₗ β.rTensor W

/-- `1 ⊗ β : (W ⊗ W) ⊗ W → W`. -/
noncomputable def cap2 (β : W ⊗[R] W →ₗ[R] R) : (W ⊗[R] W) ⊗[R] W →ₗ[R] W :=
  (TensorProduct.rid R W).toLinearMap ∘ₗ β.lTensor W ∘ₗ (TensorProduct.assoc R W W W).toLinearMap

/-- `w ↦ Ω ⊗ w`. -/
noncomputable def cup1 (Ω : W ⊗[R] W) : W →ₗ[R] (W ⊗[R] W) ⊗[R] W :=
  TensorProduct.mk R (W ⊗[R] W) W Ω

/-- `w ↦ w ⊗ Ω`. -/
noncomputable def cup2 (Ω : W ⊗[R] W) : W →ₗ[R] (W ⊗[R] W) ⊗[R] W :=
  (TensorProduct.assoc R W W W).symm.toLinearMap ∘ₗ (TensorProduct.mk R W (W ⊗[R] W)).flip Ω

lemma leg1_tmul (T : Module.End R (W ⊗[R] W)) (u v t : W) :
    leg1 T ((u ⊗ₜ v) ⊗ₜ t) = post t (T (u ⊗ₜ v)) := rfl
lemma leg2_tmul (T : Module.End R (W ⊗[R] W)) (u v t : W) :
    leg2 T ((u ⊗ₜ v) ⊗ₜ t) = pre u (T (v ⊗ₜ t)) := rfl
lemma cap1_tmul (β : W ⊗[R] W →ₗ[R] R) (u v t : W) :
    cap1 β ((u ⊗ₜ v) ⊗ₜ t) = β (u ⊗ₜ v) • t := rfl
lemma cap2_tmul (β : W ⊗[R] W →ₗ[R] R) (u v t : W) :
    cap2 β ((u ⊗ₜ v) ⊗ₜ t) = β (v ⊗ₜ t) • u := rfl
lemma pre_tmul (u v t : W) : pre (R := R) u (v ⊗ₜ t) = (u ⊗ₜ v) ⊗ₜ t := rfl
lemma post_tmul (u v t : W) : post (R := R) t (u ⊗ₜ v) = (u ⊗ₜ v) ⊗ₜ t := rfl
lemma leg2_pre (T : Module.End R (W ⊗[R] W)) (u : W) (y : W ⊗[R] W) :
    leg2 T (pre u y) = pre u (T y) := by
  have : leg2 T ∘ₗ pre u = pre u ∘ₗ T := TensorProduct.ext' fun _ _ => rfl
  exact LinearMap.congr_fun this y
lemma leg1_post (T : Module.End R (W ⊗[R] W)) (t : W) (y : W ⊗[R] W) :
    leg1 T (post t y) = post t (T y) := rfl
lemma cap2_pre (β : W ⊗[R] W →ₗ[R] R) (u : W) (y : W ⊗[R] W) : cap2 β (pre u y) = β y • u := by
  have : cap2 β ∘ₗ pre u = (LinearMap.toSpanSingleton R W u) ∘ₗ β :=
    TensorProduct.ext' fun _ _ => rfl
  exact LinearMap.congr_fun this y
lemma cap1_post (β : W ⊗[R] W →ₗ[R] R) (t : W) (y : W ⊗[R] W) :
    cap1 β (post t y) = β y • t := rfl
lemma cup1_eq (Ω : W ⊗[R] W) (w : W) : cup1 Ω w = post w Ω := rfl
lemma cup2_eq (Ω : W ⊗[R] W) (w : W) : cup2 Ω w = pre w Ω := rfl

/-- The relations carried by the induction: `T` satisfies the braid relation, `Ω` and `β` are
eigenvectors for `r`, `T - T⁻¹ = (q - q⁻¹)(1 - Ω ∘ β)`, the zigzag identities hold, and `T`
slides past `Ω` and `β`. Here `q' = q⁻¹`, `r' = r⁻¹`. -/
structure IsBMW (q q' r r' : R) (T : Module.End R (W ⊗[R] W)) (Ω : W ⊗[R] W)
    (β : W ⊗[R] W →ₗ[R] R) : Prop where
  braid : ∀ x, leg1 T (leg2 T (leg1 T x)) = leg2 T (leg1 T (leg2 T x))
  map_cup : T Ω = r • Ω
  cap_map : ∀ x, β (T x) = r * β x
  skein : ∀ x, T (T x) = x + (q - q') • T x - ((q - q') * r * β x) • Ω
  loop : (q - q') * β Ω = q - q' + r' - r
  zig : ∀ w, cap1 β (cup2 Ω w) = w
  zag : ∀ w, cap2 β (cup1 Ω w) = w
  slide_cup : ∀ w, leg2 T (cup1 Ω w) =
    leg1 T (cup2 Ω w) - (q - q') • cup2 Ω w + (q - q') • cup1 Ω w
  slide_cap : ∀ x, cap1 β (leg2 T x) =
    cap2 β (leg1 T x) - (q - q') • cap2 β x + (q - q') • cap1 β x

namespace IsBMW

variable {q q' r r' : R} {T : Module.End R (W ⊗[R] W)} {Ω : W ⊗[R] W} {β : W ⊗[R] W →ₗ[R] R}

lemma leg1_cup1 (h : IsBMW q q' r r' T Ω β) (w : W) : leg1 T (cup1 Ω w) = r • cup1 Ω w := by
  change post w (T Ω) = r • post w Ω
  rw [h.map_cup, map_smul]

lemma leg2_cup2 (h : IsBMW q q' r r' T Ω β) (w : W) : leg2 T (cup2 Ω w) = r • cup2 Ω w := by
  rw [cup2_eq, leg2_pre, h.map_cup, map_smul]

lemma cap1_leg1 (h : IsBMW q q' r r' T Ω β) (x) : cap1 β (leg1 T x) = r • cap1 β x := by
  have : cap1 β ∘ₗ leg1 T = r • cap1 β := by
    refine TensorProduct.ext (LinearMap.ext fun x => LinearMap.ext fun t => ?_)
    change β (T x) • t = r • (β x • t)
    rw [h.cap_map, mul_smul]
  exact LinearMap.congr_fun this x

lemma cap2_leg2 (h : IsBMW q q' r r' T Ω β) (x) : cap2 β (leg2 T x) = r • cap2 β x := by
  have : cap2 β ∘ₗ leg2 T = r • cap2 β := by
    refine TensorProduct.ext_threefold fun u v t => ?_
    rw [LinearMap.comp_apply, LinearMap.smul_apply, leg2_tmul, cap2_pre, cap2_tmul, h.cap_map,
      mul_smul]
  exact LinearMap.congr_fun this x

lemma leg1_leg1 (h : IsBMW q q' r r' T Ω β) (x) : leg1 T (leg1 T x) =
    x + (q - q') • leg1 T x - ((q - q') * r) • cup1 Ω (cap1 β x) := by
  have : leg1 T ∘ₗ leg1 T = LinearMap.id + (q - q') • leg1 T
      - ((q - q') * r) • (cup1 Ω ∘ₗ cap1 β) := by
    refine TensorProduct.ext (LinearMap.ext fun x => LinearMap.ext fun t => ?_)
    change post t (T (T x)) = post t x + (q - q') • post t (T x)
      - ((q - q') * r) • cup1 Ω (β x • t)
    rw [h.skein, map_smul, cup1_eq, map_sub, map_add, map_smul, map_smul, mul_smul _ (β x)]
  exact LinearMap.congr_fun this x

lemma leg2_leg2 (h : IsBMW q q' r r' T Ω β) (x) : leg2 T (leg2 T x) =
    x + (q - q') • leg2 T x - ((q - q') * r) • cup2 Ω (cap2 β x) := by
  have : leg2 T ∘ₗ leg2 T = LinearMap.id + (q - q') • leg2 T
      - ((q - q') * r) • (cup2 Ω ∘ₗ cap2 β) := by
    refine TensorProduct.ext_threefold fun u v t => ?_
    change leg2 T (leg2 T ((u ⊗ₜ v) ⊗ₜ t)) = pre u (v ⊗ₜ t) + (q - q') • pre u (T (v ⊗ₜ t))
      - ((q - q') * r) • cup2 Ω (β (v ⊗ₜ t) • u)
    rw [leg2_tmul, leg2_pre, h.skein, map_smul, cup2_eq, map_sub, map_add, map_smul, map_smul,
      mul_smul _ (β _)]
  exact LinearMap.congr_fun this x

/-- `T₁T₂(Ω ⊗ w) = w ⊗ Ω`. -/
lemma leg1_leg2_cup1 (h : IsBMW q q' r r' T Ω β) (w : W) :
    leg1 T (leg2 T (cup1 Ω w)) = cup2 Ω w := by
  rw [h.slide_cup, map_add, map_sub, map_smul, map_smul, h.leg1_leg1, h.zig, h.leg1_cup1]
  module

/-- `T₂T₁(w ⊗ Ω) = Ω ⊗ w`. -/
lemma leg2_leg1_cup2 (h : IsBMW q q' r r' T Ω β) (w : W) :
    leg2 T (leg1 T (cup2 Ω w)) = cup1 Ω w := by
  have e : leg1 T (cup2 Ω w) = leg2 T (cup1 Ω w) + (q - q') • cup2 Ω w - (q - q') • cup1 Ω w := by
    rw [h.slide_cup]; module
  rw [e, map_sub, map_add, map_smul, map_smul, h.leg2_leg2, h.zag, h.leg2_cup2]
  module

lemma cap1_leg2_leg1 (h : IsBMW q q' r r' T Ω β) (x) :
    cap1 β (leg2 T (leg1 T x)) = cap2 β x := by
  rw [h.slide_cap, h.leg1_leg1, h.cap1_leg1, map_sub, map_add, map_smul, map_smul, h.zag]
  module

lemma cap2_leg1_leg2 (h : IsBMW q q' r r' T Ω β) (x) :
    cap2 β (leg1 T (leg2 T x)) = cap1 β x := by
  have e (y) : cap2 β (leg1 T y) =
      cap1 β (leg2 T y) + (q - q') • cap2 β y - (q - q') • cap1 β y := by
    rw [h.slide_cap]; module
  rw [e, h.leg2_leg2, h.cap2_leg2, map_sub, map_add, map_smul, map_smul, h.zig]
  module

lemma cap2_leg1_cup2 (h : IsBMW q q' r r' T Ω β) (w : W) :
    cap2 β (leg1 T (cup2 Ω w)) = r' • w := by
  have e : cap2 β (leg1 T (cup2 Ω w)) = cap1 β (leg2 T (cup2 Ω w)) + (q - q') • cap2 β (cup2 Ω w)
      - (q - q') • cap1 β (cup2 Ω w) := by
    rw [h.slide_cap]; module
  rw [e, h.leg2_cup2, map_smul, h.zig, cup2_eq, cap2_pre, ← mul_smul, h.loop]
  module

lemma cap1_leg2_cup1 (h : IsBMW q q' r r' T Ω β) (w : W) :
    cap1 β (leg2 T (cup1 Ω w)) = r' • w := by
  rw [h.slide_cup, map_add, map_sub, map_smul, map_smul, h.cap1_leg1, h.zig, cup1_eq, cap1_post,
    ← mul_smul, h.loop]
  module

/-- Rescaling: `(u Ω, u⁻¹ β)` satisfies the same relations. -/
lemma rescale (h : IsBMW q q' r r' T Ω β) (u : Rˣ) :
    IsBMW q q' r r' T ((u : R) • Ω) (((u⁻¹ : Rˣ) : R) • β) := by
  have h1 (w) : cup1 ((u : R) • Ω) w = (u : R) • cup1 Ω w := by
    rw [cup1_eq, cup1_eq, map_smul]
  have h2 (w) : cup2 ((u : R) • Ω) w = (u : R) • cup2 Ω w := by
    rw [cup2_eq, cup2_eq, map_smul]
  have h3 : cap1 (((u⁻¹ : Rˣ) : R) • β) = ((u⁻¹ : Rˣ) : R) • cap1 β := by
    rw [cap1, cap1, LinearMap.rTensor_smul, LinearMap.comp_smul]
  have h4 : cap2 (((u⁻¹ : Rˣ) : R) • β) = ((u⁻¹ : Rˣ) : R) • cap2 β := by
    rw [cap2, cap2, LinearMap.lTensor_smul, LinearMap.smul_comp, LinearMap.comp_smul]
  have hu : (u : R) * ((u⁻¹ : Rˣ) : R) = 1 := u.mul_inv
  refine ⟨h.braid, ?_, fun x => ?_, fun x => ?_, ?_, fun w => ?_, fun w => ?_, fun w => ?_,
    fun x => ?_⟩
  · rw [map_smul, h.map_cup, smul_comm]
  · rw [LinearMap.smul_apply, LinearMap.smul_apply, h.cap_map, smul_eq_mul, smul_eq_mul]; ring
  · rw [h.skein, LinearMap.smul_apply, smul_eq_mul]
    match_scalars <;> grind
  · rw [← h.loop, LinearMap.smul_apply, map_smul, smul_eq_mul, smul_eq_mul]
    linear_combination (q - q') * β Ω * hu
  · rw [h2, h3, LinearMap.smul_apply, map_smul, h.zig, smul_smul, mul_comm, hu, one_smul]
  · rw [h1, h4, LinearMap.smul_apply, map_smul, h.zag, smul_smul, mul_comm, hu, one_smul]
  · rw [h1, h2, map_smul, map_smul, h.slide_cup]; module
  · rw [h3, h4]
    simp only [LinearMap.smul_apply, h.slide_cap]; module

end IsBMW

end Legs

section Step

variable {W V : Type*} [AddCommGroup W] [Module R W] [AddCommGroup V] [Module R V]

/-- `T'`, `Ω'`, `β'` on `V = R e ⊕ ι(W) ⊕ R f` extend `T`, `Ω`, `β` on `W` by an outer pair
`e < W < f`. -/
structure IsPairExtension (q q' r r' : R) (ι : W →ₗ[R] V) (e f : V)
    (T : Module.End R (W ⊗[R] W)) (Ω : W ⊗[R] W) (β : W ⊗[R] W →ₗ[R] R)
    (T' : Module.End R (V ⊗[R] V)) (Ω' : V ⊗[R] V) (β' : V ⊗[R] V →ₗ[R] R) : Prop where
  span : ∀ v, ∃ (a b : R) (w : W), v = a • e + b • f + ι w
  ee : T' (e ⊗ₜ e) = q • e ⊗ₜ e
  ff : T' (f ⊗ₜ f) = q • f ⊗ₜ f
  ew : ∀ w, T' (e ⊗ₜ ι w) = ι w ⊗ₜ e + (q - q') • e ⊗ₜ ι w
  we : ∀ w, T' (ι w ⊗ₜ e) = e ⊗ₜ ι w
  wf : ∀ w, T' (ι w ⊗ₜ f) = f ⊗ₜ ι w + (q - q') • ι w ⊗ₜ f
  fw : ∀ w, T' (f ⊗ₜ ι w) = ι w ⊗ₜ f
  fe : T' (f ⊗ₜ e) = q' • e ⊗ₜ f
  ef : T' (e ⊗ₜ f) = q' • f ⊗ₜ e + (q - q') • e ⊗ₜ f
    - (q - q') • (TensorProduct.map ι ι Ω + (r * q') • e ⊗ₜ f)
  ww : ∀ x, T' (TensorProduct.map ι ι x) = TensorProduct.map ι ι (T x)
    - ((q - q') * (r * q') * β x) • e ⊗ₜ f
  cup : Ω' = f ⊗ₜ e + TensorProduct.map ι ι Ω + (r * q') • e ⊗ₜ f
  cap_ee : β' (e ⊗ₜ e) = 0
  cap_ff : β' (f ⊗ₜ f) = 0
  cap_ew : ∀ w, β' (e ⊗ₜ ι w) = 0
  cap_we : ∀ w, β' (ι w ⊗ₜ e) = 0
  cap_wf : ∀ w, β' (ι w ⊗ₜ f) = 0
  cap_fw : ∀ w, β' (f ⊗ₜ ι w) = 0
  cap_fe : β' (f ⊗ₜ e) = r' * q
  cap_ef : β' (e ⊗ₜ f) = 1
  cap_ww : ∀ x, β' (TensorProduct.map ι ι x) = β x

/-- `ι ⊗ ι`. -/
noncomputable abbrev j2 (ι : W →ₗ[R] V) : W ⊗[R] W →ₗ[R] V ⊗[R] V := TensorProduct.map ι ι

/-- `ι ⊗ ι ⊗ ι`. -/
noncomputable def j3 (ι : W →ₗ[R] V) : (W ⊗[R] W) ⊗[R] W →ₗ[R] (V ⊗[R] V) ⊗[R] V :=
  TensorProduct.map (TensorProduct.map ι ι) ι

/-- `a ⊗ b ↦ ι a ⊗ u ⊗ ι b`. -/
noncomputable def mid (ι : W →ₗ[R] V) (u : V) : W ⊗[R] W →ₗ[R] (V ⊗[R] V) ⊗[R] V :=
  TensorProduct.map ((TensorProduct.mk R V V).flip u ∘ₗ ι) ι

lemma mid_tmul (ι : W →ₗ[R] V) (u : V) (a b : W) :
    mid ι u (a ⊗ₜ b) = (ι a ⊗ₜ u) ⊗ₜ ι b := rfl

lemma post_j2 (ι : W →ₗ[R] V) (Ω : W ⊗[R] W) (w : W) :
    post (ι w) (TensorProduct.map ι ι Ω) = j3 ι (cup1 Ω w) := rfl

lemma pre_j2 (ι : W →ₗ[R] V) (Ω : W ⊗[R] W) (w : W) :
    pre (ι w) (TensorProduct.map ι ι Ω) = j3 ι (cup2 Ω w) := by
  have : pre (ι w) ∘ₗ TensorProduct.map ι ι = j3 ι ∘ₗ pre w := TensorProduct.ext' fun _ _ => rfl
  exact LinearMap.congr_fun this Ω

namespace IsPairExtension

variable {q q' r r' : R} {ι : W →ₗ[R] V} {e f : V}
  {T : Module.End R (W ⊗[R] W)} {Ω : W ⊗[R] W} {β : W ⊗[R] W →ₗ[R] R}
  {T' : Module.End R (V ⊗[R] V)} {Ω' : V ⊗[R] V} {β' : V ⊗[R] V →ₗ[R] R}

/-- Linear maps out of `V` agree when they agree on `e`, `f` and `ι(W)`. -/
lemma ext1 (E : IsPairExtension q q' r r' ι e f T Ω β T' Ω' β') {M : Type*} [AddCommGroup M]
    [Module R M] {g h : V →ₗ[R] M} (he : g e = h e) (hf : g f = h f)
    (hw : ∀ w, g (ι w) = h (ι w)) : g = h := by
  refine LinearMap.ext fun v => ?_
  obtain ⟨a, b, w, rfl⟩ := E.span v
  simp only [map_add, map_smul, he, hf, hw]

lemma ext2 (E : IsPairExtension q q' r r' ι e f T Ω β T' Ω' β') {M : Type*} [AddCommGroup M]
    [Module R M] {g h : V ⊗[R] V →ₗ[R] M}
    (hee : g (e ⊗ₜ e) = h (e ⊗ₜ e)) (hef : g (e ⊗ₜ f) = h (e ⊗ₜ f))
    (hfe : g (f ⊗ₜ e) = h (f ⊗ₜ e)) (hff : g (f ⊗ₜ f) = h (f ⊗ₜ f))
    (hew : ∀ w, g (e ⊗ₜ ι w) = h (e ⊗ₜ ι w)) (hwe : ∀ w, g (ι w ⊗ₜ e) = h (ι w ⊗ₜ e))
    (hfw : ∀ w, g (f ⊗ₜ ι w) = h (f ⊗ₜ ι w)) (hwf : ∀ w, g (ι w ⊗ₜ f) = h (ι w ⊗ₜ f))
    (hww : ∀ x, g (TensorProduct.map ι ι x) = h (TensorProduct.map ι ι x)) : g = h :=
  TensorProduct.ext (E.ext1 (E.ext1 hee hef hew) (E.ext1 hfe hff hfw)
    fun w => E.ext1 (hwe w) (hwf w) fun w' => hww (w ⊗ₜ w'))

/-- Linear maps out of `V ⊗ V ⊗ V` agree when they agree on the 27 types of tensors. -/
lemma ext3 (E : IsPairExtension q q' r r' ι e f T Ω β T' Ω' β') {M : Type*} [AddCommGroup M]
    [Module R M] {g h : (V ⊗[R] V) ⊗[R] V →ₗ[R] M}
    (h0 : ∀ a ∈ [e, f], ∀ b ∈ [e, f], ∀ c ∈ [e, f], g ((a ⊗ₜ b) ⊗ₜ c) = h ((a ⊗ₜ b) ⊗ₜ c))
    (h1 : ∀ a ∈ [e, f], ∀ b ∈ [e, f], ∀ w, g ((ι w ⊗ₜ a) ⊗ₜ b) = h ((ι w ⊗ₜ a) ⊗ₜ b))
    (h2 : ∀ a ∈ [e, f], ∀ b ∈ [e, f], ∀ w, g ((a ⊗ₜ ι w) ⊗ₜ b) = h ((a ⊗ₜ ι w) ⊗ₜ b))
    (h3 : ∀ a ∈ [e, f], ∀ b ∈ [e, f], ∀ w, g ((a ⊗ₜ b) ⊗ₜ ι w) = h ((a ⊗ₜ b) ⊗ₜ ι w))
    (h4 : ∀ a ∈ [e, f], ∀ x, g (pre a (TensorProduct.map ι ι x)) =
      h (pre a (TensorProduct.map ι ι x)))
    (h5 : ∀ a ∈ [e, f], ∀ x, g (mid ι a x) = h (mid ι a x))
    (h6 : ∀ a ∈ [e, f], ∀ x, g (post a (TensorProduct.map ι ι x)) =
      h (post a (TensorProduct.map ι ι x)))
    (h7 : ∀ x, g (j3 ι x) = h (j3 ι x)) : g = h := by
  have me : e ∈ [e, f] := by simp
  have mf : f ∈ [e, f] := by simp
  refine TensorProduct.ext (E.ext2 ?_ ?_ ?_ ?_ (fun w => ?_) (fun w => ?_) (fun w => ?_)
    (fun w => ?_) fun x => ?_)
  · exact E.ext1 (h0 _ me _ me _ me) (h0 _ me _ me _ mf) (h3 _ me _ me)
  · exact E.ext1 (h0 _ me _ mf _ me) (h0 _ me _ mf _ mf) (h3 _ me _ mf)
  · exact E.ext1 (h0 _ mf _ me _ me) (h0 _ mf _ me _ mf) (h3 _ mf _ me)
  · exact E.ext1 (h0 _ mf _ mf _ me) (h0 _ mf _ mf _ mf) (h3 _ mf _ mf)
  · exact E.ext1 (h2 _ me _ me w) (h2 _ me _ mf w) fun w' => h4 _ me (w ⊗ₜ w')
  · exact E.ext1 (h1 _ me _ me w) (h1 _ me _ mf w) fun w' => h5 _ me (w ⊗ₜ w')
  · exact E.ext1 (h2 _ mf _ me w) (h2 _ mf _ mf w) fun w' => h4 _ mf (w ⊗ₜ w')
  · exact E.ext1 (h1 _ mf _ me w) (h1 _ mf _ mf w) fun w' => h5 _ mf (w ⊗ₜ w')
  · exact E.ext1 (h6 _ me x) (h6 _ mf x) fun w => h7 (x ⊗ₜ w)

variable (E : IsPairExtension q q' r r' ι e f T Ω β T' Ω' β')
include E

lemma leg1_j3 (x) : leg1 T' (j3 ι x) = j3 ι (leg1 T x)
    - ((q - q') * (r * q')) • (e ⊗ₜ f) ⊗ₜ ι (cap1 β x) := by
  have : leg1 T' ∘ₗ j3 ι = j3 ι ∘ₗ leg1 T
      - ((q - q') * (r * q')) • (TensorProduct.mk R _ V (e ⊗ₜ f) ∘ₗ ι ∘ₗ cap1 β) := by
    refine TensorProduct.ext (LinearMap.ext fun x => LinearMap.ext fun t => ?_)
    change post (ι t) (T' (TensorProduct.map ι ι x)) = post (ι t) (TensorProduct.map ι ι (T x))
      - ((q - q') * (r * q')) • (e ⊗ₜ f) ⊗ₜ ι (β x • t)
    rw [E.ww, map_sub, map_smul, map_smul, tmul_smul, post_tmul, mul_smul _ (β x)]
  exact LinearMap.congr_fun this x

lemma leg2_j3 (x) : leg2 T' (j3 ι x) = j3 ι (leg2 T x)
    - ((q - q') * (r * q')) • (ι (cap2 β x) ⊗ₜ e) ⊗ₜ f := by
  have : leg2 T' ∘ₗ j3 ι = j3 ι ∘ₗ leg2 T
      - ((q - q') * (r * q')) • ((TensorProduct.mk R (V ⊗[R] V) V).flip f ∘ₗ
        (TensorProduct.mk R V V).flip e ∘ₗ ι ∘ₗ cap2 β) := by
    refine TensorProduct.ext_threefold fun u v t => ?_
    change pre (ι u) (T' (TensorProduct.map ι ι (v ⊗ₜ t))) = j3 ι (pre u (T (v ⊗ₜ t)))
      - ((q - q') * (r * q')) • (ι (β (v ⊗ₜ t) • u) ⊗ₜ e) ⊗ₜ f
    rw [E.ww, map_sub, map_smul, map_smul, ← smul_tmul', ← smul_tmul', pre_tmul,
      mul_smul _ (β _), pre_j2]
    rfl
  exact LinearMap.congr_fun this x

lemma leg1_pre_e (x) : leg1 T' (pre e (TensorProduct.map ι ι x)) =
    mid ι e x + (q - q') • pre e (TensorProduct.map ι ι x) := by
  have : leg1 T' ∘ₗ pre e ∘ₗ TensorProduct.map ι ι =
      mid ι e + (q - q') • (pre e ∘ₗ TensorProduct.map ι ι) := by
    refine TensorProduct.ext' fun a b => ?_
    change post (ι b) (T' (e ⊗ₜ ι a)) = _
    rw [E.ew, map_add, map_smul]; rfl
  exact LinearMap.congr_fun this x

lemma leg1_pre_f (x) : leg1 T' (pre f (TensorProduct.map ι ι x)) = mid ι f x := by
  have : leg1 T' ∘ₗ pre f ∘ₗ TensorProduct.map ι ι = mid ι f := by
    refine TensorProduct.ext' fun a b => ?_
    change post (ι b) (T' (f ⊗ₜ ι a)) = _
    rw [E.fw]; rfl
  exact LinearMap.congr_fun this x

lemma leg1_mid_e (x) : leg1 T' (mid ι e x) = pre e (TensorProduct.map ι ι x) := by
  have : leg1 T' ∘ₗ mid ι e = pre e ∘ₗ TensorProduct.map ι ι := by
    refine TensorProduct.ext' fun a b => ?_
    change post (ι b) (T' (ι a ⊗ₜ e)) = _
    rw [E.we]; rfl
  exact LinearMap.congr_fun this x

lemma leg1_mid_f (x) : leg1 T' (mid ι f x) =
    pre f (TensorProduct.map ι ι x) + (q - q') • mid ι f x := by
  have : leg1 T' ∘ₗ mid ι f = pre f ∘ₗ TensorProduct.map ι ι + (q - q') • mid ι f := by
    refine TensorProduct.ext' fun a b => ?_
    change post (ι b) (T' (ι a ⊗ₜ f)) = _
    rw [E.wf, map_add, map_smul]; rfl
  exact LinearMap.congr_fun this x

lemma leg2_mid_e (x) : leg2 T' (mid ι e x) =
    post e (TensorProduct.map ι ι x) + (q - q') • mid ι e x := by
  have : leg2 T' ∘ₗ mid ι e = post e ∘ₗ TensorProduct.map ι ι + (q - q') • mid ι e := by
    refine TensorProduct.ext' fun a b => ?_
    change pre (ι a) (T' (e ⊗ₜ ι b)) = _
    rw [E.ew, map_add, map_smul]; rfl
  exact LinearMap.congr_fun this x

lemma leg2_mid_f (x) : leg2 T' (mid ι f x) = post f (TensorProduct.map ι ι x) := by
  have : leg2 T' ∘ₗ mid ι f = post f ∘ₗ TensorProduct.map ι ι := by
    refine TensorProduct.ext' fun a b => ?_
    change pre (ι a) (T' (f ⊗ₜ ι b)) = _
    rw [E.fw]; rfl
  exact LinearMap.congr_fun this x

lemma leg2_post_e (x) : leg2 T' (post e (TensorProduct.map ι ι x)) = mid ι e x := by
  have : leg2 T' ∘ₗ post e ∘ₗ TensorProduct.map ι ι = mid ι e := by
    refine TensorProduct.ext' fun a b => ?_
    change pre (ι a) (T' (ι b ⊗ₜ e)) = _
    rw [E.we]; rfl
  exact LinearMap.congr_fun this x

lemma leg2_post_f (x) : leg2 T' (post f (TensorProduct.map ι ι x)) =
    mid ι f x + (q - q') • post f (TensorProduct.map ι ι x) := by
  have : leg2 T' ∘ₗ post f ∘ₗ TensorProduct.map ι ι =
      mid ι f + (q - q') • (post f ∘ₗ TensorProduct.map ι ι) := by
    refine TensorProduct.ext' fun a b => ?_
    change pre (ι a) (T' (ι b ⊗ₜ f)) = _
    rw [E.wf, map_add, map_smul]; rfl
  exact LinearMap.congr_fun this x

lemma cap1_j3 (x) : cap1 β' (j3 ι x) = ι (cap1 β x) := by
  have : cap1 β' ∘ₗ j3 ι = ι ∘ₗ cap1 β := by
    refine TensorProduct.ext (LinearMap.ext fun x => LinearMap.ext fun t => ?_)
    change β' (TensorProduct.map ι ι x) • ι t = ι (β x • t)
    rw [E.cap_ww, map_smul]
  exact LinearMap.congr_fun this x

lemma cap2_j3 (x) : cap2 β' (j3 ι x) = ι (cap2 β x) := by
  have : cap2 β' ∘ₗ j3 ι = ι ∘ₗ cap2 β := by
    refine TensorProduct.ext_threefold fun u v t => ?_
    change β' (TensorProduct.map ι ι (v ⊗ₜ t)) • ι u = ι (β (v ⊗ₜ t) • u)
    rw [E.cap_ww, map_smul]
  exact LinearMap.congr_fun this x

lemma cap1_pre_e (x) : cap1 β' (pre e (TensorProduct.map ι ι x)) = 0 := by
  have : cap1 β' ∘ₗ pre (R := R) e ∘ₗ TensorProduct.map ι ι = 0 := by
    refine TensorProduct.ext' fun a b => ?_
    exact smul_eq_zero_of_left (E.cap_ew _) _
  exact LinearMap.congr_fun this x

lemma cap1_pre_f (x) : cap1 β' (pre f (TensorProduct.map ι ι x)) = 0 := by
  have : cap1 β' ∘ₗ pre (R := R) f ∘ₗ TensorProduct.map ι ι = 0 := by
    refine TensorProduct.ext' fun a b => ?_
    exact smul_eq_zero_of_left (E.cap_fw _) _
  exact LinearMap.congr_fun this x

lemma cap1_mid_e (x) : cap1 β' (mid ι e x) = 0 := by
  have : cap1 β' ∘ₗ mid ι e = 0 := by
    refine TensorProduct.ext' fun a b => ?_
    exact smul_eq_zero_of_left (E.cap_we _) _
  exact LinearMap.congr_fun this x

lemma cap1_mid_f (x) : cap1 β' (mid ι f x) = 0 := by
  have : cap1 β' ∘ₗ mid ι f = 0 := by
    refine TensorProduct.ext' fun a b => ?_
    exact smul_eq_zero_of_left (E.cap_wf _) _
  exact LinearMap.congr_fun this x

lemma cap2_mid_e (x) : cap2 β' (mid ι e x) = 0 := by
  have : cap2 β' ∘ₗ mid ι e = 0 := by
    refine TensorProduct.ext' fun a b => ?_
    exact smul_eq_zero_of_left (E.cap_ew _) _
  exact LinearMap.congr_fun this x

lemma cap2_mid_f (x) : cap2 β' (mid ι f x) = 0 := by
  have : cap2 β' ∘ₗ mid ι f = 0 := by
    refine TensorProduct.ext' fun a b => ?_
    exact smul_eq_zero_of_left (E.cap_fw _) _
  exact LinearMap.congr_fun this x

lemma cap2_post_e (x) : cap2 β' (post e (TensorProduct.map ι ι x)) = 0 := by
  have : cap2 β' ∘ₗ post (R := R) e ∘ₗ TensorProduct.map ι ι = 0 := by
    refine TensorProduct.ext' fun a b => ?_
    exact smul_eq_zero_of_left (E.cap_we _) _
  exact LinearMap.congr_fun this x

lemma cap2_post_f (x) : cap2 β' (post f (TensorProduct.map ι ι x)) = 0 := by
  have : cap2 β' ∘ₗ post (R := R) f ∘ₗ TensorProduct.map ι ι = 0 := by
    refine TensorProduct.ext' fun a b => ?_
    exact smul_eq_zero_of_left (E.cap_wf _) _
  exact LinearMap.congr_fun this x

/-- Evaluate the operators on the standard types of tensors, given `E : IsPairExtension …` and
`h : IsBMW …`. -/
local macro "pair_norm" E:ident h:ident : tactic => `(tactic|
  simp only [leg1_tmul, leg2_tmul, leg1_post, leg2_pre, ($E).ee, ($E).ff, ($E).ew, ($E).we,
    ($E).wf, ($E).fw, ($E).fe, ($E).ef, ($E).ww, map_add, map_sub, map_smul, pre_tmul, post_tmul,
    pre_j2, post_j2, ($E).leg1_j3, ($E).leg2_j3, ($E).leg1_pre_e, ($E).leg1_pre_f,
    ($E).leg1_mid_e, ($E).leg1_mid_f, ($E).leg2_mid_e, ($E).leg2_mid_f, ($E).leg2_post_e,
    ($E).leg2_post_f, ($h).leg1_cup1, ($h).leg2_cup2, ($h).leg1_leg2_cup1, ($h).leg2_leg1_cup2,
    ($h).cap1_leg1, ($h).cap2_leg2, ($h).cap1_leg2_leg1, ($h).cap2_leg1_leg2, ($h).zig, ($h).zag,
    ($h).cap2_leg1_cup2, ($h).cap1_leg2_cup1, ($h).map_cup, ($h).cap_map, ($h).skein,
    ($h).braid])

lemma braid0 (h : IsBMW q q' r r' T Ω β) (hq : q * q' = 1) (hr : r * r' = 1)
    {a b c : V} (ha : a ∈ [e, f]) (hb : b ∈ [e, f]) (hc : c ∈ [e, f]) :
    leg1 T' (leg2 T' (leg1 T' ((a ⊗ₜ b) ⊗ₜ c))) =
      leg2 T' (leg1 T' (leg2 T' ((a ⊗ₜ b) ⊗ₜ c))) := by
  have hz := h.loop
  simp only [List.mem_cons, List.not_mem_nil, or_false] at ha hb hc
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> rcases hc with rfl | rfl <;>
    pair_norm E h <;> try simp only [h.slide_cup, h.slide_cap, map_add, map_sub, map_smul,
      tmul_add, tmul_sub, tmul_smul, add_tmul, sub_tmul, ← smul_tmul']
  all_goals match_scalars <;> grind

lemma braid1 (h : IsBMW q q' r r' T Ω β) (hq : q * q' = 1) (hr : r * r' = 1)
    {a b : V} (ha : a ∈ [e, f]) (hb : b ∈ [e, f]) (w : W) :
    leg1 T' (leg2 T' (leg1 T' ((ι w ⊗ₜ a) ⊗ₜ b))) =
      leg2 T' (leg1 T' (leg2 T' ((ι w ⊗ₜ a) ⊗ₜ b))) := by
  have hz := h.loop
  simp only [List.mem_cons, List.not_mem_nil, or_false] at ha hb
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;>
    pair_norm E h <;> try simp only [h.slide_cup, h.slide_cap, map_add, map_sub, map_smul,
      tmul_add, tmul_sub, tmul_smul, add_tmul, sub_tmul, ← smul_tmul']
  all_goals match_scalars <;> grind

lemma braid2 (h : IsBMW q q' r r' T Ω β) (_hq : q * q' = 1) (_hr : r * r' = 1)
    {a b : V} (ha : a ∈ [e, f]) (hb : b ∈ [e, f]) (w : W) :
    leg1 T' (leg2 T' (leg1 T' ((a ⊗ₜ ι w) ⊗ₜ b))) =
      leg2 T' (leg1 T' (leg2 T' ((a ⊗ₜ ι w) ⊗ₜ b))) := by
  have hz := h.loop
  simp only [List.mem_cons, List.not_mem_nil, or_false] at ha hb
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;>
    pair_norm E h <;> try simp only [h.slide_cup, h.slide_cap, map_add, map_sub, map_smul,
      tmul_add, tmul_sub, tmul_smul, add_tmul, sub_tmul, ← smul_tmul']
  all_goals match_scalars <;> grind

lemma braid3 (h : IsBMW q q' r r' T Ω β) (hq : q * q' = 1) (hr : r * r' = 1)
    {a b : V} (ha : a ∈ [e, f]) (hb : b ∈ [e, f]) (w : W) :
    leg1 T' (leg2 T' (leg1 T' ((a ⊗ₜ b) ⊗ₜ ι w))) =
      leg2 T' (leg1 T' (leg2 T' ((a ⊗ₜ b) ⊗ₜ ι w))) := by
  have hz := h.loop
  simp only [List.mem_cons, List.not_mem_nil, or_false] at ha hb
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;>
    pair_norm E h <;> try simp only [h.slide_cup, h.slide_cap, map_add, map_sub, map_smul,
      tmul_add, tmul_sub, tmul_smul, add_tmul, sub_tmul, ← smul_tmul']
  all_goals match_scalars <;> grind

lemma braid4 (h : IsBMW q q' r r' T Ω β) (hq : q * q' = 1) (_hr : r * r' = 1)
    {a : V} (ha : a ∈ [e, f]) (x : W ⊗[R] W) :
    leg1 T' (leg2 T' (leg1 T' (pre a (TensorProduct.map ι ι x)))) =
      leg2 T' (leg1 T' (leg2 T' (pre a (TensorProduct.map ι ι x)))) := by
  have hz := h.loop
  simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
  rcases ha with rfl | rfl <;>
    pair_norm E h <;> try simp only [h.slide_cup, h.slide_cap, map_add, map_sub, map_smul,
      tmul_add, tmul_sub, tmul_smul, add_tmul, sub_tmul, ← smul_tmul']
  all_goals match_scalars <;> grind

lemma braid5 (h : IsBMW q q' r r' T Ω β) (_hq : q * q' = 1) (_hr : r * r' = 1)
    {a : V} (ha : a ∈ [e, f]) (x : W ⊗[R] W) :
    leg1 T' (leg2 T' (leg1 T' (mid ι a x))) =
      leg2 T' (leg1 T' (leg2 T' (mid ι a x))) := by
  have hz := h.loop
  simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
  rcases ha with rfl | rfl <;>
    pair_norm E h <;> try simp only [h.slide_cup, h.slide_cap, map_add, map_sub, map_smul,
      tmul_add, tmul_sub, tmul_smul, add_tmul, sub_tmul, ← smul_tmul']
  all_goals match_scalars <;> grind

lemma braid6 (h : IsBMW q q' r r' T Ω β) (hq : q * q' = 1) (_hr : r * r' = 1)
    {a : V} (ha : a ∈ [e, f]) (x : W ⊗[R] W) :
    leg1 T' (leg2 T' (leg1 T' (post a (TensorProduct.map ι ι x)))) =
      leg2 T' (leg1 T' (leg2 T' (post a (TensorProduct.map ι ι x)))) := by
  have hz := h.loop
  simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
  rcases ha with rfl | rfl <;>
    pair_norm E h <;> try simp only [h.slide_cup, h.slide_cap, map_add, map_sub, map_smul,
      tmul_add, tmul_sub, tmul_smul, add_tmul, sub_tmul, ← smul_tmul']
  all_goals match_scalars <;> grind

lemma braid7 (h : IsBMW q q' r r' T Ω β) (_hq : q * q' = 1) (_hr : r * r' = 1)
    (x : (W ⊗[R] W) ⊗[R] W) :
    leg1 T' (leg2 T' (leg1 T' (j3 ι x))) =
      leg2 T' (leg1 T' (leg2 T' (j3 ι x))) := by
  have hz := h.loop
  pair_norm E h
  simp only [h.slide_cap, map_add, map_sub, map_smul, tmul_add, tmul_sub, tmul_smul, add_tmul,
    sub_tmul, ← smul_tmul']
  match_scalars <;> grind

/-- The braid relation passes to the extension. -/
theorem braid (h : IsBMW q q' r r' T Ω β) (hq : q * q' = 1) (hr : r * r' = 1) (x) :
    leg1 T' (leg2 T' (leg1 T' x)) = leg2 T' (leg1 T' (leg2 T' x)) :=
  LinearMap.congr_fun (f := leg1 T' ∘ₗ leg2 T' ∘ₗ leg1 T') (g := leg2 T' ∘ₗ leg1 T' ∘ₗ leg2 T')
    (E.ext3 (fun _ ha _ hb _ hc => E.braid0 h hq hr ha hb hc)
      (fun _ ha _ hb => E.braid1 h hq hr ha hb) (fun _ ha _ hb => E.braid2 h hq hr ha hb)
      (fun _ ha _ hb => E.braid3 h hq hr ha hb) (fun _ ha => E.braid4 h hq hr ha)
      (fun _ ha => E.braid5 h hq hr ha) (fun _ ha => E.braid6 h hq hr ha)
      (E.braid7 h hq hr)) x

lemma map_cup (h : IsBMW q q' r r' T Ω β) (hq : q * q' = 1) (hr : r * r' = 1) :
    T' Ω' = (r * q' ^ 2) • Ω' := by
  rw [E.cup, map_add, map_add, map_smul, E.fe, E.ef, E.ww, h.map_cup, map_smul]
  have := h.loop
  match_scalars <;> grind

lemma cap_map (h : IsBMW q q' r r' T Ω β) (hq : q * q' = 1) (hr : r * r' = 1) (x) :
    β' (T' x) = r * q' ^ 2 * β' x := by
  suffices β' ∘ₗ T' = (r * q' ^ 2) • β' from LinearMap.congr_fun this x
  have := h.loop
  refine E.ext2 ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> intros <;>
    simp only [LinearMap.comp_apply, LinearMap.smul_apply, E.ee, E.ff, E.ew, E.we, E.wf, E.fw,
      E.fe, E.ef, E.ww, map_add, map_sub, map_smul, E.cap_ee, E.cap_ff, E.cap_ew, E.cap_we,
      E.cap_wf, E.cap_fw, E.cap_fe, E.cap_ef, E.cap_ww, h.cap_map, smul_eq_mul] <;> grind

lemma skein (h : IsBMW q q' r r' T Ω β) (hq : q * q' = 1) (hr : r * r' = 1) (x) :
    T' (T' x) = x + (q - q') • T' x - ((q - q') * (r * q' ^ 2) * β' x) • Ω' := by
  suffices T' ∘ₗ T' = LinearMap.id + (q - q') • T' -
      ((q - q') * (r * q' ^ 2)) • ((LinearMap.toSpanSingleton R _ Ω') ∘ₗ β') by
    have e := LinearMap.congr_fun this x
    simp only [LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.add_apply,
      LinearMap.smul_apply, LinearMap.id_apply, LinearMap.toSpanSingleton_apply] at e
    rw [e, mul_smul _ (β' x)]
  have := h.loop
  refine E.ext2 ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> intros <;>
    simp only [LinearMap.comp_apply, LinearMap.smul_apply, LinearMap.sub_apply,
      LinearMap.add_apply, LinearMap.id_apply, LinearMap.toSpanSingleton_apply, E.cup, E.ee, E.ff,
      E.ew, E.we, E.wf, E.fw, E.fe, E.ef, E.ww, map_add, map_sub, map_smul, E.cap_ee, E.cap_ff,
      E.cap_ew, E.cap_we, E.cap_wf, E.cap_fw, E.cap_fe, E.cap_ef, E.cap_ww, h.cap_map, h.skein,
      h.map_cup] <;>
    match_scalars <;> grind

lemma loop (h : IsBMW q q' r r' T Ω β) (hq : q * q' = 1) (_hr : r * r' = 1) :
    (q - q') * β' Ω' = q - q' + r' * q ^ 2 - r * q' ^ 2 := by
  have := h.loop
  simp only [E.cup, map_add, map_smul, E.cap_fe, E.cap_ef, E.cap_ww, smul_eq_mul]
  grind

lemma zig (h : IsBMW q q' r r' T Ω β) (hq : q * q' = 1) (hr : r * r' = 1) (v) :
    cap1 β' (cup2 Ω' v) = v := by
  have hw := h.zig
  simp only [cup2_eq] at hw
  suffices cap1 β' ∘ₗ cup2 Ω' = LinearMap.id from LinearMap.congr_fun this v
  refine E.ext1 ?_ ?_ fun w => ?_ <;>
    simp only [LinearMap.comp_apply, LinearMap.id_apply, cup2_eq, E.cup, map_add, map_smul,
      pre_tmul, cap1_tmul, pre_j2, E.cap1_pre_e, E.cap1_pre_f, E.cap1_j3, hw, E.cap_ee,
      E.cap_ff, E.cap_ew, E.cap_we, E.cap_wf, E.cap_fw, E.cap_fe, E.cap_ef] <;>
    match_scalars <;> grind

lemma zag (h : IsBMW q q' r r' T Ω β) (hq : q * q' = 1) (hr : r * r' = 1) (v) :
    cap2 β' (cup1 Ω' v) = v := by
  have hw := h.zag
  simp only [cup1_eq] at hw
  suffices cap2 β' ∘ₗ cup1 Ω' = LinearMap.id from LinearMap.congr_fun this v
  refine E.ext1 ?_ ?_ fun w => ?_ <;>
    simp only [LinearMap.comp_apply, LinearMap.id_apply, cup1_eq, E.cup, map_add, map_smul,
      post_tmul, cap2_tmul, post_j2, E.cap2_post_e, E.cap2_post_f, E.cap2_j3, hw, E.cap_ee,
      E.cap_ff, E.cap_ew, E.cap_we, E.cap_wf, E.cap_fw, E.cap_fe, E.cap_ef] <;>
    match_scalars <;> grind

lemma slide_cup (h : IsBMW q q' r r' T Ω β) (_hq : q * q' = 1) (_hr : r * r' = 1) (v) :
    leg2 T' (cup1 Ω' v) =
    leg1 T' (cup2 Ω' v) - (q - q') • cup2 Ω' v + (q - q') • cup1 Ω' v := by
  suffices leg2 T' ∘ₗ cup1 Ω' = leg1 T' ∘ₗ cup2 Ω' - (q - q') • cup2 Ω' + (q - q') • cup1 Ω' from
    LinearMap.congr_fun this v
  have := h.loop
  refine E.ext1 ?_ ?_ fun w => ?_ <;>
    simp only [LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.add_apply,
      LinearMap.smul_apply, cup1_eq, cup2_eq, E.cup, map_add, map_sub, map_smul, pre_tmul,
      post_tmul, leg1_tmul, leg2_tmul, leg1_post, leg2_pre, E.ee, E.ff, E.ew, E.we, E.wf, E.fw,
      E.fe, E.ef, E.ww, E.leg1_pre_e, E.leg1_pre_f, E.leg2_post_e, E.leg2_post_f] <;>
    (try simp only [pre_j2, post_j2, E.leg1_j3, E.leg2_j3, h.zig, h.zag, h.slide_cup, map_add,
      map_sub, map_smul]) <;>
    match_scalars <;> grind

lemma slide_cap (h : IsBMW q q' r r' T Ω β) (hq : q * q' = 1) (hr : r * r' = 1) (x) :
    cap1 β' (leg2 T' x) =
    cap2 β' (leg1 T' x) - (q - q') • cap2 β' x + (q - q') • cap1 β' x := by
  suffices cap1 β' ∘ₗ leg2 T' = cap2 β' ∘ₗ leg1 T' - (q - q') • cap2 β' + (q - q') • cap1 β' from
    LinearMap.congr_fun this x
  have := h.loop
  refine E.ext3 ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  all_goals
    simp only [List.forall_mem_cons, List.not_mem_nil, false_imp_iff, implies_true, and_true,
      true_and, LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.add_apply,
      LinearMap.smul_apply]
    simp only [leg1_tmul, leg2_tmul, E.ee, E.ff, E.ew, E.we, E.wf, E.fw, E.fe, E.ef, map_add,
      map_sub, map_smul, pre_tmul, post_tmul, pre_j2, post_j2, E.leg1_j3, E.leg2_j3,
      E.leg1_pre_e, E.leg1_pre_f, E.leg1_mid_e, E.leg1_mid_f, E.leg2_mid_e, E.leg2_mid_f,
      E.leg2_post_e, E.leg2_post_f, leg1_post, leg2_pre, E.ww, cap1_tmul, cap2_tmul,
      cap1_post, cap2_pre, E.cap1_pre_e, E.cap1_pre_f, E.cap1_mid_e, E.cap1_mid_f, E.cap2_mid_e,
      E.cap2_mid_f, E.cap2_post_e, E.cap2_post_f, E.cap1_j3, E.cap2_j3, h.zig, h.zag, h.slide_cap,
      h.cap_map, E.cap_ee, E.cap_ff, E.cap_ew, E.cap_we, E.cap_wf, E.cap_fw, E.cap_fe, E.cap_ef,
      E.cap_ww]
  all_goals
    repeat' apply And.intro
  all_goals
    intros
    first | trivial | (match_scalars <;> grind)

/-- **The pair extension.** All the relations pass from `W` to `R e ⊕ W ⊕ R f`, with `r` replaced by
`r q⁻²`. -/
theorem isBMW (h : IsBMW q q' r r' T Ω β) (hq : q * q' = 1) (hr : r * r' = 1) :
    IsBMW q q' (r * q' ^ 2) (r' * q ^ 2) T' Ω' β' where
  braid := E.braid h hq hr
  map_cup := E.map_cup h hq hr
  cap_map := E.cap_map h hq hr
  skein := E.skein h hq hr
  loop := E.loop h hq hr
  zig := E.zig h hq hr
  zag := E.zag h hq hr
  slide_cup := E.slide_cup h hq hr
  slide_cap := E.slide_cap h hq hr

end IsPairExtension

end Step

end QOU.KohnoBCD.PairExtension
