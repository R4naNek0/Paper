#set text(font: "New Computer Modern", size: 11pt)
#show math.equation: set text(font: "New Computer Modern Math")
#set par(justify: true)

*Proposition 2.3.* _Denote_ $macron(xi) := |xi| + integral_0^T macron(h)_t dif t$ _and_ $Y^* := sup_(t in [0,T]) |Y_t|$. _We have the following assertions._

(i) _Assume that_ $macron(xi) in inter_(mu > 0) exp(mu L)$ _and the generator_ $g$ _satisfies assumptions_ (H0) _and_ (H1). _Then, BSDE_ (2.1) _admits a unique adapted solution_ $(Y_t, Z_t)_(t in [0,T])$ _such that_ $Y^* in inter_(mu > 0) exp(mu L)$.

(ii) _Assume that_ $macron(xi) in inter_(mu > 0) exp(mu L^(frac(2, alpha^*)))$ _and the generator_ $g$ _satisfies assumptions_ (H0) _and_ (H2). _Then, BSDE_ (2.1) _admits a unique adapted solution_ $(Y_t, Z_t)_(t in [0,T])$ _such that_ $Y^* in inter_(mu > 0) exp(mu L^(frac(2, alpha^*)))$.

(iii) _Assume that_ $macron(xi) in inter_(mu > 0) L exp[mu (ln L)^((1/2 + lambda) or (2 lambda))]$ _and the generator_ $g$ _satisfies assumptions_ (H0) _and_ (H3). _Then, BSDE_ (2.1) _admits a unique adapted solution_ $(Y_t, Z_t)_(t in [0,T])$ _such that for each_ $mu > 0$,

the process $(|Y_t| exp(mu (ln(1 + |Y_t|))^((1/2 + lambda) or (2 lambda))))_(t in [0,T])$ belongs to class (D).

_Moreover, if there exists a constant_ $macron(mu) > 0$ _such that_ $macron(xi) in L exp[macron(mu) (ln L)^(1 + 2 lambda)]$, _then for any positive constant_ $tilde(mu) < macron(mu)$, _we have_ $Y^* in L exp[tilde(mu) (ln L)^(1 + 2 lambda)]$.

(iv) _Assume that_ $macron(xi) in L exp[mu (ln L)^(1/2)]$ _for some_ $mu > mu_0 := gamma sqrt(2 T)$ _and the generator_ $g$ _satisfies_ (H0) _and_ (H4). _Then, BSDE_ (2.1) _admits a unique adapted solution_ $(Y_t, Z_t)_(t in [0,T])$ _such that for some_ $tilde(mu) > 0$,

$(|Y_t| exp(tilde(mu) sqrt(ln(1 + |Y_t|))))_(t in [0,T])$ _belongs to class_ (D). _Moreover, if_ $macron(xi) in inter_(macron(mu) > 0) L exp[macron(mu) (ln L)^(1/2)]$, _then for any_ $macron(mu) > 0$, _the process_ $(|Y_t| exp(macron(mu) sqrt(ln(1 + |Y_t|))))_(t in [0,T])$ _belongs to class_ (D).

_Proof._ Assertion (i) is a direct consequence of Corollary 6 in Briand and Hu [7], and assertion (ii) follows immediately from Theorem 3.1 in Fan and Hu [28]. Furthermore, according to Theorem 2.4 of Fan, Hu and Tang [29] together with Doob's maximal inequality for martingales, we can easily derive assertion (iii). Finally, in view of Remark 2.2, assertion (iv) can be obtained by applying Theorem 3.1 of Hu and Tang [38] and Theorem 2.5 of Buckdahn, Hu and Tang [8]. The readers are also refereed to Fan and Hu [27], O, Kim and Pak [46] and Fan, Hu and Tang [30] for more details.

=== Assertion (i): Quadratic growth (H1)

Briand and Hu [7] study BSDEs with convex quadratic generators. Theorem 2 in the arXiv draft (see p.4–5 of the PDF; this is the existence+uniqueness result cited as Corollary 6 in the published PTRF version) proves that if the generator is convex and has quadratic growth, and if the terminal condition $xi$ satisfies $E[exp(mu |xi|)] < infinity$ for all $mu > 0$, then the BSDE admits a unique solution $(Y, Z)$ with $sup_(t in [0,T]) |Y_t| in inter_(mu > 0) exp(mu L)$ and $Y$ is of class (D).

In our setting, hypothesis (H1) gives $|g(t,z)| lt.eq macron(h)_t + (gamma/2)|z|^2$, and the assumption $macron(xi) := |xi| + integral_0^T macron(h)_t dif t in inter_(mu > 0) exp(mu L)$ implies in particular that $E[exp(mu |xi|)] < infinity$ for all $mu > 0$. Applying Theorem 2 from [7] yields the desired conclusion.

=== Assertion (ii): Power growth (H2)

Fan and Hu [28, Theorem 3.1] (see p.13–15 of the PDF) consider BSDEs with generators of power growth. Define the Young function $psi(x, p) = exp(p |x|^(2 / alpha^*))$ where $alpha^* = alpha/(alpha - 1)$ is the conjugate exponent. Theorem 3.1 establishes: if $E[psi(|xi| + integral_0^T |g(t, 0, 0)| dif t, p)] < infinity$ for all $p > 0$, then there exists a solution $(Y, Z)$ with $E[psi(Y^*, p)] < infinity$ for all $p > 0$ and $Z in cal(M)^p$ for all $p > 1$. Moreover, if hypothesis (H2) of [28] holds (i.e., $g$ is convex or concave in $(y, z)$), then the solution is unique.

In our setting, hypothesis (H2) gives $|g(t,z)| lt.eq macron(h)_t + gamma |z|^alpha$, so $|g(t,0,0)| lt.eq macron(h)_t$. Hypothesis (H0) ensures convexity of $g$ in $z$, which implies convexity in $(y,z)$ as required by [28]. The assumption $macron(xi) in inter_(mu > 0) exp(mu L^(2 / alpha^*))$ ensures the required moment condition. The Doob maximal inequality for the martingale part is already applied in the proof of [28, equation (3.2)]. The conclusion follows.

=== Assertion (iii): Logarithmic growth (H3)

Fan, Hu and Tang [29, Theorem 2.4] (see p.8–9 of the PDF) treat BSDEs with logarithmic growth. Let $delta$ be the superlinear growth exponent in $y$ and $lambda$ the logarithmic exponent in $z$. Define $k := max{delta, lambda + 1 / 2, 2 lambda}$. Since our generator $g$ in hypothesis (H3) does not depend on $y$ and has no superlinear growth in $y$, we have $delta = 0$, hence $k = (1 / 2 + lambda) or (2 lambda)$.

The Young function $psi(x, mu; k)$ is defined in [29, equation (2.2)] (see p.2–4 of the PDF). Theorem 2.4 establishes that if $xi$ and the generator satisfy appropriate conditions, then the process $psi(|Y_t| + integral_t^T alpha_s dif s, mu_(k, epsilon)(omega); k)$ belongs to class (D), where $alpha_s$ involves the generator's non-homogeneous part and $mu_(k, epsilon)$ is a suitable function.

Under hypothesis (H3), we have $|g(t,z)| lt.eq macron(h)_t + gamma |z| (ln(e + |z|))^lambda$. The convexity assumption (H0) ensures the monotonicity conditions in [29] are satisfied. Moreover, when $k > 1$ and $macron(xi) in inter_(mu > 0) L exp[mu (ln L)^(1 + 2 lambda)]$, assertion (iv) of [29, Theorem 2.4] together with Doob's maximal inequality applied to conditional expectations yields $Y^* in L exp[tilde(mu) (ln L)^(1 + 2 lambda)]$ for any $tilde(mu) < macron(mu)$.

=== Assertion (iv): Linear growth (H4)

By Remark 2.2 in the main paper, hypothesis (H4) implies that $g$ is Lipschitz continuous in $z$ with Lipschitz constant $gamma$.

Hu and Tang [38, Theorem 3.1] (see p.9–10 of the PDF) establish existence for BSDEs with continuous generators satisfying linear growth. Buckdahn, Hu and Tang [8, Theorem 2.5] (see p.6 of the PDF) prove uniqueness and class (D) for Lipschitz generators. Specifically, [8] works with the Young function $psi(x, mu) = x exp(mu sqrt(2 log(1 + x)))$ and shows that if $psi(|xi|, a) in L^1$ for some $a > gamma sqrt(T)$, then the BSDE has a unique solution and $psi(|Y_t|, a)$ belongs to class (D).

To relate [8]'s notation to our setting: the condition $macron(xi) in L exp[mu (ln L)^(1 / 2)]$ means $E[macron(xi) exp(mu sqrt(ln(1 + macron(xi))))] < infinity$. Comparing with [8]'s $psi(x, mu_8) = x exp(mu_8 sqrt(2 log(1 + x)))$, we have $mu = mu_8 sqrt(2)$. Therefore, $mu_8 > gamma sqrt(T)$ is equivalent to $mu > gamma sqrt(2 T) = mu_0$. This explains the threshold in assertion (iv).

Moreover, when $macron(xi) in inter_(macron(mu) > 0) L exp[macron(mu) (ln L)^(1 / 2)]$, the conclusion "for some $a > 0$" in [8] can be strengthened to "for all $macron(mu) > 0$" by taking $mu_8 = macron(mu) / sqrt(2)$ and applying the class (D) property for each $macron(mu)$. $square$
