import QOU.Transcendental.QCalculus.ExtendedBloch.RingForm.Turn
import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoExtConj
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.ImRog

/-!
# The mirror image in the extended Bloch group

Complex conjugation is a homomorphism of rings with logarithms from `(ℂ, ℂ, exp)` to itself
(`conjHom`). The mirror image of a hyperbolic manifold has the conjugate shapes and the opposite
orientation, so its class is `mirror p = −conj p`.

* `ringRogers_conj`: the Rogers dilogarithm commutes with conjugation, modulo `π²`.
* `imCls_mirror`, `rePart_mirror`: **the mirror keeps the imaginary part, which is the volume, and changes
  the sign of the real part, which is the Chern–Simons part.**
* `two_nsmul_rePart`: if a class is its own mirror, then twice its real part is zero modulo `π²`.

Archimedean step: T3 flatRogers_conj

-- Ref: [neumann2004] Neumann, Extended Bloch group and the Cheeger-Chern-Simons class, Geom. Topol. 8 (2004) 413-474, §2.
-- Ref: [meyerhoff1986] Meyerhoff, Density of the Chern–Simons invariant for hyperbolic 3-manifolds, §3.
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex QOU.Core.ExtendedBlochRing QOU.MathlibExt ComplexConjugate
open QOU.HyperbolicVolume.Neumann (imCls)

/-- **Conjugation** on the complex numbers with their logarithms. -/
noncomputable def conjHom : Hom complexLog complexLog where
  ring := starRingEnd ℂ
  log := (starRingEnd ℂ).toAddMonoidHom
  ex_log e := by
    refine isLog_complexLog_iff.2 ⟨?_, ?_⟩
    · exact (map_ne_zero _).2 (exp_ne_zero e)
    · change exp (2 * conj e) = conj (exp e) ^ 2
      rw [← exp_conj, two_mul, exp_add, sq]
  sgn_le s hs := by
    refine MonoidHom.mem_ker.2 ?_
    change (Units.map _ s) ^ 2 = 1
    rw [← map_pow, show s ^ 2 = 1 from MonoidHom.mem_ker.1 hs, map_one]

/-- Conjugation modulo `π²`. -/
noncomputable def conjCls : CModPiSq →+ CModPiSq :=
  QuotientAddGroup.map _ _ (starRingEnd ℂ).toAddMonoidHom <| by
    rw [AddSubgroup.zmultiples_le]
    refine AddSubgroup.mem_comap.2 (AddSubgroup.mem_zmultiples_iff.2 ⟨1, ?_⟩)
    change (1 : ℤ) • (Real.pi : ℂ) ^ 2 = conj ((Real.pi : ℂ) ^ 2)
    rw [one_zsmul, map_pow, conj_ofReal]

theorem conjCls_cls (w : ℂ) : conjCls (cls w) = cls (conj w) := rfl

/-- `Li₂` commutes with conjugation away from `(1, ∞)`. -/
theorem cLiTwoExt_conj_of_notCut {z : ℂ} (hz : z ∈ notCut) :
    cLiTwoExt (conj z) = conj (cLiTwoExt z) := by
  by_cases h : z.im = 0
  · have h1 : z.re < 1 := (mem_notCut_iff.1 hz).resolve_left (not_not.2 h)
    have e : z = (z.re : ℂ) := Complex.ext rfl h
    have h2 : (cLiTwoExt z).im = 0 := by
      rw [e]; exact QOU.Archimedean.FiveTermProof.im_cLiTwoExt_ofReal h1.le
    rw [conj_eq_iff_im.2 h, conj_eq_iff_im.2 h2]
  · exact cLiTwoExt_conj h

/-- The logarithm commutes with conjugation on the slit plane. -/
theorem log_conj_of_slit {z : ℂ} (hz : z ∈ slitPlane) : log (conj z) = conj (log z) :=
  log_conj z (mem_slitPlane_iff_arg.1 hz).1

/-- **The Rogers dilogarithm of a conjugate flattening.** -/
theorem flatRogers_conj (t : Flat complexLog) :
    flatRogers (conjHom.flat t) = conjCls (flatRogers t) := by
  have hl := isLift_flat t
  have hL : IsLift (conj t.z, conj t.e, -conj t.f) := isLift_flat (conjHom.flat t)
  have h0 : t.z ≠ 0 := hl.1
  have h1 : 1 - t.z ≠ 0 := sub_ne_zero.2 (Ne.symm hl.2.1)
  have e1 : 1 - conj t.z = conj (1 - t.z) := by rw [map_sub, map_one]
  have c2 : conj (2 : ℂ) = 2 := conj_ofNat 2
  have c6 : conj (6 : ℂ) = 6 := conj_ofNat 6
  change rog (conj t.z, conj t.e, -conj t.f) = conjCls (rog (t.z, t.e, -t.f))
  by_cases hc : t.z ∈ notCut
  · have hc' : conj t.z ∈ notCut := by
      rw [mem_notCut_iff] at hc ⊢
      simpa using hc
    have hs : 1 - t.z ∈ slitPlane := by
      rw [mem_slitPlane_iff]
      rcases mem_notCut_iff.1 hc with h | h
      · right; simpa using h
      · left; simpa using h
    rw [rog_of_notCut hl hc (exp_log h0),
      rog_of_notCut hL hc' (u := conj (log t.z)) (by rw [exp_conj, exp_log h0]), conjCls_cls,
      cLiTwoExt_conj_of_notCut hc, e1, log_conj_of_slit hs]
    congr 1
    simp only [map_sub, map_add, map_div₀, map_mul, map_neg, map_pow, conj_ofReal, c2, c6]
  · have h2 : t.z.im = 0 ∧ 1 ≤ t.z.re := by
      rw [mem_notCut_iff, not_or, not_not, not_lt] at hc
      exact hc
    have hs : t.z ∈ slitPlane := mem_slitPlane_iff.2 (Or.inl (by linarith [h2.2]))
    have hs' : conj t.z ∈ slitPlane := by rwa [conj_eq_iff_im.2 h2.1]
    have hn : 1 - t.z ∈ notCut := mem_notCut_iff.2 (Or.inr (by simp; linarith [h2.2]))
    rw [rog_of_slit hl hs (exp_log h1),
      rog_of_slit hL hs' (v := conj (log (1 - t.z))) (by rw [exp_conj, exp_log h1, e1]),
      conjCls_cls, e1, cLiTwoExt_conj_of_notCut hn, log_conj_of_slit hs]
    congr 1
    simp only [map_sub, map_add, map_div₀, map_mul, map_neg, c2]

/-- **The Rogers dilogarithm commutes with conjugation.** -/
theorem ringRogers_conj (p : ExtPre complexLog) :
    ringRogers (map conjHom p) = conjCls (ringRogers p) := by
  have h : ringRogers.comp (map conjHom) = conjCls.comp ringRogers :=
    ExtPre.hom_ext fun t => by
      rw [AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, map_of]
      exact (ExtPre.lift_of _ _ _).trans
        ((flatRogers_conj t).trans (congrArg conjCls (ExtPre.lift_of _ _ _).symm))
  exact DFunLike.congr_fun h p

/-! ### The real and the imaginary part -/

/-- The real part of a number modulo `π²`. -/
noncomputable def rePart : CModPiSq →+ ℝ ⧸ AddSubgroup.zmultiples (Real.pi ^ 2) :=
  QuotientAddGroup.map _ _ reAddGroupHom <| by
    rw [AddSubgroup.zmultiples_le]
    refine AddSubgroup.mem_comap.2 (AddSubgroup.mem_zmultiples_iff.2 ⟨1, ?_⟩)
    change (1 : ℤ) • Real.pi ^ 2 = ((Real.pi : ℂ) ^ 2).re
    rw [one_zsmul, ← ofReal_pow, ofReal_re]

theorem imCls_conjCls (w : CModPiSq) : imCls (conjCls w) = -imCls w := by
  obtain ⟨w, rfl⟩ := QuotientAddGroup.mk_surjective w
  rfl

theorem rePart_conjCls (w : CModPiSq) : rePart (conjCls w) = rePart w := by
  obtain ⟨w, rfl⟩ := QuotientAddGroup.mk_surjective w
  rfl

/-- **The mirror image**: conjugate shapes and the opposite orientation. -/
noncomputable def mirror : ExtPre complexLog →+ ExtPre complexLog := -map conjHom

/-- The mirror image of a class in the extended Bloch group is in it. -/
theorem mirror_mem {p : ExtPre complexLog} (hp : p ∈ ExtBloch complexLog) :
    mirror p ∈ ExtBloch complexLog := neg_mem (map_mem_extBloch conjHom hp)

/-- **The mirror keeps the imaginary part.** -/
theorem imCls_mirror (p : ExtPre complexLog) :
    imCls (ringRogers (mirror p)) = imCls (ringRogers p) := by
  rw [mirror, AddMonoidHom.neg_apply, map_neg, map_neg, ringRogers_conj, imCls_conjCls, neg_neg]

/-- **The mirror changes the sign of the real part.** -/
theorem rePart_mirror (p : ExtPre complexLog) :
    rePart (ringRogers (mirror p)) = -rePart (ringRogers p) := by
  rw [mirror, AddMonoidHom.neg_apply, map_neg, map_neg, ringRogers_conj, rePart_conjCls]

/-- **A class that is its own mirror has no chirality**: twice its real part is zero modulo `π²`. -/
theorem two_nsmul_rePart {p : ExtPre complexLog} (h : mirror p = p) :
    2 • rePart (ringRogers p) = 0 := by
  have h1 := rePart_mirror p
  rw [h] at h1
  rw [two_nsmul]
  exact eq_neg_iff_add_eq_zero.1 h1

end ExtendedBloch
