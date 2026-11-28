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
# Shared Definitions for the Two-Dimensional Pierce–Birkhoff Conjecture

Exact copy of `PierceBirkhoff.IsSemiAlgebraic` and `PierceBirkhoff.IsPiecewiseMvPolynomial` from
`google-deepmind/formal-conjectures` (`FormalConjectures/Wikipedia/PierceBirkhoff.lean` at commit
`f606af160664c5a10952e9a957b100a1cd45bbeb`), matching `Challenge.lean` verbatim.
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

end PierceBirkhoff
