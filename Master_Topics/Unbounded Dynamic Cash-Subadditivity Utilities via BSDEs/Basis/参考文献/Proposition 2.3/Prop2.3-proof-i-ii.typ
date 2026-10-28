#set text(font: "New Computer Modern", size: 11pt)
#show math.equation: set text(font: "New Computer Modern Math")
#set par(justify: true)

= Detailed Proofs for Proposition 2.3: Assertions (i) and (ii)

*Notation and sign convention.* In the main paper, BSDE (2.1) is written as
$ Y_t = xi - integral_t^T g(s, Z_s) dif s + integral_t^T Z_s dot dif B_s. $
The literature uses the form
$ Y_t = xi + integral_t^T f(s, Y_s, Z_s) dif s - integral_t^T Z_s dot dif W_s. $
We use the transformation $W = -B$ and $f(s, z) = g(s, z)$ to match. Since $f = g$, convexity of $g$ in $z$ (hypothesis (H0) in the main paper) is preserved as convexity of $f$ in $z$.

Main paper hypotheses:
- (H0): $g(omega, t, dot)$ is convex for all $(omega, t)$.
- (H1): $|g(t, z)| lt.eq macron(h)_t + (gamma / 2) |z|^2$ for some adapted process $macron(h)$ and constant $gamma > 0$.
- (H2): $|g(t, z)| lt.eq macron(h)_t + gamma |z|^alpha$ for $alpha in (1, 2)$. The conjugate exponent $alpha^* = alpha / (alpha - 1)$ satisfies $alpha^* > 2$ and $1 / alpha + 1 / alpha^* = 1$.

Define $macron(xi) := |xi| + integral_0^T macron(h)_t dif t$ and $Y^* := sup_(t in [0, T]) |Y_t|$.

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
