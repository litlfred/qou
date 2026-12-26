/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.BridgePath
import BraidKnotOctonion.Topology.PL.Braiding.BridgePhase
import BraidKnotOctonion.Topology.PL.Braiding.BridgeRelabel

set_option autoImplicit false

/-!
# The generic braid read off an angular closed braid in standard position

A generic braid `B` closes up, by the bending family of `BridgePhase`, into the angular closed
braid with directions `dirS B` and data `datS B`. Conversely, take data `U` on `K + 5`
half-planes that look like `datS` of a braid: on half-plane `0` the standard values of the
starting positions, on half-plane `K` those of the end positions, on the four closing
half-planes the inverse radii of the closing arcs. Then `U` **is** `datS` of the braid
`tgtBraid` with breakpoints `x j = m j / (2 K)` (and `x K = m`) and positions read affinely from
`U`: `pos = ((Y - 1) m / 2, Z)` (`datS_tgtBraid`). Its strands never meet when the slabs of `U`
are distinct (`tgtBraid_distinct`): the positions are an affine image of the data.

The directions `dirS` of this braid depend only on `K` and `m` (`dirX`). Read with the first
half-plane at `K - 1` (the order in which the bridge builds them, `tdirU`), they have an
explicit lift to the perimeter (`isLift_tdirU`): the strip directions sit on the edge from
`(0, -1)` towards `(-1, 0)` and just past `(0, -1)`, the closing ones at the midpoints of the
four edges.

## What is a DEFINITION here

* `Bridge.tgtX`, `Bridge.tgtPos`, `Bridge.tgtBraid` — the braid read off `U`.
* `Bridge.dirX K m`, `Bridge.tdirU K m` — its directions, and the same directions started at
  `K - 1`.
* `Bridge.Θs`, `Bridge.μs`, `Bridge.Θu`, `Bridge.μu` — their lift.
* `Bridge.rotDir` — directions started `j` half-planes later.

## What is a THEOREM here

* `Bridge.tgtBraid_good`, `Bridge.datS_tgtBraid`, `Bridge.dirS_tgtBraid`,
  `Bridge.tgtBraid_distinct` — the braid is good, closes into `U`, and its strands never meet.
* `Bridge.isLift_tdirU` — the explicit lift.
* `Bridge.rotV_angVert`, `Bridge.relV_angVert` — re-starting and renaming commute with
  `angVert`.

Ring arithmetic and the order only. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (lvl one_le_lvl)

variable {n : ℕ}

namespace Bridge

/-! ## 1. The braid -/

/-- The breakpoints `m j / (2 K)`, and `m` at the end. -/
noncomputable def tgtX (K : ℕ) (m : ℝ) (j : Fin (K + 1)) : ℝ :=
  if j.val = K then m else m * j.val / (2 * K)

lemma tgtX_lt_half {K : ℕ} (hK : 0 < K) {m : ℝ} (hm : 0 < m) {j : ℕ} (hj : j < K) :
    m * j / (2 * K) < m / 2 := by
  have hK' : (0 : ℝ) < K := by exact_mod_cast hK
  have hj' : (j : ℝ) < K := by exact_mod_cast hj
  rw [div_lt_div_iff₀ (by positivity) (by norm_num)]
  nlinarith

lemma tgtX_strictMono {K : ℕ} (hK : 0 < K) {m : ℝ} (hm : 0 < m) : StrictMono (tgtX K m) := by
  intro i j hij
  have hij' : i.val < j.val := hij
  have hK' : (0 : ℝ) < K := by exact_mod_cast hK
  unfold tgtX
  split_ifs with hi hj hj
  · omega
  · omega
  · have := tgtX_lt_half hK hm (show i.val < K by omega); linarith
  · have hij'' : (i.val : ℝ) < j.val := by exact_mod_cast hij'
    rw [div_lt_div_iff_of_pos_right (by positivity)]
    nlinarith

/-- The positions read off `U`. -/
noncomputable def tgtPos (K : ℕ) (m : ℝ) (perm : Equiv.Perm (Fin n)) (U : Fin n → ℕ → ℝ × ℝ)
    (p : Fin n) (j : Fin (K + 1)) : ℝ × ℝ :=
  if j.val = 0 then (-lvl p, 0) else if j.val = K then (-lvl (perm p), 0)
  else (((U p j.val).1 - 1) * (m / 2), (U p j.val).2)

/-- **The braid read off `U`.** -/
noncomputable def tgtBraid (K : ℕ) (hK : 0 < K) (m : ℝ) (hm : 4 ≤ m) (perm : Equiv.Perm (Fin n))
    (U : Fin n → ℕ → ℝ × ℝ) (hU : ∀ p j, 0 < j → j < K → (U p j).1 ≤ 1 / 2) : GenBraid n K where
  x := tgtX K m
  x_strictMono := tgtX_strictMono hK (by linarith)
  x_zero := by
    unfold tgtX
    rw [if_neg (show (0 : Fin (K + 1)).val ≠ K by simp; omega)]
    simp
  pos := tgtPos K m perm U
  perm := perm
  pos_zero := fun p => by simp [tgtPos]
  pos_last := fun p => by simp [tgtPos, show K ≠ 0 by omega]
  pos_fst_le := fun p j => by
    unfold tgtPos
    split_ifs with h0 h1
    · simp only; linarith [one_le_lvl p]
    · simp only; linarith [one_le_lvl (perm p)]
    · have := hU p j.val (by omega) (by have := j.isLt; omega)
      simp only; nlinarith

section braid
variable {K : ℕ} {hK : 0 < K} {m : ℝ} {hm : 4 ≤ m} {perm : Equiv.Perm (Fin n)}
  {U : Fin n → ℕ → ℝ × ℝ} {hU : ∀ p j, 0 < j → j < K → (U p j).1 ≤ 1 / 2}

lemma len_tgtBraid : len (tgtBraid K hK m hm perm U hU) = m := by
  show tgtX K m (Fin.last K) = m
  unfold tgtX; rw [if_pos (by simp)]

/-- **The braid is good** when its strands are above `-m / 2`. -/
theorem tgtBraid_good (hlvl : ∀ q : Fin n, lvl q < m / 2)
    (hpos : ∀ p j, 0 < j → j < K → 0 < (U p j).1) : Good (tgtBraid K hK m hm perm U hU) := by
  refine ⟨hK, fun p j => ?_⟩
  rw [len_tgtBraid]
  show -(m / 2) < (tgtPos K m perm U p j).1
  unfold tgtPos
  split_ifs with h0 h1
  · simp only; linarith [hlvl p]
  · simp only; linarith [hlvl (perm p)]
  · have := hpos p j.val (by omega) (by have := j.isLt; omega)
    simp only; nlinarith

lemma qq_one (m y : ℝ) : qq m 1 y = 1 + 2 * m⁻¹ * y := by
  unfold qq lam; ring

/-- The data of `U` are the affine image of the positions. -/
lemma U_eq_tgtPos (hm' : 4 ≤ m) (hU0 : ∀ p, U p 0 = (qq m 1 (-lvl p), 0))
    (hUK : ∀ p, U p K = (qq m 1 (-lvl (perm p)), 0)) (p : Fin n) (j : Fin (K + 1)) :
    U p j.val = (qq m 1 (tgtPos K m perm U p j).1, (tgtPos K m perm U p j).2) := by
  unfold tgtPos
  split_ifs with h0 h1
  · rw [h0, hU0]
  · rw [h1, hUK]
  · have hm0 : m * m⁻¹ = 1 := mul_inv_cancel₀ (by linarith)
    simp only [qq_one]
    ext
    · simp only; linear_combination (-((U p j.val).1 - 1)) * hm0
    · rfl

/-- **The braid closes into `U`.** -/
theorem datS_tgtBraid (hm' : 4 ≤ m) (hG : Good (tgtBraid K hK m hm perm U hU))
    (hU0 : ∀ p, U p 0 = (qq m 1 (-lvl p), 0)) (hUK : ∀ p, U p K = (qq m 1 (-lvl (perm p)), 0))
    (hUc : ∀ p k, K < k → k < K + 5 → U p k = ((rho m 1 (lvl (perm p)))⁻¹, 0))
    (p : Fin n) {k : ℕ} (hk : k < K + 5) : datS (tgtBraid K hK m hm perm U hU) p k = U p k := by
  unfold datS
  rw [len_tgtBraid]
  split_ifs with h
  · rcases lt_or_eq_of_le h with h' | h'
    · rw [GenBraid.pt_strip _ p h', U_eq_tgtPos hm' hU0 hUK p ⟨k, by omega⟩]
      simp only [Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
        GenBraid.lerpYZ_zero]
      rfl
    · subst h'
      rw [pt_K hG p, hUK, len_tgtBraid]
      simp
      rfl
  · rw [hUc p k (by omega) hk]; rfl

/-- **The strands of the braid never meet** when the slabs of `U` are distinct. -/
theorem tgtBraid_distinct (hm' : 4 ≤ m) (hU0 : ∀ p, U p 0 = (qq m 1 (-lvl p), 0))
    (hUK : ∀ p, U p K = (qq m 1 (-lvl (perm p)), 0)) (hslab : SlabDistinct (K + 5) perm U) :
    (tgtBraid K hK m hm perm U hU).Distinct := by
  intro j u hu p p' he
  refine hslab j.val (by omega) u hu p p' ?_
  have hn : ∀ x, angDataNext (K + 5) perm U x j.val = U x j.succ.val := fun x => by
    unfold angDataNext; rw [if_pos (by omega)]; rfl
  have q1 := U_eq_tgtPos hm' hU0 hUK p j.castSucc
  have q2 := U_eq_tgtPos hm' hU0 hUK p' j.castSucc
  simp only [Fin.coe_castSucc] at q1 q2
  rw [hn, hn, q1, q2, U_eq_tgtPos hm' hU0 hUK p j.succ, U_eq_tgtPos hm' hU0 hUK p' j.succ]
  have e1 := congrArg Prod.fst he
  have e2 := congrArg Prod.snd he
  simp only [GenBraid.lerpYZ] at e1 e2
  change (1 - u) * (tgtPos K m perm U p j.castSucc).1 + u * (tgtPos K m perm U p j.succ).1 =
    (1 - u) * (tgtPos K m perm U p' j.castSucc).1 + u * (tgtPos K m perm U p' j.succ).1 at e1
  change (1 - u) * (tgtPos K m perm U p j.castSucc).2 + u * (tgtPos K m perm U p j.succ).2 =
    (1 - u) * (tgtPos K m perm U p' j.castSucc).2 + u * (tgtPos K m perm U p' j.succ).2 at e2
  ext
  · simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul, qq_one]
    linear_combination (2 * m⁻¹) * e1
  · simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]
    linear_combination e2

end braid

/-! ## 2. The directions and their lift -/

/-- The directions of the braid: strip directions, then the four corners. -/
noncomputable def dirX (K : ℕ) (m : ℝ) (k : ℕ) : ℝ × ℝ :=
  if h : k ≤ K then ((tgtX K m ⟨k, by omega⟩ - m / 2) / 2, -(m / 2)) else cdir (k - K)

lemma dirS_tgtBraid {K : ℕ} {hK : 0 < K} {m : ℝ} {hm : 4 ≤ m} {perm : Equiv.Perm (Fin n)}
    {U : Fin n → ℕ → ℝ × ℝ} {hU : ∀ p j, 0 < j → j < K → (U p j).1 ≤ 1 / 2} :
    dirS (tgtBraid K hK m hm perm U hU) = dirX K m := by
  funext k
  unfold dirS dirX
  rw [len_tgtBraid]
  rfl

/-- The directions started at `K - 1`. -/
noncomputable def tdirU (K : ℕ) (m : ℝ) (c : ℕ) : ℝ × ℝ :=
  if c < 6 then dirX K m (c + K - 1) else dirX K m (c - 6)

/-- The strip coordinates. -/
noncomputable def Θs (K : ℕ) (k : ℕ) : ℝ := 2 + 2 * K / (3 * K - k)

/-- The strip scales. -/
noncomputable def μs (K : ℕ) (m : ℝ) (k : ℕ) : ℝ := m * (3 * K - k) / (4 * K)

/-- The lift of `tdirU`. -/
noncomputable def Θu (K : ℕ) (c : ℕ) : ℝ :=
  if c = 0 then Θs K (K - 1) else if c = 1 then 10 / 3 else if c ≤ 5 then c + 3 / 2
  else Θs K (c - 6) + 4

/-- The scales of `tdirU`. -/
noncomputable def μu (K : ℕ) (m : ℝ) (c : ℕ) : ℝ :=
  if c = 0 then μs K m (K - 1) else if c = 1 then 3 * m / 4 else if c ≤ 5 then 2
  else μs K m (c - 6)

section lift
variable {K : ℕ} {m : ℝ}

lemma Θs_bounds (hK : 0 < K) {k : ℕ} (hk : k < K) : 2 + 2 / 3 ≤ Θs K k ∧ Θs K k < 3 := by
  have hK' : (0 : ℝ) < K := by exact_mod_cast hK
  have hk' : (k : ℝ) < K := by exact_mod_cast hk
  have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  have hw : (0 : ℝ) < 3 * K - k := by linarith
  unfold Θs
  constructor
  · have : 2 / 3 ≤ 2 * (K : ℝ) / (3 * K - k) := by
      rw [div_le_div_iff₀ (by norm_num) hw]; nlinarith
    linarith
  · have : 2 * (K : ℝ) / (3 * K - k) < 1 := by rw [div_lt_one hw]; linarith
    linarith

lemma Θs_lt (hK : 0 < K) {k k' : ℕ} (hkk : k < k') (hk' : k' < K) : Θs K k < Θs K k' := by
  have hK' : (0 : ℝ) < K := by exact_mod_cast hK
  have h1 : (k : ℝ) < k' := by exact_mod_cast hkk
  have h2 : (k' : ℝ) < K := by exact_mod_cast hk'
  unfold Θs
  have := div_lt_div_of_pos_left (a := 2 * (K : ℝ)) (b := 3 * K - k) (c := 3 * K - k')
    (by positivity) (by linarith) (by linarith)
  linarith

lemma μs_pos (hK : 0 < K) (hm : 0 < m) {k : ℕ} (hk : k < K) : 0 < μs K m k := by
  have hK' : (0 : ℝ) < K := by exact_mod_cast hK
  have hk' : (k : ℝ) < K := by exact_mod_cast hk
  unfold μs
  exact div_pos (mul_pos hm (by linarith)) (by positivity)

/-- A strip direction is a positive multiple of the square at its coordinate. -/
lemma dirX_strip (hK : 0 < K) (hm : 0 < m) {k : ℕ} (hk : k < K) :
    dirX K m k = μs K m k • peri (Θs K k) := by
  have hK' : (0 : ℝ) < K := by exact_mod_cast hK
  have hk' : (k : ℝ) < K := by exact_mod_cast hk
  obtain ⟨b1, b2⟩ := Θs_bounds hK hk
  rw [peri_e2 (by linarith) b2.le]
  unfold dirX
  rw [dif_pos hk.le]
  unfold tgtX
  rw [if_neg (show (⟨k, by omega⟩ : Fin (K + 1)).val ≠ K by simp; omega)]
  simp only
  have hw : (3 * (K : ℝ) - k) * (3 * (K : ℝ) - k)⁻¹ = 1 := mul_inv_cancel₀ (by linarith)
  have hKi : (K : ℝ) * (K : ℝ)⁻¹ = 1 := mul_inv_cancel₀ hK'.ne'
  unfold μs Θs
  ext
  · simp only [Prod.smul_fst, smul_eq_mul]
    linear_combination (-(m / 2) * K * K⁻¹) * hw + (m / 4) * hKi
  · simp only [Prod.smul_snd, smul_eq_mul]
    linear_combination ((m / 2) * K * K⁻¹) * hw + (m / 2) * hKi

/-- **The explicit lift of the directions started at `K - 1`.** -/
theorem isLift_tdirU (hK : 2 ≤ K) (hm : 0 < m) : IsLift (K + 5) (tdirU K m) (μu K m) (Θu K) := by
  have hK0 : 0 < K := by omega
  have hb := fun k (hk : k < K) => Θs_bounds hK0 hk
  have hΘ0 : Θu K 0 = Θs K (K - 1) := by simp [Θu]
  obtain ⟨b1, b2⟩ := hb (K - 1) (by omega)
  refine ⟨by rw [hΘ0]; linarith, by rw [hΘ0]; linarith, fun c hc => ?_, fun c hc => ?_,
    fun c hc => ?_, ?_⟩
  · -- positive scales
    unfold μu
    split_ifs with h0 h1 h5
    · exact μs_pos hK0 hm (by omega)
    · positivity
    · norm_num
    · exact μs_pos hK0 hm (by omega)
  · -- the directions
    unfold tdirU μu Θu
    rcases Nat.lt_or_ge c 6 with h6 | h6
    · rw [if_pos h6]
      interval_cases c
      · simp only [if_true]; rw [Nat.zero_add]; exact dirX_strip hK0 hm (by omega)
      · simp only [one_ne_zero, if_false, if_true]
        unfold dirX
        rw [dif_pos (by omega)]
        unfold tgtX
        rw [if_pos (show 1 + K - 1 = K by omega)]
        rw [peri_e3 (by norm_num) (by norm_num)]
        ext <;> norm_num <;> ring
      · simp only [show (2 : ℕ) ≠ 0 by omega, show (2 : ℕ) ≠ 1 by omega, if_false,
          show (2 : ℕ) ≤ 5 by omega, if_true]
        unfold dirX
        rw [dif_neg (by omega), show 2 + K - 1 - K = 1 by omega]
        rw [peri_e3 (by norm_num) (by norm_num)]
        ext <;> simp [cdir] <;> norm_num
      · simp only [show (3 : ℕ) ≠ 0 by omega, show (3 : ℕ) ≠ 1 by omega, if_false,
          show (3 : ℕ) ≤ 5 by omega, if_true]
        unfold dirX
        rw [dif_neg (by omega), show 3 + K - 1 - K = 2 by omega]
        rw [show ((3 : ℕ) : ℝ) + 3 / 2 = 1 / 2 + 4 by norm_num,
          peri_add_four (by norm_num) (by norm_num), peri_e0 (by norm_num) (by norm_num)]
        ext <;> simp [cdir] <;> norm_num
      · simp only [show (4 : ℕ) ≠ 0 by omega, show (4 : ℕ) ≠ 1 by omega, if_false,
          show (4 : ℕ) ≤ 5 by omega, if_true]
        unfold dirX
        rw [dif_neg (by omega), show 4 + K - 1 - K = 3 by omega]
        rw [show ((4 : ℕ) : ℝ) + 3 / 2 = 3 / 2 + 4 by norm_num,
          peri_add_four (by norm_num) (by norm_num), peri_e1 (by norm_num) (by norm_num)]
        ext <;> simp [cdir] <;> norm_num
      · simp only [show (5 : ℕ) ≠ 0 by omega, show (5 : ℕ) ≠ 1 by omega, if_false,
          show (5 : ℕ) ≤ 5 by omega, if_true]
        unfold dirX
        rw [dif_neg (by omega), show 5 + K - 1 - K = 4 by omega]
        rw [show ((5 : ℕ) : ℝ) + 3 / 2 = 5 / 2 + 4 by norm_num,
          peri_add_four (by norm_num) (by norm_num), peri_e2 (by norm_num) (by norm_num)]
        ext <;> simp [cdir] <;> norm_num
    · rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega),
        if_neg (by omega), if_neg (by omega), if_neg (by omega)]
      obtain ⟨c1, c2⟩ := hb (c - 6) (by omega)
      rw [peri_add_four (by linarith) (by linarith)]
      exact dirX_strip hK0 hm (by omega)
  · -- the steps
    have hst : ∀ k, k + 1 < K → Θs K k < Θs K (k + 1) ∧ Θs K (k + 1) < Θs K k + 2 := by
      intro k hk
      obtain ⟨a1, a2⟩ := hb k (by omega)
      obtain ⟨c1, c2⟩ := hb (k + 1) hk
      exact ⟨Θs_lt hK0 (by omega) hk, by linarith⟩
    have e2 : ∀ c, 2 ≤ c → c ≤ 5 → Θu K c = (c : ℝ) + 3 / 2 := by
      intro c h2 h5; unfold Θu; rw [if_neg (by omega), if_neg (by omega), if_pos h5]
    have e6 : ∀ c, 6 ≤ c → Θu K c = Θs K (c - 6) + 4 := by
      intro c h6; unfold Θu; rw [if_neg (by omega), if_neg (by omega), if_neg (by omega)]
    have e1 : Θu K 1 = 10 / 3 := by simp [Θu]
    rcases Nat.lt_or_ge c 6 with h6 | h6
    · interval_cases c
      · rw [hΘ0, Nat.zero_add, e1]; constructor <;> linarith
      · rw [e1, e2 2 le_rfl (by norm_num)]; norm_num
      · rw [e2 2 le_rfl (by norm_num), e2 3 (by norm_num) (by norm_num)]; norm_num
      · rw [e2 3 (by norm_num) (by norm_num), e2 4 (by norm_num) (by norm_num)]; norm_num
      · rw [e2 4 (by norm_num) (by norm_num), e2 5 (by norm_num) le_rfl]; norm_num
      · rw [e2 5 (by norm_num) le_rfl, e6 6 le_rfl]
        obtain ⟨c1, c2⟩ := hb 0 (by omega)
        norm_num
        constructor <;> linarith
    · rw [e6 c h6, e6 (c + 1) (by omega), show c + 1 - 6 = c - 6 + 1 by omega]
      have := hst (c - 6) (by omega)
      constructor <;> linarith [this.1, this.2]
  · -- the closing step
    rw [hΘ0]
    have e : Θu K (K + 5 - 1) = Θs K (K - 2) + 4 := by
      unfold Θu
      rw [if_neg (by omega), if_neg (by omega), if_neg (by omega),
        show K + 5 - 1 - 6 = K - 2 by omega]
    rw [e]
    have := Θs_lt hK0 (show K - 2 < K - 1 by omega) (by omega)
    obtain ⟨c1, c2⟩ := hb (K - 2) (by omega)
    constructor <;> linarith

end lift

/-! ## 3. Re-starting and renaming commute with `angVert` -/

/-- Directions started `j` half-planes later. -/
def rotDir (M j : ℕ) (d : ℕ → ℝ × ℝ) (k : ℕ) : ℝ × ℝ := if k + j < M then d (k + j) else d (k + j - M)

lemma rotV_angVert (M j : ℕ) (σ : Equiv.Perm (Fin n)) (d : ℕ → ℝ × ℝ) (D : Fin n → ℕ → ℝ × ℝ) :
    rotV M j σ (angVert d D) = angVert (rotDir M j d) (rotV M j σ D) := by
  funext p k
  unfold rotV rotDir angVert
  dsimp only
  split_ifs <;> rfl

lemma relV_angVert (τ : Equiv.Perm (Fin n)) (d : ℕ → ℝ × ℝ) (D : Fin n → ℕ → ℝ × ℝ) :
    relV τ (angVert d D) = angVert d (relV τ D) := rfl

end Bridge

end QOU.MathlibExt.PL
