import QOU.Transcendental.MathlibExt.ElectricalCellHomeo

/-!
# The cells of the nonnegative part of the symplectic group (Lam–Pylyavskyy, Proposition 4.2)

The decomposition of the nonnegative part of the symplectic group of `K^{2n}` into cells
(`MathlibExt.Electrical.Cells.proposition_4_2`), with the statement that every reduced word
parametrises its cell homeomorphically (`isEmbedding_evalWord`).

Archimedean step: T3 `MathlibExt.Electrical.Cells.proposition_4_2_symplectic`.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Proposition 4.2. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical.Cells

open Equiv ExpBraid Filter Topology

/-- **Lam–Pylyavskyy, Proposition 4.2**, for the nonnegative part of the symplectic group of
`K^{2n}`, with the generators `uᵢ(a) = exp(a eᵢ)`, `1 ≤ i ≤ 2n`: the cells `E(w)`, `w ∈ S_{2n+1}`,
are disjoint and cover the nonnegative part, and for every reduced word `l` of `w` the map `ψ_l` is
a homeomorphism from the positive parameters onto `E(w)`. `K` is an ordered commutative ring with a
topology for which it is a topological ring with continuous inversion, and its positive elements are
invertible, as the relation (3) of Theorem 4.1 requires; the source has `K = ℝ`.
Ref: [lam-pylyavskyy2015] Proposition 4.2. Cited result: arxiv-1103.3475v3#proposition:4.2 -/
theorem proposition_4_2_symplectic {K : Type*} [CommRing K] [TopologicalSpace K]
    [IsTopologicalRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (hinv : ∀ u : Kˣ, ContinuousAt Ring.inverse (u : K)) (hK : ∀ a : K, 0 < a → IsUnit a) (n : ℕ) :
    let hω := pathForm_isAlt (k := K) (2 * n)
    let x : Fin (2 * n) → Fin (2 * n) → K := fun i => Pi.single i 1
    (∀ w w', w ≠ w' → Disjoint (cell hω x w) (cell hω x w')) ∧
    (⋃ w, cell hω x w = nonnegPart (expGen hω x)) ∧
    ∀ l w, IsReduced l w →
      IsEmbedding (fun (a : {a : Fin l.length → K // ∀ k, 0 < a k}) v =>
        evalWord (expGen hω x) l a v) ∧
      Set.range (fun a : {a : Fin l.length → K // ∀ k, 0 < a k} => evalWord (expGen hω x) l a)
        = cell hω x w := by
  intro hω x
  obtain ⟨y, hy⟩ := exists_isLeftEnd (K := K) n
  have hx : IsPath (pathForm K (2 * n)) x := isPath_single _
  obtain ⟨h1, -, h3⟩ := proposition_4_2 hω hx hy
  refine ⟨h1, (h3 hK).2, fun l w hl => ⟨?_, ?_⟩⟩
  · have hc : ∀ i, Continuous (pathForm K (2 * n) (x i)) := fun i => by
      have hpad : ∀ j, Continuous fun v : Fin (2 * n) → K => pad v j := fun j => by
        by_cases hj : j < 2 * n
        · simp only [pad, LinearMap.coe_mk, AddHom.coe_mk, dif_pos hj]
          exact continuous_apply _
        · simp only [pad_of_le _ (not_lt.mp hj)]
          exact continuous_const
      change Continuous fun v => ∑ j ∈ Finset.range (2 * n),
        (pad (x i) j * pad v (j + 1) - pad (x i) (j + 1) * pad v j)
      exact continuous_finset_sum _ fun j _ =>
        (continuous_const.mul (hpad _)).sub (continuous_const.mul (hpad _))
    have h := isEmbedding_evalWord hinv hω hx hc (ContinuousLinearMap.id K _) (fun i => rfl) hy hl
    refine h.comp (f := fun a : {a : Fin l.length → K // ∀ k, 0 < a k} =>
      ⟨a.1, fun k => hK _ (a.2 k)⟩) ?_
    exact IsEmbedding.of_comp (continuous_subtype_val.subtype_mk _) continuous_subtype_val
      IsEmbedding.subtypeVal
  · rw [(h3 hK).1 l w hl]
    ext g
    constructor
    · rintro ⟨a, rfl⟩; exact ⟨a.1, a.2, rfl⟩
    · rintro ⟨a, ha, rfl⟩; exact ⟨⟨a, ha⟩, rfl⟩

end MathlibExt.Electrical.Cells
