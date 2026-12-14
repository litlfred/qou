The idea: in the odd system the unpaired particle blocks one of the $\Omega$ pair slots, and that one lost slot is all that separates it from the average of its even neighbours. Every other part of the energy is linear in the number of pairs, and a second difference removes linear terms.

**The three energies.** [The seniority energy](#lem:quasi-spin-seniority-energy) applied to $\varphi_0$ with $k = m$ and $k = m+1$, and to $\varphi_1$ with $k = m$, gives the three eigenvector statements and the energies
$$
  E_0(m) = -G\,m(\Omega - m + 1), \quad
  E_0(m+1) = -G\,(m+1)(\Omega - m), \quad
  E_1(m) = -G\,m(\Omega - m).
$$
Step 1 of that lemma also counts the particles: $2m$, $2m+2$ and $1 + 2m$.

**The second difference.** The odd energy differs from each even neighbour in one factor only: $E_0(m) - E_1(m) = -G\,m$, since the odd state has one slot fewer for its $m$ pairs, and $E_0(m+1) - E_1(m) = -G\,(\Omega - m)$, since the even state has one pair more. Adding the two,
$$
  E_0(m) + E_0(m+1) - 2E_1(m) = -G\,m - G\,(\Omega - m) = -G\,\Omega ,
$$
and the dependence on $m$ cancels. Halving and changing sign gives $\Delta^{(3)} = G\Omega/2$. $\square$

The algebra stays in the ring, so the Lean statement records $2\Delta^{(3)} = G\Omega$ without dividing by $2$: `pairing_staggering` is the identity above (one `ring` call after unfolding $E_v$), and `quasi_spin_pairing_gap_package` bundles it with the three eigenvector statements from `pairing_eigen`.
