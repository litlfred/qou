import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Opposite
import Mathlib.Algebra.Module.Submodule.Ker
import Mathlib.Algebra.Module.Submodule.Lattice
import Mathlib.Tactic.NoncommRing
import MathlibExt.OrderedCliqueComplex

/-!
# The complex of split unimodular frames

Let `R` be a ring and `M` a left `R`-module.  A *unimodular pair* is a vector `v` with a linear
form `φ` such that `φ v = 1`; it splits off a copy of `R` from `M`.  Two pairs are orthogonal when
each form kills the other vector, and a simplex is a list of pairwise orthogonal pairs, that is a
split free summand with a basis.

For a submodule `A` of `M` and a submodule `B` of the dual (a right `R`-module) let `pairs A B` be
the pairs with `v ∈ A` and `φ ∈ B`.  The condition on the ring is

* `KillsUnimodular s R`: every linear form on `R ^ (s + 1)` vanishes on some unimodular vector.

It holds with `s = 1` for division rings and principal ideal domains.  Rings of finite stable rank
are treated in `MathlibExt.SplitFrames`.

* `UnimodularPair.acyclic_pairs`: if `pairs A B` contains a simplex of length `2 s n + 1`, then its
  complex is acyclic in length `n`.
* `UnimodularPair.exists_swaps_map_eq`: under a similar bound, products of swaps act transitively
  on the simplices of a given length.

This plays the part of the connectivity theorem of W. van der Kallen, *Homology stability for
linear groups*, Invent. Math. 60 (1980), for the split version of the complex used by R. Charney,
*Homology stability for `GL_n` of a Dedekind domain*, Invent. Math. 56 (1980).
-/

open OrderedClique MulOpposite

/-- Every linear form on `R ^ (s + 1)`, here `p ↦ ∑ p i * x i`, vanishes on some unimodular
vector `p`. -/
def KillsUnimodular (s : ℕ) (R : Type*) [Ring R] : Prop :=
  ∀ x : Fin (s + 1) → R, ∃ p q : Fin (s + 1) → R, ∑ i, p i * x i = 0 ∧ ∑ i, p i * q i = 1

namespace UnimodularPair

variable {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]

/-- Orthogonality of pairs. -/
def Orth (x y : M × (M →ₗ[R] R)) : Prop := x.2 y.1 = 0 ∧ y.2 x.1 = 0

theorem Orth.symm {x y : M × (M →ₗ[R] R)} (h : Orth x y) : Orth y x := ⟨h.2, h.1⟩

/-- The unimodular pairs with vector in `A` and form in `B`. -/
def pairs (A : Submodule R M) (B : Submodule Rᵐᵒᵖ (M →ₗ[R] R)) : Set (M × (M →ₗ[R] R)) :=
  {x | x.1 ∈ A ∧ x.2 ∈ B ∧ x.2 x.1 = 1}

/-- The forms that kill `v`. -/
def ann (v : M) : Submodule Rᵐᵒᵖ (M →ₗ[R] R) where
  carrier := {φ | φ v = 0}
  add_mem' h h' := by simp_all
  zero_mem' := by simp
  smul_mem' c φ h := by simp_all

@[simp] theorem mem_ann {v : M} {φ : M →ₗ[R] R} : φ ∈ ann v ↔ φ v = 0 := Iff.rfl

variable {A : Submodule R M} {B : Submodule Rᵐᵒᵖ (M →ₗ[R] R)}

theorem pairs_mono {A' : Submodule R M} {B' : Submodule Rᵐᵒᵖ (M →ₗ[R] R)} (hA : A ≤ A')
    (hB : B ≤ B') : pairs A B ⊆ pairs A' B' := fun _ h => ⟨hA h.1, hB h.2.1, h.2.2⟩

theorem mem_pairs_orth {x y : M × (M →ₗ[R] R)} :
    y ∈ pairs (A ⊓ LinearMap.ker x.2) (B ⊓ ann x.1) ↔ y ∈ pairs A B ∧ Orth x y := by
  simp only [pairs, Orth, Set.mem_setOf_eq, Submodule.mem_inf, LinearMap.mem_ker, mem_ann]
  tauto

/-! ### Swaps -/

/-- The map exchanging two orthogonal pairs and fixing their common complement. -/
def swapEnd (x y : M × (M →ₗ[R] R)) : Module.End R M :=
  1 - (x.2 - y.2).smulRight (x.1 - y.1)

theorem swapEnd_apply (x y : M × (M →ₗ[R] R)) (m : M) :
    swapEnd x y m = m - (x.2 m - y.2 m) • (x.1 - y.1) := by simp [swapEnd]

theorem swapEnd_mul_self {x y : M × (M →ₗ[R] R)} (hx : x.2 x.1 = 1) (hy : y.2 y.1 = 1)
    (h : Orth x y) : swapEnd x y * swapEnd x y = 1 := by
  refine LinearMap.ext fun m => ?_
  rw [Module.End.mul_apply, swapEnd_apply, swapEnd_apply]
  simp only [map_sub, map_smul, hx, hy, h.1, h.2, smul_eq_mul, Module.End.one_apply]
  have : (x.2 m - (x.2 m - y.2 m) * (1 - 0) - (y.2 m - (x.2 m - y.2 m) * (0 - 1))) =
      -(x.2 m - y.2 m) := by noncomm_ring
  rw [this, neg_smul]; abel

/-- The swap as a unit. -/
def swap (x y : M × (M →ₗ[R] R)) (hx : x.2 x.1 = 1) (hy : y.2 y.1 = 1) (h : Orth x y) :
    (Module.End R M)ˣ where
  val := swapEnd x y
  inv := swapEnd x y
  val_inv := swapEnd_mul_self hx hy h
  inv_val := swapEnd_mul_self hx hy h

/-- Units act on pairs by `g (v, φ) = (g v, φ ∘ g⁻¹)`. -/
instance : MulAction (Module.End R M)ˣ (M × (M →ₗ[R] R)) where
  smul g x := ((g : Module.End R M) x.1, x.2 ∘ₗ ((g⁻¹ : (Module.End R M)ˣ) : Module.End R M))
  one_smul x := by
    refine Prod.ext rfl ?_
    change x.2 ∘ₗ ((1⁻¹ : (Module.End R M)ˣ) : Module.End R M) = x.2
    rw [inv_one]; rfl
  mul_smul g h x := by
    refine Prod.ext rfl ?_
    change x.2 ∘ₗ (((g * h)⁻¹ : (Module.End R M)ˣ) : Module.End R M) = _
    rw [mul_inv_rev]; rfl

theorem smul_fst (g : (Module.End R M)ˣ) (x : M × (M →ₗ[R] R)) :
    (g • x).1 = (g : Module.End R M) x.1 := rfl

theorem smul_snd (g : (Module.End R M)ˣ) (x : M × (M →ₗ[R] R)) (m : M) :
    (g • x).2 m = x.2 (((g⁻¹ : (Module.End R M)ˣ) : Module.End R M) m) := rfl

theorem smul_snd_smul_fst (g : (Module.End R M)ˣ) (x y : M × (M →ₗ[R] R)) :
    (g • x).2 (g • y).1 = x.2 y.1 := by
  rw [smul_snd, smul_fst, ← Module.End.mul_apply, Units.inv_mul, Module.End.one_apply]

theorem Orth.smul (g : (Module.End R M)ˣ) {x y : M × (M →ₗ[R] R)} (h : Orth x y) :
    Orth (g • x) (g • y) := by
  constructor <;> rw [smul_snd_smul_fst]
  exacts [h.1, h.2]

theorem orth_smul_iff (g : (Module.End R M)ˣ) {x y : M × (M →ₗ[R] R)} :
    Orth (g • x) (g • y) ↔ Orth x y := by
  simp only [Orth, smul_snd_smul_fst]

section Swap

variable {x y z : M × (M →ₗ[R] R)} (hx : x.2 x.1 = 1) (hy : y.2 y.1 = 1) (h : Orth x y)

theorem swap_smul_fst : (swap x y hx hy h • z).1 = z.1 - (x.2 z.1 - y.2 z.1) • (x.1 - y.1) :=
  swapEnd_apply x y z.1

theorem swap_smul_snd : (swap x y hx hy h • z).2 =
    z.2 - op (z.2 x.1 - z.2 y.1) • (x.2 - y.2) := by
  refine LinearMap.ext fun m => ?_
  change z.2 (swapEnd x y m) = _
  rw [swapEnd_apply]
  simp

/-- The swap exchanges the two pairs. -/
theorem swap_smul_left : swap x y hx hy h • x = y := by
  refine Prod.ext ?_ ?_
  · rw [swap_smul_fst, hx, h.2]; simp
  · rw [swap_smul_snd, hx, h.1]; simp

theorem swap_smul_right : swap x y hx hy h • y = x := by
  refine Prod.ext ?_ ?_
  · rw [swap_smul_fst, hy, h.1]; simp
  · rw [swap_smul_snd, hy, h.2]
    exact LinearMap.ext fun m => by simp

/-- The swap fixes the pairs orthogonal to both. -/
theorem swap_smul_of_orth (h1 : Orth x z) (h2 : Orth y z) : swap x y hx hy h • z = z := by
  refine Prod.ext ?_ ?_
  · rw [swap_smul_fst, h1.1, h2.1]; simp
  · rw [swap_smul_snd, h1.2, h2.2]; simp

theorem swap_smul_mem (hxA : x ∈ pairs A B) (hyA : y ∈ pairs A B) (hz : z ∈ pairs A B) :
    swap x y hx hy h • z ∈ pairs A B := by
  refine ⟨?_, ?_, ?_⟩
  · rw [swap_smul_fst]
    exact A.sub_mem hz.1 (A.smul_mem _ (A.sub_mem hxA.1 hyA.1))
  · rw [swap_smul_snd]
    exact B.sub_mem hz.2.1 (B.smul_mem _ (B.sub_mem hxA.2.1 hyA.2.1))
  · rw [smul_snd_smul_fst]; exact hz.2.2

end Swap

/-! ### Making room -/

theorem smul_mem_simplices {Y Z : Set (M × (M →ₗ[R] R))} {n : ℕ} (g : (Module.End R M)ˣ)
    (hg : ∀ x ∈ Y, g • x ∈ Z) {σ : List (M × (M →ₗ[R] R))} (hσ : σ ∈ simplices Orth Y n) :
    σ.map (g • ·) ∈ simplices Orth Z n := by
  refine ⟨fun x hx => ?_, hσ.2.1.map _ fun _ _ => Orth.smul g, by simpa using hσ.2.2⟩
  obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hx
  exact hg y (hσ.1 y hy)

theorem take_mem_simplices {V : Type*} {r : V → V → Prop} {Y : Set V} {m n : ℕ} (h : m ≤ n)
    {σ : List V} (hσ : σ ∈ simplices r Y n) : σ.take m ∈ simplices r Y m :=
  ⟨fun x hx => hσ.1 x ((List.take_sublist m σ).subset hx), hσ.2.1.sublist (List.take_sublist m σ),
    by rw [List.length_take, hσ.2.2]; omega⟩

theorem cons_mem_simplices {V : Type*} {r : V → V → Prop} {Y : Set V} {n : ℕ} {x : V}
    {σ : List V} : x :: σ ∈ simplices r Y (n + 1) ↔
      x ∈ Y ∧ (∀ y ∈ σ, r x y) ∧ σ ∈ simplices r Y n := by
  simp only [simplices, Set.mem_setOf_eq, List.mem_cons, forall_eq_or_imp, List.pairwise_cons,
    List.length_cons, Nat.add_right_cancel_iff]
  tauto

/-- Inside a simplex of length `s + 1` there is a pair whose vector is killed by a given form. -/
theorem exists_pair_ker {s : ℕ} (hR : KillsUnimodular s R) (f : M →ₗ[R] R)
    {σ : List (M × (M →ₗ[R] R))} (hσ : σ ∈ simplices Orth (pairs A B) (s + 1)) :
    ∃ x ∈ pairs (A ⊓ LinearMap.ker f) B, ∀ z, (∀ y ∈ σ, Orth y z) → Orth x z := by
  have hlen : σ.length = s + 1 := hσ.2.2
  let y : Fin (s + 1) → M × (M →ₗ[R] R) := fun i => σ.get (i.cast hlen.symm)
  have hy : ∀ i, y i ∈ σ := fun i => List.get_mem _ _
  have hd : ∀ i j, (y j).2 (y i).1 = if i = j then 1 else 0 := by
    intro i j
    have hp := List.pairwise_iff_get.1 hσ.2.1
    split_ifs with hij
    · subst hij; exact (hσ.1 _ (hy i)).2.2
    · rcases lt_or_gt_of_ne hij with h | h
      · exact (hp (i.cast hlen.symm) (j.cast hlen.symm) h).2
      · exact (hp (j.cast hlen.symm) (i.cast hlen.symm) h).1
  obtain ⟨p, q, h0, h1⟩ := hR fun i => f (y i).1
  have hA : ∑ i, p i • (y i).1 ∈ A := A.sum_mem fun i _ => A.smul_mem _ (hσ.1 _ (hy i)).1
  have hB : ∑ i, op (q i) • (y i).2 ∈ B := B.sum_mem fun i _ => B.smul_mem _ (hσ.1 _ (hy i)).2.1
  refine ⟨(∑ i, p i • (y i).1, ∑ i, op (q i) • (y i).2), ⟨⟨hA, ?_⟩, hB, ?_⟩, ?_⟩
  · simpa using h0
  · simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, hd, smul_eq_mul]
    simpa using h1
  · intro z hz
    constructor
    · simp [fun i => (hz _ (hy i)).1]
    · simp [fun i => (hz _ (hy i)).2]

/-- A linear form can be avoided at the cost of `s` pairs. -/
theorem exists_simplex_ker {s : ℕ} (hR : KillsUnimodular s R) (f : M →ₗ[R] R) (n : ℕ) :
    ∀ {A : Submodule R M} {B : Submodule Rᵐᵒᵖ (M →ₗ[R] R)},
      (simplices Orth (pairs A B) (n + s)).Nonempty →
        (simplices Orth (pairs (A ⊓ LinearMap.ker f) B) n).Nonempty := by
  induction n with
  | zero => exact fun _ => ⟨[], by simp [simplices]⟩
  | succ n ih =>
    rintro A B ⟨σ, hσ⟩
    have hτ : σ.take (s + 1) ∈ simplices Orth (pairs A B) (s + 1) :=
      take_mem_simplices (by omega) hσ
    obtain ⟨x, hx, hxo⟩ := exists_pair_ker hR f hτ
    have hxA : x ∈ pairs A B := pairs_mono inf_le_left le_rfl hx
    -- the part of `σ` orthogonal to `x`
    suffices h : (simplices Orth (pairs (A ⊓ LinearMap.ker x.2) (B ⊓ ann x.1)) (n + s)).Nonempty ∨
        n = 0 by
      rcases h with h | rfl
      · obtain ⟨ρ, hρ⟩ := ih h
        refine ⟨x :: ρ, cons_mem_simplices.2 ⟨hx, fun y hy => ?_, fun y hy => ?_, hρ.2⟩⟩
        · exact (mem_pairs_orth.1 (pairs_mono inf_le_left le_rfl (hρ.1 y hy))).2
        · exact pairs_mono (inf_le_inf_right _ inf_le_left) inf_le_left (hρ.1 y hy)
      · exact ⟨[x], cons_mem_simplices.2 ⟨hx, by simp, by simp [simplices]⟩⟩
    rcases Nat.eq_zero_or_pos n with hn | hn
    · exact Or.inr hn
    refine Or.inl ?_
    obtain ⟨z, ρ, hzρ⟩ : ∃ z ρ, σ.drop (s + 1) = z :: ρ := by
      refine List.exists_cons_of_ne_nil fun h => ?_
      have := congrArg List.length h
      rw [List.length_drop, hσ.2.2, List.length_nil] at this; omega
    have hσe : σ = σ.take (s + 1) ++ z :: ρ := by rw [← hzρ, List.take_append_drop]
    have hp := hσ.2.1
    rw [hσe, List.pairwise_append, List.pairwise_cons] at hp
    have hzσ : z ∈ σ := by rw [hσe]; simp
    have hz := hσ.1 z hzσ
    have hxz : Orth z x := (hxo z fun y hy => hp.2.2 y hy z (by simp)).symm
    let g := swap z x hz.2.2 hxA.2.2 hxz
    refine ⟨(σ.take (s + 1) ++ ρ).map (g • ·), ?_, ?_, ?_⟩
    · intro w hw
      obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hw
      have hyσ : y ∈ σ := by
        rw [hσe]
        rcases List.mem_append.1 hy with hy | hy <;> simp [hy]
      have hyz : Orth z y := by
        rcases List.mem_append.1 hy with hy | hy
        · exact (hp.2.2 y hy z (by simp)).symm
        · exact hp.2.1.1 y hy
      refine mem_pairs_orth.2 ⟨swap_smul_mem _ _ _ hz hxA (hσ.1 y hyσ), ?_⟩
      have := hyz.smul g
      rwa [swap_smul_left] at this
    · refine List.Pairwise.map _ (fun _ _ => Orth.smul g) (List.pairwise_append.2
        ⟨hp.1, hp.2.1.2, fun a ha b hb => hp.2.2 a ha b (by simp [hb])⟩)
    · have h1 := congrArg List.length hσe
      have h2 := hσ.2.2
      simp only [List.length_append, List.length_cons, List.length_map] at h1 ⊢
      omega

/-- Passing to the complement of a pair costs `s` pairs. Only the form has to lie in `B`. -/
theorem exists_simplex_orth {s : ℕ} (hR : KillsUnimodular s R) {x : M × (M →ₗ[R] R)}
    (hxB : x.2 ∈ B) (hx : x.2 x.1 = 1) {n : ℕ}
    (h : (simplices Orth (pairs A B) (n + s)).Nonempty) :
    (simplices Orth (pairs (A ⊓ LinearMap.ker x.2) (B ⊓ ann x.1)) n).Nonempty := by
  obtain ⟨σ, hσ⟩ := exists_simplex_ker hR x.2 n h
  have hk : ∀ y ∈ σ, x.2 y.1 = 0 := fun y hy => (hσ.1 y hy).1.2
  let c : M × (M →ₗ[R] R) → M × (M →ₗ[R] R) := fun y => (y.1, y.2 - op (y.2 x.1) • x.2)
  refine ⟨σ.map c, fun w hw => ?_, ?_, by simpa using hσ.2.2⟩
  · obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hw
    have h1 := hσ.1 y hy
    refine ⟨h1.1, ⟨B.sub_mem h1.2.1 (B.smul_mem _ hxB), ?_⟩, ?_⟩
    · simp [c, hx]
    · simp [c, hk y hy, h1.2.2]
  · rw [List.pairwise_map]
    refine hσ.2.1.imp_of_mem fun {a b} ha hb hab => ⟨?_, ?_⟩
    · simp [c, hk b hb, hab.1]
    · simp [c, hk a ha, hab.2]

/-- The link of a simplex of length `m` in `pairs A B` is of the form `pairs A' B'`, and passing to
it costs `s m` pairs. -/
theorem exists_link {s : ℕ} (hR : KillsUnimodular s R) (m : ℕ) :
    ∀ {A : Submodule R M} {B : Submodule Rᵐᵒᵖ (M →ₗ[R] R)} {σ : List (M × (M →ₗ[R] R))}
      (_ : σ ∈ simplices Orth (pairs A B) m), ∃ (A' : Submodule R M)
        (B' : Submodule Rᵐᵒᵖ (M →ₗ[R] R)), pairs A' B' = pairs A B ∩ link Orth σ ∧
        (∀ φ ∈ B, (∀ x ∈ σ, φ x.1 = 0) → φ ∈ B') ∧
        ∀ n, (simplices Orth (pairs A B) (n + s * m)).Nonempty →
          (simplices Orth (pairs A' B') n).Nonempty := by
  induction m with
  | zero =>
    intro A B σ hσ
    obtain rfl : σ = [] := List.length_eq_zero_iff.1 hσ.2.2
    exact ⟨A, B, by simp [link], fun φ h _ => h, fun n h => by simpa using h⟩
  | succ m ih =>
    intro A B σ hσ
    obtain ⟨x, τ, rfl⟩ : ∃ x τ, σ = x :: τ :=
      List.exists_cons_of_ne_nil fun h => by have := hσ.2.2; simp [h] at this
    obtain ⟨hx, hxτ, hτ⟩ := cons_mem_simplices.1 hσ
    obtain ⟨A', B', h1, h2, h3⟩ := ih (A := A ⊓ LinearMap.ker x.2) (B := B ⊓ ann x.1) (σ := τ)
      ⟨fun y hy => mem_pairs_orth.2 ⟨hτ.1 y hy, hxτ y hy⟩, hτ.2⟩
    refine ⟨A', B', ?_, fun φ hφ h => h2 φ ⟨hφ, h x (by simp)⟩ fun y hy => h y (by simp [hy]),
      fun n hn => h3 n (exists_simplex_orth hR hx.2.1 hx.2.2 (by rwa [mul_add, mul_one,
        ← add_assoc] at hn))⟩
    rw [h1]
    ext y
    simp only [Set.mem_inter_iff, mem_pairs_orth, link, Set.mem_setOf_eq, List.mem_cons,
      forall_eq_or_imp]
    tauto

/-! ### Acyclicity -/

/-- **The complex of split unimodular frames is acyclic in a range.** -/
theorem acyclic_pairs (k : Type*) [CommRing k] {s : ℕ} (hR : KillsUnimodular s R)
    (n : ℕ) : ∀ {A : Submodule R M} {B : Submodule Rᵐᵒᵖ (M →ₗ[R] R)},
      (simplices Orth (pairs A B) (2 * s * n + 1)).Nonempty → Acyclic k Orth (pairs A B) n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro A B hne
  obtain ⟨e, he⟩ : (pairs A B).Nonempty := by
    obtain ⟨σ, hσ⟩ := hne
    obtain ⟨x, τ, rfl⟩ : ∃ x τ, σ = x :: τ :=
      List.exists_cons_of_ne_nil fun h => by have := hσ.2.2; simp [h] at this
    exact ⟨x, hσ.1 x (by simp)⟩
  -- the numerical input: a simplex of length `s + s m` can be given up
  have num : ∀ m, 1 ≤ m → m ≤ n →
      (simplices Orth (pairs A B) (2 * s * (n - m) + 1 + s + s * m)).Nonempty := by
    intro m h1 h2
    obtain ⟨σ, hσ⟩ := hne
    refine ⟨_, take_mem_simplices ?_ hσ⟩
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h2
    rw [Nat.add_sub_cancel_left]
    have h3 : s ≤ s * m := Nat.le_mul_of_pos_right s h1
    have h4 : 2 * s * (m + d) = 2 * (s * m) + 2 * s * d := by ring
    omega
  rcases Nat.eq_zero_or_pos n with rfl | _
  · exact acyclic_zero he
  refine Acyclic.of_push_push (X₂ := pairs (A ⊓ LinearMap.ker e.2) (B ⊓ ann e.1))
    (X₁ := pairs (A ⊓ LinearMap.ker e.2) B) (pairs_mono le_rfl inf_le_left)
    (pairs_mono inf_le_left le_rfl) he (fun y hy => (mem_pairs_orth.1 hy).2) ?_ ?_
  · intro m h1 h2 σ hσ
    obtain ⟨A', B', hl, _, hn⟩ := exists_link hR m hσ
    have : pairs (A ⊓ LinearMap.ker e.2) B ∩ link Orth σ =
        pairs (A' ⊓ LinearMap.ker e.2) B' := by
      ext y
      have h := Set.ext_iff.1 hl y
      simp only [pairs, Set.mem_inter_iff, Set.mem_setOf_eq, Submodule.mem_inf] at h ⊢
      tauto
    rw [this]
    exact ih _ (by omega) (exists_simplex_ker hR e.2 _ (hn _ (num m h1 h2)))
  · intro m h1 h2 σ hσ
    obtain ⟨A', B', hl, hB, hn⟩ := exists_link hR m
      (simplices_mono (pairs_mono inf_le_left le_rfl) m hσ)
    have : pairs (A ⊓ LinearMap.ker e.2) (B ⊓ ann e.1) ∩ link Orth σ =
        pairs (A' ⊓ LinearMap.ker e.2) (B' ⊓ ann e.1) := by
      ext y
      have h := Set.ext_iff.1 hl y
      simp only [pairs, Set.mem_inter_iff, Set.mem_setOf_eq, Submodule.mem_inf] at h ⊢
      tauto
    rw [this]
    exact ih _ (by omega) (exists_simplex_orth hR (hB _ he.2.1 fun x hx => (hσ.1 x hx).1.2) he.2.2
      (hn _ (num m h1 h2)))

/-! ### Transitivity -/

/-- The group generated by the swaps of orthogonal pairs in a set `Y`. -/
def swaps (Y : Set (M × (M →ₗ[R] R))) : Subgroup (Module.End R M)ˣ :=
  Subgroup.closure {g | ∃ x ∈ Y, ∃ y ∈ Y, ∃ (hx : x.2 x.1 = 1) (hy : y.2 y.1 = 1)
    (h : Orth x y), g = swap x y hx hy h}

/-- In a complex that is acyclic in length `1`, any two vertices are joined by a path. -/
theorem _root_.OrderedClique.Acyclic.reflTransGen {V : Type*} {r : V → V → Prop} {Y : Set V}
    (h : Acyclic ℤ r Y 1) {x y : V} (hx : x ∈ Y) (hy : y ∈ Y) :
    Relation.ReflTransGen (fun a b => a ∈ Y ∧ b ∈ Y ∧ (r a b ∨ r b a)) x y := by
  let C : V → Prop := Relation.ReflTransGen (fun a b => a ∈ Y ∧ b ∈ Y ∧ (r a b ∨ r b a)) x
  let F : (List V →₀ ℤ) →ₗ[ℤ] ℤ :=
    Finsupp.linearCombination ℤ (Set.indicator {l | ∃ v, l = [v] ∧ C v} 1)
  have hF : ∀ v, F (Finsupp.single [v] 1) = Set.indicator {v | C v} 1 v := by
    intro v
    by_cases hv : C v <;> simp [F, hv]
  have hv : ∀ v ∈ Y, [v] ∈ simplices r Y 1 := fun v hv => ⟨by simpa using hv, by simp, rfl⟩
  have hb : ∀ v : V, bdry ℤ V (Finsupp.single [v] 1) = Finsupp.single [] 1 := by
    intro v; simp [bdry_single, bdryList]
  obtain ⟨w, hw, hw'⟩ := h (Finsupp.single [y] 1 - Finsupp.single [x] 1)
    (sub_mem (Finsupp.single_mem_supported ℤ _ (hv y hy))
      (Finsupp.single_mem_supported ℤ _ (hv x hx))) (by rw [map_sub, hb, hb, sub_self])
  have h0 : F (bdry ℤ V w) = 0 := by
    have : Finsupp.supported ℤ ℤ (simplices r Y 2) ≤ LinearMap.ker (F ∘ₗ bdry ℤ V) := by
      rw [Finsupp.supported_eq_span_single, Submodule.span_le]
      rintro _ ⟨l, hl, rfl⟩
      obtain ⟨a, b, rfl⟩ := List.length_eq_two.1 hl.2.2
      have hab : r a b := by simpa using hl.2.1
      have ha := hl.1 a (by simp)
      have hb := hl.1 b (by simp)
      have hC : C a ↔ C b := ⟨fun h => h.tail ⟨ha, hb, Or.inl hab⟩,
        fun h => h.tail ⟨hb, ha, Or.inr hab⟩⟩
      change F (bdry ℤ V (Finsupp.single [a, b] 1)) = 0
      have e : bdry ℤ V (Finsupp.single [a, b] 1) =
          Finsupp.single [b] 1 - Finsupp.single [a] 1 := by simp [bdry_single, bdryList]
      rw [e, map_sub, hF, hF, sub_eq_zero]
      by_cases h : C a
      · rw [Set.indicator_of_mem (s := {v | C v}) h, Set.indicator_of_mem (s := {v | C v}) (hC.1 h)]
        rfl
      · rw [Set.indicator_of_notMem (s := {v | C v}) h,
          Set.indicator_of_notMem (s := {v | C v}) (mt hC.2 h)]
    exact this hw
  rw [hw', map_sub, hF, hF, Set.indicator_of_mem (s := {v | C v}) (show C x from .refl)] at h0
  by_contra hy'
  rw [Set.indicator_of_notMem (s := {v | C v}) hy'] at h0
  norm_num at h0

theorem swaps_mono {Y Z : Set (M × (M →ₗ[R] R))} (h : Y ⊆ Z) : swaps Y ≤ swaps Z :=
  Subgroup.closure_mono fun _ ⟨x, hx, y, hy, h'⟩ => ⟨x, h hx, y, h hy, h'⟩

theorem swaps_smul_mem_iff {g : (Module.End R M)ˣ} (hg : g ∈ swaps (pairs A B)) :
    ∀ z, g • z ∈ pairs A B ↔ z ∈ pairs A B := by
  induction hg using Subgroup.closure_induction with
  | mem _ h =>
    obtain ⟨x, hx, y, hy, h1, h2, h3, rfl⟩ := h
    refine fun z => ⟨fun hz => ?_, swap_smul_mem h1 h2 h3 hx hy⟩
    have h4 := swap_smul_mem h1 h2 h3 hx hy hz
    rwa [← mul_smul, show swap x y h1 h2 h3 * swap x y h1 h2 h3 = 1 from
      Units.ext (swapEnd_mul_self h1 h2 h3), one_smul] at h4
  | one => simp
  | mul g h _ _ ih1 ih2 => exact fun z => by rw [mul_smul, ih1, ih2]
  | inv g _ ih => exact fun z => by rw [← ih, smul_inv_smul]

theorem swaps_smul_eq {Y : Set (M × (M →ₗ[R] R))} {z : M × (M →ₗ[R] R)}
    (hY : ∀ y ∈ Y, Orth y z) {g : (Module.End R M)ˣ} (hg : g ∈ swaps Y) : g • z = z := by
  have : swaps Y ≤ MulAction.stabilizer _ z := by
    rw [swaps, Subgroup.closure_le]
    rintro _ ⟨x, hx, y, hy, h1, h2, h3, rfl⟩
    exact swap_smul_of_orth h1 h2 h3 (hY x hx) (hY y hy)
  exact this hg

/-- Products of swaps act transitively on the pairs. -/
theorem exists_swaps_smul_eq {s : ℕ} (hR : KillsUnimodular s R)
    (h : (simplices Orth (pairs A B) (2 * s + 1)).Nonempty) {x y : M × (M →ₗ[R] R)}
    (hx : x ∈ pairs A B) (hy : y ∈ pairs A B) : ∃ g ∈ swaps (pairs A B), g • x = y := by
  have hp := (acyclic_pairs ℤ hR 1 (by simpa using h)).reflTransGen hx hy
  induction hp with
  | refl => exact ⟨1, one_mem _, one_smul _ _⟩
  | tail _ hbc ih =>
    obtain ⟨g, hg, rfl⟩ := ih hbc.1
    have ho : Orth (g • x) _ := hbc.2.2.elim id Orth.symm
    exact ⟨swap _ _ hbc.1.2.2 hbc.2.1.2.2 ho * g, mul_mem (Subgroup.subset_closure
      ⟨_, hbc.1, _, hbc.2.1, _, _, _, rfl⟩) hg, by rw [mul_smul, swap_smul_left]⟩

/-- **Products of swaps act transitively on the simplices of a given length**, in a range. -/
theorem exists_swaps_map_eq {s : ℕ} (hR : KillsUnimodular s R) (n : ℕ) :
    ∀ {A : Submodule R M} {B : Submodule Rᵐᵒᵖ (M →ₗ[R] R)}
      (_ : (simplices Orth (pairs A B) (s * (n + 1) + 1)).Nonempty)
      {σ τ : List (M × (M →ₗ[R] R))} (_ : σ ∈ simplices Orth (pairs A B) n)
      (_ : τ ∈ simplices Orth (pairs A B) n), ∃ g ∈ swaps (pairs A B), σ.map (g • ·) = τ := by
  induction n with
  | zero =>
    intro A B _ σ τ hσ hτ
    obtain rfl : σ = [] := List.length_eq_zero_iff.1 hσ.2.2
    obtain rfl : τ = [] := List.length_eq_zero_iff.1 hτ.2.2
    exact ⟨1, one_mem _, rfl⟩
  | succ n ih =>
    intro A B h σ τ hσ hτ
    obtain ⟨x, σ, rfl⟩ : ∃ x σ', σ = x :: σ' :=
      List.exists_cons_of_ne_nil fun h => by have := hσ.2.2; simp [h] at this
    obtain ⟨y, τ, rfl⟩ : ∃ x σ', τ = x :: σ' :=
      List.exists_cons_of_ne_nil fun h => by have := hτ.2.2; simp [h] at this
    obtain ⟨hy, hyτ, hτ'⟩ := cons_mem_simplices.1 hτ
    have h2 : (simplices Orth (pairs A B) (2 * s + 1)).Nonempty := by
      obtain ⟨ρ, hρ⟩ := h
      refine ⟨_, take_mem_simplices ?_ hρ⟩
      have : s * (n + 1 + 1) = s * n + 2 * s := by ring
      omega
    obtain ⟨g, hg, hgx⟩ := exists_swaps_smul_eq hR h2 (hσ.1 x (by simp)) hy
    have hgσ := smul_mem_simplices g (fun z => (swaps_smul_mem_iff hg z).2) hσ
    rw [List.map_cons, hgx] at hgσ
    obtain ⟨-, hyσ, hσ'⟩ := cons_mem_simplices.1 hgσ
    have h3 : (simplices Orth (pairs (A ⊓ LinearMap.ker y.2) (B ⊓ ann y.1))
        (s * (n + 1) + 1)).Nonempty := by
      refine exists_simplex_orth hR hy.2.1 hy.2.2 ?_
      have : s * (n + 1) + 1 + s = s * (n + 1 + 1) + 1 := by ring
      rwa [this]
    obtain ⟨g', hg', hgg⟩ := ih h3
      ⟨fun z hz => mem_pairs_orth.2 ⟨hσ'.1 z hz, hyσ z hz⟩, hσ'.2⟩
      ⟨fun z hz => mem_pairs_orth.2 ⟨hτ'.1 z hz, hyτ z hz⟩, hτ'.2⟩
    refine ⟨g' * g, mul_mem (swaps_mono (pairs_mono inf_le_left inf_le_left) hg') hg, ?_⟩
    have h4 : g' • y = y := swaps_smul_eq (fun z hz => (mem_pairs_orth.1 hz).2.symm) hg'
    rw [List.map_cons, mul_smul, hgx, h4, ← hgg, List.map_map]
    simp [mul_smul]

end UnimodularPair
