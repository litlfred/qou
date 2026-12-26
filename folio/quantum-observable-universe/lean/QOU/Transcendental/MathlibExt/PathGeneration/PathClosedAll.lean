import QOU.MathlibExt.PathGeneration.SegZeroOne

/-!
# PathGeneration: `PathClosed.all`

* `PathClosed`: a property of paths that is invariant under homotopy and composition.
* `PathClosed.all`

Archimedean step: T3 `PathClosed.all`
-/

open unitInterval Topology

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A property of paths that is invariant under homotopy and composition. -/
structure PathClosed (P : ∀ x y : X, Path x y → Prop) : Prop where
  homotopic {x y : X} {γ γ' : Path x y} : γ.Homotopic γ' → P x y γ → P x y γ'
  trans {x y z : X} {γ : Path x y} {γ' : Path y z} : P x y γ → P y z γ' → P x z (γ.trans γ')

theorem PathClosed.all {P : ∀ x y : X, Path x y → Prop} (hP : PathClosed P) {ι : Type*}
    (c : ι → Set X) (hc : ∀ i, IsOpen (c i)) (cover : ⋃ i, c i = Set.univ)
    (h : ∀ i (x y : X) (γ : Path x y), Set.range γ ⊆ c i → P x y γ) (x y : X) (γ : Path x y) :
    P x y γ := by
  obtain ⟨t, t0, tm, ⟨n, tn⟩, ht⟩ := exists_monotone_Icc_subset_open_cover_unitInterval
    (c := fun i => γ ⁻¹' c i) (fun i => (hc i).preimage γ.continuous)
    (by rw [← Set.preimage_iUnion, cover, Set.preimage_univ])
  have step (n : ℕ) : P _ _ ((seg (t n) (t (n + 1))).map γ.continuous) := by
    obtain ⟨i, hi⟩ := ht n
    refine h i _ _ _ ?_
    rintro _ ⟨s, rfl⟩
    exact hi (seg_mem (tm n.le_succ) s)
  have start : P _ _ ((seg 0 (t 0)).map γ.continuous) := by
    obtain ⟨i, hi⟩ := ht 0
    refine h i _ _ _ ?_
    rintro _ ⟨s, rfl⟩
    have hs := seg_mem (show (0 : I) ≤ t 0 from t0.ge) s
    exact hi ⟨t0.le.trans hs.1, hs.2.trans (tm (Nat.le_succ 0))⟩
  have all (n : ℕ) : P _ _ ((seg 0 (t n)).map γ.continuous) := by
    induction n with
    | zero => exact start
    | succ n ih =>
      refine hP.homotopic ?_ (hP.trans ih (step n))
      rw [← Path.map_trans]
      exact (SimplyConnectedSpace.paths_homotopic _ _).map ⟨γ, γ.continuous⟩
  have last : P _ _ ((seg 0 1).map γ.continuous) := tn n le_rfl ▸ all n
  have cast : ∀ (x y : X) (hx : x = γ 0) (hy : y = γ 1),
      P x y (((seg 0 1).map γ.continuous).cast hx hy) := by
    rintro _ _ rfl rfl; exact last
  convert cast x y γ.source.symm γ.target.symm using 1
  ext s
  exact congrArg γ (seg_zero_one s).symm
