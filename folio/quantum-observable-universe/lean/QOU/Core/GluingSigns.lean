import MathlibExt.LinearAlgebra.SignEquations
import QOU.Core.GluingParity

/-!
# Correcting the signs at the edges of a gluing by signs at the faces

`exists_faceSigns`: let `t` be signs at the corners of the tetrahedra and `η` signs at the faces, as
in `prod_edges_eq_one`. If no edge is glued to itself with its direction reversed, then there are
signs `x` at the glued faces such that the product of `-(x * η * t)` around every edge is `-1`.

The sets of edges that obstruct a solution are closed normal surfaces, and `prod_edges_eq_one` says
that none of them does.
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

open QOU.Core.IdealGluingCombinatorics

variable {n : ℕ} {G : Gluing n}

/-- The flags met on the way around an edge. -/
def orbit (G : Gluing n) (φ : Flag n) : Finset (Flag n) :=
  Finset.univ.filter fun ψ => ∃ k : Fin (Fintype.card (Flag n)), G.next^[k.1] φ = ψ

theorem mem_orbit (h : G.WellFormed) {φ ψ : Flag n} :
    ψ ∈ orbit G φ ↔ ∃ k : ℕ, G.next^[k] φ = ψ := by
  rw [orbit, Finset.mem_filter]
  refine ⟨fun ⟨_, k, hk⟩ => ⟨k, hk⟩, fun ⟨k, hk⟩ => ⟨Finset.mem_univ _, ?_⟩⟩
  have hp : 0 < Function.minimalPeriod G.next φ := Function.minimalPeriod_pos_of_mem_periodicPts
    ((G.next_injective h).mem_periodicPts φ)
  have hle : Function.minimalPeriod G.next φ ≤ Fintype.card (Flag n) := by
    rw [← Finset.card_range (Function.minimalPeriod G.next φ)]
    refine Finset.card_le_card_of_injOn (fun j => G.next^[j] φ) (fun _ _ => Finset.mem_univ _) ?_
    intro a ha b hb e
    exact Function.iterate_injOn_Iio_minimalPeriod (by simpa using ha) (by simpa using hb) e
  exact ⟨⟨k % _, (Nat.mod_lt _ hp).trans_le hle⟩, by rw [Function.iterate_mod_minimalPeriod_eq, hk]⟩

theorem orbit_eq_iff (h : G.WellFormed) {φ ψ : Flag n} :
    orbit G φ = orbit G ψ ↔ ∃ k : ℕ, G.next^[k] φ = ψ := by
  rw [← mem_orbit h]
  constructor
  · intro e
    rw [e, mem_orbit h]
    exact ⟨0, rfl⟩
  · intro e
    have hs : φ ∈ orbit G ψ := by
      rw [mem_orbit h] at e ⊢
      obtain ⟨k, rfl⟩ := e
      obtain ⟨m, hm, e⟩ := (G.next_injective h).mem_periodicPts φ
      refine ⟨m * k - k, ?_⟩
      rw [← Function.iterate_add_apply, Nat.sub_add_cancel (Nat.le_mul_of_pos_left k hm)]
      exact e.mul_const k
    have tr : ∀ {a b c : Flag n}, a ∈ orbit G b → b ∈ orbit G c → a ∈ orbit G c := by
      intro a b c x y
      rw [mem_orbit h] at x y ⊢
      obtain ⟨k, rfl⟩ := x
      obtain ⟨m, rfl⟩ := y
      exact ⟨k + m, Function.iterate_add_apply _ _ _ _⟩
    ext x
    exact ⟨fun hx => tr hx hs, fun hx => tr hx e⟩

/-- A product around an edge as a product over its flags. -/
theorem prod_orbit {M : Type*} [CommMonoid M] (h : G.WellFormed) (φ : Flag n) (f : Flag n → M) :
    ∏ j ∈ Finset.range (Function.minimalPeriod G.next φ), f (G.next^[j] φ) =
      ∏ ψ ∈ orbit G φ, f ψ := by
  refine Finset.prod_bij (fun j _ => G.next^[j] φ) (fun j _ => (mem_orbit h).2 ⟨j, rfl⟩)
    (fun a ha b hb e => Function.iterate_injOn_Iio_minimalPeriod (by simpa using ha)
      (by simpa using hb) e) (fun ψ hψ => ?_) fun _ _ => rfl
  obtain ⟨k, rfl⟩ := (mem_orbit h).1 hψ
  exact ⟨k % _, Finset.mem_range.2 (Nat.mod_lt _ (Function.minimalPeriod_pos_of_mem_periodicPts
    ((G.next_injective h).mem_periodicPts φ))), Function.iterate_mod_minimalPeriod_eq⟩

/-- A choice of a direction for every edge. -/
theorem exists_direction (h : G.WellFormed) (hr : NoReversedEdge G) :
    ∃ H : Flag n → Bool, (∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → H (flip φ) = !H φ) ∧
      ∀ φ, H (G.next φ) = H φ := by
  let e : Flag n → ℕ := fun φ => (Fintype.equivFin (Flag n) φ).1
  have he : Function.Injective e := fun a b x => (Fintype.equivFin _).injective (Fin.ext x)
  have hm : ∀ φ, φ ∈ orbit G φ := fun φ => (mem_orbit h).2 ⟨0, rfl⟩
  let μ : Flag n → ℕ := fun φ => (orbit G φ).inf' ⟨φ, hm φ⟩ e
  have hμ : ∀ φ ψ, orbit G φ = orbit G ψ → μ φ = μ ψ := fun φ ψ x => by
    simp only [μ, x]
  have h1 : ∀ φ, orbit G (G.next φ) = orbit G φ := fun φ => ((orbit_eq_iff h).2 ⟨1, rfl⟩).symm
  have h2 : ∀ φ, orbit G (flip (G.next φ)) = orbit G (flip φ) := fun φ =>
    (orbit_eq_iff h).2 ⟨1, next_flip_next h φ⟩
  have h3 : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → μ φ ≠ μ (flip φ) := fun φ hφ x => by
    obtain ⟨a, ha, ea⟩ := Finset.exists_mem_eq_inf' ⟨φ, hm φ⟩ e
    obtain ⟨b, hb, eb⟩ := Finset.exists_mem_eq_inf' ⟨flip φ, hm (flip φ)⟩ e
    have : a = b := he (ea.symm.trans (x.trans eb))
    subst this
    have o1 := (orbit_eq_iff h).2 ((mem_orbit h).1 ha)
    have o2 := (orbit_eq_iff h).2 ((mem_orbit h).1 hb)
    obtain ⟨k, hk⟩ := (orbit_eq_iff h).1 (o1.trans o2.symm)
    exact hr φ.1 φ.2.1 φ.2.2 hφ k hk
  refine ⟨fun φ => decide (μ φ < μ (flip φ)), fun φ hφ => ?_, fun φ => ?_⟩
  · have := h3 φ hφ
    change decide (μ (flip φ) < μ φ) = !decide (μ φ < μ (flip φ))
    rcases lt_or_gt_of_ne this with l | l
    · simp [l, l.le]
    · simp [l, l.le]
  · change decide (μ (G.next φ) < μ (flip (G.next φ))) = _
    rw [hμ _ _ (h1 φ), hμ _ _ (h2 φ)]

private theorem even_aux : ∀ (b : Fin 4 → Bool) (k l : Fin 4), k ≠ l → b k = false → b l = true →
    Even (Finset.univ.filter fun m => b m = true).card →
      b (rotFace k (rotFace k l)) = !b (rotFace k l) := by decide +kernel

/-- **The signs at the edges can be corrected at the faces.** -/
theorem exists_faceSigns (h : G.WellFormed) (hr : NoReversedEdge G) {t : Flag n → ℤˣ}
    (ht : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → t (flip φ) = -t φ)
    (ht' : ∀ (i : Fin n) (k l : Fin 4), k ≠ l →
      t (i, k, l) * t (i, l, rotFace k l) * t (i, rotFace k l, k) = 1)
    {η : Fin n × Fin 4 → ℤˣ} (hη : ∀ i k, η (G.partner i k) = -η (i, k)) :
    ∃ x : Fin n × Fin 4 → ℤˣ, (∀ i k, x (G.partner i k) = x (i, k)) ∧
      ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → ∏ j ∈ Finset.range (Function.minimalPeriod G.next φ),
        -(x (exitFace (G.next^[j] φ)) * η (exitFace (G.next^[j] φ)) * t (G.next^[j] φ)) = -1 := by
  obtain ⟨H, H1, H2⟩ := exists_direction h hr
  have hne : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → (G.next φ).2.1 ≠ (G.next φ).2.2 := fun φ hφ e =>
    hφ (perm_injective h _ _ e).symm
  -- the flags of an edge `c`, in the chosen direction
  let P : Finset (Flag n) → Flag n → Prop := fun c φ =>
    φ.2.1 ≠ φ.2.2 ∧ H φ = true ∧ orbit G φ = c
  let u : Flag n → ℤˣ := fun φ => -(η (exitFace φ) * t φ)
  let s : Finset (Flag n) → ℤˣ := fun c => if ∃ φ, P c φ then -∏ φ with P c φ, u φ else 1
  let T : Fin n × Fin 4 → Flag n → Prop := fun f φ => exitFace φ = f ∨ G.partner φ.1 φ.2.1 = f
  let a : Finset (Flag n) → Fin n × Fin 4 → ℕ := fun c f =>
    (Finset.univ.filter fun φ => P c φ ∧ T f φ).card
  obtain ⟨x, hx⟩ := Int.exists_units_prod_pow_eq a s fun 𝒜 hA => by
    -- the edges in `𝒜`, as a set of flags
    let A : Flag n → Bool := fun φ => decide (φ.2.1 ≠ φ.2.2) &&
      if H φ then decide (orbit G φ ∈ 𝒜) else decide (orbit G (flip φ) ∈ 𝒜)
    have A1 : ∀ φ, H φ = true → (A φ = true ↔ φ.2.1 ≠ φ.2.2 ∧ orbit G φ ∈ 𝒜) := fun φ hφ => by
      simp only [A, hφ, if_true, Bool.and_eq_true, decide_eq_true_eq]
    have A2 : ∀ φ, A φ = true → φ.2.1 ≠ φ.2.2 := fun φ hφ =>
      of_decide_eq_true (Bool.and_eq_true_iff.1 hφ).1
    have A3 : ∀ φ, A (flip φ) = A φ := fun φ => by
      by_cases e : φ.2.1 = φ.2.2
      · have e' : ¬(flip φ).2.1 ≠ (flip φ).2.2 := fun q => q e.symm
        have e'' : ¬φ.2.1 ≠ φ.2.2 := fun q => q e
        simp only [A, decide_eq_false e', decide_eq_false e'', Bool.false_and]
      · have e' : (flip φ).2.1 ≠ (flip φ).2.2 := fun q => e q.symm
        simp only [A, H1 φ e, flip_flip, decide_eq_true e', decide_eq_true e, Bool.true_and]
        cases H φ <;> rfl
    have A4 : ∀ φ, A φ = true → A (G.next φ) = true := fun φ hφ => by
      have e := A2 φ hφ
      have o1 : orbit G (G.next φ) = orbit G φ := ((orbit_eq_iff h).2 ⟨1, rfl⟩).symm
      have o2 : orbit G (flip (G.next φ)) = orbit G (flip φ) :=
        (orbit_eq_iff h).2 ⟨1, next_flip_next h φ⟩
      simp only [A, H2, o1, o2, decide_eq_true (hne φ e), decide_eq_true e] at hφ ⊢
      exact hφ
    have A5 : ∀ φ, A (across G φ) = true ↔ A φ = true := fun φ => by
      have : ∀ φ, A φ = true → A (across G φ) = true := fun φ hφ => by
        rw [← flip_next, A3]
        exact A4 φ hφ
      exact ⟨fun q => by have := this _ q; rwa [across_across h] at this, this φ⟩
    have Hac : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → H (across G φ) = !H φ := fun φ hφ => by
      rw [← flip_next, H1 _ (hne φ hφ), H2]
    have ev : ∀ i k, Even (Finset.univ.filter fun l => A (i, k, l) = true).card := fun i k => by
      have := hA (i, k)
      simp only [a] at this
      rw [← Finset.card_biUnion] at this
      · convert this using 1
        refine Finset.card_bij' (i := fun l _ => if H (i, k, l) then (i, k, l) else
          across G (i, k, l)) (j := fun φ _ => if exitFace φ = (i, k) then φ.2.2 else
          (across G φ).2.2) ?_ ?_ ?_ ?_
        · intro l hl
          have hl := (Finset.mem_filter.1 hl).2
          rw [Finset.mem_biUnion]
          beta_reduce
          by_cases e : H (i, k, l) = true
          · rw [if_pos e]
            obtain ⟨h1, h2⟩ := (A1 _ e).1 hl
            exact ⟨_, h2, Finset.mem_filter.2 ⟨Finset.mem_univ _, ⟨h1, e, rfl⟩, .inl rfl⟩⟩
          · rw [if_neg e]
            have e' : H (across G (i, k, l)) = true := by
              rw [Hac _ (A2 _ hl), Bool.eq_false_iff.2 e]
              rfl
            obtain ⟨h1, h2⟩ := (A1 _ e').1 ((A5 _).2 hl)
            refine ⟨_, h2, Finset.mem_filter.2 ⟨Finset.mem_univ _, ⟨h1, e', rfl⟩, .inr ?_⟩⟩
            change G.partner (exitFace (across G (i, k, l))).1 (exitFace (across G (i, k, l))).2 = _
            rw [exitFace_across h, h.2.1]
        · intro φ hφ
          obtain ⟨c, hc, hφ⟩ := Finset.mem_biUnion.1 hφ
          obtain ⟨-, ⟨h1, h2, rfl⟩, h3⟩ := Finset.mem_filter.1 hφ
          have hA := (A1 _ h2).2 ⟨h1, hc⟩
          refine Finset.mem_filter.2 ⟨Finset.mem_univ _, ?_⟩
          beta_reduce
          by_cases e : exitFace φ = (i, k)
          · rw [if_pos e, ← hA]
            exact congrArg A (Prod.ext (congrArg Prod.fst e).symm
              (Prod.ext (congrArg Prod.snd e).symm rfl))
          · rw [if_neg e]
            have e2 : exitFace (across G φ) = (i, k) :=
              (exitFace_across h φ).trans (h3.resolve_left e)
            rw [← (A5 φ).2 hA]
            exact congrArg A (Prod.ext (congrArg Prod.fst e2).symm
              (Prod.ext (congrArg Prod.snd e2).symm rfl))
        · intro l _
          beta_reduce
          by_cases e : H (i, k, l) = true
          · rw [if_pos e]
            exact if_pos rfl
          · rw [if_neg e, exitFace_across h, if_neg (h.1 i k), across_across h]
        · intro φ hφ
          obtain ⟨c, hc, hφ⟩ := Finset.mem_biUnion.1 hφ
          obtain ⟨-, ⟨h1, h2, rfl⟩, h3⟩ := Finset.mem_filter.1 hφ
          beta_reduce
          by_cases e : exitFace φ = (i, k)
          · have : (i, k, φ.2.2) = φ :=
              Prod.ext (congrArg Prod.fst e).symm (Prod.ext (congrArg Prod.snd e).symm rfl)
            rw [if_pos e, this, if_pos h2]
          · have e2 : exitFace (across G φ) = (i, k) :=
              (exitFace_across h φ).trans (h3.resolve_left e)
            have : (i, k, (across G φ).2.2) = across G φ :=
              Prod.ext (congrArg Prod.fst e2).symm (Prod.ext (congrArg Prod.snd e2).symm rfl)
            rw [if_neg e, this, Hac _ h1, h2, if_neg (by decide), across_across h]
      · intro c _ c' _ hcc
        rw [Function.onFun, Finset.disjoint_left]
        intro φ h1 h2
        exact hcc ((Finset.mem_filter.1 h1).2.1.2.2.symm.trans (Finset.mem_filter.1 h2).2.1.2.2)
    have hB : ∀ i, IsPiece fun k l => A (i, k, l) := fun i => by
      have B0 : ∀ k, A (i, k, k) = false := fun k => by
        rw [Bool.eq_false_iff]
        exact fun q => A2 _ q rfl
      exact ⟨B0, fun k l => A3 (i, l, k), fun k l hkl =>
        even_aux (fun l => A (i, k, l)) k l (A2 _ hkl) (B0 k) hkl (ev i k)⟩
    have key := prod_edges_eq_one h hB A4 ht ht' hη (H := fun φ => H φ = true)
      (fun φ hφ => by beta_reduce; rw [H1 φ hφ]; cases H φ <;> simp)
      (fun φ => by beta_reduce; rw [H2]) (orbit G)
      fun φ ψ => orbit_eq_iff h
    rw [← key]
    symm
    refine Finset.prod_subset_one_on_sdiff (fun c hc => ?_) (fun c hc => ?_) fun c hc => ?_
    · obtain ⟨φ, hφ, rfl⟩ := Finset.mem_image.1 hc
      obtain ⟨-, h1, h2⟩ := Finset.mem_filter.1 hφ
      exact ((A1 _ h2).1 h1).2
    · obtain ⟨h1, h2⟩ := Finset.mem_sdiff.1 hc
      refine if_neg fun ⟨φ, p1, p2, p3⟩ => h2 (Finset.mem_image.2 ⟨φ, Finset.mem_filter.2
        ⟨Finset.mem_univ _, (A1 _ p2).2 ⟨p1, by rwa [p3]⟩, p2⟩, p3⟩)
    · obtain ⟨φ, hφ, rfl⟩ := Finset.mem_image.1 hc
      obtain ⟨-, h1, h2⟩ := Finset.mem_filter.1 hφ
      have h3 := (A1 _ h2).1 h1
      simp only [s]
      rw [if_pos ⟨φ, h3.1, h2, rfl⟩]
      refine congrArg _ (Finset.prod_congr ?_ fun _ _ => rfl)
      ext ψ
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, P]
      constructor
      · exact fun ⟨⟨q1, q2⟩, q3⟩ => ⟨A2 _ q1, q2, q3⟩
      · exact fun ⟨q1, q2, q3⟩ => ⟨⟨(A1 _ q2).2 ⟨q1, by rw [q3]; exact h3.2⟩, q2⟩, q3⟩
  let y : Fin n × Fin 4 → ℤˣ := fun f => x f * x (G.partner f.1 f.2)
  have hy : ∀ i k, y (G.partner i k) = y (i, k) := fun i k => by
    simp only [y, h.2.1, mul_comm]
  have pos : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → H φ = true →
      ∏ ψ ∈ orbit G φ, (y (exitFace ψ) * u ψ) = -1 := fun φ h1 h2 => by
    have hP : (Finset.univ.filter fun ψ => P (orbit G φ) ψ) = orbit G φ := by
      ext ψ
      rw [Finset.mem_filter]
      constructor
      · rintro ⟨-, -, -, e⟩
        rw [← e, mem_orbit h]
        exact ⟨0, rfl⟩
      · intro hψ
        have o := (orbit_eq_iff h).2 ((mem_orbit h).1 hψ)
        obtain ⟨k, rfl⟩ := (mem_orbit h).1 hψ
        clear hψ
        refine ⟨Finset.mem_univ _, ?_, ?_, o.symm⟩
        · clear o
          induction k with
          | zero => exact h1
          | succ k ih => rw [Function.iterate_succ_apply']; exact hne _ ih
        · clear o
          induction k with
          | zero => exact h2
          | succ k ih => rw [Function.iterate_succ_apply', H2]; exact ih
    have e1 := hx (orbit G φ)
    have e2 : s (orbit G φ) = -∏ ψ ∈ orbit G φ, u ψ := by
      simp only [s]
      rw [if_pos ⟨φ, h1, h2, rfl⟩, hP]
    have e3 : ∏ f, x f ^ a (orbit G φ) f = ∏ ψ ∈ orbit G φ, y (exitFace ψ) := by
      have q1 : ∀ f, a (orbit G φ) f =
          ((orbit G φ).filter fun ψ => exitFace ψ = f).card +
            ((orbit G φ).filter fun ψ => G.partner ψ.1 ψ.2.1 = f).card := fun f => by
        rw [← Finset.card_union_of_disjoint, ← Finset.filter_or, ← hP, Finset.filter_filter, hP]
        rw [Finset.disjoint_filter]
        exact fun ψ _ e e' => h.1 ψ.1 ψ.2.1 (e'.trans e.symm)
      simp only [q1, pow_add, y]
      rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib]
      congr 1
      · rw [← Finset.prod_fiberwise _ exitFace]
        refine Finset.prod_congr rfl fun f _ => ?_
        rw [Finset.prod_congr rfl fun ψ hψ => congrArg x (Finset.mem_filter.1 hψ).2,
          Finset.prod_const]
      · rw [← Finset.prod_fiberwise _ fun ψ : Flag n => G.partner ψ.1 ψ.2.1]
        refine Finset.prod_congr rfl fun f _ => ?_
        rw [← Finset.prod_const]
        exact Finset.prod_congr rfl fun ψ hψ => (congrArg x (Finset.mem_filter.1 hψ).2).symm
    rw [Finset.prod_mul_distrib, ← e3, e1, e2, neg_mul, Int.units_mul_self]
  refine ⟨y, hy, fun φ hφ => ?_⟩
  have e0 : ∀ ψ, -(y (exitFace ψ) * η (exitFace ψ) * t ψ) = y (exitFace ψ) * u ψ := fun ψ => by
    rw [mul_assoc, mul_neg]
  rw [Finset.prod_congr rfl fun j _ => e0 _, prod_orbit h φ fun ψ => y (exitFace ψ) * u ψ]
  by_cases e : H φ = true
  · exact pos φ hφ e
  · have e' : H (flip φ) = true := by
      rw [H1 φ hφ, Bool.eq_false_iff.2 e]
      rfl
    rw [← pos (flip φ) (Ne.symm hφ) e']
    have orb : ∀ φ ψ, ψ ∈ orbit G φ → across G ψ ∈ orbit G (flip φ) := fun φ ψ hψ => by
      obtain ⟨k, rfl⟩ := (mem_orbit h).1 hψ
      have : orbit G (flip φ) = orbit G (flip (G.next^[k + 1] φ)) := by
        clear hψ
        generalize k + 1 = m
        induction m with
        | zero => rfl
        | succ m ih =>
          rw [ih, Function.iterate_succ_apply']
          exact ((orbit_eq_iff h).2 ⟨1, next_flip_next h _⟩).symm
      rw [this, Function.iterate_succ_apply', flip_next, mem_orbit h]
      exact ⟨0, rfl⟩
    have shift : ∏ ψ ∈ orbit G φ, t ψ = ∏ ψ ∈ orbit G φ, t (G.next ψ) := by
      rw [← prod_orbit h, ← prod_orbit h φ fun ψ => t (G.next ψ)]
      have r1 := Finset.prod_range_succ (fun j => t (G.next^[j] φ))
        (Function.minimalPeriod G.next φ)
      have r2 := Finset.prod_range_succ' (fun j => t (G.next^[j] φ))
        (Function.minimalPeriod G.next φ)
      rw [r1, Function.iterate_minimalPeriod] at r2
      simp only [← Function.iterate_succ_apply' G.next]
      exact mul_right_cancel r2
    have split : ∀ v : Flag n → ℤˣ, ∏ ψ ∈ orbit G φ, (y (exitFace ψ) * -(η (exitFace ψ) * v ψ)) =
        (∏ ψ ∈ orbit G φ, -(y (exitFace ψ) * η (exitFace ψ))) * ∏ ψ ∈ orbit G φ, v ψ := fun v => by
      rw [← Finset.prod_mul_distrib]
      exact Finset.prod_congr rfl fun ψ _ => by rw [mul_neg, neg_mul, ← mul_assoc]
    rw [split, shift, ← split fun ψ => t (G.next ψ)]
    refine Finset.prod_bij' (fun ψ _ => across G ψ) (fun ψ _ => across G ψ) (orb φ)
      (fun ψ hψ => orb _ ψ hψ) (fun ψ _ => across_across h ψ) (fun ψ _ => across_across h ψ)
      fun ψ hψ => ?_
    have p : ψ.2.1 ≠ ψ.2.2 := by
      obtain ⟨k, rfl⟩ := (mem_orbit h).1 hψ
      clear hψ
      induction k with
      | zero => exact hφ
      | succ k ih => rw [Function.iterate_succ_apply']; exact hne _ ih
    simp only [u]
    rw [exitFace_across h, hy, hη, ← flip_next, ht _ (hne ψ p), neg_mul_neg]
    rfl

end QOU.Core.AngledGluing
