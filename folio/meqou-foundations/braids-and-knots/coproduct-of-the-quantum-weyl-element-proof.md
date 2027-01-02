Let $S^m$ be the weight module with the basis $x^a y^b$, $a + b = m$, of weight $a - b$, and
$$
  E\,(x^a y^b) = [b]\; x^{a+1} y^{b-1} , \qquad F\,(x^a y^b) = [a]\; x^{a-1} y^{b+1} .
$$
Terms with the factor $[0] = 0$ are zero.
So $E^{(k)} (x^a y^b) = \binom{b}{k}_{\!q}\, x^{a+k} y^{b-k}$ and $F^{(k)} (x^a y^b) = \binom{a}{k}_{\!q}\, x^{a-k} y^{b+k}$, with the quantum binomials.

**Step 1: $T$ on $S^m$.** *We have $T (x^a y^b) = (-q)^a\,q^{a b}\; x^b y^a$.* The coefficient of $x^b y^a$ is
$$
  \sum_{i, k \ge 0} (-1)^j\,q^{\,j - i k}\, \binom{b}{k}_{\!q} \binom{a + k}{b - i}_{\!q} \binom{a + i}{i}_{\!q} , \qquad j = i + k + a - b .
$$
Here $\binom{m}{l}_{\!q} = 0$ for $l < 0$ and for $l > m \ge 0$. So the terms with $j < 0$, which do not occur in $T$, are zero, because then $b - i > a + k$. The terms with $i > b$ are zero too. The claim is an identity of Laurent polynomials in $q$, so we may calculate in $\mathbb{Q}(q)$. Fix $i \le b$. The sum over $k$ is, up to a factor without $k$, $\sum_k (-1)^k q^{\,k (1 - i)} \binom{b}{k}_{\!q} \binom{a + k}{b - i}_{\!q}$. As a function of $k$, the last binomial is a linear combination of $q^{k t}$ with $t = i - b,\, i - b + 2,\, \dots,\, b - i$. By the quantum binomial theorem
$$
  \sum_{k} (-1)^k\,q^{\,k u}\,\binom{b}{k}_{\!q} = \prod_{l=0}^{b-1} \bigl( 1 - q^{\,u + b - 1 - 2 l} \bigr) ,
$$
and this is zero for $u = 1 - b,\, 3 - b,\, \dots,\, b - 1$. Here $u = 1 - i + t$ goes from $1 - b$ to $b + 1 - 2 i$ in steps of $2$. So for $1 \le i \le b$ the sum over $k$ is zero. For $i = 0$ only $t = b$, $u = b + 1$ remains. The coefficient of $q^{k b}$ in $\binom{a + k}{b}_{\!q}$ is $q^{\,a b - b(b-1)/2} \prod_{l=1}^{b} (q^l - q^{-l})^{-1}$. The product for $u = b + 1$ is $\prod_{l=1}^{b} (1 - q^{2 l}) = (-1)^b\,q^{\,b(b+1)/2} \prod_{l=1}^{b} (q^l - q^{-l})$. With the factor $(-1)^{a-b}\,q^{\,a - b}$ of the $j$ for $i = k = 0$ we get $(-1)^a\,q^{\,a + a b}$.

**Step 2: every weight module is a sum of images of the $S^m$.** First let $w \in M_m$ with $E w = 0$ and $w \ne 0$. By induction $E F^{b+1} w = [b + 1]\,[m - b]\,F^b w$. Since only finitely many weights occur, $F^h w = 0$ for some smallest $h \ge 1$, and $0 = E F^h w = [h]\,[m - h + 1]\,F^{h-1} w$. So $[m - h + 1]$ is not a unit. All $[l]$ with $l \ne 0$ are units. So $h = m + 1$, in particular $m \ge 0$. The map
$$
  S^m \to M , \qquad x^{m-b} y^b \mapsto \frac{F^b w}{[m]\,[m-1] \cdots [m - b + 1]}
$$
commutes with $E$, $F$ and the weights. Its image is the span of the $F^b w$. Let $M'$ be the sum of all these images.

Let $v \in M_p$ with $p \ge 0$, and $E^{h+1} v = 0$. We show $v \in M'$ by induction on $h$. For $h = 0$ it is clear. Let $h \ge 1$ and $w = E^h v$, of weight $m = p + 2 h$. Then $E w = 0$, and $E^h F^h w = [h]!\,[m] \cdots [m - h + 1]\,w$. This factor is a unit because $m \ge 2 h$. So $E^h (v - g\,F^h w) = 0$ for some $g \in R$, and $v \in M'$ by induction. For $p < 0$ exchange $E$ and $F$ in this argument. So $v$ is in the span of the $E^b w$ with $F w = 0$, $w$ of a weight $-m$, $m \ge 0$, $E^{m+1} w = 0$. Then $w' = E^m w$ has $E w' = 0$ and the weight $m$, and $E^b w$ is a unit times $F^{m-b} w'$. So $v \in M'$, and $M' = M$.

*Maps of weight modules, that is linear maps that commute with $E$, $F$ and the weights, commute with $T$, and products of such maps commute with $\Theta = \sum_k c_k\,E^k \otimes F^k$.* So it is enough to prove the formula for two factors when $M = S^{\mu_1}$ and $N = S^{\mu_2}$.

**Step 3: exchange of $E$ and $F$.** *For $v \in M_p$ in any weight module*
$$
  T E\,v = -q^{-p}\,F\,T v , \qquad T F\,v = -q^{\,p - 2}\,E\,T v . \tag{1}
$$
For $S^m$ this follows from step 1. For $v = x^a y^b$ the first equation is $[b]\,(-q)^{a+1} q^{(a+1)(b-1)} = -q^{\,b - a}\,(-q)^a q^{a b}\,[b]$, and the second one is $[a]\,(-q)^{a-1} q^{(a-1)(b+1)} = -q^{\,a-b-2}\,(-q)^a q^{a b}\,[a]$. By step 2 it holds for all weight modules.

*The operator $T' = (T_M \otimes T_N)\,\Theta$ also satisfies (1), for the operators $E$, $F$ of $M \otimes N$.* We show
$$
\begin{aligned}
  \Theta\,(E \otimes K + 1 \otimes E) &= (E \otimes K^{-1} + 1 \otimes E)\,\Theta , \\
  \Theta\,(F \otimes 1 + K^{-1} \otimes F) &= (F \otimes 1 + K \otimes F)\,\Theta .
\end{aligned} \tag{2}
$$
By induction $E F^{k+1} - F^{k+1} E = [k+1]\,F^k\,(q^{-k} K - q^k K^{-1}) / (q - q^{-1})$, and $K^{-1} F^k = q^{2k} F^k K^{-1}$. So the difference of the two sides of the first equation is
$$
  \sum_{k \ge 0} E^{k+1} \otimes F^k\,(K - q^{2k} K^{-1}) \Bigl( c_k - c_{k+1}\,\frac{[k+1]\,q^{-k}}{q - q^{-1}} \Bigr) ,
$$
and this is zero, because $c_{k+1} = c_k\,q^k\,(q - q^{-1}) / [k+1]$. In the same way, $E^{k+1} F - F E^{k+1} = [k+1]\,(q^{-k} K - q^k K^{-1})\,E^k / (q - q^{-1})$ and $E^k K^{-1} = q^{2k} K^{-1} E^k$. So the difference in the second equation is
$$
  \sum_{k \ge 0} (q^{2k} K^{-1} - K)\,E^k \otimes F^{k+1} \Bigl( c_k - c_{k+1}\,\frac{[k+1]\,q^{-k}}{q - q^{-1}} \Bigr) = 0 .
$$
Now let $v$ and $v'$ have the weights $p$ and $p'$. By (1) for $M$ and $N$,
$$
  F\,(T v \otimes T v') = F T v \otimes T v' + q^{\,p}\,T v \otimes F T v' = -q^{\,p + p'}\,(T \otimes T)\,(q^{-p'} E v \otimes v' + v \otimes E v') .
$$
So $(T \otimes T)(E \otimes K^{-1} + 1 \otimes E) = -q^{-(p + p')}\,F\,(T \otimes T)$ on vectors of the weight $p + p'$. As $\Theta$ keeps the weight, (2) gives the first equation of (1) for $T'$. The second one follows in the same way from
$$
  E\,(T v \otimes T v') = q^{-p'}\,E T v \otimes T v' + T v \otimes E T v' = -q^{\,2 - p - p'}\,(T \otimes T)\,(F v \otimes v' + q^{\,p}\,v \otimes F v') .
$$

**Step 4: the highest weight vectors.** Let $M = S^{\mu_1}$, $N = S^{\mu_2}$, $0 \le i \le \min(\mu_1, \mu_2)$, $r = \mu_1 - i$, $s = \mu_2 - i$ and $p = r + s$. By [the decomposition of the product](#prop:products-of-two-quantum-symmetric-powers), with $N = 2$, $x = x_1$ and $y = x_2$ there, $M \otimes N$ is generated, under $E$, $F$ and the weights, by the vectors
$$
  v_i = \sum_{a=0}^{i} (-1)^a\,\binom{i}{a}_{\!q}\,q^{\,a (\mu_2 - a + 1)}\; x^{r + a} y^{\,i - a} \otimes x^{\mu_2 - a} y^{\,a} , \qquad E\,v_i = 0 .
$$
Its hypotheses hold here with $\chi(m) = q^m$, because $q^{2m} - 1 = q^m (q - q^{-1}) [m]$ is a unit, and so is its divisor $q^m - 1$. By (1), two operators that satisfy (1) and agree on all $v_i$ are equal. So we have to show $T v_i = T' v_i$.

Both vectors have the weight $-p$, and by (1) $F$ maps both to zero. Let $u$ be a vector of the weight $-p$ with $F u = 0$. It is $u = \sum_{a=0}^{i} g_a\; x^{i - a} y^{\,r + a} \otimes x^{a} y^{\,\mu_2 - a}$. The coefficient of $x^{i - a - 1} y^{\,r + a + 1} \otimes x^{a} y^{\,\mu_2 - a}$ in $F u = 0$ is $[i - a]\,g_a$ plus a unit times $[a + 1]\,g_{a+1}$. So $g_0$ determines $u$. It remains to compare $g_0$, the coefficient of $x^i y^r \otimes y^{\mu_2}$.

*For $T'$.* In $\Theta v_i$ the terms with $k \ge 1$ raise the exponent of $x$ in the first factor. So the coefficient of $x^r y^i \otimes x^{\mu_2}$ in $\Theta v_i$ is the one in $v_i$, which is $1$. By step 1 the coefficient $g_0$ of $T' v_i$ is $(-q)^r q^{\,r i}\,(-q)^{\mu_2} = (-1)^i\,(-q)^{p}\,q^{\,i + r i}$.

*For $T$.* Let $d$ be the linear map of $\bigoplus S^{\mu} \otimes S^{\nu}$ with
$$
  d\,(x^a y^b \otimes x^{a'} y^{b'}) = q^{\,1 + b + a'}\; x^{a+1} y^b \otimes x^{a'} y^{b'+1} - x^a y^{b+1} \otimes x^{a'+1} y^{b'} .
$$
It is the multiplication by the quantum determinant. It maps $S^\mu \otimes S^\nu$ to $S^{\mu+1} \otimes S^{\nu+1}$ and keeps the weight. It commutes with $E$ and $F$: in $E d - d E$ on this vector there are three monomials, and their coefficients are
$$
\begin{aligned}
  x^{a+2} y^{b-1} \otimes x^{a'} y^{b'+1} &: \quad q^{1+b+a'} [b]\,q^{a'-b'-1} - q^{\,a'-b'} [b]\,q^{\,b+a'} = 0 , \\
  x^a y^{b+1} \otimes x^{a'+2} y^{b'-1} &: \quad -[b'] + [b'] = 0 , \\
  x^{a+1} y^b \otimes x^{a'+1} y^{b'} &: \quad q^{1+b+a'} [b'+1] - q^{\,a'+1-b'} [b+1] - q^{\,2+b+a'} [b'] + q^{\,a'-b'} [b] = 0 .
\end{aligned}
$$
The last line holds because $[b'+1] - q\,[b'] = q^{-b'}$ and $q\,[b+1] - [b] = q^{\,b+1}$. For $F$ we use the exchange of $x$ and $y$ together with the exchange of the two factors, $x^a y^b \otimes x^{a'} y^{b'} \mapsto x^{b'} y^{a'} \otimes x^{b} y^{a}$. It takes $E$ to $F$ and $K$ to $K^{-1}$, and it takes $d$ to $d$, because $1 + b + a'$ does not change. Hence $d^i (x^r \otimes x^s)$ is a vector of the weight $p$ that $E$ maps to zero. By the same exchange, such a vector is determined by its coefficient of $x^r y^i \otimes x^{\mu_2}$. In $d^i (x^r \otimes x^s)$ this coefficient is $(-1)^i$, from the second term of $d$ in every step. So $d^i (x^r \otimes x^s) = (-1)^i\,v_i$.

If $E v = 0$ and $v$ has the weight $p$, then $T v = (-q)^p F^{(p)} v$: by step 2 this is step 1 for $x^p$. As $d$ commutes with $F$,
$$
  T v_i = (-1)^i\,(-q)^p\; d^i\,F^{(p)} (x^r \otimes x^s) = (-1)^i\,(-q)^p\; d^i\,(y^r \otimes y^s) .
$$
Here $F^{(p)} (x^r \otimes x^s) = y^r \otimes y^s$. Put $G = F \otimes 1$ and $G' = K^{-1} \otimes F$. Then $G' G = q^2\,G G'$, so $(G + G')^{(p)} = \sum_j q^{\,j (p - j)}\,G^{(j)} G'^{(p - j)}$. Only $j = r$ gives a non-zero vector of this weight, and $G'^{(s)} (x^r \otimes x^s) = q^{-r s}\,x^r \otimes y^s$. The coefficient of $x^i y^r \otimes y^{\mu_2}$ in $d^i (y^r \otimes y^s)$ comes from the first term of $d$ in every step, where $b = r$ and $a' = 0$. It is $q^{\,(1 + r) i}$. So the coefficient $g_0$ of $T v_i$ is $(-1)^i\,(-q)^p\,q^{\,i + r i}$, the same as for $T'$. This proves the formula for two factors.

**Step 5: several factors.** We use induction on $n$. Let $L = M_1 \otimes \dots \otimes M_{n-1}$. The formula for $L \otimes M_n$ gives $T = (T_L \otimes T_{M_n}) \sum_k c_k\,E^k \otimes F^k$. The operator $E$ of $L$ is $e_1 + \dots + e_{n-1}$, where $e_i$ acts as $E$ on $M_i$ and as $K$ on the modules after it. For $i < j$ we have $e_j e_i = q^{-2}\,e_i e_j$, because $E K = q^{-2} K E$. For two operators with $B A = q^{-2} A B$ the quantum binomial theorem is $(A + B)^k = \sum_j q^{-j (k - j)} \binom{k}{j}_{\!q}\,A^j B^{k-j}$. With $c_k \binom{k}{j}_{\!q}\,q^{-j(k-j)} = c_j\,c_{k-j}$ we get
$$
  \sum_k c_k\,(A + B)^k = \Bigl( \sum_k c_k\,A^k \Bigr) \Bigl( \sum_k c_k\,B^k \Bigr) .
$$
The operators $e_i \otimes F$ satisfy the same relations as the $e_i$. So we can apply this to $A = e_1 \otimes F$ and $B = (e_2 + \dots + e_{n-1}) \otimes F$, and then to $B$ in the same way. As $e_i \otimes F = X_{i n}$, the sum $\sum_k c_k\,E^k \otimes F^k$ is the product of the $\sum_k c_k\,X_{i n}^k$ for $i = 1, \dots, n - 1$ in this order. Together with the formula for $T_L$ this is the claim. $\blacksquare$
