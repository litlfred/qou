import MathlibExt.AmalgamGates
import MathlibExt.OrbitChains
import Mathlib.Algebra.BigOperators.Finprod
import Mathlib.Data.Finset.Sort

/-!
# Simplices in an amalgamated product are seen by one piece

In the setting of `MathlibExt.AmalgamGates`, a tuple of at least three points has distinct
projections to at most one piece. Sending a tuple to its projection to that piece, or to zero, gives
maps `T i` from chains on `X` to chains on `Y i`, for tuples of length at least four:

* `T_bd`: `T i` sends `bd` to `bd`;
* `T_incl`: `T i` inverts the inclusion of `Y i` up to `bd`, and kills the other `Y j`;
* `sum_l1_T_le`: `∑ i, l1 (T i c) ≤ l1 c`.

So a class that comes from the pieces has a representative that splits, with no loss of norm. This is
the lower bound in the additivity of simplicial volume, with no use of bounded cohomology.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.GateChains

open Finsupp MathlibExt.OrbitChains MathlibExt.AmalgamGates GromovNorm

/-- A set of elements of a group that is closed under conjugation. -/
structure ConjSet (G : Type) [Group G] where
  /-- the elements -/
  carrier : Set G
  conj_mem : ∀ g, ∀ s ∈ carrier, g * s * g⁻¹ ∈ carrier

/-- The points of a set closed under conjugation. -/
def ConjSet.Pts {G : Type} [Group G] (Y : ConjSet G) : Type := {y : G // y ∈ Y.carrier}

instance {G : Type} [Group G] (Y : ConjSet G) : MulAction G Y.Pts where
  smul g y := ⟨g * y.1 * g⁻¹, Y.conj_mem g _ y.2⟩
  one_smul y := Subtype.ext (by show 1 * y.1 * 1⁻¹ = _; group)
  mul_smul a b y := Subtype.ext (by
    show a * b * y.1 * (a * b)⁻¹ = a * (b * y.1 * b⁻¹) * a⁻¹; group)

theorem ConjSet.smul_val {G : Type} [Group G] {Y : ConjSet G} (g : G) (y : Y.Pts) :
    (g • y).1 = g * y.1 * g⁻¹ := rfl

variable {ι : Type} {G : ι → Type} [∀ i, Group (G i)] {Γ : Type} [Group Γ] (D : Pieces G Γ)

/-- The points of a piece. -/
def Yc (i : ι) : ConjSet (G i) := ⟨D.Y i, D.conj_mem i⟩

/-- All points. -/
def Xc : ConjSet Γ := ⟨D.X, fun g _ hs => D.X_conj hs g⟩

/-- The inclusion of the points of a piece. -/
def incl (i : ι) (y : (Yc D i).Pts) : (Xc D).Pts := ⟨D.of i y.1, i, y.1, y.2, 1, by simp⟩

theorem incl_smul (i : ι) (g : G i) (y : (Yc D i).Pts) :
    incl D i (g • y) = D.of i g • incl D i y :=
  Subtype.ext (by
    change D.of i (g * y.1 * g⁻¹) = D.of i g * D.of i y.1 * (D.of i g)⁻¹
    rw [map_mul, map_mul, map_inv])

theorem incl_injective (i : ι) : Function.Injective (incl D i) := fun _ _ h =>
  Subtype.ext (D.of_injective i (congrArg Subtype.val h))

variable {D} {θ : ∀ i, Γ → G i} (hθ : D.IsGate θ)

/-- The projection to the piece `γ G i`. -/
def pr (i : ι) (γ : Γ) (y : (Xc D).Pts) : (Yc D i).Pts :=
  ⟨θ i (γ⁻¹ * y.1 * γ), hθ.mem i _ (by simpa using D.X_conj y.2 γ⁻¹)⟩

theorem pr_smul (i : ι) (γ g : Γ) (y : (Xc D).Pts) : pr hθ i γ (g • y) = pr hθ i (g⁻¹ * γ) y :=
  Subtype.ext (congrArg (θ i) (by rw [ConjSet.smul_val]; group))

theorem pr_mul_of (i : ι) (γ : Γ) (v : G i) (y : (Xc D).Pts) :
    pr hθ i (γ * D.of i v) y = v⁻¹ • pr hθ i γ y := by
  refine Subtype.ext ?_
  rw [ConjSet.smul_val]
  show θ i _ = v⁻¹ * θ i _ * v⁻¹⁻¹
  rw [← hθ.conj i v⁻¹ (by simpa using D.X_conj y.2 γ⁻¹)]
  congr 1
  simp only [map_inv]; group

theorem pr_incl (i : ι) (y : (Yc D i).Pts) : pr hθ i 1 (incl D i y) = y :=
  Subtype.ext (by
    show θ i (1⁻¹ * D.of i y.1 * 1) = y.1
    rw [inv_one, one_mul, mul_one, hθ.of i _ y.2])

theorem piece_unique {i j : ι} {γ δ : Γ} (s : Fin 3 → (Xc D).Pts)
    (hi : Function.Injective (pr hθ i γ ∘ s)) (hj : Function.Injective (pr hθ j δ ∘ s)) :
    i = j ∧ ∃ v, δ = γ * D.of i v :=
  hθ.three_point_unique (y := fun k => (s k).1) (fun k => (s k).2)
    (fun _ _ h => hi (Subtype.ext h)) fun _ _ h => hj (Subtype.ext h)

theorem piece_unique' {n : ℕ} (hn : 3 ≤ n) {i j : ι} {γ δ : Γ} (s : Fin n → (Xc D).Pts)
    (hi : Function.Injective (pr hθ i γ ∘ s)) (hj : Function.Injective (pr hθ j δ ∘ s)) :
    i = j ∧ ∃ v, δ = γ * D.of i v :=
  piece_unique hθ (s ∘ Fin.castLE hn) (hi.comp (Fin.castLE_injective hn))
    (hj.comp (Fin.castLE_injective hn))

variable (R : Type) [CommRing R]

/-- The projection of a tuple to the piece in which its projections are distinct, if any. -/
def TS (i : ι) {n : ℕ} (s : Fin n → (Xc D).Pts) : C R (Yc D i).Pts n :=
  ∑ᶠ (q : Γ ⧸ (D.of i).range) (_ : Function.Injective (pr hθ i q.out ∘ s)),
    single (pr hθ i q.out ∘ s) 1

variable {R}

theorem TS_of_injective {i : ι} {n : ℕ} (hn : 3 ≤ n) (s : Fin n → (Xc D).Pts) {γ : Γ}
    (h : Function.Injective (pr hθ i γ ∘ s)) :
    ∃ v : G i, TS hθ R i s = single (v⁻¹ • (pr hθ i γ ∘ s)) 1 := by
  obtain ⟨⟨_, v, rfl⟩, hv⟩ := QuotientGroup.mk_out_eq_mul (D.of i).range γ
  have e1 : pr hθ i (QuotientGroup.mk γ : Γ ⧸ (D.of i).range).out ∘ s
      = v⁻¹ • (pr hθ i γ ∘ s) := by
    funext k; simp only [Function.comp, hv]; exact pr_mul_of hθ i γ v (s k)
  refine ⟨v, ?_⟩
  have h1 : Function.Injective
      (pr hθ i (QuotientGroup.mk γ : Γ ⧸ (D.of i).range).out ∘ s) := by
    rw [e1]; exact (MulAction.injective v⁻¹).comp h
  rw [TS, finsum_eq_single _ (QuotientGroup.mk γ : Γ ⧸ (D.of i).range)]
  · haveI := uniqueProp h1
    rw [finsum_unique, e1]
  · intro q hq
    haveI : IsEmpty (Function.Injective (pr hθ i q.out ∘ s)) := ⟨fun h' => hq (by
      obtain ⟨-, u, hu⟩ := piece_unique' hθ hn s h h'
      rw [← QuotientGroup.out_eq' q, hu, eq_comm, QuotientGroup.eq]
      exact ⟨u, by group⟩)⟩
    exact finsum_of_isEmpty _

theorem TS_eq_zero {i : ι} {n : ℕ} (s : Fin n → (Xc D).Pts)
    (h : ∀ γ, ¬ Function.Injective (pr hθ i γ ∘ s)) : TS hθ R i s = 0 :=
  finsum_eq_zero_of_forall_eq_zero fun q =>
    haveI : IsEmpty (Function.Injective (pr hθ i q.out ∘ s)) := ⟨h _⟩
    finsum_of_isEmpty _

/-- If only the piece `γ G i` can see the tuple, `TS` is its projection to that piece. -/
theorem TS_host {i : ι} {n : ℕ} (hn : 3 ≤ n) (s : Fin n → (Xc D).Pts) (γ : Γ)
    (h : ∀ δ, Function.Injective (pr hθ i δ ∘ s) → ∃ v, δ = γ * D.of i v) :
    TS hθ R i s - single (pr hθ i γ ∘ s) 1 ∈ rel R (G i) (Yc D i).Pts n := by
  by_cases hγ : Function.Injective (pr hθ i γ ∘ s)
  · obtain ⟨v, hv⟩ := TS_of_injective (R := R) hθ hn s hγ
    rw [hv]; exact smul_mem_rel _ _
  · rw [TS_eq_zero, zero_sub]
    · exact Submodule.neg_mem _ (single_mem_rel hγ)
    · intro δ hδ
      obtain ⟨v, rfl⟩ := h δ hδ
      refine hγ fun a b hab => hδ ?_
      simp only [Function.comp] at hab ⊢
      rw [pr_mul_of, pr_mul_of, hab]

theorem TS_host' {i : ι} {n : ℕ} (hn : 3 ≤ n) (s : Fin n → (Xc D).Pts) {γ : Γ}
    (h : Function.Injective (pr hθ i γ ∘ s)) :
    TS hθ R i s - single (pr hθ i γ ∘ s) 1 ∈ rel R (G i) (Yc D i).Pts n :=
  TS_host hθ hn s γ fun _ hδ => (piece_unique' hθ hn s h hδ).2

variable (R)

/-- The projection of chains to the pieces `γ G i`. -/
def T (i : ι) (n : ℕ) : C R (Xc D).Pts n →ₗ[R] C R (Yc D i).Pts n :=
  Finsupp.linearCombination R (TS hθ R i)

variable {R}

@[simp] theorem T_single {i : ι} {n : ℕ} (s : Fin n → (Xc D).Pts) :
    T hθ R i n (single s 1) = TS hθ R i s := by simp [T]

theorem exists_three {n : ℕ} (hn : 4 ≤ n) (a b : Fin (n + 1)) :
    ∃ e : Fin 3 → Fin (n + 1), Function.Injective e ∧ ∀ k, e k ≠ a ∧ e k ≠ b := by
  have hc : 3 ≤ (({a, b} : Finset (Fin (n + 1)))ᶜ).card := by
    rw [Finset.card_compl, Fintype.card_fin]
    have := Finset.card_le_two (a := a) (b := b)
    omega
  refine ⟨Finset.orderEmbOfCardLe _ hc, (Finset.orderEmbOfCardLe _ hc).injective, fun k => ?_⟩
  have := Finset.orderEmbOfCardLe_mem _ hc k
  simpa [not_or] using this

theorem comp_injective_of_face {α : Type} {n : ℕ} {f : Fin (n + 1) → α} {a : Fin (n + 1)}
    (h : Function.Injective (f ∘ a.succAbove)) {e : Fin 3 → Fin (n + 1)}
    (he : Function.Injective e) (ha : ∀ k, e k ≠ a) : Function.Injective (f ∘ e) := by
  intro k l hkl
  obtain ⟨x, hx⟩ := Fin.exists_succAbove_eq (ha k)
  obtain ⟨y, hy⟩ := Fin.exists_succAbove_eq (ha l)
  apply he
  rw [← hx, ← hy]
  congr 1
  apply h
  simpa [hx, hy] using hkl

/-- **The projections respect relations and boundaries.** -/
theorem T_bd (i : ι) {n : ℕ} (hn : 4 ≤ n) {c : C R (Xc D).Pts n}
    (hc : c ∈ bd R Γ (Xc D).Pts n) : T hθ R i n c ∈ bd R (G i) (Yc D i).Pts n := by
  have hn3 : 3 ≤ n := by omega
  refine bd_le_comap (T hθ R i n) (bd R (G i) (Yc D i).Pts n) (fun s hs => ?_) (fun s g => ?_) (fun s π => ?_)
    (fun s => ?_) hc
  · rw [T_single, TS_eq_zero hθ s fun γ h => hs h.of_comp]
    exact Submodule.zero_mem _
  · rw [T_single, T_single]
    have e1 : ∀ γ, pr hθ i γ ∘ (g • s) = pr hθ i (g⁻¹ * γ) ∘ s := fun γ =>
      funext fun k => pr_smul hθ i γ g (s k)
    by_cases h : ∃ γ, Function.Injective (pr hθ i γ ∘ s)
    · obtain ⟨γ, hγ⟩ := h
      have h1 := TS_host' (R := R) hθ hn3 s hγ
      have e2 : pr hθ i (g * γ) ∘ (g • s) = pr hθ i γ ∘ s := by
        rw [e1, inv_mul_cancel_left]
      have h2 := TS_host' (R := R) hθ hn3 (g • s) (γ := g * γ) (by rwa [e2])
      rw [e2] at h2
      have := Submodule.sub_mem _ h2 h1
      rw [sub_sub_sub_cancel_right] at this
      exact rel_le_bd _ this
    · rw [TS_eq_zero hθ s fun γ hγ => h ⟨γ, hγ⟩,
        TS_eq_zero hθ (g • s) fun γ hγ => h ⟨_, by rwa [e1] at hγ⟩, sub_zero]
      exact Submodule.zero_mem _
  · rw [T_single, T_single]
    by_cases h : ∃ γ, Function.Injective (pr hθ i γ ∘ s)
    · obtain ⟨γ, hγ⟩ := h
      have h1 := TS_host' (R := R) hθ hn3 s hγ
      have h2 := TS_host' (R := R) hθ hn3 (s ∘ π) (γ := γ) (hγ.comp π.injective)
      have h3 := perm_mem_rel (R := R) (G := G i) (pr hθ i γ ∘ s) π
      have := Submodule.add_mem _ (Submodule.sub_mem _ h2
        (Submodule.smul_mem _ ((Equiv.Perm.sign π : ℤ) : R) h1)) h3
      refine rel_le_bd _ ?_
      convert this using 1
      rw [smul_sub, Function.comp_assoc]; abel
    · rw [TS_eq_zero hθ s fun γ hγ => h ⟨γ, hγ⟩, TS_eq_zero hθ (s ∘ π) fun γ hγ => h ⟨γ, ?_⟩,
        smul_zero, sub_zero]
      · exact Submodule.zero_mem _
      · have := hγ.comp π.symm.injective
        simpa [Function.comp_def] using this
  · simp only [dS, map_sum, map_smul, T_single]
    by_cases h : ∃ (a : Fin (n + 1)) (γ : Γ), Function.Injective (pr hθ i γ ∘ s ∘ a.succAbove)
    · obtain ⟨a, γ, hγ⟩ := h
      have key : ∀ b : Fin (n + 1), TS hθ R i (s ∘ b.succAbove)
          - single ((pr hθ i γ ∘ s) ∘ b.succAbove) 1 ∈ rel R (G i) (Yc D i).Pts n := by
        intro b
        refine TS_host hθ hn3 (s ∘ b.succAbove) γ fun δ hδ => ?_
        obtain ⟨e, he, hab⟩ := exists_three hn a b
        exact (piece_unique hθ (s ∘ e)
          (comp_injective_of_face (f := pr hθ i γ ∘ s) hγ he fun k => (hab k).1)
          (comp_injective_of_face (f := pr hθ i δ ∘ s) hδ he fun k => (hab k).2)).2
      have h1 : ∑ b : Fin (n + 1), (-1 : R) ^ (b : ℕ) • (TS hθ R i (s ∘ b.succAbove)
          - single ((pr hθ i γ ∘ s) ∘ b.succAbove) 1) ∈ rel R (G i) (Yc D i).Pts n :=
        Submodule.sum_mem _ fun b _ => Submodule.smul_mem _ _ (key b)
      have h2 := d_mem_bd (R := R) (G := G i) (single (pr hθ i γ ∘ s) 1)
      rw [d_single] at h2
      have := Submodule.add_mem _ (rel_le_bd _ h1) h2
      convert this using 1
      rw [dS, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun b _ => by rw [← smul_add, sub_add_cancel]
    · refine Submodule.sum_mem _ fun b _ => ?_
      rw [TS_eq_zero hθ _ fun γ hγ => h ⟨b, γ, hγ⟩, smul_zero]
      exact Submodule.zero_mem _

/-- **The projections invert the inclusions.** -/
theorem T_incl (i : ι) {n : ℕ} (hn : 3 ≤ n) (c : C R (Yc D i).Pts n) :
    T hθ R i n (push R (incl D i) n c) - c ∈ bd R (G i) (Yc D i).Pts n ∧
      ∀ j, j ≠ i → T hθ R j n (push R (incl D i) n c) = 0 := by
  have e1 : ∀ s : Fin n → (Yc D i).Pts, pr hθ i 1 ∘ incl D i ∘ s = s := fun s =>
    funext fun k => pr_incl hθ i (s k)
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb =>
    refine ⟨?_, fun j hj => by rw [map_add, map_add, ha.2 j hj, hb.2 j hj, add_zero]⟩
    have := Submodule.add_mem _ ha.1 hb.1
    convert this using 1
    rw [map_add, map_add]; abel
  | single s a =>
    have e2 : (single s a : C R (Yc D i).Pts n) = a • single s 1 := by simp
    rw [e2]
    simp only [map_smul, push_single, T_single]
    by_cases hs : Function.Injective s
    · have h1 : Function.Injective (pr hθ i 1 ∘ incl D i ∘ s) := by rwa [e1]
      have h2 := TS_host' (R := R) hθ hn _ h1
      rw [e1] at h2
      refine ⟨by rw [← smul_sub]; exact Submodule.smul_mem _ _ (rel_le_bd _ h2), fun j hj => ?_⟩
      rw [TS_eq_zero, smul_zero]
      exact fun γ hγ => hj (piece_unique' hθ hn _ hγ h1).1
    · have h1 : ∀ j γ, ¬ Function.Injective (pr hθ j γ ∘ incl D i ∘ s) := fun j γ h =>
        hs (Function.Injective.of_comp (f := pr hθ j γ ∘ incl D i) h)
      refine ⟨?_, fun j _ => by rw [TS_eq_zero hθ _ (h1 j), smul_zero]⟩
      rw [TS_eq_zero hθ _ (h1 i), smul_zero, zero_sub]
      exact Submodule.neg_mem _ (Submodule.smul_mem _ _ (rel_le_bd _ (single_mem_rel hs)))

/-- **The projections do not increase the norm, all pieces together.** -/
theorem sum_l1_T_le [Fintype ι] [LinearOrder R] [IsStrictOrderedRing R] {n : ℕ} (hn : 3 ≤ n)
    (c : C R (Xc D).Pts n) : ∑ i, l1 (T hθ R i n c) ≤ l1 c := by
  have h1 : ∀ s : Fin n → (Xc D).Pts, ∑ i, l1 (TS hθ R i s) ≤ 1 := by
    intro s
    by_cases h : ∃ i γ, Function.Injective (pr hθ i γ ∘ s)
    · obtain ⟨i, γ, hγ⟩ := h
      rw [Finset.sum_eq_single i]
      · obtain ⟨v, hv⟩ := TS_of_injective (R := R) hθ hn s hγ
        rw [hv, l1_single, abs_one]
      · intro j _ hj
        rw [TS_eq_zero hθ s fun δ hδ => hj (piece_unique' hθ hn s hδ hγ).1]
        simp [l1]
      · intro h; exact absurd (Finset.mem_univ i) h
    · rw [Finset.sum_eq_zero fun i _ => ?_]
      · exact zero_le_one
      · rw [TS_eq_zero hθ s fun δ hδ => h ⟨i, δ, hδ⟩]; simp [l1]
  calc ∑ i, l1 (T hθ R i n c)
      ≤ ∑ i, ∑ s ∈ c.support, |c s| * l1 (TS hθ R i s) := by
        refine Finset.sum_le_sum fun i _ => ?_
        rw [T, Finsupp.linearCombination_apply, Finsupp.sum]
        refine (l1_finset_sum_le _ _).trans (Finset.sum_le_sum fun s _ => ?_)
        rw [l1_smul]
    _ = ∑ s ∈ c.support, |c s| * ∑ i, l1 (TS hθ R i s) := by
        rw [Finset.sum_comm]; simp only [Finset.mul_sum]
    _ ≤ ∑ s ∈ c.support, |c s| * 1 :=
        Finset.sum_le_sum fun s _ => mul_le_mul_of_nonneg_left (h1 s) (abs_nonneg _)
    _ = l1 c := by simp [l1, Finsupp.sum]

end MathlibExt.GateChains
