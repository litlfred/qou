import QOU.Transcendental.MathlibExt.Kesten.Norm
import Mathlib.Analysis.Convex.Cone.Extension
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Topology.Algebra.Order.LiminfLimsup
import Mathlib.Topology.MetricSpace.Bounded

/-!
# Amenable weighted graphs and invariant means

A *mean* on a set is a positive, normalised, linear functional on its bounded functions. For a
weighted graph, a bounded function `φ` on pairs has the outflow
`(flow φ)_a = d_a⁻¹ ∑_b N_{ab} d_b φ(a, b)`. A mean is *reversible* when it gives `φ` and its
transpose the same outflow. For a Cayley graph this says that the mean is invariant.

`WeightedGraph.amenable_iff_mean`: a weighted graph is amenable exactly when it has a reversible
mean. One direction is a limit of averages over sets with small boundary; the other is the
Hahn–Banach theorem applied to the co-area inequality.

-- Ref: Følner, On groups with full Banach mean value (1955); Day, Amenable semigroups (1957).
-/

set_option autoImplicit false

open Finset Filter Topology

namespace MathlibExt

/-- A function with bounded values. -/
def Bdd {X : Type*} (f : X → ℝ) : Prop := ∃ C, ∀ x, |f x| ≤ C

/-- A mean: a positive, normalised, linear functional on bounded functions. Its values on
unbounded functions carry no meaning. -/
structure Mean (I : Type*) where
  /-- The functional. -/
  toFun : (I → ℝ) → ℝ
  add : ∀ {f g}, Bdd f → Bdd g → toFun (fun a => f a + g a) = toFun f + toFun g
  smul : ∀ (r : ℝ) {f}, Bdd f → toFun (fun a => r * f a) = r * toFun f
  nonneg : ∀ {f}, Bdd f → (∀ a, 0 ≤ f a) → 0 ≤ toFun f
  one : toFun (fun _ => 1) = 1

theorem Bdd.add {X : Type*} {f g : X → ℝ} (hf : Bdd f) (hg : Bdd g) : Bdd fun a => f a + g a := by
  obtain ⟨C, hC⟩ := hf
  obtain ⟨C', hC'⟩ := hg
  exact ⟨C + C', fun x => (abs_add_le _ _).trans (add_le_add (hC x) (hC' x))⟩

theorem Bdd.smul {X : Type*} {f : X → ℝ} (r : ℝ) (hf : Bdd f) : Bdd fun a => r * f a := by
  obtain ⟨C, hC⟩ := hf
  exact ⟨|r| * C, fun x => by
    rw [abs_mul]; exact mul_le_mul_of_nonneg_left (hC x) (abs_nonneg r)⟩

theorem Bdd.comp {X Y : Type*} {f : X → ℝ} (hf : Bdd f) (g : Y → X) : Bdd fun y => f (g y) :=
  hf.imp fun _ h y => h (g y)

theorem Bdd.sum {X ι : Type*} (s : Finset ι) {f : ι → X → ℝ} (h : ∀ i ∈ s, Bdd (f i)) :
    Bdd fun x => ∑ i ∈ s, f i x := by
  induction s using Finset.cons_induction with
  | empty => exact ⟨0, by simp⟩
  | cons i s hi ih =>
    simp only [sum_cons]
    exact (h i (mem_cons_self i s)).add (ih fun j hj => h j (mem_cons_of_mem hj))

namespace Mean

variable {I : Type*} (μ : Mean I)

theorem sum {ι : Type*} (s : Finset ι) {f : ι → I → ℝ} (h : ∀ i ∈ s, Bdd (f i)) :
    μ.toFun (fun x => ∑ i ∈ s, f i x) = ∑ i ∈ s, μ.toFun (f i) := by
  induction s using Finset.cons_induction with
  | empty => simpa using μ.smul 0 (f := fun _ => 1) ⟨1, by simp⟩
  | cons i s hi ih =>
    simp only [sum_cons]
    rw [μ.add (h i (mem_cons_self i s)) (Bdd.sum s fun j hj => h j (mem_cons_of_mem hj)),
      ih fun j hj => h j (mem_cons_of_mem hj)]

/-- Positive normalised functionals that converge along an ultrafilter have a mean as limit. -/
theorem exists_of_tendsto (A : ℕ → (I → ℝ) → ℝ)
    (hadd : ∀ n f g, A n (fun a => f a + g a) = A n f + A n g)
    (hsmul : ∀ n (r : ℝ) f, A n (fun a => r * f a) = r * A n f)
    (hnonneg : ∀ n f, (∀ a, 0 ≤ f a) → 0 ≤ A n f) (hone : ∀ n, A n (fun _ => 1) = 1)
    (hbd : ∀ f, Bdd f → ∃ l, Tendsto (fun n => A n f) (hyperfilter ℕ) (𝓝 l)) :
    ∃ μ : Mean I, ∀ f, Bdd f → Tendsto (fun n => A n f) (hyperfilter ℕ) (𝓝 (μ.toFun f)) := by
  choose! L hL using hbd
  refine ⟨{ toFun := L, add := fun {f g} hf hg => ?_, smul := fun r f hf => ?_,
            nonneg := fun {f} hf h0 => ge_of_tendsto' (hL f hf) fun n => hnonneg n f h0,
            one := ?_ }, hL⟩
  · refine tendsto_nhds_unique (hL _ (hf.add hg)) ?_
    simp only [hadd]
    exact (hL f hf).add (hL g hg)
  · refine tendsto_nhds_unique (hL _ (hf.smul r)) ?_
    simp only [hsmul]
    exact (hL f hf).const_mul r
  · refine tendsto_nhds_unique (hL _ ⟨1, fun _ => by simp⟩) ?_
    simp only [hone]; exact tendsto_const_nhds

end Mean

/-- A bounded real sequence converges along the hyperfilter. -/
theorem exists_tendsto_hyperfilter {u : ℕ → ℝ} {C : ℝ} (h : ∀ n, |u n| ≤ C) :
    ∃ l, Tendsto u (hyperfilter ℕ) (𝓝 l) := by
  have := (isCompact_Icc (a := -C) (b := C)).ultrafilter_le_nhds ((hyperfilter ℕ).map u)
    (le_principal_iff.2 (Filter.mem_map.2 (Filter.univ_mem' fun n => abs_le.1 (h n))))
  obtain ⟨l, -, hl⟩ := this
  exact ⟨l, hl⟩

namespace WeightedGraph

variable {I : Type*} (G : WeightedGraph I ℝ)

/-- The outflow of a function on pairs. -/
noncomputable def flow (φ : I → I → ℝ) (a : I) : ℝ :=
  ((G.N a).sum fun b n => n * G.d b * φ a b) / G.d a

/-- A mean is reversible when it gives a function on pairs and its transpose the same outflow. -/
def Reversible (μ : Mean I) : Prop :=
  ∀ φ : I → I → ℝ, (∃ C, ∀ a b, |φ a b| ≤ C) →
    μ.toFun (G.flow φ) = μ.toFun (G.flow fun a b => φ b a)

variable {G}

theorem flow_eq (φ : I → I → ℝ) {a : I} {V : Finset I} (h : (G.N a).support ⊆ V) :
    G.d a ^ 2 * G.flow φ a = ∑ b ∈ V, G.N a b * G.d a * G.d b * φ a b := by
  have h0 := (G.d_pos a).ne'
  have e : (G.N a).sum (fun b n => n * G.d b * φ a b) = ∑ b ∈ V, G.N a b * G.d b * φ a b :=
    Finsupp.sum_of_support_subset (G.N a) h (fun b n => n * G.d b * φ a b) fun _ _ => by simp
  rw [flow, e, sq, mul_assoc, mul_div_cancel₀ _ h0, mul_sum]
  exact sum_congr rfl fun b _ => by ring

theorem flow_bdd {φ : I → I → ℝ} {C : ℝ} (h : ∀ a b, |φ a b| ≤ C) (a : I) :
    |G.flow φ a| ≤ G.D * C := by
  rw [flow, abs_div, abs_of_pos (G.d_pos a), div_le_iff₀ (G.d_pos a)]
  calc _ ≤ ∑ b ∈ (G.N a).support, G.N a b * G.d b * C := by
        refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun b _ => ?_)
        have h0 : 0 ≤ G.N a b * G.d b := mul_nonneg (G.nonneg a b) (G.d_pos b).le
        rw [abs_mul, abs_of_nonneg h0]
        exact mul_le_mul_of_nonneg_left (h a b) h0
    _ = G.D * G.d a * C := by rw [← sum_mul, G.row_sum subset_rfl]
    _ = _ := by ring

variable [DecidableEq I]

/-- The average over a finite set, weighted by `d²`. -/
noncomputable def average (G : WeightedGraph I ℝ) (S : Finset I) (f : I → ℝ) : ℝ :=
  (∑ a ∈ S, G.d a ^ 2 * f a) / G.mass S

omit [DecidableEq I] in
theorem abs_average_le {S : Finset I} (hS : S.Nonempty) {f : I → ℝ} {C : ℝ}
    (h : ∀ a, |f a| ≤ C) : |G.average S f| ≤ C := by
  have hm := G.mass_pos hS
  rw [average, abs_div, abs_of_pos hm, div_le_iff₀ hm, mass, mul_sum]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun a _ => ?_)
  rw [abs_mul, abs_of_nonneg (sq_nonneg _), mul_comm]
  exact mul_le_mul_of_nonneg_right (h a) (sq_nonneg _)

theorem average_flow_sub {S : Finset I} (hS : S.Nonempty) {φ : I → I → ℝ} {C : ℝ}
    (h : ∀ a b, |φ a b| ≤ C) :
    |G.average S (G.flow φ) - G.average S (G.flow fun a b => φ b a)| ≤
      2 * C * (G.boundary S / G.mass S) := by
  have hm := G.mass_pos hS
  have hV : ∀ a ∈ S, (G.N a).support ⊆ G.nbhd S := fun a ha => G.support_subset_nbhd ha
  have e : ∑ a ∈ S, G.d a ^ 2 * G.flow φ a - ∑ a ∈ S, G.d a ^ 2 * G.flow (fun a b => φ b a) a =
      ∑ a ∈ S, ∑ b ∈ G.nbhd S \ S, G.N a b * G.d a * G.d b * (φ a b - φ b a) := by
    have e1 : ∑ a ∈ S, ∑ b ∈ S, G.N a b * G.d a * G.d b * (φ a b - φ b a) = 0 := by
      have : ∑ a ∈ S, ∑ b ∈ S, G.N a b * G.d a * G.d b * φ a b =
          ∑ a ∈ S, ∑ b ∈ S, G.N a b * G.d a * G.d b * φ b a := by
        rw [sum_comm]
        exact sum_congr rfl fun a _ => sum_congr rfl fun b _ => by rw [G.symm b a]; ring
      simp only [mul_sub, sum_sub_distrib, this, sub_self]
    rw [← sum_sub_distrib, ← add_zero (∑ a ∈ S, ∑ b ∈ G.nbhd S \ S, _), ← e1, ← sum_add_distrib]
    refine sum_congr rfl fun a ha => ?_
    rw [sum_sdiff (G.subset_nbhd S), flow_eq φ (hV a ha), flow_eq _ (hV a ha), ← sum_sub_distrib]
    exact sum_congr rfl fun b _ => by ring
  rw [average, average, ← sub_div, e, abs_div, abs_of_pos hm, ← mul_div_assoc,
    G.boundary_eq hV]
  refine div_le_div_of_nonneg_right ?_ hm.le
  rw [mul_sum]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun a _ => ?_)
  rw [mul_sum]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun b _ => ?_)
  have h0 : 0 ≤ G.N a b * G.d a * G.d b :=
    mul_nonneg (mul_nonneg (G.nonneg a b) (G.d_pos a).le) (G.d_pos b).le
  rw [abs_mul, abs_of_nonneg h0, mul_comm]
  refine mul_le_mul_of_nonneg_right ?_ h0
  have := abs_sub (φ a b) (φ b a)
  linarith [h a b, h b a]

/-- Averages over sets with small boundary converge to a reversible mean. -/
theorem Amenable.exists_mean (hA : G.Amenable) : ∃ μ : Mean I, G.Reversible μ := by
  choose S hne hS using fun n : ℕ => hA (1 / ((n : ℝ) + 1)) (by positivity)
  have hbd : ∀ f, Bdd f → ∃ l, Tendsto (fun n => G.average (S n) f) (hyperfilter ℕ) (𝓝 l) :=
    fun f ⟨C, hC⟩ => exists_tendsto_hyperfilter fun n => abs_average_le (hne n) hC
  obtain ⟨μ, hμ⟩ := Mean.exists_of_tendsto (fun n => G.average (S n))
    (fun n f g => by simp only [average, mul_add, sum_add_distrib, add_div])
    (fun n r f => by simp only [average, mul_left_comm _ r, ← mul_sum, mul_div_assoc])
    (fun n f h => div_nonneg (sum_nonneg fun a _ => mul_nonneg (sq_nonneg _) (h a))
      (G.mass_pos (hne n)).le)
    (fun n => by simp only [average, mul_one]; exact div_self (G.mass_pos (hne n)).ne') hbd
  refine ⟨μ, fun φ ⟨C, hC⟩ => ?_⟩
  have h1 := hμ (G.flow φ) ⟨_, flow_bdd hC⟩
  have h2 := hμ (G.flow fun a b => φ b a) ⟨_, flow_bdd fun a b => hC b a⟩
  refine sub_eq_zero.1 (tendsto_nhds_unique (h1.sub h2) ?_)
  refine squeeze_zero_norm (a := fun n : ℕ => 2 * C * (1 / ((n : ℝ) + 1))) (fun n => ?_) ?_
  · refine (average_flow_sub (hne n) hC).trans (mul_le_mul_of_nonneg_left ?_ ?_)
    · exact (div_le_iff₀ (G.mass_pos (hne n))).2 (hS n)
    · obtain ⟨a, -⟩ := hne n
      linarith [(abs_nonneg _).trans (hC a a)]
  · have := tendsto_one_div_add_atTop_nhds_zero_nat.const_mul (2 * C)
    rw [mul_zero] at this
    exact this.mono_left (Nat.hyperfilter_le_atTop)

/-! ## From a mean to sets with small boundary -/

/-- The sum of the absolute values of the entries. -/
def absSum {X : Type*} (u : X →₀ ℝ) : ℝ := u.sum fun _ t => |t|

theorem absSum_eq {X : Type*} {u : X →₀ ℝ} {V : Finset X} (h : u.support ⊆ V) :
    absSum u = ∑ e ∈ V, |u e| :=
  Finsupp.sum_of_support_subset u h (fun _ t => |t|) fun _ _ => abs_zero

theorem absSum_add {X : Type*} [DecidableEq X] (u v : X →₀ ℝ) :
    absSum (u + v) ≤ absSum u + absSum v := by
  rw [absSum_eq Finsupp.support_add, absSum_eq (subset_union_left (s₂ := v.support)),
    absSum_eq (subset_union_right (s₁ := u.support)), ← sum_add_distrib]
  exact sum_le_sum fun e _ => abs_add_le _ _

theorem absSum_smul {X : Type*} {r : ℝ} (hr : 0 < r) (u : X →₀ ℝ) :
    absSum (r • u) = r * absSum u := by
  rw [absSum, Finsupp.sum_smul_index' (h := fun _ t => |t|) fun _ => abs_zero, absSum, Finsupp.mul_sum]
  exact Finsupp.sum_congr fun e _ => by rw [smul_eq_mul, abs_mul, abs_of_pos hr]

variable (G) in
/-- The gradient of the indicator of `a`. -/
noncomputable def gradRow (a : I) : I × I →₀ ℝ :=
  ∑ b ∈ (G.N a).support,
    (G.N a b * G.d a * G.d b) • (Finsupp.single (a, b) (1 : ℝ) - Finsupp.single (b, a) 1)

variable (G) in
/-- The weighted gradient `(grad f)(a, b) = N_{ab} d_a d_b (f_a - f_b)`. -/
noncomputable def grad : (I →₀ ℝ) →ₗ[ℝ] (I × I →₀ ℝ) := Finsupp.linearCombination ℝ G.gradRow

theorem gradRow_apply (a x y : I) : G.gradRow a (x, y) =
      G.N x y * G.d x * G.d y * ((if a = x then 1 else 0) - if a = y then 1 else 0) := by
  have h : ∀ b c : I, b ∉ (G.N c).support → G.N c b = 0 := fun b c h =>
    Finsupp.notMem_support_iff.1 h
  rw [gradRow, Finsupp.finset_sum_apply]
  simp only [Finsupp.smul_apply, Finsupp.sub_apply, Finsupp.single_apply, Prod.mk.injEq,
    smul_eq_mul, mul_sub, sum_sub_distrib]
  congr 1
  · by_cases hx : a = x
    · subst hx
      simp only [true_and, if_true, mul_ite, mul_one, mul_zero, sum_ite_eq']
      split_ifs with h'
      · rfl
      · rw [h _ _ h']; ring
    · simp [hx]
  · by_cases hy : a = y
    · subst hy
      simp only [and_true, if_true, mul_ite, mul_one, mul_zero, sum_ite_eq']
      split_ifs with h'
      · rw [G.symm]; ring
      · rw [G.symm, h _ _ h']; ring
    · simp [hy]

theorem grad_apply (f : I →₀ ℝ) (a b : I) :
    G.grad f (a, b) = G.N a b * G.d a * G.d b * (f a - f b) := by
  rw [grad, Finsupp.linearCombination_apply, Finsupp.sum, Finsupp.finset_sum_apply]
  simp only [Finsupp.smul_apply, gradRow_apply, smul_eq_mul]
  have e : ∀ x : I, ∑ c ∈ f.support, f c * (if c = x then (1 : ℝ) else 0) = f x := fun x => by
    simp only [mul_ite, mul_one, mul_zero, sum_ite_eq']
    split_ifs with h
    · rfl
    · exact (Finsupp.notMem_support_iff.1 h).symm
  rw [← e a, ← e b, ← sum_sub_distrib, mul_sum]
  exact sum_congr rfl fun c _ => by ring

/-- The co-area inequality as a bound for a linear functional. -/
theorem le_absSum_grad {δ : ℝ} (hδ0 : 0 < δ)
    (hδ : ∀ S : Finset I, δ * G.mass S ≤ G.boundary S) (f : I →₀ ℝ) :
    |f.sum fun a t => t * G.d a ^ 2| ≤ (2 * δ)⁻¹ * absSum (G.grad f) := by
  set V := G.nbhd f.support
  have hV := G.subset_nbhd f.support
  have h1 := G.coarea hδ (f := fun a => |f a|) (fun a => abs_nonneg _) (W := f.support) (V := V)
    (fun a ha => Finsupp.mem_support_iff.2 (abs_ne_zero.1 ha))
    fun a ha => G.support_subset_nbhd ha
  have hs : (G.grad f).support ⊆ V ×ˢ V := by
    rintro ⟨a, b⟩ hab
    rw [Finsupp.mem_support_iff, grad_apply] at hab
    have hN : G.N a b ≠ 0 := fun h => hab (by rw [h]; ring)
    rw [mem_product]
    by_cases ha : a ∈ f.support
    · exact ⟨hV ha, G.support_subset_nbhd ha (Finsupp.mem_support_iff.2 hN)⟩
    · by_cases hb : b ∈ f.support
      · exact ⟨G.support_subset_nbhd hb (Finsupp.mem_support_iff.2 (G.symm a b ▸ hN)), hV hb⟩
      · exact absurd (by rw [Finsupp.notMem_support_iff.1 ha, Finsupp.notMem_support_iff.1 hb]; ring) hab
  have h2 : ∑ a ∈ V, ∑ b ∈ V, G.N a b * G.d a * G.d b * |(|f a| - |f b|)| ≤ absSum (G.grad f) := by
    rw [absSum_eq hs, sum_product]
    refine sum_le_sum fun a _ => sum_le_sum fun b _ => ?_
    have h0 : 0 ≤ G.N a b * G.d a * G.d b :=
      mul_nonneg (mul_nonneg (G.nonneg a b) (G.d_pos a).le) (G.d_pos b).le
    rw [grad_apply, abs_mul, abs_of_nonneg h0]
    exact mul_le_mul_of_nonneg_left (abs_abs_sub_abs_le _ _) h0
  have h3 : |f.sum fun a t => t * G.d a ^ 2| ≤ ∑ a ∈ V, |f a| * G.d a ^ 2 := by
    rw [Finsupp.sum_of_support_subset f hV (fun a t => t * G.d a ^ 2) fun _ _ => zero_mul _]
    refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun a _ => ?_)
    rw [abs_mul, abs_of_nonneg (sq_nonneg (G.d a))]
  rw [inv_mul_eq_div, le_div_iff₀ (by positivity)]
  nlinarith

/-- If every finite set has boundary at least `δ` times its mass, there is a bounded function on
pairs whose outflow exceeds the outflow of its transpose by `1` everywhere. -/
theorem exists_flow {δ : ℝ} (hδ0 : 0 < δ) (hδ : ∀ S : Finset I, δ * G.mass S ≤ G.boundary S) :
    ∃ φ : I → I → ℝ, (∃ C, ∀ a b, |φ a b| ≤ C) ∧
      ∀ a, G.flow φ a = 1 + G.flow (fun a b => φ b a) a := by
  let L : (I →₀ ℝ) →ₗ[ℝ] ℝ := Finsupp.linearCombination ℝ fun a => G.d a ^ 2
  have hL : ∀ f, |L f| ≤ (2 * δ)⁻¹ * absSum (G.grad f) := fun f => le_absSum_grad hδ0 hδ f
  have hinj : Function.Injective G.grad := by
    rw [injective_iff_map_eq_zero]
    intro f hf
    have h1 := G.coarea hδ (f := fun a => |f a|) (fun a => abs_nonneg _) (W := f.support)
      (V := G.nbhd f.support) (fun a ha => Finsupp.mem_support_iff.2 (abs_ne_zero.1 ha))
      fun a ha => G.support_subset_nbhd ha
    have h2 : ∑ a ∈ G.nbhd f.support, ∑ b ∈ G.nbhd f.support,
        G.N a b * G.d a * G.d b * |(|f a| - |f b|)| = 0 := by
      refine sum_eq_zero fun a _ => sum_eq_zero fun b _ => ?_
      have h := DFunLike.congr_fun hf (a, b)
      rw [grad_apply, Finsupp.zero_apply] at h
      rcases mul_eq_zero.1 h with h | h
      · rw [h, zero_mul]
      · rw [sub_eq_zero.1 h, sub_self, abs_zero, mul_zero]
    rw [h2] at h1
    ext a
    by_contra ha
    have ha' : a ∈ G.nbhd f.support := G.subset_nbhd _ (Finsupp.mem_support_iff.2 ha)
    have h3 : 0 < ∑ a ∈ G.nbhd f.support, |f a| * G.d a ^ 2 :=
      sum_pos' (fun b _ => by positivity)
        ⟨a, ha', mul_pos (abs_pos.2 ha) (pow_pos (G.d_pos a) 2)⟩
    nlinarith [mul_pos hδ0 h3]
  let F : (I × I →₀ ℝ) →ₗ.[ℝ] ℝ :=
    ⟨LinearMap.range G.grad, L ∘ₗ (LinearEquiv.ofInjective G.grad hinj).symm.toLinearMap⟩
  have hF : ∀ f, F ⟨G.grad f, f, rfl⟩ = L f := fun f => by
    have e : (LinearEquiv.ofInjective G.grad hinj).symm ⟨G.grad f, f, rfl⟩ = f :=
      (LinearEquiv.symm_apply_eq _).2 rfl
    change L ((LinearEquiv.ofInjective G.grad hinj).symm ⟨G.grad f, f, rfl⟩) = L f
    rw [e]
  have hc : 0 < (2 * δ)⁻¹ := by positivity
  obtain ⟨g, hg1, hg2⟩ := exists_extension_of_le_sublinear F (fun u => (2 * δ)⁻¹ * absSum u)
    (fun c hc' u => by
      change _ * absSum (c • u) = c * (_ * absSum u)
      rw [absSum_smul hc']; ring)
    (fun u v => by rw [← mul_add]; exact mul_le_mul_of_nonneg_left (absSum_add u v) hc.le)
    (by
      rintro ⟨_, f, rfl⟩
      rw [hF]
      exact (le_abs_self _).trans (hL f))
  let φ : I → I → ℝ := fun a b => g (Finsupp.single (a, b) 1)
  refine ⟨φ, ⟨(2 * δ)⁻¹, fun a b => abs_le.2 ⟨?_, ?_⟩⟩, fun a => ?_⟩
  · have := hg2 (-Finsupp.single (a, b) 1)
    rw [map_neg, ← Finsupp.single_neg, absSum, Finsupp.sum_single_index abs_zero] at this
    simp only [abs_neg, abs_one, mul_one] at this
    linarith
  · have := hg2 (Finsupp.single (a, b) 1)
    rw [absSum, Finsupp.sum_single_index abs_zero] at this
    simpa using this
  · have h1 := hg1 ⟨G.grad (Finsupp.single a 1), _, rfl⟩
    rw [hF] at h1
    have h2 : L (Finsupp.single a 1) = G.d a ^ 2 := by simp [L]
    have h3 : g (G.grad (Finsupp.single a 1)) =
        ∑ b ∈ (G.N a).support, G.N a b * G.d a * G.d b * (φ a b - φ b a) := by
      rw [grad, Finsupp.linearCombination_single, one_smul, gradRow, map_sum]
      exact sum_congr rfl fun b _ => by rw [map_smul, map_sub, smul_eq_mul]
    have h4 : G.d a ^ 2 * G.flow φ a - G.d a ^ 2 * G.flow (fun a b => φ b a) a = G.d a ^ 2 := by
      rw [flow_eq φ subset_rfl, flow_eq _ subset_rfl, ← sum_sub_distrib, ← h2, ← h1]
      refine Eq.trans (sum_congr rfl fun b _ => ?_) h3.symm
      ring
    have h5 : 0 < G.d a ^ 2 := pow_pos (G.d_pos a) 2
    exact mul_left_cancel₀ h5.ne' (by linarith)

/-- **Følner's theorem for weighted graphs.** A weighted graph is amenable exactly when it has a
reversible mean. -/
theorem amenable_iff_mean : G.Amenable ↔ ∃ μ : Mean I, G.Reversible μ := by
  refine ⟨Amenable.exists_mean, fun ⟨μ, hμ⟩ => ?_⟩
  by_contra hA
  simp only [Amenable, not_forall, not_exists, not_and, not_le] at hA
  obtain ⟨δ, hδ, hS⟩ := hA
  obtain ⟨φ, ⟨C, hC⟩, hφ⟩ := exists_flow hδ fun S => by
    rcases S.eq_empty_or_nonempty with rfl | hne
    · simp [mass, boundary]
    · exact (hS S hne).le
  have h1 := hμ φ ⟨C, hC⟩
  rw [funext hφ, μ.add ⟨1, by simp⟩ ⟨_, flow_bdd (φ := fun a b => φ b a) fun a b => hC b a⟩,
    μ.one] at h1
  linarith

end WeightedGraph

end MathlibExt
