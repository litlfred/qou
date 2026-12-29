import BraidKnotOctonion.ArikiKoike.Seminormal
import Mathlib.Order.Fin.Basic
import Mathlib.Order.WellFounded
import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.Algebra.Pi

/-!
# The matrix units lie in the image of the Ariki–Koike algebra

`Shp ι n` is the finite type of `r`-partitions with `n + 1` boxes, and `rep S` the product of the
seminormal representations over all of them. If the parameters satisfy `Sep q u (n + 1)`, then the
map onto the product of the full matrix algebras is surjective (`rep_surjective`):

* two different standard tableaux have, at the first place where they differ, contents that differ
  by a unit, so the diagonal matrix units are polynomials in the `x k` (`exists_diag`);
* two standard tableaux of one shape are joined by exchanges of neighbouring entries through
  standard tableaux, and each exchange has a unit as coefficient (`exists_unit`).
-/

namespace ArikiKoike

open Polynomial

variable {ι : Type*} [DecidableEq ι]

omit [DecidableEq ι] in
theorem isLowerSet_iff_local {s : Finset (Box ι)} : IsLowerSet (s : Set (Box ι)) ↔
    ∀ b ∈ s, (0 < b.row → ⟨b.comp, b.row - 1, b.col⟩ ∈ s) ∧
      (0 < b.col → ⟨b.comp, b.row, b.col - 1⟩ ∈ s) := by
  constructor
  · intro h b hb
    exact ⟨fun _ => h (Box.mk_le rfl (Nat.sub_le _ _) le_rfl) hb,
      fun _ => h (Box.mk_le rfl le_rfl (Nat.sub_le _ _)) hb⟩
  · intro h a b hab ha
    suffices H : ∀ N : ℕ, ∀ a b : Box ι, b ≤ a → a ∈ s → a.row - b.row + (a.col - b.col) = N →
        b ∈ s from H _ a b hab ha rfl
    intro N
    induction N with
    | zero =>
      rintro a b ⟨hc, hr, hl⟩ ha hN
      rwa [show b = a from Box.ext hc (by omega) (by omega)]
    | succ N ih =>
      rintro a b ⟨hc, hr, hl⟩ ha hN
      by_cases h1 : b.row < a.row
      · exact ih ⟨a.comp, a.row - 1, a.col⟩ b ⟨hc, by dsimp; omega, hl⟩ ((h a ha).1 (by omega))
          (by dsimp; omega)
      · exact ih ⟨a.comp, a.row, a.col - 1⟩ b ⟨hc, hr, by dsimp; omega⟩ ((h a ha).2 (by omega))
          (by dsimp; omega)

/-- `r`-partitions with `n + 1` boxes, as sets of boxes. -/
def Shp (ι : Type*) (n : ℕ) : Type _ :=
  {s : Finset (Box ι) // IsLowerSet (s : Set (Box ι)) ∧ s.card = n + 1}

namespace Shp

variable {n : ℕ}

instance : DecidableEq (Shp ι n) := inferInstanceAs (DecidableEq {_s : Finset (Box ι) // _})

/-- All boxes with row and column at most `n`. -/
def big (ι : Type*) [DecidableEq ι] [Fintype ι] (n : ℕ) : Finset (Box ι) :=
  (Finset.univ : Finset (ι × Fin (n + 1) × Fin (n + 1))).image fun p => ⟨p.1, p.2.1, p.2.2⟩

theorem le_big [Fintype ι] (s : Shp ι n) : s.1 ⊆ big ι n := fun b hb => by
  have := card_hook s.2.1 hb hb
  rw [s.2.2] at this
  exact Finset.mem_image.2 ⟨(b.comp, ⟨b.row, by omega⟩, ⟨b.col, by omega⟩), Finset.mem_univ _, rfl⟩

instance [Fintype ι] : Fintype (Shp ι n) :=
  Fintype.subtype (((big ι n).powersetCard (n + 1)).filter fun s =>
      ∀ b ∈ s, (0 < b.row → ⟨b.comp, b.row - 1, b.col⟩ ∈ s) ∧
        (0 < b.col → ⟨b.comp, b.row, b.col - 1⟩ ∈ s)) fun s => by
    rw [Finset.mem_filter, Finset.mem_powersetCard, isLowerSet_iff_local]
    exact ⟨fun h => ⟨h.2, h.1.2⟩, fun h =>
      ⟨⟨le_big ⟨s, isLowerSet_iff_local.2 h.1, h.2⟩, h.2⟩, h.1⟩⟩

end Shp

/-- The first place where two standard tableaux differ. -/
theorem exists_first {n : ℕ} {L M : Fin (n + 1) → Box ι} (h : L ≠ M) :
    ∃ k, L k ≠ M k ∧ ∀ j < k, L j = M j := by
  have hex : ∃ k : ℕ, ∃ hk : k < n + 1, L ⟨k, hk⟩ ≠ M ⟨k, hk⟩ := by
    by_contra hh
    push_neg at hh
    exact h (funext fun k => hh k k.2)
  obtain ⟨hk, h1⟩ := Nat.find_spec hex
  refine ⟨⟨Nat.find hex, hk⟩, h1, fun j hj => ?_⟩
  by_contra h2
  exact Nat.find_min hex hj ⟨j.2, h2⟩

variable {R : Type*} [CommRing R] {q : Rˣ} {u : ι → Rˣ} {n : ℕ}

omit [DecidableEq ι] in
theorem Sep.mono {m : ℕ} (S : Sep q u n) (h : m ≤ n) : Sep q u m :=
  ⟨fun d h0 hd => S.unit_q d h0 (hd.trans h), fun c c' hc d hd => S.unit_u c c' hc d (by omega)⟩

/-- At the first place where they differ, the contents of two standard tableaux differ by a unit. -/
theorem unit_first (S : Sep q u (n + 1)) {L M : Fin (n + 1) → Box ι} (hL : Std L) (hM : Std M)
    {k : Fin (n + 1)} (hk : L k ≠ M k) (hj : ∀ j < k, L j = M j) :
    IsUnit ((ct q u (L k) : R) - ct q u (M k)) := by
  let s : Finset (Box ι) := insert (M k) ((Finset.univ.filter (· ≤ k)).image L)
  have ms : ∀ {b}, b ∈ s ↔ b = M k ∨ ∃ j ≤ k, L j = b := by simp [s]
  refine S.unit_sub (s := s) ?_ ?_ (ms.2 (Or.inr ⟨k, le_rfl, rfl⟩)) (ms.2 (Or.inl rfl)) ?_
  · intro a b hab ha
    rw [Finset.mem_coe, ms] at ha ⊢
    rcases ha with rfl | ⟨j, hj', rfl⟩
    · obtain ⟨j, hj', rfl⟩ := hM.before hab
      rcases hj'.eq_or_lt with rfl | h
      · exact Or.inl rfl
      · exact Or.inr ⟨j, hj', hj j h⟩
    · obtain ⟨i, hi, rfl⟩ := hL.before hab
      exact Or.inr ⟨i, hi.trans hj', rfl⟩
  · refine (Finset.card_insert_le _ _).trans (Nat.succ_le_succ ?_)
    exact Finset.card_image_le.trans ((Finset.card_le_univ _).trans (by simp))
  · intro hc hd
    unfold Box.diag at hd
    by_cases h : (L k).row ≤ (M k).row
    · obtain ⟨j, hj', e⟩ := hM.before (b := L k) ⟨hc, h, by omega⟩
      rcases hj'.eq_or_lt with rfl | h
      · exact hk e.symm
      · exact h.ne (hL.inj ((hj j h).trans e))
    · obtain ⟨j, hj', e⟩ := hL.before (b := M k) ⟨hc.symm, by omega, by omega⟩
      rcases hj'.eq_or_lt with rfl | h
      · exact hk e
      · exact h.ne (hM.inj ((hj j h).symm.trans e))

/-- The coefficient of a permitted exchange is a unit. -/
theorem unit_exchange (S : Sep q u (n + 1)) {L : Fin (n + 1) → Box ι} (hL : Std L)
    {i j : Fin (n + 1)}
    (hij : (j : ℕ) = i + 1) (h : ¬ L i ≤ L j) :
    IsUnit (((q⁻¹ : Rˣ) : R) + aa q u (L i) (L j)) := by
  have hlt : i < j := by rw [Fin.lt_def]; omega
  have h' := hL.not_le hlt
  have hu := hL.unit_near (S.mono (Nat.le_succ n)) le_rfl hlt (by omega)
  have hi : L i ∈ shape L := mem_shape.2 ⟨i, rfl⟩
  have hj : L j ∈ shape L := mem_shape.2 ⟨j, rfl⟩
  have key := S.unit_shift (x := L j) (y := L i) 1 (fun hc => by
      have a1 := card_two_arms hL.isLowerSet_shape hi hj (Ne.symm hc)
      have a2 := card_two_arms hL.isLowerSet_shape hj hi hc
      rw [hL.card_shape] at a1 a2
      rw [abs_lt]; unfold Box.diag; push_cast; omega) (fun hc => by
      have a1 := card_hook hL.isLowerSet_shape hi hj
      have a2 := card_hook hL.isLowerSet_shape hj hi
      rw [hL.card_shape] at a1 a2
      rw [abs_le]; unfold Box.diag; push_cast
      refine ⟨fun e => ?_, by omega, by omega⟩
      rcases Nat.lt_or_ge (L i).row (L j).row with hr | hr
      · exact h ⟨hc.symm, hr.le, by omega⟩
      · exact h' ⟨hc, hr, by omega⟩)
  have e : (((q⁻¹ : Rˣ) : R) + aa q u (L i) (L j)) * ((ct q u (L j) : R) - ct q u (L i))
      = ((q⁻¹ : Rˣ) : R) *
        (((q ^ (2 * (1 : ℤ)) : Rˣ) : R) * (ct q u (L j) : R) - ct q u (L i)) := by
    have e2 : ((q ^ (2 * (1 : ℤ)) : Rˣ) : R) = (q : R) ^ 2 := by
      rw [show (q ^ (2 * (1 : ℤ)) : Rˣ) = q ^ 2 from rfl, Units.val_pow_eq_pow_val]
    have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    rw [add_mul, aa_mul hu, e2]
    linear_combination -((q : R) * ct q u (L j)) * hq
  exact isUnit_of_mul_isUnit_left (e ▸ (Units.isUnit _).mul key)

variable [Fintype ι]

/-- The product of the seminormal representations over all `r`-partitions with `n + 1` boxes. -/
noncomputable def rep (S : Sep q u n) : Alg q (∏ c, (X - C (u c : R))) n →ₐ[R]
    ∀ s : Shp ι n, Module.End R (Tab s.1 n →₀ R) :=
  Pi.algHom _ _ fun s => Alg.lift (seminormalGens (s := s.1) S)

theorem rep_x (S : Sep q u n) (s : Shp ι n) (k : Fin (n + 1)) (L : Tab s.1 n) :
    rep S ((Alg.gens _ _ n).x k) s (Finsupp.single L 1)
      = (ct q u (L.wd k) : R) • Finsupp.single L 1 := by
  change (Alg.lift (seminormalGens (s := s.1) S) _) _ = _
  rw [Alg.lift_x _ (Nat.lt_succ_iff.1 k.2), seminormalGens_x]

theorem rep_g (S : Sep q u n) (s : Shp ι n) (i : Fin n) :
    rep S ((Alg.gens _ _ n).g i) s = actg q u s.1 n i := by
  change Alg.lift (seminormalGens (s := s.1) S) _ = _
  rw [Alg.lift_g _ i.2]; exact dif_pos i.2

/-- The matrix unit `v_L ↦ v_M` of the block `s`. -/
noncomputable def mu (R : Type*) [CommRing R] (s : Shp ι n) (M L : Tab s.1 n) :
    ∀ s : Shp ι n, Module.End R (Tab s.1 n →₀ R) :=
  Pi.single s ((Finsupp.lsingle M).comp (Finsupp.lapply L))

omit [Fintype ι] in
theorem mu_mul (s : Shp ι n) (N M L : Tab s.1 n) : mu R s N M * mu R s M L = mu R s N L := by
  rw [mu, mu, mu, ← Pi.single_mul]
  congr 1
  refine Finsupp.lhom_ext' fun K => LinearMap.ext_ring ?_
  simp

omit [Fintype ι] in
theorem word_ne {s t : Shp ι n} {L : Tab s.1 n} {M : Tab t.1 n}
    (h : (⟨s, L⟩ : Σ s : Shp ι n, Tab s.1 n) ≠ ⟨t, M⟩) : L.wd ≠ M.wd := by
  intro e
  have : s = t := Subtype.ext (by
    rw [← Tab.shape_eq s.2.2 L, ← Tab.shape_eq t.2.2 M, e])
  subst this
  exact h (by rw [Tab.wd_injective e])

/-- The diagonal matrix units are in the image. -/
theorem exists_diag (S : Sep q u (n + 1)) (s : Shp ι n) (L : Tab s.1 n) :
    ∃ h, rep (S.mono (Nat.le_succ n)) h = mu R s L L := by
  have key : ∀ F : Finset (Σ s : Shp ι n, Tab s.1 n), ⟨s, L⟩ ∉ F →
      ∃ h, ∃ χ : (Σ s : Shp ι n, Tab s.1 n) → R,
        (∀ t M, rep (S.mono (Nat.le_succ n)) h t (Finsupp.single M 1)
          = χ ⟨t, M⟩ • Finsupp.single M 1) ∧ χ ⟨s, L⟩ = 1 ∧ ∀ p ∈ F, χ p = 0 := by
    intro F
    induction F using Finset.induction_on with
    | empty => exact fun _ => ⟨1, fun _ => 1, fun t M => by simp, rfl, by simp⟩
    | insert p F hp ih =>
      intro hF
      obtain ⟨h, χ, h1, h2, h3⟩ := ih fun h => hF (Finset.mem_insert_of_mem h)
      obtain ⟨t, M⟩ := p
      have hne := word_ne (fun e => hF (e ▸ Finset.mem_insert_self _ _) :
        (⟨s, L⟩ : Σ s : Shp ι n, Tab s.1 n) ≠ ⟨t, M⟩)
      obtain ⟨k, hk, hj⟩ := exists_first hne
      obtain ⟨w, hw⟩ := unit_first S L.std M.std hk hj
      refine ⟨(((w⁻¹ : Rˣ) : R) • ((Alg.gens _ _ n).x k
          - algebraMap R _ (ct q u (M.wd k) : R))) * h,
        fun p => ((w⁻¹ : Rˣ) : R) * ((ct q u (p.2.wd k) : R) - ct q u (M.wd k)) * χ p,
        fun t' N => ?_, ?_, ?_⟩
      · rw [map_mul, map_smul, map_sub, AlgHom.commutes, Pi.mul_apply, Module.End.mul_apply, h1,
          map_smul, Pi.smul_apply, LinearMap.smul_apply, Pi.sub_apply, LinearMap.sub_apply, rep_x,
          Pi.algebraMap_apply, Module.algebraMap_end_apply]
        module
      · dsimp only; rw [h2, mul_one, ← hw]; exact w.inv_mul
      · intro p hp
        rcases Finset.mem_insert.1 hp with rfl | hp
        · simp
        · dsimp only; rw [h3 p hp, mul_zero]
  obtain ⟨h, χ, h1, h2, h3⟩ := key (Finset.univ.erase ⟨s, L⟩) (Finset.notMem_erase _ _)
  refine ⟨h, funext fun t => Finsupp.lhom_ext' fun M => LinearMap.ext_ring ?_⟩
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, h1]
  by_cases hp : (⟨t, M⟩ : Σ s : Shp ι n, Tab s.1 n) = ⟨s, L⟩
  · obtain ⟨rfl, e⟩ := Sigma.mk.inj_iff.1 hp
    obtain rfl := eq_of_heq e
    rw [h2, mu, Pi.single_eq_same]; simp
  · rw [h3 _ (Finset.mem_erase.2 ⟨hp, Finset.mem_univ _⟩), zero_smul, mu]
    by_cases ht : t = s
    · subst ht
      have : M ≠ L := fun e => hp (by rw [e])
      rw [Pi.single_eq_same]
      simp [Finsupp.single_eq_of_ne, this.symm]
    · rw [Pi.single_eq_of_ne ht]; rfl

/-- A permutation of `Fin (n+1)` without descents is the identity. -/
theorem eq_id_of_no_descent {p : Fin (n + 1) → Fin (n + 1)} (hp : Function.Bijective p)
    (h : ∀ i : Fin n, p i.castSucc ≤ p i.succ) : p = id := by
  have hs : StrictMono p := Fin.strictMono_iff_lt_succ.2 fun i =>
    lt_of_le_of_ne (h i) fun e => (Fin.castSucc_lt_succ (i := i)).ne (hp.1 e)
  exact (hs.range_inj strictMono_id).1 (by rw [hp.2.range_eq, Set.range_id])

/-- All matrix units are in the image. -/
theorem exists_unit (S : Sep q u (n + 1)) (s : Shp ι n) (M L : Tab s.1 n) :
    ∃ h, rep (S.mono (Nat.le_succ n)) h = mu R s M L := by
  -- `p L i` is the entry of `M` in the box `L i`
  have hpos : ∀ b : s.1, ∃ j, M.1 j = b := by
    rintro ⟨b, hb⟩
    rw [← Tab.shape_eq s.2.2 M] at hb
    obtain ⟨j, e⟩ := mem_shape.1 hb
    exact ⟨j, Subtype.ext e⟩
  have hM : Function.Injective M.1 := fun i j e => M.std.inj (congrArg Subtype.val e)
  let E := Equiv.ofBijective M.1 ⟨hM, hpos⟩
  let p : Tab s.1 n → Fin (n + 1) → Fin (n + 1) := fun L i => E.symm (L.1 i)
  have hp : ∀ L i, M.wd (p L i) = L.wd i := fun L i =>
    congrArg Subtype.val (E.apply_symm_apply (L.1 i))
  suffices H : ∀ N : ℕ, ∀ L : Tab s.1 n,
      (n + 1) * ((n + 1) * (n + 1)) ≤ N + ∑ i : Fin (n + 1), (i : ℕ) * (p L i : ℕ) →
      ∃ h, rep (S.mono (Nat.le_succ n)) h = mu R s M L from
    H _ L (Nat.le_add_right _ _)
  have bound : ∀ L, ∑ i : Fin (n + 1), (i : ℕ) * (p L i : ℕ) < (n + 1) * ((n + 1) * (n + 1)) := by
    intro L
    calc _ < ∑ _i : Fin (n + 1), (n + 1) * (n + 1) :=
          Finset.sum_lt_sum_of_nonempty Finset.univ_nonempty fun i _ =>
            Nat.mul_lt_mul'' i.2 (p L i).2
      _ = _ := by simp
  intro N
  induction N with
  | zero => intro L h; exact absurd (bound L) (by omega)
  | succ N ih =>
    intro L hN
    by_cases hd : ∀ i : Fin n, p L i.castSucc ≤ p L i.succ
    · have hb : Function.Bijective (p L) := Finite.injective_iff_bijective.1 fun i j e =>
        L.std.inj (by rw [← hp L i, ← hp L j, e])
      have : L = M := Tab.wd_injective (funext fun i => by
        rw [← hp L i, eq_id_of_no_descent hb hd]; rfl)
      rw [this]; exact exists_diag S s M
    · push_neg at hd
      obtain ⟨i, hi⟩ := hd
      have hij : ((i.succ : Fin (n + 1)) : ℕ) = (i.castSucc : Fin (n + 1)) + 1 := by simp
      have hle : ¬ L.wd i.castSucc ≤ L.wd i.succ := by
        rw [← hp L i.castSucc, ← hp L i.succ]; exact M.std.not_le hi
      have hst := (L.std.swp_iff hij).2 hle
      let L' := L.sw _ _ hst
      have hne : i.castSucc ≠ i.succ := (Fin.castSucc_lt_succ (i := i)).ne
      have w1 : L'.wd = swp L.wd i.castSucc i.succ := rfl
      have p1 : p L' i.castSucc = p L i.succ := M.std.inj (by
        rw [hp, hp, w1, swp_left])
      have p2 : p L' i.succ = p L i.castSucc := M.std.inj (by
        rw [hp, hp, w1, swp_right])
      have p3 : ∀ j, j ≠ i.castSucc → j ≠ i.succ → p L' j = p L j := fun j h1 h2 =>
        M.std.inj (by rw [hp, hp, w1, swp_other _ h1 h2])
      have hsum : ∑ j : Fin (n + 1), (j : ℕ) * (p L j : ℕ) + 1
          ≤ ∑ j : Fin (n + 1), (j : ℕ) * (p L' j : ℕ) := by
        have mem : i.succ ∈ Finset.univ.erase i.castSucc :=
          Finset.mem_erase.2 ⟨hne.symm, Finset.mem_univ _⟩
        rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i.castSucc),
          ← Finset.add_sum_erase _ _ mem, ← Finset.add_sum_erase _ _ (Finset.mem_univ i.castSucc),
          ← Finset.add_sum_erase (Finset.univ.erase i.castSucc)
            (fun j => (j : ℕ) * (p L' j : ℕ)) mem,
          p1, p2, hij]
        have : ∑ x ∈ (Finset.univ.erase i.castSucc).erase i.succ, (x : ℕ) * (p L' x : ℕ)
            = ∑ x ∈ (Finset.univ.erase i.castSucc).erase i.succ, (x : ℕ) * (p L x : ℕ) :=
          Finset.sum_congr rfl fun j hj => by
            have h2 := Finset.mem_erase.1 hj
            rw [p3 j (Finset.mem_erase.1 h2.2).1 h2.1]
        rw [this]
        have hi' : (p L i.succ : ℕ) < p L i.castSucc := hi
        generalize (p L i.succ : ℕ) = a at hi' ⊢
        generalize (p L i.castSucc : ℕ) = b at hi' ⊢
        generalize ((i.castSucc : Fin (n + 1)) : ℕ) = c
        have : c * a + (c + 1) * b = c * b + (c + 1) * a + (b - a) := by
          obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hi'
          rw [show a + d + 1 - a = d + 1 by omega]; ring
        omega
      obtain ⟨h1, e1⟩ := ih L' (by omega)
      obtain ⟨h2, e2⟩ := exists_diag S s L'
      obtain ⟨h3, e3⟩ := exists_diag S s L
      obtain ⟨w, hw⟩ := unit_exchange S L.std hij hle
      refine ⟨((w⁻¹ : Rˣ) : R) • (h1 * (h2 * (Alg.gens _ _ n).g i * h3)), ?_⟩
      have e4 : mu R s L' L' * rep (S.mono (Nat.le_succ n)) ((Alg.gens _ _ n).g i) * mu R s L L
          = (w : R) • mu R s L' L := by
        funext t
        by_cases ht : t = s
        · subst ht
          refine Finsupp.lhom_ext' fun K => LinearMap.ext_ring ?_
          have hLL : L ≠ L' := fun e => hne (L.std.inj (by
            have := congrArg (fun T => Tab.wd T i.castSucc) e
            try dsimp only at this
            rwa [w1, swp_left] at this))
          by_cases hK : K = L
          · subst hK
            simp [mu, rep_g, actg, hst, hw, Finsupp.single_eq_of_ne, hLL.symm, L']
          · simp [mu, Finsupp.single_eq_of_ne, Ne.symm hK]
        · simp [mu, Pi.single_eq_of_ne ht]
      rw [map_smul, map_mul, map_mul, map_mul, e1, e2, e3, e4, mul_smul_comm, mu_mul, smul_smul,
        w.inv_mul, one_smul]

/-- **The seminormal modules give a surjection onto the product of the matrix algebras.** -/
theorem rep_surjective (S : Sep q u (n + 1)) :
    Function.Surjective (rep (S.mono (Nat.le_succ n))) := by
  intro F
  have : F = ∑ s, ∑ L, ∑ M, (F s (Finsupp.single L 1) M) • mu R s M L := by
    funext t
    refine Finsupp.lhom_ext' fun K => LinearMap.ext_ring ?_
    rw [Finset.sum_apply, Finset.sum_eq_single t]
    · ext N
      simp [mu, Finset.sum_apply, Finsupp.single_apply, Finsupp.finset_sum_apply]
    · intro s _ hs
      simp [Finset.sum_apply, mu, Pi.single_eq_of_ne hs.symm]
    · simp
  rw [← AlgHom.mem_range, this]
  exact sum_mem fun s _ => sum_mem fun L _ => sum_mem fun M _ =>
    Subalgebra.smul_mem _ (exists_unit S s M L) _

end ArikiKoike
