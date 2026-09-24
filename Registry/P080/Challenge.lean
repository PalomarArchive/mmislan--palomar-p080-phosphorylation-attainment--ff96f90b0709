import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Fin

/-!
# Attainment of the phosphorylation steady-state lower bound

For every positive site count n, the literal sequential distributive cycle
admits positive rates and 2n-1 distinct positive stationary states with the
same positive kinase, phosphatase, and substrate totals. The reactions at site i
are S_i + E ⇌ C_i → S_(i+1) + E and S_(i+1) + F ⇌ D_i → S_i + F.

This states the constructive lower bound in Michael Mislan's P080 manuscript.
The external upper bound, nondegeneracy, and stability are not asserted here.
Definitions are reproduced from the proof's Source and Resolution modules;
the Challenge imports only Mathlib and contains no proof-development import.
-/

namespace PhosphorylationSharpness
noncomputable section
open scoped BigOperators

/-- Concentrations of the n+1 substrate forms, two free enzymes, and n complexes
for each enzyme. All concentrations are real; positivity is imposed explicitly. -/
structure State (n : ℕ) where
  S : Fin (n+1) → ℝ
  E : ℝ
  F : ℝ
  C : Fin n → ℝ
  D : Fin n → ℝ

/-- Binding, dissociation, and catalytic rates for kinase (a,b,c) and
phosphatase (alpha,beta,gamma), separately for each site. -/
structure Rates (n : ℕ) where
  a : Fin n → ℝ
  b : Fin n → ℝ
  c : Fin n → ℝ
  alpha : Fin n → ℝ
  beta : Fin n → ℝ
  gamma : Fin n → ℝ

/-- Every reaction rate constant is strictly positive. -/
def Rates.Positive {n : ℕ} (k : Rates n) : Prop :=
  ∀ i, 0 < k.a i ∧ 0 < k.b i ∧ 0 < k.c i ∧
    0 < k.alpha i ∧ 0 < k.beta i ∧ 0 < k.gamma i

/-- Every free species and enzyme-complex concentration is strictly positive. -/
def State.Positive {n : ℕ} (x : State n) : Prop :=
  (∀ i, 0 < x.S i) ∧ 0 < x.E ∧ 0 < x.F ∧ (∀ i, 0 < x.C i) ∧ (∀ i, 0 < x.D i)

/-- Net kinase binding flux, excluding the catalytic reaction. -/
def kinaseNet {n : ℕ} (k : Rates n) (x : State n) (i : Fin n) : ℝ :=
  k.a i*x.S i.castSucc*x.E-k.b i*x.C i

/-- Net phosphatase binding flux, excluding the catalytic reaction. -/
def phosphataseNet {n : ℕ} (k : Rates n) (x : State n) (i : Fin n) : ℝ :=
  k.alpha i*x.S i.succ*x.F-k.beta i*x.D i

/-- Literal mass-action vector field for the sequential distributive cycle. -/
def field {n : ℕ} (k : Rates n) (x : State n) : State n where
  S j := ∑ i : Fin n, (
    (if i.castSucc = j then -kinaseNet k x i+k.gamma i*x.D i else 0) +
    (if i.succ = j then k.c i*x.C i-phosphataseNet k x i else 0))
  E := ∑ i, (-kinaseNet k x i+k.c i*x.C i)
  F := ∑ i, (-phosphataseNet k x i+k.gamma i*x.D i)
  C i := kinaseNet k x i-k.c i*x.C i
  D i := phosphataseNet k x i-k.gamma i*x.D i

/-- Each component of the mass-action vector field vanishes. -/
def Equilibrium {n : ℕ} (k : Rates n) (x : State n) : Prop :=
  (∀ i, (field k x).S i=0) ∧ (field k x).E=0 ∧ (field k x).F=0 ∧
    (∀ i, (field k x).C i=0) ∧ (∀ i, (field k x).D i=0)

/-- Total free and bound kinase. -/
def totalE {n : ℕ} (x : State n) : ℝ := x.E+∑ i, x.C i
/-- Total free and bound phosphatase. -/
def totalF {n : ℕ} (x : State n) : ℝ := x.F+∑ i, x.D i
/-- Total free and enzyme-bound substrate. -/
def totalS {n : ℕ} (x : State n) : ℝ := (∑ i, x.S i)+(∑ i, x.C i)+(∑ i, x.D i)

/-- Positive rates and common positive totals admitting an injective family of
`count` positive stationary states. No external upper bound is built into this. -/
def Attains (n count : ℕ) : Prop :=
  ∃ (k : Rates n) (ET FT ST : ℝ) (z : Fin count → State n),
    k.Positive ∧ 0 < ET ∧ 0 < FT ∧ 0 < ST ∧ Function.Injective z ∧
      ∀ j, (z j).Positive ∧ Equilibrium k (z j) ∧
        totalE (z j)=ET ∧ totalF (z j)=FT ∧ totalS (z j)=ST

/-- For every n ≥ 1, at least 2n-1 distinct positive stationary states can coexist
at fixed positive conserved totals in the standard n-site mechanism. -/
theorem sharp_lower_bound (n : ℕ) (hn : 1 ≤ n) : Attains n (2*n-1) := by
  sorry

end
end PhosphorylationSharpness
