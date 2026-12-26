import QOU.MathlibExt.RiemannHurwitz.SimpleWeights
import QOU.MathlibExt.RiemannHurwitz.QuarticCanonical
import QOU.MathlibExt.BringGenus.LowDegree

/-! # The canonical map is an embedding

`Embeds k z`: the functions `z₀, …, zₙ`, as homogeneous coordinates, separate the points of the
curve and the tangent directions. Some combination of them vanishes at `ν` and not at `ν'`, and
some combination vanishes to order exactly 1 at `ν`; the order is counted from the smallest order
of the `zᵢ`.

`embeds_of_canonical`: this holds when the `zᵢ` span the space `L(W)` of a canonical divisor and
their ratios generate the function field. By `Hyperelliptic.finrank_L_eq_one` no function has
degree at most 2, so `ℓ(W - P) = g - 1` and `ℓ(W - P - Q) = g - 2`. -/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

/-- Homogeneous coordinates that separate points and tangent directions. -/
structure Embeds (k : Type*) {E ι : Type*} [Field k] [Field E] [Algebra k E] [Fintype ι]
    (z : ι → E) : Prop where
  /-- Two points are separated. -/
  sep : ∀ ν ∈ curvePoints k E, ∀ ν' ∈ curvePoints k E, ν ≠ ν' → ∃ a : ι → k,
    ∑ i, a i • z i ≠ 0 ∧ (∃ j, z j ≠ 0 ∧ ν (z j) < ν (∑ i, a i • z i)) ∧
      ∀ i, z i ≠ 0 → ν' (∑ i, a i • z i) ≤ ν' (z i)
  /-- The tangent direction is seen. -/
  tan : ∀ ν ∈ curvePoints k E, ∃ (a : ι → k) (j : ι), ∑ i, a i • z i ≠ 0 ∧ z j ≠ 0 ∧
    (∀ i, z i ≠ 0 → ν (z j) ≤ ν (z i)) ∧ ν (∑ i, a i • z i) = ν (z j) + 1

/-- A common factor does not matter. -/
theorem Embeds.smul {k E ι : Type*} [Field k] [Field E] [Algebra k E] [Fintype ι] {z : ι → E}
    (h : Embeds k z) {c : E} (hc : c ≠ 0) : Embeds k fun i => c * z i := by
  have hs : ∀ a : ι → k, ∑ i, a i • (c * z i) = c * ∑ i, a i • z i := fun a => by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => (mul_smul_comm _ _ _).symm
  have hn : ∀ {i}, c * z i ≠ 0 → z i ≠ 0 := fun hi h0 => hi (by rw [h0, mul_zero])
  refine ⟨fun ν hν ν' hν' hne => ?_, fun ν hν => ?_⟩
  · obtain ⟨a, h0, ⟨j, hj, hj'⟩, h2⟩ := h.sep ν hν ν' hν' hne
    refine ⟨a, ?_, ⟨j, mul_ne_zero hc hj, ?_⟩, fun i hi => ?_⟩
    · rw [hs]; exact mul_ne_zero hc h0
    · rw [hs, hν.1.mul _ _ hc hj, hν.1.mul _ _ hc h0]; omega
    · rw [hs, hν'.1.mul _ _ hc (hn hi), hν'.1.mul _ _ hc h0]
      have := h2 i (hn hi)
      omega
  · obtain ⟨a, j, h0, hj, h1, h2⟩ := h.tan ν hν
    refine ⟨a, j, ?_, mul_ne_zero hc hj, fun i hi => ?_, ?_⟩
    · rw [hs]; exact mul_ne_zero hc h0
    · rw [hν.1.mul _ _ hc (hn hi), hν.1.mul _ _ hc hj]
      have := h1 i (hn hi)
      omega
    · rw [hs, hν.1.mul _ _ hc h0, hν.1.mul _ _ hc hj]; omega

variable {k : Type*} [Field k] [IsAlgClosed k] {E : Type*} [Field E] [Algebra k E]
  [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E]
  [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

theorem dcoeff_pointDiv_self (p : Place (chart₁ k E) (chart₂ k E)) (n : ℤ) :
    dcoeff (pointDiv k E p n) p = n := by simp [pointDiv, dcoeff_divEquiv]

theorem dcoeff_pointDiv_of_ne {p q : Place (chart₁ k E) (chart₂ k E)} (h : q ≠ p) (n : ℤ) :
    dcoeff (pointDiv k E p n) q = 0 := by
  rw [pointDiv, dcoeff_divEquiv, Finsupp.single_eq_of_ne h]

/-- A function in `L(D)` and not in `L(D - q)` has the order `-D(q)` at `q`. -/
theorem pord_of_notMem {D : Divisor (chart₁ k E) (chart₂ k E)}
    {q : Place (chart₁ k E) (chart₂ k E)} {f : E} (h : f ∈ L k E D)
    (h' : f ∉ L k E (D - pointDiv k E q 1)) : f ≠ 0 ∧ pord q f = -dcoeff D q := by
  have hf : f ≠ 0 := fun h0 => h' (h0 ▸ Submodule.zero_mem _)
  refine ⟨hf, ?_⟩
  have h1 := (mem_L_iff_pord hf).1 h
  by_contra hne
  refine h' ((mem_L_iff_pord hf).2 fun p => ?_)
  rw [Plucker.dcoeff_sub]
  have h2 := h1 p
  by_cases hp : p = q
  · subst hp
    rw [dcoeff_pointDiv_self]
    omega
  · rw [dcoeff_pointDiv_of_ne hp]; omega

set_option maxHeartbeats 1600000 in
/-- **The canonical map is an embedding**, when its ratios generate the function field. -/
theorem embeds_of_canonical {ι : Type*} [Fintype ι] {z : ι → E}
    (W : Divisor (chart₁ k E) (chart₂ k E))
    (hRR : ∀ D : Divisor (chart₁ k E) (chart₂ k E),
      (Module.finrank k (L k E D) : ℤ) - Module.finrank k (L k E (W - D)) =
        deg k D + 1 - genus k E)
    (hW : Module.finrank k (L k E W) = genus k E)
    (hLW : L k E W = Submodule.span k (Set.range z)) {j₀ : ι} (hj₀ : z j₀ ≠ 0)
    (hgen : IntermediateField.adjoin k (Set.range fun p : ι × ι => z p.1 / z p.2) = ⊤) :
    Embeds k z := by
  have hzL : ∀ i, z i ∈ L k E W := fun i => hLW ▸ Submodule.subset_span ⟨i, rfl⟩
  have hgen' : IntermediateField.adjoin k ((fun a => a / z j₀) '' (L k E W : Set E)) = ⊤ := by
    rw [eq_top_iff, ← hgen, IntermediateField.adjoin_le_iff]
    rintro _ ⟨⟨i, j⟩, rfl⟩
    have h1 : ∀ i, z i / z j₀ ∈
        IntermediateField.adjoin k ((fun a => a / z j₀) '' (L k E W : Set E)) := fun i =>
      IntermediateField.subset_adjoin k _ ⟨z i, hzL i, rfl⟩
    change z i / z j ∈ _
    rw [← div_div_div_cancel_right₀ hj₀ (z i) (z j)]
    exact div_mem (h1 i) (h1 j)
  have hone : ∀ D : Divisor (chart₁ k E) (chart₂ k E), 0 ≤ D → deg k D ≤ 2 →
      (Module.finrank k (L k E (W - D)) : ℤ) = genus k E - deg k D := fun D h0 h2 => by
    have h1 := Hyperelliptic.finrank_L_eq_one k E mem_range_of_isAlgClosed W hRR hW (hzL j₀) hj₀
      hgen' D h0 h2
    have := hRR D
    rw [h1] at this
    push_cast at this; omega
  have hfin : ∀ D : Divisor (chart₁ k E) (chart₂ k E), FiniteDimensional k (L k E D) :=
    fun D => (riemann k E D).1
  have hdeg : ∀ p : Place (chart₁ k E) (chart₂ k E), deg k (pointDiv k E p 1) = 1 := fun p => by
    rw [deg_pointDiv, placeDeg_eq_one]; ring
  have hpos : ∀ p : Place (chart₁ k E) (chart₂ k E), 0 ≤ pointDiv k E p 1 := fun p => by
    rw [← pointDiv_zero (k := k) p]; exact pointDiv_mono p (by omega)
  -- a coordinate of the smallest order at `p`
  have hmin : ∀ p : Place (chart₁ k E) (chart₂ k E), ∃ j, z j ≠ 0 ∧ pord p (z j) = -dcoeff W p := by
    intro p
    have hex : ∃ j, z j ∉ L k E (W - pointDiv k E p 1) := by
      by_contra hc
      push_neg at hc
      haveI := hfin (W - pointDiv k E p 1)
      have h1 : L k E W ≤ L k E (W - pointDiv k E p 1) := by
        rw [hLW, Submodule.span_le]
        rintro _ ⟨i, rfl⟩
        exact hc i
      have h2 := Submodule.finrank_mono h1
      have h3 := hone _ (hpos p) (by rw [hdeg]; norm_num)
      rw [hdeg] at h3
      omega
    obtain ⟨j, hj⟩ := hex
    exact ⟨j, pord_of_notMem (hzL j) hj⟩
  have hge : ∀ (p : Place (chart₁ k E) (chart₂ k E)) i, z i ≠ 0 → -dcoeff W p ≤ pord p (z i) :=
    fun p i hi => (mem_L_iff_pord hi).1 (hzL i) p
  -- a function in `L(W - p)` and not in `L(W - p - q)`
  have htwo : ∀ p q : Place (chart₁ k E) (chart₂ k E), ∃ a : ι → k, ∑ i, a i • z i ≠ 0 ∧
      -dcoeff W p + 1 ≤ pord p (∑ i, a i • z i) ∧
      pord q (∑ i, a i • z i) = -dcoeff (W - pointDiv k E p 1) q := by
    intro p q
    obtain ⟨f, hf, hf'⟩ : ∃ f ∈ L k E (W - pointDiv k E p 1),
        f ∉ L k E (W - pointDiv k E p 1 - pointDiv k E q 1) := by
      by_contra hc
      push_neg at hc
      haveI := hfin (W - pointDiv k E p 1 - pointDiv k E q 1)
      have h2 := Submodule.finrank_mono (show L k E (W - pointDiv k E p 1) ≤
        L k E (W - pointDiv k E p 1 - pointDiv k E q 1) from hc)
      have h3 := hone _ (hpos p) (by rw [hdeg]; norm_num)
      have h4 := hone _ (add_nonneg (hpos p) (hpos q)) (by rw [deg_add, hdeg, hdeg]; norm_num)
      rw [deg_add, hdeg, hdeg, ← sub_sub] at h4
      rw [hdeg] at h3
      omega
    have hfW : f ∈ L k E W := L_mono (sub_le_self W (hpos p)) hf
    rw [hLW, Submodule.mem_span_range_iff_exists_fun] at hfW
    obtain ⟨a, rfl⟩ := hfW
    obtain ⟨h0, h1⟩ := pord_of_notMem hf hf'
    refine ⟨a, h0, ?_, h1⟩
    have := (mem_L_iff_pord h0).1 hf p
    rw [Plucker.dcoeff_sub, dcoeff_pointDiv_self] at this
    omega
  refine ⟨fun ν hν ν' hν' hne => ?_, fun ν hν => ?_⟩
  · obtain ⟨p, rfl⟩ := mem_curvePoints_iff.1 hν
    obtain ⟨q, rfl⟩ := mem_curvePoints_iff.1 hν'
    obtain ⟨a, h0, h1, h2⟩ := htwo p q
    obtain ⟨j, hj, hj'⟩ := hmin p
    refine ⟨a, h0, ⟨j, hj, by omega⟩, fun i hi => ?_⟩
    rw [h2, Plucker.dcoeff_sub, dcoeff_pointDiv_of_ne (fun h => hne (by rw [h]))]
    have := hge q i hi
    omega
  · obtain ⟨p, rfl⟩ := mem_curvePoints_iff.1 hν
    obtain ⟨a, h0, h1, h2⟩ := htwo p p
    obtain ⟨j, hj, hj'⟩ := hmin p
    refine ⟨a, j, h0, hj, fun i hi => hj' ▸ hge p i hi, ?_⟩
    rw [h2, Plucker.dcoeff_sub, dcoeff_pointDiv_self, hj']
    omega

end RiemannRoch
