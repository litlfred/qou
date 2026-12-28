import MathlibExt.KashaevJones.Juxtapose
import QOU.BraidsAndKnots.ConnectedSum.ProductFormula
import QOU.BraidsAndKnots.ConnectedSum.Unknot
import QOU.BraidsAndKnots.KashaevLinkTypes

/-!
# The coloured Jones polynomials multiply under connected sum

For every commutative ring, every unit `r` (`s = r²`) and every colour `N ≥ 1`:

* `openInv_split`: for two braids `a`, `b` side by side with one shared strand, the open trace of `split a b` for an enhanced
  Yang–Baxter operator is the open trace of `a` times the scalar of `b`.
* `colouredJones_split`: `J_N(split a b) = J_N(a) J_N(b)`.
* `colouredJonesR3_connectedSum`: **`J_N(L) = J_N(L₁) J_N(L₂)` for every connected sum `L` of two links `L₁` and `L₂` in `ℝ³`.**
* `colouredJonesR3_unknot`: the unknot has value `1`.
* `exists_connectedSum`: any two links have a connected sum.

By `murakami_murakami`, at a root of `Φ_{4N}` with `N` invertible this is the product formula for Kashaev's invariant.

*Proof.* Close the strands of `b` that `a` does not use. The result acts on the shared strand as the scalar `J_N(b)`, and closing
the rest gives `J_N(a)`. By Alexander's theorem the two summands are closed braids, and then `L` is the closure of a split
braid word (`exists_splitWord_of_isConnectedSum`). ∎

-- Ref: [murakami-murakami2001] §1
-/

set_option autoImplicit false

namespace QOU.LinkCarrier.KashaevJones

open _root_.MathlibExt.KashaevJones QOU.MathlibExt QOU.LinkCarrier QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid PolygonalLink QOU.BraidKnot QOU.Knot.BraidClosure
open QOU.MathlibExt.Braid (exponentSum)

section Enhanced

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] (S : Enhanced R ι)

theorem rep_left (m k : ℕ) (a : Braid m) :
    (S.rep (m + k) (libraryEquiv (m + k) (left m k a))).1 = ups m k (S.rep m (libraryEquiv m a)).1 := by
  have h : ((S.rep (m + k)).comp (libraryEquiv (m + k)).toMonoidHom).comp (left m k) =
      ((Units.map (ups (R := R) (ι := ι) m k).toMonoidHom).comp (S.rep m)).comp (libraryEquiv m).toMonoidHom :=
    hom_ext fun i => Units.ext <| by
      change (S.rep (m + k) (libraryEquiv (m + k) (left m k (σ i)))).1 = ups m k (S.rep m (libraryEquiv m (σ i))).1
      rw [left_σ, libraryEquiv_σ, libraryEquiv_σ, Enhanced.rep, Enhanced.rep, braidRep_σ, braidRep_σ, ups_gen _ _ _ _ i.2]
      rfl
  exact congrArg Units.val (DFunLike.congr_fun h a)

theorem rep_right (m k : ℕ) (b : Braid k) :
    (S.rep (m + k) (libraryEquiv (m + k) (right m k b))).1 = sh m k (S.rep k (libraryEquiv k b)).1 := by
  have h : ((S.rep (m + k)).comp (libraryEquiv (m + k)).toMonoidHom).comp (right m k) =
      ((Units.map (sh (R := R) (ι := ι) m k).toMonoidHom).comp (S.rep k)).comp (libraryEquiv k).toMonoidHom :=
    hom_ext fun i => Units.ext <| by
      change (S.rep (m + k) (libraryEquiv (m + k) (right m k (σ i)))).1 = sh m k (S.rep k (libraryEquiv k (σ i))).1
      rw [right_σ, libraryEquiv_σ, libraryEquiv_σ, Enhanced.rep, Enhanced.rep, braidRep_σ, braidRep_σ, sh_gen _ _ _ _ i.2]
      rfl
  exact congrArg Units.val (DFunLike.congr_fun h b)

theorem writhe_library_split {m k : ℕ} (a : Braid m) (b : Braid k) :
    MarkovMoveInvariance.writhe (m + k) (libraryEquiv (m + k) (split a b)) =
      MarkovMoveInvariance.writhe m (libraryEquiv m a) + MarkovMoveInvariance.writhe k (libraryEquiv k b) := by
  have h1 : ((exponentSum (m + k)).comp (libraryEquiv (m + k)).toMonoidHom).comp (left m k) =
      (exponentSum m).comp (libraryEquiv m).toMonoidHom := hom_ext fun i => by
    change exponentSum (m + k) (libraryEquiv (m + k) (left m k (σ i))) =
      exponentSum m (libraryEquiv m (σ i))
    rw [left_σ, libraryEquiv_σ, libraryEquiv_σ]
    exact (MarkovMoveInvariance.writhe_σ (m + k) (i.castAdd k)).trans (MarkovMoveInvariance.writhe_σ m i).symm
  have h2 : ((exponentSum (m + k)).comp (libraryEquiv (m + k)).toMonoidHom).comp (right m k) =
      (exponentSum k).comp (libraryEquiv k).toMonoidHom := hom_ext fun i => by
    change exponentSum (m + k) (libraryEquiv (m + k) (right m k (σ i))) =
      exponentSum k (libraryEquiv k (σ i))
    rw [right_σ, libraryEquiv_σ, libraryEquiv_σ]
    exact (MarkovMoveInvariance.writhe_σ (m + k) (i.natAdd m)).trans (MarkovMoveInvariance.writhe_σ k i).symm
  rw [split, _root_.map_mul, MarkovMoveInvariance.writhe_mul]
  exact congrArg₂ (· + ·) (congrArg Multiplicative.toAdd (DFunLike.congr_fun h1 a))
    (congrArg Multiplicative.toAdd (DFunLike.congr_fun h2 b))

/-- **The open trace of two braids that share one strand**, for every enhanced Yang–Baxter operator: if `b` closes to the scalar
`c`, then `split a b` closes to `β c` times the open trace of `a`. -/
theorem openInv_split {m k : ℕ} (a : Braid m) (b : Braid k) {c : R} (hc : S.openInv k (libraryEquiv k b) = c • 1) :
    S.openInv (m + k) (libraryEquiv (m + k) (split a b)) = ((S.be : R) * c) • S.openInv m (libraryEquiv m a) := by
  set u : Rˣ := S.al ^ (-MarkovMoveInvariance.writhe k (libraryEquiv k b)) * S.be ^ (-((k : ℤ) + 1)) with hu
  have h : openTr S.mu k (S.rep k (libraryEquiv k b)).1 = (((u⁻¹ : Rˣ) : R) * c) • 1 := by
    rw [mul_smul, ← hc, Enhanced.openInv, ← hu, smul_smul, Units.inv_mul, one_smul]
  have e : (S.rep (m + k) (libraryEquiv (m + k) (split a b))).1 =
      ups m k (S.rep m (libraryEquiv m a)).1 * sh m k (S.rep k (libraryEquiv k b)).1 := by
    rw [split, _root_.map_mul (libraryEquiv (m + k)), _root_.map_mul (S.rep (m + k)), Units.val_mul, rep_left, rep_right]
  rw [Enhanced.openInv, e, openTr_ups_mul_sh_of_scalar _ _ _ _ h, Enhanced.openInv, smul_smul, smul_smul, writhe_library_split]
  congr 1
  have key : ∀ x y : ℤ, S.al ^ (-(x + y)) * S.be ^ (-(((m + k : ℕ) : ℤ) + 1)) * (S.al ^ (-y) * S.be ^ (-((k : ℤ) + 1)))⁻¹ =
      S.be * (S.al ^ (-x) * S.be ^ (-((m : ℤ) + 1))) := fun x y => by
    rw [mul_inv_eq_iff_eq_mul, show -(x + y) = -x + -y by ring,
      show -(((m + k : ℕ) : ℤ) + 1) = 1 + -((m : ℤ) + 1) + -((k : ℤ) + 1) by push_cast; ring, zpow_add, zpow_add, zpow_add,
      zpow_one]
    ac_rfl
  rw [← mul_assoc, ← Units.val_mul, hu, key, Units.val_mul]
  ring

end Enhanced

variable {R : Type*} [CommRing R] (N : ℕ) [NeZero N] (r : Rˣ)

/-- **`J_N(split a b) = J_N(a) J_N(b)`.** -/
theorem colouredJones_split {m k : ℕ} (a : Braid m) (b : Braid k) :
    colouredJones N r (lib ⟨m + k, split a b⟩) = colouredJones N r (lib ⟨m, a⟩) * colouredJones N r (lib ⟨k, b⟩) := by
  have h := openInv_split (jonesEnh N r) a b (jonesEnh_openInv N r k (libraryEquiv k b))
  rw [jonesEnh_openInv, jonesEnh_openInv, jonesEnh_be, Units.val_one, one_mul, smul_smul, mul_comm] at h
  exact smul_one_injective (J := Strand (Fin N) 1) h

/-- The value on a closed braid. -/
theorem colouredJonesR3_close (a : AnyBraid) : colouredJonesR3 N r (linkTypes.close a) = colouredJones N r (lib a) :=
  colouredJonesLink_close linkTypes markovTheorem_linkTypes alexanderTheorem_linkTypes N r a

theorem colouredJonesR3_of_closureLink {L : PolygonalLink ℝ (Fin 3 → ℝ)} (h0 : 0 < L.k) {m : ℕ}
    {M : List (Fin m × Bool)} (h : DeltaEquiv L (closureLink (toBraidWord M))) :
    colouredJonesR3 N r ⟨⟦L⟧, h0⟩ = colouredJones N r (lib ⟨m, ofWord M⟩) := by
  rw [← colouredJonesR3_close]
  congr 1
  refine Subtype.ext ?_
  show (⟦L⟧ : LinkClass) = braidLink m (ofWord M)
  rw [braidLink_mk]
  exact Quotient.sound h

/-- **The coloured Jones polynomials multiply under connected sum**, for all links in `ℝ³`, over every commutative ring. -/
theorem colouredJonesR3_connectedSum {L L₁ L₂ : PolygonalLink ℝ (Fin 3 → ℝ)}
    (h : IsConnectedSum L L₁ L₂) (h0 : 0 < L.k) (h1 : 0 < L₁.k) (h2 : 0 < L₂.k) :
    colouredJonesR3 N r ⟨⟦L⟧, h0⟩ = colouredJonesR3 N r ⟨⟦L₁⟧, h1⟩ * colouredJonesR3 N r ⟨⟦L₂⟧, h2⟩ := by
  obtain ⟨n₁, v₁, e₁⟩ := exists_closureLink L₁
  obtain ⟨n₂, v₂, e₂⟩ := exists_closureLink L₂
  obtain ⟨k, b, w₁, w₂, a₁, a₂, a⟩ := exists_splitWord_of_isConnectedSum h e₁ e₂
  obtain ⟨M₁, rfl⟩ := exists_toBraidWord w₁
  obtain ⟨M₂, rfl⟩ := exists_toBraidWord w₂
  obtain ⟨M, hM, hs⟩ := splitWord_toBraidWord M₁ M₂
  rw [← hM] at a
  rw [colouredJonesR3_of_closureLink N r h0 a, colouredJonesR3_of_closureLink N r h1 a₁,
    colouredJonesR3_of_closureLink N r h2 a₂, hs, colouredJones_split]

/-- The closure of the braid with one strand has value `1`. -/
theorem colouredJonesR3_close_one : colouredJonesR3 N r (linkTypes.close ⟨0, 1⟩) = 1 := by
  rw [colouredJonesR3_close]
  refine smul_one_injective (J := Strand (Fin N) 1) ((jonesEnh_openInv N r 0 (libraryEquiv 0 1)).symm.trans ?_)
  rw [_root_.map_one, Enhanced.openInv, _root_.map_one, jonesEnh_be]
  simp [MarkovMoveInvariance.writhe, openTr]

/-- The unknot has value `1`. -/
theorem colouredJonesR3_unknot {U : PolygonalLink ℝ (Fin 3 → ℝ)} (h0 : 0 < U.k) (h : DeltaEquiv U QOU.MathlibExt.PL.unknot) :
    colouredJonesR3 N r ⟨⟦U⟧, h0⟩ = 1 := by
  rw [colouredJonesR3_of_closureLink N r h0 (m := 0) (M := []) (Relation.EqvGen.trans _ _ _ h (Relation.EqvGen.symm _ _ closureLink_one_deltaEquiv_unknot)),
    ← colouredJonesR3_close]
  exact colouredJonesR3_close_one N r

/-- A closed braid word has a component. -/
theorem closureLink_k_pos {m : ℕ} (w : BraidWord (m + 1)) : 0 < (closureLink w).k := by
  obtain ⟨b, hb⟩ := exists_braidLink_eq w
  have h := card_braidLink_pos ⟨m, b⟩
  rwa [hb, LinkClass.card_mk] at h

/-- **Any two links have a connected sum.** -/
theorem exists_connectedSum {L₁ L₂ : PolygonalLink ℝ (Fin 3 → ℝ)} (h1 : 0 < L₁.k) (h2 : 0 < L₂.k) :
    ∃ L : PolygonalLink ℝ (Fin 3 → ℝ), 0 < L.k ∧ IsConnectedSum L L₁ L₂ := by
  have word : ∀ {K : PolygonalLink ℝ (Fin 3 → ℝ)}, 0 < K.k → ∃ (m : ℕ) (w : BraidWord (m + 1)), DeltaEquiv (closureLink w) K := by
    intro K hK
    obtain ⟨⟨m, b⟩, ha⟩ := alexanderTheorem_linkTypes (⟨⟦K⟧, hK⟩ : linkTypes.carrier)
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective b
    refine ⟨m, toBraidWord g.toWord, Quotient.exact (?_ : (⟦_⟧ : LinkClass) = ⟦K⟧)⟩
    rw [← braidLink_mk]
    exact (congrArg (fun x => braidLink m (QuotientGroup.mk x)) FreeGroup.mk_toWord).trans (congrArg Subtype.val ha)
  obtain ⟨m, w, e⟩ := word h1
  obtain ⟨n, v, f⟩ := word h2
  exact ⟨closureLink (splitWord w v), closureLink_k_pos _, (isConnectedSum_closureLink w v).congr (Relation.EqvGen.refl _) e f⟩

end QOU.LinkCarrier.KashaevJones
