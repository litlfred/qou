

import Mathlib.Data.Real.Pointwise
import Mathlib.Data.Set.Card
import Mathlib.AlgebraicTopology.SingularSet
import Mathlib.AlgebraicTopology.AlternatingFaceMapComplex
import Mathlib.Algebra.Category.ModuleCat.Adjunctions
import Mathlib.Data.NNReal.Basic
import Mathlib.Analysis.Convex.StdSimplex
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Topology.Homotopy.Lifting
/-!
# The Gromov ℓ¹ seminorm on real singular chains

Gromov's simplicial volume [gromov1982] is the ℓ¹ seminorm of a fundamental class in real
singular homology. This file sets up the seminorm in full generality, for every
topological space and every degree, and proves its two basic properties.

* `GromovNorm.qnorm`: for any subadditive, absolutely homogeneous, nonnegative `N` on a real
  vector space and any submodule `B`, the quotient seminorm `z ↦ inf_{b ∈ B} N (z + b)`.
  It is constant on cosets, absolutely homogeneous, and does not increase under a linear
  map that is `N`-nonincreasing and sends `B` into `B'`.
* `GromovNorm.qnorm_eq_zero_of_map_eq_smul`: if such a map sends `z` to `d • z` modulo
  `B`, with `|d| > 1`, then the seminorm of `z` is zero. (`|d| q ≤ q` forces `q = 0`.)
* `GromovNorm.Chain X n = Simp X n →₀ ℝ`: real singular chains, taken from Mathlib's
  singular simplicial set `TopCat.toSSet`, the free module functor and the alternating face
  map complex. `l1` is the ℓ¹ norm, and `gromovNorm X n` is `qnorm l1` modulo boundaries.
* `GromovNorm.gromovNorm_push_le`: a continuous map does not increase the seminorm.
* `GromovNorm.gromovNorm_eq_zero_of_push_eq_smul`: if a continuous self-map sends the class of
  `z` to `d` times it, with `|d| > 1`, then the seminorm of `z` is zero. This is the
  mechanism behind the vanishing of the simplicial volume of a space with a self-cover of
  degree greater than one (tori, `T² × I`, Seifert-fibred manifolds).
* Topological simplices are contractible, simply connected and locally path-connected
  (through Mathlib's convex `stdSimplex`), so singular simplices lift through covering maps.
* `GromovNorm.tr`: the transfer of a covering map `p : E → X` with finite fibres, sending a
  simplex to the sum of its lifts. It is a morphism of simplicial real vector spaces
  (`GromovNorm.trNat`), hence a chain map (`GromovNorm.trChain`).
* `GromovNorm.gromovNorm_tr`: if every fibre has `k` points, `‖tr z‖ = k ‖z‖` for every
  chain `z`. With fundamental classes this is the multiplicativity of simplicial volume
  under finite covers.

Everything is proved: there is no `sorry`, no axiom beyond Lean's three, and no hypothesis
structure. The real numbers
are needed, not just any ring, because the seminorm is an infimum of absolute values.
-/

open CategoryTheory NNReal

noncomputable section

namespace GromovNorm


/-- ℓ¹ norm of a chain. -/
def l1 {S : Type} (c : S →₀ ℝ) : ℝ := c.sum fun _ a => |a|

lemma l1_nonneg {S : Type} (c : S →₀ ℝ) : 0 ≤ l1 c :=
  Finset.sum_nonneg (fun _ _ => abs_nonneg _)

lemma l1_eq_of_subset {S : Type} (c : S →₀ ℝ) {T : Finset S} (h : c.support ⊆ T) :
    l1 c = ∑ s ∈ T, |c s| :=
  Finsupp.sum_of_support_subset c h (fun _ a => |a|) (fun _ _ => abs_zero)

/-- The ℓ¹ norm of `single s b + e`, when `e` vanishes at `s`. -/
lemma l1_single_add_of_eq_zero {S : Type} (s : S) (b : ℝ) (e : S →₀ ℝ) (hs : e s = 0) :
    l1 (Finsupp.single s b + e) = |b| + l1 e := by
  have hd : Disjoint (Finsupp.single s b).support e.support := by
    rw [Finset.disjoint_left]
    intro x hx hxe
    have := Finsupp.support_single_subset hx
    rw [Finset.mem_singleton] at this
    subst this
    exact (Finsupp.mem_support_iff.1 hxe) hs
  rw [l1, Finsupp.sum_add_index_of_disjoint hd, ← l1, ← l1]
  by_cases hb : b = 0
  · simp [hb, l1]
  · simp [l1, Finsupp.sum_single_index]

lemma l1_single_add_le {S : Type} (s : S) (a : ℝ) (e : S →₀ ℝ) :
    l1 (Finsupp.single s a + e) ≤ |a| + l1 e := by
  have he : e = Finsupp.single s (e s) + e.erase s := (Finsupp.single_add_erase s e).symm
  have h0 : (e.erase s) s = 0 := Finsupp.erase_same
  calc l1 (Finsupp.single s a + e) = l1 (Finsupp.single s (a + e s) + e.erase s) := by
        conv_lhs => rw [he]
        rw [← add_assoc, ← Finsupp.single_add]
    _ = |a + e s| + l1 (e.erase s) := l1_single_add_of_eq_zero _ _ _ h0
    _ ≤ |a| + |e s| + l1 (e.erase s) := by gcongr; exact abs_add_le _ _
    _ = |a| + l1 e := by
        rw [add_assoc, ← l1_single_add_of_eq_zero _ _ _ h0, ← he]

lemma l1_add_le {S : Type} (c d : S →₀ ℝ) : l1 (c + d) ≤ l1 c + l1 d := by
  induction c using Finsupp.induction with
  | zero => simp [l1]
  | single_add s a c hs ha ih =>
    rw [add_assoc, l1_single_add_of_eq_zero _ _ _ (Finsupp.notMem_support_iff.1 hs)]
    linarith [l1_single_add_le s a (c + d)]

lemma l1_smul {S : Type} (r : ℝ) (c : S →₀ ℝ) : l1 (r • c) = |r| * l1 c := by
  rw [l1_eq_of_subset _ (Finsupp.support_smul), l1, Finsupp.sum, Finset.mul_sum]
  exact Finset.sum_congr rfl fun s _ => by simp [abs_mul]

lemma l1_neg {S : Type} (c : S →₀ ℝ) : l1 (-c) = l1 c := by
  simpa using l1_smul (-1) c

lemma l1_mapDomain_le {S T : Type} (g : S → T) (c : S →₀ ℝ) :
    l1 (Finsupp.mapDomain g c) ≤ l1 c := by
  induction c using Finsupp.induction with
  | zero => simp [l1]
  | single_add s a c hs ha ih =>
    rw [Finsupp.mapDomain_add, Finsupp.mapDomain_single]
    calc l1 (Finsupp.single (g s) a + Finsupp.mapDomain g c)
        ≤ l1 (Finsupp.single (g s) a) + l1 (Finsupp.mapDomain g c) := l1_add_le _ _
      _ ≤ l1 (Finsupp.single s a) + l1 c := by
          gcongr
          · simp [l1, Finsupp.sum_single_index]
      _ = l1 (Finsupp.single s a + c) := by
          have hd : Disjoint (Finsupp.single s a).support c.support := by
            rw [Finset.disjoint_left]
            intro x hx
            have := Finsupp.support_single_subset hx
            rw [Finset.mem_singleton] at this
            subst this
            simpa using hs
          rw [l1, l1, l1, Finsupp.sum_add_index_of_disjoint hd]


/-! ### The quotient seminorm on a quotient by a submodule -/

section Quot
variable {V : Type} [AddCommGroup V] [Module ℝ V]

/-- A seminorm-like function: nonnegative, subadditive, absolutely homogeneous. -/
structure IsL1Like (N : V → ℝ) : Prop where
  nonneg : ∀ v, 0 ≤ N v
  add_le : ∀ v w, N (v + w) ≤ N v + N w
  smul : ∀ (r : ℝ) v, N (r • v) = |r| * N v

/-- The quotient seminorm of `z` modulo `B`: the infimum of `N` over the coset `z + B`. -/
def qnorm (N : V → ℝ) (B : Submodule ℝ V) (z : V) : ℝ := ⨅ b : B, N (z + b)

variable {N : V → ℝ} (hN : IsL1Like N) (B : Submodule ℝ V)
include hN

lemma N_zero : N 0 = 0 := by
  have := hN.smul 0 0
  simpa using this

lemma bdd (z : V) : BddBelow (Set.range fun b : B => N (z + b)) :=
  ⟨0, by rintro _ ⟨b, rfl⟩; exact hN.nonneg _⟩

lemma qnorm_nonneg (z : V) : 0 ≤ qnorm N B z :=
  le_ciInf fun _ => hN.nonneg _

lemma qnorm_le_add (z : V) (b : B) : qnorm N B z ≤ N (z + b) :=
  ciInf_le (bdd hN B z) b

lemma qnorm_le (z : V) : qnorm N B z ≤ N z := by
  simpa using qnorm_le_add hN B z 0

lemma qnorm_add_mem (z : V) {b : V} (hb : b ∈ B) : qnorm N B (z + b) = qnorm N B z := by
  apply le_antisymm
  · refine le_ciInf fun c => ?_
    have := qnorm_le_add hN B (z + b) ⟨c - b, B.sub_mem c.2 hb⟩
    simpa [add_assoc] using this
  · refine le_ciInf fun c => ?_
    have := qnorm_le_add hN B z ⟨b + c, B.add_mem hb c.2⟩
    simpa [add_assoc] using this

lemma qnorm_smul (r : ℝ) (z : V) : qnorm N B (r • z) = |r| * qnorm N B z := by
  rcases eq_or_ne r 0 with rfl | hr
  · simp only [zero_smul, abs_zero, zero_mul]
    exact le_antisymm (by simpa [N_zero hN] using qnorm_le hN B (0 : V)) (qnorm_nonneg hN B _)
  apply le_antisymm
  · rw [← div_le_iff₀' (abs_pos.mpr hr)]
    refine le_ciInf fun b => ?_
    rw [div_le_iff₀' (abs_pos.mpr hr), ← hN.smul]
    have := qnorm_le_add hN B (r • z) ⟨r • b, B.smul_mem r b.2⟩
    simpa [smul_add] using this
  · have nonneg := qnorm_nonneg hN B z
    refine le_ciInf fun b => ?_
    have h := qnorm_le_add hN B z ⟨r⁻¹ • b, B.smul_mem _ b.2⟩
    have e : r • z + (b : V) = r • (z + r⁻¹ • (b : V)) := by
      rw [smul_add, smul_smul, mul_inv_cancel₀ hr, one_smul]
    rw [e, hN.smul]
    exact mul_le_mul_of_nonneg_left h (abs_nonneg r)

end Quot

section QuotMap
variable {V W : Type} [AddCommGroup V] [Module ℝ V] [AddCommGroup W] [Module ℝ W]
variable {N : V → ℝ} {M : W → ℝ} (hN : IsL1Like N) (hM : IsL1Like M)
  (B : Submodule ℝ V) (C : Submodule ℝ W)

include hM in
/-- A norm-nonincreasing linear map that sends `B` into `C` does not increase the
quotient seminorm. -/
lemma qnorm_map_le (f : V →ₗ[ℝ] W) (hf : ∀ v, M (f v) ≤ N v) (hBC : ∀ b ∈ B, f b ∈ C)
    (z : V) : qnorm M C (f z) ≤ qnorm N B z := by
  refine le_ciInf fun b => ?_
  calc qnorm M C (f z) ≤ M (f z + f b) := qnorm_le_add hM C _ ⟨f b, hBC _ b.2⟩
    _ = M (f (z + b)) := by rw [map_add]
    _ ≤ N (z + b) := hf _

include hN in
/-- **Vanishing.** If a norm-nonincreasing endomorphism preserving `B` sends `z` to
`d • z` modulo `B`, with `1 < |d|`, then the quotient seminorm of `z` is zero. -/
lemma qnorm_eq_zero_of_map_eq_smul (f : V →ₗ[ℝ] V) (hf : ∀ v, N (f v) ≤ N v)
    (hB : ∀ b ∈ B, f b ∈ B) (z : V) (d : ℝ) (hd : 1 < |d|) (hz : f z - d • z ∈ B) :
    qnorm N B z = 0 := by
  have h1 : qnorm N B (f z) = |d| * qnorm N B z := by
    have := qnorm_add_mem hN B (d • z) hz
    rw [add_sub_cancel] at this
    rw [this, qnorm_smul hN]
  have h2 := qnorm_map_le hN B B f hf hB z
  have h0 := qnorm_nonneg hN B z
  nlinarith

end QuotMap


/-! ### Real singular chains and the Gromov seminorm -/

/-- The singular `n`-simplices of `X`: continuous maps from the standard `n`-simplex. -/
abbrev Simp (X : TopCat.{0}) (n : ℕ) : Type :=
  (TopCat.toSSet.obj X).obj (Opposite.op (SimplexCategory.mk n))

/-- The real singular chain functor. -/
def chainsFunctor : TopCat.{0} ⥤ ChainComplex (ModuleCat.{0} ℝ) ℕ :=
  TopCat.toSSet ⋙ (SimplicialObject.whiskering _ _).obj (ModuleCat.free ℝ) ⋙
    AlgebraicTopology.alternatingFaceMapComplex (ModuleCat.{0} ℝ)

/-- Real singular chains of `X`, degree `n`: `Simp X n →₀ ℝ`. -/
abbrev Chain (X : TopCat.{0}) (n : ℕ) : Type := Simp X n →₀ ℝ

example (X : TopCat.{0}) (n : ℕ) : (chainsFunctor.obj X).X n = ModuleCat.of ℝ (Chain X n) := rfl

/-- The boundary map `C_{n+1} → C_n`. -/
def bd (X : TopCat.{0}) (n : ℕ) : Chain X (n + 1) →ₗ[ℝ] Chain X n :=
  ((chainsFunctor.obj X).d (n + 1) n).hom

/-- Boundaries in degree `n`. -/
def boundaries (X : TopCat.{0}) (n : ℕ) : Submodule ℝ (Chain X n) := LinearMap.range (bd X n)

/-- The map of chains induced by a continuous map. -/
def push {X Y : TopCat.{0}} (f : X ⟶ Y) (n : ℕ) : Chain X n →ₗ[ℝ] Chain Y n :=
  ((chainsFunctor.map f).f n).hom

lemma push_eq {X Y : TopCat.{0}} (f : X ⟶ Y) (n : ℕ) (c : Chain X n) :
    push f n c = Finsupp.mapDomain ((TopCat.toSSet.map f).app _) c := rfl

lemma push_bd {X Y : TopCat.{0}} (f : X ⟶ Y) (n : ℕ) (c : Chain X (n + 1)) :
    push f n (bd X n c) = bd Y n (push f (n + 1) c) := by
  have := (chainsFunctor.map f).comm (n + 1) n
  exact congrArg (fun g => (ModuleCat.Hom.hom g) c) this.symm

lemma push_boundaries {X Y : TopCat.{0}} (f : X ⟶ Y) (n : ℕ) :
    ∀ b ∈ boundaries X n, push f n b ∈ boundaries Y n := by
  rintro _ ⟨c, rfl⟩
  exact ⟨push f (n + 1) c, (push_bd f n c).symm⟩

lemma l1_isL1Like (S : Type) : IsL1Like (l1 : (S →₀ ℝ) → ℝ) :=
  ⟨l1_nonneg, l1_add_le, l1_smul⟩

/-- **The Gromov (ℓ¹) seminorm** of a real singular `n`-chain: the infimum of the
ℓ¹ norm over the chains that differ from it by a boundary. On cycles it depends only
on the homology class; for the fundamental class of a closed oriented manifold it is
the simplicial volume. -/
def gromovNorm (X : TopCat.{0}) (n : ℕ) (z : Chain X n) : ℝ := qnorm l1 (boundaries X n) z

lemma gromovNorm_nonneg (X : TopCat.{0}) (n : ℕ) (z : Chain X n) : 0 ≤ gromovNorm X n z :=
  qnorm_nonneg (l1_isL1Like _) _ z

/-- Homologous chains have the same Gromov seminorm. -/
lemma gromovNorm_add_boundary (X : TopCat.{0}) (n : ℕ) (z : Chain X n) {b : Chain X n}
    (hb : b ∈ boundaries X n) : gromovNorm X n (z + b) = gromovNorm X n z :=
  qnorm_add_mem (l1_isL1Like _) _ z hb

/-- **Functoriality.** A continuous map does not increase the Gromov seminorm. -/
theorem gromovNorm_push_le {X Y : TopCat.{0}} (f : X ⟶ Y) (n : ℕ) (z : Chain X n) :
    gromovNorm Y n (push f n z) ≤ gromovNorm X n z :=
  qnorm_map_le (l1_isL1Like _) _ _ (push f n) (fun c => by rw [push_eq]; exact l1_mapDomain_le _ c)
    (push_boundaries f n) z

/-- **Vanishing under a self-map of degree `d`, `|d| > 1`.** If a continuous self-map
`f : X → X` sends the class of `z` to `d` times it, with `|d| > 1`, then the Gromov
seminorm of `z` is zero. -/
theorem gromovNorm_eq_zero_of_push_eq_smul {X : TopCat.{0}} (f : X ⟶ X) (n : ℕ) (z : Chain X n)
    (d : ℝ) (hd : 1 < |d|) (hz : push f n z - d • z ∈ boundaries X n) :
    gromovNorm X n z = 0 :=
  qnorm_eq_zero_of_map_eq_smul (l1_isL1Like _) _ (push f n)
    (fun c => by rw [push_eq]; exact l1_mapDomain_le _ c) (push_boundaries f n) z d hd hz


/-! ### Topological simplices are simply connected and locally path-connected -/


/-- The topological simplex is homeomorphic to Mathlib's convex `stdSimplex ℝ`. -/
def toTopObjHomeo (x : SimplexCategory) : x.toTopObj ≃ₜ stdSimplex ℝ (Fin (x.len + 1)) where
  toFun f := ⟨fun i => (f i : ℝ), fun i => (f i).2, by
    simp only []; rw [← NNReal.coe_sum, show ∑ i, f i = 1 from f.2, NNReal.coe_one]⟩
  invFun g := ⟨fun i => ⟨g.1 i, g.2.1 i⟩, NNReal.eq (by rw [NNReal.coe_sum]; simpa using g.2.2)⟩
  left_inv f := by ext; rfl
  right_inv g := by ext; rfl
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun i => ?_) _
    exact NNReal.continuous_coe.comp ((continuous_apply i).comp continuous_subtype_val)
  continuous_invFun := by
    refine Continuous.subtype_mk (continuous_pi fun i => ?_) _
    exact (continuous_apply i).comp continuous_subtype_val |>.subtype_mk _

instance (x : SimplexCategory) : ContractibleSpace x.toTopObj :=
  (toTopObjHomeo x).contractibleSpace_iff.mpr
    ((convex_stdSimplex ℝ _).contractibleSpace ⟨_, single_mem_stdSimplex ℝ 0⟩)

instance (x : SimplexCategory) : LocPathConnectedSpace x.toTopObj :=
  haveI : LocPathConnectedSpace (stdSimplex ℝ (Fin (x.len + 1))) :=
    (convex_stdSimplex ℝ (Fin (x.len + 1))).locPathConnectedSpace
  (toTopObjHomeo x).isOpenEmbedding.locPathConnectedSpace

example (x : SimplexCategory) : SimplyConnectedSpace x.toTopObj := inferInstance

section Lifts
variable {E X : Type} [TopologicalSpace E] [TopologicalSpace X] {p : E → X} (hp : IsCoveringMap p)
variable {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
  [SimplyConnectedSpace A] [LocPathConnectedSpace A] [SimplyConnectedSpace B] [LocPathConnectedSpace B]
include hp

/-- Two lifts of the same map from a simply connected, locally path-connected space agree
once they agree at one point. -/
lemma lift_eq_of_eq_at {σ : C(A, X)} {F G : C(A, E)} (hF : p ∘ F = σ) (hG : p ∘ G = σ) (a : A)
    (h : F a = G a) : F = G := by
  have hpa : p (F a) = σ a := congrFun hF a
  exact (hp.existsUnique_continuousMap_lifts σ a (F a) hpa).unique ⟨rfl, hF⟩ ⟨h.symm, hG⟩

/-- Restricting lifts along a map `θ : B → A` is a bijection between the lifts of `σ` and
the lifts of `σ ∘ θ`. -/
lemma comp_bijOn [Nonempty B] (σ : C(A, X)) (θ : C(B, A)) :
    Set.BijOn (fun F : C(A, E) => F.comp θ) {F | p ∘ F = σ} {G | p ∘ G = σ.comp θ} := by
  obtain ⟨b⟩ := ‹Nonempty B›
  refine ⟨fun F hF => ?_, fun F hF G hG h => ?_, fun H hH => ?_⟩
  · simp only [Set.mem_setOf_eq] at hF ⊢
    ext x; exact congrFun hF (θ x)
  · exact lift_eq_of_eq_at hp hF hG (θ b) (congrArg (fun K : C(B, E) => K b) h)
  · have hHb : p (H b) = σ (θ b) := congrFun hH b
    obtain ⟨F, ⟨hF0, hF⟩, -⟩ := hp.existsUnique_continuousMap_lifts σ (θ b) (H b) hHb
    refine ⟨F, hF, ?_⟩
    have h1 : p ∘ (F.comp θ) = σ.comp θ := by ext x; exact congrFun hF (θ x)
    exact lift_eq_of_eq_at hp h1 hH b hF0

/-- Evaluating at a point is a bijection between the lifts of `σ` and the fibre over `σ a`. -/
lemma eval_bijOn (σ : C(A, X)) (a : A) :
    Set.BijOn (fun F : C(A, E) => F a) {F | p ∘ F = σ} (p ⁻¹' {σ a}) := by
  refine ⟨fun F hF => ?_, fun F hF G hG h => lift_eq_of_eq_at hp hF hG a h, fun e he => ?_⟩
  · simp only [Set.mem_setOf_eq] at hF; simp [← hF]
  · obtain ⟨F, ⟨hF0, hF⟩, -⟩ := hp.existsUnique_continuousMap_lifts σ a e he
    exact ⟨F, hF, hF0⟩

end Lifts


lemma l1_single (S : Type) (s : S) (a : ℝ) : l1 (Finsupp.single s a) = |a| := by
  by_cases ha : a = 0
  · simp [ha, l1]
  · simp [l1, Finsupp.sum_single_index]

lemma l1_finset_sum_le {S ι : Type} (s : Finset ι) (f : ι → S →₀ ℝ) :
    l1 (∑ i ∈ s, f i) ≤ ∑ i ∈ s, l1 (f i) := by
  induction s using Finset.cons_induction with
  | empty => simp [l1]
  | cons i s hi ih =>
    rw [Finset.sum_cons, Finset.sum_cons]
    exact (l1_add_le _ _).trans (by linarith)

/-! ### The transfer of a finite covering -/

section Transfer
variable {E X : TopCat.{0}} (p : E ⟶ X) (hp : IsCoveringMap p) (hfin : ∀ x, (p ⁻¹' {x}).Finite)

/-- The simplices of the singular simplicial set at the object `x`. -/
abbrev SS (Y : TopCat.{0}) (x : SimplexCategory) : Type := (TopCat.toSSet.obj Y).obj (Opposite.op x)

/-- The simplex `σ` as a continuous map. -/
abbrev toMap {Y : TopCat.{0}} {x : SimplexCategory} : SS Y x ≃ C(x.toTopObj, Y) :=
  Y.toSSetObjEquiv (Opposite.op x)

/-- The first vertex of the topological simplex. -/
def vertex (x : SimplexCategory) : x.toTopObj :=
  ⟨Pi.single 0 1, by simp [SimplexCategory.toTopObj]⟩

/-- The lifts of a singular simplex `σ` of `X` through `p`. -/
def liftSet {x : SimplexCategory} (σ : SS X x) : Set (SS E x) :=
  {τ | (TopCat.toSSet.map p).app _ τ = σ}

lemma mem_liftSet_iff {x : SimplexCategory} (σ : SS X x) (τ : SS E x) :
    τ ∈ liftSet p σ ↔ ⇑p ∘ toMap τ = toMap σ := by
  simp only [liftSet, Set.mem_setOf_eq]
  constructor
  · rintro rfl; rfl
  · intro h
    apply toMap.injective
    exact ContinuousMap.ext (fun a => congrFun h a)

include hp

lemma liftSet_bijOn {x : SimplexCategory} (σ : SS X x) (a : x.toTopObj) :
    Set.BijOn (fun τ => toMap τ a) (liftSet p σ) (p ⁻¹' {toMap σ a}) := by
  have h := eval_bijOn hp (toMap σ) a
  refine ⟨fun τ hτ => h.mapsTo ((mem_liftSet_iff p σ τ).1 hτ),
    fun τ hτ τ' hτ' e => toMap.injective (h.injOn ((mem_liftSet_iff p σ τ).1 hτ)
      ((mem_liftSet_iff p σ τ').1 hτ') e), fun e he => ?_⟩
  obtain ⟨F, hF, rfl⟩ := h.surjOn he
  exact ⟨toMap.symm F, (mem_liftSet_iff p σ _).2 (by simpa using hF), by simp⟩

include hfin

lemma liftSet_finite {x : SimplexCategory} (σ : SS X x) : (liftSet p σ).Finite := by
  obtain ⟨a⟩ := (inferInstance : Nonempty x.toTopObj)
  have h := liftSet_bijOn p hp σ a
  exact Set.Finite.of_finite_image (h.image_eq ▸ hfin _) h.injOn

/-- The lifts of `σ`, as a finite set. -/
def liftFinset {x : SimplexCategory} (σ : SS X x) : Finset (SS E x) :=
  (liftSet_finite p hp hfin σ).toFinset

lemma mem_liftFinset {x : SimplexCategory} (σ : SS X x) (τ : SS E x) :
    τ ∈ liftFinset p hp hfin σ ↔ τ ∈ liftSet p σ := Set.Finite.mem_toFinset _

lemma card_liftFinset {x : SimplexCategory} (σ : SS X x) :
    (liftFinset p hp hfin σ).card = Set.ncard (⇑p ⁻¹' {toMap σ (vertex x)}) := by
  have h := liftSet_bijOn p hp σ (vertex x)
  rw [liftFinset, ← Set.ncard_eq_toFinset_card _ (liftSet_finite p hp hfin σ), ← h.image_eq,
    Set.ncard_image_of_injOn h.injOn]

/-- The transfer on one simplex: the sum of its lifts. -/
def trSimplex {x : SimplexCategory} (σ : SS X x) : SS E x →₀ ℝ :=
  ∑ τ ∈ liftFinset p hp hfin σ, Finsupp.single τ 1

/-- The transfer `C_•(X; ℝ) → C_•(E; ℝ)` of a covering with finite fibres, in one degree. -/
def tr (x : SimplexCategory) : (SS X x →₀ ℝ) →ₗ[ℝ] (SS E x →₀ ℝ) :=
  Finsupp.linearCombination ℝ (trSimplex p hp hfin)

lemma tr_single {x : SimplexCategory} (σ : SS X x) (a : ℝ) :
    tr p hp hfin x (Finsupp.single σ a) = a • trSimplex p hp hfin σ := by
  simp [tr]

/-- Lifting commutes with every simplicial operator. -/
lemma mapDomain_trSimplex {x y : SimplexCategory} (θ : y ⟶ x) (σ : SS X x) :
    Finsupp.mapDomain ((TopCat.toSSet.obj E).map θ.op) (trSimplex p hp hfin σ) =
      trSimplex p hp hfin ((TopCat.toSSet.obj X).map θ.op σ) := by
  simp only [trSimplex, Finsupp.mapDomain_finset_sum, Finsupp.mapDomain_single]
  have hb := comp_bijOn hp (toMap σ) ⟨SimplexCategory.toTopMap θ, SimplexCategory.continuous_toTopMap θ⟩
  refine Finset.sum_nbij ((TopCat.toSSet.obj E).map θ.op) (fun τ hτ => ?_) (fun τ hτ τ' hτ' h => ?_)
    (fun ρ hρ => ?_) (fun _ _ => rfl)
  · rw [mem_liftFinset, mem_liftSet_iff] at hτ ⊢
    exact hb.mapsTo hτ
  · rw [Finset.mem_coe, mem_liftFinset, mem_liftSet_iff] at hτ hτ'
    exact toMap.injective (hb.injOn hτ hτ' (congrArg toMap h))
  · rw [Finset.mem_coe, mem_liftFinset, mem_liftSet_iff] at hρ
    obtain ⟨F, hF, hFρ⟩ := hb.surjOn hρ
    refine ⟨toMap.symm F, ?_, toMap.injective ?_⟩
    · rw [Finset.mem_coe, mem_liftFinset, mem_liftSet_iff]; simpa using hF
    · show (toMap (toMap.symm F)).comp _ = toMap ρ
      simpa using hFρ

lemma tr_naturality {x y : SimplexCategory} (θ : y ⟶ x) (c : SS X x →₀ ℝ) :
    Finsupp.mapDomain ((TopCat.toSSet.obj E).map θ.op) (tr p hp hfin x c) =
      tr p hp hfin y (Finsupp.mapDomain ((TopCat.toSSet.obj X).map θ.op) c) := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add c d hc hd => simp [Finsupp.mapDomain_add, hc, hd]
  | single σ a =>
    rw [tr_single, Finsupp.mapDomain_single, tr_single, Finsupp.mapDomain_smul,
      mapDomain_trSimplex]

/-- The transfer as a morphism of simplicial real vector spaces. -/
def trNat : ((SimplicialObject.whiskering _ _).obj (ModuleCat.free ℝ)).obj (TopCat.toSSet.obj X) ⟶
    ((SimplicialObject.whiskering _ _).obj (ModuleCat.free ℝ)).obj (TopCat.toSSet.obj E) where
  app x := ModuleCat.ofHom (tr p hp hfin x.unop)
  naturality x y θ := by
    ext1
    apply LinearMap.ext
    intro c
    exact (tr_naturality p hp hfin θ.unop c).symm

/-- The transfer as a chain map. -/
def trChain : chainsFunctor.obj X ⟶ chainsFunctor.obj E :=
  (AlgebraicTopology.alternatingFaceMapComplex (ModuleCat.{0} ℝ)).map (trNat p hp hfin)

lemma trChain_f (n : ℕ) : ((trChain p hp hfin).f n).hom = tr p hp hfin (SimplexCategory.mk n) := rfl

lemma tr_bd (n : ℕ) (c : Chain X (n + 1)) :
    tr p hp hfin _ (bd X n c) = bd E n (tr p hp hfin _ c) := by
  have := congrArg (fun g => (ModuleCat.Hom.hom g) c) ((trChain p hp hfin).comm (n + 1) n)
  exact this.symm

lemma tr_boundaries (n : ℕ) : ∀ b ∈ boundaries X n, tr p hp hfin _ b ∈ boundaries E n := by
  rintro _ ⟨c, rfl⟩
  exact ⟨tr p hp hfin _ c, (tr_bd p hp hfin n c).symm⟩

/-- Pushing the transfer down again multiplies by the number of sheets. -/
lemma push_tr (k : ℕ) (hk : ∀ x, Set.ncard (⇑p ⁻¹' {x}) = k) (n : ℕ) (c : Chain X n) :
    push p n (tr p hp hfin _ c) = (k : ℝ) • c := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add c d hc hd => simp [hc, hd, smul_add]
  | single σ a =>
    rw [tr_single, map_smul, push_eq, trSimplex, Finsupp.mapDomain_finset_sum]
    have h1 : ∀ τ ∈ liftFinset p hp hfin σ,
        Finsupp.mapDomain ((TopCat.toSSet.map p).app _) (Finsupp.single τ (1 : ℝ)) =
          Finsupp.single σ 1 := by
      intro τ hτ
      rw [Finsupp.mapDomain_single, (mem_liftFinset p hp hfin σ τ).1 hτ]
    rw [Finset.sum_congr rfl h1, Finset.sum_const, card_liftFinset, hk]
    simp [Finsupp.smul_single, mul_comm]

lemma l1_trSimplex_le (k : ℕ) (hk : ∀ x, Set.ncard (⇑p ⁻¹' {x}) = k) {x : SimplexCategory}
    (σ : SS X x) : l1 (trSimplex p hp hfin σ) ≤ k := by
  refine (l1_finset_sum_le _ _).trans ?_
  simp only [l1_single, abs_one, Finset.sum_const, nsmul_eq_mul, mul_one]
  rw [card_liftFinset, hk]

lemma l1_tr_le (k : ℕ) (hk : ∀ x, Set.ncard (⇑p ⁻¹' {x}) = k) {x : SimplexCategory}
    (c : SS X x →₀ ℝ) : l1 (tr p hp hfin x c) ≤ k * l1 c := by
  induction c using Finsupp.induction with
  | zero => simp [l1]
  | single_add σ a c hσ ha ih =>
    have hsum : l1 (Finsupp.single σ a + c) = |a| + l1 c :=
      l1_single_add_of_eq_zero _ _ _ (Finsupp.notMem_support_iff.1 hσ)
    rw [map_add, hsum, tr_single]
    refine (l1_add_le _ _).trans ?_
    rw [l1_smul]
    have := l1_trSimplex_le p hp hfin k hk σ
    nlinarith [abs_nonneg a]

/-- **Transfer for finite covers.** Let `p : E → X` be a covering map whose fibres all have
`k` points. Then the transfer multiplies the Gromov seminorm by `k`: for every real singular
chain `z` of `X`, `‖tr z‖ = k ‖z‖`. Applied to a fundamental class (whose transfer is the
fundamental class of the cover) this is the multiplicativity of simplicial volume under
finite covers. -/
theorem gromovNorm_tr (k : ℕ) (hk : ∀ x, Set.ncard (⇑p ⁻¹' {x}) = k) (n : ℕ) (z : Chain X n) :
    gromovNorm E n (tr p hp hfin _ z) = k * gromovNorm X n z := by
  apply le_antisymm
  · have h := qnorm_map_le (N := fun v : Chain X n => (k : ℝ) * l1 v) (l1_isL1Like _)
      (boundaries X n) (boundaries E n) (tr p hp hfin _) (l1_tr_le p hp hfin k hk)
      (tr_boundaries p hp hfin n) z
    refine h.trans (le_of_eq ?_)
    simp only [qnorm, gromovNorm]
    exact (Real.mul_iInf_of_nonneg (Nat.cast_nonneg k) _).symm
  · calc (k : ℝ) * gromovNorm X n z = gromovNorm X n ((k : ℝ) • z) := by
          rw [gromovNorm, gromovNorm, qnorm_smul (l1_isL1Like _), abs_of_nonneg (Nat.cast_nonneg k)]
      _ = gromovNorm X n (push p n (tr p hp hfin _ z)) := by rw [push_tr p hp hfin k hk]
      _ ≤ gromovNorm E n (tr p hp hfin _ z) := gromovNorm_push_le p n _

end Transfer

end GromovNorm
