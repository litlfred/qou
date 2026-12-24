import BraidKnotOctonion.WenzlPath.Idempotents
import BraidKnotOctonion.MarkovAssembly

/-!
# Path idempotents and the restriction of tableaux

For a standard tableau `T` with `n + 2` cells let `T'` be `T` without the cell of `n + 2`
(`Restricts T T'`). Over a commutative ring in which `q` and `[1]_q, …, [n+2]_q` are units, the
idempotent of `S` in `H_{n+1}(q) ⊂ H_{n+2}(q)` is the sum of the idempotents of the `T` with `T' = S`
(`heckeIncl_pathIdem`). A generator between two of these is determined by the contents
(`pathIdem_σ_pathIdem`).
-/

set_option autoImplicit false

namespace QOU.WenzlPath

open Finset QOU.SchurWeyl QOU.SchurWeyl.TableauCells
open QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.HeckeSeparable QOU.SchurWeyl.HeckeInclusion
open QOU.Mathlib (StandardYoungTableau partitionShape)

variable {n : ℕ}

/-- `T' = S`: the tableau `T` without the cell of its largest entry is `S`. -/
def Restricts (T : Tab (n + 1)) (S : Tab n) : Prop :=
  ∀ k ≤ n, cellOf T.2 (k + 1) = cellOf S.2 (k + 1)

instance (T : Tab (n + 1)) (S : Tab n) : Decidable (Restricts T S) :=
  decidable_of_iff (∀ k < n + 1, cellOf T.2 (k + 1) = cellOf S.2 (k + 1))
    (forall_congr' fun _ => by rw [Nat.lt_succ_iff])

theorem Restricts.content {T : Tab (n + 1)} {S : Tab n} (h : Restricts T S) {k : ℕ} (hk : k ≤ n) :
    T.content k = S.content k := by
  rw [Tab.content, Tab.content, h k hk]

theorem exists_restricts (T : Tab (n + 1)) : ∃ S : Tab n, Restricts T S := by
  obtain ⟨lam, T⟩ := T
  have hN := partitionShape_card_succ lam
  have hc := SeminormalRep.isCornerCell_cellOf_card T (by omega)
  obtain ⟨S', hS'⟩ := exists_insertMax_of_cellOf_top _ hc T rfl
  have hcard := card_eraseCorner_of_card _ hc hN
  obtain ⟨p, hp⟩ := QOU.Mathlib.exists_partitionShape_eq _ hcard
  have key : ∀ (ν : YoungDiagram) (_ : partitionShape p = ν) (U : StandardYoungTableau ν),
      ∃ S : StandardYoungTableau (partitionShape p), ∀ k, cellOf S k = cellOf U k := by
    rintro _ rfl U; exact ⟨U, fun _ => rfl⟩
  obtain ⟨S, hS⟩ := key _ hp S'
  refine ⟨⟨p, S⟩, fun k hk => ?_⟩
  change cellOf T (k + 1) = cellOf S (k + 1)
  rw [hS]
  conv_lhs => rw [← hS']
  exact cellOf_insertMax _ hc S' ⟨by omega, by rw [hcard]; omega⟩

theorem Restricts.unique {T : Tab (n + 1)} {S S' : Tab n} (h : Restricts T S)
    (h' : Restricts T S') : S = S' := by
  by_contra hne
  obtain ⟨k, hk, h1, -⟩ := Tab.exists_content_ne hne
  rw [← h.content hk, ← h'.content hk, sub_self] at h1
  exact absurd h1 (by decide)

/-- Two different extensions of a tableau put their largest entry on different diagonals. -/
theorem Restricts.content_ne {T U : Tab (n + 1)} {S : Tab n} (h : Restricts T S)
    (h' : Restricts U S) (hne : T ≠ U) : 1 ≤ (T.content (n + 1) - U.content (n + 1)).natAbs ∧
      (T.content (n + 1) - U.content (n + 1)).natAbs ≤ n + 2 := by
  obtain ⟨k, hk, h1, h2⟩ := Tab.exists_content_ne hne
  rcases Nat.lt_or_ge n k with hn | hn
  · obtain rfl : k = n + 1 := by omega
    exact ⟨h1, h2⟩
  · rw [h.content hn, h'.content hn, sub_self] at h1
    exact absurd h1 (by decide)

/-- A tableau is determined by its shape and its restriction. -/
theorem Restricts.eq_of_shape {lam : Nat.Partition (n + 1 + 1)}
    {T U : StandardYoungTableau (partitionShape lam)} {S : Tab n}
    (h : Restricts ⟨lam, T⟩ S) (h' : Restricts ⟨lam, U⟩ S) : T = U := by
  by_contra hne
  have h1 := (h.content_ne h' fun e => hne (by simpa using e)).1
  have hN := partitionShape_card_succ lam
  suffices e : cellOf T (n + 1 + 1) = cellOf U (n + 1 + 1) by
    have : Tab.content (⟨lam, T⟩ : Tab (n + 1)) (n + 1) = Tab.content (⟨lam, U⟩ : Tab (n + 1)) (n + 1) := by
      rw [Tab.content, Tab.content]; exact congrArg _ e
    rw [this, sub_self] at h1
    exact absurd h1 (by decide)
  have hm : cellOf T (n + 1 + 1) ∈ (partitionShape lam).cells :=
    cellOf_mem T ⟨by omega, by omega⟩
  have hr := U.mapsTo_cells (mem_coe.2 hm)
  rw [hN] at hr
  have hu := cellOf_unique U hm rfl
  set k := U.entry (cellOf T (n + 1 + 1)).1 (cellOf T (n + 1 + 1)).2
  obtain ⟨hk1, hk2⟩ : 1 ≤ k ∧ k ≤ n + 1 + 1 := hr
  rcases Nat.lt_or_ge k (n + 1 + 1) with hk | hk
  · have e1 := (h (k - 1) (by omega)).trans (h' (k - 1) (by omega)).symm
    change cellOf T (k - 1 + 1) = cellOf U (k - 1 + 1) at e1
    rw [Nat.sub_add_cancel hk1, hu] at e1
    have e2 := entry_cellOf T (k := k) ⟨hk1, by omega⟩
    rw [e1, entry_cellOf T ⟨by omega, by omega⟩] at e2
    omega
  · obtain e : k = n + 1 + 1 := by omega
    rw [← hu, e]

variable {R : Type*} [CommRing R] {q qi : R}

theorem heckeIncl_jm : ∀ {k : ℕ}, k ≤ n →
    heckeIncl R q qi n (jm q qi n k) = jm q qi (n + 1) k
  | 0, _ => map_zero _
  | k + 1, hk => by
    have h1 : k < n := by omega
    have h2 : k < n + 1 := by omega
    rw [jm, jm, dif_pos h1, dif_pos h2, map_add, map_mul, map_mul, heckeIncl_jm h1.le, heckeIncl_σ]
    rfl

theorem Regular.mono {M N : ℕ} (h : Regular q N) (hM : M ≤ N) : Regular q M :=
  fun m h1 h2 => h m h1 (h2.trans hM)

section

variable (hqi : q * qi = 1) (hN : Regular q (n + 2))

include hqi hN

theorem pathIdem_mul_incl_of_not {T : Tab (n + 1)} {S : Tab n} (h : ¬ Restricts T S) :
    pathIdem q qi T * heckeIncl R q qi n (pathIdem q qi S) = 0 := by
  obtain ⟨S', hS'⟩ := exists_restricts T
  obtain ⟨k, hk, h1, h2⟩ := Tab.exists_content_ne fun e : S' = S => h (e ▸ hS')
  have e1 : pathIdem q qi T * jm q qi (n + 1) k * heckeIncl R q qi n (pathIdem q qi S)
      = num q qi (S'.content k) • (pathIdem q qi T * heckeIncl R q qi n (pathIdem q qi S)) := by
    rw [pathIdem_mul_jm hqi hN T (by omega), hS'.content hk, smul_mul_assoc]
  have e2 : pathIdem q qi T * jm q qi (n + 1) k * heckeIncl R q qi n (pathIdem q qi S)
      = num q qi (S.content k) • (pathIdem q qi T * heckeIncl R q qi n (pathIdem q qi S)) := by
    rw [mul_assoc, ← heckeIncl_jm hk, ← map_mul,
      jm_mul_pathIdem hqi (hN.mono (Nat.le_succ _)) S hk, map_smul, mul_smul_comm]
  have hu := isUnit_num_sub' hqi (hN.mono (Nat.le_succ _)) h1 h2
  exact hu.smul_eq_zero.1 (by rw [sub_smul, ← e1, ← e2, sub_self])

theorem pathIdem_mul_incl {T : Tab (n + 1)} {S : Tab n} (h : Restricts T S) :
    pathIdem q qi T * heckeIncl R q qi n (pathIdem q qi S) = pathIdem q qi T := by
  have e : pathIdem q qi T * heckeIncl R q qi n (∑ S, pathIdem q qi S) = pathIdem q qi T := by
    rw [sum_pathIdem hqi (hN.mono (Nat.le_succ _)), map_one, mul_one]
  rwa [map_sum, mul_sum, sum_eq_single S (fun S' _ hne => pathIdem_mul_incl_of_not hqi hN
    fun h' => hne (h'.unique h)) fun h' => absurd (mem_univ S) h'] at e

/-- **The idempotent of `S` splits over the tableaux that extend `S`.** -/
theorem heckeIncl_pathIdem (S : Tab n) : heckeIncl R q qi n (pathIdem q qi S)
    = ∑ T : Tab (n + 1) with Restricts T S, pathIdem q qi T := by
  rw [← one_mul (heckeIncl R q qi n (pathIdem q qi S)), ← sum_pathIdem hqi hN, sum_mul, sum_filter]
  refine sum_congr rfl fun T _ => ?_
  split_ifs with h
  · exact pathIdem_mul_incl hqi hN h
  · exact pathIdem_mul_incl_of_not hqi hN h

theorem incl_mul_pathIdem {T : Tab (n + 1)} {S : Tab n} (h : Restricts T S) :
    heckeIncl R q qi n (pathIdem q qi S) * pathIdem q qi T = pathIdem q qi T := by
  rw [heckeIncl_pathIdem hqi hN, sum_mul, sum_eq_single T]
  · exact pathIdem_mul_self hqi hN T
  · exact fun U _ hU => pathIdem_mul_of_ne hqi hN hU
  · exact fun h' => absurd (mem_filter.2 ⟨mem_univ T, h⟩) h'

omit hN in
/-- `σ_{k+1} L̃_{k+1} - L̃_k σ_{k+1} = (q - q⁻¹) L̃_{k+1} + 1`. -/
theorem σ_mul_jm {k : ℕ} (hk : k < n + 1) :
    Hecke.σ R q qi (n + 1) ⟨k, hk⟩ * jm q qi (n + 1) (k + 1)
      - jm q qi (n + 1) k * Hecke.σ R q qi (n + 1) ⟨k, hk⟩
      = (q - qi) • jm q qi (n + 1) (k + 1) + 1 := by
  have h := Hecke.σ_quadratic R q qi (n + 1) ⟨k, hk⟩
  rw [hqi, one_smul] at h
  rw [jm, dif_pos hk, mul_add, ← mul_assoc, ← mul_assoc, h, add_mul, add_mul, one_mul,
    smul_mul_assoc, smul_mul_assoc, smul_add]
  abel

/-- A generator between the idempotents of two tableaux, up to a difference of contents. -/
theorem pathIdem_σ_pathIdem (T U : Tab (n + 1)) {k : ℕ} (hk : k < n + 1) :
    (num q qi (U.content (k + 1)) - num q qi (T.content k)) •
      (pathIdem q qi T * Hecke.σ R q qi (n + 1) ⟨k, hk⟩ * pathIdem q qi U)
      = ((q - qi) * num q qi (U.content (k + 1)) + 1) • (pathIdem q qi T * pathIdem q qi U) := by
  have h := congrArg (fun x => pathIdem q qi T * x * pathIdem q qi U) (σ_mul_jm (n := n) hqi hk)
  simp only [mul_sub, sub_mul, mul_add, add_mul, mul_one, mul_smul_comm, smul_mul_assoc] at h
  rw [mul_assoc, mul_assoc, jm_mul_pathIdem hqi hN U (by omega), ← mul_assoc (pathIdem q qi T) (jm q qi (n + 1) k),
    pathIdem_mul_jm hqi hN T (by omega), mul_assoc (pathIdem q qi T) (jm q qi (n + 1) (k + 1)),
    jm_mul_pathIdem hqi hN U (by omega)] at h
  simp only [mul_smul_comm, smul_mul_assoc, smul_smul] at h
  rw [sub_smul, add_smul, one_smul, mul_assoc]
  rw [mul_assoc] at h
  exact h

end

end QOU.WenzlPath
