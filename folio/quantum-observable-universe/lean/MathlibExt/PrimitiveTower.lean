import MathlibExt.PrimitiveTransfer

/-!
# Comparing primitive homology through a tower of intermediate groups

Let `F : G → H` be a group homomorphism, and let `G` and `H` be increasing unions of subgroups
`A N` and `B N` with `F (A N) ≤ B N`.  Suppose that for `N ≥ N₀` the restriction `A N → B N`
factors as `ι N ∘ α N` through a group `D N`, where `α N` is a homology isomorphism in degrees
`≤ m`, and that there are maps `φ N : B N → D (N + 1)` such that, on primitive classes of
degree `m`,

* `ι (N + 1) ∘ φ N` acts as the inclusion `B N ≤ B (N + 1)`, and
* `φ N ∘ ι N ∘ α N` acts as `α (N + 1)` composed with the inclusion `A N ≤ A (N + 1)`.

Then, if the chains over `k` split, `F` induces a bijection between the primitive classes of
`H_m(G)` and of `H_m(H)`: `KTheory.primitive_bijective_of_tower`.

This is the shape of the comparison between `GL(R)` and `GL(K)` for a Dedekind domain `R` with
fraction field `K`: `D N` is the group of automorphisms of `K^N` whose determinant is a unit of
`R`, and `φ N` sends `h` to `diag(h, det h⁻¹)`.
-/

open CategoryTheory

universe u

namespace KTheory

variable (k : Type u) [CommRing k]

section Tower

variable {G : Type u} [Group G] {S : ℕ → Subgroup G}

/-- In an increasing union, a primitive class comes from a primitive class at any large stage. -/
theorem exists_primitive_ge (hS : Monotone S) (hG : ⨆ N, S N = ⊤) (N₀ : ℕ) {m : ℕ}
    {x : groupHomology (Rep.trivial k G k) m} (hx : x ∈ primitiveHomology k G m) :
    ∃ N, N₀ ≤ N ∧ ∃ y ∈ primitiveHomology k (S N) m, homologyMap k (S N).subtype m y = x := by
  obtain ⟨N, y, hy, rfl⟩ := exists_primitive_homologyMap_eq k hS.directed_le hG hx
  refine ⟨max N N₀, le_max_right _ _, homologyMap k (Subgroup.inclusion (hS (le_max_left N N₀)))
    m y, map_mem_primitiveHomology k _ hy, ?_⟩
  rw [← homologyMap_comp]; rfl

theorem homologyMap_inclusion_inclusion {N M L : ℕ} (h₁ : S N ≤ S M) (h₂ : S M ≤ S L) {m : ℕ}
    (y : groupHomology (Rep.trivial k (S N) k) m) :
    homologyMap k (Subgroup.inclusion h₂) m (homologyMap k (Subgroup.inclusion h₁) m y) =
      homologyMap k (Subgroup.inclusion (h₁.trans h₂)) m y := by
  rw [← homologyMap_comp]; rfl

theorem homologyMap_subtype_inclusion {N M : ℕ} (h : S N ≤ S M) {m : ℕ}
    (y : groupHomology (Rep.trivial k (S N) k) m) :
    homologyMap k (S M).subtype m (homologyMap k (Subgroup.inclusion h) m y) =
      homologyMap k (S N).subtype m y := by
  rw [← homologyMap_comp]; rfl

end Tower

variable [SSet.SplitChains k]

variable {G H : Type u} [Group G] [Group H] (F : G →* H) {A : ℕ → Subgroup G}
  {B : ℕ → Subgroup H} (hF : ∀ N, A N ≤ (B N).comap F)

/-- The restriction `A N → B N` of `F`. -/
def towerRes (N : ℕ) : A N →* B N :=
  (F.comp (A N).subtype).codRestrict (B N) fun a => hF N a.2

theorem subtype_comp_towerRes (N : ℕ) :
    (B N).subtype.comp (towerRes F hF N) = F.comp (A N).subtype := rfl

theorem towerRes_comp_inclusion {N M : ℕ} (hA : A N ≤ A M) (hB : B N ≤ B M) :
    (towerRes F hF M).comp (Subgroup.inclusion hA) =
      (Subgroup.inclusion hB).comp (towerRes F hF N) := rfl

variable {D : ℕ → Type u} [∀ N, Group (D N)] (α : ∀ N, A N →* D N) (ι : ∀ N, D N →* B N)
  (φ : ∀ N, B N →* D (N + 1))

/-- **Primitive classes through a tower.** -/
theorem primitive_bijective_of_tower (hA : Monotone A) (hAG : ⨆ N, A N = ⊤) (hB : Monotone B)
    (hBG : ⨆ N, B N = ⊤) (N₀ m : ℕ)
    (hια : ∀ N, (ι N).comp (α N) = towerRes F hF N)
    (hα : ∀ N, N₀ ≤ N → ∀ t ≤ m, Function.Bijective (homologyMap k (α N) t))
    (hφB : ∀ N, N₀ ≤ N → ∀ b ∈ primitiveHomology k (B N) m,
      homologyMap k ((ι (N + 1)).comp (φ N)) m b =
        homologyMap k (Subgroup.inclusion (hB N.le_succ)) m b)
    (hφA : ∀ N, N₀ ≤ N → ∀ a ∈ primitiveHomology k (A N) m,
      homologyMap k ((φ N).comp ((ι N).comp (α N))) m a =
        homologyMap k ((α (N + 1)).comp (Subgroup.inclusion (hA N.le_succ))) m a) :
    (∀ x ∈ primitiveHomology k G m, homologyMap k F m x = 0 → x = 0) ∧
      ∀ y ∈ primitiveHomology k H m, ∃ x ∈ primitiveHomology k G m, homologyMap k F m x = y := by
  have hFsub (N : ℕ) (a : groupHomology (Rep.trivial k (A N) k) m) :
      homologyMap k F m (homologyMap k (A N).subtype m a) =
        homologyMap k (B N).subtype m (homologyMap k (ι N) m (homologyMap k (α N) m a)) := by
    rw [← homologyMap_comp, ← homologyMap_comp, ← homologyMap_comp, MonoidHom.comp_assoc,
      hια, subtype_comp_towerRes]
  constructor
  · intro x hx h0
    obtain ⟨N, hN, a, ha, rfl⟩ := exists_primitive_ge k hA hAG N₀ hx
    rw [hFsub] at h0
    obtain ⟨M, hNM, hM⟩ := exists_homologyMap_inclusion_eq_zero k hB.directed_le hBG m _ h0
    set L := max M N
    have hNL : N ≤ L := le_max_right M N
    have hBL : homologyMap k (Subgroup.inclusion (hB hNL)) m
        (homologyMap k (ι N) m (homologyMap k (α N) m a)) = 0 := by
      rw [← homologyMap_inclusion_inclusion k hNM (hB (le_max_left M N)), hM, map_zero]
    set a' := homologyMap k (Subgroup.inclusion (hA hNL)) m a
    have ha' : a' ∈ primitiveHomology k (A L) m := map_mem_primitiveHomology k _ ha
    have h1 : homologyMap k (ι L) m (homologyMap k (α L) m a') = 0 := by
      rw [← homologyMap_comp, hια, ← homologyMap_comp, towerRes_comp_inclusion F hF _ (hB hNL),
        homologyMap_comp, ← hια, homologyMap_comp]
      exact hBL
    have h2 := hφA L (hN.trans hNL) a' ha'
    rw [homologyMap_comp, homologyMap_comp, h1, map_zero, homologyMap_comp] at h2
    have h3 : homologyMap k (Subgroup.inclusion (hA L.le_succ)) m a' = 0 :=
      (hα (L + 1) ((hN.trans hNL).trans L.le_succ) m le_rfl).1 (by rw [← h2, map_zero])
    rw [← homologyMap_subtype_inclusion k (hA hNL), ← homologyMap_subtype_inclusion k
      (hA L.le_succ), h3, map_zero]
  · intro y hy
    obtain ⟨N, hN, b, hb, rfl⟩ := exists_primitive_ge k hB hBG N₀ hy
    obtain ⟨a, ha⟩ := (hα (N + 1) (hN.trans N.le_succ) m le_rfl).2 (homologyMap k (φ N) m b)
    have hpa : a ∈ primitiveHomology k (A (N + 1)) m :=
      mem_primitiveHomology_of_map (α (N + 1)) (hα (N + 1) (hN.trans N.le_succ))
        (ha ▸ map_mem_primitiveHomology k (φ N) hb)
    refine ⟨homologyMap k (A (N + 1)).subtype m a, map_mem_primitiveHomology k _ hpa, ?_⟩
    rw [hFsub, ha, ← homologyMap_comp k (φ N) (ι (N + 1)), hφB N hN b hb,
      homologyMap_subtype_inclusion]

end KTheory
