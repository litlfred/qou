import MathlibExt.NerveCover
import MathlibExt.RelativeChains

/-!
# Chains of a disjoint union of copies

`SSet.copies.quasiIso_map`: if `f : K ⟶ L` is an isomorphism on homology, so is the map of the disjoint
unions of copies of `K` and of `L`, for any index set.
-/

open CategoryTheory Opposite Simplicial ChainComplex

universe u

namespace SSet.copies

variable {k : Type u} [Ring k] {Q : Type u} {K L : SSet.{u}} {n : ℕ}

/-- The part of a chain in one copy. -/
noncomputable def part (q : Q) (n : ℕ) :
    ((chains k).obj (copies Q K)).X n →ₗ[k] ((chains k).obj K).X n :=
  Finsupp.lcomapDomain (fun x : K _⦋n⦌ => ((q, x) : Q × K _⦋n⦌)) (Prod.mk_right_injective q)

theorem part_single_self (q : Q) (x : K _⦋n⦌) :
    part q n (single (k := k) (K := copies Q K) (q, x)) = single x :=
  Finsupp.comapDomain_single _ _ _ _

theorem part_single_ne {q q' : Q} (h : q' ≠ q) (x : K _⦋n⦌) :
    part q n (single (k := k) (K := copies Q K) (q', x)) = 0 := by
  refine Finsupp.ext fun y => ?_
  exact Finsupp.single_eq_of_ne fun e => h (congrArg Prod.fst e).symm

theorem part_d (q : Q) (z : ((chains k).obj (copies Q K)).X (n + 1)) :
    part q n (((chains k).obj (copies Q K)).d (n + 1) n z) =
      ((chains k).obj K).d (n + 1) n (part q (n + 1) z) := by
  refine LinearMap.congr_fun (f := (part q n).comp (((chains k).obj (copies Q K)).d (n + 1) n).hom)
    (g := (((chains k).obj K).d (n + 1) n).hom.comp (part q (n + 1)))
    ((chainsBasis _ (n + 1)).ext ?_) z
  rintro ⟨q', x⟩
  change part q n (((chains k).obj (copies Q K)).d (n + 1) n (single _)) =
    ((chains k).obj K).d (n + 1) n (part q (n + 1) (single _))
  rw [chains_d_single (K := copies Q K) (q', x), map_sum]
  simp only [map_zsmul]
  by_cases h : q' = q
  · subst h
    rw [part_single_self, chains_d_single]
    exact Finset.sum_congr rfl fun i _ => congrArg _ (part_single_self q' (K.δ i x))
  · rw [part_single_ne h, map_zero]
    exact Finset.sum_eq_zero fun i _ => by
      rw [show (copies Q K).δ i (q', x) = (q', K.δ i x) from rfl, part_single_ne h, smul_zero]

theorem part_map (f : K ⟶ L) (q : Q) (z : ((chains k).obj (copies Q K)).X n) :
    part q n (((chains k).map (copies.map Q f)).f n z) = ((chains k).map f).f n (part q n z) := by
  refine LinearMap.congr_fun (f := (part q n).comp (((chains k).map (copies.map Q f)).f n).hom)
    (g := (((chains k).map f).f n).hom.comp (part q n)) ((chainsBasis _ n).ext ?_) z
  rintro ⟨q', x⟩
  change part q n (((chains k).map (copies.map Q f)).f n (single _)) =
    ((chains k).map f).f n (part q n (single _))
  rw [chains_map_single (copies.map Q f) (q', x)]
  by_cases h : q' = q
  · subst h
    rw [part_single_self, chains_map_single]
    exact part_single_self q' _
  · rw [part_single_ne h, map_zero]
    exact part_single_ne h _

theorem finite_part (z : ((chains k).obj (copies Q K)).X n) : {q | part q n z ≠ 0}.Finite := by
  refine (((Finsupp.fun_support_eq (show (Q × K _⦋n⦌) →₀ k from z)) ▸ (Finsupp.support (show (Q × K _⦋n⦌) →₀ k from z)).finite_toSet).image Prod.fst).subset
    fun q hq => ?_
  obtain ⟨x, hx⟩ := Finsupp.ne_iff.mp hq
  exact ⟨(q, x), hx, rfl⟩

/-- A chain is the sum of its parts. -/
theorem sum_part (z : ((chains k).obj (copies Q K)).X n) (S : Finset Q)
    (hS : ∀ q, part q n z ≠ 0 → q ∈ S) :
    ∑ q ∈ S, ((chains k).map (incl q K)).f n (part q n z) = z := by
  have val (q : Q) (w : ((chains k).obj K).X n) (q' : Q) (x : K _⦋n⦌) (h : q ≠ q') :
      (show (Q × K _⦋n⦌) →₀ k from ((chains k).map (incl q K)).f n w) (q', x) = 0 :=
    Finsupp.mapDomain_notin_range _ _ fun ⟨_, e⟩ => h (congrArg Prod.fst e)
  refine Finsupp.ext fun ⟨q, x⟩ => ?_
  refine (Finsupp.finset_sum_apply S
    (fun q => (show (Q × K _⦋n⦌) →₀ k from ((chains k).map (incl q K)).f n (part q n z))) (q, x)).trans ?_
  refine (Finset.sum_eq_single q (fun q' _ h => val q' _ q x h) fun h => ?_).trans ?_
  · have : part q n z = 0 := by
      by_contra h'; exact h (hS q h')
    rw [this, map_zero]; rfl
  · exact Finsupp.mapDomain_apply_of_injective (f := fun x : K _⦋n⦌ => ((q, x) : Q × K _⦋n⦌))
      (Prod.mk_right_injective q) (part q n z) x

theorem quasiIso_map (Q : Type u) (f : K ⟶ L) (hf : QuasiIso ((chains k).map f)) :
    QuasiIso ((chains k).map (copies.map Q f)) := by
  rw [quasiIso_iff_coneAcyclic] at hf ⊢
  have sq (q : Q) (n : ℕ) (z : ((chains k).obj K).X n) :
      ((chains k).map (copies.map Q f)).f n (((chains k).map (incl q K)).f n z) =
        ((chains k).map (incl q L)).f n (((chains k).map f).f n z) := by
    have := ConcreteCategory.congr_hom (HomologicalComplex.congr_hom
      (((chains k).map_comp (incl q K) (copies.map Q f)).symm.trans
        ((chains k).map_comp f (incl q L))) n) z
    exact this
  refine ⟨fun d => ?_, fun n c d hc e => ?_⟩
  · choose c w h using fun q => hf.zero (part q 0 d)
    let S := (finite_part d).toFinset
    refine ⟨∑ q ∈ S, ((chains k).map (incl q K)).f 0 (c q),
      ∑ q ∈ S, ((chains k).map (incl q L)).f 1 (w q), ?_⟩
    rw [map_sum, map_sum, ← Finset.sum_add_distrib]
    refine (sum_part d S fun q hq => (finite_part d).mem_toFinset.mpr hq).symm.trans
      (Finset.sum_congr rfl fun q _ => ?_)
    rw [h q, map_add, sq, comm_apply]
  · have hc' (q : Q) (m : ℕ) : ((chains k).obj K).d n m (part q n c) = 0 := by
      by_cases hm : m + 1 = n
      · subst hm
        rw [← part_d, hc, map_zero]
      · rw [((chains k).obj K).shape n m hm]; rfl
    choose c' w h h' using fun q => hf.succ n (part q n c) (part q (n + 1) d) (hc' q)
      (by rw [← part_map, e, part_d])
    have fin := (finite_part c).union (finite_part d)
    let S := fin.toFinset
    refine ⟨∑ q ∈ S, ((chains k).map (incl q K)).f (n + 1) (c' q),
      ∑ q ∈ S, ((chains k).map (incl q L)).f (n + 2) (w q), ?_, ?_⟩
    · rw [map_sum]
      refine (Finset.sum_congr rfl fun q _ => ?_).trans
        (sum_part c S fun q hq => fin.mem_toFinset.mpr (Or.inl hq))
      rw [comm_apply, h]
    · rw [map_sum, map_sum, ← Finset.sum_add_distrib]
      refine (sum_part d S fun q hq => fin.mem_toFinset.mpr (Or.inr hq)).symm.trans
        (Finset.sum_congr rfl fun q _ => ?_)
      rw [sq, comm_apply, ← map_add, ← h' q]

end SSet.copies
