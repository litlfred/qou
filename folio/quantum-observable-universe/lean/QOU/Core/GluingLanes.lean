import QOU.Core.MobiusDivisionRing
import QOU.Core.GluingSpin

/-!
# Face pairings with trivial holonomy around the edges

Let every ideal vertex `m` of every tetrahedron `i` of a gluing carry a vector `U i m` in the plane,
and let the face pairings `M` in `SL(2)` send these vectors to each other up to sign. The holonomy
around an edge multiplies the vectors at both of its ends by the same sign. With the square roots of
`exists_pairingSigns`, the signs of the pairings can be chosen so that every holonomy is `1`.
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {R : Type*} [CommRing R]

/-- The holonomy along an edge, on vectors that follow each other. -/
theorem cycleHol_mulVec {M : Fin n → Fin 4 → SL2 R} {w : Flag n → Fin 2 → R} {c : Flag n → Rˣ}
    (φ : Flag n) (hc : ∀ j, c (G.next^[j] φ) * c (G.next^[j] φ) = 1)
    (hw : ∀ j, (M (G.next^[j] φ).1 (G.next^[j] φ).2.1).1.mulVec (w (G.next^[j] φ)) =
      (c (G.next^[j] φ) : R) • w (G.next^[j + 1] φ)) (N : ℕ) :
    (cycleHol G (fun x => M x.1 x.2) φ N).1.mulVec (w (G.next^[N] φ)) =
      ((∏ j ∈ Finset.range N, c (G.next^[j] φ) : Rˣ) : R) • w φ := by
  induction N with
  | zero =>
    rw [cycleHol_zero, Finset.prod_range_zero, Units.val_one, one_smul]
    exact one_mulVec' _
  | succ N ih =>
    rw [cycleHol_succ, mul_mulVec]
    have := inv_mulVec (congrArg Units.val (hc N)) (hw N)
    rw [exitFace, this, mulVec_smul', ih, smul_smul, Finset.prod_range_succ, mul_comm,
      Units.val_mul]

variable [IsDomain R] [CharZero R]

/-- **Signs that make the holonomy around every edge trivial.** -/
theorem exists_signed_pairing (h : G.WellFormed) (hr : NoReversedEdge G)
    {U : Fin n → Fin 4 → Fin 2 → R} {lam : Fin n → Fin 4 → Fin 4 → Rˣ}
    (hU : ∀ i k l, k ≠ l → (lam i k l : R) = U i k 0 * U i l 1 - U i k 1 * U i l 0)
    {M : Fin n → Fin 4 → SL2 R} (hM : ∀ i k, M (G.partner i k).1 (G.partner i k).2 = (M i k)⁻¹)
    {e : Fin n → Fin 4 → Fin 4 → Rˣ} (he : ∀ i k m, m ≠ k → e i k m * e i k m = 1)
    (hMU : ∀ i k m, m ≠ k →
      (M i k).1.mulVec (U i m) = (e i k m : R) • U (G.partner i k).1 (G.perm i k m))
    {I : Rˣ} (hI : I * I = -1) {q : Fin n × Fin 3 → Rˣ} (hq3 : ∀ i, ∏ c, q (i, c) = I)
    (hq : ∀ i k l, k ≠ l → lam i l (rotFace k l) * lam i k (rotFace l k) =
      q (i, edgeLabel k l) * q (i, edgeLabel k l) * (lam i k (rotFace k l) * lam i l (rotFace l k)))
    (hqe : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → ∏ j ∈ Finset.range (Function.minimalPeriod G.next φ),
      q (edgeKey (G.next^[j] φ)) = -1)
    {s : Fin n × Fin 4 → Rˣ} (hs : ∀ i k l, k ≠ l → s (i, k) * s (i, k) =
      lam i l (rotFace k l) * lam i (rotFace k l) (rotFace l k) * lam i (rotFace l k) l) :
    ∃ x : Fin n × Fin 4 → ℤˣ, (∀ i k, x (G.partner i k) = x (i, k)) ∧
      ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → cycleHol G (fun f => signScalar R (x f) * M f.1 f.2) φ
        (Function.minimalPeriod G.next φ) = 1 := by
  have hinj := perm_injective h
  have hl : ∀ i k l, k ≠ l → lam i l k = -lam i k l := fun i k l hkl => Units.ext (by
    rw [Units.val_neg, hU i k l hkl, hU i l k hkl.symm]
    ring)
  have hel : ∀ i k m m', m ≠ k → m' ≠ k → m ≠ m' →
      e i k m * e i k m' * lam (G.partner i k).1 (G.perm i k m) (G.perm i k m') = lam i m m' :=
      fun i k m m' hm hm' hmm => Units.ext (by
    have := area_mulVec (M i k) (U i m) (U i m')
    rw [hMU i k m hm, hMU i k m' hm'] at this
    rw [Units.val_mul, Units.val_mul, hU i m m' hmm, hU _ _ _ ((hinj i k).ne hmm), ← this]
    simp only [Pi.smul_apply, smul_eq_mul]
    ring)
  have hep : ∀ i k m, m ≠ k →
      e (G.partner i k).1 (G.partner i k).2 (G.perm i k m) = e i k m := fun i k m hm => by
    have hm' : G.perm i k m ≠ (G.partner i k).2 := by
      rw [← h.2.2.1]
      exact (hinj i k).ne hm
    have a1 := inv_mulVec (congrArg Units.val (he i k m hm)) (hMU i k m hm)
    have a2 := hMU (G.partner i k).1 (G.partner i k).2 (G.perm i k m) hm'
    rw [hM, a1, h.2.2.2.1, h.2.1] at a2
    obtain ⟨m', hm2⟩ : ∃ m', m ≠ m' := ⟨k, hm⟩
    have hu := hU i m m' hm2
    have b0 := congrFun a2 0
    have b1 := congrFun a2 1
    simp only [Pi.smul_apply, smul_eq_mul] at b0 b1
    refine Units.ext (mul_right_cancel₀ (lam i m m').ne_zero ?_)
    rw [hu]
    linear_combination U i m' 0 * b1 - U i m' 1 * b0
  obtain ⟨x, hx1, hx2⟩ := exists_pairingSigns h hr hl he hel hep hI hq3 hq hqe hs
  refine ⟨x, hx1, fun φ hφ => ?_⟩
  have hφ' : ∀ j, (G.next^[j] φ).2.1 ≠ (G.next^[j] φ).2.2 := fun j => by
    induction j with
    | zero => exact hφ
    | succ j ih =>
      rw [Function.iterate_succ_apply']
      exact fun e => ih (hinj _ _ e).symm
  -- the two ends of an edge
  let a : Flag n → Fin 4 := fun φ => rotFace φ.2.1 φ.2.2
  let b : Flag n → Fin 4 := fun φ => rotFace φ.2.2 φ.2.1
  let ca : Flag n → Rˣ := fun φ => signUnit R (x (exitFace φ)) * e φ.1 φ.2.1 (a φ)
  let cb : Flag n → Rˣ := fun φ => signUnit R (x (exitFace φ)) * e φ.1 φ.2.1 (b φ)
  have nab : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → a (G.next φ) = G.perm φ.1 φ.2.1 (a φ) ∧
      b (G.next φ) = G.perm φ.1 φ.2.1 (b φ) := fun φ hφ => by
    obtain ⟨-, -, -, -, -, h6, h7, -⟩ := rotFace_table _ _ hφ
    constructor
    · change rotFace (G.perm _ _ _) (G.perm _ _ _) = _
      rw [rotFace_perm h _ _ _ _ hφ.symm, h7]
    · change rotFace (G.perm _ _ _) (G.perm _ _ _) = _
      rw [rotFace_perm h _ _ _ _ hφ, h6]
  have act : ∀ (φ : Flag n) (m : Fin 4), m ≠ φ.2.1 →
      (signScalar R (x (φ.1, φ.2.1)) * M φ.1 φ.2.1).1.mulVec (U φ.1 m) =
        ((signUnit R (x (exitFace φ)) * e φ.1 φ.2.1 m : Rˣ) : R) •
          U (G.next φ).1 (G.perm φ.1 φ.2.1 m) := fun φ m hm => by
    rw [mul_mulVec, hMU _ _ _ hm, signScalar_mulVec, smul_smul]
    rfl
  have sq : ∀ (φ : Flag n) (m : Fin 4), m ≠ φ.2.1 → signUnit R (x (exitFace φ)) * e φ.1 φ.2.1 m *
      (signUnit R (x (exitFace φ)) * e φ.1 φ.2.1 m) = 1 := fun φ m hm => by
    rw [mul_mul_mul_comm, signUnit_sq, he _ _ _ hm, mul_one]
  have pb : ∏ j ∈ Finset.range (Function.minimalPeriod G.next φ), cb (G.next^[j] φ) = 1 := hx2 φ hφ
  have pa : ∏ j ∈ Finset.range (Function.minimalPeriod G.next φ), ca (G.next^[j] φ) = 1 := by
    let L : Flag n → Rˣ := fun φ => lam φ.1 (a φ) (b φ)
    have e1 : ∀ j, ca (G.next^[j] φ) * cb (G.next^[j] φ) * L (G.next^[j + 1] φ) =
        L (G.next^[j] φ) := fun j => by
      obtain ⟨h1, h2, h3, h4, h5, -⟩ := rotFace_table _ _ (hφ' j)
      rw [Function.iterate_succ_apply']
      simp only [ca, cb, L]
      rw [(nab _ (hφ' j)).1, (nab _ (hφ' j)).2, mul_mul_mul_comm, signUnit_sq, one_mul]
      exact hel _ _ _ _ h1 h3 h5
    have e2 : ∀ N, (∏ j ∈ Finset.range N, ca (G.next^[j] φ) * cb (G.next^[j] φ)) *
        L (G.next^[N] φ) = L φ := fun N => by
      induction N with
      | zero => rw [Finset.prod_range_zero, one_mul]; rfl
      | succ N ih => rw [Finset.prod_range_succ, mul_assoc, e1, ih]
    have := e2 (Function.minimalPeriod G.next φ)
    rw [Function.iterate_minimalPeriod] at this
    have := mul_eq_right.1 this
    rwa [Finset.prod_mul_distrib, pb, mul_one] at this
  obtain ⟨h1, h2, h3, h4, h5, -⟩ := rotFace_table _ _ hφ
  have ha := cycleHol_mulVec (M := fun i k => signScalar R (x (i, k)) * M i k)
    (w := fun φ => U φ.1 (a φ)) (c := ca) φ (fun j => sq _ _ (rotFace_table _ _ (hφ' j)).1)
    (fun j => by
      beta_reduce
      rw [Function.iterate_succ_apply', act _ _ (rotFace_table _ _ (hφ' j)).1,
        (nab _ (hφ' j)).1]) (Function.minimalPeriod G.next φ)
  have hb := cycleHol_mulVec (M := fun i k => signScalar R (x (i, k)) * M i k)
    (w := fun φ => U φ.1 (b φ)) (c := cb) φ (fun j => sq _ _ (rotFace_table _ _ (hφ' j)).2.2.1)
    (fun j => by
      beta_reduce
      rw [Function.iterate_succ_apply', act _ _ (rotFace_table _ _ (hφ' j)).2.2.1,
        (nab _ (hφ' j)).2]) (Function.minimalPeriod G.next φ)
  rw [pa, Function.iterate_minimalPeriod, Units.val_one, one_smul] at ha
  rw [pb, Function.iterate_minimalPeriod, Units.val_one, one_smul] at hb
  exact eq_one_of_mulVec (by rw [← hU _ _ _ h5]; exact Units.isUnit _) ha hb

end QOU.Core.AngledGluing
