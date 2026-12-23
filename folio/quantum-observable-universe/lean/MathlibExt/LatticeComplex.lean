import Mathlib.RingTheory.Ideal.Operations
import MathlibExt.ListPrism

/-!
# The complex of lattices at an ideal is acyclic

Let `R` be a commutative ring, `I` an ideal, `V` an `R`-module and `L₀` a submodule.  A *lattice*
is a submodule `L` with `Iⁿ L₀ ≤ L` and `Iⁿ L ≤ L₀` for some `n`.  Two lattices are adjacent when
`L ≤ L'` and `I L' ≤ L`.  The simplices are the lists of pairwise adjacent lattices.

* `LatticeComplex.acyclic`: this complex is acyclic in every length.

For a Dedekind domain `R`, a maximal ideal `I = 𝔭`, `V = K ^ N` and `L₀ = R ^ N` the lattices are
those of `K ^ N` that agree with `R ^ N` away from `𝔭`, and the complex is a model of the
Bruhat-Tits building of `GL_N(K_𝔭)`, on which `GL_N(R[1/𝔭])` acts.

The proof moves a cycle in the ball `Iᵐ⁺¹ L₀ ≤ L`, `Iᵐ⁺¹ L ≤ L₀` into the ball of radius `m`,
first by `L ↦ L ⊔ Iᵐ L₀`, then by `L ↦ L ⊓ (L₀ : Iᵐ)`, each homotopic to the identity
(`MathlibExt.ListPrism`).  The ball of radius `0` is the single lattice `L₀`, a cone.
-/

namespace LatticeComplex

open OrderedClique Finsupp

variable {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V] (I : Ideal R)
  (L₀ : Submodule R V)

/-- Adjacent lattices. -/
def Adj (L L' : Submodule R V) : Prop := L ≤ L' ∧ I • L' ≤ L

/-- The lattices within `n` steps of `L₀`. -/
def ball (n : ℕ) : Set (Submodule R V) := {L | I ^ n • L₀ ≤ L ∧ I ^ n • L ≤ L₀}

/-- The lattices. -/
def lattices : Set (Submodule R V) := ⋃ n, ball I L₀ n

/-- The vectors that `Iᵐ` moves into `L₀`. -/
def colon (m : ℕ) : Submodule R V where
  carrier := {x | ∀ a ∈ I ^ m, a • x ∈ L₀}
  add_mem' hx hy a ha := by rw [smul_add]; exact L₀.add_mem (hx a ha) (hy a ha)
  zero_mem' a _ := by rw [smul_zero]; exact L₀.zero_mem
  smul_mem' c x hx a ha := by rw [smul_comm]; exact L₀.smul_mem c (hx a ha)

variable {I L₀}

theorem le_colon {m : ℕ} {L : Submodule R V} : L ≤ colon I L₀ m ↔ I ^ m • L ≤ L₀ := by
  rw [Submodule.smul_le]
  exact ⟨fun h a ha x hx => h hx a ha, fun h x hx a ha => h a ha x hx⟩

theorem pow_succ_smul (m : ℕ) (N : Submodule R V) : I • (I ^ m • N) = I ^ (m + 1) • N := by
  rw [← Submodule.smul_assoc, smul_eq_mul, pow_succ']

theorem pow_smul_smul (m : ℕ) (N : Submodule R V) : I ^ m • (I • N) = I ^ (m + 1) • N := by
  rw [← Submodule.smul_assoc, smul_eq_mul, pow_succ]

theorem pow_smul_le (m : ℕ) (N : Submodule R V) : I ^ m • N ≤ N := Submodule.smul_le_right

theorem ball_mono {m n : ℕ} (h : m ≤ n) : ball I L₀ m ⊆ ball I L₀ n := fun _ hL =>
  ⟨(Submodule.smul_mono_left (Ideal.pow_le_pow_right h)).trans hL.1,
    (Submodule.smul_mono_left (Ideal.pow_le_pow_right h)).trans hL.2⟩

theorem ball_subset (n : ℕ) : ball I L₀ n ⊆ lattices I L₀ := Set.subset_iUnion (ball I L₀) n

theorem ball_zero : ball I L₀ 0 = {L₀} := by
  ext L
  simp only [ball, pow_zero, Ideal.one_eq_top, Submodule.top_smul, Set.mem_setOf_eq,
    Set.mem_singleton_iff]
  exact ⟨fun h => le_antisymm h.2 h.1, fun h => ⟨h.ge, h.le⟩⟩

variable (k : Type*) [CommRing k]

/-- One step: a cycle in the ball of radius `m + 1` is homologous to one in the ball of radius `m`. -/
theorem exists_step (m : ℕ) {n : ℕ} {z : List (Submodule R V) →₀ k}
    (hz : z ∈ supported k k (simplices (Adj I) (ball I L₀ (m + 1)) n))
    (h0 : bdry k _ z = 0) : ∃ z' ∈ supported k k (simplices (Adj I) (ball I L₀ m) n),
      bdry k _ z' = 0 ∧ ∃ w ∈ supported k k (simplices (Adj I) (ball I L₀ (m + 1)) (n + 1)),
        bdry k _ w = z - z' := by
  let J := I ^ m • L₀
  have hJ : I • J = I ^ (m + 1) • L₀ := pow_succ_smul m L₀
  let f : Submodule R V → Submodule R V := fun L => L ⊔ J
  have hf : ∀ L ∈ ball I L₀ (m + 1), f L ∈ ball I L₀ (m + 1) := fun L hL =>
    ⟨hL.1.trans le_sup_left, by
      rw [Submodule.smul_sup]
      exact sup_le hL.2 ((pow_smul_le _ _).trans (pow_smul_le _ _))⟩
  have hsup : ∀ {x y : Submodule R V}, I • x ≤ y → I ^ (m + 1) • L₀ ≤ y → I • (x ⊔ J) ≤ y :=
    fun h h' => by rw [Submodule.smul_sup, hJ]; exact sup_le h h'
  have f3 : ∀ x ∈ ball I L₀ (m + 1), ∀ y ∈ ball I L₀ (m + 1), Adj I x y → Adj I (f x) (f y) :=
    fun x hx y _ hxy => ⟨sup_le_sup_right hxy.1 _, hsup (hxy.2.trans le_sup_left)
      (hx.1.trans le_sup_left)⟩
  obtain ⟨w₁, hw₁, hw₁z⟩ := exists_bdry_eq_map_sub (k := k) (f := f)
    (fun x hx => ⟨le_sup_left, hsup Submodule.smul_le_right hx.1⟩)
    (fun x hx y _ hxy => ⟨hxy.1.trans le_sup_left, hsup hxy.2 hx.1⟩) f3 hf hz h0
  -- the image lies in the smaller ball on one side
  let Y' : Set (Submodule R V) := {L | I ^ m • L₀ ≤ L ∧ I ^ (m + 1) • L ≤ L₀}
  have hY' : Y' ⊆ ball I L₀ (m + 1) := fun L hL =>
    ⟨(Submodule.smul_mono_left (Ideal.pow_le_pow_right (Nat.le_succ m))).trans hL.1, hL.2⟩
  have hz₁ := mapDomain_mem_simplices (k := k) (Z := Y') f3
    (fun L hL => ⟨le_sup_right, (hf L hL).2⟩) hz
  have h₁ : bdry k _ (mapDomain (List.map f) z) = 0 := by rw [bdry_map, h0, mapDomain_zero]
  let C := colon I L₀ m
  let g : Submodule R V → Submodule R V := fun L => L ⊓ C
  have hC : ∀ {L : Submodule R V}, I ^ (m + 1) • L ≤ L₀ → I • L ≤ C := fun h =>
    le_colon.2 (by rw [pow_smul_smul]; exact h)
  have hg : ∀ L ∈ Y', g L ∈ Y' := fun L hL =>
    ⟨le_inf hL.1 (le_colon.2 ((smul_mono_right _ (pow_smul_le _ _)).trans
      (pow_smul_le _ _))), (smul_mono_right _ inf_le_left).trans hL.2⟩
  obtain ⟨w₂, hw₂, hw₂z⟩ := exists_bdry_eq_sub_map (k := k) (g := g) (Y := Y')
    (fun x hx => ⟨inf_le_left, le_inf Submodule.smul_le_right (hC hx.2)⟩)
    (fun x _ y hy hxy => ⟨inf_le_left.trans hxy.1, le_inf hxy.2 (hC hy.2)⟩)
    (fun x _ y hy hxy => ⟨inf_le_inf_right _ hxy.1, le_inf
      ((smul_mono_right _ inf_le_left).trans hxy.2)
      (hC ((smul_mono_right _ inf_le_left).trans hy.2))⟩) hg hz₁ h₁
  refine ⟨mapDomain (List.map g) (mapDomain (List.map f) z), mapDomain_mem_simplices (k := k)
    (Y := Y') (Z := ball I L₀ m) (fun x _ y hy hxy => ⟨inf_le_inf_right _ hxy.1, le_inf
      ((smul_mono_right _ inf_le_left).trans hxy.2)
      (hC ((smul_mono_right _ inf_le_left).trans hy.2))⟩)
    (fun L hL => ⟨(hg L hL).1, (smul_mono_right _ inf_le_right).trans
      (le_colon.1 le_rfl)⟩) hz₁, by rw [bdry_map, h₁, mapDomain_zero], w₂ - w₁,
    sub_mem (Finsupp.supported_mono (simplices_mono hY' _) hw₂) hw₁, ?_⟩
  rw [map_sub, hw₁z, hw₂z]
  abel

/-- **The complex of lattices is acyclic.** -/
theorem acyclic (n : ℕ) : Acyclic k (Adj I) (lattices I L₀) n := by
  have key : ∀ N, ∀ z ∈ supported k k (simplices (Adj I) (ball I L₀ N) n), bdry k _ z = 0 →
      ∃ w ∈ supported k k (simplices (Adj I) (lattices I L₀) (n + 1)), bdry k _ w = z := by
    intro N
    induction N with
    | zero =>
      intro z hz h0
      rw [ball_zero] at hz
      exact exists_cone (Set.singleton_subset_iff.2 (ball_subset 0 (by rw [ball_zero]; rfl)))
        (ball_subset 0 (by rw [ball_zero]; rfl))
        (fun y hy => by rw [Set.mem_singleton_iff.1 hy]; exact ⟨le_rfl, Submodule.smul_le_right⟩)
        hz h0
    | succ m ih =>
      intro z hz h0
      obtain ⟨z', hz', h0', w, hw, hwz⟩ := exists_step k m hz h0
      obtain ⟨w', hw', hw'z⟩ := ih z' hz' h0'
      refine ⟨w + w', add_mem (Finsupp.supported_mono (simplices_mono (ball_subset _) _) hw)
        hw', ?_⟩
      rw [map_add, hwz, hw'z]
      abel
  intro z hz h0
  -- all the lattices in `z` lie in one ball
  have hlist : ∀ l : List (Submodule R V), (∀ x ∈ l, x ∈ lattices I L₀) →
      ∃ N, ∀ x ∈ l, x ∈ ball I L₀ N := by
    intro l
    induction l with
    | nil => exact fun _ => ⟨0, by simp⟩
    | cons x l ih =>
      intro h
      obtain ⟨a, ha⟩ := Set.mem_iUnion.1 (h x (by simp))
      obtain ⟨b, hb⟩ := ih fun y hy => h y (by simp [hy])
      refine ⟨max a b, fun y hy => ?_⟩
      rcases List.mem_cons.1 hy with rfl | hy
      · exact ball_mono (le_max_left a b) ha
      · exact ball_mono (le_max_right a b) (hb y hy)
  have hfin : ∀ s : Finset (List (Submodule R V)), (∀ l ∈ s, l ∈ simplices (Adj I)
      (lattices I L₀) n) → ∃ N, ∀ l ∈ s, l ∈ simplices (Adj I) (ball I L₀ N) n := by
    intro s
    induction s using Finset.cons_induction with
    | empty => exact fun _ => ⟨0, by simp⟩
    | cons l s _ ih =>
      intro h
      have hl := h l (by simp)
      obtain ⟨a, ha⟩ := hlist l hl.1
      obtain ⟨b, hb⟩ := ih fun l' hl' => h l' (by simp [hl'])
      refine ⟨max a b, fun l' hl' => ?_⟩
      rcases Finset.mem_cons.1 hl' with rfl | hl'
      · exact ⟨fun x hx => ball_mono (le_max_left a b) (ha x hx), hl.2⟩
      · exact simplices_mono (ball_mono (le_max_right a b)) _ (hb l' hl')
  obtain ⟨N, hN⟩ := hfin z.support fun l hl => (mem_supported k z).1 hz hl
  exact key N z ((mem_supported k z).2 fun l hl => hN l hl) h0

end LatticeComplex
