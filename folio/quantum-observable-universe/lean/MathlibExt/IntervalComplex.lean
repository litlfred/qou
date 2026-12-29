import MathlibExt.ListPrism

/-!
# The complex of short nondecreasing sequences of integers is acyclic

Fix `N ≥ 1`.  Integers `a, b` are *close* when `a ≤ b ≤ a + N`; the simplices are the lists of
pairwise close integers, that is, nondecreasing lists `a₀ ≤ ⋯ ≤ a_k ≤ a₀ + N`.  These are the
index sequences of chains of lattices at a prime, and this complex is the quotient of the complex
of lattices by `GL_N` of the ring with the prime inverted.

* `IntervalComplex.acyclic`: the complex is acyclic in every length.

The proof raises the smallest entry of a cycle one step at a time by `a ↦ max a (m + 1)`, which
is homotopic to the identity (`MathlibExt.ListPrism`), until the cycle is concentrated at one
integer, where it is a cone.
-/

namespace IntervalComplex

open OrderedClique Finsupp

/-- Integers at most `N` apart, in order. -/
def Close (N : ℕ) (a b : ℤ) : Prop := a ≤ b ∧ b ≤ a + N

/-- An interval of integers. -/
def Icc (lo hi : ℤ) : Set ℤ := {a | lo ≤ a ∧ a ≤ hi}

variable (k : Type*) [CommRing k] {N : ℕ}

theorem exists_step (hN : 1 ≤ N) (lo hi : ℤ) (hlh : lo < hi) {n : ℕ} {z : List ℤ →₀ k}
    (hz : z ∈ supported k k (simplices (Close N) (Icc lo hi) n)) (h0 : bdry k ℤ z = 0) :
    ∃ w ∈ supported k k (simplices (Close N) Set.univ (n + 1)),
      bdry k ℤ w = mapDomain (List.map fun a => max a (lo + 1)) z - z := by
  obtain ⟨w, hw, hwz⟩ := exists_bdry_eq_map_sub (k := k) (r := Close N) (Y := Icc lo hi)
    (f := fun a => max a (lo + 1))
    (fun x hx => ⟨le_max_left _ _, by
      have := hx.1
      exact max_le (by omega) (by omega)⟩)
    (fun x hx y _ hxy => ⟨hxy.1.trans (le_max_left _ _), max_le hxy.2 (by have := hx.1; omega)⟩)
    (fun x hx y _ hxy => ⟨max_le_max hxy.1 le_rfl, by
      (try dsimp only)
      have := hx.1; have := hxy.1; have := hxy.2
      have := le_max_left x (lo + 1); have := le_max_right x (lo + 1)
      refine max_le ?_ ?_ <;> omega⟩)
    (fun x hx => ⟨le_trans (by omega) (le_max_right _ _), max_le hx.2 (by omega)⟩) hz h0
  exact ⟨w, supported_mono (simplices_mono (Set.subset_univ _) _) hw, hwz⟩

theorem acyclic_Icc (hN : 1 ≤ N) (n : ℕ) : ∀ (d : ℕ) (lo hi : ℤ), hi - lo = d →
    ∀ z ∈ supported k k (simplices (Close N) (Icc lo hi) n), bdry k ℤ z = 0 →
      ∃ w ∈ supported k k (simplices (Close N) Set.univ (n + 1)), bdry k ℤ w = z := by
  intro d
  induction d with
  | zero =>
    intro lo hi hd z hz h0
    refine exists_cone (X := Icc lo hi) (Set.subset_univ _) (e := hi) (Set.mem_univ _)
      (fun y hy => ⟨by have := hy.1; omega, by have := hy.2; omega⟩) hz h0
  | succ d ih =>
    intro lo hi hd z hz h0
    obtain ⟨w, hw, hwz⟩ := exists_step k hN lo hi (by omega) hz h0
    have hz' : mapDomain (List.map fun a => max a (lo + 1)) z ∈
        supported k k (simplices (Close N) (Icc (lo + 1) hi) n) :=
      mapDomain_mem_simplices (Y := Icc lo hi) (Z := Icc (lo + 1) hi)
        (fun x hx y _ hxy => ⟨max_le_max hxy.1 le_rfl, by
          have := hx.1; have := hxy.1; have := hxy.2
          have := le_max_left x (lo + 1); have := le_max_right x (lo + 1)
          refine max_le ?_ ?_ <;> omega⟩)
        (fun x hx => ⟨le_max_right _ _, max_le hx.2 (by omega)⟩) hz
    have h0' : bdry k ℤ (mapDomain (List.map fun a => max a (lo + 1)) z) = 0 := by
      rw [bdry_map, h0, mapDomain_zero]
    obtain ⟨w', hw', hw'z⟩ := ih (lo + 1) hi (by omega) _ hz' h0'
    refine ⟨w' - w, sub_mem hw' hw, ?_⟩
    rw [map_sub, hw'z, hwz]
    abel

/-- **The complex of short nondecreasing sequences of integers is acyclic.** -/
theorem acyclic (hN : 1 ≤ N) (n : ℕ) : Acyclic k (Close N) Set.univ n := by
  intro z hz h0
  -- the entries of `z` lie in a bounded interval
  have hb : ∃ lo hi : ℤ, lo ≤ hi ∧ ∀ l ∈ z.support, ∀ a ∈ l, lo ≤ a ∧ a ≤ hi := by
    refine ⟨-(z.support.sup fun l => (l.map Int.natAbs).sum : ℕ),
      (z.support.sup fun l => (l.map Int.natAbs).sum : ℕ), by omega, fun l hl a ha => ?_⟩
    have h1 : a.natAbs ≤ (l.map Int.natAbs).sum :=
      List.le_sum_of_mem (List.mem_map.2 ⟨a, ha, rfl⟩)
    have h2 : (l.map Int.natAbs).sum ≤ z.support.sup fun l => (l.map Int.natAbs).sum :=
      Finset.le_sup (f := fun l => (l.map Int.natAbs).sum) hl
    constructor <;> omega
  obtain ⟨lo, hi, hlh, hb⟩ := hb
  refine acyclic_Icc k hN n (hi - lo).toNat lo hi (by omega) z ?_ h0
  refine (mem_supported k z).2 fun l hl => ⟨fun a ha => hb l hl a ha, ?_⟩
  exact ((mem_supported k z).1 hz hl).2

end IntervalComplex
