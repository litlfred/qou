import MathlibExt.KashaevJones.KashaevInvariant
import QOU.BraidsAndKnots.LinkCarrierMarkovBridge

/-!
# From braids to links: the coloured Jones polynomial and Kashaev's invariant

Let `M` be a link model (`LinkModel`: a set of links with a closure map from braids) in which Markov's and Alexander's
theorems hold. Then the invariants of braids of `MathlibExt/KashaevJones` are functions on links:

* `colouredJonesLink`: the `N`-dimensional coloured Jones polynomial of a link, for every unit `r` of every commutative ring;
  `colouredJonesLink_close` is its value on a closed braid.
* `existsUnique_kashaevLink`: for `r` a root of `Φ_{4N}` and `N` invertible, there is exactly one function `K` on links with
  `T_{S_K,1}(b) = K(closure of b) · id` for every braid `b`, and it is `colouredJonesLink` at `r`.

The two hypotheses on `M` are theorems for the nonempty polygonal links in `ℝ³`; see `KashaevLinkTypes.lean`.

-- Ref: [murakami-murakami2001] Theorem 4.9
-/

set_option autoImplicit false

namespace QOU.LinkCarrier.KashaevJones

open _root_.MathlibExt.KashaevJones QOU.MathlibExt QOU.MathlibExt.Braid QOU.LinkCarrier

/-- A braid of the link carrier as a braid of the library. -/
def lib (a : AnyBraid) : Σ n, BraidGroup n := ⟨a.1, libraryEquiv a.1 a.2⟩

/-- Markov equivalence in the carrier gives Markov equivalence in the library. -/
theorem lib_markov {a b : AnyBraid} (h : MarkovEquiv a b) : MarkovMoveInvariance.MarkovEquiv (lib a) (lib b) := by
  induction h with
  | rel a b h => exact .symm _ _ (.rel _ _ ((markovStep_iff a b).1 h))
  | refl a => exact .refl _
  | symm a b _ ih => exact .symm _ _ ih
  | trans a b c _ _ h1 h2 => exact .trans _ _ _ h1 h2

variable {R : Type*} [CommRing R] (M : LinkModel) (hM : MarkovTheorem M) (hA : AlexanderTheorem M) (N : ℕ) [NeZero N]
  (r : Rˣ)

/-- **The coloured Jones polynomial of a link** (dimension `N`, `s = r²`, value `1` on the unknot). -/
noncomputable def colouredJonesLink (x : M.carrier) : R :=
  Quot.lift (fun a => colouredJones N r (lib a)) (fun _ _ h => colouredJones_markov N r (lib_markov (.rel _ _ h)))
    ((closureEquiv M hM hA).symm x)

theorem colouredJonesLink_close (a : AnyBraid) :
    colouredJonesLink M hM hA N r (M.close a) = colouredJones N r (lib a) := by
  exact congrArg (Quot.lift (fun a => colouredJones N r (lib a)) (fun _ _ h => colouredJones_markov N r (lib_markov (.rel _ _ h))))
    ((closureEquiv M hM hA).symm_apply_apply (Quot.mk _ a))

variable {N r} [Invertible (N : R)] (hr : (Polynomial.cyclotomic (4 * N) R).IsRoot (r : R))

/-- `T_{S_K,1}(b)` is the coloured Jones polynomial of the closure of `b`. -/
theorem kashaevEnh_close (a : AnyBraid) :
    (kashaevEnh hr).openInv a.1 (libraryEquiv a.1 a.2) = colouredJonesLink M hM hA N r (M.close a) • 1 := by
  rw [kashaevEnh_openInv, colouredJonesLink_close]; rfl

/-- A function on links that gives Kashaev's invariant of every closed braid is the coloured Jones polynomial at `r`. -/
theorem kashaevLink_eq (K : M.carrier → R)
    (hK : ∀ a : AnyBraid, (kashaevEnh hr).openInv a.1 (libraryEquiv a.1 a.2) = K (M.close a) • 1) :
    K = colouredJonesLink M hM hA N r := by
  funext x
  obtain ⟨a, rfl⟩ := hA x
  exact smul_one_injective (J := Strand (Fin N) 1) ((hK a).symm.trans (kashaevEnh_close M hM hA hr a))

include hM hA in
/-- **Theorem 4.9 for links.** Kashaev's enhanced operator defines exactly one function on links; by `kashaevLink_eq` it is
the `N`-dimensional coloured Jones polynomial at `r`. -/
theorem existsUnique_kashaevLink : ∃! K : M.carrier → R,
    ∀ a : AnyBraid, (kashaevEnh hr).openInv a.1 (libraryEquiv a.1 a.2) = K (M.close a) • 1 :=
  ⟨_, kashaevEnh_close M hM hA hr, kashaevLink_eq M hM hA hr⟩

end QOU.LinkCarrier.KashaevJones
