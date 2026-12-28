/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem
import QOU.Transcendental.MathlibExt.Rado.RunsNat

/-!
# The runs of a circle through a disc

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S8 (runs).

Fix a disc `m` and another circle `j` that is not inside the closed disc `E m`. Walk round circle
`j` starting just after an out segment. The in segments fall into runs: blocks of consecutive in
segments between two points of the circle `γ m`, with no point of `γ m` inside. Seen in the chart
at `m`, each run is a path whose ends lie on the boundary circle and whose other points lie in the
open disc. Every in segment of circle `j` lies in exactly one run.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

/-- Positions `1, …, N` past `o` have distinct residues. -/
theorem res_inj {N o x y : ℕ} (hx : 1 ≤ x) (hxN : x ≤ N) (hy : 1 ≤ y) (hyN : y ≤ N)
    (h : (o + x) % N = (o + y) % N) : x = y := by
  have h' : x % N = y % N := Nat.ModEq.add_left_cancel' o h
  rcases le_total x y with hxy | hxy
  · have hd : N ∣ y - x := Nat.dvd_of_mod_eq_zero (Nat.sub_mod_eq_zero_of_mod_eq h'.symm)
    by_contra hne
    have := Nat.le_of_dvd (by omega) hd
    omega
  · have hd : N ∣ x - y := Nat.dvd_of_mod_eq_zero (Nat.sub_mod_eq_zero_of_mod_eq h')
    by_contra hne
    have := Nat.le_of_dvd (by omega) hd
    omega

theorem mem_D_of {m : ι} {x : X} (hE : x ∈ (d m).E) (hγ : x ∉ (d m).γ) : x ∈ (d m).D := by
  rw [(d m).E_eq_D_union_γ] at hE
  exact hE.resolve_right hγ

theorem cplx_mem_ball {m : ι} {x : X} (hx : x ∈ (d m).D) :
    cplx ((d m).φ x) ∈ ball (cplx (d m).c) (d m).ρ := by
  have := φ_mem_ball d hx
  rw [mem_ball] at this ⊢
  rwa [cplx.dist_map]

theorem cplx_mem_sphere {m : ι} {x : X} (hx : x ∈ (d m).γ) :
    cplx ((d m).φ x) ∈ sphere (cplx (d m).c) (d m).ρ := by
  have := φ_mem_sphere d hx
  rw [mem_sphere] at this ⊢
  rwa [cplx.dist_map]

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]
include hfin

variable [T2Space X] (m : ι)

/-- Every segment has an edge of the chart system at `m` that is this segment when it lies in the
closed disc. -/
theorem exists_toE (σ : S d hfin) :
    ∃ e : Em d hfin m, π d hfin σ '' Icc 0 1 ⊆ (d m).E → e.1 = σ := by
  by_cases h : π d hfin σ '' Icc 0 1 ⊆ (d m).E
  · exact ⟨⟨σ, h⟩, fun _ => rfl⟩
  · exact ⟨cE d hfin m ⟨0, by have := six_le d hfin m; omega⟩, fun h' => absurd h' h⟩

/-- A segment as an edge of the chart system at `m` (a fixed default when it does not lie in the
closed disc). -/
noncomputable def toE (σ : S d hfin) : Em d hfin m := (exists_toE d hfin m σ).choose

theorem toE_val {σ : S d hfin} (h : π d hfin σ '' Icc 0 1 ⊆ (d m).E) :
    (toE d hfin m σ).1 = σ :=
  (exists_toE d hfin m σ).choose_spec h

/-- The segment of circle `j` at position `t` past `o`. -/
noncomputable def seg (j : ι) (o t : ℕ) : S d hfin :=
  ⟨j, ⟨(o + t) % n d hfin j, Nat.mod_lt _ (by have := six_le d hfin j; omega)⟩⟩

/-- The vertex of circle `j` at position `t` past `o`. -/
noncomputable def vert (j : ι) (o t : ℕ) : X := pt d j (T d hfin j ((o + t) % n d hfin j))

omit [T2Space X] in
theorem seg_zero (j : ι) (o t : ℕ) : π d hfin (seg d hfin j o t) 0 = vert d hfin j o t := by
  rw [π_zero]; rfl

omit [T2Space X] in
theorem seg_one (j : ι) (o t : ℕ) : π d hfin (seg d hfin j o t) 1 = vert d hfin j o (t + 1) := by
  rw [π_one]
  simp only [seg, vert]
  rw [pt_T_succ d hfin j _ (Nat.mod_lt _ (by have := six_le d hfin j; omega)), Nat.mod_add_mod,
    ← add_assoc]

/-- **The runs of circle `j`.** -/
theorem circle_runs (j : ι) (hj : j ≠ m) (o : ℕ) (ho : o < n d hfin j)
    (hout : ¬ In d hfin m ⟨j, ⟨o, ho⟩⟩) :
    ∃ Qs : List (List (Em d hfin m × Bool) × Plane × Plane),
      (∀ Q ∈ Qs, Chain.IsPath (pm d hfin m) Q.1 Q.2.1 Q.2.2 ∧
        Q.2.1 ∈ Chain.pset (pm d hfin m) (J₀ d hfin m) ∧
        Q.2.2 ∈ Chain.pset (pm d hfin m) (J₀ d hfin m) ∧
        Chain.pset (pm d hfin m) Q.1 \ {Q.2.1, Q.2.2} ⊆
          inside (Chain.pset (pm d hfin m) (J₀ d hfin m))) ∧
      (Qs.flatMap fun Q => Q.1.map Prod.fst).Nodup ∧
      (∀ Q ∈ Qs, ∀ e ∈ Q.1.map Prod.fst, e.1.1 = j ∧ In d hfin m e.1) ∧
      ∀ σ : S d hfin, σ.1 = j → In d hfin m σ →
        ∃ Q ∈ Qs, ∃ b, (toE d hfin m σ, b) ∈ Q.1 := by
  set N := n d hfin j with hN
  have hN6 : 6 ≤ N := six_le d hfin j
  have hσ : ∀ t, (seg d hfin j o t).1 ≠ m := fun t => hj
  let inS : ℕ → Prop := fun t => In d hfin m (seg d hfin j o t)
  let br : ℕ → Prop := fun t => vert d hfin j o t ∈ (d m).γ
  have hseg0 : seg d hfin j o 0 = ⟨j, ⟨o, ho⟩⟩ :=
    Sigma.ext rfl (heq_of_eq (Fin.ext (by simp only [seg, add_zero]; exact Nat.mod_eq_of_lt ho)))
  have hsegN : seg d hfin j o N = seg d hfin j o 0 :=
    Sigma.ext rfl (heq_of_eq (Fin.ext (by simp [seg, N])))
  have h0 : ¬ inS 0 := by simp only [inS]; rw [hseg0]; exact hout
  have hn : ¬ inS N := by simp only [inS]; rw [hsegN, hseg0]; exact hout
  have hzero : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have hone : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  have H : ∀ t, 1 ≤ t → t ≤ N → ¬ br t → (inS (t - 1) ↔ inS t) := by
    intro t ht1 _ hbr
    have hv1 : π d hfin (seg d hfin j o (t - 1)) 1 = vert d hfin j o t := by
      rw [seg_one, Nat.sub_add_cancel ht1]
    have hv0 : π d hfin (seg d hfin j o t) 0 = vert d hfin j o t := seg_zero d hfin j o t
    constructor
    · intro h
      by_contra h'
      apply hbr
      show vert d hfin j o t ∈ (d m).γ
      rw [← hv1]
      exact mixed_γ d hfin m (hσ _) (hσ _) h h' hone hzero (hv1.trans hv0.symm)
    · intro h
      by_contra h'
      apply hbr
      show vert d hfin j o t ∈ (d m).γ
      rw [← hv0]
      exact mixed_γ d hfin m (hσ _) (hσ _) h h' hzero hone (hv0.trans hv1.symm)
  obtain ⟨e, he, hcov⟩ := runs_nat h0 hn H
  have hinE : ∀ t, inS t → π d hfin (seg d hfin j o t) '' Icc 0 1 ⊆ (d m).E :=
    fun t h => in_E d hfin m (hσ t) h
  have htoE : ∀ t, inS t → (toE d hfin m (seg d hfin j o t)).1 = seg d hfin j o t :=
    fun t h => toE_val d hfin m (hinE t h)
  -- the vertices of a run lie in the closed disc
  have hvE : ∀ a, inS a → br a → a ≤ N → ∀ t, a ≤ t → t ≤ e a → vert d hfin j o t ∈ (d m).E := by
    intro a ha hb haN t h1 h2
    obtain ⟨-, -, -, hall, -⟩ := he a ha hb haN
    rcases Nat.lt_or_ge t (e a) with h | h
    · rw [← seg_zero]; exact hinE t (hall t h1 h) ⟨0, hzero, rfl⟩
    · obtain ⟨hlt, -⟩ := he a ha hb haN
      have ht : t = e a - 1 + 1 := by omega
      rw [ht, ← seg_one]; exact hinE _ (hall _ (by omega) (by omega)) ⟨1, hone, rfl⟩
  -- the starts and the runs
  have hfinS : {a | a ≤ N ∧ inS a ∧ br a}.Finite := (finite_le_nat N).subset fun a ha => ha.1
  let starts : List ℕ := hfinS.toFinset.sort (· ≤ ·)
  let ds : ℕ → List (Em d hfin m × Bool) := fun a =>
    (List.range (e a - a)).map fun t => (toE d hfin m (seg d hfin j o (a + t)), true)
  let v : ℕ → ℕ → Plane := fun a t => cplx ((d m).φ (vert d hfin j o (a + t)))
  have hmem : ∀ a, a ∈ starts ↔ a ≤ N ∧ inS a ∧ br a := by
    intro a; simp [starts]
  have hsrc : ∀ x ∈ (d m).E, x ∈ (d m).φ.source := fun x hx => E_subset_source d m hx
  refine ⟨starts.map fun a => (ds a, v a 0, v a (e a - a)), ?_, ?_, ?_, ?_⟩
  · -- each run is a path from the boundary circle to itself through the open disc
    rintro Q hQ
    obtain ⟨a, ha, rfl⟩ := List.mem_map.1 hQ
    obtain ⟨haN, hia, hba⟩ := (hmem a).1 ha
    obtain ⟨hlt, heN, hbe, hall, hno⟩ := he a hia hba haN
    have ha1 : 1 ≤ a := by
      rcases Nat.eq_zero_or_pos a with h | h
      · exact absurd (h ▸ hia) h0
      · exact h
    have hlen : (ds a).length = e a - a := by simp [ds]
    have hget : ∀ t (h : t < (ds a).length),
        (ds a)[t] = (toE d hfin m (seg d hfin j o (a + t)), true) := by
      intro t h; simp [ds]
    have hpath : Chain.IsPath (pm d hfin m) (ds a) (v a 0) (v a (ds a).length) := by
      refine Chain.isPath_of_vertices (sys d hfin m) (ds a) (v a) ?_ (fun t ht => ?_)
        (fun s t hs ht hst => ?_) ?_
      · intro h; have := congrArg List.length h; rw [hlen] at this; simp at this; omega
      · rw [hget t ht]
        rw [hlen] at ht
        have hin := hall (a + t) (by omega) (by omega)
        simp only [Chain.src, Chain.tgt, if_true, pm, htoE _ hin, v]
        exact ⟨by rw [seg_zero], by rw [seg_one, add_assoc]⟩
      · rw [hlen] at hs ht
        simp only [v] at hst
        have hE1 := hvE a hia hba haN (a + s) (by omega) (by omega)
        have hE2 := hvE a hia hba haN (a + t) (by omega) (by omega)
        have h1 := (d m).φ.injOn (hsrc _ hE1) (hsrc _ hE2) (cplx.injective hst)
        rcases idx_of_pt_eq d hfin j (Nat.mod_lt _ (by omega)).le (Nat.mod_lt _ (by omega)).le h1
          with h | ⟨-, h⟩ | ⟨h, -⟩
        · have := res_inj (N := N) (o := o) (x := a + s) (y := a + t) (by omega) (by omega)
            (by omega) (by omega) h
          omega
        · exact absurd h (Nat.mod_lt _ (by omega)).ne
        · exact absurd h (Nat.mod_lt _ (by omega)).ne
      · rw [List.map_map]
        refine List.Nodup.map_on (fun s hs t ht hst => ?_) List.nodup_range
        rw [List.mem_range] at hs ht
        simp only [Function.comp] at hst
        have h1 := congrArg Subtype.val hst
        rw [htoE _ (hall _ (by omega) (by omega)), htoE _ (hall _ (by omega) (by omega))] at h1
        simp only [seg, Sigma.mk.injEq, heq_eq_eq, true_and, Fin.mk.injEq] at h1
        have := res_inj (N := N) (o := o) (x := a + s) (y := a + t) (by omega) (by omega)
          (by omega) (by omega) h1
        omega
    rw [hlen] at hpath
    have hbJ : ∀ t, br (a + t) → v a t ∈ Chain.pset (pm d hfin m) (J₀ d hfin m) := by
      intro t h
      rw [pset_J₀]; exact cplx_mem_sphere d h
    refine ⟨hpath, hbJ 0 (by simpa using hba), hbJ _ (by rw [Nat.add_sub_cancel' hlt.le]; exact hbe),
      ?_⟩
    rw [inside_J₀]
    rintro z ⟨hz, hzab⟩
    obtain ⟨dd, hdd, hzd⟩ := Chain.mem_pset.1 hz
    obtain ⟨t, ht, rfl⟩ := List.mem_iff_getElem.1 hdd
    rw [hget t ht] at hzd
    rw [hlen] at ht
    have hin := hall (a + t) (by omega) (by omega)
    obtain ⟨s, hs, rfl⟩ := hzd
    simp only [pm, htoE _ hin]
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hzab
    have hvD : ∀ u, a < u → u < e a → cplx ((d m).φ (vert d hfin j o u)) ∈
        ball (cplx (d m).c) (d m).ρ := fun u h1 h2 =>
      cplx_mem_ball d (mem_D_of d (hvE a hia hba haN u h1.le h2.le) (hno u h1 h2))
    rcases hs.1.eq_or_lt with h | h
    · subst h
      rw [seg_zero]
      rcases Nat.eq_zero_or_pos t with ht0 | ht0
      · subst ht0
        refine absurd ?_ hzab.1
        have hin0 : inS a := by simpa using hin
        simp only [pm, v, add_zero]
        rw [htoE _ hin0, seg_zero]
      · exact hvD _ (by omega) (by omega)
    rcases hs.2.eq_or_lt with h' | h'
    · subst h'
      rw [seg_one]
      rcases Nat.lt_or_ge (t + 1) (e a - a) with ht1 | ht1
      · exact hvD _ (by omega) (by omega)
      · refine absurd ?_ hzab.2
        simp only [pm, htoE _ hin, v, seg_one]
        congr 3; omega
    · exact cplx_mem_ball d (in_Ioo d hfin m (hσ _) hin ⟨s, ⟨h, h'⟩, rfl⟩)
  · -- the edges of all runs are distinct
    rw [List.flatMap_map]
    refine List.nodup_flatMap.2 ⟨fun a ha => ?_, ?_⟩
    · obtain ⟨haN, hia, hba⟩ := (hmem a).1 ha
      obtain ⟨hlt, heN, hbe, hall, hno⟩ := he a hia hba haN
      have ha1 : 1 ≤ a := by
        rcases Nat.eq_zero_or_pos a with h | h
        · exact absurd (h ▸ hia) h0
        · exact h
      simp only [ds, List.map_map]
      refine List.Nodup.map_on (fun s hs t ht hst => ?_) List.nodup_range
      rw [List.mem_range] at hs ht
      simp only [Function.comp] at hst
      have h1 := congrArg Subtype.val hst
      rw [htoE _ (hall _ (by omega) (by omega)), htoE _ (hall _ (by omega) (by omega))] at h1
      simp only [seg, Sigma.mk.injEq, heq_eq_eq, true_and, Fin.mk.injEq] at h1
      have := res_inj (N := N) (o := o) (x := a + s) (y := a + t) (by omega) (by omega)
        (by omega) (by omega) h1
      omega
    · have hp : starts.Pairwise (· < ·) := (Finset.sortedLT_sort _).pairwise
      refine hp.imp_of_mem fun {a a'} ha ha' haa' => ?_
      obtain ⟨haN, hia, hba⟩ := (hmem a).1 ha
      obtain ⟨haN', hia', hba'⟩ := (hmem a').1 ha'
      obtain ⟨hlt, heN, hbe, hall, hno⟩ := he a hia hba haN
      obtain ⟨hlt', heN', hbe', hall', hno'⟩ := he a' hia' hba' haN'
      have ha1 : 1 ≤ a := by
        rcases Nat.eq_zero_or_pos a with h | h
        · exact absurd (h ▸ hia) h0
        · exact h
      have hea : e a ≤ a' := by
        by_contra h
        exact hno a' haa' (by omega) hba'
      show List.Disjoint _ _
      rw [List.disjoint_left]
      intro x hx hx'
      simp only [ds, List.map_map, List.mem_map, List.mem_range, Function.comp] at hx hx'
      obtain ⟨s, hs, rfl⟩ := hx
      obtain ⟨t, ht, hst⟩ := hx'
      have h1 := congrArg Subtype.val hst
      rw [htoE _ (hall' _ (by omega) (by omega)), htoE _ (hall _ (by omega) (by omega))] at h1
      simp only [seg, Sigma.mk.injEq, heq_eq_eq, true_and, Fin.mk.injEq] at h1
      have := res_inj (N := N) (o := o) (x := a' + t) (y := a + s) (by omega) (by omega)
        (by omega) (by omega) h1
      omega
  · -- every edge of a run is an in segment of circle `j`
    rintro Q hQ x hx
    obtain ⟨a, ha, rfl⟩ := List.mem_map.1 hQ
    obtain ⟨haN, hia, hba⟩ := (hmem a).1 ha
    obtain ⟨hlt, heN, hbe, hall, hno⟩ := he a hia hba haN
    simp only [ds, List.map_map, List.mem_map, List.mem_range, Function.comp] at hx
    obtain ⟨t, ht, rfl⟩ := hx
    have hin := hall (a + t) (by omega) (by omega)
    rw [htoE _ hin]
    exact ⟨rfl, hin⟩
  · -- every in segment of circle `j` lies on a run
    rintro ⟨j', k⟩ rfl hk
    have hko : (k : ℕ) ≠ o := by
      rintro h
      apply hout
      have : (⟨j', k⟩ : S d hfin) = ⟨j', ⟨o, ho⟩⟩ := by
        congr 1; exact Fin.ext h
      rw [← this]; exact hk
    have hkN : (k : ℕ) < N := k.isLt
    obtain ⟨c, hc1, hcN, hck⟩ : ∃ c, 1 ≤ c ∧ c ≤ N ∧ (o + c) % N = k := by
      rcases Nat.lt_or_ge o k with h | h
      · exact ⟨k - o, by omega, by omega, by rw [Nat.add_sub_cancel' h.le, Nat.mod_eq_of_lt hkN]⟩
      · refine ⟨k + N - o, by omega, by omega, ?_⟩
        rw [show o + (k + N - o) = k + N by omega, Nat.add_mod_right, Nat.mod_eq_of_lt hkN]
    have hsegc : seg d hfin j' o c = ⟨j', k⟩ := by
      simp only [seg]; congr 1; exact Fin.ext hck
    have hic : inS c := by simp only [inS]; rw [hsegc]; exact hk
    obtain ⟨a, ha1, hac, hce, hia, hba⟩ := hcov c hcN hic
    have haN : a ≤ N := hac.trans hcN
    refine ⟨(ds a, v a 0, v a (e a - a)), List.mem_map.2 ⟨a, (hmem a).2 ⟨haN, hia, hba⟩, rfl⟩,
      true, ?_⟩
    simp only [ds, List.mem_map, List.mem_range]
    refine ⟨c - a, by omega, ?_⟩
    rw [Nat.add_sub_cancel' hac, hsegc]

end Segs

end MathlibExt.Rado
