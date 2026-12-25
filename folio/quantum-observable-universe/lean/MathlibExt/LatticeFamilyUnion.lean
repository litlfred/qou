import MathlibExt.LatticeFamilyInduction
import MathlibExt.PrimitiveHomologyUnion
import Mathlib.RingTheory.DedekindDomain.Factorization

/-!
# The union over all finite sets of primes

* `KTheory.bijective_of_directed`: if `G` is the directed union of subgroups `H i`, all containing
  `A`, and every `H_t(A) → H_t(H i)` is bijective, so is `H_t(A) → H_t(G)`.
-/

open IsDedekindDomain LatticeFlags LocalLattice

namespace KTheory

variable (k : Type) [CommRing k] {X : Type} [Group X]

/-- `A ≤ H` into `H` as a subgroup of `G`. -/
def toSubgroupOf {A H G : Subgroup X} (hA : A ≤ H) (h : H ≤ G) : A →* H.subgroupOf G where
  toFun x := ⟨⟨x.1, h (hA x.2)⟩, Subgroup.mem_subgroupOf.2 (hA x.2)⟩
  map_one' := rfl
  map_mul' _ _ := rfl

/-- **Homology of a directed union.**  Let `G` be the directed union of subgroups `H i`, all
containing `A`.  If every `H_t(A; k) → H_t(H i; k)` is bijective, so is `H_t(A; k) → H_t(G; k)`. -/
theorem bijective_of_directed {ι : Type*} [Nonempty ι] (A G : Subgroup X) (H : ι → Subgroup X)
    (hH : Directed (· ≤ ·) H) (hle : ∀ i, H i ≤ G) (hA : ∀ i, A ≤ H i)
    (hU : ∀ g ∈ G, ∃ i, g ∈ H i) (t : ℕ)
    (hb : ∀ i, Function.Bijective (homologyMap k (Subgroup.inclusion (hA i)) t))
    (hAG : A ≤ G) : Function.Bijective (homologyMap k (Subgroup.inclusion hAG) t) := by
  let S : ι → Subgroup G := fun i => (H i).subgroupOf G
  have hS : Directed (· ≤ ·) S := fun i j => by
    obtain ⟨l, hil, hjl⟩ := hH i j
    exact ⟨l, fun g hg => hil hg, fun g hg => hjl hg⟩
  have hG : ⨆ i, S i = ⊤ := eq_top_iff.2 fun g _ => by
    obtain ⟨i, hi⟩ := hU g g.2
    exact Subgroup.mem_iSup_of_mem i hi
  let e := fun i => Subgroup.subgroupOfEquivOfLe (hle i)
  have he : ∀ i, (e i).toMonoidHom.comp (toSubgroupOf (hA i) (hle i)) =
      Subgroup.inclusion (hA i) := fun i => rfl
  have hinc : ∀ i, (S i).subtype.comp (toSubgroupOf (hA i) (hle i)) =
      Subgroup.inclusion hAG := fun i => rfl
  constructor
  · intro x x' hxx'
    rw [← sub_eq_zero] at hxx' ⊢
    rw [← map_sub] at hxx'
    obtain ⟨i₀⟩ := ‹Nonempty ι›
    have hz : homologyMap k (S i₀).subtype t
        (homologyMap k (toSubgroupOf (hA i₀) (hle i₀)) t (x - x')) = 0 := by
      rw [← homologyMap_comp, hinc]; exact hxx'
    obtain ⟨j, hij, hzj⟩ := exists_homologyMap_inclusion_eq_zero k hS hG t _ hz
    refine (map_eq_zero_iff _ (hb j).1).1 ?_
    have hc : ((e j).toMonoidHom.comp (Subgroup.inclusion hij)).comp
        (toSubgroupOf (hA i₀) (hle i₀)) = Subgroup.inclusion (hA j) := rfl
    rw [← hc, homologyMap_comp, homologyMap_comp, hzj, map_zero]
  · intro y
    obtain ⟨i, z, hz⟩ := exists_homologyMap_subtype_eq k hS hG t y
    obtain ⟨x, hx⟩ := (hb i).2 (homologyMap k (e i).toMonoidHom t z)
    refine ⟨x, ?_⟩
    have hxz : homologyMap k (toSubgroupOf (hA i) (hle i)) t x = z := by
      refine (homologyMap_equiv_bijective k (e i) t).1 ?_
      rw [← homologyMap_comp, he, hx]
    rw [← hinc i, homologyMap_comp, hxz, hz]

end KTheory

namespace LatticeFamily

variable {R : Type} [CommRing R] [IsDomain R] [IsDedekindDomain R] {N : ℕ}

local notation "K" => FractionRing R
local notation "V" => Fin N → FractionRing R

/-- **An element of `K` is integral at almost every prime.** -/
theorem finite_not_integral (x : K) :
    {v : HeightOneSpectrum R | ¬∃ o : DedekindLocal.O v, x = algebraMap _ K o}.Finite := by
  obtain ⟨⟨a, s⟩, hx⟩ := IsLocalization.surj (nonZeroDivisors R) x
  change x * algebraMap R K s = algebraMap R K a at hx
  have hs : (s : R) ≠ 0 := nonZeroDivisors.ne_zero s.2
  refine (Ideal.finite_factors (I := Ideal.span {(s : R)}) (by
    rw [Ne, Ideal.zero_eq_bot, Ideal.span_singleton_eq_bot]; exact hs)).subset fun v hv => ?_
  change v.asIdeal ∣ Ideal.span {(s : R)}
  rw [Ideal.dvd_iff_le, Ideal.span_singleton_le_iff_mem]
  by_contra hsv
  obtain ⟨u, hu⟩ := DedekindLocal.isUnit_of_not_mem hsv
  refine hv ⟨algebraMap R (DedekindLocal.O v) a * ((u⁻¹ : (DedekindLocal.O v)ˣ) : _), ?_⟩
  have hsK : algebraMap R K s ≠ 0 := IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors s.2
  apply mul_right_cancel₀ hsK
  rw [hx, DedekindLocal.algebraMap_apply v s, DedekindLocal.algebraMap_apply v a, ← map_mul, ← hu,
    mul_assoc, Units.inv_mul, mul_one]

theorem mem_std_zero {v : HeightOneSpectrum R} {x : V} :
    x ∈ std K N (DedekindLocal.ϖ v) 0 ↔ ∀ i, x i ∈ integral (DedekindLocal.O v) K := by
  rw [mem_std]
  simp only [ex_zero, zpow_zero, Units.val_one, one_mul]

theorem act_std_zero_le {v : HeightOneSpectrum R} (g : V ≃ₗ[K] V)
    (hg : ∀ i j, ∃ o : DedekindLocal.O v, g (Pi.single j 1) i = algebraMap _ K o) :
    act (DedekindLocal.O v) g (std K N (DedekindLocal.ϖ v) 0) ≤
      std K N (DedekindLocal.ϖ v) 0 := by
  rintro _ ⟨x, hx, rfl⟩
  have hx' := mem_std_zero.1 (SetLike.mem_coe.1 hx)
  refine mem_std_zero.2 fun i => ?_
  change g x i ∈ _
  have hxs : x = ∑ j, x j • Pi.single j (1 : K) := by
    funext i'; simp [Finset.sum_apply, Pi.single_apply]
  rw [hxs, map_sum, Finset.sum_apply]
  refine Submodule.sum_mem _ fun j _ => ?_
  rw [map_smul, Pi.smul_apply, smul_eq_mul]
  obtain ⟨o, ho⟩ := hg i j
  exact mul_mem_integral (hx' j) ⟨o, ho.symm⟩

theorem act_std_zero_eq {v : HeightOneSpectrum R} (g : V ≃ₗ[K] V)
    (hg : ∀ i j, ∃ o : DedekindLocal.O v, g (Pi.single j 1) i = algebraMap _ K o)
    (hg' : ∀ i j, ∃ o : DedekindLocal.O v, g⁻¹ (Pi.single j 1) i = algebraMap _ K o) :
    act (DedekindLocal.O v) g (std K N (DedekindLocal.ϖ v) 0) = std K N (DedekindLocal.ϖ v) 0 := by
  refine le_antisymm (act_std_zero_le g hg) ?_
  have h : act (DedekindLocal.O v) g (act (DedekindLocal.O v) g⁻¹
      (std K N (DedekindLocal.ϖ v) 0)) ≤
        act (DedekindLocal.O v) g (std K N (DedekindLocal.ϖ v) 0) :=
    Submodule.map_mono (act_std_zero_le g⁻¹ hg')
  rwa [← act_mul, mul_inv_cancel, act_one] at h

/-- **Every element with unit determinant lies in `Γ₀ S def0` for a finite set `S`.** -/
theorem exists_finite_mem {g : V ≃ₗ[K] V} (hg : g ∈ Γ₀ R Set.univ (def0 N)) :
    ∃ S : Set (HeightOneSpectrum R), S.Finite ∧ g ∈ Γ₀ R S (def0 N) := by
  let B : Set (HeightOneSpectrum R) := ⋃ i : Fin N, ⋃ j : Fin N,
    ({v | ¬∃ o : DedekindLocal.O v, g (Pi.single j 1) i = algebraMap _ K o} ∪
      {v | ¬∃ o : DedekindLocal.O v, g⁻¹ (Pi.single j 1) i = algebraMap _ K o})
  refine ⟨B, Set.finite_iUnion fun i => Set.finite_iUnion fun j =>
    (finite_not_integral _).union (finite_not_integral _), hg.1, fun v hv L hL => ?_⟩
  rw [hL]
  have hv' : ∀ i j, v ∉ ({v | ¬∃ o : DedekindLocal.O v, g (Pi.single j 1) i = algebraMap _ K o} ∪
      {v | ¬∃ o : DedekindLocal.O v, g⁻¹ (Pi.single j 1) i = algebraMap _ K o}) :=
    fun i j h => hv (Set.mem_iUnion.2 ⟨i, Set.mem_iUnion.2 ⟨j, h⟩⟩)
  refine act_std_zero_eq g (fun i j => ?_) (fun i j => ?_)
  · by_contra h; exact hv' i j (Or.inl h)
  · by_contra h; exact hv' i j (Or.inr h)

variable {k : Type} [CommRing k] [DecidableEq (FractionRing R)]
  (hflat : ∀ (M : Type) [AddCommGroup M] [Module k M], Module.Flat k M) {n : ℕ}

include hflat in
/-- **The homology of `GL_N(R)`-type groups and of all unit-determinant automorphisms agree**:
from the comparison statement at `S = ∅`, `H_t(Γ₀ ∅ def0; k) → H_t(Γ₀ univ def0; k)` is bijective
for `t ≤ n`.  Here `Γ₀ univ def0` is the group of automorphisms of `K^N` with determinant in
`Rˣ`. -/
theorem bijective_univ (hN : 0 < N) (h0 : Claim (R := R) N k n ∅) {t : ℕ} (ht : t ≤ n) :
    Function.Bijective (KTheory.homologyMap k
      (Subgroup.inclusion (Γ₀_mono (Set.empty_subset (Set.univ : Set (HeightOneSpectrum R)))
        (def0 N))) t) :=
  KTheory.bijective_of_directed k _ _ (fun S : {S : Set (HeightOneSpectrum R) // S.Finite} =>
      Γ₀ R S.1 (def0 N))
    (fun S S' => ⟨⟨S.1 ∪ S'.1, S.2.union S'.2⟩, Γ₀_mono Set.subset_union_left _,
      Γ₀_mono Set.subset_union_right _⟩)
    (fun S => Γ₀_mono (Set.subset_univ _) _) (fun S => Γ₀_mono (Set.empty_subset _) _)
    (fun g hg => by
      obtain ⟨S, hS, hgS⟩ := exists_finite_mem hg
      exact ⟨⟨S, hS⟩, hgS⟩) t
    (fun S => bijective_finite hflat hN h0 S.2 ht) _

end LatticeFamily
