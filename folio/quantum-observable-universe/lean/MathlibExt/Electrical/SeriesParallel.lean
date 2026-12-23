import MathlibExt.Electrical.Kirchhoff

/-!
# The series and parallel laws for the effective resistance

* `effRes_series`: **the series law at a cut vertex.** If `b` separates `a` from `d`, that is, there
  is a set `A` of vertices with `a ∈ A`, `b, d ∉ A`, and no edge from `A` to the rest except into `b`,
  then `R(a, d) = R(a, b) + R(b, d)`.
* `effRes_chain`: a chain of `n` resistors `r_0, …, r_{n-1}` in series has resistance `∑ r_i`.
* `parallel`, `effRes_parallel`: **the parallel law.** Glue any finite family of connected networks
  `N_i` at two common terminals. The reciprocals of the effective resistances add:
  `1 / R = ∑ 1 / R_i`.
* `effRes_bundle`: resistors `r_i` in parallel: `1 / R = ∑ 1 / r_i`.

The networks have any ordered field of conductances. The monotonicity law is `Network.rayleigh`.

## References

* P. G. Doyle, J. L. Snell, *Random Walks and Electric Networks*, Carus Math. Monographs 22, MAA,
  1984, §1.4. [doyle-snell1984]
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

namespace Network

section Series

variable {V : Type*} [Fintype V] [DecidableEq V] (N : Network V K)

/-- **The series law at a cut vertex.** -/
theorem effRes_series (hL : N.Liouville) {a b d : V} (A : Finset V) (ha : a ∈ A) (hb : b ∉ A)
    (hd : d ∉ A) (hcut : ∀ x ∈ A, ∀ y, y ∉ A → y ≠ b → N.c x y = 0) :
    N.effRes a d = N.effRes a b + N.effRes b d := by
  haveI : Nonempty V := ⟨a⟩
  obtain ⟨φ, hφ⟩ := N.exists_unit_potential hL a b
  obtain ⟨ψ, hψ⟩ := N.exists_unit_potential hL b d
  -- the potential of the `a → b` current is constant beyond `b`
  have hφd : φ d = φ b := by
    set χ : V → K := fun x => if x ∈ A then 0 else φ x - φ b with hχ
    have hlap : ∑ x, χ x * N.lap χ x = 0 := by
      refine sum_eq_zero fun x _ => ?_
      by_cases hx : x ∈ A
      · simp [hχ, hx]
      · by_cases hxb : x = b
        · simp [hχ, hxb]
        · have h1 : N.lap χ x = N.lap φ x := by
            refine sum_congr rfl fun y _ => ?_
            by_cases hy : y ∈ A
            · rw [N.symm, hcut y hy x hx hxb, zero_mul, zero_mul]
            · simp [hχ, hx, hy]
          have hxa : x ≠ a := fun h => hx (h ▸ ha)
          rw [h1, hφ]; simp [unitSrc, hxa, hxb]
    have := hL χ (N.lap_eq_zero_of_energy_zero χ hlap) d b
    simpa [hχ, hb, hd, sub_eq_zero] using this
  -- the potential of the `b → d` current is constant before `b`
  have hψa : ψ a = ψ b := by
    set χ : V → K := fun x => if x ∈ A then ψ x - ψ b else 0 with hχ
    have hlap : ∑ x, χ x * N.lap χ x = 0 := by
      refine sum_eq_zero fun x _ => ?_
      by_cases hx : x ∈ A
      · have h1 : N.lap χ x = N.lap ψ x := by
          refine sum_congr rfl fun y _ => ?_
          by_cases hy : y ∈ A
          · simp [hχ, hx, hy]
          · by_cases hyb : y = b
            · simp [hχ, hx, hyb, hb]
            · rw [hcut x hx y hy hyb, zero_mul, zero_mul]
        have hxb : x ≠ b := fun h => hb (h ▸ hx)
        have hxd : x ≠ d := fun h => hd (h ▸ hx)
        rw [h1, hψ]; simp [unitSrc, hxb, hxd]
      · simp [hχ, hx]
    have := hL χ (N.lap_eq_zero_of_energy_zero χ hlap) a b
    simpa [hχ, ha, hb, sub_eq_zero] using this
  have hs : N.lap (φ + ψ) = unitSrc a d := by
    rw [N.lap_add, hφ, hψ]; funext x; simp [unitSrc]
  rw [N.effRes_eq hL hs, N.effRes_eq hL hφ, N.effRes_eq hL hψ, Pi.add_apply, Pi.add_apply, hφd, hψa]
  ring

end Series

/-- The effective resistance across an edge that is the whole network between `a` and `b`: if `φ`
takes the value `1` at `a`, `0` at `b`, and has current only at `a` and `b`, the resistance is the
reciprocal of the current. -/
theorem one_div_effRes {V : Type*} [Fintype V] [DecidableEq V] (N : Network V K) (hL : N.Liouville)
    {a b : V} (hab : a ≠ b) {φ : V → K} (ha : φ a = 1) (hb : φ b = 0)
    (hh : ∀ x, x ≠ a → x ≠ b → N.lap φ x = 0) : (N.effRes a b)⁻¹ = N.lap φ a := by
  haveI : Nonempty V := ⟨a⟩
  have hsum : N.lap φ a + N.lap φ b = 0 := by
    rw [← N.sum_lap φ, ← add_sum_erase univ _ (mem_univ a),
      ← add_sum_erase (univ.erase a) _ (mem_erase.2 ⟨hab.symm, mem_univ b⟩),
      sum_eq_zero (fun x hx => ?_), add_zero]
    simp only [mem_erase, mem_univ, and_true] at hx
    exact hh x hx.2 hx.1
  have hφ : N.lap φ = N.lap φ a • unitSrc a b := by
    funext x
    by_cases hxa : x = a
    · subst hxa; simp [unitSrc, hab]
    · by_cases hxb : x = b
      · subst hxb; simp [unitSrc, hxa]; linear_combination hsum
      · simp [unitSrc, hxa, hxb, hh x hxa hxb]
  have h0 : N.lap φ a ≠ 0 := by
    intro h
    rw [h, zero_smul] at hφ
    have := hL φ hφ a b
    rw [ha, hb] at this
    exact one_ne_zero this
  have hu : N.lap ((N.lap φ a)⁻¹ • φ) = unitSrc a b := by
    rw [N.lap_smul]
    nth_rewrite 2 [hφ]
    rw [smul_smul, inv_mul_cancel₀ h0, one_smul]
  rw [N.effRes_eq hL hu, Pi.smul_apply, Pi.smul_apply, ha, hb, smul_zero, sub_zero, smul_eq_mul,
    mul_one, inv_inv]

section Parallel

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {W : ι → Type*} [∀ i, Fintype (W i)]
  [∀ i, DecidableEq (W i)]

/-- The place of a vertex of the `i`-th branch in the glued network: the two terminals `Bool` are
shared, the interior vertices are kept apart. -/
def branch (i : ι) : Bool ⊕ W i → Bool ⊕ (Σ i, W i)
  | .inl t => .inl t
  | .inr w => .inr ⟨i, w⟩

/-- **Networks in parallel**: the networks `N i` glued at their two terminals. Between the terminals
the conductances add. -/
def parallel (N : ∀ i, Network (Bool ⊕ W i) K) : Network (Bool ⊕ (Σ i, W i)) K where
  c
    | .inl s, .inl t => ∑ i, (N i).c (.inl s) (.inl t)
    | .inl s, .inr ⟨i, w⟩ => (N i).c (.inl s) (.inr w)
    | .inr ⟨i, w⟩, .inl t => (N i).c (.inr w) (.inl t)
    | .inr ⟨i, w⟩, .inr ⟨j, w'⟩ => if h : j = i then (N i).c (.inr w) (.inr (h ▸ w')) else 0
  symm := by
    rintro (s | ⟨i, w⟩) (t | ⟨j, w'⟩)
    · exact sum_congr rfl fun i _ => (N i).symm _ _
    · exact (N j).symm _ _
    · exact (N i).symm _ _
    · by_cases h : j = i
      · subst h; simp [(N j).symm (.inr w)]
      · simp [h, Ne.symm h]
  nonneg := by
    rintro (s | ⟨i, w⟩) (t | ⟨j, w'⟩)
    · exact sum_nonneg fun i _ => (N i).nonneg _ _
    · exact (N j).nonneg _ _
    · exact (N i).nonneg _ _
    · by_cases h : j = i
      · subst h; simpa using (N j).nonneg _ _
      · simp [h]

variable (N : ∀ i, Network (Bool ⊕ W i) K)

/-- At a terminal the currents of the branches add. -/
theorem parallel_lap_terminal (φ : Bool ⊕ (Σ i, W i) → K) (s : Bool) :
    (parallel N).lap φ (.inl s) = ∑ i, (N i).lap (φ ∘ branch i) (.inl s) := by
  simp only [lap, Fintype.sum_sum_type, sum_add_distrib, Fintype.sum_sigma]
  congr 1
  rw [sum_comm]
  exact sum_congr rfl fun t _ => sum_mul _ _ _

/-- At an interior vertex only its own branch contributes. -/
theorem parallel_lap_interior (φ : Bool ⊕ (Σ i, W i) → K) (i : ι) (w : W i) :
    (parallel N).lap φ (.inr ⟨i, w⟩) = (N i).lap (φ ∘ branch i) (.inr w) := by
  simp only [lap, Fintype.sum_sum_type, Fintype.sum_sigma]
  congr 1
  rw [sum_eq_single i]
  · simp [parallel, branch]
  · intro j _ hj; simp [parallel, hj]
  · simp

/-- The glued network of connected branches is connected. -/
theorem parallel_connected [Nonempty ι] (hN : ∀ i, (N i).Connected) : (parallel N).Connected := by
  have hstep : ∀ i x y, (N i).Adj x y → (parallel N).Adj (branch i x) (branch i y) := by
    rintro i (s | w) (t | w') h
    · exact lt_of_lt_of_le h
        (single_le_sum (f := fun i => (N i).c (.inl s) (.inl t))
          (fun i _ => (N i).nonneg _ _) (mem_univ i))
    · exact h
    · exact h
    · simpa [Adj, parallel, branch] using h
  have hpath : ∀ i x y, Relation.ReflTransGen (parallel N).Adj (branch i x) (branch i y) :=
    fun i x y => (hN i x y).lift (branch i) (hstep i)
  obtain ⟨i₀⟩ := ‹Nonempty ι›
  have hsurj : ∀ x : Bool ⊕ (Σ i, W i), ∃ i y, branch i y = x := by
    rintro (s | ⟨i, w⟩)
    · exact ⟨i₀, .inl s, rfl⟩
    · exact ⟨i, .inr w, rfl⟩
  intro x y
  obtain ⟨i, x, rfl⟩ := hsurj x
  obtain ⟨j, y, rfl⟩ := hsurj y
  exact (hpath i x (.inl true)).trans (hpath j (.inl true) y)

/-- **The parallel law.** For connected networks glued at two terminals the reciprocals of the
effective resistances add. -/
theorem effRes_parallel [Nonempty ι] (hN : ∀ i, (N i).Connected) :
    ((parallel N).effRes (.inl true) (.inl false))⁻¹
      = ∑ i, ((N i).effRes (.inl true) (.inl false))⁻¹ := by
  have hne : (Sum.inl true : Bool ⊕ (Σ i, W i)) ≠ .inl false := by simp
  -- the unit-voltage potential of each branch
  have hex : ∀ i, ∃ φ : Bool ⊕ W i → K, φ (.inl true) = 1 ∧ φ (.inl false) = 0 ∧
      ∀ w, (N i).lap φ (.inr w) = 0 := by
    intro i
    have hL := (N i).liouville_of_connected (hN i)
    obtain ⟨φ, hφ⟩ := (N i).exists_unit_potential hL (.inl true) (.inl false)
    have hpos : 0 < φ (.inl true) - φ (.inl false) := by
      rw [← (N i).effRes_eq hL hφ]; exact (N i).effRes_pos hL (by simp)
    refine ⟨(φ (.inl true) - φ (.inl false))⁻¹ • (φ - fun _ => φ (.inl false)), ?_, ?_, ?_⟩
    · simp [inv_mul_cancel₀ hpos.ne']
    · simp
    · intro w
      rw [(N i).lap_smul, (N i).lap_sub, (N i).lap_const, hφ]
      simp [unitSrc]
  choose φ h1 h0 hh using hex
  set Φ : Bool ⊕ (Σ i, W i) → K :=
    Sum.elim (fun s => if s then 1 else 0) fun p => φ p.1 (.inr p.2) with hΦ
  have hr : ∀ i, Φ ∘ branch i = φ i := by
    intro i; funext x
    rcases x with s | w
    · cases s
      · simp [hΦ, branch, h0]
      · simp [hΦ, branch, h1]
    · rfl
  have hL := (parallel N).liouville_of_connected (parallel_connected N hN)
  rw [(parallel N).one_div_effRes hL hne (φ := Φ) (by simp [hΦ]) (by simp [hΦ]) ?_,
    parallel_lap_terminal]
  · refine sum_congr rfl fun i _ => ?_
    rw [hr, (N i).one_div_effRes ((N i).liouville_of_connected (hN i)) (by simp) (h1 i) (h0 i)]
    rintro (s | w) hs hs'
    · cases s
      · exact absurd rfl hs'
      · exact absurd rfl hs
    · exact hh i w
  · rintro (s | ⟨i, w⟩) hs hs'
    · cases s
      · exact absurd rfl hs'
      · exact absurd rfl hs
    · rw [parallel_lap_interior, hr]; exact hh i w

end Parallel

/-! ## Single resistors -/

/-- A single resistor of resistance `r` between two terminals. -/
def resistor (r : K) (hr : 0 ≤ r) : Network (Bool ⊕ Empty) K where
  c x y := if x = y then 0 else r⁻¹
  symm x y := by simp only [eq_comm]
  nonneg x y := by split_ifs; exacts [le_rfl, inv_nonneg.2 hr]

theorem resistor_connected {r : K} (hr : 0 < r) : (resistor r hr.le).Connected := by
  intro x y
  by_cases h : x = y
  · exact h ▸ .refl
  · exact .single (by simpa [Adj, resistor, h] using hr)

theorem effRes_resistor {r : K} (hr : 0 < r) :
    (resistor r hr.le).effRes (.inl true) (.inl false) = r := by
  have h := (resistor r hr.le).one_div_effRes
    ((resistor r hr.le).liouville_of_connected (resistor_connected hr))
    (a := .inl true) (b := .inl false) (by simp)
    (φ := fun x => if x = .inl true then 1 else 0) (by simp) (by simp)
    (by rintro (s | w) h1 h2
        · cases s
          · exact absurd rfl h2
          · exact absurd rfl h1
        · exact w.elim)
  have h' : (resistor r hr.le).lap (fun x => if x = .inl true then 1 else 0) (.inl true) = r⁻¹ := by
    simp [lap, resistor, Fintype.sum_sum_type]
  rw [h'] at h
  exact inv_injective h

/-- **Resistors in parallel**: `1 / R = ∑ 1 / r_i`. -/
theorem effRes_bundle {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι] (r : ι → K)
    (hr : ∀ i, 0 < r i) :
    ((parallel fun i => resistor (r i) (hr i).le).effRes (.inl true) (.inl false))⁻¹
      = ∑ i, (r i)⁻¹ := by
  rw [effRes_parallel _ fun i => resistor_connected (hr i)]
  exact sum_congr rfl fun i _ => by rw [effRes_resistor (hr i)]

/-- The chain `0 — 1 — ⋯ — n` with resistance `r i` between `i` and `i + 1`. -/
def chain (n : ℕ) (r : ℕ → K) (hr : ∀ i, 0 < r i) : Network (Fin (n + 1)) K where
  c x y := if (x : ℕ) + 1 = y then (r x)⁻¹ else if (y : ℕ) + 1 = x then (r y)⁻¹ else 0
  symm x y := by split_ifs <;> first | rfl | omega
  nonneg x y := by split_ifs <;> first | exact (inv_pos.2 (hr _)).le | exact le_rfl

/-- **Resistors in series**: `R = ∑ r_i`. -/
theorem effRes_chain (n : ℕ) (r : ℕ → K) (hr : ∀ i, 0 < r i) :
    (chain n r hr).effRes 0 (Fin.last n) = ∑ i ∈ range n, r i := by
  set N := chain n r hr
  have hadj : ∀ (x y : Fin (n + 1)), (x : ℕ) + 1 = y → N.Adj x y ∧ N.Adj y x := by
    intro x y h
    have h1 : N.Adj x y := by simpa [N, Adj, chain, h] using hr x
    exact ⟨h1, by unfold Adj; rw [N.symm]; exact h1⟩
  have h0 : ∀ (k : ℕ) (hk : k < n + 1), Relation.ReflTransGen N.Adj 0 ⟨k, hk⟩ ∧
      Relation.ReflTransGen N.Adj ⟨k, hk⟩ 0 := by
    intro k
    induction k with
    | zero => exact fun _ => ⟨.refl, .refl⟩
    | succ k ih =>
      intro hk
      have h := hadj ⟨k, by omega⟩ ⟨k + 1, hk⟩ rfl
      have i := ih (by omega)
      exact ⟨i.1.tail h.1, .head h.2 i.2⟩
  have hL := N.liouville_of_connected fun x y => (h0 x x.2).2.trans (h0 y y.2).1
  have key : ∀ (k : ℕ) (hk : k < n + 1), N.effRes 0 ⟨k, hk⟩ = ∑ i ∈ range k, r i := by
    intro k
    induction k with
    | zero => intro _; simpa using N.effRes_self hL 0
    | succ k ih =>
      intro hk
      have hk' : k < n + 1 := by omega
      have hedge : N.effRes ⟨k, hk'⟩ ⟨k + 1, hk⟩ = r k := by
        have hφ : N.lap (fun x => if (x : ℕ) ≤ k then r k else 0)
            = unitSrc ⟨k, hk'⟩ ⟨k + 1, hk⟩ := by
          funext x
          have hsupp : ∀ y : Fin (n + 1), N.c x y * ((if (x : ℕ) ≤ k then r k else 0)
              - if (y : ℕ) ≤ k then r k else 0)
              = (if x = ⟨k, hk'⟩ then if y = ⟨k + 1, hk⟩ then 1 else 0 else 0)
                - if x = ⟨k + 1, hk⟩ then if y = ⟨k, hk'⟩ then 1 else 0 else 0 := by
            intro y
            have hrk := inv_mul_cancel₀ (hr k).ne'
            simp only [N, chain, Fin.ext_iff]
            by_cases h1 : (x : ℕ) + 1 = y
            · rw [if_pos h1]
              by_cases hx : (x : ℕ) = k
              · rw [if_pos (by omega), if_neg (by omega), if_pos hx, if_pos (by omega),
                  if_neg (by omega), hx, sub_zero, sub_zero, hrk]
              · rw [if_neg hx, sub_eq_zero.2 (if_congr (by omega) rfl rfl), mul_zero]
                split_ifs <;> first | omega | simp
            · rw [if_neg h1]
              by_cases h2 : (y : ℕ) + 1 = x
              · rw [if_pos h2]
                by_cases hy : (y : ℕ) = k
                · rw [if_neg (by omega), if_pos (by omega), if_neg (by omega), if_pos (by omega),
                    if_pos (by omega), hy, zero_sub, zero_sub, mul_neg, hrk]
                · rw [sub_eq_zero.2 (if_congr (by omega) rfl rfl), mul_zero]
                  split_ifs <;> first | omega | simp
              · rw [if_neg h2, zero_mul]
                split_ifs <;> first | omega | simp
          simp only [lap, hsupp, sum_sub_distrib, unitSrc]
          congr 1 <;> split_ifs <;> simp
        rw [N.effRes_eq hL hφ]; simp
      rcases Nat.eq_zero_or_pos k with rfl | hpos
      · simpa using hedge
      · rw [N.effRes_series hL (a := 0) (b := ⟨k, hk'⟩) (d := ⟨k + 1, hk⟩)
          (univ.filter fun x => (x : ℕ) < k) (by simpa using hpos) (by simp) (by simp) ?_,
          ih hk', hedge, sum_range_succ]
        intro x hx y hy hyk
        have hx' : (x : ℕ) < k := by simpa using hx
        have hy' : k ≤ (y : ℕ) := by simpa using hy
        have hy'' : (y : ℕ) ≠ k := fun h => hyk (Fin.ext h)
        simp only [N, chain]
        rw [if_neg (by omega), if_neg (by omega)]
  exact key n (Nat.lt_succ_self n)

end Network

end MathlibExt.Electrical
