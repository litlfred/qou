import QOU.BringsSurface.ChevalleyWeilS5
import QOU.BringsSurface.S5MapLeastGenus

/-!
# `QOU.BringsSurface.S5GenusFourSignature` — genus 4 forces the signature `(0;2,4,5)`

Thread "Close remaining Bring surface gaps" (2026-12-14). Beans `qou-w8es` (gap G3) and
`qou-gu23`; parent `qou-qhcr`. Preregistration and literature:
`docs/audits/2026-12-14-s5-genus-four-signature.md`.

`S5MapLeastGenus.s5_free_hypermap_least_genus_four` proves `4 ≤ g` for every connected free
`S₅`-hypermap. This file is the **equality case**: what a hypermap with `g = 4` looks like.

* `signature_of_genus_four` (voltage hypermaps) and `free_hypermap_signature_of_genus_four`
  (free `S₅`-hypermaps, any number of dart orbits): the base is planar and the non-trivial local
  monodromies are exactly three elements of orders `2, 4, 5` with product one, generating `S₅`.
  This is the signature `(0;2,4,5)` of Broughton's genus-4 table, derived instead of assumed.
* `lefschetz_list`: parity forces the three to be a transposition, a 4-cycle and a 5-cycle, so the
  fixed-cell count `Σ fixCount` is the one `ChevalleyWeilS5` computes for its chosen vector.
* `lefschetz_eq_two_psi`: hence the cellular Lefschetz count `2 − Σ fixCount(g)` equals `2ψ(g)`
  for every `g ≠ 1`, where `ψ` is the character of `W ⊗ sgn` (norm one, irreducible).

So `ChevalleyWeilS5`'s hypothesis (a), the signature, is now a theorem for map surfaces of genus 4.
Not proved here: that the Lefschetz count is the trace of `g` on `H¹` of a general hypermap
(cellular homology is in Lean for Bring's regular map only, `BringH1Standard`), and the analytic
route from a Riemann surface to a hypermap (backup, `qou-gu23`).

No `sorry`, no axiom, no `native_decide`. No measured value enters.

Ref: [broughton1991] (genus-4 signatures), [chevalley-weil1934], [hatcher2002] Thm 2C.3.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.S5GenusFourSignature

open Equiv MulAction VoltageGraph VoltageLift CombinatorialMapQuotient VoltageGraph.Recover
open Hypermap (numCycles numComp compRel euler)
open QOU.BringsSurface.S5HypermapGenus QOU.BringsSurface.S5EuclideanList
open QOU.BringsSurface.IrreducibleH1ForcesGenusFour
open QOU.BringsSurface.ChevalleyWeilS5 (fixCount psi c1 c2 c3 cwTrace cwTrace_eq)
open QOU.BringsSurface.S5MapLeastGenus

local notation "S5" => Perm (Fin 5)

/-! ## 1. Arithmetic: the orders of a genus-4 signature -/

/-- The only order pattern with `Σ (120 − 120/m) = 246` (genus 4 over a sphere) is `{2,4,5}`. -/
theorem orders_genus_four (O : List ℕ) (hO : ∀ m ∈ O, 2 ≤ m ∧ m ≤ 6)
    (hs : (O.map (fun m => 120 - 120 / m)).sum = 246) : O.Perm [2, 4, 5] := by
  rw [sum_counts O hO] at hs
  have hb : ∀ m ∈ ([2, 4, 5] : List ℕ), 2 ≤ m ∧ m ≤ 6 := by decide
  exact perm_of_counts O _ hO hb (by simp; omega) (by simp; omega) (by simp; omega)
    (by simp; omega) (by simp; omega)

/-- A sum of `S₅` branch contributions is `0` or at least `60`. -/
theorem branch_sum_zero_or_ge (ts : List ℕ) (h : ∀ t ∈ ts, S5Branch t) :
    ts.sum = 0 ∨ 60 ≤ ts.sum := by
  induction ts with
  | nil => simp
  | cons t ts ih =>
    have ht := h t (by simp)
    have := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    unfold S5Branch at ht
    simp only [List.sum_cons]
    omega

/-! ## 2. Genus 4 forces the signature `(0;2,4,5)` -/

section Voltage

variable {E : Type*} [Fintype E] [DecidableEq E]

omit [DecidableEq E] in
theorem branches_s5 (s : Sys S5 E) : ∀ t ∈ s.branches, S5Branch t := by
  intro t ht
  simp only [Sys.branches, List.mem_append, Sys.branch, List.mem_map] at ht
  rcases ht with ((⟨q, -, rfl⟩ | ⟨q, -, rfl⟩) | ⟨q, -, rfl⟩) <;> rw [card_s5] <;>
    exact s5Branch_of _

/-- **Equality case of the least genus, voltage form.** A connected `S₅`-voltage hypermap with
connected lift of genus 4 has a planar base, and its non-trivial local monodromies form a
product-one generating list of `S₅` with orders `{2, 4, 5}`. -/
theorem signature_of_genus_four (s : Sys S5 E) (e₀ : E)
    (hconn : numComp s.σ s.τ = 1) (hliftc : numComp (s.lift .P) (s.lift .T) = 1)
    (hg : numCycles (s.lift .P) + numCycles (s.lift .T) + numCycles (s.lift .P * s.lift .T) +
      2 * 4 = Nat.card (Lift S5 E) + 2) :
    ∃ V : List S5, V.prod = 1 ∧ Subgroup.closure {x | x ∈ V} = ⊤ ∧
      (V.map orderOf).Perm [2, 4, 5] := by
  obtain ⟨h, hh⟩ := euler s.σ s.τ
  rw [hconn] at hh
  have hrh := s.rh 4 h hg hh
  rw [card_s5] at hrh
  have h0 : h = 0 := by
    rcases branch_sum_zero_or_ge s.branches (branches_s5 s) with hz | hz <;> omega
  subst h0
  have hG0 : s.G0 := by unfold Sys.G0; rw [hconn]; omega
  have hsum : s.branches.sum = 246 := by omega
  obtain ⟨L, -, hcov, hprod, hhol⟩ := s.genus0_product_one hG0 e₀
  have hLs := s.sum_list_eq_branches e₀ (comp_all s hconn e₀) L hcov
  rw [card_s5, hsum] at hLs
  have hV : ((L.map s.val).map (fun x => 120 - 120 / orderOf x)).sum = 246 := by
    rw [List.map_map]; exact hLs
  have htop : Subgroup.closure {g | g ∈ L.map s.val} = ⊤ := by
    rw [← s.hol_eq_top e₀ hliftc, hhol]
    congr 1; ext g; simp
  rw [sum_filter_ne_one] at hV
  refine ⟨(L.map s.val).filter (· ≠ 1), by rw [prod_filter_ne_one]; exact hprod,
    by rw [closure_filter_ne_one]; exact htop, orders_genus_four _ ?_ hV⟩
  intro m hm
  simp only [List.mem_map, List.mem_filter] at hm
  obtain ⟨x, ⟨_, hx⟩, rfl⟩ := hm
  have hx1 : x ≠ 1 := by simpa using hx
  have hpos := orderOf_pos x
  have hne : orderOf x ≠ 1 := fun h => hx1 (orderOf_eq_one_iff.1 h)
  exact ⟨by omega, orderOf_le_six x⟩

end Voltage

universe u

/-- **Equality case of the least genus for free `S₅`-hypermaps**, any number of dart orbits.
A connected free `S₅`-hypermap of genus 4 has signature `(0;2,4,5)`: its quotient carries a
product-one generating list of `S₅` with orders `{2, 4, 5}` (the non-trivial monodromies). -/
theorem free_hypermap_signature_of_genus_four {D : Type u} [Fintype D] [DecidableEq D]
    [MulAction S5 D] (hfree : IsFree S5 D) {σ τ : Perm D} (hσ : Equivariant σ S5)
    (hτ : Equivariant τ S5) (hconn : numComp σ τ = 1)
    (hg : numCycles σ + numCycles τ + numCycles (σ * τ) + 2 * 4 = Nat.card D + 2) :
    ∃ V : List S5, V.prod = 1 ∧ Subgroup.closure {x | x ∈ V} = ⊤ ∧
      (V.map orderOf).Perm [2, 4, 5] := by
  let E := orbitRel.Quotient S5 D
  -- decidable orbit relation, constructively: `S₅` is finite and `D` has decidable equality
  letI : Setoid D := orbitRel S5 D
  letI hdec : ∀ x y : D, Decidable (x ≈ y) := fun x y =>
    decidable_of_iff (∃ g : S5, g • y = x) (by
      show _ ↔ orbitRel S5 D x y
      rw [orbitRel_apply, mem_orbit_iff])
  letI : DecidableEq E := @Quotient.decidableEq D (orbitRel S5 D) hdec
  letI : Fintype E := @Quotient.fintype D _ (orbitRel S5 D) hdec
  let s : Sys S5 E := ⟨quotPerm hσ, quotPerm hτ, voltage σ, voltage τ⟩
  let e := toLiftEquiv hfree
  have hlift : ∀ (π : Perm D) (hπ : Equivariant π S5),
      liftPerm (quotPerm hπ) (voltage π) = e.permCongr π := by
    intro π hπ
    ext1 x
    rw [Equiv.permCongr_apply, toLiftEquiv_perm hfree hπ, Equiv.apply_symm_apply]
  have hP : s.lift .P = e.permCongr σ := hlift σ hσ
  have hT : s.lift .T = e.permCongr τ := hlift τ hτ
  have hliftc : numComp (s.lift .P) (s.lift .T) = 1 := by
    rw [hP, hT, numComp_permCongr]; exact hconn
  have hg' : numCycles (s.lift .P) + numCycles (s.lift .T) +
      numCycles (s.lift .P * s.lift .T) + 2 * 4 = Nat.card (Lift S5 E) + 2 := by
    rw [hP, hT, ← S5MapLeastGenus.permCongr_mul, numCycles_permCongr, numCycles_permCongr, numCycles_permCongr,
      ← Nat.card_congr e]
    exact hg
  have hne : Nonempty D := by
    by_contra h
    rw [not_nonempty_iff] at h
    have : numComp σ τ = 0 := by
      unfold numComp
      exact Nat.card_of_isEmpty
    omega
  obtain ⟨d⟩ := hne
  let e₀ : E := Quotient.mk'' d
  have hall : ∀ x y : E, s.comp x y := by
    intro x y
    have hc : compRel (s.lift .P) (s.lift .T) (sheet 1 y) (sheet 1 x) := by
      have h1 : ∀ z : Lift S5 E, compRel (s.lift .P) (s.lift .T) z (sheet 1 x) := by
        intro z
        have hz : Nat.card (Quotient (compRel (s.lift .P) (s.lift .T))) = 1 := hliftc
        obtain ⟨c, hcu⟩ := Nat.card_eq_one_iff_exists.mp hz
        exact Quotient.exact ((hcu (Quotient.mk _ z)).trans
          (hcu (Quotient.mk _ (sheet 1 x))).symm)
      exact h1 _
    rw [compRel, orbitRel_apply, mem_orbit_iff] at hc
    obtain ⟨γ, hγ⟩ := hc
    have hr : Reach s.H (sheet 1 x) (sheet 1 y) := ⟨γ, γ.2, hγ⟩
    exact s.comp_of_reach hr
  have hbase : numComp s.σ s.τ = 1 := by
    unfold numComp
    refine Nat.card_eq_one_iff_exists.mpr ⟨Quotient.mk _ e₀, fun q => ?_⟩
    induction q using Quotient.inductionOn with
    | h x => exact Quotient.sound (hall x e₀)
  exact signature_of_genus_four s e₀ hbase hliftc hg'

/-! ## 3. Parity fixes the classes; the fixed-cell count is the Chevalley–Weil one -/

/-- The fixed-point count over a branch value depends on the branch generator only up to
conjugacy. -/
theorem fixCount_conj_c (c : S5) (m : ℕ) (g y : S5) :
    fixCount (y * c * y⁻¹) m g = fixCount c m g := by
  unfold fixCount
  congr 1
  refine Finset.card_equiv (Equiv.mulRight y) fun h => ?_
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Equiv.coe_mulRight, conj_pow]
  constructor
  · rintro ⟨k, hk⟩
    refine ⟨k, ?_⟩
    calc c ^ (k : ℕ) = y⁻¹ * (y * c ^ (k : ℕ) * y⁻¹) * y := by group
      _ = (h * y)⁻¹ * g * (h * y) := by rw [hk]; group
  · rintro ⟨k, hk⟩
    refine ⟨k, ?_⟩
    rw [hk]; group

theorem fixCount_of_cycleType {r x : S5} (h : r.cycleType = x.cycleType) (m : ℕ) (g : S5) :
    fixCount x m g = fixCount r m g := by
  obtain ⟨y, hy⟩ := isConj_iff.mp (Perm.isConj_iff_cycleType_eq.mpr h)
  rw [← hy, fixCount_conj_c]

set_option maxRecDepth 100000 in
theorem cycleType_four : ∀ x : S5, x ^ 4 = 1 → x ^ 2 ≠ 1 → x.cycleType = {4} := by decide

set_option maxRecDepth 100000 in
theorem cycleType_five : ∀ x : S5, x ^ 5 = 1 → x ≠ 1 → x.cycleType = {5} := by decide

set_option maxRecDepth 100000 in
theorem cycleType_two :
    ∀ x : S5, x ^ 2 = 1 → x ≠ 1 → Perm.sign x = -1 → x.cycleType = {2} := by decide

set_option maxRecDepth 100000 in
theorem sign_four : ∀ x : S5, x ^ 4 = 1 → x ^ 2 ≠ 1 → Perm.sign x = -1 := by decide

set_option maxRecDepth 100000 in
theorem sign_five : ∀ x : S5, x ^ 5 = 1 → Perm.sign x = 1 := by decide

theorem c1_ct : c1.cycleType = {2} := by decide
theorem c2_ct : c2.cycleType = {4} := by decide
theorem c3_ct : c3.cycleType = {5} := by decide

theorem pow_ne_of_orderOf {x : S5} {n k : ℕ} (h : orderOf x = n) (hk : ¬ n ∣ k) :
    x ^ k ≠ 1 := fun hx => hk (h ▸ orderOf_dvd_of_pow_eq_one hx)

/-- **Three branch generators of orders 2, 4, 5 with product one** are, up to conjugacy, a
transposition, a 4-cycle and a 5-cycle, so their fixed-cell counts are the Chevalley–Weil ones. -/
theorem fixCount_three {t f v : S5} (ht : orderOf t = 2) (hf : orderOf f = 4) (hv : orderOf v = 5)
    (hs : Perm.sign t * Perm.sign f * Perm.sign v = 1) (g : S5) :
    fixCount t 2 g + fixCount f 4 g + fixCount v 5 g =
      fixCount c1 2 g + fixCount c2 4 g + fixCount c3 5 g := by
  have ht2 : t ^ 2 = 1 := by rw [← ht]; exact pow_orderOf_eq_one t
  have hf4 : f ^ 4 = 1 := by rw [← hf]; exact pow_orderOf_eq_one f
  have hv5 : v ^ 5 = 1 := by
    have := pow_orderOf_eq_one v; rwa [hv] at this
  have ht1 : t ≠ 1 := by simpa using pow_ne_of_orderOf (k := 1) ht (by decide)
  have hv1 : v ≠ 1 := by simpa using pow_ne_of_orderOf (k := 1) hv (by decide)
  have hf2 : f ^ 2 ≠ 1 := pow_ne_of_orderOf hf (by decide)
  have hst : Perm.sign t = -1 := by
    rw [sign_four f hf4 hf2, sign_five v hv5] at hs
    rcases Int.units_eq_one_or (Perm.sign t) with h | h
    · rw [h] at hs; exact absurd hs (by decide)
    · exact h
  rw [fixCount_of_cycleType (r := c1) (c1_ct.trans (cycleType_two t ht2 ht1 hst).symm),
    fixCount_of_cycleType (r := c2) (c2_ct.trans (cycleType_four f hf4 hf2).symm),
    fixCount_of_cycleType (r := c3) (c3_ct.trans (cycleType_five v hv5 hv1).symm)]

/-- **List form.** For a product-one list with orders `{2, 4, 5}`, the total fixed-cell count of
`g` is the Chevalley–Weil count. -/
theorem lefschetz_list (V : List S5) (hp : V.prod = 1) (ho : (V.map orderOf).Perm [2, 4, 5])
    (g : S5) :
    (V.map fun x => fixCount x (orderOf x) g).sum =
      fixCount c1 2 g + fixCount c2 4 g + fixCount c3 5 g := by
  have hl := ho.length_eq
  simp only [List.length_map, List.length_cons, List.length_nil] at hl
  match V, hl with
  | [a, b, c], _ =>
    have hs := ho.sum_eq
    have hma := ho.mem_iff.1 (show orderOf a ∈ [a, b, c].map orderOf by simp)
    have hmb := ho.mem_iff.1 (show orderOf b ∈ [a, b, c].map orderOf by simp)
    have hmc := ho.mem_iff.1 (show orderOf c ∈ [a, b, c].map orderOf by simp)
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons,
      List.not_mem_nil, or_false] at hs hma hmb hmc
    have hp0 : a * b * c = 1 := by simpa [mul_assoc] using hp
    have hsg : Perm.sign a * Perm.sign b * Perm.sign c = 1 := by
      rw [← Perm.sign_mul, ← Perm.sign_mul, hp0, Perm.sign_one]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    rcases hma with ha | ha | ha <;> rcases hmb with hb | hb | hb <;>
      rcases hmc with hc | hc | hc <;> (try omega) <;> rw [ha, hb, hc]
    · have := fixCount_three ha hb hc hsg g; omega
    · have := fixCount_three ha hc hb (by simpa [mul_comm, mul_left_comm, mul_assoc] using hsg) g
      omega
    · have := fixCount_three hb ha hc (by simpa [mul_comm, mul_left_comm, mul_assoc] using hsg) g
      omega
    · have := fixCount_three hc ha hb (by simpa [mul_comm, mul_left_comm, mul_assoc] using hsg) g
      omega
    · have := fixCount_three hb hc ha (by simpa [mul_comm, mul_left_comm, mul_assoc] using hsg) g
      omega
    · have := fixCount_three hc hb ha (by simpa [mul_comm, mul_left_comm, mul_assoc] using hsg) g
      omega

/-- **The `H¹` character of a genus-4 signature.** For every `g ≠ 1`, the cellular Lefschetz
count `2 − Σ fixCount(g)` of the branch data equals `2ψ(g)`, `ψ` the character of `W ⊗ sgn`. -/
theorem lefschetz_eq_two_psi (V : List S5) (hp : V.prod = 1)
    (ho : (V.map orderOf).Perm [2, 4, 5]) (g : S5) (hg : g ≠ 1) :
    (2 : ℤ) - (((V.map fun x => fixCount x (orderOf x) g).sum : ℕ) : ℤ) = 2 * psi g := by
  have h := cwTrace_eq g
  unfold cwTrace at h
  rw [if_neg hg] at h
  rw [lefschetz_list V hp ho g]
  exact h

/-! ## 4. Capstone -/

/-- **Genus 4 on a free `S₅`-hypermap gives the Chevalley–Weil character.** A connected free
`S₅`-hypermap of genus 4 has branch data `V` (product one, generating, orders `{2,4,5}`) whose
cellular Lefschetz count is `2ψ` off the identity, and `ψ` has norm one. -/
theorem free_hypermap_genus_four_character {D : Type u} [Fintype D] [DecidableEq D]
    [MulAction S5 D] (hfree : IsFree S5 D) {σ τ : Perm D} (hσ : Equivariant σ S5)
    (hτ : Equivariant τ S5) (hconn : numComp σ τ = 1)
    (hg : numCycles σ + numCycles τ + numCycles (σ * τ) + 2 * 4 = Nat.card D + 2) :
    ∃ V : List S5, V.prod = 1 ∧ Subgroup.closure {x | x ∈ V} = ⊤ ∧
      (V.map orderOf).Perm [2, 4, 5] ∧
      (∀ g : S5, g ≠ 1 →
        (2 : ℤ) - (((V.map fun x => fixCount x (orderOf x) g).sum : ℕ) : ℤ) = 2 * psi g) ∧
      ∑ g : S5, psi g ^ 2 = 120 := by
  obtain ⟨V, hp, htop, ho⟩ := free_hypermap_signature_of_genus_four hfree hσ hτ hconn hg
  exact ⟨V, hp, htop, ho, fun g hg => lefschetz_eq_two_psi V hp ho g hg,
    QOU.BringsSurface.ChevalleyWeilS5.psi_norm⟩

end QOU.BringsSurface.S5GenusFourSignature
