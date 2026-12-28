import MathlibExt.AnnularSkein.SolidTorus
import Mathlib.RingTheory.Polynomial.Chebyshev
import Mathlib.Data.Finsupp.Order

/-!
# A model of the closure in the solid torus

`annularClosure`: over every commutative ring there is a closure that satisfies the rules of
`AnnularClosure`, with values in `K[z]`. The strands carry the labels "up" and "down", `e_i` acts on
the labels of the strands `i` and `i + 1`, and the closure is the trace in which a state on `n`
strands with `k` labels "up" has the weight `S_{n-2k}(z)`, a Chebyshev polynomial.

-- Ref: [masbaum2003] Masbaum, Algebr. Geom. Topol. 3 (2003) 537–556, §1, eqs. (2)–(4)
-/

set_option autoImplicit false

namespace MathlibExt.AnnularSkein.Model

open Finset RTL.JW Polynomial MathlibExt.AnnularSkein

variable {K : Type*} [CommRing K]

/-- States: the finite sets of strands labelled "up"; all other strands are labelled "down". -/
abbrev States (K : Type*) [CommRing K] := Finset ℕ →₀ K

/-- The basis vector of a state. -/
noncomputable def st (K : Type*) [CommRing K] (s : Finset ℕ) : States K := Finsupp.single s 1

/-- The exchange of the labels of the strands `i` and `i + 1`, if they differ. -/
def flip (i : ℕ) (s : Finset ℕ) : Finset ℕ := symmDiff s {i, i + 1}

/-- The cap–cup on the strands `i`, `i + 1`, on one state: it is `0` if the two labels agree.
Otherwise it is the exchange of the labels minus `a` or `b`. -/
noncomputable def capCup (a b : K) (i : ℕ) (s : Finset ℕ) : States K :=
  if i ∈ s then (if i + 1 ∈ s then 0 else st K (flip i s) - a • st K s)
  else (if i + 1 ∈ s then st K (flip i s) - b • st K s else 0)

/-- The cap–cup `e_i` as an operator on the states. -/
noncomputable def gen (a b : K) (i : ℕ) : Module.End K (States K) :=
  Finsupp.linearCombination K (capCup a b i)

theorem gen_st (a b : K) (i : ℕ) (s : Finset ℕ) :
    gen a b i (st K s) = capCup a b i s := by simp [gen, st]

theorem ext_st {f g : Module.End K (States K)} (h : ∀ s, f (st K s) = g (st K s)) : f = g :=
  Finsupp.lhom_ext' fun s => LinearMap.ext_ring (h s)

theorem mem_flip (s : Finset ℕ) (i j : ℕ) :
    j ∈ flip i s ↔ ¬(j ∈ s ↔ (j = i ∨ j = i + 1)) := by
  rw [flip, mem_symmDiff, mem_insert, mem_singleton]; tauto

theorem flip_flip (s : Finset ℕ) (i : ℕ) : flip i (flip i s) = s :=
  symmDiff_symmDiff_cancel_right _ _

theorem flip_comm (s : Finset ℕ) (i j : ℕ) : flip i (flip j s) = flip j (flip i s) :=
  symmDiff_right_comm _ _ _

theorem gen_sq (a b : K) (hab : a * b = 1) (i : ℕ) :
    gen a b i * gen a b i = (-(a + b)) • gen a b i := ext_st fun s => by
  have m1 : i ∈ flip i s ↔ i ∉ s := by simp [mem_flip]
  have m2 : i + 1 ∈ flip i s ↔ i + 1 ∉ s := by simp [mem_flip]
  rw [Module.End.mul_apply, LinearMap.smul_apply, gen_st]
  by_cases h1 : i ∈ s <;> by_cases h2 : i + 1 ∈ s <;>
    simp only [capCup, h1, h2, if_true, if_false, map_sub, map_smul, map_zero, gen_st, m1, m2,
      not_true, not_false_eq_true, flip_flip, smul_zero]
  · match_scalars
    · linear_combination -hab
    · ring
  · match_scalars
    · linear_combination -hab
    · ring

theorem gen_up (a b : K) (hab : a * b = 1) (i : ℕ) :
    gen a b i * gen a b (i + 1) * gen a b i = gen a b i := ext_st fun s => by
  have m1 : i ∈ flip i s ↔ i ∉ s := by simp [mem_flip]
  have m2 : i + 1 ∈ flip i s ↔ i + 1 ∉ s := by simp [mem_flip]
  have m3 : i + 1 + 1 ∈ flip i s ↔ i + 1 + 1 ∈ s := by
    simp [mem_flip, show i + 1 + 1 ≠ i by omega]
  have n1 : ∀ t, i ∈ flip (i + 1) t ↔ i ∈ t := by
    simp [mem_flip, show i ≠ i + 1 + 1 by omega]
  have n2 : ∀ t, i + 1 ∈ flip (i + 1) t ↔ i + 1 ∉ t := by simp [mem_flip]
  rw [Module.End.mul_apply, Module.End.mul_apply, gen_st]
  by_cases h1 : i ∈ s <;> by_cases h2 : i + 1 ∈ s <;> by_cases h3 : i + 1 + 1 ∈ s <;>
    simp only [capCup, h1, h2, h3, if_true, if_false, map_sub, map_smul, map_zero, gen_st, m1, m2,
      m3, n1, n2, not_true, not_false_eq_true, flip_flip, smul_zero]
  all_goals
    match_scalars <;> first | ring1 | linear_combination hab | linear_combination -a * hab |
      linear_combination -b * hab

theorem gen_down (a b : K) (hab : a * b = 1) (i : ℕ) :
    gen a b (i + 1) * gen a b i * gen a b (i + 1) = gen a b (i + 1) := ext_st fun s => by
  have m1 : i ∈ flip (i + 1) s ↔ i ∈ s := by simp [mem_flip, show i ≠ i + 1 + 1 by omega]
  have m2 : i + 1 ∈ flip (i + 1) s ↔ i + 1 ∉ s := by simp [mem_flip]
  have m3 : i + 1 + 1 ∈ flip (i + 1) s ↔ i + 1 + 1 ∉ s := by simp [mem_flip]
  have n1 : ∀ t, i + 1 + 1 ∈ flip i t ↔ i + 1 + 1 ∈ t := by
    simp [mem_flip, show i + 1 + 1 ≠ i by omega]
  have n2 : ∀ t, i + 1 ∈ flip i t ↔ i + 1 ∉ t := by simp [mem_flip]
  rw [Module.End.mul_apply, Module.End.mul_apply, gen_st]
  by_cases h1 : i ∈ s <;> by_cases h2 : i + 1 ∈ s <;> by_cases h3 : i + 1 + 1 ∈ s <;>
    simp only [capCup, h1, h2, h3, if_true, if_false, map_sub, map_smul, map_zero, gen_st, m1, m2,
      m3, n1, n2, not_true, not_false_eq_true, flip_flip, smul_zero]
  all_goals
    match_scalars <;> first | ring1 | linear_combination hab | linear_combination -a * hab |
      linear_combination -b * hab

theorem gen_far (a b : K) {i j : ℕ} (hij : i + 2 ≤ j) :
    gen a b i * gen a b j = gen a b j * gen a b i := ext_st fun s => by
  have m1 : i ∈ flip j s ↔ i ∈ s := by
    simp [mem_flip, show i ≠ j by omega, show i ≠ j + 1 by omega]
  have m2 : i + 1 ∈ flip j s ↔ i + 1 ∈ s := by
    simp [mem_flip, show i + 1 ≠ j by omega, show i ≠ j by omega]
  have m3 : j ∈ flip i s ↔ j ∈ s := by
    simp [mem_flip, show j ≠ i by omega, show j ≠ i + 1 by omega]
  have m4 : j + 1 ∈ flip i s ↔ j + 1 ∈ s := by
    simp [mem_flip, show j + 1 ≠ i by omega, show j ≠ i by omega]
  rw [Module.End.mul_apply, Module.End.mul_apply, gen_st, gen_st]
  by_cases h1 : i ∈ s <;> by_cases h2 : i + 1 ∈ s <;> by_cases h3 : j ∈ s <;>
    by_cases h4 : j + 1 ∈ s <;>
    simp only [capCup, h1, h2, h3, h4, if_true, if_false, map_sub, map_smul, map_zero, gen_st, m1,
      m2, m3, m4, smul_zero, sub_zero, flip_comm s i j]
  all_goals module

theorem tlRel (a b : K) (hab : a * b = 1) (M : ℕ) : TLRelUpTo (-(a + b)) (gen a b) M where
  sq i _ _ := gen_sq a b hab i
  up i _ _ := gen_up a b hab i
  down i _ _ := gen_down a b hab i
  far _ _ _ hij _ := gen_far a b hij

/-- Relabelling the strand `m` from "down" to "up". -/
noncomputable def raise (K : Type*) [CommRing K] (m : ℕ) : Module.End K (States K) :=
  Finsupp.linearCombination K fun s => st K (insert m s)

theorem raise_st (m : ℕ) (s : Finset ℕ) :
    raise K m (st K s) = st K (insert m s) := by simp [raise, st]

theorem raise_comm (a b : K) {m n : ℕ} (hm : n < m) {x : Module.End K (States K)}
    (hx : x ∈ strands K (gen a b) n) : Commute x (raise K m) := by
  refine commute_strands (fun i h1 h2 => ?_) hx
  refine ext_st fun s => ?_
  have n1 : i ≠ m := by omega
  have n2 : i + 1 ≠ m := by omega
  have hs : flip i (insert m s) = insert m (flip i s) := by
    ext j; simp only [mem_flip, mem_insert]
    by_cases hj : j = m
    · subst hj; simp [n1.symm, n2.symm]
    · simp [hj]
  rw [Module.End.mul_apply, Module.End.mul_apply, raise_st, gen_st, gen_st]
  by_cases h1 : i ∈ s <;> by_cases h2 : i + 1 ∈ s <;>
    simp only [capCup, mem_insert, h1, h2, n1, n2, false_or, if_true, if_false, map_sub, map_smul,
      map_zero, raise_st, hs]

/-- The states on `n` strands with `k` labels "up". -/
def level (K : Type*) [CommRing K] (n k : ℕ) : Submodule K (States K) :=
  Finsupp.supported K K {s | s ⊆ Icc 1 n ∧ s.card = k}

theorem level_stable (a b : K) {n : ℕ} {x : Module.End K (States K)}
    (hx : x ∈ strands K (gen a b) n) (k : ℕ) : ∀ v ∈ level K n k, x v ∈ level K n k := by
  refine Algebra.adjoin_induction (p := fun x _ => ∀ v ∈ level K n k, x v ∈ level K n k)
    ?_ ?_ ?_ ?_ hx
  · rintro _ ⟨i, ⟨h1, h2⟩, rfl⟩ v hv
    rw [level, Finsupp.supported_eq_span_single] at hv
    induction hv using Submodule.span_induction with
    | mem v hv =>
      obtain ⟨s, ⟨hs, hc⟩, rfl⟩ := hv
      change gen a b i (st K s) ∈ _
      rw [gen_st, capCup]
      split_ifs with h3 h4 h4
      · exact zero_mem _
      · have h5 := h4
        have h4 := h3
        refine sub_mem (Finsupp.single_mem_supported K _ ⟨?_, ?_⟩)
          (Submodule.smul_mem _ _ (Finsupp.single_mem_supported K _ ⟨hs, hc⟩))
        · intro j hj
          have := (mem_flip s i j).1 hj
          by_cases hjs : j ∈ s
          · exact hs hjs
          · rw [mem_Icc]; have : j = i ∨ j = i + 1 := by tauto
            omega
        · have : flip i s = insert (i + 1) (s.erase i) := by
            ext j; rw [mem_flip, mem_insert, mem_erase]
            by_cases e1 : j = i
            · subst e1; simp [h4]
            · by_cases e2 : j = i + 1
              · subst e2; simp [h5]
              · simp [e1, e2]
          rw [this, card_insert_of_notMem (by simp [h5]), card_erase_of_mem h4, hc]
          have := card_pos.2 ⟨i, h4⟩; omega
      · have h5 := h4
        have h4 := h3
        refine sub_mem (Finsupp.single_mem_supported K _ ⟨?_, ?_⟩)
          (Submodule.smul_mem _ _ (Finsupp.single_mem_supported K _ ⟨hs, hc⟩))
        · intro j hj
          have := (mem_flip s i j).1 hj
          by_cases hjs : j ∈ s
          · exact hs hjs
          · rw [mem_Icc]; have : j = i ∨ j = i + 1 := by tauto
            omega
        · have : flip i s = insert i (s.erase (i + 1)) := by
            ext j; rw [mem_flip, mem_insert, mem_erase]
            by_cases e1 : j = i
            · subst e1; simp [h4]
            · by_cases e2 : j = i + 1
              · subst e2; simp [h5]
              · simp [e1, e2]
          rw [this, card_insert_of_notMem (by simp [h4]), card_erase_of_mem h5, hc]
          have := card_pos.2 ⟨i + 1, h5⟩; omega
      · exact zero_mem _
    | zero => simp
    | add v w _ _ hv hw => rw [map_add]; exact add_mem hv hw
    | smul r v _ hv => rw [map_smul]; exact Submodule.smul_mem _ r hv
  · intro r v hv
    rw [Module.algebraMap_end_apply]; exact Submodule.smul_mem _ r hv
  · intro x y _ _ hx hy v hv; exact add_mem (hx v hv) (hy v hv)
  · intro x y _ _ hx hy v hv; exact hx _ (hy v hv)

/-- The diagonal entry of `x` at the state `s`. -/
noncomputable def entry (s : Finset ℕ) : Module.End K (States K) →ₗ[K] K :=
  (Finsupp.lapply s).comp (LinearMap.applyₗ (st K s))

theorem entry_apply (s : Finset ℕ) (x : Module.End K (States K)) :
    entry s x = x (st K s) s := rfl

/-- The closure in the solid torus as a weighted trace: the weight of a state on `n` strands with
`k` labels "up" is the Chebyshev polynomial `S_{n-2k}`. -/
noncomputable def closure (K : Type*) [CommRing K] (n : ℕ) :
    Module.End K (States K) →ₗ[K] K[X] :=
  ∑ s ∈ (Icc 1 n).powerset,
    (LinearMap.toSpanSingleton K K[X] (Chebyshev.S K ((n : ℤ) - 2 * s.card))).comp (entry s)

theorem closure_apply (n : ℕ) (x : Module.End K (States K)) : closure K n x =
    ∑ s ∈ (Icc 1 n).powerset, entry s x • Chebyshev.S K ((n : ℤ) - 2 * s.card) := by
  simp [closure, LinearMap.sum_apply]

theorem sum_level (n : ℕ) {k : ℕ} {v : States K} (hv : v ∈ level K n k) :
    v = ∑ t ∈ (Icc 1 n).powerset, v t • st K t := by
  have h1 : v.support ⊆ (Icc 1 n).powerset := fun t ht =>
    mem_powerset.2 ((Finsupp.mem_supported K v).1 hv ht).1
  conv_lhs => rw [← Finsupp.sum_single v, Finsupp.sum_of_support_subset v h1 _ (by simp)]
  exact sum_congr rfl fun t _ => by simp [st]

theorem closure_comm (a b : K) (n : ℕ) {x y : Module.End K (States K)}
    (hx : x ∈ strands K (gen a b) n) (hy : y ∈ strands K (gen a b) n) :
    closure K n (x * y) = closure K n (y * x) := by
  have key : ∀ x ∈ strands K (gen a b) n, ∀ y ∈ strands K (gen a b) n, closure K n (x * y) =
      ∑ s ∈ (Icc 1 n).powerset, ∑ t ∈ (Icc 1 n).powerset, (y (st K s) t *
        x (st K t) s) • Chebyshev.S K ((n : ℤ) - 2 * s.card) := by
    intro x _ y hy
    rw [closure_apply]
    refine sum_congr rfl fun s hs => ?_
    have h1 := sum_level n (level_stable a b hy s.card (st K s)
      (Finsupp.single_mem_supported K _ ⟨mem_powerset.1 hs, rfl⟩))
    rw [entry_apply, Module.End.mul_apply]
    conv_lhs => rw [h1]
    rw [map_sum, Finsupp.finset_sum_apply, sum_smul]
    exact sum_congr rfl fun t _ => by rw [map_smul, Finsupp.smul_apply, smul_eq_mul]
  rw [key x hx y hy, key y hy x hx, sum_comm]
  refine sum_congr rfl fun t ht => sum_congr rfl fun s hs => ?_
  by_cases hc : t.card = s.card
  · rw [hc, mul_comm]
  · have h1 := level_stable a b hy s.card (st K s)
      (Finsupp.single_mem_supported K _ ⟨mem_powerset.1 hs, rfl⟩)
    have h2 : y (st K s) t = 0 := by
      by_contra h0
      exact hc ((Finsupp.mem_supported K _).1 h1 (Finsupp.mem_support_iff.2 h0)).2
    rw [h2, zero_mul, mul_zero, zero_smul, zero_smul]

theorem raise_apply_insert {m n : ℕ} (hm : n < m) {k : ℕ} {v : States K} (hv : v ∈ level K n k)
    (t : Finset ℕ) (ht : t ⊆ Icc 1 n) :
    raise K m v (insert m t) = v t ∧ ∀ t', m ∉ t' → raise K m v t' = 0 := by
  have hmt : ∀ u : Finset ℕ, u ⊆ Icc 1 n → m ∉ u := fun u hu h => by
    have := mem_Icc.1 (hu h); omega
  rw [level, Finsupp.supported_eq_span_single] at hv
  induction hv using Submodule.span_induction with
  | mem v hv =>
    obtain ⟨s, ⟨hs, _⟩, rfl⟩ := hv
    change raise K m (st K s) _ = st K s t ∧
      ∀ t', m ∉ t' → raise K m (st K s) t' = 0
    rw [raise_st, st, st]
    constructor
    · by_cases hst : s = t
      · rw [hst, Finsupp.single_eq_same, Finsupp.single_eq_same]
      · rw [Finsupp.single_apply, Finsupp.single_apply, if_neg hst, if_neg]
        intro h; apply hst
        rw [← erase_insert (hmt s hs), h, erase_insert (hmt t ht)]
    · intro t' ht'
      rw [Finsupp.single_apply, if_neg]
      intro h; exact ht' (h ▸ mem_insert_self m s)
  | zero => simp
  | add v w _ _ hv hw =>
    exact ⟨by rw [map_add, Finsupp.add_apply, hv.1, hw.1]; rfl, fun t' ht' => by
      rw [map_add, Finsupp.add_apply, hv.2 t' ht', hw.2 t' ht', add_zero]⟩
  | smul r v _ hv =>
    exact ⟨by rw [map_smul, Finsupp.smul_apply, hv.1]; rfl, fun t' ht' => by
      rw [map_smul, Finsupp.smul_apply, hv.2 t' ht', smul_zero]⟩

theorem entry_insert (a b : K) {m n : ℕ} (hm : n < m) {x : Module.End K (States K)}
    (hx : x ∈ strands K (gen a b) n) {s : Finset ℕ} (hs : s ⊆ Icc 1 n) :
    entry (insert m s) x = entry s x := by
  have h1 := level_stable a b hx s.card (st K s)
    (Finsupp.single_mem_supported K _ ⟨hs, rfl⟩)
  rw [entry_apply, entry_apply, ← raise_st, ← Module.End.mul_apply, (raise_comm a b hm hx).eq,
    Module.End.mul_apply, (raise_apply_insert hm h1 s hs).1]

theorem sum_powerset_succ {M : Type*} [AddCommMonoid M] (n : ℕ) (f : Finset ℕ → M) :
    ∑ s ∈ (Icc 1 (n + 1)).powerset, f s =
      ∑ s ∈ (Icc 1 n).powerset, (f s + f (insert (n + 1) s)) := by
  rw [← insert_Icc_right_eq_Icc_add_one (by omega : 1 ≤ n + 1),
    sum_powerset_insert (by simp), sum_add_distrib]

theorem card_insert_succ {n : ℕ} {s : Finset ℕ} (hs : s ∈ (Icc 1 n).powerset) :
    (insert (n + 1) s).card = s.card + 1 :=
  card_insert_of_notMem fun h => by
    have := mem_Icc.1 (mem_powerset.1 hs h); omega

/-- **The closure exists**: over every commutative ring, the weighted trace satisfies the rules of
`AnnularClosure`. -/
theorem annularClosure (A B : K) : AnnularClosure (loopVal A B) (gen (A ^ 2) (B ^ 2)) X
    (closure K) where
  empty := by
    rw [closure_apply]
    simp [entry_apply, st]
  strand n x hx := by
    rw [closure_apply, closure_apply, sum_powerset_succ, mul_sum]
    refine sum_congr rfl fun s hs => ?_
    rw [entry_insert _ _ (Nat.lt_succ_self n) hx (mem_powerset.1 hs), card_insert_succ hs,
      ← smul_add, mul_smul_comm]
    congr 1
    have := Chebyshev.S_add_two K ((n : ℤ) - 2 * s.card - 1)
    rw [show (n : ℤ) - 2 * s.card - 1 + 2 = ((n + 1 : ℕ) : ℤ) - 2 * s.card by push_cast; ring,
      show (n : ℤ) - 2 * s.card - 1 + 1 = (n : ℤ) - 2 * s.card by ring] at this
    rw [this, show ((n + 1 : ℕ) : ℤ) - 2 * ((s.card + 1 : ℕ) : ℤ) = (n : ℤ) - 2 * s.card - 1 by
      push_cast; ring]
    ring
  comm n x hx y hy := closure_comm _ _ n hx hy
  circle n x hx := by
    rw [closure_apply, closure_apply, sum_powerset_succ, sum_powerset_succ, smul_sum]
    refine sum_congr rfl fun s hs => ?_
    have hs' := mem_powerset.1 hs
    have m1 : n + 1 ∉ s := fun h => by have := mem_Icc.1 (hs' h); omega
    have m2 : n + 2 ∉ s := fun h => by have := mem_Icc.1 (hs' h); omega
    have hl := level_stable _ _ hx s.card (st K s)
      (Finsupp.single_mem_supported K _ ⟨hs', rfl⟩)
    have c1 := raise_comm (A ^ 2) (B ^ 2) (Nat.lt_succ_self n) hx
    have c2 := raise_comm (A ^ 2) (B ^ 2) (show n < n + 2 by omega) hx
    have f1 : flip (n + 1) (insert (n + 1) s) = insert (n + 2) s := by
      ext j; simp only [mem_flip, mem_insert]
      by_cases e1 : j = n + 1
      · subst e1; simp [m1]
      · by_cases e2 : j = n + 2
        · subst e2; simp [m2]
        · simp [e1, e2]
    have f2 : flip (n + 1) (insert (n + 2) s) = insert (n + 1) s := by
      rw [← f1, flip_flip]
    have off : ∀ m m', n < m → m ≠ m' → x (st K (insert m s)) (insert m' s) = 0 := by
      intro m m' h1 h2
      rw [← raise_st, ← Module.End.mul_apply, (raise_comm _ _ h1 hx).eq, Module.End.mul_apply]
      refine (raise_apply_insert h1 hl s hs').2 _ ?_
      rw [mem_insert, not_or]
      exact ⟨h2, fun h => by have := mem_Icc.1 (hs' h); omega⟩
    have e0 : entry s (x * gen (A ^ 2) (B ^ 2) (n + 1)) = 0 := by
      rw [entry_apply, Module.End.mul_apply, gen_st, capCup, if_neg m1, if_neg m2, map_zero]; rfl
    have e1 : entry (insert (n + 1) s) (x * gen (A ^ 2) (B ^ 2) (n + 1)) =
        -(A ^ 2) * entry s x := by
      rw [entry_apply, Module.End.mul_apply, gen_st, capCup, if_pos (mem_insert_self _ _),
        if_neg (by simp [m2]), f1, map_sub, map_smul, Finsupp.sub_apply, Finsupp.smul_apply,
        off _ _ (by omega) (by omega), ← entry_apply, entry_insert _ _ (by omega) hx hs',
        smul_eq_mul]
      ring
    have e2 : entry (insert (n + 1 + 1) s) (x * gen (A ^ 2) (B ^ 2) (n + 1)) =
        -(B ^ 2) * entry s x := by
      rw [entry_apply, Module.End.mul_apply, gen_st, capCup, if_neg (by simp [m1]),
        if_pos (mem_insert_self _ _), f2, map_sub, map_smul, Finsupp.sub_apply, Finsupp.smul_apply,
        off _ _ (by omega) (by omega), ← entry_apply, entry_insert _ _ (by omega) hx hs',
        smul_eq_mul]
      ring
    have e3 : entry (insert (n + 1 + 1) (insert (n + 1) s))
        (x * gen (A ^ 2) (B ^ 2) (n + 1)) = 0 := by
      rw [entry_apply, Module.End.mul_apply, gen_st, capCup, if_pos (by simp), if_pos (by simp),
        map_zero]; rfl
    have k1 : (insert (n + 1) s).card = s.card + 1 := card_insert_of_notMem m1
    have k2 : (insert (n + 1 + 1) s).card = s.card + 1 := card_insert_of_notMem m2
    rw [e0, e1, e2, e3, k1, k2, zero_smul, zero_smul, zero_add, add_zero,
      show ((n + 2 : ℕ) : ℤ) - 2 * ((s.card + 1 : ℕ) : ℤ) = (n : ℤ) - 2 * s.card by push_cast; ring,
      ← add_smul, smul_smul]
    congr 1
    unfold loopVal; ring

end MathlibExt.AnnularSkein.Model
