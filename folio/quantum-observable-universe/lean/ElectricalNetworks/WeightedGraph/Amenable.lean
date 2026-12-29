import ElectricalNetworks.WeightedGraph.Cheeger

/-!
# Amenable weighted graphs over an ordered commutative ring

A weighted graph is *amenable* when it has non-empty finite sets whose boundary is an arbitrarily small part of their mass.
A small part is written without division, as `m · boundary ≤ ε · mass` for every `ε, m > 0`.

* `WeightedGraph.amenable_iff_form`: this is so exactly when the quotients `⟨x, N x⟩ / ⟨x, x⟩` of finitely supported vectors come
  arbitrarily close to the eigenvalue `D`. This is the theorem of Kesten without the completion `ℓ²`.
* `WeightedGraph.sum_sq_le`: a bound for the quadratic form bounds every finite part of `N y`, for each `y ≥ 0`.

-- Ref: [kesten1959]; [popa1994].
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Finset

namespace MathlibExt.WeightedGraph

variable {I K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (G : WeightedGraph I K)

/-- **The isoperimetric condition** (Følner): there are non-empty finite sets whose boundary is an
arbitrarily small part of their mass. Over a field it is enough to take `m = 1`. -/
def Amenable [DecidableEq I] (G : WeightedGraph I K) : Prop :=
  ∀ ε m : K, 0 < ε → 0 < m → ∃ S : Finset I, S.Nonempty ∧ m * G.boundary S ≤ ε * G.mass S

theorem form_le_of_le {r s : K} (hrs : r ≤ s) (h : ∀ x : I →₀ K, ip x (G.op x) ≤ r * ip x x)
    (x : I →₀ K) : ip x (G.op x) ≤ s * ip x x :=
  (h x).trans (mul_le_mul_of_nonneg_right hrs (ip_self_nonneg x))

theorem op_congr {H : WeightedGraph I K} (h : G.N = H.N) : G.op = H.op := by rw [op, op, h]

/-- A bound for the quadratic form on finitely supported vectors bounds every finite part of `N y`, for `y ≥ 0`. -/
theorem sum_sq_le [DecidableEq I] {r : K} (hr : 0 < r) (h : ∀ x : I →₀ K, ip x (G.op x) ≤ r * ip x x) (y : I → K) {C : K}
    (hC : ∀ V : Finset I, ∑ b ∈ V, y b ^ 2 ≤ C) (F : Finset I) :
    ∑ a ∈ F, (∑ b ∈ G.nbhd F, G.N a b * y b) ^ 2 ≤ r ^ 2 * C := by
  set V := G.nbhd F
  let z : I →₀ K := ∑ b ∈ V, Finsupp.single b (y b)
  have hz : ∀ b, z b = if b ∈ V then y b else 0 := fun b => by
    simp [z, Finsupp.finset_sum_apply, Finsupp.single_apply]
  have hzV : z.support ⊆ V := fun b hb => by
    by_contra h
    exact Finsupp.mem_support_iff.1 hb (by rw [hz, if_neg h])
  have h1 : ip z z = ∑ b ∈ V, y b ^ 2 := by
    rw [ip_eq _ hzV]
    exact sum_congr rfl fun b hb => by rw [hz, if_pos hb, sq]
  have h2 : ∀ a, ∑ b ∈ V, G.N a b * y b = G.op z a := fun a => by
    rw [G.op_apply hzV]
    exact sum_congr rfl fun b hb => by rw [hz, if_pos hb]
  have h3 : ∑ a ∈ F, G.op z a ^ 2 ≤ ip (G.op z) (G.op z) := by
    rw [ip_eq _ (subset_union_left (s₂ := F))]
    simp only [← sq]
    exact sum_le_sum_of_subset_of_nonneg subset_union_right fun _ _ _ => sq_nonneg _
  simp only [h2]
  calc _ ≤ r ^ 2 * ip z z := h3.trans (by simpa using G.normSq_op_le zero_le_one hr (by simpa using h) z)
    _ ≤ _ := mul_le_mul_of_nonneg_left (h1 ▸ hC V) (sq_nonneg r)

variable [DecidableEq I]

/-! ## Relabelling the vertices -/

/-- The same graph on another set of labels. -/
noncomputable def relabel {J : Type*} (e : I ≃ J) : WeightedGraph J K where
  N j := (G.N (e.symm j)).equivMapDomain e
  d j := G.d (e.symm j)
  D := G.D
  nonneg _ _ := G.nonneg _ _
  symm _ _ := G.symm _ _
  d_pos _ := G.d_pos _
  eigen j := by
    rw [Finsupp.sum_equivMapDomain, ← G.eigen]
    simp only [Equiv.symm_apply_apply]

theorem Amenable.of_relabel {J : Type*} [DecidableEq J] (e : I ≃ J) (h : (G.relabel e).Amenable) :
    G.Amenable := by
  intro ε m hε hm
  obtain ⟨S, hne, hS⟩ := h ε m hε hm
  refine ⟨S.map e.symm.toEmbedding, hne.map, ?_⟩
  have h1 : G.mass (S.map e.symm.toEmbedding) = (G.relabel e).mass S := by
    rw [mass, sum_map]; rfl
  have h2 : G.boundary (S.map e.symm.toEmbedding) = (G.relabel e).boundary S := by
    rw [boundary, sum_map]
    refine sum_congr rfl fun a _ => ?_
    refine sum_nbij' e e.symm (fun b hb => ?_) (fun b hb => ?_) (fun b _ => e.symm_apply_apply b)
      (fun b _ => e.apply_symm_apply b) fun b _ => ?_
    · rw [mem_sdiff, Finsupp.mem_support_iff] at hb ⊢
      refine ⟨?_, fun h => hb.2 (mem_map.2 ⟨e b, h, e.symm_apply_apply b⟩)⟩
      change G.N (e.symm a) (e.symm (e b)) ≠ 0
      rw [e.symm_apply_apply]; exact hb.1
    · rw [mem_sdiff, Finsupp.mem_support_iff] at hb ⊢
      refine ⟨hb.1, fun h => hb.2 ?_⟩
      obtain ⟨c, hc, hce⟩ := mem_map.1 h
      exact e.symm.injective hce ▸ hc
    · change _ = G.N (e.symm a) (e.symm (e b)) * _ * G.d (e.symm (e b))
      rw [e.symm_apply_apply]; rfl
  rw [h1, h2]; exact hS

/-! ## The theorem of Kesten -/

/-- The graph with every weight multiplied by `m > 0`. -/
noncomputable def scale (m : K) (hm : 0 < m) : WeightedGraph I K where
  N a := m • G.N a
  d := G.d
  D := m * G.D
  nonneg a b := mul_nonneg hm.le (G.nonneg a b)
  symm a b := by rw [Finsupp.smul_apply, Finsupp.smul_apply, G.symm]
  d_pos := G.d_pos
  eigen a := by
    rw [Finsupp.sum_smul_index' fun _ => zero_mul _, mul_assoc, ← G.eigen, Finsupp.mul_sum]
    exact Finsupp.sum_congr fun b _ => by rw [smul_eq_mul, mul_assoc]

theorem scale_op (m : K) (hm : 0 < m) (x : I →₀ K) : (G.scale m hm).op x = m • G.op x := by
  ext a
  rw [Finsupp.smul_apply, op_apply _ subset_rfl, op_apply _ subset_rfl, smul_eq_mul, mul_sum]
  exact sum_congr rfl fun b _ => mul_assoc _ _ _

theorem scale_boundary (m : K) (hm : 0 < m) (S : Finset I) : (G.scale m hm).boundary S = m * G.boundary S := by
  have hV : ∀ a ∈ S, ((G.scale m hm).N a).support ⊆ G.nbhd S := fun a ha =>
    Finsupp.support_smul.trans (G.support_subset_nbhd ha)
  rw [boundary_eq _ hV, G.boundary_eq fun a ha => G.support_subset_nbhd ha, mul_sum]
  refine sum_congr rfl fun a _ => ?_
  rw [mul_sum]
  exact sum_congr rfl fun b _ => by
    change m * G.N a b * G.d a * G.d b = _
    ring

theorem ip_smul_right (m : K) (x y : I →₀ K) : ip x (m • y) = m * ip x y := by
  rw [ip_comm, ip_smul_left, ip_comm]

/-- The form of a basis vector is not negative. -/
theorem form_single_nonneg (a : I) : 0 ≤ ip (Finsupp.single a (1 : K)) (G.op (Finsupp.single a 1)) := by
  rw [ip, Finsupp.sum_single_index (zero_mul _), one_mul, op, Finsupp.linearCombination_single, one_smul]
  exact G.nonneg _ _

/-- **Kesten's theorem without `ℓ²`.** A weighted graph is amenable exactly when the quotients `⟨x, N x⟩ / ⟨x, x⟩` of finitely
supported vectors come arbitrarily close to the eigenvalue. The number `ε / m` is the distance. -/
theorem amenable_iff_form :
    G.Amenable ↔ ∀ ε m : K, 0 < ε → 0 < m → ∃ x : I →₀ K, x ≠ 0 ∧ (m * G.D - ε) * ip x x ≤ m * ip x (G.op x) := by
  constructor
  · intro hA ε m hε hm
    obtain ⟨S, hne, hS⟩ := hA ε m hε hm
    refine ⟨G.indicator S, fun h => ?_, ?_⟩
    · have := G.ip_indicator S
      rw [h] at this
      exact (G.mass_pos hne).ne (by simpa [ip] using this)
    · rw [G.form_indicator, G.ip_indicator]; linarith
  · intro h
    by_contra hA
    simp only [Amenable, not_forall, not_exists, not_and, not_le] at hA
    obtain ⟨δ, m, hδ, hm, hS⟩ := hA
    have hS' : ∀ S : Finset I, δ * (G.scale m hm).mass S ≤ (G.scale m hm).boundary S := fun S => by
      rw [scale_boundary]
      rcases S.eq_empty_or_nonempty with rfl | hne
      · simp [mass, boundary]
      · exact (hS S hne).le
    have hD : 0 < G.D := by
      obtain ⟨x, hx, -⟩ := h 1 1 one_pos one_pos
      obtain ⟨a, -⟩ := Finsupp.support_nonempty_iff.2 hx
      have h1 := hS {a} (singleton_nonempty a)
      have h2 := G.form_indicator {a}
      have h3 := G.mass_pos (singleton_nonempty a)
      have h4 : 0 ≤ ip (G.indicator {a}) (G.op (G.indicator {a})) := by
        rw [ip_eq _ (G.indicator_support _)]
        refine sum_nonneg fun b hb => ?_
        rw [G.op_apply (G.indicator_support _), indicator_apply, if_pos hb]
        refine mul_nonneg (G.d_pos b).le (sum_nonneg fun c hc => mul_nonneg (G.nonneg _ _) ?_)
        rw [indicator_apply, if_pos hc]; exact (G.d_pos c).le
      have h5 : 0 < G.boundary {a} := pos_of_mul_pos_right ((mul_pos hδ h3).trans h1) hm.le
      have h6 : 0 < G.D * G.mass {a} := by linarith
      exact pos_of_mul_pos_left h6 h3.le
    obtain ⟨x, hx, h1⟩ := h (δ ^ 2) (4 * m ^ 2 * G.D) (pow_pos hδ 2) (by positivity)
    have h2 := (G.scale m hm).form_le hδ.le (mul_pos hm hD) hS' x
    change 2 * (m * G.D) * _ ≤ (2 * (m * G.D) ^ 2 - δ ^ 2) * _ at h2
    rw [scale_op, ip_smul_right] at h2
    have h3 := mul_pos (pow_pos hδ 2) (ip_self_pos hx)
    linarith

end MathlibExt.WeightedGraph
