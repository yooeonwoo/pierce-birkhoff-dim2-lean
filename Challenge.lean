/-
Copyright 2025 The Formal Conjectures Authors.
Modifications Copyright 2026 Eonwoo Yoo.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Topology.Instances.Real.Lemmas

@[expose] public section

/-!
# Pierce–Birkhoff Conjecture in Dimension Two (Mahé 1984)

The Pierce–Birkhoff conjecture, originally posed by Garrett Birkhoff and Richard S. Pierce (1956)
and formulated in its modern piecewise-polynomial form by Melvin Henriksen and John R. Isbell
(1962), asks whether every continuous piecewise-polynomial function $f : \mathbb{R}^n \to \mathbb{R}$
defined on a finite closed semi-algebraic cover of $\mathbb{R}^n$ can be expressed as a finite
supremum of finite infima of polynomials in $\mathbb{R}[x_1, \dots, x_n]$.

For $n = 2$, Louis Mahé (1984) proved that the conjecture holds (an independent cylindrical
approach was also outlined by Gustave Efroymson, and later presented systematically by
Charles N. Delzell in 2010 alongside Madden's real-spectrum separation framework). By contrast,
the general conjecture in higher dimensions fails (disproved in dimension $30$; see
`PALOMAR-2026-11-27-000027`).

This file states `PierceBirkhoff.pierce_birkhoff_conjecture_dim_two` and its supporting
definitions `IsSemiAlgebraic` and `IsPiecewiseMvPolynomial` from
`google-deepmind/formal-conjectures` (`FormalConjectures/Wikipedia/PierceBirkhoff.lean` at commit
`f606af160664c5a10952e9a957b100a1cd45bbeb`) verbatim in both namespace and type.

*References:*
- G. Birkhoff, R. S. Pierce, *Lattice-ordered rings*, An. Acad. Brasil. Ci. **28** (1956), 41–69.
- M. Henriksen, J. R. Isbell, *Lattice-ordered rings and function rings*, Pacific J. Math. **12**
  (1962), 533–565.
- L. Mahé, *On the Pierce–Birkhoff conjecture*, Rocky Mountain J. Math. **14** (1984), no. 4,
  983–986, https://doi.org/10.1216/RMJ-1984-14-4-983.
- J. J. Madden, *Pierce–Birkhoff rings*, Arch. Math. **53** (1989), 565–570,
  https://doi.org/10.1007/BF01199816.
- C. N. Delzell, *Extension of the two-variable Pierce–Birkhoff conjecture to generalized
  polynomials*, arXiv:1002.0038 (2010).
-/

namespace PierceBirkhoff

/--
A set is semi-algebraic in `ℝⁿ` if it can be described by a finite union of sets, each defined by
finitely many simultaneous multivariate polynomial equations and strict inequalities.
-/
def IsSemiAlgebraic {n : ℕ} (S : Set (Fin n → ℝ)) : Prop :=
  ∃ (ι : Type) (p₀ p₁ : ι → Finset (MvPolynomial (Fin n) ℝ)), Finite ι ∧
    S = ⋃ i, {x | (∀ p ∈ p₀ i, MvPolynomial.eval x p = 0) ∧
      ∀ p ∈ p₁ i, MvPolynomial.eval x p > 0}

/--
A function `f : ℝⁿ → ℝ` is piecewise polynomial if there exists a finite covering of `ℝⁿ` by
closed semi-algebraic sets such that the restriction of `f` to each set in the covering is
polynomial.
-/
def IsPiecewiseMvPolynomial {n : ℕ} (f : (Fin n → ℝ) → ℝ) : Prop :=
  ∃ (ι : Type) (P : ι → Set (Fin n → ℝ))
    (g : ι → MvPolynomial (Fin n) ℝ),
    Finite ι ∧
    (∀ i, IsClosed (P i)) ∧
    (∀ i, IsSemiAlgebraic (P i)) ∧
    (⋃ i, P i) = Set.univ ∧
    ∀ᵉ (i : ι) (x ∈ P i), f x = MvPolynomial.eval x (g i)

/--
The Pierce-Birkhoff conjecture holds for `n = 2`.
This was proved by Louis Mahé.
-/
theorem pierce_birkhoff_conjecture_dim_two
    (f : (Fin 2 → ℝ) → ℝ) (hf : IsPiecewiseMvPolynomial f) :
    ∃ (ι κ : Type) (g : ι → κ → MvPolynomial (Fin 2) ℝ), Finite ι ∧ Finite κ ∧
      ∀ x, f x = ⨆ i, ⨅ j, MvPolynomial.eval x (g i j) := by
  sorry

end PierceBirkhoff
