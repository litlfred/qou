*Let $R$ be a field and $q \in R$ with $q \ne 0$ and $q^2 + 1 \ne 0$. Each strand has the basis $d, u$ with $Kd = q\,d$ and $Ku = q^{-1}u$. Let $\sigma_i$ act on the strands $i, i+1$ by*
$$
  dd \mapsto q\,dd, \qquad uu \mapsto q\,uu, \qquad du \mapsto ud, \qquad ud \mapsto du + (q - q^{-1})\,ud .
$$
*Let $w$ be a braid word on four strands. Let $\tau_{\mathfrak n}(w)$ be the trace of $K^{\otimes 4}w$ over the basis states in which the first three strands hold two $d$ and one $u$, and $\tau_{\mathfrak p}(w)$ the same with one $d$ and two $u$. Then*
$$
  \tau_{\mathfrak n}(w) = q^2\,\tau_{\mathfrak p}(w) .
$$

Three strands alone have [the same ratio](#prop:colour-factor-nucleon-blind), because $K^{\otimes 3}$ is $q$ on the neutron sector and $q^{-1}$ on the proton sector. So a strand on the right that carries the same action, summed over both of its states with the weight $K$, leaves the ratio as it is, whatever braid joins it. It changes only the common factor.

The sum over both states is needed. If the fourth strand is held in one state, for example in $d$ as [an electron on the line $K = q$](#def:sector-labelled-mass) would be, the ratio is in general different. For $(\sigma_1\sigma_2^{-1})^3\sigma_3^{-2}$ the parts of $\tau_{\mathfrak n} - q^2\tau_{\mathfrak p}$ with the fourth strand in $d$ and in $u$ are not zero, and only their sum is.

The side matters. If the three strands $2, 3, 4$ hold the nucleon and strand $1$ is added on the left with the same weight $K$, the ratio is in general different. For the word $w = (\sigma_3\sigma_2^{-1})^3(\sigma_1\sigma_2\sigma_3^2\sigma_2\sigma_1)^{-1}$
$$
  \tau_{\mathfrak p}(w) - q^{-2}\,\tau_{\mathfrak n}(w) = -\,\frac{(q^2-1)^2\,(q^2+1)\,\bigl(q^{12} - 3q^{10} + 3q^8 - 5q^6 + 3q^4 - 3q^2 + 1\bigr)}{q^{12}} ,
$$
which is of second order in $q - 1$ in characteristic zero. The reason is that the partial trace with $K$ respects the isospin action on the right of the nucleon, and on the left this needs the weight $K^{-1}$. Which side an electron in hydrogen takes is not decided here.
