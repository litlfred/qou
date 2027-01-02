import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.LinearAlgebra.TensorAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.RingTheory.Bialgebra.Basic
import MathlibExt.ColorBialgebra
import Mathlib.Algebra.RingQuot

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-!
# The structure theorem of Milnor and Moore

Over a commutative ring `k` containing `ℚ`, a cocommutative bialgebra with a connected exhaustive
coalgebra filtration is the universal enveloping algebra of its primitive elements.

* `IsColorBialgebra.existsUnique_algHom`: the universal property, for every commutation factor.
* `IsColorBialgebra.fromEnveloping_bijective`: the same as an isomorphism.
* `Bialgebra.lift_primitiveLie_bijective`: ordinary bialgebras, with Mathlib's universal enveloping
  algebra.
* `GradedBialgebra.fromEnveloping_bijective`: `ℕ`-graded connected bialgebras with the sign rule, as
  in the homology of an H-space.

The proof does not use the Poincaré–Birkhoff–Witt theorem, and no flatness or freeness is assumed.
Let `e` be the convolution logarithm of the identity, which has primitive values. A map `f` from
the primitive elements to an algebra that respects brackets extends to `exp (f ∘ e)`. For a
primitive `l`, the formula for the derivative of the exponential writes the logarithmic derivative
of `exp e` along `l` as a series of brackets of values of `e`, and it equals `l`. Since `f` respects
brackets, the logarithmic derivative of `exp (f ∘ e)` along `l` is `f l`, so
`exp (f ∘ e) (l x) = f l * exp (f ∘ e) x`. As the primitive elements generate, this map is
multiplicative.

## References

* J. Milnor and J. Moore, *On the structure of Hopf algebras*, Ann. of Math. 81 (1965), 211–264.
-/

open Finset TensorProduct

namespace IsColorBialgebra

open Coalgebra Convolution TruncExpLog

variable {k ι H B A : Type*} [CommRing k] [Algebra ℚ k] [AddCommMonoid ι] [DecidableEq ι] [Ring H]
  [Algebra k H] [Coalgebra k H] [Ring B] [Algebra k B] {χ : ι → ι → k} {𝒜 : ι → Submodule k H}
  [GradedAlgebra 𝒜] {T : H ⊗[k] H →ₗ[k] B} [Ring A] [Algebra k A]
  (h : IsColorBialgebra χ 𝒜 T) {F : ℕ → Submodule k H}
  (hF : IsCoalgebraFiltration F) (hF0 : F 0 ≤ Submodule.span k {(1 : H)})

/-- The map `x ↦ ε x • a`. -/
def _root_.Convolution.const (a : A) : Convolution k H A :=
  of ((LinearMap.toSpanSingleton k A a) ∘ₗ counit)

omit [Algebra ℚ k] in
theorem const_apply (a : A) (x : H) : (const a : Convolution k H A) x = counit (R := k) x • a := rfl

omit [Algebra ℚ k] in
theorem const_mul (a : A) (f : Convolution k H A) (x : H) :
    ((const a : Convolution k H A) * f) x = a * f x := by
  have : mulMap (lin (const (k := k) (H := H) a)) (lin f) =
      LinearMap.mulLeft k a ∘ₗ lin f ∘ₗ (TensorProduct.lid k H).toLinearMap ∘ₗ
        counit.rTensor H := by
    ext u v
    simp [const_apply (k := k) (H := H)]
  rw [mul_apply, this]; simp

/-- `f` satisfies `f [u, v] = [f u, f v]` for homogeneous primitive elements, where the brackets
are `u v - χ i j • v u`. -/
def IsColorLie (h : IsColorBialgebra χ 𝒜 T) (f : primitive k H →ₗ[k] A) : Prop :=
  ∀ i j (u v : primitive k H) (hu : (u : H) ∈ 𝒜 i) (hv : (v : H) ∈ 𝒜 j),
    f ⟨u * v - χ i j • (v * u), h.bracket_mem hu hv u.2 v.2⟩ = f u * f v - χ i j • (f v * f u)

omit [Algebra ℚ k] [DecidableEq ι] [GradedAlgebra 𝒜] in
include h in
theorem mem_vanish_of_mul_ident {M : ℕ} (hF : IsCoalgebraFiltration F)
    (hF0 : F 0 ≤ Submodule.span k {(1 : H)}) {g : Convolution k H H}
    (hg : g * ident ∈ vanish F M) : g ∈ vanish F M := by
  have : ∀ r, r ≤ M → g ∈ vanish F r := by
    intro r
    induction r with
    | zero => exact fun _ => vanish_zero g
    | succ r ih =>
      intro hr
      have h1 := mul_mem_vanish hF (ih (by omega)) (h.aug_mem hF0)
      have h2 := sub_mem (vanish_anti hr hg) h1
      convert h2 using 1
      rw [aug, mul_sub, mul_one]; abel
  exact this M le_rfl

section Der

variable {i : ι} {l : H} (hl : l ∈ 𝒜 i) (hl' : l ∈ primitive k H)
include hl hl'

/-- In `H`: the logarithmic derivative of the identity is the constant `l`. -/
theorem tadSum_logId (M : ℕ) :
    tadSum k M (h.sig i (h.logId hF hF0)) (h.logId hF hF0) (der l (h.logId hF hF0)) - const l ∈
      vanish F M := by
  set J : Convolution k H H := aug
  have hJ : J ∈ vanish F 1 := h.aug_mem hF0
  have hsJ : h.sig i J ∈ vanish F 1 := h.sig_mem hF0 i h.aug_one
  set w := logSum k M J with hw
  have hw1 : w 1 = 0 := by
    rw [hw, logSum, Convolution.sum_apply]
    refine sum_eq_zero fun n _ => ?_
    have h1 : (J ^ (n + 1)) (1 : H) = 0 := by
      rw [pow_succ', mul_apply, h.comul_one, mulMap_tmul, lin_apply, h.aug_one, zero_mul]
    rw [Convolution.smul_apply, h1, smul_zero]
  have hw' : w ∈ vanish F 1 := mem_vanish_one hF0 hw1
  have hsw : h.sig i w ∈ vanish F 1 := h.sig_mem hF0 i hw1
  have hd := fun a b => h.der_mul (A := H) hl hl' a b
  have h1 := h.der_one (A := H) hl'
  -- the derivative of `exp w`
  have s1 := twisted_expSum_sub_mem hF (h.sig i) (der l) h1 hd hw' hsw M
  obtain ⟨c, hc⟩ := expSum_logSum (k := k) J M
  have hc' : expSum k (M + 1) w = ident + J ^ (M + 1) * Polynomial.aeval J c := by
    rw [hw, hc]; congr 1; simp [J, aug]
  have s2 : der l (J ^ (M + 1) * Polynomial.aeval J c) ∈ vanish F M := by
    rw [hd, map_pow (h.sig i)]
    exact add_mem (mul_mem_vanish_left hF
      (by simpa using twisted_pow_mem hF (h.sig i) (der l) hd hJ hsJ (M + 1)) _)
      (vanish_anti (Nat.le_succ M) (mul_mem_vanish_left hF (pow_mem_vanish hF hsJ (M + 1)) _))
  have s3 : J ^ (M + 1) * Polynomial.aeval J c ∈ vanish F M :=
    vanish_anti (Nat.le_succ M) (mul_mem_vanish_left hF (pow_mem_vanish hF hJ (M + 1)) _)
  have s4 : der l (ident (k := k) (H := H)) = const l * ident := by
    ext x; rw [const_mul]; rfl
  have s5 : tadSum k M (h.sig i w) w (der l w) - const l ∈ vanish F M := by
    refine h.mem_vanish_of_mul_ident hF hF0 ?_
    rw [hc', map_add, s4] at s1
    have := sub_mem (sub_mem s2 s1)
      (mul_mem_vanish_right hF s3 (tadSum k M (h.sig i w) w (der l w)))
    convert this using 1
    simp only [sub_mul, mul_add]
    abel
  -- compare `w` with the full logarithm
  have t0 : h.logId hF hF0 - w ∈ vanish F M := vanish_anti (Nat.le_succ M) (log_sub_mem hF _ M)
  have t1 : h.sig i (h.logId hF hF0) - h.sig i w ∈ vanish F M := by
    have := series_comp_sub_mem hF (fun n => ((-1) ^ n * invSucc k n) • J ^ (n + 1))
      (fun n => Submodule.smul_mem _ _ (vanish_anti (Nat.le_succ n) (pow_mem_vanish hF hJ _)))
      (G := F) (m := M) (N := M) (r := 0) (twist χ 𝒜 i) (fun n => by
        have := Submodule.smul_mem _ (((-1) ^ n * invSucc k n))
          (vanish_anti (Nat.le_succ n) (pow_mem_vanish hF hsJ (n + 1)))
        rw [← map_pow] at this
        exact this) le_rfl
    convert this using 2
    all_goals (try rw [hw, logSum, map_sum]); rfl
  have t2 : der l (h.logId hF hF0) - der l w ∈ vanish F M := by
    have := series_comp_sub_mem hF (fun n => ((-1) ^ n * invSucc k n) • J ^ (n + 1))
      (fun n => Submodule.smul_mem _ _ (vanish_anti (Nat.le_succ n) (pow_mem_vanish hF hJ _)))
      (G := F) (m := M) (N := M) (r := 0) (LinearMap.mulLeft k l) (fun n => 
        Submodule.smul_mem _ (((-1) ^ n * invSucc k n))
          (twisted_pow_mem hF (h.sig i) (der l) hd hJ hsJ (n + 1))) le_rfl
    convert this using 2
    all_goals (try rw [hw, logSum, map_sum]); rfl
  convert add_mem (tadSum_sub_mem hF t1 t0 t2 M) s5 using 1
  abel

end Der

/-- `m'` is `f ∘ m`, where `m` has primitive values and raises the degree by `i`. -/
def Rel (𝒜 : ι → Submodule k H) (f : primitive k H →ₗ[k] A) (i : ι) (m : Convolution k H H)
    (m' : Convolution k H A) : Prop :=
  HasDegree 𝒜 i m ∧ ∀ x, ∃ hx : m x ∈ primitive k H, m' x = f ⟨m x, hx⟩

omit [Algebra ℚ k] [DecidableEq ι] [GradedAlgebra 𝒜] in
theorem Rel.smul {f : primitive k H →ₗ[k] A} {i : ι} {m m'} (c : k) (hm : Rel 𝒜 f i m m') :
    Rel 𝒜 f i (c • m) (c • m') :=
  ⟨fun j x hx => Submodule.smul_mem _ c (hm.1 j x hx), fun x => by
    obtain ⟨h1, h2⟩ := hm.2 x
    exact ⟨Submodule.smul_mem _ c h1, by rw [Convolution.smul_apply, h2, ← map_smul]; rfl⟩⟩

omit [Algebra ℚ k] [DecidableEq ι] [GradedAlgebra 𝒜] in
theorem Rel.sum {f : primitive k H →ₗ[k] A} {i : ι} {m : ℕ → Convolution k H H}
    {m' : ℕ → Convolution k H A} (hm : ∀ n, Rel 𝒜 f i (m n) (m' n)) (N : ℕ) :
    Rel 𝒜 f i (∑ n ∈ range N, m n) (∑ n ∈ range N, m' n) := by
  induction N with
  | zero =>
    exact ⟨fun j x _ => zero_mem (𝒜 (i + j)), fun x => ⟨zero_mem _, (map_zero f).symm⟩⟩
  | succ N ih =>
    rw [sum_range_succ, sum_range_succ]
    refine ⟨fun j x hx => add_mem (ih.1 j x hx) ((hm N).1 j x hx), fun x => ?_⟩
    obtain ⟨h1, h2⟩ := ih.2 x
    obtain ⟨h3, h4⟩ := (hm N).2 x
    exact ⟨add_mem h1 h3, by rw [Convolution.add_apply, h2, h4, ← map_add]; rfl⟩

omit [Algebra ℚ k] in
/-- `f` carries twisted commutators in `H` to twisted commutators in `A`. This is where
cocommutativity enters. -/
theorem Rel.tad_rel {f : primitive k H →ₗ[k] A} (hf : IsColorLie h f) {i : ι}
    {e m : Convolution k H H} {y m' : Convolution k H A} (he : Rel 𝒜 f 0 e y)
    (hm : Rel 𝒜 f i m m') :
    Rel 𝒜 f i (tad (k := k) (h.sig i e) e m) (tad (k := k) (h.sig i y) y m') := by
  constructor
  · rw [tad_apply]
    have hs : HasDegree 𝒜 0 (h.sig i e) := fun j x hx => by
      rw [h.sig_apply, twist_apply χ i hx, map_smul]; exact Submodule.smul_mem _ _ (he.1 j x hx)
    intro j x hx
    have h1 := h.hasDegree_mul hs hm.1 j x hx
    have h2 := h.hasDegree_mul hm.1 he.1 j x hx
    rw [zero_add] at h1
    rw [add_zero] at h2
    exact sub_mem h1 h2
  · -- both sides, as maps on `H ⊗ H`
    let Ψ : H ⊗[k] H →ₗ[k] H := mulMap (lin (h.sig i e)) (lin m) - mulMap (lin m) (lin e) ∘ₗ braid χ 𝒜
    let Ψ' : H ⊗[k] H →ₗ[k] A :=
      mulMap (lin (h.sig i y)) (lin m') - mulMap (lin m') (lin y) ∘ₗ braid χ 𝒜
    have key : ∀ t, ∃ ht : Ψ t ∈ primitive k H, Ψ' t = f ⟨Ψ t, ht⟩ := by
      let S : Submodule k (H ⊗[k] H) :=
        { carrier := {t | ∃ ht : Ψ t ∈ primitive k H, Ψ' t = f ⟨Ψ t, ht⟩}
          add_mem' := by
            rintro a b ⟨h1, h2⟩ ⟨h3, h4⟩
            refine ⟨by rw [map_add]; exact add_mem h1 h3, ?_⟩
            rw [map_add, h2, h4, ← map_add]; congr 1; ext; exact (map_add Ψ a b).symm
          zero_mem' := by
            refine ⟨by rw [map_zero]; exact zero_mem _, ?_⟩
            rw [map_zero, ← map_zero f]; congr 1; ext; exact (map_zero Ψ).symm
          smul_mem' := by
            rintro c a ⟨h1, h2⟩
            refine ⟨by rw [map_smul]; exact Submodule.smul_mem _ c h1, ?_⟩
            rw [map_smul, h2, ← map_smul]; congr 1; ext; exact (map_smul Ψ c a).symm }
      refine fun t => top_le_of_homogeneous (𝒜 := 𝒜) (S := S) (fun p r a ha b hb => ?_) t
      obtain ⟨h1, h2⟩ := he.2 a
      obtain ⟨h3, h4⟩ := hm.2 b
      have ha' := he.1 p a ha
      rw [zero_add] at ha'
      have hb' := hm.1 r b hb
      have hχ : χ i p * χ p (i + r) = χ p r := by
        rw [h.factor.add_right, ← mul_assoc, h.factor.symm, one_mul]
      have e1 : Ψ (a ⊗ₜ b) = χ i p • (e a * m b - χ p (i + r) • (m b * e a)) := by
        change mulMap _ _ (a ⊗ₜ b) - mulMap (lin m) (lin e) (braid χ 𝒜 (a ⊗ₜ b)) = _
        rw [braid_tmul χ ha hb, map_smul, mulMap_tmul, mulMap_tmul, lin_apply, h.sig_apply,
          twist_apply χ i ha, map_smul, smul_mul_assoc, smul_sub, smul_smul, hχ]
        rfl
      have e2 : Ψ' (a ⊗ₜ b) = χ i p • (y a * m' b - χ p (i + r) • (m' b * y a)) := by
        change mulMap _ _ (a ⊗ₜ b) - mulMap (lin m') (lin y) (braid χ 𝒜 (a ⊗ₜ b)) = _
        rw [braid_tmul χ ha hb, map_smul, mulMap_tmul, mulMap_tmul, lin_apply, h.sig_apply,
          twist_apply χ i ha, map_smul, smul_mul_assoc, smul_sub, smul_smul, hχ]
        rfl
      have hb1 := h.bracket_mem ha' hb' h1 h3
      refine ⟨by rw [e1]; exact Submodule.smul_mem _ _ hb1, ?_⟩
      have := hf p (i + r) ⟨e a, h1⟩ ⟨m b, h3⟩ ha' hb'
      rw [e2, h2, h4, ← this, ← map_smul]
      congr 1; ext; exact e1.symm
    intro x
    obtain ⟨h1, h2⟩ := key (comul x)
    have e1 : Ψ (comul x) = tad (k := k) (h.sig i e) e m x := by
      change _ - mulMap (lin m) (lin e) (braid χ 𝒜 (comul x)) = _
      rw [h.braid_comul]; rfl
    have e2 : Ψ' (comul x) = tad (k := k) (h.sig i y) y m' x := by
      change _ - mulMap (lin m') (lin y) (braid χ 𝒜 (comul x)) = _
      rw [h.braid_comul]; rfl
    refine ⟨e1 ▸ h1, ?_⟩
    rw [← e2, h2]
    congr 1; ext; exact e1

theorem Rel.tadSum_rel {f : primitive k H →ₗ[k] A} (hf : IsColorLie h f) {i : ι}
    {e m : Convolution k H H} {y m' : Convolution k H A} (he : Rel 𝒜 f 0 e y)
    (hm : Rel 𝒜 f i m m') (N : ℕ) :
    Rel 𝒜 f i (tadSum k N (h.sig i e) e m) (tadSum k N (h.sig i y) y m') := by
  have hp : ∀ n, Rel 𝒜 f i ((tad (k := k) (h.sig i e) e ^ n) m)
      ((tad (k := k) (h.sig i y) y ^ n) m') := by
    intro n
    induction n with
    | zero => exact hm
    | succ n ih =>
      rw [pow_succ', pow_succ', Module.End.mul_apply, Module.End.mul_apply]
      exact Rel.tad_rel h hf he ih
  exact Rel.sum (fun n => Rel.smul _ (hp n)) N

section Values

omit [Algebra ℚ k] [DecidableEq ι] [GradedAlgebra 𝒜] in
include h in
theorem mul_apply_one (a b : Convolution k H A) : (a * b) 1 = a 1 * b 1 := by
  rw [mul_apply, h.comul_one]; rfl

omit [Algebra ℚ k] in
theorem _root_.Convolution.mul_apply_primitive (a b : Convolution k H A) {l : H}
    (hl : l ∈ primitive k H) : (a * b) l = a l * b 1 + a 1 * b l := by
  rw [mul_apply, mem_primitive.1 hl, map_add]; rfl

omit [Algebra ℚ k] [DecidableEq ι] [GradedAlgebra 𝒜] in
include h in
theorem pow_succ_apply_one {y : Convolution k H A} (hy : y 1 = 0) (n : ℕ) :
    (y ^ (n + 1)) (1 : H) = 0 := by
  rw [pow_succ, h.mul_apply_one, hy, mul_zero]

omit [Algebra ℚ k] [DecidableEq ι] [GradedAlgebra 𝒜] in
include h in
theorem pow_apply_primitive {y : Convolution k H A} (hy : y 1 = 0) {l : H}
    (hl : l ∈ primitive k H) (n : ℕ) : (y ^ (n + 2)) l = 0 := by
  rw [pow_succ, mul_apply_primitive _ _ hl, hy, h.pow_succ_apply_one hy, mul_zero, zero_mul,
    add_zero]

omit [DecidableEq ι] [GradedAlgebra 𝒜] in
include h in
theorem log_apply_one {y : Convolution k H A} (hy' : y ∈ vanish F 1) (hy : y 1 = 0) :
    log hF y hy' 1 = 0 := by
  refine (series_apply hF _ _ (1 : H) 0 fun n _ => ?_).trans (sum_range_zero _)
  rw [Convolution.smul_apply, h.pow_succ_apply_one hy, smul_zero]

omit [DecidableEq ι] [GradedAlgebra 𝒜] in
include h in
theorem log_apply_primitive {y : Convolution k H A} (hy' : y ∈ vanish F 1) (hy : y 1 = 0) {l : H}
    (hl : l ∈ primitive k H) : log hF y hy' l = y l := by
  refine (series_apply hF _ _ l 1 fun n hn => ?_).trans ?_
  · obtain ⟨n, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    rw [Convolution.smul_apply, h.pow_apply_primitive hy hl, smul_zero]
  · rw [sum_range_one, Convolution.smul_apply, zero_add, pow_one]; simp

omit [DecidableEq ι] [GradedAlgebra 𝒜] in
include h in
theorem exp_apply_one {y : Convolution k H A} (hy' : y ∈ vanish F 1) (hy : y 1 = 0) :
    exp hF y hy' 1 = 1 := by
  refine (series_apply hF _ _ (1 : H) 1 fun n hn => ?_).trans ?_
  · obtain ⟨n, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    rw [Convolution.smul_apply, h.pow_succ_apply_one hy, smul_zero]
  · rw [sum_range_one, Convolution.smul_apply, pow_zero, one_apply, h.counit_one]; simp

omit [DecidableEq ι] [GradedAlgebra 𝒜] in
include h in
theorem exp_apply_primitive {y : Convolution k H A} (hy' : y ∈ vanish F 1) (hy : y 1 = 0) {l : H}
    (hl : l ∈ primitive k H) : exp hF y hy' l = y l := by
  refine (series_apply hF _ _ l 2 fun n hn => ?_).trans ?_
  · obtain ⟨n, rfl⟩ : ∃ m, n = m + 2 := ⟨n - 2, by omega⟩
    rw [Convolution.smul_apply, h.pow_apply_primitive hy hl, smul_zero]
  · rw [sum_range_succ, sum_range_one, Convolution.smul_apply, Convolution.smul_apply, pow_zero, pow_one, one_apply,
      h.counit_primitive hl]; simp

omit [DecidableEq ι] [GradedAlgebra 𝒜] in
theorem logId_apply_primitive {l : H} (hl : l ∈ primitive k H) : h.logId hF hF0 l = l := by
  refine (h.log_apply_primitive hF (h.aug_mem hF0) h.aug_one hl).trans ?_
  change l - algebraMap k H (counit l) = l
  rw [h.counit_primitive hl, _root_.map_zero, sub_zero]

end Values

/-- The composite `H → P(H) → A` of the logarithm and `f`. -/
noncomputable def pushLog (f : primitive k H →ₗ[k] A) : Convolution k H A :=
  of (f ∘ₗ (lin (h.logId hF hF0)).codRestrict _ (h.logId_mem_primitive hF hF0))

theorem pushLog_rel (f : primitive k H →ₗ[k] A) :
    Rel 𝒜 f 0 (h.logId hF hF0) (h.pushLog hF hF0 f) :=
  ⟨h.hasDegree_logId hF hF0, fun x => ⟨h.logId_mem_primitive hF hF0 x, rfl⟩⟩

theorem pushLog_one (f : primitive k H →ₗ[k] A) : h.pushLog hF hF0 f 1 = 0 := by
  obtain ⟨h1, h2⟩ := (h.pushLog_rel hF hF0 f).2 1
  rw [h2, ← map_zero f]; congr 1; ext; exact h.log_apply_one hF (h.aug_mem hF0) h.aug_one

theorem pushLog_mem (f : primitive k H →ₗ[k] A) : h.pushLog hF hF0 f ∈ vanish F 1 :=
  mem_vanish_one hF0 (h.pushLog_one hF hF0 f)

/-- The extension of `f` to `H`, as a linear map: the exponential of `f ∘ log`. -/
noncomputable def extend (f : primitive k H →ₗ[k] A) : Convolution k H A :=
  exp hF _ (h.pushLog_mem hF hF0 f)

theorem extend_one (f : primitive k H →ₗ[k] A) : h.extend hF hF0 f 1 = 1 :=
  h.exp_apply_one hF _ (h.pushLog_one hF hF0 f)

theorem extend_primitive (f : primitive k H →ₗ[k] A) (l : primitive k H) :
    h.extend hF hF0 f l = f l := by
  refine (h.exp_apply_primitive hF _ (h.pushLog_one hF hF0 f) l.2).trans ?_
  obtain ⟨h1, h2⟩ := (h.pushLog_rel hF hF0 f).2 l
  rw [h2]; congr 1; ext; exact h.logId_apply_primitive hF hF0 l.2

theorem extend_mul {f : primitive k H →ₗ[k] A} (hf : IsColorLie h f) {i : ι} (l : primitive k H)
    (hl : (l : H) ∈ 𝒜 i) (x : H) : h.extend hF hF0 f (l * x) = f l * h.extend hF hF0 f x := by
  have goal : der (l : H) (h.extend hF hF0 f) = const (f l) * h.extend hF hF0 f := by
    refine eq_of_vanish hF fun M => ?_
    set y := h.pushLog hF hF0 f
    have hy : y ∈ vanish F 1 := h.pushLog_mem hF hF0 f
    have hs : h.sig i y ∈ vanish F 1 := h.sig_mem hF0 i (h.pushLog_one hF hF0 f)
    have hd := fun a b => h.der_mul (A := A) hl l.2 a b
    have s1 := twisted_expSum_sub_mem hF (h.sig i) (der (l : H)) (h.der_one l.2) hd hy hs M
    have s2 : h.extend hF hF0 f - expSum k (M + 1) y ∈ vanish F M :=
      exp_sub_mem hF hy (Nat.le_succ M)
    have s3 : der (l : H) (h.extend hF hF0 f) - der (l : H) (expSum k (M + 1) y) ∈ vanish F M := by
      have := series_comp_sub_mem hF (fun n => dpOne k n • y ^ n)
        (fun n => Submodule.smul_mem _ _ (pow_mem_vanish hF hy n))
        (G := F) (m := M) (N := M + 1) (r := 1) (LinearMap.mulLeft k (l : H)) (fun n =>
          Submodule.smul_mem _ (dpOne k n)
            (twisted_pow_mem hF (h.sig i) (der (l : H)) hd hy hs n)) le_rfl
      convert this using 2
      all_goals (try rw [expSum, map_sum]); rfl
    have hr : Rel 𝒜 f i (der (l : H) (h.logId hF hF0)) (der (l : H) y) := by
      refine ⟨fun j x hx => ?_, fun x => (h.pushLog_rel hF hF0 f).2 (l * x)⟩
      have := h.hasDegree_logId hF hF0 (i + j) (l * x) (SetLike.mul_mem_graded hl hx)
      rwa [zero_add] at this
    have s4 : tadSum k M (h.sig i y) y (der (l : H) y) - const (f l) ∈ vanish F M := by
      intro n hn x hx
      have h1 := h.tadSum_logId hF hF0 hl l.2 M n hn x hx
      rw [Convolution.sub_apply, sub_eq_zero] at h1 ⊢
      obtain ⟨h2, h3⟩ := (Rel.tadSum_rel h hf (h.pushLog_rel hF hF0 f) hr M).2 x
      rw [h3, const_apply, ← map_smul]
      congr 1; ext; exact h1
    have := add_mem (add_mem s3 s1) (sub_mem (mul_mem_vanish_left hF s4 (expSum k (M + 1) y))
      (mul_mem_vanish_right hF s2 (const (f l))))
    convert this using 1
    simp only [sub_mul, mul_sub]
    abel
  have := congrArg (fun g => g x) goal
  simpa [der_apply, const_mul] using this

include h hF hF0 in
/-- The homogeneous primitive elements generate `H` as an algebra. -/
theorem adjoin_eq_top :
    Algebra.adjoin k {l : H | l ∈ primitive k H ∧ ∃ i, l ∈ 𝒜 i} = ⊤ := by
  set S := Algebra.adjoin k {l : H | l ∈ primitive k H ∧ ∃ i, l ∈ 𝒜 i}
  have h1 : ∀ x, h.logId hF hF0 x ∈ S := by
    intro x
    induction x using DirectSum.Decomposition.inductionOn 𝒜 with
    | zero => rw [map_zero]; exact zero_mem _
    | add x y hx hy => rw [map_add]; exact add_mem hx hy
    | homogeneous a =>
      have h2 := h.hasDegree_logId hF hF0 _ _ a.2
      exact Algebra.subset_adjoin (R := k) (Set.mem_setOf.2
        (And.intro (h.logId_mem_primitive hF hF0 a) (Exists.intro _ h2)))
  refine Algebra.eq_top_iff.2 fun x => ?_
  obtain ⟨n, hn⟩ := hF.exhaustive x
  have h2 := exp_sub_mem hF (h.logId_mem hF hF0) (le_refl (n + 1)) n (Nat.lt_succ_self n) x hn
  rw [h.exp_logId, Convolution.sub_apply, sub_eq_zero, expSum, Convolution.sum_apply] at h2
  have h3 : (ident : Convolution k H H) x = x := rfl
  rw [← h3, h2]
  exact sum_mem fun m _ => S.smul_mem (Convolution.pow_mem S h1 m x) _

include hF hF0 in
/-- **The theorem of Milnor and Moore**, for every commutation factor: a connected cocommutative
bialgebra over a commutative ring containing `ℚ` is the universal enveloping algebra of its
primitive elements. Every linear map from the primitive elements to an algebra that respects
brackets extends uniquely to an algebra map. -/
theorem existsUnique_algHom {f : primitive k H →ₗ[k] A} (hf : IsColorLie h f) :
    ∃! φ : H →ₐ[k] A, ∀ l : primitive k H, φ l = f l := by
  have hS := h.adjoin_eq_top hF hF0
  have hm : ∀ x y, h.extend hF hF0 f (x * y) = h.extend hF hF0 f x * h.extend hF hF0 f y := by
    let S : Subalgebra k H :=
      { carrier := {x | ∀ y, h.extend hF hF0 f (x * y) = h.extend hF hF0 f x * h.extend hF hF0 f y}
        mul_mem' := fun {a b} ha hb y => by rw [mul_assoc, ha, hb, ha, mul_assoc]
        add_mem' := fun {a b} ha hb y => by rw [add_mul, map_add, ha, hb, map_add, add_mul]
        algebraMap_mem' := fun r y => by
          rw [Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul, map_smul, map_smul,
            h.extend_one, smul_mul_assoc, one_mul] }
    have : (⊤ : Subalgebra k H) ≤ S := by
      rw [← hS]
      refine Algebra.adjoin_le ?_
      rintro l ⟨hl, i, hi⟩ y
      have h1 := h.extend_mul hF hF0 hf ⟨l, hl⟩ hi 1
      rw [mul_one, h.extend_one, mul_one] at h1
      rw [h1]
      exact h.extend_mul hF hF0 hf ⟨l, hl⟩ hi y
    exact fun x => this (Algebra.mem_top)
  refine ⟨AlgHom.ofLinearMap (lin (h.extend hF hF0 f)) (h.extend_one hF hF0 f) hm, ?_, ?_⟩
  · exact h.extend_primitive hF hF0 f
  · intro ψ hψ
    refine AlgHom.ext_of_adjoin_eq_top hS ?_
    rintro l ⟨hl, -⟩
    exact (hψ ⟨l, hl⟩).trans (h.extend_primitive hF hF0 f ⟨l, hl⟩).symm

end IsColorBialgebra

open TensorProduct

namespace IsColorBialgebra

open Coalgebra Convolution

section Enveloping

variable {k ι H B A : Type*} [CommRing k] [AddCommMonoid ι] [DecidableEq ι] [Ring H]
  [Algebra k H] [Coalgebra k H] [Ring B] [Algebra k B] {χ : ι → ι → k} {𝒜 : ι → Submodule k H}
  [GradedAlgebra 𝒜] {T : H ⊗[k] H →ₗ[k] B} [Ring A] [Algebra k A]
  (h : IsColorBialgebra χ 𝒜 T)

/-- The relations `u v - χ i j • v u = [u, v]` in the tensor algebra of the primitive elements. -/
inductive EnvelopingRel : TensorAlgebra k (primitive k H) → TensorAlgebra k (primitive k H) → Prop
  | bracket (i j : ι) (u v : primitive k H) (hu : (u : H) ∈ 𝒜 i) (hv : (v : H) ∈ 𝒜 j) :
    EnvelopingRel (TensorAlgebra.ι k u * TensorAlgebra.ι k v -
        χ i j • (TensorAlgebra.ι k v * TensorAlgebra.ι k u))
      (TensorAlgebra.ι k ⟨u * v - χ i j • (v * u), h.bracket_mem hu hv u.2 v.2⟩)

/-- The enveloping algebra of the primitive elements: the tensor algebra modulo the relations
`u v - χ i j • v u = [u, v]` for homogeneous `u` and `v`. -/
abbrev Enveloping : Type _ := RingQuot (EnvelopingRel h)

/-- The inclusion of the primitive elements in their enveloping algebra. -/
noncomputable def toEnveloping : primitive k H →ₗ[k] Enveloping h :=
  (RingQuot.mkAlgHom k (EnvelopingRel h)).toLinearMap ∘ₗ TensorAlgebra.ι k

theorem isColorLie_toEnveloping : IsColorLie h (toEnveloping h) := by
  intro i j u v hu hv
  have := RingQuot.mkAlgHom_rel k (EnvelopingRel.bracket (h := h) i j u v hu hv)
  simp only [map_sub, map_smul, map_mul] at this
  exact this.symm

theorem isColorLie_subtype : IsColorLie h (primitive k H).subtype := fun _ _ _ _ _ _ => rfl

/-- The algebra map from the enveloping algebra to `H` that extends the inclusion. -/
noncomputable def fromEnveloping : Enveloping h →ₐ[k] H :=
  RingQuot.liftAlgHom k ⟨TensorAlgebra.lift k (primitive k H).subtype, by
    rintro _ _ ⟨i, j, u, v, hu, hv⟩
    simp⟩

theorem fromEnveloping_toEnveloping (l : primitive k H) :
    fromEnveloping h (toEnveloping h l) = l := by
  simp [fromEnveloping, toEnveloping]

theorem enveloping_hom_ext {φ ψ : Enveloping h →ₐ[k] A}
    (H : ∀ l, φ (toEnveloping h l) = ψ (toEnveloping h l)) : φ = ψ := by
  refine RingQuot.ringQuot_ext' _ _ _ (TensorAlgebra.hom_ext (LinearMap.ext H))

/-- **The theorem of Milnor and Moore** for a general commutation factor: the enveloping algebra of
the primitive elements maps isomorphically to `H`. -/
theorem fromEnveloping_bijective [Algebra ℚ k] {F : ℕ → Submodule k H}
    (hF : IsCoalgebraFiltration F) (hF0 : F 0 ≤ Submodule.span k {(1 : H)}) :
    Function.Bijective (fromEnveloping h) := by
  obtain ⟨φ, hφ, -⟩ := h.existsUnique_algHom hF hF0 h.isColorLie_toEnveloping
  have h1 : φ.comp (fromEnveloping h) = AlgHom.id k _ := by
    refine enveloping_hom_ext h fun l => ?_
    rw [AlgHom.comp_apply, h.fromEnveloping_toEnveloping, hφ, AlgHom.id_apply]
  have h2 : (fromEnveloping h).comp φ = AlgHom.id k _ := by
    refine (h.existsUnique_algHom hF hF0 h.isColorLie_subtype).unique (fun l => ?_) fun l => rfl
    rw [AlgHom.comp_apply, hφ, h.fromEnveloping_toEnveloping]; rfl
  exact ⟨Function.LeftInverse.injective (g := φ) fun x => DFunLike.congr_fun h1 x,
    Function.RightInverse.surjective (g := φ) fun x => DFunLike.congr_fun h2 x⟩

end Enveloping

end IsColorBialgebra

/-! ### Ordinary bialgebras -/

namespace Bialgebra

open Coalgebra Convolution

variable (k H : Type*) [CommRing k] [Ring H] [Bialgebra k H]

/-- All of `H`, in the only degree. -/
def trivialGrading : Unit → Submodule k H := fun _ => ⊤

instance : GradedAlgebra (trivialGrading k H) where
  one_mem := trivial
  mul_mem _ _ _ _ _ _ := trivial
  decompose' x := DirectSum.of (fun i => trivialGrading k H i) () ⟨x, trivial⟩
  left_inv x := by simp
  right_inv x := by
    induction x using DirectSum.induction_on with
    | zero => rw [map_zero]; exact map_zero (DirectSum.of (fun i => trivialGrading k H i) ())
    | of i x => simp
    | add x y hx hy =>
      rw [map_add]
      conv_rhs => rw [← hx, ← hy, ← map_add]
      rfl

variable [IsCocomm k H]

theorem isColorBialgebra :
    IsColorBialgebra (fun _ _ : Unit => (1 : k)) (trivialGrading k H) LinearMap.id where
  factor := ⟨fun _ _ _ => (one_mul 1).symm, fun _ _ => one_mul 1⟩
  injective := Function.injective_id
  tmul_one := rfl
  tmul_mul _ _ _ _ _ _ _ _ := by simp
  comul_one := Bialgebra.comul_one
  comul_mul := Bialgebra.comul_mul
  counit_one := Bialgebra.counit_one
  counit_mul := Bialgebra.counit_mul
  counit_eq_zero i hi := absurd rfl hi
  comul_mem _ x _ := by
    induction comul (R := k) x with
    | add x y hx hy => exact add_mem hx hy
    | tmul a b => exact tmul_mem_tensorDegree (i := ()) (j := ()) trivial trivial
  cocomm β hβ x := by
    have : β = (TensorProduct.comm k H H).toLinearMap := by
      ext a b; simpa using hβ () () a trivial b trivial
    rw [this]; exact Coalgebra.comm_comul k x

omit [IsCocomm k H] in
theorem lie_mem_primitive {u v : H} (hu : u ∈ primitive k H) (hv : v ∈ primitive k H) :
    ⁅u, v⁆ ∈ primitive k H := by
  rw [mem_primitive] at *
  rw [Ring.lie_def, map_sub, Bialgebra.comul_mul, Bialgebra.comul_mul, hu, hv]
  simp only [add_mul, mul_add, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one, sub_tmul,
    tmul_sub]
  abel

omit [IsCocomm k H] in
/-- The Lie algebra of primitive elements of a bialgebra. -/
def primitiveLie : LieSubalgebra k H :=
  { primitive k H with lie_mem' := lie_mem_primitive k H }

variable {k H}

omit [IsCocomm k H] in
/-- **The theorem of Milnor and Moore**, for ordinary bialgebras: over a commutative ring
containing `ℚ`, a cocommutative bialgebra with a connected exhaustive coalgebra filtration is the
universal enveloping algebra of its Lie algebra of primitive elements. -/
theorem lift_primitiveLie_bijective [Algebra ℚ k] [IsCocomm k H] {F : ℕ → Submodule k H}
    (hF : IsCoalgebraFiltration F) (hF0 : F 0 ≤ Submodule.span k {(1 : H)}) :
    Function.Bijective (UniversalEnvelopingAlgebra.lift k (primitiveLie k H).incl) := by
  have h := isColorBialgebra k H
  let f : primitive k H →ₗ[k] UniversalEnvelopingAlgebra k (primitiveLie k H) :=
    (UniversalEnvelopingAlgebra.ι k : primitiveLie k H →ₗ⁅k⁆ _).toLinearMap
  have hf : IsColorBialgebra.IsColorLie h f := by
    intro i j u v hu hv
    have h1 := (UniversalEnvelopingAlgebra.ι k).map_lie (⟨u, u.2⟩ : primitiveLie k H)
      (⟨v, v.2⟩ : primitiveLie k H)
    rw [Ring.lie_def] at h1
    have h2 : (u : H) * v - (1 : k) • ((v : H) * u) = ⁅(u : H), (v : H)⁆ := by
      rw [one_smul, Ring.lie_def]
    refine (congrArg f (Subtype.ext h2 : _ = (⟨_, lie_mem_primitive k H u.2 v.2⟩ :
      primitive k H))).trans (h1.trans ?_)
    change _ = f u * f v - (1 : k) • (f v * f u)
    rw [one_smul]; rfl
  obtain ⟨φ, hφ, -⟩ := h.existsUnique_algHom hF hF0 hf
  set ψ := UniversalEnvelopingAlgebra.lift k (primitiveLie k H).incl
  have hψ : ∀ l, ψ (UniversalEnvelopingAlgebra.ι k l) = l :=
    fun l => UniversalEnvelopingAlgebra.lift_ι_apply k _ l
  have h1 : φ.comp ψ = AlgHom.id k _ := by
    refine UniversalEnvelopingAlgebra.hom_ext k (LieHom.ext fun l => ?_)
    change φ (ψ (UniversalEnvelopingAlgebra.ι k l)) = _
    rw [hψ]; exact hφ l
  have h2 : ψ.comp φ = AlgHom.id k _ := by
    refine (h.existsUnique_algHom hF hF0 h.isColorLie_subtype).unique (fun l => ?_) fun l => rfl
    rw [AlgHom.comp_apply, hφ]; exact hψ l
  exact ⟨Function.LeftInverse.injective (g := φ) fun x => DFunLike.congr_fun h1 x,
    Function.RightInverse.surjective (g := φ) fun x => DFunLike.congr_fun h2 x⟩

end Bialgebra

open TensorProduct

/-! ### Graded bialgebras with the sign rule -/

namespace GradedBialgebra

open Coalgebra Convolution

variable {k ι H : Type*} [CommRing k] [CommSemiring ι] [DecidableEq ι] [Module ι (Additive ℤˣ)]
  [Ring H] [Algebra k H] [Coalgebra k H] (𝒜 : ι → Submodule k H) [GradedAlgebra 𝒜]

/-- The sign `(-1) ^ (i * j)`, in `k`. -/
def sign (k : Type*) [CommRing k] {ι : Type*} [CommSemiring ι] [Module ι (Additive ℤˣ)] (i j : ι) :
    k := (((-1 : ℤˣ) ^ (i * j) : ℤˣ) : ℤ)

/-- `H` is a graded algebra and a graded coalgebra whose comultiplication is an algebra map to the
graded tensor product, and which is cocommutative with the sign rule. -/
structure IsGradedCocommBialgebra : Prop where
  comul_one : comul (R := k) (1 : H) = 1 ⊗ₜ 1
  comul_mul : ∀ x y : H, GradedTensorProduct.of k 𝒜 𝒜 (comul (x * y)) =
    GradedTensorProduct.of k 𝒜 𝒜 (comul x) * GradedTensorProduct.of k 𝒜 𝒜 (comul y)
  counit_one : counit (R := k) (1 : H) = 1
  counit_mul : ∀ x y : H, counit (R := k) (x * y) = counit x * counit y
  counit_eq_zero : ∀ i, i ≠ 0 → ∀ x ∈ 𝒜 i, counit (R := k) x = 0
  comul_mem : ∀ i, ∀ x ∈ 𝒜 i, comul (R := k) x ∈ tensorDegree 𝒜 i
  cocomm : ∀ x : H, GradedTensorProduct.comm 𝒜 𝒜 (GradedTensorProduct.of k 𝒜 𝒜 (comul x)) =
    GradedTensorProduct.of k 𝒜 𝒜 (comul x)

variable {𝒜}

theorem isColorBialgebra (h : IsGradedCocommBialgebra 𝒜) :
    IsColorBialgebra (sign k) 𝒜 (GradedTensorProduct.of k 𝒜 𝒜).toLinearMap where
  factor := ⟨fun i j l => by rw [sign, sign, sign, mul_add, uzpow_add]; push_cast; rfl,
    fun i j => by
      rw [sign, sign, mul_comm j i, ← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp⟩
  injective := (GradedTensorProduct.of k 𝒜 𝒜).injective
  tmul_one := rfl
  tmul_mul i j b hb c hc a d := by
    have := GradedTensorProduct.tmul_coe_mul_coe_tmul 𝒜 𝒜 a ⟨b, hb⟩ ⟨c, hc⟩ d
    refine this.trans ?_
    rw [sign, Int.cast_smul_eq_zsmul]; rfl
  comul_one := h.comul_one
  comul_mul := h.comul_mul
  counit_one := h.counit_one
  counit_mul := h.counit_mul
  counit_eq_zero := h.counit_eq_zero
  comul_mem := h.comul_mem
  cocomm β hβ x := by
    have : ∀ t, β t = (GradedTensorProduct.of k 𝒜 𝒜).symm
        (GradedTensorProduct.comm 𝒜 𝒜 (GradedTensorProduct.of k 𝒜 𝒜 t)) := by
      refine IsColorBialgebra.tensor_ext (𝒜 := 𝒜)
        (g := (GradedTensorProduct.of k 𝒜 𝒜).symm.toLinearMap ∘ₗ
        (GradedTensorProduct.comm 𝒜 𝒜).toLinearMap ∘ₗ (GradedTensorProduct.of k 𝒜 𝒜).toLinearMap)
        fun i j a ha b hb => ?_
      have := GradedTensorProduct.comm_coe_tmul_coe (R := k) 𝒜 𝒜 ⟨a, ha⟩ ⟨b, hb⟩
      rw [hβ i j a ha b hb, sign, Int.cast_smul_eq_zsmul, mul_comm i j]
      exact this.symm
    rw [this, h.cocomm]; rfl

end GradedBialgebra

/-- The filtration by degree of a graded coalgebra. -/
theorem Convolution.isCoalgebraFiltration_of_graded {k H : Type*} [CommRing k] [AddCommGroup H]
    [Module k H] [Coalgebra k H] (𝒜 : ℕ → Submodule k H) (hsup : ⨆ i, 𝒜 i = ⊤)
    (hΔ : ∀ i, ∀ x ∈ 𝒜 i, Coalgebra.comul (R := k) x ∈ tensorDegree 𝒜 i) :
    IsCoalgebraFiltration fun n => ⨆ i ≤ n, 𝒜 i where
  mono m n hmn := biSup_mono fun i hi => hi.trans hmn
  exhaustive x := by
    have hx : x ∈ ⨆ i, 𝒜 i := hsup ▸ Submodule.mem_top
    have mono : Monotone fun n : ℕ => ⨆ i ≤ n, 𝒜 i := fun m n hmn =>
      biSup_mono fun i hi => hi.trans hmn
    have hle : ⨆ i, 𝒜 i ≤ ⨆ n, ⨆ i ≤ n, 𝒜 i :=
      iSup_mono fun n => le_iSup₂_of_le (f := fun i (_ : i ≤ n) => 𝒜 i) n le_rfl le_rfl
    exact (Submodule.mem_iSup_of_directed _ mono.directed_le).1 (hle hx)
  comul_mem n := by
    change (⨆ i ≤ n, 𝒜 i) ≤ (tensorDegree (fun n => ⨆ i ≤ n, 𝒜 i) n).comap Coalgebra.comul
    refine iSup₂_le fun m hm x hx => ?_
    have key : tensorDegree 𝒜 m ≤ tensorDegree (fun n => ⨆ i ≤ n, 𝒜 i) n := ?_
    · exact key (hΔ m x hx)
    refine tensorDegree_le fun i j hij a ha b hb => ?_
    obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le hm
    have ha' : a ∈ ⨆ l ≤ i, 𝒜 l := le_iSup₂ (f := fun l (_ : l ≤ i) => 𝒜 l) i le_rfl ha
    have hb' : b ∈ ⨆ l ≤ j + r, 𝒜 l :=
      le_iSup₂ (f := fun l (_ : l ≤ j + r) => 𝒜 l) j (Nat.le_add_right j r) hb
    have := tmul_mem_tensorDegree (F := fun n => ⨆ i ≤ n, 𝒜 i) ha' hb'
    rwa [← add_assoc, hij] at this

namespace GradedBialgebra

/-- **The theorem of Milnor and Moore**, with signs: over a commutative ring containing `ℚ`, a
graded connected cocommutative bialgebra is the enveloping algebra of its graded Lie algebra of
primitive elements. -/
theorem fromEnveloping_bijective {k H : Type*} [CommRing k] [Algebra ℚ k] [Ring H] [Algebra k H]
    [Coalgebra k H] {𝒜 : ℕ → Submodule k H} [GradedAlgebra 𝒜] (h : IsGradedCocommBialgebra 𝒜)
    (h0 : 𝒜 0 ≤ Submodule.span k {(1 : H)}) :
    Function.Bijective (isColorBialgebra h).fromEnveloping := by
  refine IsColorBialgebra.fromEnveloping_bijective _ (Convolution.isCoalgebraFiltration_of_graded 𝒜
    (DirectSum.Decomposition.isInternal 𝒜).submodule_iSup_eq_top h.comul_mem) ?_
  exact iSup₂_le fun i hi => by rw [Nat.le_zero.1 hi]; exact h0

end GradedBialgebra
