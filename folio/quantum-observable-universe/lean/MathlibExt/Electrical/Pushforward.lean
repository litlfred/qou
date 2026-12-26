import MathlibExt.Electrical.Kirchhoff

/-!
# Monotonicity of effective resistance under maps of networks

Let `π : V → W` be any map of finite vertex sets, `N` a network on `V` and `N'` a network on `W`
such that, for `u ≠ v`, the total conductance of `N` between the fibres `π⁻¹ u` and `π⁻¹ v` is at
most the conductance of `N'` between `u` and `v`. Then

  `R_{N'}(π a, π b) ≤ R_N(a, b)`  (`effRes_map_le`).

One statement covers the three moves used for towers of networks:

* `π = id`: Rayleigh's monotonicity law (raising conductances lowers resistance);
* `π` injective: embedding a network into a larger one (the *free* exhaustion step);
* `π` surjective with equality: identifying (shorting) vertices, i.e. the *wired* step.

The proof pushes the unit current of `N` forward along `π` and applies Thomson's principle in
`N'`. The energy estimate is the Cauchy–Schwarz (Sedrakyan) inequality
`(Σ θᵢ)² / Σ cᵢ ≤ Σ θᵢ² / cᵢ` on each pair of fibres.

## References

* Lyons–Peres, *Probability on Trees and Networks*, CUP 2016, §2.4 (Rayleigh monotonicity;
  shorting and cutting), §9.1 (free and wired limits).
* C. St. J. A. Nash-Williams, *Random walk and electric currents in networks*, Proc. Cambridge
  Philos. Soc. 55 (1959) 181–194 (shorting).
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

variable {V W : Type*} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W]
variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

namespace Network

/-- For an antisymmetric flow, the total flow inside one set is zero. -/
theorem sum_sum_antisymm_eq_zero {θ : V → V → K} (ha : Antisymm θ) (s : Finset V) :
    ∑ x ∈ s, ∑ y ∈ s, θ x y = 0 := by
  have h : ∑ x ∈ s, ∑ y ∈ s, θ x y = - ∑ x ∈ s, ∑ y ∈ s, θ x y := by
    conv_lhs => rw [sum_comm]
    rw [← sum_neg_distrib]; congr 1; funext x; rw [← sum_neg_distrib]; congr 1; funext y
    rw [ha]
  linarith

/-- Summing over fibres of `π` in both variables recovers the full double sum. -/
theorem sum_fibres (π : V → W) (G : V → V → K) :
    ∑ u, ∑ v, ∑ x ∈ univ with π x = u, ∑ y ∈ univ with π y = v, G x y = ∑ x, ∑ y, G x y := by
  have : ∀ u, ∑ v, ∑ x ∈ univ with π x = u, ∑ y ∈ univ with π y = v, G x y
      = ∑ x ∈ univ with π x = u, ∑ y, G x y := by
    intro u; rw [sum_comm]; congr 1; funext x; exact sum_fiberwise univ π (G x)
  simp_rw [this]
  exact sum_fiberwise univ π (fun x => ∑ y, G x y)

/-- Restricting a double sum to the pairs of positive conductance. -/
theorem sum_pos_pairs (N : Network V K) (A B : Finset V) (f : V → V → K)
    (hf : ∀ x ∈ A, ∀ y ∈ B, ¬ (0 < N.c x y) → f x y = 0) :
    ∑ x ∈ A, ∑ y ∈ B, f x y = ∑ p ∈ (A ×ˢ B).filter (fun p => 0 < N.c p.1 p.2), f p.1 p.2 := by
  rw [Finset.sum_filter, Finset.sum_product]
  refine sum_congr rfl fun x hx => sum_congr rfl fun y hy => ?_
  split_ifs with h
  · rfl
  · exact hf x hx y hy h

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Effective resistance decreases along maps of networks** that do not lose conductance
between fibres. -/
theorem effRes_map_le [Nonempty V] (N : Network V K) (N' : Network W K) (π : V → W)
    (hc : ∀ u v, u ≠ v →
      ∑ x ∈ univ with π x = u, ∑ y ∈ univ with π y = v, N.c x y ≤ N'.c u v)
    (hL : N.Liouville) (hL' : N'.Liouville) (a b : V) :
    N'.effRes (π a) (π b) ≤ N.effRes a b := by
  haveI : Nonempty W := ⟨π a⟩
  obtain ⟨φ, hφ⟩ := N.exists_unit_potential hL a b
  set I := N.current φ with hI
  have hIa : Antisymm I := N.current_antisymm' φ
  set F : W → W → K := fun u v => ∑ x ∈ univ with π x = u, ∑ y ∈ univ with π y = v, I x y
  set θ : W → W → K := fun u v => if u = v then 0 else F u v with hθ
  -- `θ` is antisymmetric
  have hθa : Antisymm θ := by
    intro u v
    by_cases h : u = v
    · subst h; simp [θ]
    · simp only [θ, if_neg h, if_neg (Ne.symm h), F]
      rw [sum_comm, ← sum_neg_distrib]; congr 1; funext x; rw [← sum_neg_distrib]
      congr 1; funext y; rw [hIa]
  -- conductance between fibres vanishes ⇒ no current between them
  have hfib0 : ∀ u v, u ≠ v → N'.c u v = 0 →
      ∀ x ∈ (univ : Finset V).filter (π · = u), ∀ y ∈ (univ : Finset V).filter (π · = v),
        N.c x y = 0 := by
    intro u v huv h0 x hx y hy
    have hle := hc u v huv; rw [h0] at hle
    have hnn : ∀ x ∈ (univ : Finset V).filter (π · = u),
        0 ≤ ∑ y ∈ univ with π y = v, N.c x y := fun x _ => sum_nonneg fun y _ => N.nonneg x y
    have hz := (sum_eq_zero_iff_of_nonneg hnn).1 (le_antisymm hle (sum_nonneg hnn)) x hx
    exact (sum_eq_zero_iff_of_nonneg fun y _ => N.nonneg x y).1 hz y hy
  have hθs : N'.Supported θ := by
    intro u v h0
    by_cases huv : u = v
    · simp [θ, huv]
    · simp only [θ, if_neg huv, F]
      refine sum_eq_zero fun x hx => sum_eq_zero fun y hy => ?_
      simp [hI, current, hfib0 u v huv h0 x hx y hy]
  -- the divergence of `θ` is the pushed-forward unit source
  have hθd : divergence θ = unitSrc (π a) (π b) := by
    funext u
    have h1 : ∑ v, θ u v = ∑ v, F u v - F u u := by
      rw [eq_sub_iff_add_eq, ← sum_erase_add _ _ (mem_univ u)]
      simp only [θ, if_pos rfl]
      rw [← sum_erase_add _ _ (mem_univ u)]
      simp only [add_zero]
      congr 1
      exact sum_congr rfl fun v hv => by rw [if_neg (Ne.symm (ne_of_mem_erase hv))]
    have h2 : ∑ v, F u v = ∑ x ∈ univ with π x = u, unitSrc a b x := by
      simp only [F]; rw [sum_comm]; congr 1; funext x
      rw [sum_fiberwise univ π (I x)]
      exact congrFun ((N.kcl φ).trans hφ) x
    have h3 : F u u = 0 := sum_sum_antisymm_eq_zero hIa _
    simp only [divergence, h1, h2, h3, sub_zero, unitSrc, sum_sub_distrib, sum_ite_eq',
      mem_filter, mem_univ, true_and]
    simp [eq_comm]
  -- energy estimate
  have hE : N'.flowEnergy θ ≤ N.flowEnergy I := by
    unfold flowEnergy
    refine mul_le_mul_of_nonneg_left ?_ (by norm_num)
    rw [← sum_fibres π (fun x y => I x y ^ 2 / N.c x y)]
    refine sum_le_sum fun u _ => sum_le_sum fun v _ => ?_
    have hnn : 0 ≤ ∑ x ∈ univ with π x = u, ∑ y ∈ univ with π y = v, I x y ^ 2 / N.c x y :=
      sum_nonneg fun x _ => sum_nonneg fun y _ => div_nonneg (sq_nonneg _) (N.nonneg x y)
    by_cases huv : u = v
    · simp [θ, huv]; simpa [huv] using hnn
    simp only [θ, if_neg huv]
    -- reduce both double sums to the positive-conductance pairs
    set P := ((univ.filter (π · = u)) ×ˢ (univ.filter (π · = v))).filter
      (fun p : V × V => 0 < N.c p.1 p.2)
    have hIz : ∀ p ∈ (univ.filter (π · = u)) ×ˢ (univ.filter (π · = v)),
        ¬ (0 < N.c p.1 p.2) → N.c p.1 p.2 = 0 := fun p _ h =>
      le_antisymm (not_lt.1 h) (N.nonneg _ _)
    have hz : ∀ x y, ¬ (0 < N.c x y) → N.c x y = 0 := fun x y h =>
      le_antisymm (not_lt.1 h) (N.nonneg _ _)
    have eF : F u v = ∑ p ∈ P, I p.1 p.2 :=
      N.sum_pos_pairs _ _ _ fun x _ y _ h => by simp [hI, current, hz x y h]
    have eC : ∑ x ∈ univ with π x = u, ∑ y ∈ univ with π y = v, N.c x y
        = ∑ p ∈ P, N.c p.1 p.2 :=
      N.sum_pos_pairs _ _ _ fun x _ y _ h => hz x y h
    have eE : ∑ x ∈ univ with π x = u, ∑ y ∈ univ with π y = v, I x y ^ 2 / N.c x y
        = ∑ p ∈ P, I p.1 p.2 ^ 2 / N.c p.1 p.2 :=
      N.sum_pos_pairs _ _ _ fun x _ y _ h => by simp [hz x y h]
    rw [eF, eE]
    have hsed := sq_sum_div_le_sum_sq_div P (fun p => I p.1 p.2) (g := fun p => N.c p.1 p.2)
      (fun p hp => (mem_filter.1 hp).2)
    refine le_trans ?_ hsed
    rcases (sum_nonneg fun p _ => N.nonneg p.1 p.2 : 0 ≤ ∑ p ∈ P, N.c p.1 p.2).lt_or_eq
      with hpos | hzero
    · exact div_le_div_of_nonneg_left (sq_nonneg _) hpos (eC ▸ hc u v huv)
    · have : ∀ p ∈ P, N.c p.1 p.2 = 0 :=
        (sum_eq_zero_iff_of_nonneg fun p _ => N.nonneg p.1 p.2).1 hzero.symm
      have hz : ∑ p ∈ P, I p.1 p.2 = 0 :=
        sum_eq_zero fun p hp => by simp [hI, current, this p hp]
      rw [hz, ← hzero]; simp
  calc N'.effRes (π a) (π b) ≤ N'.flowEnergy θ := N'.effRes_le_flowEnergy hL' hθa hθs hθd
    _ ≤ N.flowEnergy I := hE
    _ = N.effRes a b := (N.effRes_eq_flowEnergy_current hL hφ).symm

/-- The embedding case: a network that sits inside a larger one, with no less conductance on its
edges, has no smaller effective resistances. -/
theorem effRes_embed_le [Nonempty V] (N : Network V K) (N' : Network W K) (e : V → W)
    (he : Function.Injective e) (hc : ∀ x y, x ≠ y → N.c x y ≤ N'.c (e x) (e y))
    (hL : N.Liouville) (hL' : N'.Liouville) (a b : V) :
    N'.effRes (e a) (e b) ≤ N.effRes a b := by
  refine effRes_map_le N N' e (fun u v huv => ?_) hL hL' a b
  by_cases hu : ∃ x, e x = u
  · obtain ⟨x, rfl⟩ := hu
    have hfx : (univ : Finset V).filter (e · = e x) = {x} := by
      ext z; simp [he.eq_iff]
    rw [hfx, sum_singleton]
    by_cases hv : ∃ y, e y = v
    · obtain ⟨y, rfl⟩ := hv
      have hfy : (univ : Finset V).filter (e · = e y) = {y} := by
        ext z; simp [he.eq_iff]
      rw [hfy, sum_singleton]
      exact hc x y (fun h => huv (h ▸ rfl))
    · have : (univ : Finset V).filter (e · = v) = ∅ := by
        ext z; simp only [mem_filter, mem_univ, true_and, Finset.notMem_empty, iff_false]
        exact fun h => hv ⟨z, h⟩
      rw [this, sum_empty]; exact N'.nonneg _ _
  · have : (univ : Finset V).filter (e · = u) = ∅ := by
      ext z; simp only [mem_filter, mem_univ, true_and, Finset.notMem_empty, iff_false]
      exact fun h => hu ⟨z, h⟩
    rw [this, sum_empty]; exact N'.nonneg _ _

end Network

end MathlibExt.Electrical
