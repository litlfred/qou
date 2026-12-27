import QOU.MassTheory.NucleonAllPairs

/-!
# Three nucleons with all three pairs bonded: the passage under the second nucleon

Bean `qou-rf43`. `NucleonAllPairs` carries the bond from the first to the third nucleon over the second. Here the
carrying word is `g_n⁻¹ g_{n+1}⁻¹ g_{n+2}⁻¹`, which passes under. The defect is again a polynomial
(`defect_under`), the trace is `tr_all_pairs_under`, and without a bond on the first pair the defect is the same as over
(`defectUnder_zero`). Over a commutative ring; no sign is claimed and no measured value enters.
-/

set_option autoImplicit false

namespace QOU.MassTheory.NucleonAllPairsUnder

open QOU.MathlibExt.OcneanuTrace QOU.MassTheory.NucleonVertexBond QOU.MassTheory.NucleonTwoBonds
open QOU.MassTheory.NucleonAllPairs QOU.Machinery.H3 QOU.Mass.NucleonWordTraceClosedForm

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] (h : R)
  (T : MarkovTrace R A) {n : ℕ}
  (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
  (hbr : ∀ m, T.g (m + 1) * T.g m * T.g (m + 1) = T.g m * T.g (m + 1) * T.g m)
  (hx : Commute (T.g n) (T.g (n + 2)))

/-- The bridge algebra reads a block `s` behind `emb v` as this element. -/
def psi (z : R) (v s : Fin 6 → R) : Fin 6 → R :=
  (s 0 + z * s 2) • v + (s 1 + z * (s 3 + s 4)) • mulσ₁ h v + (z * s 5) • mulσ₁ h (mulσ₁ h v)

include hq hbr in
theorem tr_psi {X Z : A} (hX : X ∈ T.H (n + 2)) (hZ : Z ∈ T.H (n + 2)) (v s : Fin 6 → R) :
    T.tr (X * (emb (T.g n) (T.g (n + 1)) v * emb (T.g (n + 1)) (T.g (n + 2)) s) * Z)
      = T.tr (X * emb (T.g n) (T.g (n + 1)) (psi h T.z v s) * Z) := by
  have mx : T.g n ∈ T.H (n + 2) := T.H_mono (by omega) (T.g_mem n)
  have my : T.g (n + 1) ∈ T.H (n + 2) := T.g_mem (n + 1)
  have M : ∀ {a b : A}, a ∈ T.H (n + 2) → b ∈ T.H (n + 2) → a * b ∈ T.H (n + 2) :=
    fun ha hb => Subalgebra.mul_mem _ ha hb
  have mid := @tr_mid R _ A _ (n + 1) _ T
  have hr := emb_mul_y h (x := T.g n) (hq (n + 1)) (hbr n)
  have em : ∀ v, emb (T.g n) (T.g (n + 1)) v ∈ T.H (n + 2) :=
    fun v => NucleonTransportedBond.emb_mem T mx my v
  simp only [show n + 1 + 1 = n + 2 from rfl] at mid
  set x := T.g n
  set y := T.g (n + 1)
  set w := T.g (n + 2)
  have a1 : T.tr (X * (emb x y v * y) * Z) = T.tr (X * emb x y (mulσ₁ h v) * Z) := by rw [hr]
  have a2 : T.tr (X * (emb x y v * w) * Z) = T.z * T.tr (X * emb x y v * Z) := by
    have := mid (M hX (em v)) hZ; simpa only [mul_assoc] using this
  have a3 : T.tr (X * (emb x y v * (w * y)) * Z) = T.z * T.tr (X * emb x y (mulσ₁ h v) * Z) := by
    have := mid (M hX (em v)) (M my hZ); rw [← hr]; simpa only [mul_assoc] using this
  have a4 : T.tr (X * (emb x y v * (y * w)) * Z) = T.z * T.tr (X * emb x y (mulσ₁ h v) * Z) := by
    have := mid (M hX (em (mulσ₁ h v))) hZ; rw [← hr] at this ⊢; simpa only [mul_assoc] using this
  have a5 : T.tr (X * (emb x y v * (y * w * y)) * Z)
      = T.z * T.tr (X * emb x y (mulσ₁ h (mulσ₁ h v)) * Z) := by
    have := mid (M hX (em (mulσ₁ h v))) (M my hZ); rw [← hr, ← hr v]; rw [← hr v] at this
    simpa only [mul_assoc] using this
  have L : emb x y v * emb y w s = s 0 • emb x y v + s 1 • (emb x y v * y) + s 2 • (emb x y v * w)
      + s 3 • (emb x y v * (w * y)) + s 4 • (emb x y v * (y * w)) + s 5 • (emb x y v * (y * w * y)) := by
    generalize emb x y v = E
    simp only [emb, mul_add, mul_smul_comm, mul_one]
  rw [L, psi]
  simp only [emb_add, emb_smul, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, map_add, map_smul,
    smul_eq_mul, a1, a2, a3, a4, a5]
  ring

/-- The trace, over the first block, of the long crossing `x⁻¹ y⁻¹ w y x` behind `emb v` and the block `s`. -/
def longUnder (z : R) (v s : Fin 6 → R) : R :=
  let f := mulσ₀ h (phi h z v (mulσ₀ h (mulσ₁ h s)) - h • psi h z v (mulσ₀ h (mulσ₁ h s)))
  trM z h (lmul₁ h f) - h * trM z h f

include hbr hx in
/-- The long crossing, read from the other side. -/
theorem longUnder_eq : T.ginv n * T.ginv (n + 1) * T.g (n + 2) * T.g (n + 1) * T.g n
    = T.g (n + 2) * T.g (n + 1) * T.g n * T.ginv (n + 1) * T.ginv (n + 2) := by
  have key : T.g (n + 1) * T.g n * (T.g (n + 2) * T.g (n + 1) * T.g n)
      = T.g (n + 2) * T.g (n + 1) * T.g n * (T.g (n + 2) * T.g (n + 1)) := by
    calc _ = T.g (n + 1) * (T.g n * T.g (n + 2)) * T.g (n + 1) * T.g n := by simp only [mul_assoc]
      _ = T.g (n + 1) * T.g (n + 2) * (T.g n * T.g (n + 1) * T.g n) := by
          rw [hx.eq]; simp only [mul_assoc]
      _ = (T.g (n + 1) * T.g (n + 2) * T.g (n + 1)) * T.g n * T.g (n + 1) := by
          rw [← hbr n]; simp only [mul_assoc]
      _ = T.g (n + 2) * T.g (n + 1) * (T.g (n + 2) * T.g n) * T.g (n + 1) := by
          rw [← hbr (n + 1)]; simp only [mul_assoc]
      _ = _ := by rw [← hx.eq]; simp only [mul_assoc]
  have l : T.ginv n * T.ginv (n + 1) * (T.g (n + 1) * T.g n) = 1 := by
    rw [mul_assoc, ← mul_assoc (T.ginv (n + 1)), T.ginv_mul, one_mul, T.ginv_mul]
  have r : T.g (n + 2) * T.g (n + 1) * (T.ginv (n + 1) * T.ginv (n + 2)) = 1 := by
    rw [mul_assoc, ← mul_assoc (T.g (n + 1)), T.mul_ginv, one_mul, T.mul_ginv]
  calc T.ginv n * T.ginv (n + 1) * T.g (n + 2) * T.g (n + 1) * T.g n
      = T.ginv n * T.ginv (n + 1) * (T.g (n + 2) * T.g (n + 1) * T.g n)
          * (T.g (n + 2) * T.g (n + 1) * (T.ginv (n + 1) * T.ginv (n + 2))) := by
        rw [r, mul_one]; simp only [mul_assoc]
    _ = T.ginv n * T.ginv (n + 1) * (T.g (n + 2) * T.g (n + 1) * T.g n * (T.g (n + 2) * T.g (n + 1)))
          * (T.ginv (n + 1) * T.ginv (n + 2)) := by simp only [mul_assoc]
    _ = T.ginv n * T.ginv (n + 1) * (T.g (n + 1) * T.g n) * (T.g (n + 2) * T.g (n + 1) * T.g n)
          * (T.ginv (n + 1) * T.ginv (n + 2)) := by rw [← key]; simp only [mul_assoc]
    _ = _ := by rw [l, one_mul]; simp only [mul_assoc]

include hq hbr hx in
theorem tr_longUnder {b₀ : A} (h0 : b₀ ∈ T.H n) (cy : Commute b₀ (T.g (n + 1)))
    (cw : Commute b₀ (T.g (n + 2))) (v s : Fin 6 → R) :
    T.tr (b₀ * emb (T.g n) (T.g (n + 1)) v * emb (T.g (n + 1)) (T.g (n + 2)) s
        * (T.ginv n * T.ginv (n + 1) * T.g (n + 2) * T.g (n + 1) * T.g n))
      = T.tr b₀ * longUnder h T.z v s := by
  have up := T.H_mono (show n ≤ n + 2 by omega) h0
  have mx : T.g n ∈ T.H (n + 2) := T.H_mono (by omega) (T.g_mem n)
  have my : T.g (n + 1) ∈ T.H (n + 2) := T.g_mem (n + 1)
  have mi : T.ginv (n + 1) ∈ T.H (n + 2) := T.ginv_mem (n + 1)
  have p1 := tr_phi h T hq hbr hx (Subalgebra.mul_mem _ up mi) mx v (mulσ₀ h (mulσ₁ h s))
  have p2 := tr_psi h T hq hbr (Subalgebra.mul_mem _ up mi) mx v (mulσ₀ h (mulσ₁ h s))
  have iy := T.gen_inv_eq_of_quadratic (n + 1) h (hq _)
  have iw := T.gen_inv_eq_of_quadratic (n + 2) h (hq _)
  have hi : emb (T.g (n + 1)) (T.g (n + 2)) (mulσ₀ h (mulσ₁ h s))
      = emb (T.g (n + 1)) (T.g (n + 2)) s * T.g (n + 2) * T.g (n + 1) := by
    rw [emb_mul_y h (hq (n + 2)) (hbr (n + 1)), emb_mul_x h (hq (n + 1))]
  have E : ∀ f : Fin 6 → R, T.tr (b₀ * T.ginv (n + 1) * emb (T.g n) (T.g (n + 1)) f * T.g n)
      = T.tr b₀ * (trM T.z h (lmul₁ h (mulσ₀ h f)) - h * trM T.z h (mulσ₀ h f)) := fun f => by
    rw [mul_assoc _ _ (T.g n), emb_mul_x h (hq n), iy, mul_sub, sub_mul, mul_smul_comm, mul_one,
      smul_mul_assoc, map_sub, map_smul, smul_eq_mul, mul_assoc b₀, mul_emb h (hq n) (hq (n + 1)) (hbr n),
      tr_left h T hq h0, tr_left h T hq h0]
    ring
  have key : T.tr (b₀ * emb (T.g n) (T.g (n + 1)) v * emb (T.g (n + 1)) (T.g (n + 2)) s
        * (T.ginv n * T.ginv (n + 1) * T.g (n + 2) * T.g (n + 1) * T.g n))
      = T.tr (b₀ * T.ginv (n + 1) * (T.ginv (n + 2) * emb (T.g n) (T.g (n + 1)) v
          * emb (T.g (n + 1)) (T.g (n + 2)) (mulσ₀ h (mulσ₁ h s))) * T.g n) := by
    have cc : T.ginv (n + 1) * T.ginv (n + 2) * b₀ = b₀ * (T.ginv (n + 1) * T.ginv (n + 2)) := by
      have c1 : Commute b₀ (T.ginv (n + 1)) := by
        rw [iy]; exact cy.sub_right ((Commute.one_right b₀).smul_right h)
      have c2 : Commute b₀ (T.ginv (n + 2)) := by
        rw [iw]; exact cw.sub_right ((Commute.one_right b₀).smul_right h)
      exact (c1.mul_right c2).eq.symm
    rw [longUnder_eq T hbr hx, hi,
      show b₀ * emb (T.g n) (T.g (n + 1)) v * emb (T.g (n + 1)) (T.g (n + 2)) s
        * (T.g (n + 2) * T.g (n + 1) * T.g n * T.ginv (n + 1) * T.ginv (n + 2))
        = b₀ * emb (T.g n) (T.g (n + 1)) v * emb (T.g (n + 1)) (T.g (n + 2)) s
        * T.g (n + 2) * T.g (n + 1) * T.g n * (T.ginv (n + 1) * T.ginv (n + 2)) by simp only [mul_assoc],
      T.tr_mul_comm]
    congr 1
    simp only [← mul_assoc] at cc ⊢
    rw [cc]
  have sp : ∀ B C : A, b₀ * T.ginv (n + 1) * (T.ginv (n + 2) * B * C) * T.g n
      = b₀ * T.ginv (n + 1) * (T.g (n + 2) * B * C) * T.g n
        - h • (b₀ * T.ginv (n + 1) * (B * C) * T.g n) := fun B C => by
    rw [iw]; simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul]
  have nsm : ∀ u u' : Fin 6 → R, emb (T.g n) (T.g (n + 1)) (u - h • u')
      = emb (T.g n) (T.g (n + 1)) u - h • emb (T.g n) (T.g (n + 1)) u' := fun u u' => by
    rw [sub_eq_add_neg, ← neg_smul, emb_add, emb_smul, neg_smul, ← sub_eq_add_neg]
  rw [key, sp, map_sub, map_smul, smul_eq_mul, p1, p2, longUnder, ← E, nsm]
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, map_sub, map_smul, smul_eq_mul]

include hbr in
/-- The bridge generator around the last letter of the carrying word, under. -/
theorem tr_conj_under {X Z : A} (hX : X ∈ T.H (n + 1)) (hZ : Z ∈ T.H (n + 1)) :
    T.tr (X * (T.ginv n * T.g (n + 1) * T.g n * T.g (n + 1)) * Z) = T.z * T.tr (X * T.g n * Z) := by
  have e : T.ginv n * T.g (n + 1) * T.g n * T.g (n + 1) = T.g (n + 1) * T.g n := by
    rw [mul_assoc (T.ginv n), mul_assoc (T.ginv n), hbr n, mul_assoc (T.g n), ← mul_assoc, T.ginv_mul, one_mul]
  have := tr_mid T hX (Subalgebra.mul_mem _ (T.g_mem n) hZ)
  rw [e]
  simpa only [mul_assoc] using this

/-- The defect of the bond from the first to the third nucleon, under the second. -/
def defectUnder (z : R) (i : ℕ) (s : Fin 6 → R) : R :=
  z * longUnder h z (vert h i) s - (h * z + 1) * bond h z s i

variable (hfar : ∀ i j, i + 2 ≤ j → T.g i * T.g j = T.g j * T.g i)

include hq hbr hfar in
theorem defect_under {b₀ : A} (h0 : b₀ ∈ T.H n) (cy : Commute b₀ (T.g (n + 1)))
    (cw : Commute b₀ (T.g (n + 2))) (i : ℕ) (s : Fin 6 → R) :
    defect T (n + 3) (b₀ * (T.g n * T.ginv (n + 1)) ^ i * emb (T.g (n + 1)) (T.g (n + 2)) s
        * (T.ginv n * T.ginv (n + 1) * T.ginv (n + 2))) (T.g (n + 2) * T.g (n + 1) * T.g n)
      = T.tr b₀ * defectUnder h T.z i s := by
  have hx : Commute (T.g n) (T.g (n + 2)) := hfar _ _ le_rfl
  have L := tr_longUnder h T hq hbr hx h0 cy cw (vert h i) s
  have B := tr_bond h T hq hbr h0 s i
  rw [← vert_eq h T hq (hbr n)] at L
  have mg : ∀ m ≤ n + 2, T.g m ∈ T.H (n + 3) := fun m hm => T.H_mono (by omega) (T.g_mem m)
  have mi : ∀ m ≤ n + 2, T.ginv m ∈ T.H (n + 3) := fun m hm => T.H_mono (by omega) (T.ginv_mem m)
  have M : ∀ {a b : A}, a ∈ T.H (n + 3) → b ∈ T.H (n + 3) → a * b ∈ T.H (n + 3) :=
    fun ha hb => Subalgebra.mul_mem _ ha hb
  have ha : b₀ * (T.g n * T.ginv (n + 1)) ^ i * emb (T.g (n + 1)) (T.g (n + 2)) s ∈ T.H (n + 3) :=
    M (M (T.H_mono (by omega) h0) (Subalgebra.pow_mem _ (M (mg n (by omega)) (mi _ (by omega))) i))
      (NucleonTransportedBond.emb_mem T (mg _ (by omega)) (mg _ le_rfl) s)
  set a := b₀ * (T.g n * T.ginv (n + 1)) ^ i * emb (T.g (n + 1)) (T.g (n + 2)) s
  have ci : ∀ m < n + 2, Commute (T.g m) (T.g (n + 3)) := fun m hm =>
    NucleonTransportedBond.far_commute T hfar (n := n + 2) le_rfl
      (Algebra.subset_adjoin ⟨m, hm, .inl rfl⟩)
  have cj : T.g (n + 1) * T.g n * T.g (n + 3) = T.g (n + 3) * (T.g (n + 1) * T.g n) :=
    ((ci (n + 1) (by omega)).mul_left (ci n (by omega))).eq
  have C := tr_conj_under T (n := n + 2) hbr (M ha (M (mi n (by omega)) (mi (n + 1) (by omega))))
    (M (mg (n + 1) (by omega)) (mg n (by omega)))
  have K : T.ginv n * T.ginv (n + 1) * T.ginv (n + 2) * (T.g (n + 2) * T.g (n + 1) * T.g n) = 1 := by
    calc _ = T.ginv n * (T.ginv (n + 1) * (T.ginv (n + 2) * T.g (n + 2)) * T.g (n + 1)) * T.g n := by
          simp only [mul_assoc]
      _ = 1 := by rw [T.ginv_mul, mul_one, T.ginv_mul, mul_one, T.ginv_mul]
  have S : T.tr (a * (T.g (n + 3) * T.g (n + 3))) = (h * T.z + 1) * T.tr a := by
    rw [hq, mul_add, mul_smul_comm, mul_one, map_add, map_smul, smul_eq_mul, T.markov (n + 3) a ha]; ring
  rw [defect, mul_assoc a _ (T.g (n + 2) * T.g (n + 1) * T.g n), K, mul_one, S]
  rw [show a * (T.ginv n * T.ginv (n + 1) * T.ginv (n + 2)) * T.g (n + 3)
        * (T.g (n + 2) * T.g (n + 1) * T.g n) * T.g (n + 3)
      = a * (T.ginv n * T.ginv (n + 1)) * (T.ginv (n + 2) * T.g (n + 3) * T.g (n + 2)
        * (T.g (n + 1) * T.g n * T.g (n + 3))) by simp only [mul_assoc], cj]
  rw [show a * (T.ginv n * T.ginv (n + 1)) * (T.ginv (n + 2) * T.g (n + 3) * T.g (n + 2)
        * (T.g (n + 3) * (T.g (n + 1) * T.g n)))
      = a * (T.ginv n * T.ginv (n + 1)) * (T.ginv (n + 2) * T.g (n + 3) * T.g (n + 2) * T.g (n + 3))
        * (T.g (n + 1) * T.g n) by simp only [mul_assoc]]
  rw [show n + 3 = n + 2 + 1 from rfl, C,
    show a * (T.ginv n * T.ginv (n + 1)) * T.g (n + 2) * (T.g (n + 1) * T.g n)
      = a * (T.ginv n * T.ginv (n + 1) * T.g (n + 2) * T.g (n + 1) * T.g n) by simp only [mul_assoc], L, B,
    defectUnder]
  ring

include hq hbr hfar in
/-- **Three nucleons with all three pairs bonded**, the bond from the first to the third carried under the second. -/
theorem tr_all_pairs_under {b₀ : A} (h0 : b₀ ∈ T.H n) (c1 : ∀ m, n + 1 ≤ m → Commute b₀ (T.g m))
    (s s' : Fin 6 → R) (i j k : ℕ) :
    T.tr (b₀ * (T.g n * T.ginv (n + 1)) ^ i * emb (T.g (n + 1)) (T.g (n + 2)) s
        * (T.ginv n * T.ginv (n + 1) * T.ginv (n + 2) * (T.g (n + 3) * T.ginv (n + 4)) ^ j
          * (T.g (n + 2) * T.g (n + 1) * T.g n))
        * (T.g (n + 3) * T.ginv (n + 4)) ^ k * emb (T.g (n + 4)) (T.g (n + 5)) s')
      = T.tr b₀ * (bond h T.z s i * bond h T.z s' (j + k) + two h T.z s' j k * defectUnder h T.z i s) := by
  have F : ∀ m ≤ n + 2, Commute (T.g m) (T.g (n + 4)) ∧ Commute (T.ginv m) (T.g (n + 4)) := fun m hm =>
    ⟨NucleonTransportedBond.far_commute T hfar (n := n + 3) le_rfl
        (Algebra.subset_adjoin ⟨m, by omega, .inl rfl⟩),
      NucleonTransportedBond.far_commute T hfar (n := n + 3) le_rfl
        (Algebra.subset_adjoin ⟨m, by omega, .inr rfl⟩)⟩
  have mg : ∀ m ≤ n + 2, T.g m ∈ T.H (n + 3) := fun m hm => T.H_mono (by omega) (T.g_mem m)
  have mi : ∀ m ≤ n + 2, T.ginv m ∈ T.H (n + 3) := fun m hm => T.H_mono (by omega) (T.ginv_mem m)
  have M : ∀ {a b : A}, a ∈ T.H (n + 3) → b ∈ T.H (n + 3) → a * b ∈ T.H (n + 3) :=
    fun ha hb => Subalgebra.mul_mem _ ha hb
  have ha : b₀ * (T.g n * T.ginv (n + 1)) ^ i * emb (T.g (n + 1)) (T.g (n + 2)) s ∈ T.H (n + 3) :=
    M (M (T.H_mono (by omega) h0) (Subalgebra.pow_mem _ (M (mg n (by omega)) (mi _ (by omega))) i))
      (NucleonTransportedBond.emb_mem T (mg _ (by omega)) (mg _ le_rfl) s)
  have ca : Commute (b₀ * (T.g n * T.ginv (n + 1)) ^ i * emb (T.g (n + 1)) (T.g (n + 2)) s)
      (T.g (n + 4)) :=
    ((c1 _ (by omega)).mul_left (((F n (by omega)).1.mul_left (F (n + 1) (by omega)).2).pow_left i)).mul_left
      (NucleonTransportedBond.commute_emb (F (n + 1) (by omega)).1.symm (F (n + 2) le_rfl).1.symm s).symm
  have K : T.ginv n * T.ginv (n + 1) * T.ginv (n + 2) * (T.g (n + 2) * T.g (n + 1) * T.g n) = 1 := by
    calc _ = T.ginv n * (T.ginv (n + 1) * (T.ginv (n + 2) * T.g (n + 2)) * T.g (n + 1)) * T.g n := by
          simp only [mul_assoc]
      _ = 1 := by rw [T.ginv_mul, mul_one, T.ginv_mul, mul_one, T.ginv_mul]
  have W := tr_two_bonds h T hq hbr (n := n + 3) ha
    (M (M (mi n (by omega)) (mi (n + 1) (by omega))) (mi _ le_rfl))
    (M (M (mg (n + 2) le_rfl) (mg (n + 1) (by omega))) (mg n (by omega))) K ca
    (((F n (by omega)).2.mul_left (F (n + 1) (by omega)).2).mul_left (F (n + 2) le_rfl).2)
    (((F (n + 2) le_rfl).1.mul_left (F (n + 1) (by omega)).1).mul_left (F n (by omega)).1) s' j k
  rw [defect_under h T hq hbr hfar h0 (c1 _ le_rfl) (c1 _ (by omega)), tr_bond h T hq hbr h0 s i] at W
  rw [show n + 4 = n + 3 + 1 from rfl, show n + 5 = n + 3 + 2 from rfl, W]
  ring

omit [Ring A] [Algebra R A] in
/-- With no bond between the first two nucleons the defect is the same as over. -/
theorem defectUnder_zero (z : R) (s : Fin 6 → R) : defectUnder h z 0 s = -(D h z * bond h z s 0) := by
  rw [defectUnder, longUnder, vert_zero, bond_zero]
  simp only [phi, psi, theta, lmul₁, mulσ₀, mulσ₁, trM, TRM, Fin.sum_univ_six, Pi.add_apply,
    Pi.smul_apply, Pi.sub_apply, smul_eq_mul, at0, at1, at2, at3, at4, at5, red₀, red₁, D]
  ring

end QOU.MassTheory.NucleonAllPairsUnder
