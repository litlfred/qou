import QOU.FluidDynamics.AetherTLCellBranching
import HeckeTemperleyLieb.TemperleyLiebMarkovNondegenerate
import QOU.FluidDynamics.AetherJonesTrace

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The branching rule for the Temperley–Lieb cell modules, and Jones's formula on `TLFin`

`QOU.FluidDynamics.AetherTLCellModule` builds the link-state representation `rep δ n` of
`TLFin K δ n` (`n` generators, `n + 1` strands) and its cell characters `cellChar δ n x j`: the
trace of `x` on the cell (standard) module with `j` through strands, a closed loop scoring `δ`
and the capping of two through strands scoring `0`. Here:

* `rep_incl_shape`: for `x ∈ TLFin K δ n`, the entries of `incl x` on the link states of `n + 2`
  points are block triangular for the split "last point a defect / last point paired". The
  defect block is a submodule, and on each diagonal block `incl x` acts as `x` acts on the
  restriction to the first `n + 1` points.
* `cellChar_incl` (**the branching rule**): `χ_{n+2, j}(incl x) = χ_{n+1, j−1}(x) + χ_{n+1, j+1}(x)`,
  with `χ_{·, −1} = 0`, stated as `cellChar δ (n+1) (incl δ n x) = halfLineStep (cellChar δ n x)`.
* `tlTower`: the Temperley–Lieb tower as a `CellBranchingTower`. Level `M` is the algebra on `M`
  strands: `TLFin K δ (M − 1)` for `M ≥ 1`, and `TLFin K δ 0` (which is `K`) again at `M = 0`.
* `tl_trace_incl` (**Jones's formula, inclusion form, for the real tower**):
  `Σ_j [j+1] χ_{n+2, j}(incl x) = [2] · Σ_j [j+1] χ_{n+1, j}(x)`.
* `tl_weights_unique`: the weights of an inclusion-compatible trace on the real tower are forced
  to be `c 0 · [j+1]`, under the hypothesis that each indicator vector is a character.
* `tlTower_chi_one` (non-vacuity): the trace of `1` on the cell module of `M` strands with `j`
  through strands is `paths M j`, the number of walks of `M` steps on `ℕ` from `0` to `j`. So
  the cell modules have the expected ranks.

Everything is over an arbitrary commutative ring `K` with the loop value `δ` a parameter. No
division, no inverse, no choice.

## Proved in the follow-up files

* The indicator at level `j` is the character of the Jones–Wenzl projector, given `[1], …, [j]`
  units: `AetherTLCellMarkovJW.tlTower_indicator`, hence `tl_weights_unique'` without `hind`.
* The Markov property of `Tr = Σ_j [j+1] χ_j` with `δ = [2]`:
  `AetherTLCellMarkov.tl_markov`, `tl_markov_normalised`.

-- Ref: [jones1983]; [goodman-delaharpe-jones1989]; [graham-lehrer1996]
-/

namespace QOU.FluidDynamics.AetherTLCell

open Finset QOU.MathlibExt.TemperleyLieb
open QOU.FluidDynamics.AetherFusionCited (halfLineStep paths qd paths_succ)
open QOU.FluidDynamics.AetherJonesTrace (CellBranchingTower)

section Shape

variable {K : Type*} [CommRing K] (δ : K)

/-- The Markov-tower inclusion `TL_{n+1} → TL_{n+2}`, `e_i ↦ e_i`. -/
noncomputable abbrev ι (n : ℕ) : TLFin K δ n →ₐ[K] TLFin K δ (n + 1) :=
  QOU.MathlibExt.TemperleyLiebMarkov.incl δ n

theorem sum_resLS_none' {L : ℕ} (g : LS L → K) :
    ∑ w ∈ univ.filter (fun w : LS (L + 1) => w.1 (Fin.last L) = none), g (resLS w)
      = ∑ u, g u := by
  simpa using sum_resLS_none (fun _ => True) g

theorem sum_resLS_some' {L : ℕ} (g : LS L → K) :
    ∑ w ∈ univ.filter (fun w : LS (L + 1) => ¬ w.1 (Fin.last L) = none), g (resLS w)
      = ∑ u ∈ univ.filter (fun u : LS L => 1 ≤ nd u.1), g u := by
  simpa using sum_resLS_some (fun _ => True) g

/-- The block-triangular shape of `incl x` on the link states of `n + 2` points.

* (defect column) If the last point of `w` is a defect, the entry `(w', w)` is `0` unless the
  last point of `w'` is a defect too, and then it is the entry of `x` on the restrictions.
* (paired block) If the last points of `w` and `w'` are both paired, the entry is the entry of
  `x` on the restrictions. -/
def InclShape (n : ℕ) (x : TLFin K δ n) : Prop :=
  (∀ w' w : LS (n + 1 + 1), w.1 (Fin.last (n + 1)) = none →
      ent (rep δ (n + 1) (ι δ n x)) w' w
        = if w'.1 (Fin.last (n + 1)) = none then ent (rep δ n x) (resLS w') (resLS w) else 0) ∧
  (∀ w' w : LS (n + 1 + 1), w.1 (Fin.last (n + 1)) ≠ none → w'.1 (Fin.last (n + 1)) ≠ none →
      ent (rep δ (n + 1) (ι δ n x)) w' w = ent (rep δ n x) (resLS w') (resLS w))

theorem gen_apply {L : ℕ} (x y : Fin L) (w' w : LS L) :
    ent (gen δ x y) w' w = if w'.1 = act x y w.1 then coef δ x y w.1 else 0 :=
  ent_mono _ _ _ _

theorem inclShape_algebraMap (n : ℕ) (r : K) : InclShape δ n (algebraMap K _ r) := by
  have hR : rep δ (n + 1) (ι δ n (algebraMap K _ r)) = algebraMap K _ r := by
    rw [AlgHom.commutes, AlgHom.commutes]
  have hr : rep δ n (algebraMap K _ r) = algebraMap K _ r := AlgHom.commutes _ r
  refine ⟨fun w' w hw => ?_, fun w' w hw hw' => ?_⟩
  · rw [hR, hr, ent_algebraMap, ent_algebraMap]
    by_cases hw'l : w'.1 (Fin.last (n + 1)) = none
    · rw [if_pos hw'l]
      by_cases h : w' = w
      · subst h; simp
      · have h' : resLS w' ≠ resLS w := fun e =>
          h (LS.ext (res_inj_none w'.2.1 w.2.1 hw'l hw (congrArg Subtype.val e)))
        rw [if_neg h, if_neg h']
    · have h : w' ≠ w := fun e => hw'l (e ▸ hw)
      rw [if_neg h, if_neg hw'l]
  · rw [hR, hr, ent_algebraMap, ent_algebraMap]
    by_cases h : w' = w
    · subst h; simp
    · have h' : resLS w' ≠ resLS w := fun e =>
        h (LS.ext (res_inj_some w'.2 w.2 hw' hw (congrArg Subtype.val e)))
      rw [if_neg h, if_neg h']

theorem inclShape_e (n : ℕ) (i : Fin n) : InclShape δ n (e K δ adjFin i) := by
  have hR : rep δ (n + 1) (ι δ n (e K δ adjFin i))
      = gen δ i.castSucc.castSucc i.succ.castSucc := by
    rw [ι, QOU.MathlibExt.TemperleyLiebMarkov.incl_e, rep_e, Fin.succ_castSucc]
  have hr : rep δ n (e K δ adjFin i) = gen δ i.castSucc i.succ := rep_e δ n i
  have hxy : i.castSucc ≠ i.succ := fun h => by
    have := congrArg Fin.val h; simp at this
  have hval : (i.succ.castSucc : Fin (n + 1 + 1)).val = (i.castSucc.castSucc).val + 1 := by
    simp
  have hlx : Fin.last (n + 1) ≠ i.castSucc.castSucc := (castSucc_ne_last _).symm
  have hly : Fin.last (n + 1) ≠ i.succ.castSucc := (castSucc_ne_last _).symm
  refine ⟨fun w' w hw => ?_, fun w' w hw hw' => ?_⟩
  · rw [hR, hr, gen_apply, gen_apply]
    have hA : act i.castSucc.castSucc i.succ.castSucc w.1 (Fin.last (n + 1)) = none :=
      act_of_none hlx hly hw
    have hAls := act_isLS hval w.2
    by_cases hw'l : w'.1 (Fin.last (n + 1)) = none
    · rw [if_pos hw'l]
      show _ = if res w'.1 = act i.castSucc i.succ (res w.1) then
        coef δ i.castSucc i.succ (res w.1) else 0
      rw [← res_act hxy, coef_res_none δ w.2.1 hw]
      have hiff : w'.1 = act i.castSucc.castSucc i.succ.castSucc w.1 ↔
          res w'.1 = res (act i.castSucc.castSucc i.succ.castSucc w.1) :=
        ⟨fun h => by rw [h], fun h => res_inj_none w'.2.1 hAls.1 hw'l hA h⟩
      simp only [hiff]
    · rw [if_neg hw'l, if_neg]
      intro h; rw [h] at hw'l; exact hw'l hA
  · rw [hR, hr, gen_apply, gen_apply]
    show _ = if res w'.1 = act i.castSucc i.succ (res w.1) then
      coef δ i.castSucc i.succ (res w.1) else 0
    have hAls := act_isLS hval w.2
    rw [← res_act hxy]
    by_cases hA : act i.castSucc.castSucc i.succ.castSucc w.1 (Fin.last (n + 1)) = none
    · rw [coef_res_zero δ hxy w.2 hA hw, if_neg, ite_self]
      intro h; rw [h] at hw'; exact hw' hA
    · rw [coef_res_some δ hxy w.2 hA]
      have hiff : w'.1 = act i.castSucc.castSucc i.succ.castSucc w.1 ↔
          res w'.1 = res (act i.castSucc.castSucc i.succ.castSucc w.1) :=
        ⟨fun h => by rw [h], fun h => res_inj_some w'.2 hAls hw' hA h⟩
      simp only [hiff]

theorem inclShape_add (n : ℕ) (a b : TLFin K δ n) (ha : InclShape δ n a)
    (hb : InclShape δ n b) : InclShape δ n (a + b) := by
  refine ⟨fun w' w hw => ?_, fun w' w hw hw' => ?_⟩
  · rw [map_add, map_add, ent_add, ha.1 w' w hw, hb.1 w' w hw, map_add,
      ent_add]
    split_ifs <;> simp
  · rw [map_add, map_add, ent_add, ha.2 w' w hw hw', hb.2 w' w hw hw', map_add,
      ent_add]

theorem inclShape_mul (n : ℕ) (a b : TLFin K δ n) (ha : InclShape δ n a)
    (hb : InclShape δ n b) : InclShape δ n (a * b) := by
  refine ⟨fun w' w hw => ?_, fun w' w hw hw' => ?_⟩
  · rw [map_mul, map_mul, ent_mul,
      ← sum_filter_add_sum_filter_not univ (fun v : LS (n + 1 + 1) => v.1 (Fin.last (n + 1)) = none)]
    have h2 : ∑ v ∈ univ.filter (fun v : LS (n + 1 + 1) => ¬ v.1 (Fin.last (n + 1)) = none),
        ent (rep δ (n + 1) (ι δ n a)) w' v * ent (rep δ (n + 1) (ι δ n b)) v w = 0 := by
      refine sum_eq_zero fun v hv => ?_
      simp only [mem_filter, mem_univ, true_and] at hv
      rw [hb.1 v w hw, if_neg hv, mul_zero]
    rw [h2, add_zero]
    have h1 : ∀ v ∈ univ.filter (fun v : LS (n + 1 + 1) => v.1 (Fin.last (n + 1)) = none),
        ent (rep δ (n + 1) (ι δ n a)) w' v * ent (rep δ (n + 1) (ι δ n b)) v w
          = (if w'.1 (Fin.last (n + 1)) = none then
              ent (rep δ n a) (resLS w') (resLS v) * ent (rep δ n b) (resLS v) (resLS w) else 0) := by
      intro v hv
      simp only [mem_filter, mem_univ, true_and] at hv
      rw [ha.1 w' v hv, hb.1 v w hw, if_pos hv]
      split_ifs <;> simp
    rw [sum_congr rfl h1]
    by_cases hw'l : w'.1 (Fin.last (n + 1)) = none
    · simp only [if_pos hw'l]
      rw [sum_resLS_none' (fun u => ent (rep δ n a) (resLS w') u * ent (rep δ n b) u (resLS w)),
        map_mul, ent_mul]
    · simp only [if_neg hw'l, sum_const_zero]
  · rw [map_mul, map_mul, ent_mul,
      ← sum_filter_add_sum_filter_not univ (fun v : LS (n + 1 + 1) => v.1 (Fin.last (n + 1)) = none)]
    have h1 : ∑ v ∈ univ.filter (fun v : LS (n + 1 + 1) => v.1 (Fin.last (n + 1)) = none),
        ent (rep δ (n + 1) (ι δ n a)) w' v * ent (rep δ (n + 1) (ι δ n b)) v w = 0 := by
      refine sum_eq_zero fun v hv => ?_
      simp only [mem_filter, mem_univ, true_and] at hv
      rw [ha.1 w' v hv, if_neg hw', zero_mul]
    rw [h1, zero_add]
    have h2 : ∀ v ∈ univ.filter (fun v : LS (n + 1 + 1) => ¬ v.1 (Fin.last (n + 1)) = none),
        ent (rep δ (n + 1) (ι δ n a)) w' v * ent (rep δ (n + 1) (ι δ n b)) v w
          = ent (rep δ n a) (resLS w') (resLS v) * ent (rep δ n b) (resLS v) (resLS w) := by
      intro v hv
      simp only [mem_filter, mem_univ, true_and] at hv
      rw [ha.2 w' v hv hw', hb.2 v w hw hv]
    rw [sum_congr rfl h2,
      sum_resLS_some' (fun u => ent (rep δ n a) (resLS w') u * ent (rep δ n b) u (resLS w)),
      map_mul, ent_mul]
    refine sum_filter_of_ne fun u _ hu => ?_
    have hnd := nd_res w.2
    rw [if_neg hw, if_neg hw] at hnd
    by_contra hlt
    have hne : nd u.1 ≠ nd (resLS w).1 := by
      show nd u.1 ≠ nd (res w.1)
      omega
    exact hu (by rw [rep_block δ n b u (resLS w) hne, mul_zero])

/-- **`incl x` is block triangular on the link states, with the restricted action on the
diagonal blocks.** -/
theorem inclShape (n : ℕ) (x : TLFin K δ n) : InclShape δ n x :=
  tl_induction δ (P := InclShape δ n) (inclShape_algebraMap δ n) (inclShape_e δ n)
    (inclShape_add δ n) (inclShape_mul δ n) x

/-- The diagonal entries of `incl x` are those of `x` on the restrictions. -/
theorem rep_incl_diag (n : ℕ) (x : TLFin K δ n) (w : LS (n + 1 + 1)) :
    ent (rep δ (n + 1) (ι δ n x)) w w = ent (rep δ n x) (resLS w) (resLS w) := by
  by_cases hw : w.1 (Fin.last (n + 1)) = none
  · rw [(inclShape δ n x).1 w w hw, if_pos hw]
  · exact (inclShape δ n x).2 w w hw hw

/-- **The branching rule for the Temperley–Lieb cell modules.** For `x ∈ TLFin K δ n`
(`n + 1` strands) and every `j`,

  `χ_{n+2, j}(incl x) = χ_{n+1, j−1}(x) + χ_{n+1, j+1}(x)`, with `χ_{n+1, −1} = 0`.

This is the character form of `Res^{n+2}_{n+1} W_j = W_{j−1} ⊕ W_{j+1}` (up to extension):
the link states with the last point a defect restrict to the cell module with `j − 1` defects,
those with the last point paired to the cell module with `j + 1` defects. -/
theorem cellChar_incl (n : ℕ) (x : TLFin K δ n) (j : ℕ) :
    cellChar δ (n + 1) (ι δ n x) j = halfLineStep (cellChar δ n x) j := by
  have hsplit : ∑ w ∈ univ.filter (fun w : LS (n + 1 + 1) => nd w.1 = j),
        ent (rep δ n x) (resLS w) (resLS w)
      = ∑ w ∈ univ.filter (fun w : LS (n + 1 + 1) =>
            w.1 (Fin.last (n + 1)) = none ∧ (fun u : LS (n + 1) => nd u.1 + 1 = j) (resLS w)),
          ent (rep δ n x) (resLS w) (resLS w)
        + ∑ w ∈ univ.filter (fun w : LS (n + 1 + 1) =>
            w.1 (Fin.last (n + 1)) ≠ none ∧ (fun u : LS (n + 1) => nd u.1 = j + 1) (resLS w)),
          ent (rep δ n x) (resLS w) (resLS w) := by
    rw [sum_filter, sum_filter, sum_filter, ← sum_add_distrib]
    refine sum_congr rfl fun w _ => ?_
    have hnd := nd_res w.2
    show _ = (if w.1 (Fin.last (n + 1)) = none ∧ nd (res w.1) + 1 = j then _ else 0)
      + (if w.1 (Fin.last (n + 1)) ≠ none ∧ nd (res w.1) = j + 1 then _ else 0)
    by_cases hw : w.1 (Fin.last (n + 1)) = none
    · rw [if_pos hw, if_pos hw] at hnd
      have : nd w.1 = j ↔ nd (res w.1) + 1 = j := by omega
      simp only [hw, true_and, ne_eq, not_true_eq_false, false_and, if_false, add_zero, this]
    · rw [if_neg hw, if_neg hw] at hnd
      have : nd w.1 = j ↔ nd (res w.1) = j + 1 := by omega
      simp only [hw, false_and, if_false, ne_eq, not_false_eq_true, true_and, zero_add, this]
  rw [cellChar_eq_sum, sum_congr rfl (fun w _ => rep_incl_diag δ n x w), hsplit,
    sum_resLS_none (fun u : LS (n + 1) => nd u.1 + 1 = j) (fun u => ent (rep δ n x) u u),
    sum_resLS_some (fun u : LS (n + 1) => nd u.1 = j + 1) (fun u => ent (rep δ n x) u u)]
  have hsnd : ∑ u ∈ univ.filter (fun u : LS (n + 1) => 1 ≤ nd u.1 ∧ nd u.1 = j + 1),
      ent (rep δ n x) u u = cellChar δ n x (j + 1) := by
    rw [cellChar_eq_sum]
    exact sum_congr (filter_congr fun u _ => by omega) fun _ _ => rfl
  rw [hsnd]
  cases j with
  | zero =>
    simp only [halfLineStep]
    rw [filter_false_of_mem (fun u _ => by simp), sum_empty, zero_add]
  | succ j =>
    simp only [halfLineStep]
    congr 1
    rw [cellChar_eq_sum]
    exact sum_congr (filter_congr fun u _ => by omega) fun _ _ => rfl

end Shape

/-! ## The Temperley–Lieb tower as a `CellBranchingTower` -/

section Tower

variable {K : Type*} [CommRing K] (δ : K)

/-- Every link state on one point is the single defect. -/
theorem LS_one_apply (w : LS 1) (k : Fin 1) : w.1 k = none := by
  rcases h : w.1 k with _ | m
  · rfl
  · have : m = k := Subsingleton.elim m k
    subst this; exact absurd h (w.2.2.1 _)

theorem nd_LS_one (w : LS 1) : nd w.1 = 1 := by
  unfold nd; simp [LS_one_apply]

theorem cellChar_zero_zero (x : TLFin K δ 0) : cellChar δ 0 x 0 = 0 := by
  rw [cellChar_eq_sum]
  refine sum_eq_zero fun w hw => ?_
  simp only [mem_filter, mem_univ, true_and, nd_LS_one] at hw
  exact absurd hw one_ne_zero

/-- Level `M` of the tower: the Temperley–Lieb algebra on `M` strands. `TLFin K δ n` has `n + 1`
strands, so level `M + 1` is `TLFin K δ M`; level `0` (no strands, the ground ring) is
`TLFin K δ 0`, which has no generators. -/
def towerA : ℕ → Type _
  | 0 => TLFin K δ 0
  | M + 1 => TLFin K δ M

/-- The inclusions of the tower: the identity `TL_0 → TL_1` and then the Markov inclusions. -/
noncomputable def towerIncl : ∀ M, towerA δ M → towerA δ (M + 1)
  | 0 => fun x => x
  | M + 1 => fun x => ι δ M x

/-- The cell characters. At level `M + 1` it is `cellChar δ M`; at level `0`, the unique cell
module (zero through strands) is the one-point defect module shifted down by one. -/
noncomputable def towerChi : ∀ M, towerA δ M → ℕ → K
  | 0 => fun x j => cellChar δ 0 x (j + 1)
  | M + 1 => fun x j => cellChar δ M x j

/-- **The Temperley–Lieb tower with its cell characters.** The branching field is
`cellChar_incl`. -/
noncomputable def tlTower : CellBranchingTower K where
  A := towerA δ
  incl := towerIncl δ
  χ := towerChi δ
  supp := by
    intro M x j hj
    cases M with
    | zero => exact cellChar_eq_zero δ 0 x (j + 1) (by omega)
    | succ M => exact cellChar_eq_zero δ M x j hj
  branch := by
    intro M x j
    cases M with
    | zero =>
      show cellChar δ 0 x j = halfLineStep (fun j => cellChar δ 0 x (j + 1)) j
      cases j with
      | zero =>
        simp only [halfLineStep]
        rw [cellChar_zero_zero, cellChar_eq_zero δ 0 x 2 (by omega)]
      | succ j =>
        simp only [halfLineStep]
        rw [cellChar_eq_zero δ 0 x (j + 2 + 1) (by omega), add_zero]
    | succ M => exact cellChar_incl δ M x j

/-- **Jones's formula, inclusion form, on `TLFin`.** For `x ∈ TLFin K δ n` and `q * t = 1`:

  `Σ_{j ≤ n+2} [j+1]_q χ_{n+2, j}(incl x) = (q + t) · Σ_{j ≤ n+1} [j+1]_q χ_{n+1, j}(x)`.

At `δ = q + t` this is `Tr_{n+2}(incl x) = [2] · Tr_{n+1}(x)`; the identity itself holds for
every `δ`, since it uses only the branching rule. -/
theorem tl_trace_incl {q t : K} (hqt : q * t = 1) (n : ℕ) (x : TLFin K δ n) :
    ∑ j ∈ range (n + 3), cellChar δ (n + 1) (ι δ n x) j * qd q t j
      = (q + t) * ∑ j ∈ range (n + 2), cellChar δ n x j * qd q t j :=
  (tlTower δ).trace_incl hqt (n + 1) x

/-- **The weights are forced on the real tower.** If each indicator vector is a character of
some element of the tower (in the literature, the Jones–Wenzl projectors when `[2], …, [j]` are
invertible), then any weighting `c` whose trace is inclusion-compatible with factor `q + t`
is `c 0 · [j+1]_q`. -/
theorem tl_weights_unique {q t : K} (hqt : q * t = 1) (c : ℕ → K)
    (hind : ∀ j, ∃ x : (tlTower δ).A j, (tlTower δ).χ j x = Pi.single j 1)
    (hcompat : ∀ M (x : (tlTower δ).A M),
      (tlTower δ).traceW c (M + 1) ((tlTower δ).incl M x) = (q + t) * (tlTower δ).traceW c M x) :
    ∀ j, c j = c 0 * qd q t j :=
  (tlTower δ).weights_unique hqt c hind hcompat

/-! ## Non-vacuity: the cell modules have the expected ranks -/

/-- The unit at each level. -/
noncomputable def towerOne : ∀ M, towerA δ M
  | 0 => (1 : TLFin K δ 0)
  | M + 1 => (1 : TLFin K δ M)

theorem towerIncl_one (M : ℕ) : towerIncl δ M (towerOne δ M) = towerOne δ (M + 1) := by
  cases M with
  | zero => rfl
  | succ M => exact map_one (ι δ M)

/-- The unique link state on one point: a single defect. -/
def ls1 : LS 1 :=
  Subtype.mk (fun _ => none) ⟨fun _ _ h => (by cases h), fun _ h => (by cases h),
    fun _ _ _ h => (by cases h)⟩

theorem LS_one_eq (w : LS 1) : w = ls1 := LS.ext (funext (LS_one_apply w))

theorem cellChar_zero_one_one : cellChar δ 0 (1 : TLFin K δ 0) 1 = 1 := by
  rw [cellChar_eq_sum, map_one]
  have huniv : univ.filter (fun w : LS 1 => nd w.1 = 1) = univ :=
    filter_true_of_mem fun w _ => nd_LS_one w
  rw [huniv]
  have hcard : (univ : Finset (LS 1)) = {ls1} :=
    eq_singleton_iff_unique_mem.mpr ⟨mem_univ _, fun w _ => LS_one_eq w⟩
  rw [hcard, sum_singleton, ent_one_self]

/-- **The cell modules have the expected ranks.** The trace of `1` on the cell module of the
tower at level `M` with `j` through strands is `paths M j`, the number of walks of `M` steps on
`ℕ` from `0` to `j`. -/
theorem tlTower_chi_one (M j : ℕ) : (tlTower δ).χ M (towerOne δ M) j = (paths M j : K) := by
  induction M generalizing j with
  | zero =>
    show cellChar δ 0 (1 : TLFin K δ 0) (j + 1) = _
    cases j with
    | zero => rw [cellChar_zero_one_one]; simp [paths]
    | succ j => rw [cellChar_eq_zero δ 0 _ (j + 1 + 1) (by omega)]; simp [paths]
  | succ M ih =>
    rw [← towerIncl_one, show towerIncl δ M = (tlTower δ).incl M from rfl, (tlTower δ).branch,
      paths_succ]
    congr 1
    funext i
    exact ih i

end Tower

end QOU.FluidDynamics.AetherTLCell
