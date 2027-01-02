*Let $F$ be a field, $q \in F$, $q \ne 0$, $h = q - q^{-1}$. Let $V = F^2$ with basis $u, d$, and let $E, F_-, K$ act on $V$ by $Ed = u$, $Eu = 0$, $F_-u = d$, $F_-d = 0$, $Ku = qu$, $Kd = q^{-1}d$, and on tensor powers of $V$ through*
$$
  \Delta E = E \otimes K + 1 \otimes E, \qquad \Delta F_- = F_- \otimes 1 + K^{-1} \otimes F_-, \qquad \Delta K = K \otimes K .
$$
*Let $C_n = h^2F_-E + qK + q^{-1}K^{-1}$ on $V^{\otimes n}$. Let $\check R$ act on $V \otimes V$ by $\check R(uu) = q\,uu$, $\check R(dd) = q\,dd$, $\check R(ud) = du$, $\check R(du) = ud + h\,du$, and let $\check R_i$ act on the strands $i, i+1$.*

*Let $W = V^{\otimes 3}$, and let $P_{\mathrm p}$ and $P_{\mathrm n}$ be the projections of $W$ on the span of the basis vectors with two factors $u$, and with one factor $u$. On $W \otimes W = V^{\otimes 6}$ let*
$$
  X = C_6 - C_3 \otimes 1 - 1 \otimes C_3, \qquad B = \check R_3\check R_4\check R_5\,\check R_2\check R_3\check R_4\,\check R_1\check R_2\check R_3, \qquad M = B^2 .
$$
*For operators $w, w'$ on $W$ and $Y$ on $W \otimes W$ put, for $a \in \{\mathrm p, \mathrm n\}$,*
$$
  T_a(w, w'; Y) = \operatorname{tr}\bigl((P_aKw \otimes P_aKw')\,Y\bigr) .
$$

*Let $w$ and $w'$ be products of the operators $\check R_1^{\pm1}, \check R_2^{\pm1}$ on $W$. Then, for $Y = M$ and for $Y = MX$,*
$$
  T_{\mathrm p}(w, w'; Y) = q^4\,T_{\mathrm n}(w', w; Y) .
$$
*In particular*
$$
  T_{\mathrm p}(w, w; MX)\;T_{\mathrm n}(w, w; M) = T_{\mathrm n}(w, w; MX)\;T_{\mathrm p}(w, w; M) .
$$

Here $W$ carries the three strands of one nucleon, $P_{\mathrm p}$ selects the flavour content $uud$ and $P_{\mathrm n}$ the content $udd$. The operator $B$ takes the three strands of one nucleon past the three strands of the other, and $M$ is the full twist of the two bundles. The operator $C_n$ is the isospin Casimir of $n$ strands, rescaled and shifted by a constant, and $X$ is what $C_6$ contains beyond the two nucleons taken alone. If the traces $T_a(w, w; M)$ are not zero, the last formula says that the normalised value $T_a(w, w; MX)/T_a(w, w; M)$ is the same for two protons and for two neutrons, at every $q \ne 0$. The factor $q^4$ comes only from the operator $K$, and it cancels in the quotient.

[The charge symmetry of weight-space traces](#prop:hecke-weight-trace-charge-symmetric) does not contain this result. That proposition fixes only the total flavour content of all strands, and here the content of each nucleon is fixed separately. The projections $P_a \otimes P_a$ do not commute with $M$ in general. The proposition says nothing about a proton with a neutron, and it contains no electric charge.
