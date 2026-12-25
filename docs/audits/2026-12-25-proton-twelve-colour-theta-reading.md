# The proton 12 as the classical colour theta web (2026-12-25)

Thread "Derive the 12 in the proton mass formula". Bean qou-694w. This audit records a reading only: no paper text, Lean, q₀ or number changes. Whether to state it as a named Lean hypothesis is waiting on an owner card.

## Literature
- G. Kuperberg, *Spiders for rank 2 Lie algebras*, Comm. Math. Phys. 180 (1996) 109–151, arXiv:q-alg/9712003, A₂ web rules: a closed loop is [3], and a bigon reduces to −[2] times an edge.
- Dimofte–Garoufalidis, arXiv:1202.6268, §1.7: S₂ is defined only modulo (1/24)ℤ.
- Corpus: `ProtonConstantNoGo` ("a derivation has to supply the value at zero volume"); #18780 (the constant is an exact integer, and its q-analogues are ruled out); #19202 (census of the readings of 12); #15450 and #15492 (readings R1–R3, the muon test, and the 12 Selected).

## The reading
In the A₂ spider, the colour-singlet baryon web is the theta graph: two trivalent vertices (ε and ε̄) joined by three edges. It is a bigon closed into a loop, so

  θ_{A₂}(q) = −[2]·[3] = −[3]!   (`computations/probes/proton_twelve_colour_theta/theta_a2.py`, exact).

The [3]! inside F_Bor = |tr_M(β_Bor)|·[3]!/q³ is therefore, up to sign, the whole colour theta, not only its [3]. This is consistent with the Deligne-factor conjecture of #15575 (qou-ijqk), under which colour is a separate factor W.

As a Laurent polynomial θ has **no constant term**, so the colour factor carries no constant of its own. Its classical value is θ(1) = −6, sign included. So

  −12 = a·θ_{A₂}(1),  with a = 2 the proved cover ratio (Vol(M_V) = 2·Vol(4₁)).

## How it sits with the rest
- **Zero-volume value.** `ProtonConstantNoGo` proves that the constant is the mass at zero readout and that the pole term cannot supply it. The reading supplies it from a different source, the colour web evaluated classically, which is the kind of "rational invariant of another origin" that file leaves open.
- **Exact integer.** #18780 and #19202 show that every q-deformation of 12 is excluded, so the constant is classical. The reading uses θ at q = 1, not θ(q), which matches.
- **Muon test.** The muon is colourless and has no colour web, so the reading gives the muon law no constant, as the corpus law has. The vacuum-subtraction form of R3 (subtracting 2F_Bor at δ = 2) fails here, because F_μ(1) ≠ 0. R1 (the arithmetic index) also fails. R2 (tetrahedra) passes, but it carries no sign.
- **Sign.** Kuperberg's −[2] bigon gives the minus sign of the 12 directly. No other reading on record produces the sign.

## What it is not
It is not a derivation. Nothing yet says why the classical value θ(1), and not θ(q), multiplies m_e, or why the cover ratio a = 2 multiplies it. Those two facts are exactly what a proof has to supply. Under the owner's tap of 2026-12-18 the 12 stays **Selected**. If the owner approves, the proposed record is a Lean class with no instance (constant = a·θ_{A₂}(1)·m_e), next to `TetrahedronVacuum`, together with the proved identity θ = −[2][3] over a commutative ring.
