import MathlibExt.SingularSubdivision
import MathlibExt.BarycentricSubdivisionDiameter

/-!
# Iterated subdivision makes chains small

Let `A` be an affine simplicial set (`MathlibExt.SingularSubdivision.AffineSimplicial`) and `V`
a sieve on it: a family of simplices closed under pullback along linear simplices (`Sieve`).
For singular simplices and a family of subsets `U α` of a space, `V` is the simplices whose
image lies in some `U α`. The `V`-small chains `Csm V` are closed under `∂`, `S` and `T`
(`sbd_mem_Csm`, `sS_mem_Csm`, `sT_mem_Csm`).

The Lebesgue condition `Leb V σ r` says that every linear simplex of diameter at most
`(n/(n+1))^r` in `Δⁿ` pulls `σ` back into `V`. It implies that `S^r σ` is `V`-small
(`sS_pow_mem`), it passes to faces (`Leb.face`), and it holds with `r = 0` on `V` (`Leb.of_small`).
This is Hatcher, *Algebraic Topology*, Prop. 2.21, step (3), with the topology factored out:
that every singular simplex satisfies `Leb V σ r` for some `r` when the interiors of the `U α`
cover the space is the Lebesgue number lemma, in
`QOU.Transcendental.MathlibExt.SingularLebesgue`.

**Why.** The linear simplices of `S^r ιₙ` have diameter at most `(n/(n+1))^r`
(`MathlibExt.BarycentricSubdivisionDiameter.small_S_pow`), and the face maps are isometric.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SmallSingularChains

open Finsupp Set Metric MathlibExt.ConeSubdivisionChains MathlibExt.LinearSimplices
  MathlibExt.SingularSubdivision MathlibExt.BarycentricSubdivisionDiameter

universe u

variable {k : Type*} [CommRing k] {A : AffineSimplicial.{u}}

/-- A sieve: simplices closed under pullback along linear simplices. -/
structure Sieve (A : AffineSimplicial.{u}) where
  /-- Membership. -/
  P : ∀ {n : ℕ}, A.S n → Prop
  act_mem : ∀ {m p : ℕ} (w : Fin (m + 1) → Δ p) {σ : A.S p}, P σ → P (A.act w σ)

variable (V : Sieve A)

/-- The intersection of two sieves. -/
def Sieve.inf (V W : Sieve A) : Sieve A :=
  ⟨fun σ => V.P σ ∧ W.P σ, fun w _ h => ⟨V.act_mem w h.1, W.act_mem w h.2⟩⟩

/-- The union of two sieves. -/
def Sieve.sup (V W : Sieve A) : Sieve A :=
  ⟨fun σ => V.P σ ∨ W.P σ, fun w _ h => h.imp (V.act_mem w) (W.act_mem w)⟩


/-- The `V`-small chains. -/
abbrev Csm (k : Type*) [CommRing k] (n : ℕ) : Submodule k (SC A k n) :=
  supported k k {σ : A.S n | V.P σ}

/-- The contraction factor `n / (n + 1)`. -/
def q (n : ℕ) : ℝ := n / (n + 1)

theorem q_nonneg (n : ℕ) : 0 ≤ q n := by unfold q; positivity

theorem q_lt_one (n : ℕ) : q n < 1 := by
  unfold q; rw [div_lt_one (by positivity)]; linarith

theorem q_le_q_succ (n : ℕ) : q n ≤ q (n + 1) := by
  unfold q; push_cast
  rw [div_le_div_iff₀ (by positivity) (by positivity)]; nlinarith

/-- The Lebesgue condition: every linear simplex of diameter at most `q n ^ r` is `U`-small
after composing with `σ`. -/
def Leb {n : ℕ} (σ : A.S n) (r : ℕ) : Prop :=
  ∀ (a : ℕ) (v : Fin (a + 1) → Δ n), diam (range v) ≤ q n ^ r → V.P (A.act v σ)

variable {V}

theorem Leb.of_small {n : ℕ} {σ : A.S n} (h : V.P σ) : Leb V σ 0 :=
  fun _ v _ => V.act_mem v h

theorem Leb.mono {n : ℕ} {σ : A.S n} {r s : ℕ} (h : Leb V σ r) (hrs : r ≤ s) : Leb V σ s :=
  fun a v hv => h a v (hv.trans (pow_le_pow_of_le_one (q_nonneg n) (q_lt_one n).le hrs))

/-- The face maps are isometric. -/
theorem dist_faceMap_le {n : ℕ} (i : Fin (n + 2)) (x y : Δ n) :
    dist (lin (fv n i) x) (lin (fv n i) y) ≤ dist x y := by
  rw [Subtype.dist_eq, Subtype.dist_eq]
  refine (dist_pi_le_iff dist_nonneg).2 fun j => ?_
  have hcoord : ∀ z : Δ n, (lin (fv n i) z).1 j =
      ∑ l : Fin (n + 1), z.1 l * (if i.succAbove l = j then 1 else 0) := by
    intro z
    simp only [fv, lin_apply, vert]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [Pi.single_apply]
    simp only [eq_comm]
  rw [hcoord, hcoord]
  by_cases hj : i = j
  · subst hj
    simp [Fin.succAbove_ne]
  · obtain ⟨l₀, hl₀⟩ := Fin.exists_succAbove_eq (Ne.symm hj)
    have hs : ∀ z : Δ n, ∑ l : Fin (n + 1), z.1 l * (if i.succAbove l = j then 1 else 0) = z.1 l₀ := by
      intro z
      rw [Finset.sum_eq_single l₀]
      · simp [hl₀]
      · intro l _ hl
        rw [if_neg (fun h => hl (Fin.succAbove_right_injective (h.trans hl₀.symm))), mul_zero]
      · simp
    rw [hs, hs]
    exact dist_le_pi_dist x.1 y.1 l₀

theorem diam_range_faceMap_le {n a : ℕ} (i : Fin (n + 2)) (v : Fin (a + 1) → Δ n) :
    diam (range (lin (fv n i) ∘ v)) ≤ diam (range v) := by
  refine diam_le_of_forall_dist_le diam_nonneg ?_
  rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩
  exact (dist_faceMap_le i (v x) (v y)).trans
    (dist_le_diam_of_mem (finite_range v).isBounded (mem_range_self x) (mem_range_self y))

/-- The Lebesgue condition passes to faces. -/
theorem Leb.face {n r : ℕ} {σ : A.S (n + 1)} (h : Leb V σ r) (i : Fin (n + 2)) :
    Leb V (A.act (fv n i) σ) r := by
  intro a v hv
  rw [A.act_act]
  exact h a _ ((diam_range_faceMap_le i v).trans (hv.trans
    (pow_le_pow_left₀ (q_nonneg n) (q_le_q_succ n) r)))

/-- A point of a linear simplex is within its vertex diameter of its first vertex. -/
theorem dist_lin_le {n a : ℕ} (v : Fin (a + 1) → Δ n) (t : Δ a) :
    dist (lin v t) (v 0) ≤ diam (range v) := by
  rw [← (isometry_emb n).dist_eq, ← (isometry_emb n).diam_image, ← range_comp,
    ← convexHull_diam]
  refine dist_le_diam_of_mem (isBounded_convexHull.2 (Set.finite_range _).isBounded)
    (emb_lin_mem_convexHull v t) (subset_convexHull ℝ _ (mem_range_self 0))

theorem map_S_pow {P P' : Type*} (bary : ∀ m : ℕ, (Fin (m + 1) → P) → P)
    (bary' : ∀ m : ℕ, (Fin (m + 1) → P') → P') (f : P → P')
    (hf : ∀ m w, f (bary m w) = bary' m (f ∘ w)) (m r : ℕ) (y : Ch k P m) :
    mapCh f m (((S bary m) ^ r) y) = ((S bary' m) ^ r) (mapCh f m y) := by
  induction r with
  | zero => simp
  | succ r ih => rw [pow_succ', pow_succ', Module.End.mul_apply, Module.End.mul_apply,
      map_S bary bary' f hf, ih]

theorem emb_bΔ {n : ℕ} : ∀ m (w : Fin (m + 1) → Δ n), emb (bΔ n m w) = bary m (emb ∘ w) := by
  intro m w
  rw [bΔ, emb_baryΔ, bary_eq]
  rfl

theorem mem_support_mapCh {P P' : Type*} (f : P → P') (hf : Function.Injective f) {m : ℕ}
    (y : Ch k P m) {v : Fin (m + 1) → P} (hv : v ∈ y.support) :
    f ∘ v ∈ (mapCh f m y).support := by
  have hinj : Function.Injective fun w : Fin (m + 1) → P => f ∘ w :=
    fun a b h => funext fun i => hf (congrFun h i)
  rw [Finsupp.mem_support_iff] at hv ⊢
  simp only [mapCh, lmapDomain_apply]
  rwa [Finsupp.mapDomain_apply_of_injective hinj]

theorem dist_vert_le (n : ℕ) (i j : Fin (n + 1)) : dist (vert n i) (vert n j) ≤ 1 := by
  rw [Subtype.dist_eq]
  refine (dist_pi_le_iff zero_le_one).2 fun l => ?_
  simp only [vert, Pi.single_apply]
  split_ifs <;> simp [NNReal.dist_eq]

theorem diam_range_vert_le (n : ℕ) : diam (range (vert n)) ≤ 1 := by
  refine diam_le_of_forall_dist_le zero_le_one ?_
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
  exact dist_vert_le n i j

/-- The linear simplices of `S^r ιₙ` have diameter at most `(n/(n+1))^r`. -/
theorem diam_le_of_mem_support (n r : ℕ) {v : Fin (n + 1) → Δ n}
    (hv : v ∈ (((S (k := k) (bΔ n) n) ^ r) (single (vert n) 1)).support) :
    diam (range v) ≤ q n ^ r := by
  have h1 := mem_support_mapCh (k := k) emb (emb_injective n) _ hv
  rw [map_S_pow (bΔ n) bary emb emb_bΔ, mapCh_single] at h1
  have h2 := (small_S_pow n (emb ∘ vert n) r (emb ∘ v) h1).2
  rw [range_comp, range_comp, (isometry_emb n).diam_image, (isometry_emb n).diam_image] at h2
  calc diam (range v) ≤ q n ^ r * diam (range (vert n)) := h2
    _ ≤ q n ^ r * 1 := mul_le_mul_of_nonneg_left (diam_range_vert_le n)
        (pow_nonneg (q_nonneg n) r)
    _ = q n ^ r := mul_one _

/-- Under the Lebesgue condition, `S^r σ` is a `U`-small chain. -/
theorem sS_pow_mem {n r : ℕ} {σ : A.S n} (h : Leb V σ r) :
    ((sS (k := k) n) ^ r) (single σ 1) ∈ Csm V k n := by
  rw [sS_pow_single]
  have hy : ((S (k := k) (bΔ n) n) ^ r) (single (vert n) 1) ∈
      supported k k {v : Fin (n + 1) → Δ n | diam (range v) ≤ q n ^ r} :=
    (mem_supported k _).2 fun v hv => diam_le_of_mem_support n r hv
  have := Submodule.mem_map_of_mem (f := ev (k := k) σ n) hy
  rw [ev, lmapDomain_supported] at this
  refine supported_mono ?_ this
  rintro _ ⟨v, hv, rfl⟩
  exact h n v hv

/-- A linear map that sends small simplices to small chains preserves small chains. -/
theorem map_mem_Csm {n m : ℕ} {N : Submodule k (SC A k m)} (L : SC A k n →ₗ[k] SC A k m)
    (hL : ∀ σ : A.S n, V.P σ → L (single σ 1) ∈ N) {y : SC A k n} (hy : y ∈ Csm V k n) :
    L y ∈ N := by
  rw [Csm, supported_eq_span_single] at hy
  induction hy using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨σ, hσ, rfl⟩ := hx
    exact hL σ hσ
  | zero => simp
  | add x y _ _ hx hy => rw [map_add]; exact N.add_mem hx hy
  | smul c x _ hx => rw [map_smul]; exact N.smul_mem c hx

theorem single_mem_Csm {n : ℕ} {σ : A.S n} (h : V.P σ) : single σ (1 : k) ∈ Csm V k n :=
  single_mem_supported k _ h

theorem ev_mem_Csm {n p : ℕ} {σ : A.S p} (h : V.P σ) (y : Ch k (Δ p) n) :
    ev σ n y ∈ Csm V k n := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
  | single τ c =>
    rw [← smul_single_one, map_smul, ev_single]
    exact Submodule.smul_mem _ c (single_mem_Csm (V.act_mem τ h))

theorem sbd_mem_Csm {n : ℕ} {y : SC A k (n + 1)} (hy : y ∈ Csm V k (n + 1)) :
    sbd n y ∈ Csm V k n := by
  refine map_mem_Csm _ (fun σ hσ => ?_) hy
  rw [sbd_single]
  exact Submodule.sum_mem _ fun i _ =>
    Submodule.smul_mem _ _ (single_mem_Csm (V.act_mem _ hσ))

theorem sS_mem_Csm {n : ℕ} {y : SC A k n} (hy : y ∈ Csm V k n) : sS n y ∈ Csm V k n :=
  map_mem_Csm _ (fun σ hσ => by rw [sS_single]; exact ev_mem_Csm hσ _) hy

theorem sS_pow_mem_Csm {n : ℕ} (r : ℕ) {y : SC A k n} (hy : y ∈ Csm V k n) :
    ((sS n) ^ r) y ∈ Csm V k n := by
  induction r with
  | zero => simpa using hy
  | succ r ih => rw [pow_succ', Module.End.mul_apply]; exact sS_mem_Csm ih

theorem sT_mem_Csm {n : ℕ} {y : SC A k n} (hy : y ∈ Csm V k n) : sT n y ∈ Csm V k (n + 1) :=
  map_mem_Csm _ (fun σ hσ => by rw [sT_single]; exact ev_mem_Csm hσ _) hy

end MathlibExt.SmallSingularChains

end
