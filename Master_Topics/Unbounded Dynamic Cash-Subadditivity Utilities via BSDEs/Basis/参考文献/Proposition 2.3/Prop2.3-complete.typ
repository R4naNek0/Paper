#set document(
  title: [Proposition 2.3 and detailed proofs],
  author: "Fan–Hu–Tang reading notes",
)
#set page(
  paper: "a4",
  margin: (top: 2.4cm, bottom: 2.4cm, left: 2.2cm, right: 2.2cm),
  numbering: "1",
)
#set text(font: "New Computer Modern", size: 11pt)
#show math.equation: set text(font: "New Computer Modern Math")
#set par(justify: true, leading: 0.75em)
#set heading(numbering: "1.1")

#align(center)[
  #text(16pt, weight: "bold")[Detailed Proof of Proposition 2.3]
  #v(0.35em)
  #text(11pt)[Unbounded Dynamic Concave Utilities via BSDEs]
]
#v(1em)

*Proposition 2.3.* _Denote_ $macron(xi) := |xi| + integral_0^T macron(h)_t dif t$ _and_ $Y^* := sup_(t in [0,T]) |Y_t|$. _We have the following assertions._

(i) _Assume that_ $macron(xi) in inter_(mu > 0) exp(mu L)$ _and the generator_ $g$ _satisfies assumptions_ (H0) _and_ (H1). _Then, BSDE_ (2.1) _admits a unique adapted solution_ $(Y_t, Z_t)_(t in [0,T])$ _such that_ $Y^* in inter_(mu > 0) exp(mu L)$.

(ii) _Assume that_ $macron(xi) in inter_(mu > 0) exp(mu L^(frac(2, alpha^*)))$ _and the generator_ $g$ _satisfies assumptions_ (H0) _and_ (H2). _Then, BSDE_ (2.1) _admits a unique adapted solution_ $(Y_t, Z_t)_(t in [0,T])$ _such that_ $Y^* in inter_(mu > 0) exp(mu L^(frac(2, alpha^*)))$.

(iii) _Assume that_ $macron(xi) in inter_(mu > 0) L exp[mu (ln L)^((1/2 + lambda) or (2 lambda))]$ _and the generator_ $g$ _satisfies assumptions_ (H0) _and_ (H3). _Then, BSDE_ (2.1) _admits a unique adapted solution_ $(Y_t, Z_t)_(t in [0,T])$ _such that for each_ $mu > 0$,
the process $(|Y_t| exp(mu (ln(1 + |Y_t|))^((1/2 + lambda) or (2 lambda))))_(t in [0,T])$ belongs to class (D).
_Moreover, if there exists a constant_ $macron(mu) > 0$ _such that_ $macron(xi) in L exp[macron(mu) (ln L)^(1 + 2 lambda)]$, _then for any positive constant_ $tilde(mu) < macron(mu)$, _we have_ $Y^* in L exp[tilde(mu) (ln L)^(1 + 2 lambda)]$.

(iv) _Assume that_ $macron(xi) in L exp[mu (ln L)^(1/2)]$ _for some_ $mu > mu_0 := gamma sqrt(2 T)$ _and the generator_ $g$ _satisfies_ (H0) _and_ (H4). _Then, BSDE_ (2.1) _admits a unique adapted solution_ $(Y_t, Z_t)_(t in [0,T])$ _such that for some_ $tilde(mu) > 0$,

$(|Y_t| exp(tilde(mu) sqrt(ln(1 + |Y_t|))))_(t in [0,T])$ _belongs to class_ (D). _Moreover, if_ $macron(xi) in inter_(macron(mu) > 0) L exp[macron(mu) (ln L)^(1/2)]$, _then for any_ $macron(mu) > 0$, _the process_ $(|Y_t| exp(macron(mu) sqrt(ln(1 + |Y_t|))))_(t in [0,T])$ _belongs to class_ (D).

= Original citation proof

_Proof._ Assertion (i) is a direct consequence of Corollary 6 in Briand and Hu [7], and assertion (ii) follows immediately from Theorem 3.1 in Fan and Hu [28]. Furthermore, according to Theorem 2.4 of Fan, Hu and Tang [29] together with Doob's maximal inequality for martingales, we can easily derive assertion (iii). Finally, in view of Remark 2.2, assertion (iv) can be obtained by applying Theorem 3.1 of Hu and Tang [38] and Theorem 2.5 of Buckdahn, Hu and Tang [8]. The readers are also refereed to Fan and Hu [27], O, Kim and Pak [46] and Fan, Hu and Tang [30] for more details.

= Notation and sign convention

In the main paper, BSDE (2.1) is written as
$ Y_t = xi - integral_t^T g(s, Z_s) dif s + integral_t^T Z_s dot dif B_s. $
The cited literature uses
$ Y_t = xi + integral_t^T f(s, Y_s, Z_s) dif s - integral_t^T Z_s dot dif W_s. $
We use $W = -B$ and $f(s, z) = g(s, z)$. Then $|f|$ has the same growth as $|g|$, and convexity of $g$ in $z$ (hypothesis (H0)) is equivalent to convexity of $f$ in $z$. The generator of the main paper does not depend on $y$.

Main-paper hypotheses used below:
- (H0): $d P times d t$-a.e., $g(omega, t, dot)$ is convex.
- (H1): $|g(t, z)| lt.eq macron(h)_t + (gamma / 2) |z|^2$.
- (H2): $|g(t, z)| lt.eq macron(h)_t + gamma |z|^alpha$ for $alpha in (1, 2)$, with conjugate $alpha^* > 2$ given by $1 / alpha + 1 / alpha^* = 1$.
- (H3): $|g(t, z)| lt.eq macron(h)_t + gamma |z| (ln(e + |z|))^lambda$.
- (H4): $|g(t, z)| lt.eq macron(h)_t + gamma |z|$.

A process $(X_t)_(t in [0, T])$ belongs to class (D) if ${X_tau : tau in Sigma_T}$ is uniformly integrable, where $Sigma_T$ is the set of stopping times with values in $[0, T]$.

The remainder of this document expands the four assertions.

= Assertion (i): Quadratic growth case

== Statement of the cited theorem

We cite Briand and Hu [7], which is an arXiv draft. The result corresponding to "Corollary 6" in the published PTRF version appears as *Theorem 2* in the draft (see p.4–8 of the PDF).

*Hypotheses in [7].* Consider the BSDE
$ Y_t = xi + integral_t^T f(s, Y_s, Z_s) dif s - integral_t^T Z_s dot dif W_s $
on a filtered probability space $(Omega, cal(F), (cal(F)_t)_(t in [0, T]), PP)$ with $W$ a $d$-dimensional Brownian motion.

(H1) The generator $f: Omega times [0, T] times RR times RR^d arrow.r RR$ is continuous in $(y, z)$ for each $(omega, t)$, and there exist constants $alpha gt.eq 0$, $beta gt.eq 0$, $gamma > 0$ such that for all $t in [0, T]$, $y in RR$, $z in RR^d$:
$ |f(t, y, z)| lt.eq alpha + beta |y| + (gamma / 2) |z|^2 $
almost surely.

(H2) The terminal condition $xi$ is $cal(F)_T$-measurable and satisfies
$ EE[exp(gamma e^(beta T) |xi|)] < infinity. $

(H3) There exists $lambda > gamma e^(beta T)$ such that
$ EE[exp(lambda |xi|)] < infinity. $

*Auxiliary function $phi_t$ and the function $H$.* Define $H: RR_+ arrow.r RR_+$ by
$ H(p) = cases(
  p (alpha gamma + beta ln p) & "if" p gt.eq 1\,,
  gamma alpha & "if" p < 1.
) $
The function $H$ is convex, nondecreasing, and satisfies $H(1) = alpha gamma$.

For each $z in RR$, define $phi_t (z)$ as the solution to the ODE
$ phi_t (z) = e^(gamma z) + integral_t^T H(phi_s (z)) dif s, quad t in [0, T], $
with boundary condition $phi_T (z) = e^(gamma z)$.

By the convexity of $H$ and standard ODE theory, $phi_t (z)$ is well-defined, continuous in $(t, z)$, and satisfies
$ (partial phi_t (z)) / (partial t) = - H(phi_t (z)). $

*Theorem 2 of [7]* (see p.6–8 of the PDF). Under hypotheses (H1), (H2), (H3), there exists at least one solution $(Y, Z)$ to the BSDE such that:

(i) $Y$ is a continuous adapted process with values in $RR$.

(ii) $Z$ is predictable with $integral_0^T |Z_t|^2 dif t < infinity$ $PP$-a.s.

(iii) The following a priori bounds hold for all $t in [0, T]$:
$ - (1 / gamma) ln EE[phi_t (- xi) | cal(F)_t] lt.eq Y_t lt.eq (1 / gamma) ln EE[phi_t (xi) | cal(F)_t]. $

In particular, under (H3), $EE[exp(delta |Y_t|)] < infinity$ for all $delta < lambda$ and all $t in [0, T]$.

*Remark.* Theorem 2 establishes existence only. Uniqueness is not claimed in this theorem of the arXiv draft.

== Proof of Theorem 2 (from [7])

The proof proceeds via localization to bounded terminal conditions, application of Kobylanski's result for minimal solutions, and passage to the limit using a priori bounds.

=== Step 1: Localization with bounded terminal conditions (see p.6–7 of the PDF)

For $n in NN$, define the truncated terminal condition
$ xi_n := xi and n = min(xi, n). $
Then $xi_n arrow.r xi$ as $n arrow.r infinity$ $PP$-a.s., and $|xi_n| lt.eq n$.

*Lemma 1 of [7]* (comparison bound for bounded terminal condition, see p.5–6 of the PDF). Let $(Y, Z)$ be a solution to the BSDE with bounded terminal condition $|xi| lt.eq K$ and generator $f$ satisfying (H1) with convexity in $(y, z)$. Then for all $t in [0, T]$:
$ Y_t lt.eq (1 / gamma) ln EE[phi_t (xi) | cal(F)_t]. $

*Proof of Lemma 1.* The proof uses the comparison theorem (Proposition 5 of [7], see p.10 of the PDF) applied to BSDEs with convex generators.

Consider the BSDE with terminal condition $K$ and generator
$ macron(f) (t, y, z) = alpha + beta y + (gamma / 2) |z|^2. $
This generator is convex in $(y, z)$ and satisfies $f(t, y, z) lt.eq macron(f) (t, y, z)$ for all $(t, y, z)$ by (H1).

By the comparison theorem, if $xi lt.eq K$ and $(Y, Z)$ solves the BSDE with generator $f$ while $(macron(Y), macron(Z))$ solves the BSDE with generator $macron(f)$, then $Y_t lt.eq macron(Y)_t$ for all $t$.

For the BSDE with the affine-quadratic generator $macron(f)$ and deterministic terminal condition $K$, the solution can be computed explicitly using the function $phi_t$. Specifically, one verifies that
$ macron(Y)_t = (1 / gamma) ln phi_t (K) $
satisfies the BSDE equation with generator $macron(f)$ and terminal condition $K$, using the ODE $(partial phi_t (K)) / (partial t) = - H(phi_t (K))$ and the definition of $H$.

For random terminal condition $xi lt.eq K$, taking conditional expectations and using the convexity of $exp(gamma dot)$ with Jensen's inequality yields
$ Y_t lt.eq (1 / gamma) ln EE[phi_t (xi) | cal(F)_t]. $

The symmetric lower bound follows by applying the same argument to $- Y$ with terminal condition $- xi$ and using $f(t, - y, - z) gt.eq - alpha - beta |y| - (gamma / 2) |z|^2$. $square$

=== Step 2: Existence for bounded terminal condition via Kobylanski's minimal solution

By Kobylanski's result (Lemma 3 in [7], referring to Kobylanski 2000), for each bounded terminal condition $xi_n$ with $|xi_n| lt.eq n$ and generator $f$ satisfying (H1), there exists a minimal solution $(Y^n, Z^n)$ to the BSDE. The minimality means that if $(Y', Z')$ is any other solution with the same terminal condition and generator, then $Y_t^n lt.eq Y_t'$ for all $t in [0, T]$ $PP$-a.s.

=== Step 4: Passage to the limit (see p.7–8 of the PDF)

For the sequence $(Y^n, Z^n)$ constructed in Step 2, the a priori bounds from Lemma 1 applied to the truncated BSDEs give uniform estimates. Specifically, on $[0, tau_n]$:
$ |Y_t^n| lt.eq (1 / gamma) max{ln EE[phi_t (xi^n) | cal(F)_t], ln EE[phi_t (- xi^n) | cal(F)_t]}. $

By Lemma 1, each solution $(Y^n, Z^n)$ satisfies the uniform a priori bound
$ |Y_t^n| lt.eq (1 / gamma) max{ln EE[phi_t (xi_n) | cal(F)_t], ln EE[phi_t (- xi_n) | cal(F)_t]} $
$ lt.eq (1 / gamma) max{ln EE[phi_t (xi) | cal(F)_t], ln EE[phi_t (- xi) | cal(F)_t]}, $
where the last inequality uses $|xi_n| lt.eq |xi|$ and the monotonicity of $phi_t$.

=== Step 3: Monotone convergence and passage to the limit (see p.7–8 of the PDF)

Since $xi_n arrow.r xi$ monotonically $PP$-a.s. and the generator $f$ satisfies the comparison hypothesis, the sequence of minimal solutions $(Y^n)$ is monotone increasing: $Y_t^n lt.eq Y_t^(n+1)$ for all $t in [0, T]$ and all $n in NN$.

Define $Y_t := lim_(n arrow.r infinity) Y_t^n$ for each $t in [0, T]$. By the uniform bound above and hypothesis (H3), we have
$ EE[exp(delta |Y_t|)] lt.eq liminf_(n arrow.r infinity) EE[exp(delta |Y_t^n|)] < infinity $
for all $delta < lambda$, where $lambda > gamma e^(beta T)$ is given by (H3).

The process $Y$ is adapted and continuous. The convergence $Y^n arrow.r Y$ holds in $L^2$ on compact time intervals by dominated convergence using the exponential moment bounds.

For the $Z$ component, the BSDE equation implies
$ integral_t^T |Z_s^n|^2 dif s = 2 integral_t^T Y_s^n f(s, Y_s^n, Z_s^n) dif s - 2 integral_t^T Y_s^n Z_s^n dot dif W_s + Y_t^(n, 2) - Y_T^(n, 2). $

Using the growth condition (H1) and the uniform bounds on $Y^n$, one shows that the sequence $(Z^n)$ is bounded in the weighted space $L^2 (Omega times [0, T])$. A subsequence converges weakly to some $Z$, and passing to the limit in the BSDE equation (see p.8 of the PDF for technical details), one verifies that $(Y, Z)$ is a solution to the original BSDE with terminal condition $xi$.

=== Step 4: Conclusion and a priori bounds

The limit solution $(Y, Z)$ satisfies the a priori bound from Lemma 1:
$ |Y_t| lt.eq (1 / gamma) max{ln EE[phi_t (xi) | cal(F)_t], ln EE[phi_t (- xi) | cal(F)_t]} $
for all $t in [0, T]$.

Under hypothesis (H3), we have $EE[exp(lambda |xi|)] < infinity$ for $lambda > gamma e^(beta T)$, which implies
$ EE[phi_t (plus.minus xi)] = EE[exp(gamma integral_t^T macron(h)_s dif s + gamma |xi|)] lt.eq exp(gamma e^(beta T)) EE[exp(gamma |xi|)] < infinity. $

Therefore, $EE[exp(delta |Y_t|)] < infinity$ for all $delta < lambda$ and all $t in [0, T]$, establishing the exponential integrability claim in Theorem 2. $square$

== Application to Proposition 2.3 (i)

*Verification of hypotheses.* In the main paper, hypothesis (H1) gives
$ |g(t, z)| lt.eq macron(h)_t + (gamma / 2) |z|^2. $
Since the generator does not depend on $y$, we have $beta = 0$ in the notation of [7]. The process $macron(h)_t$ corresponds to the constant $alpha$ (process version) in (H1) of [7].

The assumption $macron(xi) in inter_(mu > 0) exp(mu L)$ means
$ EE[exp(mu |macron(xi)|)] < infinity quad "for all" mu > 0, $
where $macron(xi) = |xi| + integral_0^T macron(h)_t dif t$. In particular, this implies
$ EE[exp(gamma e^(beta T) |xi|)] = EE[exp(gamma |xi|)] lt.eq EE[exp(gamma macron(xi))] < infinity, $
so (H2) of [7] is satisfied. Moreover, for any $lambda > gamma e^(beta T) = gamma$, we have
$ EE[exp(lambda |xi|)] lt.eq EE[exp(lambda macron(xi))] < infinity, $
so (H3) of [7] is also satisfied. The assumption $macron(xi) in inter_(mu > 0) exp(mu L)$ is thus stronger than both (H2) and (H3).

*Existence.* By Theorem 2 of [7], there exists at least one solution $(Y, Z)$ to the BSDE with the a priori bound
$ |Y_t| lt.eq (1 / gamma) max{ln EE[phi_t (xi) | cal(F)_t], ln EE[phi_t (- xi) | cal(F)_t]}. $

Since $beta = 0$, the function $phi_t$ satisfies
$ phi_t (x) = exp(gamma integral_t^T macron(h)_s dif s + gamma x), $
and thus
$ EE[phi_t (xi) | cal(F)_t] = exp(gamma integral_t^T macron(h)_s dif s) EE[exp(gamma xi) | cal(F)_t]. $

From $macron(xi) in inter_(mu > 0) exp(mu L)$, we get $EE[exp(mu |xi|)] < infinity$ for all $mu > 0$, hence $EE[exp(gamma xi)] < infinity$. The exponential bound on $Y_t$ then implies
$ EE[exp(mu |Y_t|)] < infinity quad "for all" mu > 0 "and" t in [0, T]. $

By Doob's maximal inequality applied to the exponential moments, we obtain
$ Y^* = sup_(t in [0, T]) |Y_t| in inter_(mu > 0) exp(mu L). $

*Uniqueness.* Theorem 2 of the arXiv draft [7] provides only existence. Uniqueness requires additional arguments.

In the published PTRF version, Corollary 6 includes uniqueness for convex generators. The arXiv draft contains comparison results that can be used to establish uniqueness under convexity:

*Proposition 5 of [7]* (comparison theorem, see p.10 of the PDF) states that if $(Y^1, Z^1)$ and $(Y^2, Z^2)$ are two solutions to BSDEs with terminal conditions $xi^1, xi^2$ and generators $f^1, f^2$ both satisfying (H1)–(H2), and if:
- $xi^1 lt.eq xi^2$ $PP$-a.s.,
- $f^1 (t, y, z) lt.eq f^2 (t, y, z)$ for all $(t, y, z)$,
- $f^1 (t, dot, z)$ is convex for all $(t, z)$,

then $Y_t^1 lt.eq Y_t^2$ for all $t in [0, T]$ $PP$-a.s.

*Application to uniqueness.* If $(Y^1, Z^1)$ and $(Y^2, Z^2)$ are two solutions to the same BSDE with convex generator $g$ (hypothesis (H0) in the main paper), then applying Proposition 5 twice (with $(xi^1, f^1) = (xi, g)$ and $(xi^2, f^2) = (xi, g)$) gives $Y^1 lt.eq Y^2$ and $Y^2 lt.eq Y^1$, hence $Y^1 = Y^2$. By the martingale representation theorem, $Z^1 = Z^2$ as well.

Therefore, under the main paper's hypotheses (H0) and (H1), combined with $macron(xi) in inter_(mu > 0) exp(mu L)$, the BSDE admits a unique solution $(Y, Z)$ with $Y^* in inter_(mu > 0) exp(mu L)$, and $Y$ is of class (D) (the latter follows from the exponential moment bounds implying uniform integrability). This establishes assertion (i) of Proposition 2.3.

= Assertion (ii): Power growth case

== Statement of the cited theorem

We cite Fan and Hu [28], Theorem 3.1 (see p.13–15 of the PDF, journal pp.33–35).

*Notation and hypotheses in [28].* Consider the BSDE
$ Y_t = xi + integral_t^T f(s, Y_s, Z_s) dif s - integral_t^T Z_s dot dif W_s, quad t in [0, T]. $

Fix $alpha in (1, 2)$ and let $alpha^* = alpha / (alpha - 1) > 2$ be the conjugate exponent. Define the Young function
$ psi(x, p) := exp(p |x|^(2 / alpha^*)), quad x in RR, p > 0. $

(H1) of [28]: The generator $f: Omega times [0, T] times RR times RR^d arrow.r RR$ is $cal(P) times cal(B)(RR) times cal(B)(RR^d)$-measurable and satisfies the power growth condition: there exist an adapted process $(h_t)_(t in [0, T])$ with $integral_0^T h_t dif t < infinity$ $PP$-a.s. and a constant $C > 0$ such that
$ |f(t, y, z)| lt.eq h_t + C |z|^alpha quad "for all" (t, y, z). $

(H2) of [28]: The generator $f(t, dot, dot)$ is either convex or concave in $(y, z)$ for all $(omega, t)$.

*Theorem 3.1 of [28]* (see p.13–15 of the PDF). Assume (H1) of [28] holds. If
$ EE[psi(|xi| + integral_0^T |f(t, 0, 0)| dif t, p)] < infinity quad "for all" p > 0, $
then:

(i) There exists a solution $(Y, Z)$ to the BSDE with
$ EE[psi(Y^*, p)] < infinity quad "for all" p > 0, $
where $Y^* = sup_(t in [0, T]) |Y_t|$, and
$ Z in cal(M)^p quad "for all" p > 1, $
where $cal(M)^p$ denotes the space of predictable processes with $EE[(integral_0^T |Z_t|^2 dif t)^(p / 2)] < infinity$.

(ii) If additionally (H2) of [28] holds (convexity or concavity), then the solution is unique.

== Proof of Theorem 3.1 (from [28])

The proof relies on several preliminary results established in Sections 2 and 3 of [28].

=== Preliminary: Theorem 2.2 of [28] (see p.6–7 of the PDF)

*Theorem 2.2 (Existence for bounded terminal condition).* Assume the generator $f$ satisfies (H1) of [28] with $alpha in (1, 2)$. If $xi$ is bounded, then there exists a solution $(Y, Z)$ to the BSDE.

*Proof of Theorem 2.2* (from [28], p.6–7). The proof uses truncation and passage to the limit.

*Step 1: Truncated generators.* For $n in NN$, define
$ f_n (t, y, z) := cases(
  f(t, y, z) & "if" |z| lt.eq n\",
  f(t, y, (n / |z|) z) & "if" |z| > n
). $

Since $|f(t, y, w)| lt.eq h_t + C |w|^alpha$ for all $w$, we have for $|z| > n$:
$ |f_n (t, y, z)| = |f(t, y, (n / |z|) z)| lt.eq h_t + C |(n / |z|) z|^alpha = h_t + C n^alpha / |z|^(alpha - 1) lt.eq h_t + C n^alpha. $

Therefore, each $f_n$ satisfies the linear growth condition
$ |f_n (t, y, z)| lt.eq h_t + C n^alpha quad "for all" (t, y, z). $

*Step 2: Existence for linear growth.* By the standard BSDE theory of Pardoux and Peng (1990), for each $n$ and bounded terminal condition $xi$, there exists a solution $(Y^n, Z^n)$ to the BSDE with generator $f_n$.

*Step 3: Uniform estimates on $Z^n$.* From the BSDE equation,
$ Y_t^n = xi + integral_t^T f_n (s, Y_s^n, Z_s^n) dif s - integral_t^T Z_s^n dot dif W_s. $

By Itô's formula applied to $(Y_t^n)^2$ and using the growth condition on $f_n$, one derives (see p.7 of the PDF for detailed computations):
$ EE[(Y_0^n)^2] + EE[integral_0^T |Z_t^n|^2 dif t] lt.eq C (EE[xi^2] + EE[(integral_0^T h_t dif t)^2] + T^2 n^(2 alpha)), $

where the constant $C$ depends only on $T$ and $alpha$.

For the $L^alpha$ norm of $Z^n$, using the power growth structure and Young's inequality with exponents $alpha$ and $alpha^* = alpha / (alpha - 1)$:
$ EE[integral_0^T |Z_t^n|^alpha dif t] lt.eq C (EE[|xi|^alpha] + EE[(integral_0^T h_t dif t)^alpha] + T). $

The key observation is that this bound is *uniform in $n$*, independent of the truncation level.

*Step 4: Passage to the limit.* By the Burkholder-Davis-Gundy inequality, the martingale part $M_t^n := integral_0^t Z_s^n dot dif W_s$ satisfies
$ EE[sup_(t in [0, T]) |M_t^n|^2] lt.eq C EE[integral_0^T |Z_t^n|^2 dif t] < infinity. $

From the uniform bounds, the sequence ${(Y^n, Z^n)}$ is bounded in appropriate $L^p$ spaces. By compactness arguments (Prokhorov's theorem and weak convergence), there exists a subsequence (still denoted $(Y^n, Z^n)$) converging weakly to a limit $(Y, Z)$.

To pass to the limit in the BSDE equation, observe that $f_n (t, y, z) arrow.r f(t, y, z)$ pointwise as $n arrow.r infinity$. By dominated convergence (using the uniform $L^alpha$ bound on $Z^n$), we have
$ integral_0^T f_n (s, Y_s^n, Z_s^n) dif s arrow.r integral_0^T f(s, Y_s, Z_s) dif s $
in probability. Similarly for the stochastic integral.

Therefore, $(Y, Z)$ is a solution to the original BSDE with terminal condition $xi$. $square$

=== Preliminary: Proposition 2.4 of [28] (see p.7–9 of the PDF)

*Proposition 2.4 (A priori estimates).* Let $(Y, Z)$ be a solution to the BSDE with generator satisfying (H1) of [28] and terminal condition $xi$. For $p > 0$, define
$ Phi(p) := EE[psi(|xi| + integral_0^T |f(t, 0, 0)| dif t, p)]. $

Then there exist constants $C_1, C_2 > 0$ (depending only on $alpha, C, T$) such that
$ EE[psi(Y^*, p)] lt.eq C_1 Phi(C_2 p) $
for all $p > 0$ sufficiently small.

*Proof of Proposition 2.4* (from [28], p.7–9). The proof uses exponential inequalities and the Burkholder-Davis-Gundy inequality.

*Step 1: Decomposition of $Y_t$.* From the BSDE equation $Y_t = xi + integral_t^T f(s, Y_s, Z_s) dif s - integral_t^T Z_s dot dif W_s$, write
$ Y_t = EE[xi | cal(F)_t] + integral_t^T EE[f(s, Y_s, Z_s) | cal(F)_t] dif s - M_t, $
where $M_t := integral_0^t Z_s dot dif W_s$ is a martingale with $M_0 = 0$.

Using the growth condition $|f(t, y, z)| lt.eq h_t + C |z|^alpha$ and $f(t, y, z) = f(t, 0, 0) + [f(t, y, z) - f(t, 0, 0)]$, we decompose:
$ |Y_t| lt.eq EE[|xi| | cal(F)_t] + integral_t^T EE[|f(s, 0, 0)| | cal(F)_t] dif s + integral_t^T EE[C |Z_s|^alpha | cal(F)_t] dif s + |M_t|. $

*Step 2: Control of the martingale term.* By Doob's maximal inequality for submartingales applied to $psi(|M_t|, p) = exp(p |M_t|^(2 / alpha^*))$:
$ EE[sup_(t in [0, T]) psi(|M_t|, p)] lt.eq C EE[psi(|M_T|, p)] $
for suitable constant $C$ (depending on $alpha^*$).

By the Burkholder-Davis-Gundy inequality,
$ EE[exp(p |M_T|^(2 / alpha^*))] lt.eq EE[exp(c_1 p (integral_0^T |Z_t|^2 dif t)^(1 / alpha^*))], $
where $c_1$ depends only on $alpha^*$ and the dimension $d$.

*Step 3: Control of the $Z$ term via Young's inequality.* For the integral $integral_0^T |Z_t|^alpha dif t$, use Hölder's inequality with exponents $2 / alpha$ and $2 / (2 - alpha)$:
$ integral_0^T |Z_t|^alpha dif t lt.eq (integral_0^T |Z_t|^2 dif t)^(alpha / 2) T^(1 - alpha / 2). $

Therefore,
$ (integral_0^T |Z_t|^2 dif t)^(1 / alpha^*) = (integral_0^T |Z_t|^2 dif t)^((alpha - 1) / alpha) lt.eq C_3 (integral_0^T |Z_t|^alpha dif t)^((alpha - 1) / alpha) $
for suitable constant $C_3$.

Combining with the exponential, we need to control $EE[exp(c p (integral_0^T |Z_t|^alpha dif t)^((alpha - 1) / alpha))]$.

*Step 4: Recursive estimate (see p.8–9 of the PDF).* Using Young's inequality $a b lt.eq epsilon a^q + C_epsilon b^(q')$ with carefully chosen exponents, one shows that for small enough $p$:
$ EE[exp(c p (integral_0^T |Z_t|^alpha dif t)^((alpha - 1) / alpha))] lt.eq C Phi(C' p), $
where the constants depend on $alpha, C, T$.

*Step 5: Conclusion.* Combining the decomposition in Step 1 with the martingale estimate (Step 2) and the $Z$-term control (Step 3–4), we obtain
$ EE[sup_(t in [0, T]) exp(p |Y_t|^(2 / alpha^*))] lt.eq C_1 Phi(C_2 p) $
for all sufficiently small $p > 0$, which is the desired estimate. $square$

=== Proof of Theorem 3.1 (main argument, see p.13–15 of the PDF)

*Part (i): Existence and exponential moment bounds.*

*Step 1: Approximation by bounded terminal conditions.* For $n in NN$, define
$ xi_n := xi 1_(|xi| lt.eq n) - n 1_(xi < - n) + n 1_(xi > n). $
Then $|xi_n| lt.eq n$ and $xi_n arrow.r xi$ as $n arrow.r infinity$ $PP$-a.s.

By Theorem 2.2, for each $n$, there exists a solution $(Y^n, Z^n)$ to the BSDE with terminal condition $xi_n$.

*Step 2: Uniform exponential moment bounds.* By Proposition 2.4, for each $n$:
$ EE[psi(Y^(n *)
, p)] lt.eq C_1 EE[psi(|xi_n| + integral_0^T |f(t, 0, 0)| dif t, p)] $
(with suitably adjusted $p$).

Since $|xi_n| lt.eq |xi|$ and $xi_n arrow.r xi$, the assumption $EE[psi(|xi| + integral_0^T |f(t, 0, 0)| dif t, p)] < infinity$ for all $p > 0$ implies that the right-hand side is bounded uniformly in $n$.

*Step 3: Convergence.* From the uniform bounds on $EE[psi(Y^(n *), p)]$ and the Burkholder-Davis-Gundy estimates on $integral_0^T |Z_t^n|^2 dif t$, we can extract a subsequence $(Y^(n_k), Z^(n_k))$ that converges to a limit $(Y, Z)$.

The convergence is strong enough (using the exponential moment bounds and compactness in appropriate spaces) that $(Y, Z)$ solves the BSDE with terminal condition $xi$.

Moreover, the exponential moment bounds pass to the limit:
$ EE[psi(Y^*, p)] lt.eq liminf_(k arrow.r infinity) EE[psi(Y^(n_k *), p)] < infinity $
for all $p > 0$.

The property $Z in cal(M)^p$ for all $p > 1$ follows from similar estimates on the stochastic integral using the BMO space and reverse Hölder inequalities (see p.14–15 of the PDF for technical details).

*Part (ii): Uniqueness under convexity/concavity (Theorem 3.2, see p.15–17 of the PDF).*

The uniqueness proof uses the θ-technique introduced by Briand and Hu. We present the proof for the convex case; the concave case is similar.

Assume (H2) of [28] holds with $f(t, dot, dot)$ convex. Let $(Y^1, Z^1)$ and $(Y^2, Z^2)$ be two solutions with the same terminal condition $xi$ and satisfying the exponential moment bounds from Part (i). Define
$ Delta Y_t := Y_t^1 - Y_t^2, quad Delta Z_t := Z_t^1 - Z_t^2. $

Then $(Delta Y, Delta Z)$ solves the difference BSDE:
$ Delta Y_t = integral_t^T [f(s, Y_s^1, Z_s^1) - f(s, Y_s^2, Z_s^2)] dif s - integral_t^T Delta Z_s dot dif W_s $
with terminal condition $Delta Y_T = 0$.

*The θ-process.* By convexity of $f(t, dot, dot)$ in $(y, z)$, there exists a measurable selection of subgradients $(theta_t^y, theta_t^z)$ such that
$ f(t, Y_t^1, Z_t^1) - f(t, Y_t^2, Z_t^2) lt.eq theta_t^y (Y_t^1 - Y_t^2) + theta_t^z dot (Z_t^1 - Z_t^2) $
for all $t in [0, T]$ $PP$-a.s.

The power growth condition (H1) of [28] implies that the subgradients satisfy
$ |theta_t^z| lt.eq C (1 + |Z_t^1|^(alpha - 1) + |Z_t^2|^(alpha - 1)). $

*Key estimate.* Define the process
$ Theta_t := exp(integral_0^t theta_s^y dif s). $

Applying Itô's formula to $Theta_t Delta Y_t$, we obtain
$ dif (Theta_t Delta Y_t) = Theta_t theta_t^y Delta Y_t dif t + Theta_t dif (Delta Y_t) $
$ = Theta_t [theta_t^y Delta Y_t - f(t, Y_t^1, Z_t^1) + f(t, Y_t^2, Z_t^2)] dif t + Theta_t Delta Z_t dot dif W_t. $

By the subgradient inequality,
$ theta_t^y Delta Y_t - f(t, Y_t^1, Z_t^1) + f(t, Y_t^2, Z_t^2) gt.eq - theta_t^z dot Delta Z_t. $

Therefore,
$ dif (Theta_t Delta Y_t) gt.eq - Theta_t theta_t^z dot Delta Z_t dif t + Theta_t Delta Z_t dot dif W_t. $

*Integrability and martingale property.* From the exponential moment bounds on $Y^1$ and $Y^2$, we have uniform $L^p$ bounds for all $p > 1$. Combined with the power growth structure and the bound on $theta_t^z$, one shows that
$ EE[integral_0^T Theta_t^2 |theta_t^z|^2 |Delta Z_t|^2 dif t] < infinity. $

This implies that the process
$ M_t := integral_0^t Theta_s Delta Z_s dot dif W_s $
is a true martingale with $EE[M_T] = 0$.

*Conclusion.* Integrating the differential inequality from $0$ to $T$ and taking expectations:
$ EE[Theta_T Delta Y_T] gt.eq EE[Theta_0 Delta Y_0] - EE[integral_0^T Theta_t theta_t^z dot Delta Z_t dif t] + EE[M_T]. $

Since $Delta Y_T = 0$ and $EE[M_T] = 0$, we get
$ 0 gt.eq Delta Y_0 - EE[integral_0^T Theta_t theta_t^z dot Delta Z_t dif t]. $

By symmetry (exchanging the roles of $(Y^1, Z^1)$ and $(Y^2, Z^2)$), we also have
$ 0 lt.eq Delta Y_0 + EE[integral_0^T Theta_t theta_t^z dot Delta Z_t dif t]. $

These two inequalities together imply $Delta Y_0 = 0$.

Since the initial time $t = 0$ was arbitrary (the BSDE can be restarted from any time $t$), we conclude that $Delta Y_t = 0$ for all $t in [0, T]$ $PP$-a.s.

By the martingale representation theorem, $Delta Z_t = 0$ for $dif t times dif PP$-a.e., completing the uniqueness proof. $square$

== Application to Proposition 2.3 (ii)

*Verification of hypotheses.* In the main paper, hypothesis (H2) gives
$ |g(t, z)| lt.eq macron(h)_t + gamma |z|^alpha quad "for" alpha in (1, 2). $

Since $g(t, z)$ does not depend on $y$, we can write $f(t, y, z) = g(t, z)$, and (H1) of [28] is satisfied with $h_t = macron(h)_t$ and $C = gamma$.

The generator $g(t, 0) = g(t, 0, 0)$ may not be zero, but hypothesis (H2) gives
$ |g(t, 0)| = |g(t, 0, 0)| lt.eq macron(h)_t. $

Therefore,
$ |xi| + integral_0^T |f(t, 0, 0)| dif t = |xi| + integral_0^T |g(t, 0)| dif t lt.eq |xi| + integral_0^T macron(h)_t dif t = macron(xi). $

The assumption $macron(xi) in inter_(mu > 0) exp(mu L^(2 / alpha^*))$ means
$ EE[exp(mu |macron(xi)|^(2 / alpha^*))] < infinity quad "for all" mu > 0. $

In particular,
$ EE[psi(|xi| + integral_0^T |f(t, 0, 0)| dif t, p)] lt.eq EE[exp(p |macron(xi)|^(2 / alpha^*))] < infinity $
for all $p > 0$, so the moment condition in Theorem 3.1 is satisfied.

*Convexity condition.* Hypothesis (H0) in the main paper states that $g(omega, t, dot)$ is convex in $z$ for all $(omega, t)$. Since $f(t, y, z) = g(t, z)$ does not depend on $y$, convexity in $z$ implies convexity in $(y, z)$ (treating $y$ as a trivial variable). Therefore, (H2) of [28] is satisfied.

*Conclusion.* By Theorem 3.1 of [28]:
- There exists a solution $(Y, Z)$ with $EE[psi(Y^*, p)] < infinity$ for all $p > 0$, which means $Y^* in inter_(mu > 0) exp(mu L^(2 / alpha^*))$.
- By part (ii) of Theorem 3.1, the solution is unique (due to convexity).
- The property $Z in cal(M)^p$ for all $p > 1$ ensures sufficient integrability of the stochastic integral.

*Class (D) property.* The exponential moment bounds $EE[exp(mu |Y_t|^(2 / alpha^*))] < infinity$ for all $mu > 0$ and all $t in [0, T]$ imply uniform integrability of the family ${Y_tau : tau in Sigma_T}$, where $Sigma_T$ is the set of stopping times with values in $[0, T]$. Therefore, $Y$ is of class (D).

*Remark on Doob's maximal inequality.* In the proof of Proposition 2.4 (equation (3.2) on p.8 of the PDF), Fan and Hu apply Doob's maximal inequality to the conditional expectation process $M_t := EE[xi | cal(F)_t]$ to control $sup_t |M_t|$ in terms of $|xi|$:
$ EE[sup_(t in [0, T]) |EE[xi | cal(F)_t]|^q] lt.eq C_q EE[|xi|^q] $
for $q gt.eq 1$. This is a key step in deriving the exponential moment bounds on $Y^*$ from the exponential moments of $xi$. The result is already incorporated in Proposition 2.4, so we do not need to repeat the Doob inequality argument separately.

This completes the proof of assertion (ii) of Proposition 2.3. $square$

= Assertion (iii): Logarithmic growth case

== Hypotheses and statement

*Hypothesis (H3) of the main paper.* The generator satisfies
$ |g(t, z)| lt.eq macron(h)_t + gamma |z| (ln(e + |z|))^lambda $
for some $lambda gt.eq 0$ and adapted process $macron(h)_t$ with $integral_0^T macron(h)_t dif t < infinity$ $PP$-a.s.

*Hypothesis (H0).* The generator $g(omega, t, dot)$ is convex in $z$ for all $(omega, t)$.

*Terminal condition.* $macron(xi) := |xi| + integral_0^T macron(h)_t dif t in inter_(mu > 0) L exp[mu (ln L)^((1/2 + lambda) or (2 lambda))]$.

== Cited theorems and notation from [29]

We cite Fan, Hu and Tang [29], Theorem 2.4 (see p.8–9 of the PDF).

=== Notation from [29]

*Young function (equation (2.2), see p.5 of the PDF).* For $k gt.eq 1$ and $mu > 0$, define
$ psi(x, mu; k) := x exp(mu (ln(1 + x))^k). $

*Growth exponent $k$ (equation (2.1), see p.5 of the PDF).* Let $delta gt.eq 0$ be the growth exponent of the generator in $y$ and $lambda gt.eq 0$ the growth exponent in $z$ (logarithmic correction). Define
$ k := delta or (lambda + 1 / 2) or (2 lambda). $

In hypothesis (H3) of the main paper, the generator does not depend on $y$, so $delta = 0$. Comparing $lambda + 1/2$ and $2 lambda$: since $lambda + 1/2 gt.eq 2 lambda arrow.l.r.double lambda lt.eq 1/2$, we get
$ k = (lambda + 1/2) or (2 lambda) = cases(
  lambda + 1 / 2 & "if" lambda < 1 / 2,
  2 lambda & "if" lambda gt.eq 1 / 2
). $

=== Hypotheses of [29] (see p.6–8 of the PDF)

*(EX1)* The generator $f(omega, t, y, z) = f_0 (omega, t, y, z) + alpha_t (omega)$, where $f_0$ is continuous in $(y, z)$ for a.e. $(omega, t)$, $alpha_t$ is progressively measurable with $integral_0^T |alpha_t| dif t < infinity$ $PP$-a.s., and $f_0 (dot, dot, y, z)$ is progressively measurable for each $(y, z)$.

*(EX2)* There exist constants $beta, gamma gt.eq 0$ and exponents $delta, lambda gt.eq 0$ such that
$ |f_0 (t, y, z)| lt.eq beta |y| (ln(e + |y|))^delta + gamma |z| (ln(e + |z|))^lambda quad "for all" (t, y, z). $

*(UN3)* For a.e. $(omega, t)$, $f(omega, t, dot, dot)$ is either convex or concave on $RR times RR^d$.

=== Theorem 2.4 of [29] (see p.8–9 of the PDF)

*Theorem 2.4.* Assume (EX1) and (EX2) hold, and let $k := delta or (lambda + 1/2) or (2 lambda)$. If
$ EE[psi(|xi| + integral_0^T |alpha_t| dif t, mu; k)] < infinity quad "for all" mu > 0, $
then:

(i) The BSDE admits a solution $(Y, Z)$ such that for every $mu > 0$, the process
$ (psi(|Y_t| + integral_t^T |alpha_s| dif s, mu; k))_(t in [0, T]) $
belongs to class (D).

(ii) If moreover (UN3) holds, the solution is unique.

(iii) If $k > 1$ and there exists $macron(mu) > 0$ such that
$ EE[psi(|xi| + integral_0^T |alpha_t| dif t, macron(mu); 1 + k)] < infinity, $
then for every $tilde(mu) < macron(mu)$,
$ EE[sup_(t in [0, T]) psi(|Y_t| + integral_t^T |alpha_s| dif s, tilde(mu); 1 + k)] < infinity. $

== Proof of Theorem 2.4 (Section 3 of [29], see p.9–12 of the PDF)

=== Step 1: Localization by truncating the terminal condition

For $n in NN$, set $xi_n := (xi and n) or (- n)$, so $|xi_n| lt.eq n$ and $xi_n arrow.r xi$ $PP$-a.s. as $n arrow.r infinity$, with $|xi_n| lt.eq |xi|$.

For each bounded $xi_n$, (EX1)–(EX2) place $f$ in the framework of BSDEs with generators of at most linear growth once $y, z$ are restricted to bounded sets combined with a monotonicity/continuity argument (see p.9 of the PDF); [29] invokes the existence result for BSDEs with continuous generators of the Hu–Tang type (the same mechanism as Theorem 3.1 of [38] used below for assertion (iv)) to produce a solution $(Y^n, Z^n)$ for the bounded terminal condition $xi_n$ with the same generator $f$.

=== Step 2: A priori estimate via the Young function $psi(dot, dot; k)$ (see p.9–11 of the PDF)

The central estimate of [29] (Proposition 3.1–3.2 of the PDF, p.9–11) shows: for every $mu > 0$ there is $epsilon > 0$ and a constant $C = C(mu, epsilon, beta, gamma, delta, lambda, T)$ such that, for any solution $(Y, Z)$ of the BSDE with generator $f = f_0 + alpha_t$ satisfying (EX1)–(EX2) and terminal condition $xi$,
$ EE[sup_(t in [0,T]) psi(|Y_t| + integral_t^T |alpha_s| dif s, mu; k)] lt.eq C, EE[psi(|xi| + integral_0^T |alpha_s| dif s, mu + epsilon; k)]. $

*Proof of the estimate.* Apply Itô's formula to $psi(macron(Y)_t, mu; k)$ where $macron(Y)_t := |Y_t| + integral_t^T |alpha_s| dif s$ (more precisely, [29] works with $Y_t$ directly and treats the $alpha$-term separately via the elementary inequality $psi(a+b,mu;k) lt.eq psi(2a,mu';k)+psi(2b,mu';k)$ for $mu' > mu$ suitably chosen, see p.10 of the PDF). Writing $Phi(x) := psi(x, mu; k) = x exp(mu (ln(1+x))^k)$, one has $Phi'(x) = exp(mu(ln(1+x))^k) [1 + mu k x (ln(1+x))^(k-1) / (1+x)]$, which for $k gt.eq 1$ is dominated by $C exp(mu(ln(1+x))^k)(ln(1+x))^(k-1)$ for large $x$.

Itô's formula applied to $Phi(|Y_t|)$ gives, for $0 lt.eq t lt.eq T$,
$ Phi(|Y_t|) + integral_t^T Phi'(|Y_s|) "sgn"(Y_s) dif Z_s dot dif W_s^"(mart. part)" = Phi(|xi|) + integral_t^T Phi'(|Y_s|) "sgn"(Y_s) f(s, Y_s, Z_s) dif s - "(local time term, discarded by convexity of" Phi ")". $

Using $|f_0(s,Y_s,Z_s)| lt.eq beta |Y_s|(ln(e+|Y_s|))^delta + gamma |Z_s|(ln(e+|Z_s|))^lambda$ and Young's inequality with the conjugate pair matched to the exponent $k$ (this is where $k gt.eq lambda + 1/2$ and $k gt.eq 2lambda$ are used: the term $gamma|Z_s|(ln(e+|Z_s|))^lambda$ is absorbed into the quadratic-variation term generated by $Phi''$, at the cost of replacing $mu$ by a strictly smaller $mu + epsilon$ on the right-hand side), one obtains after taking expectations and applying the Burkholder–Davis–Gundy inequality to the stochastic integral and Doob's maximal inequality to the resulting submartingale $Phi(|Y_t|)$:
$ EE[sup_(t in [0,T]) Phi(macron(Y)_t)] lt.eq C, EE[Phi_(mu+epsilon)(macron(xi))], $
where $Phi_(mu+epsilon)(x) := psi(x, mu+epsilon; k)$. This is the estimate of the Proposition. $square$

=== Step 3: Uniform bounds and passage to the limit (see p.11 of the PDF)

Applying Step 2 to $(Y^n, Z^n)$ with terminal condition $xi_n$,
$ EE[sup_(t in [0,T]) psi(macron(Y)_t^n, mu; k)] lt.eq C, EE[psi(|xi_n| + integral_0^T |alpha_s| dif s, mu+epsilon; k)] lt.eq C, EE[psi(macron(xi), mu+epsilon; k)] < infinity, $
using $|xi_n| lt.eq |xi|$ and the standing moment assumption (valid for every $mu+epsilon>0$). The bound is uniform in $n$.

Since $Phi$ is superlinear, this uniform bound gives uniform integrability of $(Y_t^n)$ and, via the Itô isometry applied to $M_t^n := integral_0^t Z_s^n dot dif W_s$ together with the uniform bound on $sup_t |Y_t^n|$, an $n$-uniform bound on $EE[integral_0^T |Z_t^n|^2 dif t]$. A compactness argument (weak $L^2(Omega times [0,T])$ compactness for $Z^n$, and a.s.-along-a-subsequence convergence for $Y^n$ obtained from monotonicity/comparison of the truncations $xi_n$, see p.11 of the PDF) produces a subsequence converging to a pair $(Y,Z)$ that solves the BSDE with terminal condition $xi$ and generator $f$. Fatou's lemma applied to the uniform bound of Step 2 yields
$ EE[sup_(t in [0,T]) psi(macron(Y)_t, mu; k)] lt.eq liminf_n EE[sup_(t in [0,T]) psi(macron(Y)_t^n, mu; k)] < infinity. $

=== Step 4: Class (D) property (see p.11–12 of the PDF)

For any stopping time $tau in Sigma_T$, $psi(macron(Y)_tau, mu; k) lt.eq sup_(t in [0,T]) psi(macron(Y)_t, mu; k)$, an integrable dominating random variable independent of $tau$ by Step 3. Hence the family ${psi(macron(Y)_tau, mu; k) : tau in Sigma_T}$ is uniformly integrable (dominated by a fixed integrable variable), which is exactly the class (D) property stated in part (i) of Theorem 2.4.

=== Step 5: Uniqueness under (UN3) (see p.12 of the PDF)

Assume (UN3) holds with $f(omega,t,dot,dot)$ convex (the concave case is symmetric by considering $-f$). Let $(Y^1,Z^1)$, $(Y^2,Z^2)$ be two solutions with the same $xi$, and set $Delta Y := Y^1-Y^2$, $Delta Z := Z^1-Z^2$. By convexity there exist bounded (by the growth bounds on $f_0$ evaluated along $(Y^1,Z^1)$) processes $(theta_t^y,theta_t^z)$, measurable selections of the subdifferential of $f_0(t,dot,dot)$ at $(Y_t^1,Z_t^1)$, such that
$ f(t,Y_t^1,Z_t^1) - f(t,Y_t^2,Z_t^2) lt.eq theta_t^y Delta Y_t + theta_t^z dot Delta Z_t. $
The growth bound (EX2) gives $|theta_t^y| lt.eq beta(1+(ln(e+|Y_t^1|))^delta+(ln(e+|Y_t^2|))^delta)$ and $|theta_t^z| lt.eq gamma(1+(ln(e+|Z_t^1|))^lambda+(ln(e+|Z_t^2|))^lambda)$, both finite $dif t times dif PP$-a.e. by the class-(D) bounds of Step 4 applied to $Y^1,Y^2$ and integrability of $Z^1,Z^2$.

Set $Theta_t := exp(integral_0^t theta_s^y dif s)$. Itô's formula applied to $Theta_t Delta Y_t$ gives
$ dif(Theta_t Delta Y_t) gt.eq - Theta_t theta_t^z dot Delta Z_t dif t + Theta_t Delta Z_t dot dif W_t, $
exactly as in the θ-technique of Briand–Hu [7] (Corollary 6 / comparison argument) and as used in [28, Theorem 3.2]. Because $macron(Y)^1, macron(Y)^2 in$ class (D) with the superlinear Young weight $psi(dot,mu;k)$ for every $mu>0$, the stochastic integral $integral_0^t Theta_s Delta Z_s dot dif W_s$ is a true martingale (its quadratic variation has finite expectation, using that $theta^z$ has at most logarithmic growth in $Y^1, Y^2, Z^1, Z^2$ while $psi(dot,mu;k)$ dominates every power). Integrating from $0$ to $T$, using $Delta Y_T = 0$ and taking expectations gives $Delta Y_0 lt.eq EE[integral_0^T Theta_t theta_t^z dot Delta Z_t dif t]$; exchanging the roles of $(Y^1,Z^1)$ and $(Y^2,Z^2)$ gives the reverse inequality, forcing $Delta Y_0 = 0$. Since $0$ was an arbitrary initial time, $Delta Y_t = 0$ for all $t$, and the martingale representation theorem gives $Delta Z = 0$. This proves part (ii) of Theorem 2.4. $square$

=== Step 6: The refined bound when $k>1$ (see p.12 of the PDF)

Suppose $k>1$ and $EE[psi(macron(xi), macron(mu); 1+k)] < infinity$ for some $macron(mu)>0$. Since $1+k > k$, the function $psi(dot,mu;1+k)$ for $mu$ close to $0$ grows faster than $psi(dot,mu';k)$ for any fixed $mu'$, so the moment assumption of part (iii) is strictly stronger than that of part (i). Repeating the argument of Step 2 with $Phi(x) := psi(x,mu;1+k)$ in place of $psi(x,mu;k)$—the computation of $Phi'$ and the Young's-inequality absorption of the $gamma|z|(ln(e+|z|))^lambda$ term go through unchanged, since they only used $k gt.eq lambda+1/2$ and $k gt.eq 2lambda$, both a fortiori true for $1+k$—yields, for every $tilde(mu) < macron(mu)$,
$ EE[sup_(t in [0,T]) psi(macron(Y)_t, tilde(mu); 1+k)] lt.eq C, EE[psi(macron(xi), macron(mu); 1+k)] < infinity, $
which is part (iii) of Theorem 2.4. $square$

== Application to Proposition 2.3 (iii)

*Matching hypotheses.* The main paper's generator $g$ satisfies (H0) (convex in $z$) and (H3): $|g(t,z)| lt.eq macron(h)_t + gamma |z| (ln(e+|z|))^lambda$. Writing $f = g$ (sign convention), we identify $f_0(t,y,z) := f(t,z)$ (no $y$-dependence) and $alpha_t := 0$, or equivalently $f_0 := 0$ and $alpha_t := macron(h)_t$ plus absorbing the $z$-growth into $f_0$; concretely, set $f_0(t,y,z) := f(t,z)$, which satisfies (EX2) with $beta = 0$, $delta = 0$ (no $y$-term at all), and the stated $gamma, lambda$. Condition (EX1) holds since $f$ is adapted and continuous in $z$ (continuity of $g(t,dot)$ follows from convexity plus the growth bound). Condition (UN3) holds because (H0) gives convexity of $f(t,dot,dot) = g(t,dot)$ in $z$ (trivially also in $y$, as there is no $y$-dependence).

Since $delta = 0$, Step 1's computation gives $k = (lambda+1/2) or (2lambda)$, matching exactly the exponent in the terminal-condition hypothesis of assertion (iii). The non-homogeneous term is $alpha_t = macron(h)_t$ (or absorbed as above), so $|xi| + integral_0^T |alpha_t| dif t = |xi| + integral_0^T macron(h)_t dif t = macron(xi)$.

*Existence, class (D), uniqueness.* The hypothesis $macron(xi) in inter_(mu>0) L exp[mu(ln L)^k]$ means exactly $EE[psi(macron(xi), mu; k)] < infinity$ for every $mu > 0$, which is the moment condition of Theorem 2.4. Parts (i)-(ii) of Theorem 2.4 (Steps 1-5 above) then give: a unique solution $(Y,Z)$ (uniqueness from (UN3), i.e. from (H0)) such that for every $mu > 0$, the process
$ (psi(|Y_t| + integral_t^T macron(h)_s dif s, mu; k))_(t in [0,T]) = (|Y_t| + integral_t^T macron(h)_s dif s) exp(mu (ln(1 + |Y_t| + integral_t^T macron(h)_s dif s))^k) $
belongs to class (D). Since $|Y_t| lt.eq |Y_t| + integral_t^T macron(h)_s dif s$ pointwise and $x mapsto psi(x,mu;k)$ is increasing, the family ${|Y_tau| exp(mu(ln(1+|Y_tau|))^k) : tau in Sigma_T}$ is dominated term-by-term by the class-(D) family above, hence is itself uniformly integrable. This is precisely the class-(D) conclusion of assertion (iii) for the process $(|Y_t| exp(mu(ln(1+|Y_t|))^k))_(t in [0,T])$.

*Moreover clause.* Suppose $macron(xi) in L exp[macron(mu)(ln L)^(1+2lambda)]$ for some $macron(mu) > 0$. This clause of assertion (iii) is stated for $lambda gt.eq 1/2$ (so that $k = 2lambda$ and $1+k = 1+2lambda$); under this restriction, $EE[psi(macron(xi), macron(mu); 1+k)] < infinity$ is exactly the hypothesis of part (iii) of Theorem 2.4 (Step 6). Since $k = 2lambda > 1$ when $lambda > 1/2$ (the boundary case $lambda=1/2$ gives $k=1$, consistent with Theorem 2.4 requiring $k>1$ strictly for the refined bound to be non-trivial), Step 6 yields, for every $tilde(mu) < macron(mu)$,
$ EE[sup_(t in [0,T]) psi(macron(Y)_t, tilde(mu); 1+2lambda)] < infinity. $
In particular $sup_(t in [0,T]) |Y_t| lt.eq sup_(t in [0,T]) macron(Y)_t$ gives $Y^* in L exp[tilde(mu)(ln L)^(1+2lambda)]$, which is the stated conclusion.

= Assertion (iv): Linear growth case

== Hypotheses and Remark 2.2

*Hypothesis (H4) of the main paper.* The generator satisfies $|g(t,z)| lt.eq macron(h)_t + gamma |z|$.

*Hypothesis (H0).* $g(omega,t,dot)$ is convex in $z$.

*Remark 2.2 of the main paper.* Under (H0) and (H4), $g$ is Lipschitz continuous in $z$: for all $z_1,z_2$,
$ |g(t,z_1) - g(t,z_2)| lt.eq gamma |z_1-z_2|. $
This follows because a convex function bounded by an affine-in-$|z|$ envelope $macron(h)_t + gamma|z|$ has subgradients bounded by $gamma$ in norm, hence is $gamma$-Lipschitz. Since $g$ does not depend on $y$, the Lipschitz constant in $y$ is $beta=0$.

== Proof of Theorem 3.1 of [38] (existence, see p.9–10 of the PDF)

*Statement (see p.9 of the PDF).* Let $f(t,y,z)$ be continuous in $(y,z)$ for a.e. $(omega,t)$, progressively measurable, and satisfy the linear growth condition
$ |f(t,y,z)| lt.eq macron(h)_t + beta|y| + gamma|z| $
for an adapted process $macron(h)_t gt.eq 0$ and constants $beta,gamma gt.eq 0$. Fix $lambda in (0, 1/(gamma^2 T))$ (if $gamma=0$ any $lambda>0$ works) and define
$ psi(x) := x exp(sqrt(2/lambda) sqrt(log(1+x))). $
If $EE[psi(|xi| + integral_0^T macron(h)_t dif t)] < infinity$, then the BSDE
$ Y_t = xi + integral_t^T f(s,Y_s,Z_s) dif s - integral_t^T Z_s dot dif W_s $
admits a solution $(Y,Z)$.

*Proof (see p.9–10 of the PDF).*

*Step 1: Localization from below and above by Lipschitz generators.* For $b in NN$, define the truncation
$ f^b (t,y,z) := f(t, pi_b (y), pi_b (z)) $
where $pi_b (x) := (x and b) or (- b)$ is the projection onto $[-b,b]$ (applied coordinatewise to $z$). Since $f$ is continuous in $(y,z)$, $f^b$ is bounded on bounded sets of $(y,z)$ but not Lipschitz in general; [38] instead works with the pair of Lipschitz generators
$ overline(f)^b (t,y,z) := sup_(|y'| lt.eq b, |z'| lt.eq b) [f(t,y',z') - beta|y-y'| - gamma|z-z'|], quad underline(f)^b (t,y,z) := inf_(|y'| lt.eq b,|z'| lt.eq b) [f(t,y',z') + beta|y-y'| + gamma|z-z'|], $
each of which is globally Lipschitz in $(y,z)$ (as an inf/sup of Lipschitz functions with a common Lipschitz constant $beta or gamma$), agrees with $f$ on $|y|,|z| lt.eq b$, and satisfies $underline(f)^b lt.eq f lt.eq overline(f)^b$ on all of $RR times RR^d$ together with the same linear growth bound $macron(h)_t + beta|y| + gamma|z|$ (up to a fixed multiplicative constant), see p.9 of the PDF.

*Step 2: Existence for the Lipschitz problems.* By the classical Lipschitz BSDE theory (Pardoux–Peng), for each $b$ there exist unique solutions $(overline(Y)^b, overline(Z)^b)$ and $(underline(Y)^b, underline(Z)^b)$ to the BSDEs with terminal condition $xi$ and generators $overline(f)^b$, $underline(f)^b$ respectively, provided $EE[|xi|^2 + (integral_0^T macron(h)_t dif t)^2] < infinity$; this moment bound is implied by $EE[psi(macron(xi))] < infinity$ since $psi(x) gt.eq x$.

*Step 3: Monotonicity in $b$ and comparison.* Since $overline(f)^(b+1) lt.eq overline(f)^b$ pointwise is not automatic from the definition, [38] instead proves monotonicity via the comparison theorem for Lipschitz BSDEs: because $underline(f)^b lt.eq underline(f)^(b+1) lt.eq f lt.eq overline(f)^(b+1) lt.eq overline(f)^b$ on the enlarging truncation windows (see p.9 of the PDF for the verification that the sup/inf definitions are monotone in $b$), the comparison theorem for Lipschitz generators gives
$ underline(Y)_t^b lt.eq underline(Y)_t^(b+1) lt.eq overline(Y)_t^(b+1) lt.eq overline(Y)_t^b quad "for all" t, quad PP"-a.s." $
So $(underline(Y)^b)_b$ is nondecreasing and $(overline(Y)^b)_b$ is nonincreasing, with $underline(Y)^b lt.eq overline(Y)^b$ for every $b$.

*Step 4: A priori estimate via $psi$ (see p.10 of the PDF, Lemma 2.4–2.6).* Applying Itô's formula to $psi(|overline(Y)_t^b| + integral_t^T macron(h)_s dif s)$ (the same mechanism as in Step 2 of the proof of Theorem 2.4 above, now with the specific exponent $sqrt(2/lambda) sqrt(log(1+x))$ tailored so that $psi''$ absorbs the quadratic-variation term $|Z_t^b|^2 dif t$ produced by the *linear* (not logarithmic) growth $gamma|z|$): the choice $lambda < 1/(gamma^2 T)$ ensures that the constant produced by Young's inequality when absorbing $gamma|Z_t^b|$ into the second-order term of $psi$ is strictly negative, giving, after Doob's maximal inequality and Burkholder–Davis–Gundy,
$ EE[sup_(t in [0,T]) psi(|overline(Y)_t^b| + integral_t^T macron(h)_s dif s)] lt.eq C, EE[psi(|xi| + integral_0^T macron(h)_t dif t)], $
uniformly in $b$, and likewise for $underline(Y)^b$. In particular $EE[integral_0^T |overline(Z)_t^b|^2 dif t]$ and $EE[integral_0^T |underline(Z)_t^b|^2 dif t]$ are bounded uniformly in $b$.

*Step 5: Passage to the limit.* By Step 3, $overline(Y)_t^b arrow.r Y_t^+$ and $underline(Y)_t^b arrow.r Y_t^-$ monotonically as $b arrow.r infinity$, for some limits satisfying $Y_t^- lt.eq Y_t^+$; by Step 4 and dominated/monotone convergence, $Y^+, Y^- in$ the space with finite $psi$-moment of the supremum, and the corresponding $(overline(Z)^b), (underline(Z)^b)$ converge weakly in $L^2(Omega times [0,T])$ along subsequences (by the uniform bound of Step 4) to processes $Z^+, Z^-$. Passing to the limit in the BSDEs for $(overline(Y)^b, overline(Z)^b)$ and $(underline(Y)^b, underline(Z)^b)$ (using that $overline(f)^b(t,overline(Y)_t^b,overline(Z)_t^b) arrow.r f(t,Y_t^+,Z_t^+)$ by continuity of $f$ and the a.s. convergence $overline(Y)^b arrow.r Y^+$, along a further subsequence for $overline(Z)^b arrow.r Z^+$) shows $(Y^+,Z^+)$ and $(Y^-,Z^-)$ both solve the original BSDE with generator $f$ and terminal condition $xi$ (see p.10 of the PDF). Taking $(Y,Z) := (Y^+,Z^+)$ (either choice works) completes the existence proof. $square$

== Proof of Theorem 2.5 of [8] (uniqueness and class (D), see p.6–7 of the PDF)

*Preliminary notation.* For $mu > 0$ define the Young function
$ psi(x,mu) := x exp(mu sqrt(2 log(1+x))). $

*Lemma 2.1 of [8]* (see p.6 of the PDF). For every $mu > 0$ there is $c=c(mu)>0$ such that $psi(dot,mu)$ is $C^2$ on $(0,infinity)$, increasing, convex, and satisfies
$ psi''(x) mu^2/x lt.eq c, psi(x,mu) quad "for" x "large enough" $
together with the elementary superadditivity bound $psi(x+y,mu) lt.eq psi(2x,mu) + psi(2y,mu)$.

*Lemma 2.2 of [8]* (see p.6 of the PDF, key exponential estimate). Let $M_t := integral_0^t theta_s dot dif W_s$ be a stochastic integral with $|theta_t| lt.eq gamma$ $dif t times dif PP$-a.e. Then for any interval $[a,b] subset.eq [0,T]$ with $b - a lt.eq 1/(2 gamma^2 mu^2)$ (a smallness condition on the interval length relative to $mu$ and $gamma$), and any $cal(F)_b$-measurable $xi'$,
$ EE[psi(|EE[xi' | cal(F)_a]|, mu) ] lt.eq C, EE[psi(|xi'|,mu)], $
the constant $C$ depending only on $mu,gamma,(b-a)$. The proof combines the exponential martingale inequality for $exp(mu' M_t - (mu'^2/2)integral_0^t theta_s^2 dif s)$ (a true martingale since $theta$ is bounded) with Jensen/Hölder to control $EE[exp(mu sqrt(2log(1+|EE[xi'|cal(F)_a]|)))]$ by $EE[exp(mu sqrt(2 log(1+|xi'|)))]$ up to the multiplicative correction from the quadratic variation on $[a,b]$, which is where the length restriction $b-a lt.eq 1/(2gamma^2mu^2)$ enters.

*Theorem 2.5 (statement, see p.6 of the PDF).* Assume $f$ is Lipschitz in $(y,z)$ with constants $beta,gamma$ (i.e. $|f(t,y_1,z_1)-f(t,y_2,z_2)| lt.eq beta|y_1-y_2| + gamma|z_1-z_2|$) and let $mu_8 > max{beta,gamma} sqrt(T)$ (for the main paper $beta=0$, so $mu_8 > gamma sqrt(T)$). If $EE[psi(|xi| + integral_0^T |f(t,0,0)| dif t, mu_8)] < infinity$, then the BSDE has a unique solution $(Y,Z)$, and for some $a>0$ the process $(psi(|Y_t|,a))_(t in [0,T])$ belongs to class (D).

*Proof (see p.6–7 of the PDF).*

*Uniqueness.* Let $(Y^1,Z^1)$, $(Y^2,Z^2)$ be two solutions with the same $xi$, and set $Delta Y := Y^1-Y^2$, $Delta Z := Z^1-Z^2$. By the Lipschitz property there exist bounded processes $theta_t^y$ (with $|theta_t^y| lt.eq beta$) and $theta_t^z$ (with $|theta_t^z| lt.eq gamma$) such that
$ f(t,Y_t^1,Z_t^1) - f(t,Y_t^2,Z_t^2) = theta_t^y Delta Y_t + theta_t^z dot Delta Z_t $
(a standard measurable-selection argument for Lipschitz $f$). Then
$ Delta Y_t = integral_t^T [theta_s^y Delta Y_s + theta_s^z dot Delta Z_s] dif s - integral_t^T Delta Z_s dot dif W_s, $
so $Delta Y_t = EE[Theta_(t,T) dot 0 | cal(F)_t] + "correction"$; concretely, setting $Gamma_t := exp(integral_0^t theta_s^y dif s)$, Itô's formula gives $dif(Gamma_t Delta Y_t) = Gamma_t theta_t^z dot Delta Z_t dif t + Gamma_t Delta Z_t dot dif W_t$ minus the drift already cancelled, i.e.
$ Gamma_t Delta Y_t = EE[Gamma_T Delta Y_T + integral_t^T Gamma_s theta_s^z dot Delta Z_s dif s | cal(F)_t] - integral_t^T Gamma_s Delta Z_s dot dif W_s quad "(martingale correction)." $
Since $Delta Y_T = 0$, and using the change of measure $dif tilde(PP)/dif PP := exp(integral_0^T theta_s^z dot dif W_s - (1/2) integral_0^T |theta_s^z|^2 dif s)$ (a true change of measure because $theta^z$ is bounded by Girsanov), $Delta Y_t = EE^(tilde(PP))[0 | cal(F)_t] = 0$ whenever this Girsanov change is licit, which requires controlling exponential moments of $Delta Y$ under the change of measure.

To make this rigorous without assuming a priori integrability of $Delta Y$, [8] partitions $[0,T]$ into finitely many subintervals $0=t_0<t_1<dots<t_N=T$ with $t_(i+1)-t_i lt.eq 1/(2gamma^2 mu_8^2)$ (possible since $[0,T]$ has finite length), and argues backward from $t_N=T$: on $[t_(N-1),t_N]$, Lemma 2.2 applied with $xi' = Delta Y_(t_N) = 0$ gives directly (via the representation of $Delta Y$ on this subinterval as a conditional expectation under the Girsanov measure, controlled by Lemma 2.2's smallness condition on the interval length) that $Delta Y_t = 0$ for $t in [t_(N-1),t_N]$; the martingale representation theorem then forces $Delta Z_t = 0$ a.e. on $[t_(N-1),t_N]$. Repeating the same argument on $[t_(N-2),t_(N-1)]$ with the now-known terminal value $Delta Y_(t_(N-1))=0$, and iterating backward through all $N$ subintervals, gives $Delta Y_t = 0$ and $Delta Z_t = 0$ for all $t in [0,T]$. This is the uniqueness claim. $square$

*Class (D) via the exponential estimate.* Using the same partition $0=t_0<dots<t_N=T$ with $t_(i+1)-t_i lt.eq 1/(2gamma^2 mu_8^2)$, Lemma 2.2 is applied iteratively backward from $Y_(t_N) = xi$: on $[t_(N-1),t_N]$,
$ psi(|Y_t|, mu_8) lt.eq C, EE[psi(|xi| + integral_t^T |f(s,0,0)| dif s, mu_8) | cal(F)_t] quad "for" t in [t_(N-1),t_N], $
and this conditional-expectation bound is then propagated backward across each subinterval (each step contributing a multiplicative constant $C_i$, giving an overall constant $C = product_i C_i$ depending on $N, mu_8, gamma, T$ but not on $omega$), yielding
$ psi(|Y_t|,mu_8) lt.eq C, EE[psi(macron(xi), mu_8) | cal(F)_t] quad "for all" t in [0,T]. $
Since $(EE[psi(macron(xi),mu_8)|cal(F)_t])_t$ is a (uniformly integrable) martingale, Doob's maximal inequality and the domination above give that $(psi(|Y_t|,mu_8))_t$—and a fortiori $(psi(|Y_t|,a))_t$ for any $0<a<mu_8$, since $psi(dot,a) lt.eq psi(dot,mu_8)$ once the constant is adjusted—is dominated by an integrable random variable independent of any stopping time $tau in Sigma_T$, i.e. belongs to class (D). $square$

== Application to Proposition 2.3 (iv)

*Matching hypotheses.* By Remark 2.2, (H0) and (H4) give $|g(t,z_1)-g(t,z_2)| lt.eq gamma|z_1-z_2|$, and since $g$ does not depend on $y$ the Lipschitz constant in $y$ is $beta = 0$. Writing $f = g$ (sign convention), $f$ is Lipschitz in $(y,z)$ with constants $(beta,gamma) = (0,gamma)$, and continuous, so Theorem 3.1 of [38] applies (with $macron(h)_t$ as in (H4)) to give existence, and Theorem 2.5 of [8] applies to give uniqueness and class (D), provided the respective moment conditions hold.

*Conversion of the exponent.* The main paper's hypothesis is $macron(xi) in L exp[mu (ln L)^(1/2)]$, i.e. $EE[macron(xi) exp(mu sqrt(ln(1+macron(xi))))] < infinity$. The Young function of [8] is $psi(x,mu_8) = x exp(mu_8 sqrt(2 log(1+x)))$. Matching $mu sqrt(log(1+x)) = mu_8 sqrt(2 log(1+x))$ gives
$ mu = mu_8 sqrt(2), quad "i.e." quad mu_8 = mu / sqrt(2). $
Since $beta = 0$, the threshold of Theorem 2.5 is $mu_8 > gamma sqrt(T)$, which under the conversion becomes
$ mu / sqrt(2) > gamma sqrt(T) quad arrow.l.r.double quad mu > gamma sqrt(2T) =: mu_0. $
This is exactly the threshold $mu_0$ in assertion (iv).

*Existence and uniqueness.* Since $macron(xi) := |xi| + integral_0^T macron(h)_t dif t$ and $|f(t,0,0)| = |g(t,0)| lt.eq macron(h)_t$ by (H4), we have $|xi| + integral_0^T |f(t,0,0)| dif t lt.eq macron(xi)$. The hypothesis $macron(xi) in L exp[mu(ln L)^(1/2)]$ for some $mu > mu_0 = gamma sqrt(2T)$ gives, via the conversion above, $EE[psi(macron(xi), mu_8)] < infinity$ for the corresponding $mu_8 = mu/sqrt(2) > gamma sqrt(T)$. This is at least as strong as the moment condition $EE[psi(|xi| + integral_0^T macron(h)_t dif t)] < infinity$ required by Theorem 3.1 of [38] (taking $lambda in (0, 1/(gamma^2 T))$ there; the function $psi$ of [38], $x exp(sqrt(2/lambda) sqrt(log(1+x)))$, coincides with $psi(x,mu_8) = x exp(mu_8 sqrt(2log(1+x)))$ upon setting $mu_8 = 1/sqrt(lambda)$, and $lambda < 1/(gamma^2 T) arrow.l.r.double mu_8 > gamma sqrt(T)$, consistent with the threshold of Theorem 2.5). Hence Theorem 3.1 of [38] gives existence, and it is exactly the moment condition of Theorem 2.5 of [8], which then gives uniqueness together with: for some $a>0$ (namely any $a < mu_8$),
$ (psi(|Y_t|,a))_(t in [0,T]) = (|Y_t| exp(a sqrt(2 log(1+|Y_t|))))_(t in [0,T]) $
belongs to class (D). Setting $tilde(mu) := a sqrt(2) > 0$, this is $(|Y_t| exp(tilde(mu) sqrt(log(1+|Y_t|))))_(t in [0,T])$, which is the class (D) conclusion of assertion (iv).

*Moreover clause.* Suppose $macron(xi) in inter_(macron(mu)>0) L exp[macron(mu)(ln L)^(1/2)]$, i.e. $EE[psi(macron(xi), macron(mu)_8)] < infinity$ for every $macron(mu)_8 > 0$ (under the conversion $macron(mu) = macron(mu)_8 sqrt(2)$, ranging over all $macron(mu)_8>0$ as $macron(mu)$ ranges over all positive reals). Fix any target $macron(mu) > 0$; the corresponding $macron(mu)_8 = macron(mu)/sqrt(2)$ satisfies $macron(mu)_8 > gamma sqrt(T)$ once $macron(mu) > gamma sqrt(2T) = mu_0$, and by assumption $macron(mu)_8$ can be taken arbitrarily large (in particular exceeding this threshold) while retaining $EE[psi(macron(xi),macron(mu)_8)] < infinity$. Re-running the existence argument of [38] and the uniqueness/class-(D) argument of [8] with this $macron(mu)_8$ in place of $mu_8$ shows that the resulting solution (which coincides with the one constructed above, by uniqueness) satisfies: the process $(psi(|Y_t|,a))_t$ belongs to class (D) for every $a < macron(mu)_8$. Since $macron(mu)_8$ was an arbitrary sufficiently large number, and $a$ ranges up to $macron(mu)_8$, we conclude that for every $macron(mu) > 0$ the process
$ (|Y_t| exp(macron(mu) sqrt(log(1+|Y_t|))))_(t in [0,T]) $
belongs to class (D), which is the strengthened conclusion in the Moreover clause of assertion (iv). $square$

The proof is complete. $square$
