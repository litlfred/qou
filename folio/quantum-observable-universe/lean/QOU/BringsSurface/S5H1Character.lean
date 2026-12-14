import QOU.BringsSurface.HypermapCochainTrace
import QOU.BringsSurface.S5GenusFourSignature

/-!
# `QOU.BringsSurface.S5H1Character` — the character of `H¹` of a genus-4 `S₅`-hypermap

Thread "Close remaining Bring surface gaps" (2026-12-14), bean `qou-w8es` (gap G3); parent
`qou-qhcr`. Stage S4 of the preregistered H¹ bridge, Addendum 1 of
`docs/audits/2026-12-14-s5-genus-four-signature.md`.

`HypermapCochainTrace.trace_H1` gives, for a symmetry `h` of a connected hypermap,
`tr(h | H¹) = 2 − (fixed black + white + face cells) + (fixed darts)`. This file counts the fixed
cells of `g ∈ S₅` on a free `S₅`-hypermap and closes the bridge:

* `sameCycle_lift_iff`: two sheets `(a, e)`, `(b, e)` of a voltage lift lie on one lifted cycle iff
  `a⁻¹ b` is a power of the local monodromy `m` at `e`.
* `card_fixedOver_mul`, `card_fixedOver_eq_fc`: over a base cycle with monodromy `m`, the lifted
  cycles fixed by `g` number `#{a : a⁻¹ g a ∈ ⟨m⟩} / ord m`, i.e. `fixCount m (ord m) g`.
* `sum_list_fc`: the product-one list of `genus0_product_one` meets every base cell once, so the
  total is the sum of `fixCount` over the branch data.
* `free_hypermap_H1_character` (capstone): for a connected free `S₅`-hypermap of genus 4,
  `tr(g | H¹(−; ℚ)) = 2ψ(g)` for **every** `g ∈ S₅`, `ψ` the character of `W ⊗ sgn`. At `g = 1`
  this is `dim H¹ = 8`.

With `ψ` of norm one (`ChevalleyWeilS5.psi_norm`), the `H¹` character is twice an irreducible
character: the Chevalley–Weil decomposition `H¹ ≅ 2·(W ⊗ sgn)`, derived for map surfaces.

No `sorry`, no axiom, no `native_decide`, no `classical`. No measured value enters.

Ref: [hatcher2002] Thm 2C.3 (Lefschetz/Hopf trace), [chevalley-weil1934], [broughton1991].
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.BringsSurface.S5H1Character

open Equiv Function VoltageGraph VoltageLift
open QOU.BringsSurface.HypermapCochainTrace

/-! ## 1. Lifted cycles over one base cycle -/

section Walk

variable {G E : Type*} [Group G] (p : Perm E) (ν : E → G)

theorem walk_period_mul (e : E) (n : ℕ) :
    walk p ν (minimalPeriod p e * n) e = mon p ν e ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hfix : (p ^ (minimalPeriod p e * n)) e = e := by
      rw [pow_mul]; exact Perm.pow_apply_eq_self_of_apply_eq_self (pow_period_apply p e) n
    rw [Nat.mul_succ, walk_add, ih, hfix, pow_succ]
    rfl

theorem liftPerm_pow_period_mul (a : G) (e : E) (n : ℕ) :
    ((liftPerm p ν) ^ (minimalPeriod p e * n)) ((a, e) : Lift G E) =
      ((a * mon p ν e ^ n : G), e) := by
  rw [liftPerm_pow_apply]
  refine Lift.ext' ?_ ?_
  · change a * walk p ν _ e = _; rw [walk_period_mul]
  · change (p ^ (minimalPeriod p e * n)) e = e
    rw [pow_mul]; exact Perm.pow_apply_eq_self_of_apply_eq_self (pow_period_apply p e) n

end Walk

section Count

variable {G E : Type*} [Group G] [Fintype G] [DecidableEq G] [Fintype E] [DecidableEq E]
variable (p : Perm E) (ν : E → G)

/-- **Two sheets over one dart lie on the same lifted cycle iff they differ by a power of the
local monodromy.** -/
theorem sameCycle_lift_iff (a b : G) (e : E) :
    (liftPerm p ν).SameCycle ((a, e) : Lift G E) ((b, e) : Lift G E) ↔
      a⁻¹ * b ∈ Subgroup.zpowers (mon p ν e) := by
  constructor
  · intro h
    obtain ⟨i, -, hi⟩ := h.exists_pow_eq'
    rw [liftPerm_pow_apply] at hi
    have h1 : a * walk p ν i e = b := congrArg Prod.fst hi
    have h2 : (p ^ i) e = e := congrArg Prod.snd hi
    have hper : IsPeriodicPt p i e := by
      unfold IsPeriodicPt IsFixedPt; rw [Perm.iterate_eq_pow]; exact h2
    obtain ⟨n, rfl⟩ := hper.minimalPeriod_dvd
    rw [walk_period_mul] at h1
    rw [← h1, inv_mul_cancel_left]
    exact Subgroup.npow_mem_zpowers _ n
  · intro h
    rw [← mem_powers_iff_mem_zpowers] at h
    obtain ⟨n, hn⟩ := h
    refine ⟨((minimalPeriod p e * n : ℕ) : ℤ), ?_⟩
    rw [zpow_natCast, liftPerm_pow_period_mul]
    simp only at hn
    exact Lift.ext' (by change a * _ = b; rw [hn, mul_inv_cancel_left]) rfl

/-- The powers of `m` below its order: the cyclic group `⟨m⟩` as a finset. -/
noncomputable def Zf (m : G) : Finset G := (Finset.range (orderOf m)).image (m ^ ·)

theorem mem_Zf {m y : G} : y ∈ Zf m ↔ y ∈ Subgroup.zpowers m := by
  rw [Zf, mem_zpowers_iff_mem_range_orderOf]

theorem card_Zf (m : G) : (Zf m).card = orderOf m := by
  rw [Zf, Finset.card_image_of_injOn, Finset.card_range]
  intro i hi j hj hij
  exact pow_injOn_Iio_orderOf (by simpa using hi) (by simpa using hj) hij

/-- Left multiplication commutes with a lifted permutation. -/
theorem commute_lift (g : G) :
    Commute (MulAction.toPerm g : Perm (Lift G E)) (liftPerm p ν) :=
  Equiv.ext fun x => (liftPerm_equivariant p ν g x).symm

theorem sameCycle_snd {x y : Lift G E} (h : (liftPerm p ν).SameCycle x y) :
    p.SameCycle x.2 y.2 := by
  obtain ⟨i, -, hi⟩ := h.exists_pow_eq'
  exact ⟨i, by rw [zpow_natCast, ← hi, liftPerm_pow_apply]⟩

/-- The base cycle under a lifted cycle. -/
def proj : Cyc (liftPerm p ν) → Cyc p :=
  Quotient.map (fun x => x.2) (fun _ _ h => sameCycle_snd p ν h)

theorem proj_cyc (x : Lift G E) : proj p ν (cyc _ x) = cyc p x.2 := rfl

theorem cyc_lift_eq_iff (a b : G) (e : E) :
    cyc (liftPerm p ν) ((a, e) : Lift G E) = cyc _ ((b, e) : Lift G E) ↔
      a⁻¹ * b ∈ Subgroup.zpowers (mon p ν e) :=
  Quotient.eq.trans (sameCycle_lift_iff p ν a b e)

/-- **A lifted cycle is fixed by `g` iff `g` is conjugate into the local monodromy.** -/
theorem fixed_iff (g a : G) (e : E) :
    cycPerm _ _ (commute_lift p ν g) (cyc (liftPerm p ν) ((a, e) : Lift G E)) =
        cyc _ ((a, e) : Lift G E) ↔ a⁻¹ * g * a ∈ Subgroup.zpowers (mon p ν e) := by
  rw [cycPerm_cyc]
  change cyc _ ((g * a, e) : Lift G E) = _ ↔ _
  rw [cyc_lift_eq_iff, ← Subgroup.inv_mem_iff]
  simp [mul_assoc]

/-- The fixed lifted cycles over the base cycle of `e`. -/
def fixedOver (g : G) (e : E) : Finset (Cyc (liftPerm p ν)) :=
  Finset.univ.filter fun C => cycPerm _ _ (commute_lift p ν g) C = C ∧ proj p ν C = cyc p e

/-- **Counting the fixed lifted cycles over one base cycle.** Each lifted cycle over the cycle of
`e` meets the fibre over `e` in a coset `a⟨m⟩` of the local monodromy `m`, and is fixed by `g`
iff `a⁻¹ g a ∈ ⟨m⟩`. -/
theorem card_fixedOver_mul (g : G) (e : E) :
    (fixedOver p ν g e).card * orderOf (mon p ν e) =
      (Finset.univ.filter fun a : G => a⁻¹ * g * a ∈ Zf (mon p ν e)).card := by
  set m := mon p ν e
  set S := Finset.univ.filter fun a : G => a⁻¹ * g * a ∈ Zf m
  let f : G → Cyc (liftPerm p ν) := fun a => cyc _ ((a, e) : Lift G E)
  have hmaps : ∀ a ∈ S, f a ∈ fixedOver p ν g e := by
    intro a ha
    simp only [S, Finset.mem_filter, Finset.mem_univ, true_and, mem_Zf] at ha
    simp only [fixedOver, Finset.mem_filter, Finset.mem_univ, true_and, f]
    exact ⟨(fixed_iff p ν g a e).2 ha, rfl⟩
  rw [Finset.card_eq_sum_card_fiberwise hmaps, Finset.sum_const_nat]
  intro C hC
  simp only [fixedOver, Finset.mem_filter, Finset.mem_univ, true_and] at hC
  obtain ⟨hfix, hproj⟩ := hC
  induction C using Quotient.inductionOn with
  | h x =>
  obtain ⟨b, e'⟩ := x
  have hsc : p.SameCycle e' e := Quotient.eq.1 hproj
  obtain ⟨k, -, hk⟩ := hsc.exists_pow_eq'
  set b' := b * walk p ν k e'
  have hC : (Quotient.mk _ ((b, e') : Lift G E) : Cyc (liftPerm p ν)) =
      cyc _ ((b', e) : Lift G E) := by
    refine Quotient.sound ⟨(k : ℤ), ?_⟩
    rw [zpow_natCast, liftPerm_pow_apply]
    exact Lift.ext' rfl hk
  rw [hC] at hfix ⊢
  have hfib : S.filter (fun a => f a = cyc _ ((b', e) : Lift G E)) =
      Finset.univ.filter fun a => b'⁻¹ * a ∈ Zf m := by
    ext a
    simp only [S, f, Finset.mem_filter, Finset.mem_univ, true_and, mem_Zf]
    constructor
    · rintro ⟨-, h⟩
      rw [cyc_lift_eq_iff] at h
      rw [← inv_inv (b'⁻¹ * a)]
      simpa using Subgroup.inv_mem _ h
    · intro h
      have h' : cyc (liftPerm p ν) ((a, e) : Lift G E) = cyc _ ((b', e) : Lift G E) := by
        rw [cyc_lift_eq_iff]
        rw [← inv_inv (a⁻¹ * b')]
        simpa using Subgroup.inv_mem _ h
      refine ⟨?_, h'⟩
      rw [← fixed_iff, h']
      exact hfix
  rw [hfib, ← card_Zf]
  exact Finset.card_equiv (Equiv.mulLeft b'⁻¹) fun a => by simp

/-- **All fixed lifted cycles, summed over the base cycles.** -/
theorem card_fixed_eq_sum (g : G) :
    (Finset.univ.filter fun C : Cyc (liftPerm p ν) => cycPerm _ _ (commute_lift p ν g) C = C).card =
      ∑ B : Cyc p, (fixedOver p ν g B.out).card := by
  rw [Finset.card_eq_sum_card_fiberwise (f := proj p ν) (t := Finset.univ)
    (fun _ _ => Finset.mem_univ _)]
  refine Finset.sum_congr rfl fun B _ => ?_
  congr 1
  ext C
  simp only [fixedOver, Finset.mem_filter, Finset.mem_univ, true_and]
  have hB : cyc p B.out = B := Quotient.out_eq B
  rw [hB]

end Count

/-! ## 2. The `S₅` count: fixed cells over a branch value are `fixCount` -/

local notation "S5" => Perm (Fin 5)

open QOU.BringsSurface.ChevalleyWeilS5 (fixCount psi psi_one)
open QOU.BringsSurface.S5GenusFourSignature (fixCount_conj_c)

/-- Fixed points of `g` over a branch value whose generator is `c`. -/
noncomputable def fc (g c : S5) : ℕ := fixCount c (orderOf c) g

theorem fc_eq_div (g c : S5) :
    fc g c = (Finset.univ.filter fun a : S5 => a⁻¹ * g * a ∈ Zf c).card / orderOf c := by
  unfold fc fixCount
  congr 2
  ext a
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Zf, Finset.mem_image,
    Finset.mem_range]
  constructor
  · rintro ⟨⟨k, hk⟩, h⟩; exact ⟨k, hk, h⟩
  · rintro ⟨k, hk, h⟩; exact ⟨⟨k, hk⟩, h⟩

theorem fc_conj (g c y : S5) : fc g (y * c * y⁻¹) = fc g c := by
  have ho : orderOf (y * c * y⁻¹) = orderOf c := by
    simpa using orderOf_inv_mul_mul y⁻¹ c
  unfold fc
  rw [ho, fixCount_conj_c]

theorem fc_conj' (g c y : S5) : fc g (y⁻¹ * c * y) = fc g c := by
  simpa using fc_conj g c y⁻¹

theorem fc_inv (g c : S5) : fc g c⁻¹ = fc g c := by
  rw [fc_eq_div, fc_eq_div, orderOf_inv]
  congr 2
  ext a
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, mem_Zf, Subgroup.zpowers_inv]

theorem fc_one (g : S5) (hg : g ≠ 1) : fc g 1 = 0 := by
  rw [fc_eq_div, orderOf_one, Nat.div_one, Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  intro a _ h
  rw [mem_Zf, Subgroup.zpowers_one_eq_bot, Subgroup.mem_bot] at h
  apply hg
  have : a * (a⁻¹ * g * a) * a⁻¹ = g := by group
  rw [← this, h]; group

variable {E : Type*} [Fintype E] [DecidableEq E]

/-- **Per base cycle, the fixed lifted cycles number `fixCount` of the local monodromy.** -/
theorem card_fixedOver_eq_fc (p : Perm E) (ν : E → S5) (g : S5) (e : E) :
    (fixedOver p ν g e).card = fc g (mon p ν e) := by
  rw [fc_eq_div]
  exact Nat.eq_div_of_mul_eq_left (orderOf_pos _).ne' (card_fixedOver_mul p ν g e)

theorem fc_mon_sameCycle (p : Perm E) (ν : E → S5) (g : S5) {x y : E} (h : p.SameCycle x y) :
    fc g (mon p ν x) = fc g (mon p ν y) :=
  VoltageGraph.eq_of_sameCycle_of_invariant (fun e => fc g (mon p ν e))
    (fun e => by simp only; rw [mon_apply, fc_conj']) h

theorem fc_val (s : Sys S5 E) (g : S5) (q : Tag × Lift S5 E) :
    fc g (s.val q) = fc g (mon (s.base q.1) (s.vol q.1) q.2.2) := by
  obtain ⟨j, x⟩ := q
  cases j
  · rw [Sys.val_P]; exact fc_conj g _ x.1
  · rw [Sys.val_T]; exact fc_conj g _ x.1
  · rw [Sys.val_M, fc_inv]; exact fc_conj g _ x.1

/-- `decide` with whatever instance the term carries. -/
theorem decide_iff' {p : Prop} (i : Decidable p) : @decide p i = true ↔ p := @decide_eq_true_iff p i

theorem hit_eq_true (s : Sys S5 E) (j : Tag) (e : E) (q : Tag × Lift S5 E) :
    s.hit j e q = true ↔ q.1 = j ∧ (s.base j).SameCycle q.2.2 e := by
  exact decide_iff' _

/-- **The product-one list sees every fixed cell once.** Summing `fixCount` of the list's values
gives the sum over all base cells of `fixCount` of their local monodromies. -/
theorem sum_list_fc (s : Sys S5 E) (e₀ : E) (hconn : ∀ e, s.comp e₀ e)
    (L : List (Tag × Lift S5 E)) (hcov : ∀ j e, s.comp e₀ e → L.countP (s.hit j e) = 1)
    (g : S5) :
    (L.map (fun q => fc g (s.val q))).sum =
      ∑ j : Tag, ∑ B : Cyc (s.base j), fc g (mon (s.base j) (s.vol j) B.out) := by
  set F := fun q : Tag × Lift S5 E => fc g (s.val q)
  have hj : ∀ j : Tag, ((L.filter (fun q => q.1 = j)).map F).sum =
      ∑ B : Cyc (s.base j), fc g (mon (s.base j) (s.vol j) B.out) := by
    intro j
    rw [list_sum_fiberwise _ (fun q => cyc (s.base j) q.2.2)]
    refine Finset.sum_congr rfl fun c _ => ?_
    induction c using Quotient.inductionOn with
    | h e =>
    have hfil : (L.filter (fun q => q.1 = j)).filter
        (fun q => cyc (s.base j) q.2.2 = Quotient.mk _ e) = L.filter (s.hit j e) := by
      rw [List.filter_filter]
      apply List.filter_congr
      intro q _
      rw [Bool.eq_iff_iff, Bool.and_eq_true, decide_eq_true_eq, decide_eq_true_eq, hit_eq_true]
      constructor
      · rintro ⟨h1, h2⟩; exact ⟨h2, Quotient.exact h1⟩
      · rintro ⟨h2, h1⟩; exact ⟨Quotient.sound h1, h2⟩
    rw [hfil]
    have hc := hcov j e (hconn e)
    rw [List.countP_eq_length_filter] at hc
    obtain ⟨q₀, hq₀⟩ := List.length_eq_one_iff.1 hc
    have hmem : q₀ ∈ L.filter (s.hit j e) := by rw [hq₀]; simp
    have hhit := (List.mem_filter.1 hmem).2
    rw [hit_eq_true] at hhit
    obtain ⟨h1, h2⟩ := hhit
    rw [hq₀]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero, F]
    rw [fc_val, h1, fc_mon_sameCycle _ _ g h2,
      fc_mon_sameCycle _ _ g (Quotient.mk_out (s := Perm.SameCycle.setoid (s.base j)) e)]
  rw [Sys.sum_tags]
  exact Finset.sum_congr rfl fun j _ => hj j

/-- With `g ≠ 1`, the identity entries of the list contribute nothing. -/
theorem sum_filter_ne_one_fc (g : S5) (hg : g ≠ 1) (W : List S5) :
    ((W.filter (· ≠ 1)).map (fc g)).sum = (W.map (fc g)).sum := by
  induction W with
  | nil => simp
  | cons x W ih =>
    by_cases hx : x = 1 <;> simp_all [fc_one g hg]


end QOU.BringsSurface.S5H1Character

/-! ## 3. The genus-4 branch list, with its covering property -/

namespace QOU.BringsSurface.S5H1Character

open Equiv MulAction VoltageGraph VoltageLift CombinatorialMapQuotient VoltageGraph.Recover
open Hypermap (numCycles numComp compRel euler)
open QOU.BringsSurface.S5HypermapGenus QOU.BringsSurface.S5EuclideanList
open QOU.BringsSurface.IrreducibleH1ForcesGenusFour
open QOU.BringsSurface.S5MapLeastGenus
open QOU.BringsSurface.S5GenusFourSignature

local notation "S5" => Perm (Fin 5)

variable {E : Type*} [Fintype E] [DecidableEq E]

/-- `signature_of_genus_four`, keeping the list `L` that covers every base cell once: its
non-trivial values are the branch data `V` (product one, orders `{2, 4, 5}`). -/
theorem signature_list (s : Sys S5 E) (e₀ : E)
    (hconn : numComp s.σ s.τ = 1)
    (hg : numCycles (s.lift .P) + numCycles (s.lift .T) + numCycles (s.lift .P * s.lift .T) +
      2 * 4 = Nat.card (Lift S5 E) + 2) :
    ∃ L : List (Tag × Lift S5 E), (∀ j e, s.comp e₀ e → L.countP (s.hit j e) = 1) ∧
      ((L.map s.val).filter (· ≠ 1)).prod = 1 ∧
      (((L.map s.val).filter (· ≠ 1)).map orderOf).Perm [2, 4, 5] := by
  obtain ⟨h, hh⟩ := euler s.σ s.τ
  rw [hconn] at hh
  have hrh := s.rh 4 h hg hh
  rw [card_s5] at hrh
  have h0 : h = 0 := by
    rcases branch_sum_zero_or_ge s.branches (branches_s5 s) with hz | hz <;> omega
  subst h0
  have hG0 : s.G0 := by unfold Sys.G0; rw [hconn]; omega
  have hsum : s.branches.sum = 246 := by omega
  obtain ⟨L, -, hcov, hprod, -⟩ := s.genus0_product_one hG0 e₀
  have hLs := s.sum_list_eq_branches e₀ (comp_all s hconn e₀) L hcov
  rw [card_s5, hsum] at hLs
  have hV : ((L.map s.val).map (fun x => 120 - 120 / orderOf x)).sum = 246 := by
    rw [List.map_map]; exact hLs
  rw [sum_filter_ne_one] at hV
  refine ⟨L, hcov, by rw [prod_filter_ne_one]; exact hprod, orders_genus_four _ ?_ hV⟩
  intro m hm
  simp only [List.mem_map, List.mem_filter] at hm
  obtain ⟨x, ⟨_, hx⟩, rfl⟩ := hm
  have hx1 : x ≠ 1 := by simpa using hx
  have hpos := orderOf_pos x
  have hne : orderOf x ≠ 1 := fun h => hx1 (orderOf_eq_one_iff.1 h)
  exact ⟨by omega, orderOf_le_six x⟩


/-! ## 4. Transport to the darts, and the capstone -/

section Transport

open QOU.BringsSurface.HypermapCochainTrace

variable {α β : Type*} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]

/-- Fixed cycles are carried along a relabelling of the darts. -/
theorem card_fixed_permCongr (e : α ≃ β) (π h : Perm α) (hc : Commute h π) (π' h' : Perm β)
    (hc' : Commute h' π') (hπ : π' = e.permCongr π) (hh : h' = e.permCongr h) :
    (Finset.univ.filter fun C : Cyc π => cycPerm π h hc C = C).card =
      (Finset.univ.filter fun C : Cyc π' => cycPerm π' h' hc' C = C).card := by
  subst hπ hh
  refine Finset.card_equiv
    (Quotient.congr e (fun x y => (sameCycle_permCongr e π x y).symm)) fun C => ?_
  induction C using Quotient.inductionOn with
  | h x =>
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  change cycPerm π h hc (cyc π x) = cyc π x ↔
    cycPerm _ _ hc' (cyc _ (e x)) = cyc _ (e x)
  rw [cycPerm_cyc, cycPerm_cyc, Equiv.permCongr_apply, Equiv.symm_apply_apply]
  unfold cyc
  rw [Quotient.eq, Quotient.eq]
  exact (sameCycle_permCongr e π (h x) x).symm

end Transport

universe u

open QOU.BringsSurface.HypermapCochainTrace QOU.BringsSurface.HopfTraceThreeTerm
open LinearMap (trace ker)
open QOU.BringsSurface.ChevalleyWeilS5 (fixCount psi psi_one)

theorem commute_of_equivariant {D : Type u} [MulAction S5 D] {π : Perm D}
    (hπ : Equivariant π S5) (g : S5) : Commute (MulAction.toPerm g : Perm D) π :=
  Equiv.ext fun x => (hπ g x).symm

/-- **Stage 4, capstone: the character of `H¹` of a genus-4 free `S₅`-hypermap.** For a connected
free `S₅`-hypermap of genus 4, the trace of every `g ∈ S₅` on its cellular `H¹(−; ℚ)` is `2ψ(g)`,
where `ψ` is the character of `W ⊗ sgn`. At `g = 1` this is `dim H¹ = 8`. -/
theorem free_hypermap_H1_character {D : Type u} [Fintype D] [DecidableEq D]
    [MulAction S5 D] (hfree : IsFree S5 D) {σ τ : Perm D} (hσ : Equivariant σ S5)
    (hτ : Equivariant τ S5) (hconn : numComp σ τ = 1)
    (hg : numCycles σ + numCycles τ + numCycles (σ * τ) + 2 * 4 = Nat.card D + 2) (g : S5) :
    trace ℚ (ker (d1 σ τ (K := ℚ)) ⧸ B1 (d0 σ τ (K := ℚ)) (d1 σ τ (K := ℚ)))
        (gH1 (d0 σ τ (K := ℚ)) (d1 σ τ (K := ℚ))
          (g0 _ (commute_of_equivariant hσ g) (commute_of_equivariant hτ g))
          (pull (MulAction.toPerm g))
          (g2 _ (commute_of_equivariant hσ g) (commute_of_equivariant hτ g))
          (d0_g0 _ (commute_of_equivariant hσ g) (commute_of_equivariant hτ g))
          (d1_g1 _ (commute_of_equivariant hσ g) (commute_of_equivariant hτ g))) =
      2 * (psi g : ℚ) := by
  rw [trace_H1 _ _ _ hconn]
  let E := orbitRel.Quotient S5 D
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
  have hM : s.lift .M = e.permCongr (σ * τ) := by
    rw [s.lift_M, hP, hT, S5MapLeastGenus.permCongr_mul]
  have hliftc : numComp (s.lift .P) (s.lift .T) = 1 := by
    rw [hP, hT, numComp_permCongr]; exact hconn
  have hg' : numCycles (s.lift .P) + numCycles (s.lift .T) +
      numCycles (s.lift .P * s.lift .T) + 2 * 4 = Nat.card (Lift S5 E) + 2 := by
    rw [hP, hT, ← S5MapLeastGenus.permCongr_mul, numCycles_permCongr, numCycles_permCongr,
      numCycles_permCongr, ← Nat.card_congr e]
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
      have hz : Nat.card (Quotient (compRel (s.lift .P) (s.lift .T))) = 1 := hliftc
      obtain ⟨c, hcu⟩ := Nat.card_eq_one_iff_exists.mp hz
      exact Quotient.exact ((hcu (Quotient.mk _ _)).trans (hcu (Quotient.mk _ _)).symm)
    rw [compRel, orbitRel_apply, mem_orbit_iff] at hc
    obtain ⟨γ, hγ⟩ := hc
    have hr : Reach s.H (sheet 1 x) (sheet 1 y) := ⟨γ, γ.2, hγ⟩
    exact s.comp_of_reach hr
  have hbase : numComp s.σ s.τ = 1 := by
    unfold numComp
    refine Nat.card_eq_one_iff_exists.mpr ⟨Quotient.mk _ e₀, fun q => ?_⟩
    induction q using Quotient.inductionOn with
    | h x => exact Quotient.sound (hall x e₀)
  obtain ⟨L, hcov, hp, ho⟩ := signature_list s e₀ hbase hg'
  by_cases h1 : g = 1
  · -- the identity: `dim H¹ = 8`
    subst h1
    have hcyc : ∀ (π : Perm D) (hc : Commute (MulAction.toPerm (1 : S5) : Perm D) π),
        fixK (K := ℚ) (cycPerm π _ hc) = (numCycles π : ℚ) := by
      intro π hc
      unfold fixK numCycles
      rw [Finset.filter_true_of_mem, Finset.card_univ, ← Nat.card_eq_fintype_card]
      intro C _
      induction C using Quotient.inductionOn with
      | h x =>
        change cycPerm π _ hc (cyc π x) = cyc π x
        rw [cycPerm_cyc, MulAction.toPerm_apply, one_smul]
    have hd : fixK (K := ℚ) (MulAction.toPerm (1 : S5) : Perm D) = (Nat.card D : ℚ) := by
      unfold fixK
      rw [Finset.filter_true_of_mem, Finset.card_univ, ← Nat.card_eq_fintype_card]
      intro x _
      rw [MulAction.toPerm_apply, one_smul]
    rw [hcyc, hcyc, hcyc, hd, psi_one]
    have hq : ((numCycles σ + numCycles τ + numCycles (σ * τ) + 2 * 4 : ℕ) : ℚ) =
        ((Nat.card D + 2 : ℕ) : ℚ) := by rw [hg]
    push_cast at hq ⊢
    linarith
  · -- `g ≠ 1`: no fixed darts, and the fixed cells are counted by the branch data
    have hd : fixK (K := ℚ) (MulAction.toPerm g : Perm D) = 0 := by
      unfold fixK
      rw [Finset.card_eq_zero.2, Nat.cast_zero]
      rw [Finset.filter_eq_empty_iff]
      intro x _ hx
      exact h1 (hfree g x hx)
    have hh : (MulAction.toPerm g : Perm (Lift S5 E)) = e.permCongr (MulAction.toPerm g) := by
      ext1 x
      rw [Equiv.permCongr_apply, MulAction.toPerm_apply, MulAction.toPerm_apply,
        toLiftEquiv_smul, Equiv.apply_symm_apply]
    let N : Tag → ℕ := fun j => ∑ B : Cyc (s.base j), fc g (mon (s.base j) (s.vol j) B.out)
    have hcount : ∀ (j : Tag) (π : Perm D) (hc : Commute (MulAction.toPerm g : Perm D) π),
        s.lift j = e.permCongr π →
        (Finset.univ.filter fun C : Cyc π => cycPerm π _ hc C = C).card = N j := by
      intro j π hc hj
      refine (card_fixed_permCongr e π _ hc (s.lift j) (MulAction.toPerm g)
        (commute_lift (s.base j) (s.vol j) g) hj hh).trans ?_
      refine (card_fixed_eq_sum (s.base j) (s.vol j) g).trans ?_
      exact Finset.sum_congr rfl fun B _ => card_fixedOver_eq_fc _ _ g _
    have htags : ∑ j : Tag, N j = N .P + N .T + N .M := by
      rw [show (Finset.univ : Finset Tag) = {.P, .T, .M} from rfl]
      simp [add_assoc]
    have hsum : N .P + N .T + N .M =
        ((((L.map s.val).filter (· ≠ 1)).map fun x => fixCount x (orderOf x) g).sum) := by
      rw [← htags]
      change _ = (((L.map s.val).filter (· ≠ 1)).map (fc g)).sum
      rw [sum_filter_ne_one_fc g h1, List.map_map]
      exact (sum_list_fc s e₀ (hall e₀) L hcov g).symm
    have hz := lefschetz_eq_two_psi _ hp ho g h1
    rw [← hsum] at hz
    have hq : (2 : ℚ) - ((N .P + N .T + N .M : ℕ) : ℚ) = 2 * (psi g : ℚ) := by exact_mod_cast hz
    rw [hd]
    unfold fixK
    rw [hcount .P σ _ hP, hcount .T τ _ hT, hcount .M (σ * τ) _ hM, ← hq]
    push_cast
    ring

end QOU.BringsSurface.S5H1Character
