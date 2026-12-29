import MathlibExt.Electrical.ElectricalOrbit
import MathlibExt.Electrical.NetworkVector

/-!
# The orbit of the empty network is dense (Lam–Pylyavskyy, Corollary 4.7)

Let `L` be the response matrix of a circular planar network. The operations `vᵢ(t)` with positive
parameters `t`, in the order of the layered word, take the graph of `L` to the graph of an element of the
orbit of the empty network (`exists_word_of_network`): the functionals `lev` have the signs of the big
cell on the vector of the network, since they are nonnegative on good vectors. The parameters can be
arbitrarily small, so `L` is a limit of elements of the orbit (`exists_near_orbit`).

The source derives the corollary from a theorem of de Verdière, Gitler and Vertigan. The proof here does
not use it.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Corollary 4.7. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical.Response

open ExteriorAlgebra Contraction LayeredWords ExpBraid Cells
open scoped Pointwise

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {n : ℕ}

/-! ## The functionals are nonnegative on good vectors -/

theorem nonneg_of_affine_left (hpos : ∀ a : K, 0 < a → IsUnit a) {a b : K}
    (h : ∀ s, 0 < s → 0 ≤ a + s * b) : 0 ≤ a := by
  by_contra ha
  have ha : a < 0 := not_le.mp ha
  have hb : 0 < 2 * (|b| + 1) := by positivity
  obtain ⟨r, hr⟩ := (hpos _ hb).exists_right_inv
  have hr0 : 0 < r := (pos_iff_pos_of_mul_pos (by rw [hr]; exact one_pos : 0 < 2 * (|b| + 1) * r)).mp hb
  have hs : 0 < -a * r := mul_pos (neg_pos.mpr ha) hr0
  have h1 := h _ hs
  have h2 : -a * r * b ≤ -a * r * |b| := mul_le_mul_of_nonneg_left (le_abs_self b) hs.le
  have h3 : 2 * (-a * r * |b|) + 2 * (-a * r) = -a := by linear_combination (-a) * hr
  linarith

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem ops_congr {t t' : ℕ → K} : ∀ (l d : ℕ), (∀ i, d ≤ i → t i = t' i) →
    ops (Yf K n) (av K n) t d l = ops (Yf K n) (av K n) t' d l
  | 0, _, _ => rfl
  | l + 1, d, h => by rw [ops, ops, h d le_rfl, ops_congr l (d + 1) fun i hi => h i (by omega)]

theorem nonneg_of_ops (hpos : ∀ a : K, 0 < a → IsUnit a) (F : ExteriorAlgebra K (State K (Fin (n + 1))) →ₗ[K] K)
    (x : ExteriorAlgebra K (State K (Fin (n + 1)))) : ∀ (l d : ℕ),
      (∀ t : ℕ → K, (∀ i, 0 < t i) → 0 ≤ F (map (ops (Yf K n) (av K n) t d l) x)) → 0 ≤ F x
  | 0, _, h => by
    have := h (fun _ => 1) fun _ => one_pos
    rwa [ops, Module.End.one_eq_id, map_id] at this
  | l + 1, d, h => by
    refine nonneg_of_ops hpos F x l (d + 1) fun t ht => nonneg_of_affine_left hpos
      (b := F (der (av K n d) (Yf K n d) (map (ops (Yf K n) (av K n) t (d + 1) l) x))) fun s hs => ?_
    have := h (fun i => if i = d then s else t i) fun i => by
      (try simp only); split_ifs
      · exact hs
      · exact ht i
    rw [ops, ops_congr (t' := t) l (d + 1) fun i hi => if_neg (by omega), map_mul_apply, map_trans, map_add,
      map_smul, smul_eq_mul, if_pos rfl] at this
    exact this

theorem nonneg_of_state (hpos : ∀ a : K, 0 < a → IsUnit a)
    (F : ExteriorAlgebra K (State K (Fin (n + 1))) →ₗ[K] K) : ∀ (l : ℕ),
      (∀ t : ℕ → ℕ → K, (∀ j i, 0 < t j i) → 0 ≤ F (state K n t l)) → 0 ≤ F (base K n)
  | 0, h => h (fun _ _ => 1) fun _ _ => one_pos
  | l + 1, h => nonneg_of_state hpos F l fun t ht =>
      nonneg_of_ops hpos F _ (l + 1) (l + 1) fun u hu => by
        have := h (fun j => if j = l + 1 then u else t j) fun j i => by
          (try simp only); split_ifs
          · exact hu i
          · exact ht j i
        rwa [state, if_pos rfl, state_congr (t' := t) l fun j hj => if_neg (by omega)] at this

/-- The operations map the big cell to itself. -/
theorem exists_state_of_mem_mon (hpos : ∀ a : K, 0 < a → IsUnit a)
    {g : Module.End K (State K (Fin (n + 1)))} (hg : g ∈ mon K n) :
    ∀ t : ℕ → ℕ → K, (∀ j i, 0 < t j i) → ∃ r : K, 0 < r ∧ ∃ t' : ℕ → ℕ → K, (∀ j i, 0 < t' j i) ∧
      map g (state K n t n) = r • state K n t' n := by
  induction hg using Submonoid.closure_induction with
  | mem g hg =>
    obtain ⟨i, hi, s, hs, rfl⟩ := hg
    intro t ht
    rcases hs.eq_or_lt with rfl | hs
    · exact ⟨1, one_pos, t, ht, by rw [map_trans, zero_smul, add_zero, one_smul]⟩
    · exact exists_state hpos ht hi hs
  | one => exact fun t ht => ⟨1, one_pos, t, ht, by rw [Module.End.one_eq_id, map_id, one_smul]; rfl⟩
  | mul g g' _ _ ih ih' =>
    intro t ht
    obtain ⟨r, hr, t', ht', h1⟩ := ih' t ht
    obtain ⟨r', hr', t'', ht'', h2⟩ := ih t' ht'
    exact ⟨r * r', mul_pos hr hr', t'', ht'', by rw [map_mul_apply, h1, map_smul, h2, smul_smul]⟩

/-- The functional `lev`, with the sign that it has on the big cell. -/
def slev (n k r c : ℕ) : ExteriorAlgebra K (State K (Fin (n + 1))) →ₗ[K] K :=
  lev K n n k r c (state K n (fun _ _ => 1) n) • lev K n n k r c

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem slev_apply (k r c : ℕ) (x : ExteriorAlgebra K (State K (Fin (n + 1)))) :
    slev n k r c x = lev K n n k r c x * lev K n n k r c (state K n (fun _ _ => 1) n) := by
  rw [slev, LinearMap.smul_apply, smul_eq_mul, mul_comm]

theorem slev_state_pos {k r c : ℕ} (hk : k + r = n) (hr : r = 0 ∨ n ≤ c ∧ c + r ≤ 2 * n + 1)
    {t : ℕ → ℕ → K} (ht : ∀ j i, 0 < t j i) : 0 < slev n k r c (state K n t n) := by
  rw [slev_apply]
  exact lev_state_mul_pos ht (fun _ _ => one_pos) n k r c le_rfl hk hr

theorem nonnegOn_slev (hpos : ∀ a : K, 0 < a → IsUnit a) {k r c : ℕ} (hk : k + r = n)
    (hr : r = 0 ∨ n ≤ c ∧ c + r ≤ 2 * n + 1) : NonnegOn (K := K) (slev n k r c) := fun g hg =>
  nonneg_of_state hpos (slev n k r c ∘ₗ (map g).toLinearMap) n fun t ht => by
    obtain ⟨r', hr', t', ht', h⟩ := exists_state_of_mem_mon hpos hg t ht
    rw [LinearMap.comp_apply, AlgHom.toLinearMap_apply, h, map_smul, smul_eq_mul]
    exact (mul_pos hr' (slev_state_pos hk hr ht')).le

/-! ## Networks are taken to the big cell -/

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem map_word_base (t : ℕ → ℕ → K) : ∀ l, map (word K n t l) (base K n) = state K n t l
  | 0 => by rw [word, Module.End.one_eq_id, map_id]; rfl
  | l + 1 => by rw [word, map_mul_apply, map_word_base t l, state]

omit [IsStrictOrderedRing K] in
theorem ops_mem_mon {t : ℕ → K} (ht : ∀ i, 0 < t i) : ∀ (l d : ℕ), d + l ≤ 2 * n + 1 →
    ops (Yf K n) (av K n) t d l ∈ mon K n
  | 0, _, _ => one_mem _
  | l + 1, d, h => mul_mem (Submonoid.subset_closure ⟨d, by omega, t d, (ht d).le, rfl⟩)
      (ops_mem_mon ht l (d + 1) (by omega))

omit [IsStrictOrderedRing K] in
theorem word_mem_mon {t : ℕ → ℕ → K} (ht : ∀ j i, 0 < t j i) : ∀ l, l ≤ n → word K n t l ∈ mon K n
  | 0, _ => one_mem _
  | l + 1, h => mul_mem (ops_mem_mon (ht _) _ _ (by omega)) (word_mem_mon ht l (by omega))

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem stateForm_ops (t : ℕ → K) : ∀ (l d : ℕ), d + l ≤ 2 * n + 1 → ∀ p q : State K (Fin (n + 1)),
    stateForm K _ (ops (Yf K n) (av K n) t d l p) (ops (Yf K n) (av K n) t d l q) = stateForm K _ p q
  | 0, _, _, _, _ => rfl
  | l + 1, d, h, p, q => by
    rw [ops, Module.End.mul_apply, Module.End.mul_apply, stateForm_trans (by omega),
      stateForm_ops t l (d + 1) (by omega)]

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem stateForm_word (t : ℕ → ℕ → K) : ∀ l, l ≤ n → ∀ p q : State K (Fin (n + 1)),
    stateForm K _ (word K n t l p) (word K n t l q) = stateForm K _ p q
  | 0, _, _, _ => rfl
  | l + 1, h, p, q => by
    rw [word, Module.End.mul_apply, Module.End.mul_apply, stateForm_ops _ _ _ (by omega),
      stateForm_word t l (by omega)]

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem ops_tail (t : ℕ → K) : ∀ (l d : ℕ), d + l ≤ 2 * n →
    ops (Yf K n) (av K n) t d l (tail K n 0) = tail K n 0
  | 0, _, _ => rfl
  | l + 1, d, h => by
    rw [ops, Module.End.mul_apply, ops_tail t l (d + 1) (by omega), Contraction.trans_apply, Yf_tail (by omega),
      if_neg (by omega), zero_smul, smul_zero, add_zero]

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem word_tail (t : ℕ → ℕ → K) : ∀ l, l ≤ n → word K n t l (tail K n 0) = tail K n 0
  | 0, _ => rfl
  | l + 1, h => by
    rw [word, Module.End.mul_apply, word_tail t l (by omega), ops_tail _ _ _ (by omega)]

/-- **The word with positive parameters takes a network to the big cell.** -/
theorem exists_word_of_network {V E : Type*} [Fintype V] [DecidableEq V] [Fintype E]
    {N : Net K (Fin (n + 1)) V E} (hpos : ∀ a : K, 0 < a → IsUnit a) (hN : IsNoncrossing N)
    (hw : ∀ e, 0 < N.wt e) {L : Module.End K (Fin (n + 1) → K)} (hL : N.HasResponse L)
    {t : ℕ → ℕ → K} (ht : ∀ j i, 0 < t j i) :
    ∃ t' : ℕ → ℕ → K, (∀ j i, 0 < t' j i) ∧
      (graph L).map (word K n t n) = (graph 0).map (word K n t' n) := by
  obtain ⟨x, hx, c, hc, y, hy, hxy⟩ := exists_vector_of_network hpos hN hw hL
  have hlev := isLevel_graph hL
  refine exists_word hpos n le_rfl _ _ (hx.map (word K n t n)) ⟨?_, fun j hj h => ?_⟩ fun k r c' hk hr => ?_
  · rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩
    rw [stateForm_word t n le_rfl]; exact hlev.iso p hp q hq
  · obtain rfl : j = 0 := by omega
    exact ⟨_, hlev.tail 0 hj h, word_tail t n le_rfl⟩
  · rw [← slev_apply, hxy, map_add, map_add, map_smul, map_smul, smul_eq_mul, map_word_base]
    exact add_pos_of_pos_of_nonneg (mul_pos hc (slev_state_pos hk hr ht))
      (hy _ ((nonnegOn_slev hpos hk hr).comp (word_mem_mon ht n le_rfl)))

/-! ## Small parameters -/

/-- All entries of the matrices differ by less than `ε`. -/
def Near (ε : K) (L M : Module.End K (Fin (n + 1) → K)) : Prop :=
  ∀ i j, |M (unitVec K j) i - L (unitVec K j) i| < ε

theorem exists_half (hpos : ∀ a : K, 0 < a → IsUnit a) {ε : K} (hε : 0 < ε) : ∃ δ : K, 0 < δ ∧ δ + δ = ε := by
  obtain ⟨h, hh⟩ := (hpos 2 two_pos).exists_right_inv
  have hh0 : 0 < h := (pos_iff_pos_of_mul_pos (by rw [hh]; exact one_pos : 0 < 2 * h)).mp two_pos
  exact ⟨ε * h, mul_pos hε hh0, by linear_combination ε * hh⟩

/-- **The operations with small parameters are near the identity.** -/
theorem exists_near (hpos : ∀ a : K, 0 < a → IsUnit a) {L : Module.End K (Fin (n + 1) → K)}
    (hL : L ∈ planarResponse K n) (i : Fin (2 * n + 1)) {ε : K} (hε : 0 < ε) :
    ∃ s : K, 0 < s ∧ ∀ L', (graph L).map (vOp i s) = graph L' → Near ε L L' := by
  by_cases hi : (i : ℕ) % 2 = 0
  · set k : Fin (n + 1) := ⟨i / 2, by omega⟩
    obtain ⟨V, E, _, _, _, N, -, hN, h⟩ := hL
    have hk : 0 ≤ L (unitVec K k) k := h.diag_nonneg (fun e => (hN e).le) k
    set C : K := 1 + ∑ a, ∑ b, |L (unitVec K b) a|
    have hC : ∀ a b, |L (unitVec K b) a| ≤ C := fun a b => by
      have h1 : |L (unitVec K b) a| ≤ ∑ b, |L (unitVec K b) a| :=
        Finset.single_le_sum (f := fun b => |L (unitVec K b) a|) (fun _ _ => abs_nonneg _) (Finset.mem_univ b)
      have h2 : ∑ b, |L (unitVec K b) a| ≤ ∑ a, ∑ b, |L (unitVec K b) a| :=
        Finset.single_le_sum (f := fun a => ∑ b, |L (unitVec K b) a|)
          (fun _ _ => Finset.sum_nonneg fun _ _ => abs_nonneg _) (Finset.mem_univ a)
      linarith
    have hC0 : 0 < C := add_pos_of_pos_of_nonneg one_pos
      (Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => abs_nonneg _)
    obtain ⟨q, hq⟩ := (hpos _ (mul_pos hC0 hC0)).exists_right_inv
    have hq0 : 0 < q := (pos_iff_pos_of_mul_pos (by rw [hq]; exact one_pos : 0 < C * C * q)).mp (mul_pos hC0 hC0)
    obtain ⟨δ, hδ, hδε⟩ := exists_half hpos hε
    refine ⟨δ * q, mul_pos hδ hq0, fun L' hL' a b => ?_⟩
    have hs : 0 < δ * q := mul_pos hδ hq0
    have h1 : 0 < 1 + δ * q * L (unitVec K k) k := add_pos_of_pos_of_nonneg one_pos (mul_nonneg hs.le hk)
    obtain ⟨r, hr⟩ := (hpos _ h1).exists_right_inv
    have hr0 : 0 < r := (pos_iff_pos_of_mul_pos (by rw [hr]; exact one_pos : 0 < _ * r)).mp h1
    have hr1 : r ≤ 1 := by
      have : 0 ≤ δ * q * L (unitVec K k) k * r := mul_nonneg (mul_nonneg hs.le hk) hr0.le
      linarith [hr]
    rw [vOp, dif_pos hi, graph_spike L k hr] at hL'
    rw [← graph_injective hL', spikeResponse_entry, sub_sub_cancel_left, abs_neg, abs_mul, abs_mul, abs_mul,
      abs_of_pos hs, abs_of_pos hr0]
    calc δ * q * |L (unitVec K k) a| * |L (unitVec K b) k| * r
        ≤ δ * q * C * C * 1 := by
          refine mul_le_mul (mul_le_mul (mul_le_mul_of_nonneg_left (hC _ _) hs.le) (hC _ _) (abs_nonneg _)
            (mul_nonneg hs.le hC0.le)) hr1 hr0.le ?_
          exact mul_nonneg (mul_nonneg hs.le hC0.le) hC0.le
      _ = δ := by linear_combination δ * hq
      _ < ε := by linarith
  · obtain ⟨δ, hδ, hδε⟩ := exists_half hpos hε
    refine ⟨δ, hδ, fun L' hL' a b => ?_⟩
    rw [vOp, dif_neg hi, graph_edge] at hL'
    rw [← graph_injective hL', edgeResponse_entry, add_sub_cancel_left]
    have hlt : δ < ε := by linarith
    split_ifs <;> simp [abs_of_pos hδ, hlt, hε]

/-! ## The word as a list -/

omit [IsStrictOrderedRing K] in
theorem exists_list_seg : ∀ (l d : ℕ), d + l ≤ 2 * n → ∃ I : List (Fin (2 * n)),
    ∀ q : List (Fin (2 * n) × K), q.map Prod.fst = I → (∀ p ∈ q, 0 < p.2) →
      evalList (vGen K n) q ∈ seg (letter K n) d l
  | 0, _, _ => ⟨[], fun q hq _ => by rw [List.map_eq_nil_iff.mp hq]; exact Set.mem_one.mpr rfl⟩
  | l + 1, d, h => by
    obtain ⟨I, hI⟩ := exists_list_seg l (d + 1) (by omega)
    refine ⟨⟨d, by omega⟩ :: I, fun q hq hq0 => ?_⟩
    obtain ⟨⟨i, s⟩, q', rfl, rfl, hq'⟩ := List.map_eq_cons_iff.mp hq
    refine ⟨vGen K n ⟨d, by omega⟩ s, ⟨s, hq0 _ List.mem_cons_self, ?_⟩, _,
      hI q' hq' fun p hp => hq0 p (List.mem_cons_of_mem _ hp), ?_⟩
    · exact (vOp_eq_trans (Fin.castSucc (⟨d, by omega⟩ : Fin (2 * n))) s).symm
    · exact (List.prod_cons).symm

omit [IsStrictOrderedRing K] in
theorem exists_list_layers : ∀ l, l ≤ n → ∃ I : List (Fin (2 * n)),
    ∀ q : List (Fin (2 * n) × K), q.map Prod.fst = I → (∀ p ∈ q, 0 < p.2) →
      evalList (vGen K n) q ∈ layers (letter K n) l
  | 0, _ => ⟨[], fun q hq _ => by rw [List.map_eq_nil_iff.mp hq]; exact Set.mem_one.mpr rfl⟩
  | l + 1, h => by
    obtain ⟨I, hI⟩ := exists_list_seg (K := K) (n := n) (l + 1) (l + 1) (by omega)
    obtain ⟨I', hI'⟩ := exists_list_layers l (by omega)
    refine ⟨I ++ I', fun q hq hq0 => ?_⟩
    obtain ⟨q₁, q₂, rfl, h1, h2⟩ := map_fst_append hq
    rw [evalList_append]
    exact Set.mul_mem_mul (hI q₁ h1 fun p hp => hq0 p (List.mem_append_left _ hp))
      (hI' q₂ h2 fun p hp => hq0 p (List.mem_append_right _ hp))

theorem exists_word_of_mem_layers : ∀ (l : ℕ) {g : Module.End K (State K (Fin (n + 1)))},
    g ∈ layers (letter K n) l → ∃ t : ℕ → ℕ → K, (∀ j i, 0 < t j i) ∧ g = word K n t l
  | 0, g, h => ⟨fun _ _ => 1, fun _ _ => one_pos, Set.mem_one.mp h⟩
  | l + 1, g, h => by
    obtain ⟨g₁, h1, g₂, h2, rfl⟩ := h
    obtain ⟨t, ht, rfl⟩ := exists_of_mem_seg _ _ h1
    obtain ⟨t', ht', rfl⟩ := exists_word_of_mem_layers l h2
    refine ⟨fun j => if j = l + 1 then t else t' j, fun j i => ?_, ?_⟩
    · (try simp only); split_ifs
      · exact ht i
      · exact ht' j i
    · rw [word, if_pos rfl, word_congr (t := fun j => if j = l + 1 then t else t' j) (t' := t') l
        fun j hj => if_neg (by omega)]

omit [IsStrictOrderedRing K] in
theorem exists_list_ops {t : ℕ → K} (ht : ∀ i, 0 < t i) : ∀ (l d : ℕ), d + l ≤ 2 * n →
    ∃ q : List (Fin (2 * n) × K), (∀ p ∈ q, 0 ≤ p.2) ∧ ops (Yf K n) (av K n) t d l = evalList (vGen K n) q
  | 0, _, _ => ⟨[], fun _ h => absurd h List.not_mem_nil, rfl⟩
  | l + 1, d, h => by
    obtain ⟨q, hq, h1⟩ := exists_list_ops ht l (d + 1) (by omega)
    refine ⟨(⟨d, by omega⟩, t d) :: q, List.forall_mem_cons.mpr ⟨(ht d).le, hq⟩, ?_⟩
    rw [ops, h1, evalList, evalList, List.map_cons, List.prod_cons]
    congr 1
    exact (vOp_eq_trans (Fin.castSucc (⟨d, by omega⟩ : Fin (2 * n))) (t d)).symm

omit [IsStrictOrderedRing K] in
theorem exists_list_word {t : ℕ → ℕ → K} (ht : ∀ j i, 0 < t j i) : ∀ l, l ≤ n →
    ∃ q : List (Fin (2 * n) × K), (∀ p ∈ q, 0 ≤ p.2) ∧ word K n t l = evalList (vGen K n) q
  | 0, _ => ⟨[], fun _ h => absurd h List.not_mem_nil, rfl⟩
  | l + 1, h => by
    obtain ⟨q, hq, h1⟩ := exists_list_word ht l (by omega)
    obtain ⟨q', hq', h2⟩ := exists_list_ops (n := n) (ht (l + 1)) (l + 1) (l + 1) (by omega)
    refine ⟨q' ++ q, fun p hp => (List.mem_append.mp hp).elim (hq' p) (hq p), ?_⟩
    rw [word, h1, h2, evalList_append]

/-- If the words with the indices `I` take the graph of `L` to the graphs of elements of `O`, for all
positive parameters, then `L` is a limit of elements of `O`. -/
theorem exists_near_of_words (hpos : ∀ a : K, 0 < a → IsUnit a) (O : Set (Module.End K (Fin (n + 1) → K)))
    (I : List (Fin (2 * n))) : ∀ L ∈ planarResponse K n,
    (∀ q : List (Fin (2 * n) × K), q.map Prod.fst = I → (∀ p ∈ q, 0 < p.2) →
      ∃ M ∈ O, (graph L).map (evalList (vGen K n) q) = graph M) →
        ∀ ε : K, 0 < ε → ∃ M ∈ O, Near ε L M := by
  induction I using List.reverseRecOn with
  | nil =>
    intro L _ h ε hε
    obtain ⟨M, hM, h1⟩ := h [] rfl fun p hp => absurd hp List.not_mem_nil
    have h2 : graph L = graph M := (Submodule.map_id _).symm.trans h1
    refine ⟨M, hM, fun i j => ?_⟩
    rw [graph_injective h2, sub_self, abs_zero]; exact hε
  | append_singleton I i ih =>
    intro L hL h ε hε
    obtain ⟨δ, hδ, hδε⟩ := exists_half hpos hε
    obtain ⟨s, hs, h1⟩ := exists_near hpos hL i.castSucc hδ
    obtain ⟨L', hL', h2⟩ := planarResponse_vOp hpos hL i.castSucc hs.le
    obtain ⟨M, hM, h3⟩ := ih L' hL' (fun q hq hq0 => by
      obtain ⟨M, hM, h3⟩ := h (q ++ [(i, s)]) (by rw [List.map_append, hq]; rfl) fun p hp => by
        rcases List.mem_append.mp hp with hp | hp
        · exact hq0 p hp
        · rw [List.mem_singleton.mp hp]; exact hs
      refine ⟨M, hM, ?_⟩
      rw [← h3, evalList_append, Module.End.mul_eq_comp, Submodule.map_comp, ← h2]
      congr 2) δ hδ
    refine ⟨M, hM, fun a b => ?_⟩
    have h4 := h1 L' h2 a b
    have h5 := h3 a b
    calc |M (unitVec K b) a - L (unitVec K b) a|
        = |(M (unitVec K b) a - L' (unitVec K b) a) + (L' (unitVec K b) a - L (unitVec K b) a)| := by
          congr 1; ring
      _ ≤ _ := abs_add_le _ _
      _ < δ + δ := add_lt_add h5 h4
      _ = ε := hδε

/-- **The orbit is dense**, for networks that do not join interlaced pairs of boundary vertices. -/
theorem exists_near_orbit (hpos : ∀ a : K, 0 < a → IsUnit a) {W : Type*} [AddCommGroup W] [Module K W]
    {ω : LinearMap.BilinForm K W} {hω : ω.IsAlt} {x : Fin (2 * n) → W}
    {act : MulAction (nonnegPart (expGen hω x)) (planarResponse K n)}
    (hact : IsElectricalAction (Nat.le_succ _) hω x act) {V E : Type} [Fintype V] [Fintype E] [DecidableEq V]
    {N : Net K (Fin (n + 1)) V E} (D : Drawing N) (hN : IsNoncrossing N) (hw : ∀ e, 0 < N.wt e)
    {L : Module.End K (Fin (n + 1) → K)} (hL : N.HasResponse L) {ε : K} (hε : 0 < ε) :
    ∃ g : nonnegPart (expGen hω x), Near ε L (act.smul g (emptyResponse K n)).1 := by
  obtain ⟨I, hI⟩ := exists_list_layers (K := K) (n := n) n le_rfl
  have hP : L ∈ planarResponse K n := ⟨V, E, inferInstance, inferInstance, inferInstance, N, ⟨D⟩, hw, hL⟩
  obtain ⟨M, ⟨g, rfl⟩, hM⟩ := exists_near_of_words hpos
    (Set.range fun g => (act.smul g (emptyResponse K n)).1) I L hP (fun q hq hq0 => by
      obtain ⟨t, ht, h1⟩ := exists_word_of_mem_layers n (hI q hq hq0)
      obtain ⟨t', ht', h2⟩ := exists_word_of_network hpos hN hw hL ht
      obtain ⟨q', hq0', h3⟩ := exists_list_word ht' n le_rfl
      refine ⟨_, ⟨⟨_, evalList_mem hω x hq0'⟩, rfl⟩, ?_⟩
      rw [h1, h2, h3]; exact (graph_orbit hact hq0').symm) ε hε
  exact ⟨g, hM⟩

end MathlibExt.Electrical.Response
